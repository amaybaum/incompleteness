"""Restricted theorem groups for #2061. Off-submission review is mandatory.
No user build system, proof automation imports, plugins, caches or support code.
"""
import base64
import hashlib
import json
from pathlib import Path
import re
from guard import require, digest
import distribution

TREE = '1f42371f9e9d2a7cd2a08249228826fa212f04d5f700bed9719e5960494b8aa6'
UNITS = []


def sha(b):
    return hashlib.sha256(b).hexdigest()


def sources(index, files):
    require(set(files) == set(index), 'file set')
    for unit, expected in index.items():
        require(sha(files[unit]) == expected, 'source digest')


def unique(rows):
    obj = dict(rows)
    require(len(obj) == len(rows), 'duplicate field')
    return obj


def parse(blob, key):
    require(sha(blob) == key['group'] and len(blob) <= 20000, 'manifest')
    plan = json.loads(blob, object_pairs_hook=unique)
    require(set(plan) == {'graph', 'source', 'targets', 'revision', 'inventory'}, 'fields')
    graph = plan['graph']
    require(len(graph) == key['count'] and 1 <= len(graph) <= 5
            and 1 <= len(plan['targets']) <= 13 and set(plan['source']) == set(graph), 'profile')
    require(re.fullmatch('initial|[0-9a-f]{64}', plan['revision']), 'revision')
    covered, earlier = set(), {'Std'}
    for name, deps in graph.items():
        require(re.fullmatch('Qm[A-Za-z0-9]{1,40}', name) and isinstance(deps, list)
                and 1 <= len(deps) == len(set(deps)) and set(deps) <= earlier, 'dependency graph')
        require(re.fullmatch('[0-9a-f]{64}', plan['source'][name]), 'unit digest')
        covered.update(deps)
        earlier.add(name)
    require(covered == earlier - {list(graph)[-1]}, 'disconnected')
    for n, item in plan['targets'].items():
        require(set(item) == {'module', 'statement', 'axioms'} and item['module'] in graph
                and item['axioms'] == [] and re.fullmatch('Qm[A-Za-z0-9]+[.][A-Za-z][A-Za-z0-9]*', n),
                'unauthorized declaration')
        require(re.fullmatch(r'[A-Za-z0-9_, ≤≥∀∃→↔∧∨¬≠×ℕ+*<>=():.-]{1,700}', item['statement'])
                and ':=' not in item['statement'] and '--' not in item['statement'], 'type expression')
    return plan


def helper(plan):
    graph, targets = plan['graph'], plan['targets']
    rows = ['import Lean', 'import ' + list(graph)[-1], '', 'open Lean', '']
    for i, (name, item) in enumerate(targets.items()):
        rows.append(f"theorem WP3Spec.t{i} : {item['statement']} := @{name}")
    test = " || ".join("mod == `" + mod for mod in graph)
    rows += ['', 'run_cmd do', '  let env ← getEnv', '  for i in [:env.header.moduleNames.size] do',
             '    let mod := env.header.moduleNames[i]!',
             '    IO.println ("DEP|" ++ toString mod)', '    if ' + test + ' then',
             '      for n in env.header.moduleData[i]!.constNames do',
             '        let some ci := env.find? n | throwError "unresolved inventory entry"',
             '        let .thmInfo th := ci | throwError "unexpected declaration kind"',
             '        unless th.levelParams.isEmpty do throwError "unexpected universes"',
             '        IO.println ("LOCAL|" ++ toString mod ++ "|" ++ toString n ++ "|" ++',
             '          (Json.str (toString ci.type)).compress)']
    for i, n in enumerate(targets):
        rows += [f'  let some q{i} := env.find? `WP3Spec.t{i} | throwError "no expected type"',
                 f'  IO.println ("SPEC|{n}|" ++ (Json.str (toString q{i}.type)).compress)']
    return ('\n'.join(rows + [''] + ['#print axioms ' + n for n in targets]) + '\n').encode()


def inspect_sources(out, tools):
    key = out['key']
    plan = parse((tools/'Group.json').read_bytes(), key)
    UNITS[:] = list(plan['graph'])
    files = {name: (tools/(name + '.lean')).read_bytes() for name in UNITS}
    sources(plan['source'], files)
    for mod, raw in files.items():
        require(len(raw) <= 24000 and raw.endswith(b'\n'), 'source size')
        text = raw.decode()
        # Additional fail-closed checks on already inspected, exactly admitted sources.
        require(re.fullmatch(r'[A-Za-z0-9_. :,+*(){}=<>\n≤≥∀∃→↔∧∨¬≠×ℕ|-]+', text)
                and '--' not in text and not re.search(
                r'\b(sorry|admit|unsafe|axiom|opaque|native_decide|run_cmd|initialize|implemented_by|'
                r'importAll|def|syntax|macro|notation|elab|partial|noncomputable|set_option|example|'
                r'instance|deriving|class|inductive|structure|private|mutual|abbrev|variable|section|'
                r'attribute|local|open|meta|do|where|module|universe)\b', text), 'unsupported code')
        deps = plan['graph'][mod]
        require(text.startswith(''.join('import ' + x + '\n' for x in deps))
                and len(re.findall(r'\bimport\b', text)) == len(deps), 'wrong imports')
        require(len(re.findall(r'\btheorem\b', text)) ==
                sum(v['module'] == mod for v in plan['targets'].values()), 'declaration count')
    inv = helper(plan)
    require(sha(inv) == plan['inventory'], 'inventory source')
    (tools/'FiveInventory.lean').write_bytes(inv)
    out['inputs'] = dict(manifest=key['group'], previous=plan['revision'], inventory=sha(inv),
                         graph=plan['graph'], source=plan['source'])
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
    out['declarations'] = actual
    out['axioms'] = axes
    out['expected_type_sha256'] = {k:sha(v.encode()) for k,v in expected.items()}


def run(out, tools, meter):
    plan, files = inspect_sources(out, tools)
    base, available = distribution.setup(out, tools)
    require(out['distribution']['tree'] == TREE, 'release contents')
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
    out['verification'] = 'reviewed standalone group only'
