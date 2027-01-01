import json,hashlib,subprocess,sys,os,shutil,tempfile,pathlib,re
from pathlib import Path
root=Path(__file__).resolve().parents[1]
def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def formal(lean):
    version=subprocess.check_output([lean,'--version'],text=True).strip()
    assert 'version 4.33.0,' in version,version
    results={}
    with tempfile.TemporaryDirectory() as folder:
        tmp=Path(folder)
        env={**os.environ,'LEAN_PATH':str(tmp)}
        pending={p.stem:p for p in root.rglob('*.lean')}
        assert len(pending)==len(list(root.rglob('*.lean')))
        while pending:
            ready=[]
            for k,p in sorted(pending.items()):
                body=p.read_text()
                deps=re.findall(r'^import\s+([A-Za-z.0-9_]+)',body,re.M)
                if any(d in pending for d in deps):continue
                if any(d not in ['Std','Init','Lean'] and not (tmp/(d+'.olean')).is_file() for d in deps):raise ValueError(deps)
                shutil.copyfile(p,tmp/p.name)
                r=subprocess.run([lean,'--json','-j1','-o',k+'.olean',p.name],text=True,env=env,cwd=tmp,capture_output=True)
                if r.returncode: raise ValueError([k,r.stdout,r.stderr])
                checked={}
                warnings=[]
                for line in r.stdout.splitlines():
                    x=json.loads(line)
                    if x['severity']=='warning':warnings.append(x['pos']['line'])
                    if x['severity']=='error':raise ValueError(x)
                    match=re.fullmatch(r"'([^']+)' (?:depends on axioms: \[(.*)\]|does not depend on any axioms)",x['data'].strip())
                    if not match:continue
                    name,ax=match.groups()
                    axioms=sorted(ax.split(', ')) if ax else []
                    assert set(axioms)<={'Classical.choice','propext','Quot.sound'}
                    checked[name]=axioms
                if len(checked)!=body.count('#print axioms '):raise ValueError((k,len(checked),body.count('#print axioms ')))
                results[str(p.relative_to(root))]=dict(sha256=digest(p),imports=deps,checked=checked,warning_lines=warnings,exit=r.returncode)
                ready.append(k)
            assert ready
            for k in ready:del pending[k]
    return results

def runrel(folder, commands, expected=None):
    data=b''
    for cmd in commands:
        r=subprocess.run([sys.executable,'-B',*cmd.split()],cwd=root/folder,check=True,
                         env={**os.environ,'PYTHONDONTWRITEBYTECODE':'1'},stdout=subprocess.PIPE)
        data+=r.stdout
    if expected:
        assert (root/folder/expected).read_bytes()==data,(folder,commands)
    return 'pass'

def tests():
    assert __debug__,'assertions required'
    answers={}
    for a in 'ABCD':
        sub=root/a/'first'
        for line in (sub/'SHA256SUMS').read_text().splitlines():
            h,f=line.split('  ',1)
            assert digest(sub/f)==h,f
        answers[a+'/first/seal']='pass'
    answers['A/first']=runrel('A/first',['reproduce.py'])
    answers['B/first']=runrel('B/first',['balance.py'],'controls.json')
    answers['C/first']=runrel('C/first',['check.py','crossover.py'],'RESULTS.txt')
    answers['D/first']=runrel('D/first',['checks.py','reuse.py','cones.py'],'RESULTS.txt')
    for p in ['B/depth/check','B/depth/parity','common/bench','common/search','common/frontier','common/cells']:
        d,f=p.rsplit('/',1)
        answers[p]=runrel(d,[f+'.py'],f+'.json')
    return answers

if __name__=='__main__':
    assert __debug__
    if sys.argv[1:]==['--tests']:
        print(json.dumps(tests(),sort_keys=True))
    else:
        r=formal(os.getenv('LEAN','lean'))
        if sys.argv[1:]==['--inventory']:
            print(json.dumps(r,sort_keys=True,indent=2))
        else:
            assert sys.argv[1:]==[]
            assert r==json.loads((root/'verification'/'formal.json').read_text())
            print(json.dumps(dict(files=len(r),axiom_checks=sum(len(x['checked']) for x in r.values()),tests=tests()),sort_keys=True))
