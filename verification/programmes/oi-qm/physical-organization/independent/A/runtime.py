"""Time a single check. Leave the original stdout and stderr in the named log."""
from time import monotonic
from resource import getrusage, RUSAGE_CHILDREN
from subprocess import run
import sys
log, *args = sys.argv[1:]
with open(log, 'x', encoding='utf8') as f:
    start = monotonic()
    p = run(args, stdout=f, stderr=f)
    elapsed = monotonic() - start
    u = getrusage(RUSAGE_CHILDREN)
    print(f'{log} exit={p.returncode} user={u.ru_utime:.6f} system={u.ru_stime:.6f} wall={elapsed:.6f}')
sys.exit(p.returncode)
