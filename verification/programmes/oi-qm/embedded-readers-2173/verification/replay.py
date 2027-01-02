"""Registry adapted from qualified #2174 verification/replay.py."""
import json,hashlib,subprocess,sys,os,shutil,tempfile,pathlib,re
from pathlib import Path
root=Path(__file__).resolve().parents[1]
def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def declarations(body):
    # ALL authored theorem commands in this package are one per source line
    # in named namespaces. Check each full name inside Lean in its own file.
    stack=[]
    req={}
    for i,line in enumerate(body.splitlines(),1):
        if line.startswith('namespace '):stack.append(line.split()[1])
        if line.startswith('end '):assert stack.pop()==line.split()[1],i
        m=re.match(r'^(private )?theorem ([^\s(]+)',line)
        if m:
            key='.'.join(stack+[m.group(2)])
            assert key not in req
            req[key]=dict(line=i,private=bool(m.group(1)))
    assert not stack
    return req

def formal(lean):
    version=subprocess.check_output([lean,'--version'],text=True).strip()
    assert 'version 4.33.0,' in version,version
    results={}
    with tempfile.TemporaryDirectory() as folder:
        tmp=Path(folder)
        env={**os.environ,'LEAN_PATH':str(tmp)}
        sources=sorted(p for p in root.rglob('*.lean') if 'review' not in p.relative_to(root).parts)
        pending={p.name.split('.')[0]:p for p in sources}
        assert len(pending)==len(sources)
        while pending:
            ready=[]
            for k,p in sorted(pending.items()):
                body=p.read_text()
                deps=re.findall(r'^import\s+([A-Za-z.0-9_]+)',body,re.M)
                if any(d in pending for d in deps):continue
                if any(d not in ['Std','Init','Lean'] and not (tmp/(d+'.olean')).is_file() for d in deps):raise ValueError(deps)
                req=declarations(body)
                extra='\n'.join('#print axioms '+q for q in req)
                start=len(body.splitlines())+1
                (tmp/(k+'.lean')).write_text(body.rstrip('\n')+'\n'*(1+len(body.splitlines())-len(body.rstrip('\n').splitlines()))+extra+'\n')
                declared={}
                r=subprocess.run([lean,'--json','-j1','-o',k+'.olean',k+'.lean'],text=True,env=env,cwd=tmp,capture_output=True)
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
                    if x['pos']['line']>=start:
                        key=list(req)[x['pos']['line']-start]
                        assert name==key or (req[key]['private'] and name.endswith('.'+key)),(key,name)
                        declared[key]={**req[key],'axioms':axioms}
                    else:
                        checked[name]=axioms
                assert declared.keys()==req.keys()
                if len(checked)!=body.count('#print axioms '):raise ValueError((k,len(checked),body.count('#print axioms ')))
                results[str(p.relative_to(root))]=dict(sha256=digest(p),imports=deps,checked=checked,declarations=declared,warning_lines=warnings,exit=r.returncode)
                if warnings:print('Lean warning lines',p.name,warnings,file=sys.stderr)
                ready.append(k)
            assert ready
            for k in ready:del pending[k]
    return results

def runrel(folder, commands, expected=None):
    data=b''
    for cmd in commands:
        r=subprocess.run([sys.executable,'-B',*cmd.split()],cwd=root/folder,check=True,
                         env={**os.environ,'PYTHONDONTWRITEBYTECODE':'1','OPENBLAS_NUM_THREADS':'1','OMP_NUM_THREADS':'1','NUMEXPR_NUM_THREADS':'1','MKL_NUM_THREADS':'1'},stdout=subprocess.PIPE)
        data+=r.stdout
    if expected:
        assert (root/folder/expected).read_bytes()==data,(folder,commands)
    return 'pass'

def tests():
    assert __debug__,'use Python with assertions enabled'
    answers={}
    for p in sorted(root.rglob('SHA256SUMS')):
        for line in p.read_text().splitlines():
            h,f=line.split('  ',1)
            assert digest(p.parent/f)==h,(p,f)
        answers[str(p.parent.relative_to(root))+'/seal']='pass'

    for line in (root/'review'/'SEALS.txt').read_text().splitlines():
        key,count,d=line.split()
        manifest=root/'review'/key.split('/')[-2]/'SHA256SUMS'
        assert digest(manifest)==d
        assert len(manifest.read_text().splitlines())+1==int(count)
    for line in (root/'common'/'SEALS.txt').read_text().splitlines():
        key,count,d=line.split()
        manifest=root/key.split('/')[-2]/'first'/'SHA256SUMS'
        assert digest(manifest)==d
        assert len(manifest.read_text().splitlines())+1==int(count)
    for sub,cmd,target in [
        ('A/first',['lab.py'],'RESULTS.txt'),
        ('B/first',['field.py'],'contexts.txt'),
        ('B/first',['screen.py'],'screen.txt'),
        ('B/first',['pulse.py'],'pulse.txt'),
        ('B/first',['deadline.py'],'deadline.txt'),
        ('B/first',['launch.py'],'launch.txt'),
        ('B/first',['audit.py'],'audit.txt'),
        ('B/first',['transfer.py'],'transfer.txt'),
        ('B/first',['scalar.py'],'scalar.txt'),
        ('B/first',['clock.py'],'clock.txt'),
        ('C/first',['field.py'],'RESULTS.txt'),
        ('D/first',['screen.py'],'results.txt'),
        ('D/first',['repair.py'],'alternatives.txt'),
        ('D/first',['two.py'],'two.txt'),
        ('D/depth',['certificates.py'],'checked.txt'),
        ('common/joint',['law.py'],'law.txt'),
        ('verification',['held.py'],'held.txt'),
        ('verification',['response.py'],'response.txt'),
    ]:
        answers[sub+'/'+target]=runrel(sub,cmd,target)
    for line in (root/'common'/'DEPTH.txt').read_text().splitlines():
        key,count,d=line.split()
        manifest=root/key.split('/')[-2]/'depth'/'SHA256SUMS'
        assert digest(manifest)==d
        assert len(manifest.read_text().splitlines())+1==int(count)
    for s,cmd,target in [
        ('A/depth','screen','SCREEN'),('A/depth','checks','RESULTS'),
        ('A/depth','traffic','TRAFFIC'),('A/depth','exchange','EXCHANGE'),
        ('C/depth','replay','RESULTS'),('C/depth','survey','SURVEY'),
        ('common/joint','gen','gen'),('common/joint','oracle','oracle'),
    ]:
        answers[s+'/'+target+'.txt']=runrel(s,[cmd+'.py'],target+'.txt')
    for name in sorted((root/'B/depth').glob('*.py')):
        stem='profiles' if name.stem=='explore' else name.stem
        answers['B/depth/'+stem+'.txt']=runrel('B/depth',[name.name],stem+'.txt')
    assert len(list((root/'B/depth').glob('*.py')))==28
    if shutil.which('node'):
        lab=root/'common'/'joint'
        out=subprocess.check_output(['node','page.js'],cwd=lab)
        assert out==(lab/'page.txt').read_bytes()
    else:
        raise SystemExit("Node is required to verify the interactive demo")
    answers['common/joint/page.txt']='pass'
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
            cases=tests()
            assert cases==json.loads((root/'verification'/'cases.json').read_text())
            print(json.dumps(dict(files=len(r),declared=sum(len(x['declarations']) for x in r.values()),explicit=sum(len(x['checked']) for x in r.values()),tests=cases),sort_keys=True))
