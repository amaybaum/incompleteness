"""Bounded offline trusted local work. No investigator subprocess or Lean.
Use an issuer-precharged, private slot. Not a sandbox for untrusted Python.
"""
import ctypes as C
import errno
import hashlib
import json
import os
from pathlib import Path
import resource
import signal
import sys
import time


def need(ok, why):
    if not ok:
        raise ValueError(why)


def sha(b):
    return hashlib.sha256(b).hexdigest()


def no_children(network):
    # This profile is stricter than a thread-counted child. No new tasks.
    libc = C.CDLL(None)
    need(os.uname().machine == 'x86_64' and libc.prctl(38, 1, 0, 0, 0) == 0, 'no_new_privs')
    s = C.CDLL('libseccomp.so.2')
    s.seccomp_init.restype = C.c_void_p
    ctx = C.c_void_p(s.seccomp_init(C.c_uint32(0x7fff0000)))
    need(bool(ctx), 'seccomp')
    calls = ['fork', 'vfork', 'clone', 'clone3', 'unshare', 'setns', 'ptrace', 'kill',
             'sched_setaffinity', 'pidfd_send_signal', 'process_vm_writev', 'io_uring_setup',
             'execve', 'execveat']
    if not network:
        calls.extend(['socket', 'socketpair'])
    for name in calls:
        nr = s.seccomp_syscall_resolve_name(name.encode())
        need(nr >= 0 and s.seccomp_rule_add(ctx, 0x50000 | errno.EPERM, nr, 0) == 0, 'rule')
    need(s.seccomp_load(ctx) == 0, 'load')
    s.seccomp_release(ctx)


def transport_policy():
    # Linux x86_64. Preserve thread creation within one CPU-accounted process.
    # Refuse other processes. Let libc use its traditional thread path.
    need(os.uname().machine == "x86_64", "unsupported architecture")
    libc = C.CDLL(None, use_errno=True)
    need(libc.prctl(38, 1, 0, 0, 0) == 0, "no_new_privs")
    sec = C.CDLL("libseccomp.so.2")
    sec.seccomp_init.restype = C.c_void_p
    ctx = C.c_void_p(sec.seccomp_init(C.c_uint32(0x7fff0000)))
    need(bool(ctx), "seccomp unavailable")

    class Compare(C.Structure):
        _fields_ = [("arg", C.c_uint), ("op", C.c_uint),
                    ("a", C.c_uint64), ("b", C.c_uint64)]

    def reject(name, err=errno.EPERM, arg=None):
        nr = sec.seccomp_syscall_resolve_name(name.encode())
        need(nr >= 0, name)
        rc = sec.seccomp_rule_add_array(ctx, 0x50000 | err, nr,
                                         int(arg is not None), C.byref(arg) if arg else None)
        need(rc == 0, name)
    reject("clone3", errno.ENOSYS)
    reject("clone", arg=Compare(0, 7, 0x10000, 0))  # masked eq, no CLONE_THREAD
    for name in ("fork", "vfork", "unshare", "setns", "sched_setaffinity",
                 "ptrace", "kill", "pidfd_send_signal",
                 "process_vm_writev", "io_uring_setup"):
        reject(name)
    need(sec.seccomp_load(ctx) == 0, "cannot load process policy")
    sec.seccomp_release(ctx)



def transport(work):
    # One independently reviewed noninteractive gh api invocation in the same
    # process and CPU limit. No git helper, listener, shell or fork. A trusted
    # operator retains the HTTP result and performs the required read-back.
    args = json.loads(work)
    binary = Path('/usr/bin/gh')
    need(sha(binary.read_bytes()) == args['executable'], 'CLI identity')
    path = args['path']
    need(path.startswith('repos/amaybaum/incompleteness/') and '?' not in path
         and all(k not in ('', '.', '..') and k.isascii() and
                 all(ch.isalnum() or ch in '._-' for ch in k) for k in path.split('/')), 'API path')
    method = args['method']
    need(method in ('GET', 'POST', 'PATCH'), 'method')
    command = [str(binary), 'api', path]
    if method != 'GET':
        # Trusted tool only. Body is prevalidated and prehashed by the issuer.
        import base64
        body = base64.b64decode(args['input'], validate=True)
        need(sha(body) == args['body_sha256'], 'body')
        fd = os.memfd_create('input')
        with os.fdopen(fd, 'wb') as f:
            f.write(body)
            f.flush()
            os.lseek(fd, 0, os.SEEK_SET)
            os.dup2(fd, 0, inheritable=True)
        command.extend(['-X', method, '--input', '-'])
    env = {k: os.environ[k] for k in ('HOME','GH_TOKEN','GITHUB_TOKEN',
                                        'HTTPS_PROXY','https_proxy','NO_PROXY','no_proxy','SSL_CERT_FILE') if k in os.environ}
    env.update(PATH='/usr/bin:/bin', GH_PROMPT_DISABLED='1', GH_NO_UPDATE_NOTIFIER='1',
               GOMAXPROCS='1', GH_HOST='github.com', GH_PAGER='cat')
    need('GH_TOKEN' in env or 'GITHUB_TOKEN' in env, 'credentials unavailable')
    transport_policy()
    os.execve(binary, command, env)


def enter(directory, tip, ordinal, script):
    # The fixed issuer verifies the rollup, peak and prior tip before starting
    # this command. The ledger and slot marker are outside the payload area.
    row = (directory / f'{ordinal:04d}').read_bytes()
    need(sha(row) == tip and not (directory / f'{ordinal+1:04d}').exists(), 'stale spend')
    q = json.loads(row)
    limit = q['other'] - 1
    need(q['kind'] in ('local', 'admin') and q['op'] == 'reserve' and
         resource.getrlimit(resource.RLIMIT_CPU) == (limit, limit) and limit > 0, 'cap')
    need(time.time() + 1 < q['until'], 'expired')
    work = script.read_bytes()
    need(sha(work) == q['task'] and len(work) <= 65536, 'task')
    marker = directory.with_name(directory.name + '.used-' + tip)
    with marker.open('xb') as f:
        f.write(row)
        f.flush()
        os.fsync(f.fileno())
    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
    signal.setitimer(signal.ITIMER_REAL, min(120, q['until'] - time.time()))
    signal.setitimer(signal.ITIMER_PROF, max(.01, .75 * limit - time.process_time()))
    if q['kind'] == 'admin' and script.suffix == '.json':
        transport(work)
    no_children(q['kind'] == 'admin')
    # Only coordinator-authored code inspected independently and pre-hashed
    # outside the working tree may enter. Data supplied by authors stays data.
    result = {'slot': tip, 'task': q['task'], 'started': time.time(), 'pass': False}
    try:
        env = {'__name__': '__bounded__'}
        exec(compile(work, 'trusted_task', 'exec'), env)
        result.update({'result': env['result'], 'pass': True})
    finally:
        u = resource.getrusage(resource.RUSAGE_SELF)
        result.update(user=u.ru_utime, system=u.ru_stime, hard=limit, end=time.time())
        print(json.dumps(result, sort_keys=True))


if __name__ == '__main__':
    need(sys.flags.isolated and sys.flags.no_site and not sys.flags.optimize, 'isolated launch')
    enter(Path(sys.argv[1]), sys.argv[2], int(sys.argv[3]), Path(sys.argv[4]))
