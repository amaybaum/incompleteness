"""Run from this folder with Python 3.11+ and Lean 4.33.0 on PATH.
The optional native step needs an already built Mathlib and OIBridge."""
import hashlib, json, os, re, shutil, subprocess, sys, tempfile
from pathlib import Path
if not __debug__:
    raise RuntimeError('Assertions required')
root=Path(__file__).resolve().parent
lean=Path(shutil.which('lean')).resolve()
ver=subprocess.check_output([lean,'--version'],text=True)
assert 'version 4.33.0' in ver
print(ver.strip())
for manifest in ['FIRST.sha256','research.sha256']:
    entries=(root/manifest).read_text().splitlines()
    for line in entries:
        digest,file=line.split('  ',1)
        assert hashlib.sha256((root/file).read_bytes()).hexdigest()==digest,file
    print(manifest,len(entries),'passed')
deps=['../B/Geometry','../D/Record']+['../successors/I/'+n for n in ['Exact','Ranks','Equivalence','Projection']]
new=['A/Colour','A/Exclusion','A/Pointer','B/Endpoints','C/Cut','C/History','C/Refinement','D/Witness','D/Channel','D/Pivot','D/Hull']
count=0
with tempfile.TemporaryDirectory() as work:
    tmp=Path(work)
    for mod in deps+new:
        f=root/(mod+'.lean')
        src=f.read_text()
        assert not re.search(r'\b(sorry|admit|native_decide|axiom|unsafe)\b',src)
        ns=re.search(r'^namespace (\w+)',src,re.M)[1]
        names=re.findall(r'^(?:private )?theorem (\w+)',src,re.M)
        assert names
        (tmp/f.name).write_text(src+''.join('\n#print axioms '+ns+'.'+n for n in names)+'\n')
        p=subprocess.run([lean,'-j1','--json','-o',f.stem+'.olean',f.name],cwd=tmp,
            env={**os.environ,'LEAN_PATH':work},capture_output=True,text=True,timeout=180)
        if p.returncode or p.stderr: raise ValueError((mod,p.stdout,p.stderr))
        msgs=[json.loads(l) for l in p.stdout.splitlines()]
        assert all(m['severity']=='information' for m in msgs),msgs
        for n in names:
            name=ns+'.'+n
            data={m['data'] for m in msgs if m['data'].startswith(("'"+name+"' ","'_private."+f.stem+".0."+name+"' "))}
            assert len(data)==1,(mod,n,msgs)
            text=data.pop()
            if 'does not depend on any axioms' not in text:
                ax=text.split('depends on axioms: [')[1].rstrip(']').split(', ')
                assert set(ax)<={'propext','Classical.choice','Quot.sound'},text
        if mod in new:count+=len(names)
        print(mod,len(names),'passed',flush=True)
    print('New checked theorem declarations including helpers',count)
    if '--native' in sys.argv:
        project=root.parents[3]/'lean-mathlib'
        path=subprocess.check_output(['lake','env','printenv','LEAN_PATH'],cwd=project,text=True).strip()
        subprocess.run([lean,'-j1',str(root/'D/Native.lean')],cwd=project,check=True,
            env={**os.environ,'LEAN_PATH':work+os.pathsep+path})
    else:
        print('Native integration candidate NOT checked')
for mod in ['A/check.py','B/replay.py','C/check.py','D/check.py','Double.py','Leak.py']:
    print(mod,flush=True)
    subprocess.run([sys.executable,'-IB',str(root/mod)],check=True,timeout=60)
print('Replay passed')
