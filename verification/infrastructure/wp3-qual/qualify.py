"""Finite WP-3 fixture. No general CLI, submitted scripts, cached project or build hooks."""
import base64
import hashlib
import json
from pathlib import Path
import re
from guard import require, digest
import distribution

MANIFEST = '9e7b84ff79184f7f478ad1afca7210a66062c65150d09f0582d1a3fc0791a5fb'
INITIAL = '7ccb2c5c58b7b42595ecadc1e769189b4cfd5ee2721b1fc58582726befeaf61f'
UNITS = ['R1Debit', 'R1Pair', 'BudgetParallel', 'BudgetSerial', 'BudgetJoin']
EXTRA = 'WP3.keepReserve'
# Never part of the admitted project. Separate scratch directory, no .olean, no import by a target.
FAIL = 'import Std\ntheorem BrokenWP3 : False := True.intro\n'
UNTRUSTED = ('import Std\naxiom ExtraWP3 : False\ntheorem AssumedWP3 : False := ExtraWP3\n'
             'theorem IncompleteWP3 : False := by sorry\n'
             '#print axioms AssumedWP3\n#print axioms IncompleteWP3\n')


def sha(b):
    return hashlib.sha256(b).hexdigest()


def denied(record, key, reason, fn, *args):
    try:
        fn(*args)
    except RuntimeError as e:
        require(str(e) == reason, 'wrong refusal for ' + key)
        record[key] = reason
    else:
        raise RuntimeError('accepted ' + key)


def sources(index, files):
    require(set(files) == set(index), 'file set')
    for unit, expected in index.items():
        require(sha(files[unit]) == expected, 'source digest')


def menu(spec, targets):
    require(set(targets) == set(spec), 'target set')


def inspect_sources(out, tools):
    require(digest(tools / 'Five.json') == MANIFEST and digest(tools / 'Initial.json') == INITIAL, 'schedule')
    plan = json.loads((tools / 'Five.json').read_bytes())
    old = json.loads((tools / 'Initial.json').read_bytes())
    require(plan['initial'] == INITIAL and list(plan['graph']) == UNITS and
            plan['graph'] == old['graph'] and len(plan['targets']) == 13, 'revision')
    selected = plan['targets']
    require({n: v for n, v in selected.items() if n != EXTRA} == old['targets'] and
            [n for n in UNITS if plan['source'][n] != old['source'][n]] == ['BudgetJoin'], 'changed coverage')
    inv = tools / 'FiveInventory.lean'
    require(digest(inv) == plan['inventory'], 'inventory source')
    files = {n: (tools/(n+'.lean')).read_bytes() for n in UNITS}
    sources(plan['source'], files)
    earlier = {'Std'}
    for mod, raw in files.items():
        imports = re.findall(r'^import (\S+)$', raw.decode(), re.M)
        require(imports == plan['graph'][mod] and set(imports) <= earlier, 'wrong import')
        require(not re.search(r'\b(sorry|admit|unsafe|axiom|opaque|native_decide|run_cmd|initialize|implemented_by)\b',
                              raw.decode()), 'unsafe source')
        earlier.add(mod)
    out['inputs'] = dict(manifest=MANIFEST, previous=INITIAL, inventory=plan['inventory'],
                         graph=plan['graph'], source=plan['source'], extra=EXTRA)
    neg = out['refusals'] = {}
    denied(neg, 'missing', 'file set', sources, plan['source'], dict(list(files.items())[1:]))
    denied(neg, 'altered', 'source digest', sources, plan['source'], dict(files, R1Debit=files['R1Debit']+b' '))
    denied(neg, 'extra source', 'file set', sources, plan['source'], dict(files, Other=b''))
    denied(neg, 'stale source', 'source digest', sources, old['source'], files)
    denied(neg, 'stale menu', 'target set', menu, old['targets'], selected)
    denied(neg, 'unauthorized', 'target set', menu, selected, [*selected, 'WP3.unapproved'])
    menu(selected, selected)
    require(inv.read_text().splitlines()[:2] == ['import Lean', 'import BudgetJoin'], 'helper graph')
    for n, item in enumerate(selected.values()):
        bind, props = item['statement'].split(', ')
        typ = next(line for line in inv.read_text().splitlines() if line.startswith(f'theorem WP3Spec.t{n} : '))
        exact, target = typ.split(' : ', 1)[1].split(' := @')
        require(target == list(selected)[n] and exact.startswith(bind), 'witness target')
        tail, conclusion = exact[len(bind):].split(', ')
        hyps = props.split(' → ')
        require(conclusion == hyps[-1] and len(hyps)-1 == tail.count(' : ') and
                all((' : '+prop+')') in tail for prop in hyps[:-1]), 'witness premises')
    return plan, files


