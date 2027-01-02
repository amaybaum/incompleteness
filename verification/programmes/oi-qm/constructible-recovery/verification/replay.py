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
        sources=sorted(root.rglob('*.lean'))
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
    assert __debug__,'use Python with assertions enabled'
    answers={}
    for p in sorted(root.rglob('SHA256SUMS')):
        for line in p.read_text().splitlines():
            h,f=line.split('  ',1)
            assert digest(p.parent/f)==h,(p,f)
        answers[str(p.parent.relative_to(root))+'/seal']='pass'
    # Restore the two Markdown line breaks changed for repository whitespace checks.
    critic=root/'review'/'D'
    raw=(critic/'RAW.sha256').read_text()
    assert digest(critic/'RAW.sha256')=='e391b6a2117611707958719514a33be8956835594913bd48a8f6002c029ee1af'
    rows=(critic/'REVIEW.md').read_bytes().splitlines(keepends=True)
    for i in [2,3]:
        assert rows[i].endswith(b'\\\n')
        rows[i]=rows[i][:-2]+b'  \n'
    assert hashlib.sha256(b''.join(rows)).hexdigest()==raw.split()[0]
    for line in (root/'common'/'SEALS.txt').read_text().splitlines():
        key,count,d=line.split()
        manifest=root/key.split('/')[-1]/'first'/'SHA256SUMS'
        assert digest(manifest)==d
        assert len(manifest.read_text().splitlines())+1==int(count)
    for line in (root/'common'/'DEPTH.txt').read_text().splitlines():
        letter,h,path=line.split()
        assert path==letter+'/depth/SHA256SUMS' and digest(root/path)==h
    for sub,cmd,target in [
        ('A/first',['intercept.py'],'RESULTS.txt'),
        ('B/first',['check.py'],'RESULTS.txt'),
        ('C/first',['check.py','tagged.py'],'RESULTS'),
        ('D/first',['first.py'],'RESULTS.txt'),
        ('A/depth',['recovery.py'],'RESULTS.txt'),
        ('B/depth',['relay.py'],'RESULTS.txt'),
        ('C/depth',['timing.py','memory.py','replay.py','joint.py','discovery.py'],'RESULTS.txt'),
        ('synthesis',['price.py'],'PRICE.txt'),
        ('common',['scan_codes.py'],'CODES.txt'),
        ('common',['units.py'],'UNITS.txt'),
        ('common',['wait.py'],'WAIT.txt'),
        ('common',['use.py'],'USE.txt'),
        ('D/depth',['field.py'],'FIELD.txt'),
        ('D/depth',['tiles.py'],'TILES.txt'),
        ('D/depth',['channel.py'],'CHANNEL.txt'),
        ('D/depth',['search.py'],'search.out'),
        ('review',['check.py'],'check.txt'),
        ('verification',['equal.py'],'equal.txt'),
    ]:
        answers[sub+'/'+target]=runrel(sub,cmd,target)
    answers['demo']=json.loads(subprocess.check_output(["node",str(root/"common"/"check.cjs")]))
    assert answers['demo']==dict(cases=80,controls=7)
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
