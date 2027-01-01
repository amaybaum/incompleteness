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
        sources=list(root.rglob('*.lean'))+[root/'review'/'A'/'Snapshot.lean.txt']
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
                ready.append(k)
            assert ready
            for k in ready:del pending[k]
    return results

def runrel(folder, commands, expected=None):
    data=b''
    for cmd in commands:
        r=subprocess.run([sys.executable,'-B',*cmd.split()],cwd=root/folder,check=True,
                         env={**os.environ,'PYTHONDONTWRITEBYTECODE':'1','OPENBLAS_NUM_THREADS':'1'},stdout=subprocess.PIPE)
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
    for a in 'ACD':
        sub=root/a/'depth'
        for line in (sub/'SHA256SUMS').read_text().splitlines():
            h,f=line.split('  ',1)
            assert digest(sub/f)==h,f
        answers[a+'/depth/seal']='pass'
    for p in ['common/price','common/rates','common/shift_check']:
        d,f=p.rsplit('/',1)
        answers[p]=runrel(d,[f+'.py'],f+'.json')
    acheck=subprocess.check_output([sys.executable,'-B','-c','import reproduce,sys; sys.stdout.buffer.write(reproduce.controls())'],cwd=root/'A'/'depth')
    assert acheck==(root/'A'/'depth'/'RESULTS.txt').read_bytes()
    answers['A/depth']='pass'
    answers['C/depth']=runrel('C/depth',['station.py','access.py'],'RESULTS.txt')
    answers['D/depth']=runrel('D/depth',['cylinder.py','trade.py','threshold.py'],'RESULTS.txt')
    for role in 'ABCDS':
        sub=root/'review'/role
        for line in (sub/'SHA256SUMS').read_text().splitlines():
            h,f=line.split('  ',1)
            assert digest(sub/f)==h,f
        answers['review/'+role+'/seal']='pass'
    answers['review/A']=runrel('review/A',['challenge.py'],'expected.txt')
    answers['review/B']=runrel('review/B',['checks.py'],'RESULTS.txt')
    answers['review/C']=runrel('review/C',['controls.py','probabilities.py'],'RESULTS.txt')
    answers['review/D/check']=runrel('review/D',['check.py'],'check.txt')
    answers['review/D/ring']=runrel('review/D',['ring.py'],'ring.txt')
    answers['review/S']=runrel('review/S',['check.py'],'EXPECTED.txt')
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
