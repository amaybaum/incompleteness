"""Rebuild standalone proof modules in a fresh folder and rerun finite controls."""
from pathlib import Path
import os, re, json, sys, argparse, tempfile, hashlib, subprocess, shutil

if not __debug__:
    raise RuntimeError("Enable Python assertions")
root = Path(__file__).resolve().parent
ap = argparse.ArgumentParser()
ap.add_argument('--lean',default='lean')
args = ap.parse_args()
lean = Path(shutil.which(args.lean) or args.lean).resolve()
version = subprocess.check_output([lean,'--version'],text=True)
assert 'version 4.33.0' in version, version
print(version.strip())
for file in ['FIRST.sha256','research.sha256']:
    lines = (root / file).read_text().splitlines()
    for line in lines:
        digest,name = line.split('  ',1)
        assert hashlib.sha256((root / name).read_bytes()).hexdigest()==digest,name
    print(file,len(lines),'verified')

units = ['../B/Geometry','../D/Record','I/Exact','I/Ranks','I/Equivalence',
         'I/Projection','II/Joint','III/Brick','III/Count','IV/Coexist','IV/Support',
         'Matched','FiniteEvents']
count = 0
with tempfile.TemporaryDirectory() as tmp:
    for unit in units:
        path = root / (unit + '.lean')
        src = path.read_text()
        assert not re.search(r'\b(sorry|admit|native_decide|axiom|unsafe)\b',src)
        ns = re.search(r'^namespace (\w+)',src,re.M)[1]
        decls = re.findall(r'^(?:private )?theorem (\w+)',src,re.M)
        if not unit.startswith('..'):
            count += len(decls)
        checks = ''.join('\n#print axioms '+ns+'.'+n for n in decls)
        (Path(tmp)/path.name).write_text(src+checks+'\n')
        p = subprocess.run([lean,'-j1','--json','-o',path.stem+'.olean',path.name],
            cwd=tmp,env={**os.environ,'LEAN_PATH':tmp},capture_output=True,text=True,timeout=120)
        assert p.returncode==0 and not p.stderr,(unit,p.stdout,p.stderr)
        msgs = [json.loads(x) for x in p.stdout.splitlines()]
        assert all(m['severity']=='information' for m in msgs),msgs
        for n in decls:
            name=ns+'.'+n
            data={m['data'] for m in msgs if m['data'].startswith(("'"+name+"' ","'_private."+path.stem+".0."+name+"' "))}
            assert len(data)==1,(name,msgs)
            row=data.pop()
            if 'does not depend on any axioms' not in row:
                deps=row.split('depends on axioms: [')[1].rstrip(']').split(', ')
                assert set(deps)<={'propext','Quot.sound','Classical.choice'},row
        print(unit,len(decls),'OK')
print('Successor declarations including helpers',count)
for name in ['II/control.py','III/blocks.py','III/check.py','IV/check.py']:
    print(name,flush=True)
    subprocess.run([sys.executable,'-I','-B',str(root/name)],check=True,timeout=90)
print("Replay passed")
