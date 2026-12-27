"""Off-submission reconstruction from the exact admitted set. Do not trust CI status alone."""
import base64
import hashlib
import json
import math
from pathlib import Path
import re
import zlib

RELEASE = '4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c'
TREE = '1f42371f9e9d2a7cd2a08249228826fa212f04d5f700bed9719e5960494b8aa6'


def need(ok, why):
    if not ok:
        raise ValueError(why)


def sha(s):
    return hashlib.sha256(s).hexdigest()


def extract(annotations, expected):
    rows = [a['message'].strip().split('.') for a in annotations
            if a['message'].startswith('BINDv1.')]
    need(0 < len(rows) <= 8, 'parts')
    rows.sort(key=lambda t:int(t[2]))
    for i, row in enumerate(rows):
        need(len(row) == 5 and row[:4] == ['BINDv1',expected,str(i),str(len(rows))], 'mixed')
    packed = base64.b64decode(''.join(t[-1] for t in rows), validate=True)
    raw = zlib.decompress(packed)
    need(sha(raw) == expected, 'whole record')
    return raw


def audit(raw, key, comment_id, content, files, pins, reference=None):
    r = json.loads(raw)
    need(r['key'] == key and r['schema'] == 'bind-v1' and r['result'] == 'pass'
         and r['replay'] == 'denied' and r['approval'] == [comment_id,sha(content.encode())], 'identity')
    need(r['started'] < r['ended'] < key['expires'] and r['ended'] - r['started'] <= 421, 'duration')
    need(content == 'QM2061 activation ' + str(key['run']) + '\n\n```json\n' +
         json.dumps(key, sort_keys=True) + '\n```', 'activation')
    need(sha(files['Group.json']) == key['group'], 'manifest')
    p = json.loads(files['Group.json'])
    modules = list(p['graph'])
    need(len(modules) == key['count'] and list(r['module_replay']) == modules, 'replay order')
    need(r['inputs'] == dict(graph=p['graph'], inventory=p['inventory'], manifest=key['group'],
         previous=p['revision'], source=p['source']), 'inventory')
    need(set(files) == {'Group.json'} | {n+'.lean' for n in modules}, 'scope')
    inputs = {k:sha(v) for k,v in files.items()}
    need(all(inputs[n+'.lean'] == p['source'][n] for n in modules), 'input')
    if key['phase'] == 'clean':
        inputs.update({'prior-'+n:h for n,h in list(inputs.items())})
    need(r['fetched'] == {**inputs,**pins}, 'pins')
    d = r['distribution']
    need(d['authenticated'] is True and d['sha256'] == RELEASE and d['tree'] == TREE
         and d['members'] == 17505 and d['available_modules'] == 2485 and '4.33.0' in r['version'], 'release')
    need(r['search'] == ['fresh-objects','authenticated-distribution'], 'search')
    need(set(r['objects']) == set(modules) and all(re.fullmatch('[a-f0-9]{64}', h)
         for h in r['objects'].values()), 'objects')
    need(set(r['declarations']) == set(p['targets']) == set(r['expected_type_sha256'])
         == set(r['axioms']), 'complete inventory')
    for name,t in p['targets'].items():
        v = r['declarations'][name]
        need(t['module'] == v['module'] and sha(v['type'].encode()) == v['type_sha256']
             == r['expected_type_sha256'][name] and t['axioms'] == [] == r['axioms'][name], 'type or axioms')
    coverage = r['closure']
    bits = base64.b64decode(coverage['membership'], validate=True)
    need(len(bits) == (2485+7)//8 and bits[-1] < 2**(2485%8)
         and sum(i.bit_count() for i in bits)+len(modules) == coverage['total'], 'closure')
    jobs = r['jobs']
    root = Path(jobs[0]['argv'][0]).parents[3]
    src, b = str(root/'sources'), root/'distribution'/'lean-4.33.0-linux'/'bin'
    lean = str(b/'lean')
    schedule = [('version', 1, [lean, '--version'])]
    for mod in modules:
        schedule.extend([('build-'+mod,2,[lean,'-j1','-R',src,'-o',mod+'.olean',src+'/'+mod+'.lean']),
                         ('check-'+mod,2,[str(b/'leanchecker'),'-v',mod])])
    schedule.append(('inventory',4,[lean,'-j1','-R',src,src+'/FiveInventory.lean']))
    need(len(schedule) == len(jobs) and r['remaining'] == {'lean':0,'other':0}, 'jobs')
    cpu, reserve = 0., 0
    for (n,limit,argv), row in zip(schedule,jobs):
        need(row['id'] == n and row['argv'] == argv and row['reaped'] is True and row['exit'] == 0
             and row['group'] == 'lean' and not row['reason'] and row['cpu_hard_s'] == limit
             and row['soft_cpu_s'] == .75*limit and row['reserved_s'] == limit+1
             and 0 <= row['cpu_s'] < limit+1 and math.isclose(row['cpu_s'],row['user_s']+row['system_s'])
             and re.fullmatch('[a-f0-9]{64}',row['output_sha256']), 'worker '+n)
        cpu += row['cpu_s']
        reserve += limit+1
    need(reserve == key['lean'] and abs(sum(r['children'])-cpu) < .005
         and sum(r['own']) < key['other'] == 19, 'accounting')
    raw_differences = []
    if key['phase'] == 'clean':
        need(reference and sha(reference) == key['prior'], 'primary receipt')
        before = json.loads(reference)
        need(before['key']['head'] == key['primary'] and before['key']['phase'] in ('early','fix')
             and before['key']['job'] != key['job'] and before['key']['run'] != key['run']
             and before['result'] == 'pass' and before['key']['grant'] == key['grant'], 'wrong primary')
        for k in ['inputs','declarations','expected_type_sha256','axioms','module_replay','objects','closure','version']:
            need(before[k] == r[k], 'reproduction '+k)
        prior_log = {item['id']:item['output_sha256'] for item in before['jobs']}
        raw_differences = [x['id'] for x in jobs if x['output_sha256'] != prior_log[x['id']]]
    return dict(diagnostics_for_separate_review=raw_differences, sha256=sha(raw), modules=len(modules), theorems=len(p['targets']), lean=cpu,
                other=sum(r['own']), replay=modules, phase=key['phase'])
