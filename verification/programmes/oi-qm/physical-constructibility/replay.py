"""One scoped replay. Output and compiled objects go to a fresh directory."""
from pathlib import Path
import hashlib
import json
import os
import resource
import subprocess
import tempfile

root=Path(__file__).resolve().parent
run=Path(tempfile.mkdtemp(prefix="pc-proof-"))
lean=os.environ.get("LEAN","lean")
env=dict(os.environ,LEAN_PATH=str(run))
jobs = [
    ("independent/A/first","Reset.lean","Reset.axioms"),
    ("independent/A/first","Pulse.lean","Pulse.axioms"),
    ("independent/A/first","Calibration.lean","Calibration.axioms"),
    ("independent/A/first","apparatus.py","apparatus.json"),
    ("independent/A/first","stock.py","stock.json"),
    ("independent/B/first","Access.lean","AXIOMS.txt"),
    ("independent/B/first","test.py","controls.json"),
    ("independent/C/first","Graph.lean","axioms.txt"),
    ("independent/C/first","controls.py","controls.json"),
    ("synthesis","Partner.lean","Partner.axioms"),
    ("receiver","waves.py","waves.json"),
    ("receiver","Capacity.lean","Capacity.axioms"),
    ("synthesis","Paid.lean","Paid.axioms"),
    ("synthesis","Reachable.lean","Reachable.axioms"),
    ("synthesis","Delivered.lean","Delivered.axioms"),
    ("synthesis","device.py","device.json"),
    ("synthesis","horizon.py","horizon.json"),
    ("synthesis","returns.py","returns.json")
]
def child():
    r=resource.getrusage(resource.RUSAGE_CHILDREN)
    return r.ru_utime+r.ru_stime

def replay():
    version=subprocess.check_output([lean,'--version'],text=True,env=env,timeout=10)
    assert "4.33.0" in version
    assert hashlib.sha256((root/'synthesis/Reachable.lean').read_bytes()).hexdigest()==(
        '302aefb215be847cdcb7c6778d095765fe05c9adf10bf4037a94071960e2749d')
    data=[]
    for sub,prog,expected in jobs:
        directory=root/sub
        name=Path(prog).stem
        if prog.endswith('.lean'):
            argv=[lean,'-j1',prog]
            if name in ('Capacity','Reachable','Graph'):
                argv += ['-o',str(run/(name+'.olean'))]
        else:
            argv=['python3','-E','-s','-B',prog]
        start=child()
        done=subprocess.run(argv,cwd=directory,env=env,capture_output=True,timeout=45)
        (run/(name+'.actual')).write_bytes(done.stdout)
        (run/(name+'.stderr')).write_bytes(done.stderr)
        good=done.stdout==(directory/expected).read_bytes()
        row=dict(source=sub+'/'+prog,exit=done.returncode,byte_equal=good,
                 sha256=hashlib.sha256(done.stdout).hexdigest())
        data.append(row)
        print(json.dumps(dict(row,cpu=round(child()-start,4))),flush=True)
        assert done.returncode==0 and good, (prog,run)
    h=json.loads((run/'horizon.actual').read_bytes())
    r=json.loads((run/'returns.actual').read_bytes())
    for a,b in zip(h,r,strict=True):
        assert a['choice']==b['menu']
        for t in range(6,185):
            assert [x[1] for x in [u[1:] for u in a['changes'] if u[0]<=t][-1]]==(
                [w for s,w in b['changes'] if s<=t][-1])
    receipt=dict(verified=data,matched_return_horizons=4*179)
    f=run/'verdict.json'
    f.write_text(json.dumps(receipt,indent=2)+'\n')
    if (root/'verdict.json').exists():
        assert f.read_bytes()==(root/'verdict.json').read_bytes()
    print(json.dumps(dict(checks=len(data),comparison=True,directory=str(run))))
if __name__=='__main__':
    assert __debug__
    print(json.dumps(dict(directory=str(run))),flush=True)
    replay()
