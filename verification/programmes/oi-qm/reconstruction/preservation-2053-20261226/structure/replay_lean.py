"""Offline clean audit under Lean 4.33.0. Use a NEW output directory."""
from pathlib import Path as P
import os,sys,time,subprocess,json,re,resource,hashlib
if not __debug__ or len(sys.argv)!=2: raise SystemExit('python3 replay_lean.py NEWDIR (assertions required)')
os.umask(0o077)
out=P(sys.argv[1]).resolve()
os.chdir(P(__file__).resolve().parent)
out.mkdir(parents=True,exist_ok=False)
obj=out/'build'
obj.mkdir()
os.environ['LEAN_PATH']=str(obj)
os.environ['LEAN_NUM_THREADS']='2'
def cpu():
    c=resource.getrusage(resource.RUSAGE_CHILDREN)
    return c.ru_utime+c.ru_stime
def run(name,*cmd):
    print(name,flush=True)
    ti,c=time.monotonic(),cpu()
    p=subprocess.run(cmd,cwd=obj,text=True,capture_output=True,timeout=60)
    ans=(p.stdout+p.stderr).replace(str(obj)+'/','')
    (out/(name+'.txt')).write_text(ans)
    with (out/'time.jsonl').open('a') as log:
        print(json.dumps(dict(task=name,cpu=round(cpu()-c,5),wall=round(time.monotonic()-ti,5),exit=p.returncode)),file=log)
    assert p.returncode==0 and 'warning:' not in ans,(name,ans[:600])
    return ans
assert 'version 4.33.0,' in run('toolchain','lean','--version')
dirs={
 'prior':'N1 Distill Dichotomy Join Threshold Family Quantum Wigner Factor Maximal Protocol Tests SplitFilter Balanced SplitAxis Compare SplitClass Generated',
 'formal':'Joint JointN1 JointControls',
 'check':'Payload Window Access Screen Recipient',
 'trit':'Reduced Branches Records ProbeControl'}
pins={p:s for s,p in [l.split() for l in P('prior/hashes.sha256').read_text().splitlines()]}
old={n:(m,a) for m,n,a in [l.split('\t') for l in P('prior/axioms.tsv').read_text().splitlines()[1:]]}
read={}
rows=[]
seen=set()
hashes=[]
for d,stems in dirs.items():
    for m in stems.split():
        if os.environ.get('RUN_BUDGET') and cpu()>155: raise SystemExit("audit CPU guard")
        f=P(d)/(m+'.lean')
        b=f.read_bytes()
        digest=hashlib.sha256(b).hexdigest()
        hashes.append(digest+'  '+str(f))
        if d=='prior': assert pins[str(f)]==digest
        raw=b.decode()
        assert not re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|run_cmd|extern)\b',raw)
        assert set(re.findall('^import (\\w+)',raw,re.M)) <= seen|{'Std'}
        (obj/f.name).write_bytes(b)
        run(m,'lean','-o',m+'.olean',f.name)
        seen.add(m)
        ns,=re.findall('^namespace (\\w+)',raw,re.M)
        names=[ns+'.'+t for t in re.findall('^theorem (\\S+)',raw,re.M)]
        assert names
        title='Audit'+m
        spec='import '+m+'\n'+''.join('#check '+t+'\n#print axioms '+t+'\n' for t in names)
        for base in [out,obj]:(base/(title+'.lean')).write_text(spec)
        x=run(title,'lean',title+'.lean')
        for n in names:
            line,=[l for l in x.splitlines() if l.startswith("'"+n+"' ")]
            ax=[] if 'does not depend on any axioms' in line else line.split('[',1)[1].split(']',1)[0].split(', ')
            assert set(ax)<={'propext','Quot.sound','Classical.choice'},(n,ax)
            a=', '.join(ax) or 'none'
            if d=='prior': read[n]=(m,a)
            rows.append(('inherited' if d=='prior' else 'new',str(f),n,a))
    if d=='prior':assert old==read and len(pins)==len(stems.split())
    else:
        w=run('kernel-'+d,'leanchecker','-v',*stems.split())
        assert set(re.findall('^replaying (\\S+)',w,re.M))==set(stems.split()),w
    print(d,len(stems.split()),sum(r[1].startswith(d+'/') for r in rows),round(cpu(),3),flush=True)
assert len(set(r[2] for r in rows))==len(rows)
(out/'axioms.tsv').write_text('status\tsource\ttheorem\taxioms\n'+''.join('\t'.join(row)+'\n' for row in rows))
(out/'sources.sha256').write_text('\n'.join(hashes)+'\n')
print('PASS',len(seen),'rebuilt modules',len(rows)-len(old),'new',len(old),'inherited public theorems')
