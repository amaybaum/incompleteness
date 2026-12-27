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
