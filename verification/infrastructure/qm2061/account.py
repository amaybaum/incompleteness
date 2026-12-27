"""#2061 only. Trusted single coordinating writer, private persistent directory.

No network, auto-initialization, budget replenishment or refund. Verify the
opening and last digest outside the submitted tree before every admission.
A torn record, unclosed spend or lost ledger blocks further admissions.
"""
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import time


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def encode(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':'), allow_nan=False).encode()


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def digest(value):
    return sha(encode(value))


def pin(s):
    return isinstance(s, str) and re.fullmatch('[0-9a-f]{64}', s) is not None


def seal(path, payload):
    with path.open('xb') as f:
        f.write(encode(payload))
        f.flush()
        os.fsync(f.fileno())
    fd = os.open(path.parent, os.O_DIRECTORY | os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def create(directory, grant):
    """Once per externally approved package. Never invoked by a worker."""
    check(grant['mode'] in ('neutral', 'balanced') and pin(grant['owner'])
          and pin(grant['binding']) and pin(grant['protocol']), 'authority')
    check(type(grant['start']) is int and grant['start'] <= time.time(), 'start')
    check(grant['session'] and grant['repo'] == 'amaybaum/incompleteness', 'session')
    directory.mkdir(mode=0o700)
    seal(directory / '0000', grant)
    return digest(grant)


def total(rows, science):
    paid = [r for r in rows if r['op'] == 'reserve']
    lean = sum(r['lean'] for r in paid)
    other = sum(r['other'] for r in paid)
    # Charge trusted issuer startup and all control batches up front.
    # Eighteen plus nine single-use, process-limited two-second slots.
    if science:
        other += 54
    ceiling = (960, 300) if science else (90, 150)
    check(lean <= ceiling[0] and other <= ceiling[1], 'package CPU')
    if science:
        for phase, l, o in [('early', 625, 174), ('fix', 85, 90), ('clean', 250, 90)]:
            subset = [v for v in paid if v['phase'] == phase]
            check(sum(x['lean'] for x in subset) <= l and
                  sum(x['other'] for x in subset) <= o, phase + ' reserve')
        check(sum(r['other'] for r in paid if r['phase'] != 'early') <= 72, 'close reserve')
    ci = [x for x in paid if x['ci']]
    check(sum(bool(v['diagnosis']) for v in ci) <= 1, 'contingency used')
    check(sum(not v['diagnosis'] for v in ci) <= (7 if science else 3), 'ordinary starts')
    return dict(lean=lean, other=other, starts=len(ci))


def advance(grant, old, request, now):
    """Validate one entry and the whole cumulative spend. Integer seconds."""
    r = request
    science = grant['mode'] == 'balanced'
    elapsed = now - grant['start']
    check(0 <= elapsed <= (13200 if science else 5400), 'deadline')
    check(not old or now >= old[-1]['utc'], 'clock moved backwards')
    op = r['op']
    tickets = {x['id']: x for x in old if x['op'] == 'reserve'}
    closed = {x['id']: x for x in old if x['op'] == 'close'}
    check(all(x['status'] != 'stop' for x in closed.values()), 'stopped')
    held = set(tickets) - set(closed)
    freezes = [x for x in old if x['op'] == 'disclose']
    if op == 'control':
        check(science and r['phase'] in ('early','close') and pin(r['task']), 'control')
        early = r['phase'] == 'early'
        check(not early or now + 2 < grant['start'] + 9900, 'control deadline')
        check(early == (not any(x['op']=='finish' for x in old)), 'close window')
        check(sum(x['op']=='control' and x['phase']==r['phase'] for x in old) <
              (18 if early else 9), 'issuer exhausted')
        check(not any(x['op']=='control' and x['id']==r['id'] for x in old), 'issuer repeat')
    elif op == 'finish':
        check(science and not held and not any(x['op']=='finish' for x in old)
              and pin(r['receipt']) and elapsed <= 9900, 'final boundary')
    elif op == 'disclose':
        check(science and not freezes and not held, 'disclosure order')
        seals = r['receipts']
        check(len(seals) == 7 and all(pin(v) for v in seals) and len(set(seals)) == 7,
              'six returns then steward')
        check(pin(r['audit']), 'exposure review')
    elif op == 'close':
        check(r['id'] in held and pin(r['receipt']), 'receipt')
        check(r['status'] in ('pass', 'negative', 'stop'), 'status')
        if tickets[r['id']]['kind'] == 'host' and r['status'] == 'pass':
            check(any(x['op'] == 'activate' and x['id'] == r['id'] for x in old), 'no activation')
    elif op == 'activate':
        check(r['id'] in held and tickets[r['id']]['kind'] == 'host', 'not funded')
        check(not any(x['op']=='activate' and x['id']==r['id'] for x in old), 'repeat')
        t = tickets[r['id']]
        check(r['head'] == t['head'] and r['group'] == t['group'] and
              now < r['expires'] <= t['until'] and pin(r['key']), 'activation binding')
        check(all(type(r[k]) is int and r[k] > 0 for k in ('run', 'job')), 'run identity')
        for x in old:
            if x['op'] == 'activate':
                check(all(x[k] != r[k] for k in ('run', 'job', 'id', 'head', 'key')), 'repeat')
    else:
        check(op == 'reserve' and r['id'] and r['id'] not in tickets, 'duplicate or unknown')
        kind = r['kind']
        check(kind in ('host', 'admin', 'local', 'ordinary'), 'kind')
        check(all(type(r[k]) is int and r[k] >= 0 for k in ('other', 'lean', 'until')), 'units')
        check(type(r['ci']) is bool and r['ci'] == (kind in ('host', 'ordinary')), 'event')
        check(not r['diagnosis'] or (r['ci'] and pin(r['diagnosis'])), 'diagnosis')
        check(r['phase'] in (('early', 'fix', 'clean') if science else ('neutral',)), 'phase')
        check(r['other'] >= (19 if kind == 'host' else 0 if kind == 'ordinary' else 2), 'overhead')
        check(now < r['until'] <= grant['start'] + (13200 if science else 5400), 'end')
        if science:
            check((r['phase'] != 'early') == any(x['op']=='finish' for x in old), 'phase order')
            if r['phase'] == 'early':
                check(r['until'] <= grant['start'] + 9900, 'protect 55 minutes')
            if not freezes:
                check(kind in ('admin', 'ordinary'), 'blind')
        if r['ci']:
            check(not any(tickets[k]['ci'] for k in held), 'overlap')
            check(re.fullmatch('[0-9a-f]{40}', r['head']) and
                  not any(x['head'] == r['head'] for x in tickets.values() if x['ci']), 'head')
        if kind == 'host':
            check(not held and pin(r['review']) and pin(r['group']) and type(r['count']) is int and
                  1 <= r['count'] <= 5 and r['lean'] == 7 + 6*r['count'], 'group budget')
            check(r['until'] - now >= 540, 'host window')
            check(not science or freezes, 'blind')
            if science and r['phase'] == 'clean':
                check(any(t['kind'] == 'host' and t['phase'] != 'clean' and t['group'] == r['group']
                          and closed.get(k, {}).get('status') == 'pass' and
                          t['head'] == r['source'] and closed[k]['receipt'] == r['prior']
                          and any(x['op'] == 'activate' and x['id'] == k for x in old)
                          for k, t in tickets.items()), 'unmatched primary')
        else:
            check(r['lean'] == 0, 'other only')
            if kind in ('local', 'admin'):
                check(pin(r['task']) and not any(not tickets[k]['ci'] for k in held), 'local slot')
            if kind == 'local':
                check(not held and (not science or freezes), 'local admission')
    return total(old + [r], science)


def write(directory, authority, last, request):
    """Issue under the caller's externally retained journal tip. Never trust an uploaded ledger."""
    with (directory / '0000').open('rb') as f:
        fcntl.flock(f, fcntl.LOCK_EX)
        grant = json.load(f)
        tip = digest(grant)
        check(tip == authority, 'wrong grant')
        history = []
        for i, path in enumerate(sorted(directory.iterdir())):
            check(path.name == f'{i:04d}' and not path.is_symlink(), 'journal layout')
            if i:
                row = json.loads(path.read_bytes())
                check(row['prev'] == tip, 'broken ledger')
                check(row['total'] == advance(grant, history, row, row['utc']), 'bad balance')
                tip = digest(row)
                history.append(row)
        check(last == tip, 'stale head')
        row = dict(request, prev=tip, utc=int(time.time()))
        row['total'] = advance(grant, history, row, row['utc'])
        seal(directory / f'{len(history)+1:04d}', row)
        return digest(row), row
