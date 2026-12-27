"""Offline, deterministic check of the two historical experiments and denial chain."""
from pathlib import Path
import hashlib
import json
import base64

if not __debug__:
    raise SystemExit("Assertions required")
here = Path(__file__).resolve().parent
src = here.parent
r1 = src.parent / 'r1'


def digest(b):
    return hashlib.sha256(b).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def check():
    first = r1 / 'primary-receipt.json'
    a, b = read(first), read(here / 'r1-clean.json')
    assert (a['result'], a['failure'], b['result']) == ('fail', 'inventory', 'pass')
    assert b['prior'] == digest(first.read_bytes()) and a['object_sha256'] == b['object_sha256']
    assert len(b['inventory']) == 3 and all(not e['axioms'] for e in b['inventory'].values())
    schedule = read(src / 'Five.json')
    initial = read(src / 'Initial.json')
    assert len(initial['targets']) == 12 and len(schedule['targets']) == 13
    assert schedule['initial'] == digest((src / 'Initial.json').read_bytes())
    for name, declaration in initial['targets'].items():
        assert schedule['targets'][name] == declaration
    assert set(schedule['targets']) - set(initial['targets']) == {'WP3.keepReserve'}
    assert initial['source']['BudgetJoin'] == digest((here / 'original-join.txt').read_bytes())
    rows = read(here / 'runs.json')
    records = {}
    previous = None
    for stage in ['admission', 'recovery', 'once', 'primary', 'clean']:
        row = rows[stage]
        path = {'admission': src / 'Denied.json', 'recovery': src / 'Order-error.json'}.get(
            stage, here / (stage + '.json'))
        assert row['receipt'] == digest(path.read_bytes())
        r = records[stage] = read(path)
        for k in ['head', 'caller', 'job', 'run', 'merge', 'parent', 'lean', 'other']:
            assert r['key'][k] == row[k], (stage, k)
        if previous:
            assert r['key']['prior'] == previous['receipt'] and row['parent'] == previous['head']
        previous = row
        assert (r['result'] == 'pass') == (row['outcome'] == 'success')
        assert all(w['reaped'] and w['cpu_s'] <= w['reserved_s'] for w in r['jobs'])
    assert sum(r['other'] for r in rows.values()) == 71
    assert sum(r['lean'] for r in rows.values()) == 80
    assert records['admission']['result'] == 'deny' and not records['admission']['jobs']
    assert records['recovery']['result'] == 'deny' and records['recovery']['jobs'][-1]['id'] == 'unfunded'
    probe = records['once']
    assert probe['result'] == 'pass' and probe['replay'] == 'denied'
    hard = probe['jobs'][0]
    assert hard['id'] == 'hard' and hard['exit'] == -9 and not hard['reason']
    p, c = records['primary'], records['clean']
    assert len(p['refusals']) == 15 and len(c['refusals']) == 12
    assert p['negative_axioms'] == dict(AssumedWP3=['ExtraWP3'], IncompleteWP3=['sorryAx'])
    for key in ['objects', 'inputs', 'closure', 'module_replay', 'axioms', 'declarations',
                'expected_type_sha256', 'fetched', 'version']:
        assert p[key] == c[key], key
    for n, expected in p['fetched'].items():
        assert expected == digest(((r1 if n == 'guard.py' else src) / n).read_bytes())
    assert p['inputs']['manifest'] == digest((src / 'Five.json').read_bytes())
    origin = read(here / 'origin.json')['assets'][0]
    for x in (p, c):
        assert x['result'] == 'pass' and x['replay'] == 'denied'
        dist = x['distribution']
        assert dist['authenticated'] and 'sha256:' + dist['sha256'] == origin['digest']
        assert dist['tree'] == p['distribution']['tree']
        assert x['module_replay'] == list(schedule['graph'])
        assert set(x['objects']) == set(schedule['graph'])
        assert x['inputs']['source'] == schedule['source']
        assert sum(w['reserved_s'] for w in x['jobs']) == x['key']['lean']
        assert all(w['exit'] == int(w['id'] == 'false-proof') for w in x['jobs'])
        for n in x['module_replay']:
            assert x['diagnostics']['check-' + n].strip() == 'replaying ' + n
        assert set(x['declarations']) == set(x['axioms']) == set(schedule['targets'])
        for n, d in x['declarations'].items():
            assert d['module'] == schedule['targets'][n]['module']
            assert d['type_sha256'] == x['expected_type_sha256'][n] == digest(d['type'].encode())
            assert x['axioms'][n] == schedule['targets'][n]['axioms'] == []
        bits = base64.b64decode(x['closure']['membership'], validate=True)
        assert sum(v.bit_count() for v in bits) + 5 == x['closure']['total'] == 2327
    assert p['diagnostics']['inventory'] == c['diagnostics']['inventory']
    assert p['jobs'][-1]['output_sha256'] != c['jobs'][-1]['output_sha256']
    print('R1 fail/pass. WP3 deny/deny/pass/pass/pass. Five objects, thirteen declarations. Diagnostics qualified.')


if __name__ == '__main__':
    check()
