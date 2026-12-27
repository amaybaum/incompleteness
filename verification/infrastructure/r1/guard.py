"""R1 Linux synthetic probe. Fixed single-process tickets only. No arbitrary shell."""
import ctypes as C
import errno
import hashlib
import os
from pathlib import Path
import resource
import signal
import sys
import time


def require(truth, why):
    if not truth:
        raise RuntimeError(why)


def digest(path):
    with open(path, "rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def hard(kind, value):
    resource.setrlimit(kind, (value, value))


def restrict_processes():
    # Linux x86_64. Preserve thread creation within one CPU-accounted process.
    # Refuse other processes. Let libc use its traditional thread path.
    require(os.uname().machine == "x86_64", "unsupported architecture")
    libc = C.CDLL(None, use_errno=True)
    require(libc.prctl(38, 1, 0, 0, 0) == 0, "no_new_privs")
    sec = C.CDLL("libseccomp.so.2")
    sec.seccomp_init.restype = C.c_void_p
    ctx = C.c_void_p(sec.seccomp_init(C.c_uint32(0x7fff0000)))
    require(bool(ctx), "seccomp unavailable")

    class Compare(C.Structure):
        _fields_ = [("arg", C.c_uint), ("op", C.c_uint),
                    ("a", C.c_uint64), ("b", C.c_uint64)]

    def reject(name, err=errno.EPERM, arg=None):
        nr = sec.seccomp_syscall_resolve_name(name.encode())
        require(nr >= 0, name)
        rc = sec.seccomp_rule_add_array(ctx, 0x50000 | err, nr,
                                         int(arg is not None), C.byref(arg) if arg else None)
        require(rc == 0, name)
    reject("clone3", errno.ENOSYS)
    reject("clone", arg=Compare(0, 7, 0x10000, 0))  # masked eq, no CLONE_THREAD
    for name in ("fork", "vfork", "unshare", "setns", "sched_setaffinity",
                 "socket", "socketpair", "ptrace", "kill", "pidfd_send_signal",
                 "process_vm_writev", "io_uring_setup"):
        reject(name)
    require(sec.seccomp_load(ctx) == 0, "cannot load process policy")
    sec.seccomp_release(ctx)


def files(read, output):
    # Linux Landlock ABI 3 enforces truncation as well as writes. The only
    # writable tree is a fresh directory chosen by the trusted parent.
    libc = C.CDLL(None, use_errno=True)
    abi = libc.syscall(444, 0, 0, 1)
    require(abi >= 3, f"Landlock ABI {abi} insufficient")
    rights = (1 << 15) - 1
    attr = C.c_uint64(rights)
    rules = libc.syscall(444, C.byref(attr), C.sizeof(attr), 0)
    require(rules >= 0, "ruleset creation")

    class Rule(C.Structure):
        _pack_ = 1
        _fields_ = [("allowed", C.c_uint64), ("fd", C.c_int32)]

    for directory in read + [output]:
        path = Path(directory)
        if not path.exists():
            continue
        fd = os.open(path, os.O_PATH | os.O_CLOEXEC)
        mask = 1 | 4 | 8 if path.is_dir() else 4
        if directory == output:
            mask |= 2 | 16 | 32 | 128 | 256 | 8192 | 16384
        require(libc.syscall(445, rules, 1, C.byref(Rule(mask, fd)), 0) == 0,
                "path rule")
        os.close(fd)
    require(libc.syscall(446, rules, 0) == 0, "filesystem restriction")
    os.close(rules)


class Meter:
    def __init__(self, capacity, isolated=False):
        self.left = dict(capacity)
        self.rows = []
        self.isolated = isolated

    def run(self, key, group, limit, cmd, cwd, env, read=(), cancel=False):
        # A non-refundable reservation before every fork. There is no sharing
        # of unused time with later workers in this batch.
        require(0 < limit <= resource.getrlimit(resource.RLIMIT_CPU)[1], "inherited CPU limit")
        reserve = limit + 1
        require(key not in [j["id"] for j in self.rows], "duplicate ticket")
        require(self.left[group] >= reserve, "no allocation")
        self.left[group] -= reserve
        start = time.monotonic()
        utc_start = time.time()
        report = cwd.parent / (key + ".txt")
        with report.open("xb") as log:
            pid = os.fork()
            if pid == 0:
                try:
                    os.dup2(log.fileno(), 1)
                    os.dup2(1, 2)
                    os.dup2(os.open("/dev/null", os.O_RDONLY), 0)
                    os.closerange(3, 65536)
                    os.chdir(cwd)
                    libc = C.CDLL(None)
                    require(libc.prctl(1, signal.SIGKILL, 0, 0, 0) == 0, "parent death policy")
                    require(os.getppid() == parent_pid, "parent already gone")
                    hard(resource.RLIMIT_CPU, limit)
                    # A second, earlier CPU timer and an independent wall limit.
                    signal.signal(signal.SIGPROF, signal.SIG_DFL)
                    signal.setitimer(signal.ITIMER_PROF, limit * 0.75)
                    signal.signal(signal.SIGALRM, signal.SIG_DFL)
                    signal.setitimer(signal.ITIMER_REAL, limit + 0.15)
                    hard(resource.RLIMIT_CORE, 0)
                    hard(resource.RLIMIT_FSIZE, 8 << 20)
                    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
                    restrict_processes()
                    if self.isolated:
                        files(list(read), cwd)
                    os.execve(cmd[0], cmd, env)
                except BaseException as error:
                    print("DENIED", repr(error), file=sys.stderr, flush=True)
                    os._exit(125)
            reason = ""
            while True:
                ended, status, usage = os.wait4(pid, os.WNOHANG)
                if ended:
                    break
                elapsed = time.monotonic() - start
                if (cancel and elapsed > 0.12) or elapsed > limit + 0.25:
                    reason = "cancel" if cancel else "timeout"
                    os.kill(pid, signal.SIGKILL)
                    _, status, usage = os.wait4(pid, 0)
                    break
                time.sleep(0.01)
        cpu = usage.ru_utime + usage.ru_stime
        row = dict(id=key, utc_epoch=utc_start, group=group, cpu_hard_s=limit, reserved_s=reserve,
                   exit=os.waitstatus_to_exitcode(status), reason=reason,
                   soft_cpu_s=limit * 0.75, wall_s=time.monotonic() - start, user_s=usage.ru_utime,
                   system_s=usage.ru_stime, cpu_s=cpu, output_sha256=digest(report),
                   reaped=True, argv=cmd if group == "lean" else cmd[:2])
        self.rows.append(row)
        require(cpu <= reserve, "CPU margin exceeded")
        return row, report.read_text(errors="replace")


parent_pid = os.getpid()