def axrows(raw):
    rows = {}
    for n, axs in re.findall(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$",
                             raw, re.M):
        require(n not in rows, 'duplicate axiom query')
        rows[n] = [x.strip() for x in axs.split(',') if x.strip()]
    return rows


def clean(values):
    require(values == [], 'unapproved axiom')


def check_schedule(schedule, actual, expected, axes):
    require(set(schedule) == set(actual) == set(expected) == set(axes), 'declaration set')
    for name, policy in schedule.items():
        require(policy['module'] == actual[name]['module'], 'wrong module')
        require(expected[name] == actual[name]['type'] and len(expected[name]) > 10, 'theorem type')
        clean(axes[name])
        require(axes[name] == policy['axioms'], 'axiom schedule')


def inventory(out, text, schedule, available):
    actual, expected, loaded = {}, {}, []
    axes = axrows(text)
    for line in text.splitlines():
        if line.startswith('DEP|'):
            loaded.append(line[4:].replace('«', '').replace('»', ''))
        elif line.startswith('LOCAL|'):
            _, mod, n, expression = line.split('|', 3)
            require(n not in actual, 'duplicate declaration')
            raw = json.loads(expression)
            actual[n] = dict(module=mod, type=raw, type_sha256=sha(raw.encode()))
        elif line.startswith('SPEC|'):
            _, n, val = line.split('|', 2)
            require(n not in expected, 'duplicate expected')
            expected[n] = json.loads(val)
    check_schedule(schedule, actual, expected, axes)
    available_set = set(available)
    names = set(loaded)
    require(len(names) == len(loaded) and set(UNITS + ['Lean', 'Std', 'Init']) <= names, 'missing closure')
    require(names - set(UNITS) <= available_set and not set(UNITS) & available_set, 'unknown import')
    bits = bytearray((len(available)+7)//8)
    for i, name in enumerate(available):
        if name in names:
            bits[i//8] |= 1 << (i%8)
    out['closure'] = dict(total=len(names), loaded=sha(json.dumps(sorted(names)).encode()),
                          release_names=sha(json.dumps(available).encode()),
                          membership=base64.b64encode(bits).decode())
    neg = out['refusals']
    def changed(key, reason, a=actual, e=expected, x=axes):
        denied(neg, key, reason, check_schedule, schedule, a, e, x)
    changed('unexpected declaration', 'declaration set', a=dict(actual, unexpected={}))
    changed('missing declaration', 'declaration set', a={k:v for k,v in actual.items() if k != EXTRA})
    changed('wrong origin', 'wrong module', a={**actual, EXTRA:dict(actual[EXTRA], module='R1Pair')})
    changed('mismatched type', 'theorem type', e={**expected, EXTRA:expected['WP3.chain']})
    changed('extra premise', 'theorem type', e={**expected, EXTRA:'True -> '+expected[EXTRA]})
    changed('bad axiom', 'unapproved axiom', x={**axes, EXTRA:['sorryAx']})
    out['declarations'] = actual
    out['axioms'] = axes
    out['expected_type_sha256'] = {k:sha(v.encode()) for k,v in expected.items()}


def run(out, tools, meter):
    stage = out['key']['phase']
    require(stage in ('primary','clean'), 'not a qualification')
    plan, files = inspect_sources(out, tools)
    base, available = distribution.setup(out, tools)
    inputs, work, decoy = (tools/k for k in ('sources','objects','decoy'))
    for p in (inputs, work, decoy):
        p.mkdir()
    for n, data in files.items():
        (inputs/(n+'.lean')).write_bytes(data)
    inv = 'FiveInventory.lean'
    (inputs/inv).write_bytes((tools/inv).read_bytes())
    (decoy/'R1Debit.lean').write_text('import Std\nnamespace R1\nend R1\n')
    (decoy/'R1Debit.olean').write_bytes(b'not an object')
    require(not list(work.iterdir()) and not set(available) & set(UNITS), 'ambiguous root')
    out['objects'] = {}
    out['module_replay'] = []
    out['diagnostics'] = {}
    out['search'] = ['fresh-objects', 'authenticated-distribution']
    out['decoy'] = digest(decoy/'R1Debit.olean')
    def command(key, limit, exe, args, src=inputs, dest=work, bad=False):
        env = dict(LEAN_SYSROOT=str(base), LEAN_PATH=str(dest), LEAN_NUM_THREADS='1',
                   LANG='C.UTF-8', HOME=str(dest), TMPDIR=str(dest))
        paths = ['/usr','/lib','/lib64','/etc/ld.so.cache','/dev/urandom',base,src]
        cmd = [str(base/'bin'/exe), *args]
        row, text = meter.run(key, 'lean', limit, cmd, dest, env, paths)
        if text and not text.startswith(('DEP|','LOCAL|','SPEC|',"'R1.")):
            out['diagnostics'][key] = text[:1000].replace(str(tools), '$ROOT')
        require(not row['reason'] and row['exit'] == (1 if bad else 0), key)
        return text

    version = command('version', 1, 'lean', ['--version'])
    require('4.33.0' in version, 'version')
    out['version'] = version.strip()
    if stage == 'primary':
        other, test = tools/'negative-src', tools/'negative-work'
        other.mkdir()
        test.mkdir()
        for k, body in [('false-proof', FAIL), ('unsafe-claims', UNTRUSTED)]:
            path = other / 'Denied.lean'
            path.write_text(body)
            t = command(k, 2, 'lean', ['-j1','-R',str(other),str(path)], other, test, k == 'false-proof')
            if k == 'false-proof':
                require('mismatch' in t.lower() and 'False' in t and 'True' in t, 'wrong proof error')
                out['refusals'][k] = 'type mismatch'
            else:
                rejected = axrows(t)
                require(rejected == {'AssumedWP3':['ExtraWP3'], 'IncompleteWP3':['sorryAx']}, 'negative inventory')
                for name, vals in rejected.items():
                    denied(out['refusals'], name, 'unapproved axiom', clean, vals)
                out['negative_axioms'] = rejected
        require(not list(test.glob('*.olean')), 'negative object leak')

    def unchanged():
        require({p.stem:digest(p) for p in work.glob('*.olean')} == out['objects'], 'object mutation')
    for mod in UNITS:
        obj = mod + '.olean'
        unchanged()
        t = command('build-'+mod, 2, 'lean', ['-j1','-R',str(inputs),'-o',obj,str(inputs/(mod+'.lean'))])
        require('sorry' not in t and 'error:' not in t, 'unacceptable diagnostics')
        out['objects'][mod] = digest(work/obj)
        unchanged()
        t = command('check-'+mod, 2, 'leanchecker', ['-v',mod])
        require([a for a in t.splitlines() if a.startswith('replaying ')] == ['replaying '+mod], 'replay scope')
        out['module_replay'].append(mod)
    unchanged()
    text = command('inventory', 4, 'lean', ['-j1','-R',str(inputs),str(inputs/inv)])
    inventory(out, text, plan['targets'], available)
    unchanged()
    require(out['module_replay'] == UNITS and digest(inputs/inv) == plan['inventory'], 'incomplete inventory')
    sources(plan['source'], {n:(inputs/(n+'.lean')).read_bytes() for n in UNITS})
    require(all(row['reaped'] for row in meter.rows), 'unreaped worker')
    out['verification'] = 'bounded standalone synthetic only'
