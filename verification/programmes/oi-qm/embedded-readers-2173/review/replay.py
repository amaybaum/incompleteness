"""Run the independent checks against a package directory, without repository access."""
from pathlib import Path
import sys
import os
import json
import subprocess
import hashlib
import tempfile
import shutil

here=Path(__file__).resolve().parent
home=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else here.parent
assert __debug__ and (home/'ASSESSMENT.md').is_file()
def check(path,script,output,*args):
    env=dict(os.environ,OPENBLAS_NUM_THREADS='1',OMP_NUM_THREADS='1',MKL_NUM_THREADS='1',NUMEXPR_NUM_THREADS='1')
    r=subprocess.run([sys.executable,'-IB',script,*args],cwd=here/path,env=env,check=True,stdout=subprocess.PIPE)
    assert r.stdout==(here/path/output).read_bytes(),script
    return (path+'/'+script,hashlib.sha256(r.stdout).hexdigest())

results=dict([
    check('A','probe.py','probe.txt',home),
    check('B','attack.py','attack.txt',home),
    check('B','field.py','field.txt'),
    check('C','challenge.py','RESULTS.txt',home),
    check('D','test_d.py','results.txt',home),
])
# S audited the author checkpoint. Its inventory excludes the 3 modules
# subsequently added in verification in response to these challenges.
with tempfile.TemporaryDirectory() as folder:
    prior=Path(folder)
    data=json.loads((home/'verification/formal.json').read_bytes())
    registry={p:f for p,f in data.items() if p.split('/')[0] in ('A','B','C','D','common')}
    assert len(registry)==24
    (prior/'verification').mkdir()
    (prior/'verification/formal.json').write_text(json.dumps(registry,sort_keys=True,indent=2)+'\n')
    for path in [*registry,'common/joint/additions.json']:
        target=prior/path
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(home/path,target)
    check_data=subprocess.check_output([sys.executable,'-IB','check.py',str(prior)],cwd=here/'S')
    assert b'24 files, 203 theorems 147 explicit queries' in check_data
    results['S/check.py']=hashlib.sha256(check_data).hexdigest()
print(json.dumps(results,indent=2,sort_keys=True))
