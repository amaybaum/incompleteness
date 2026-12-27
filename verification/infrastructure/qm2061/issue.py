"""Trusted writer side. Import from a reviewed, immutable copy outside the submission.
Only the returned one-job body may go to the verified PR comment writer, once.
"""
from account import check, digest, encode, pin, sha, write
import json
import re

SCI = 'research/qm-integrated-reconstruction-2061'
ROOT = 'verification/programmes/oi-qm/reconstruction/integrated-2061/'
DEMO = 'ci/qm-2061-restricted-binding'
PREFIX = 'QM2061 released after seven verified freezes\n'


def subject(grant, reservation, live, proof, now):
    """Pure admission from freshly collected evidence. Proof is supplied by the
    independent issuer, never read from an investigator's checkout or event log.
    """
    t = reservation
    science = grant['mode'] == 'balanced'
    check(live['mode'] == grant['mode'] and live['head'] == t['head']
          and live['branch'] == (SCI if science else DEMO)
          and (live['pull'] != 2071 if science else live['pull'] == 2071), 'scope')
    check(live['attempt'] == 1 and re.fullmatch(r'GitHub Actions [1-9][0-9]*', live['runner'])
          and proof['jobs'] == [live['job']] and proof['verified_run'] == live['run']
          and proof['parents'] == [live['base'], live['head']]
          and proof['fast_forward_from'] == live['parent'], 'live state')
    check(proof['workflow'] == grant['binding'] == proof['merge_workflow'] and
          proof['group'] == t['group'] and proof['review'] == t['review'], 'identity')
    check(proof['clear'] is True and proof['owner_unchanged'] is True
          and type(proof['owner']) is int and t['ci'] and t['kind'] == 'host', 'prerequisites')
    check(t['lean'] == 7 + 6*t['count'] and t['other'] == 19, 'reservation')
    owner = proof['body']
    if science:
        check(grant['binding'] == proof['main_workflow'] and proof['paths']
              and all(s.startswith(ROOT) and '..' not in s.split('/') for s in proof['paths']),
              'protected control')
        expected = [grant['session'],grant['protocol'],grant['binding'],digest(grant)]
        check(owner.startswith(PREFIX + '\n'.join(expected) + '\n') and
              proof['sealed'] == proof['disclosure'] and pin(proof['sealed'])
              and owner.splitlines()[5] == proof['sealed'], 'disclosure')
        check(proof['owner'] > 8123073480 and grant['owner'] != sha(owner.encode()), 'separate decisions')
    else:
        check(sha(owner.encode()) == grant['owner'] and proof['owner'] == 8123073480, 'fixture authority')
    clean = t['phase'] == 'clean'
    end = min(t['until'], now+570)
    check(end - now >= 450, 'close window')
    return dict(live, group=t['group'], count=t['count'], expires=end, ledger=digest(t),
                grant=digest(grant), review=t['review'], owner=proof['owner'], authority=sha(owner.encode()),
                protocol=grant['protocol'], workflow=grant['binding'], phase=t['phase'],
                prior=t['prior'] if clean else '0'*64, primary=t['source'] if clean else live['head'],
                lean=t['lean'], other=t['other'], session=grant['session'])


def issue(directory, authority, tip, reservation, live, proof, now):
    grant = json.loads((directory / '0000').read_bytes())
    check(digest(grant) == authority, 'wrong authorization')
    # A supplied reservation must be the exact row from the protected journal.
    check(any(p.read_bytes() == encode(reservation) for p in directory.iterdir()), 'reservation')
    if grant['mode'] == 'balanced':
        check(any(digest(row) == proof['sealed'] for p in directory.iterdir()
                  if (row := json.loads(p.read_bytes())).get('op') == 'disclose'), 'no frozen comparison')
    key = subject(grant, reservation, live, proof, now)
    body = 'QM2061 activation ' + str(key['run']) + '\n\n```json\n' + json.dumps(key, sort_keys=True) + '\n```'
    next_tip, _ = write(directory, authority, tip, dict(op='activate', id=reservation['id'],
                        key=sha(body.encode()), **{k:key[k] for k in ('run','job','expires','head','group')}))
    return next_tip, key, body
