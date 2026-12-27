"""Prepaid administrator batches for the sole trusted scientific coordinator.
Named by a separately retained grant digest. One startup per authorized index.
Out of process admission must validate the bound tree and next unused slot first.
The issuer can only process reviewed instructions. No investigator code here.
"""
import hashlib
import json
import os
from pathlib import Path
import resource
import signal
import sys
import time

if __name__ == '__main__':
    if not (sys.flags.isolated and sys.flags.no_site and not sys.flags.optimize):
        raise ValueError('isolated interpreter required')
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from local import no_children, need
    import account
    need(resource.getrlimit(resource.RLIMIT_CPU) == (1, 1), 'issuer CPU limit')
    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
    signal.setitimer(signal.ITIMER_PROF, max(.01, .75 - time.process_time()))
    signal.alarm(120)
    no_children(True)
    home, authority, tip, phase, number, script, reviewed = sys.argv[1:]
    folder = Path(home)
    need(phase in ('early','close') and 0 <= int(number) < (18 if phase == 'early' else 9)
         and str(int(number)) == number, 'batch')
    name = phase + '-' + number
    grant = json.loads((folder/'0000').read_bytes())
    need(grant['mode'] == 'balanced' and account.digest(grant) == authority, 'grant')
    marker = folder.with_name(folder.name + '.control-' + name)
    account.seal(marker, dict(approved=reviewed, origin=tip))
    body = Path(script).read_bytes()
    need(hashlib.sha256(body).hexdigest() == reviewed, 'batch identity')
    start = time.time()
    deadline = grant['start'] + (9900 if phase == 'early' else 13200)
    need(start + 3 < deadline, 'deadline')
    signal.alarm(min(120, int(deadline - start - 1)))
    nxt, _ = account.write(folder, authority, tip, dict(op='control', phase=phase,
                           task=reviewed, id=name))
    context = dict(folder=folder, grant=grant, authority=authority, tip=nxt,
                   account=account, __name__='__issuer__')
    exec(compile(body, 'reviewed_batch', 'exec'), context)
    usage = resource.getrusage(resource.RUSAGE_SELF)
    print(json.dumps(dict(start=start, end=time.time(), user=usage.ru_utime, system=usage.ru_stime,
                     slot=name, reviewed=reviewed, result=context['result']),sort_keys=True))
