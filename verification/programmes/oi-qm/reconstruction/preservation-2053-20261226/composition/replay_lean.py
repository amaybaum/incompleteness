"""Offline Lean 4.33.0 recheck. Use an empty new destination."""
import hashlib, os, sys, re, resource, time, json, pathlib, subprocess
from datetime import datetime,timezone
P=pathlib.Path
if not __debug__: raise SystemExit("Please enable Python assertions")
os.umask(0o077)
target=P(sys.argv[1]).resolve()
root=P(__file__).resolve().parent
os.chdir(root)
target.mkdir(parents=True,exist_ok=False)
build=target/'build'
build.mkdir()
os.environ['LEAN_PATH']=str(build)
os.environ['LEAN_NUM_THREADS']='2'
def cpu():
    z=resource.getrusage(resource.RUSAGE_CHILDREN)
    return z.ru_utime+z.ru_stime
def run(label,cmd):
    print(label,flush=True)
    t,c=time.perf_counter(),cpu()
    ts=datetime.now(timezone.utc).isoformat()
    p=subprocess.run(cmd,cwd=build,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=125)
    with (target/'time.jsonl').open('a') as f:
        print(json.dumps(dict(label=label,utc=ts,cpu=round(cpu()-c,5),wall=round(time.perf_counter()-t,5),exit=p.returncode)),file=f)
    text=p.stdout.replace(str(build)+'/','')
    (target/(label+'.txt')).write_text(text)
    if p.returncode or "warning: declaration uses 'sorry'" in text:
        raise RuntimeError(label+" failed "+text[:700])
    return text
v=run('toolchain',['lean','--version'])
assert 'version 4.33.0,' in v
old='Exclusion Distill Dichotomy Join Threshold Family Quantum Wigner Factor Maximal Protocol Tests'.split()
new1='FiniteRun OperationalF Separation BinaryChannel BinaryScores CharacterMatrix Controls'.split()
new2='SplitFilter Balanced SplitAxis Compare SplitClass Generated'.split()
mods=old+new1+new2
digest={fn:h for h,fn in [x.split() for x in P("inherited/hashes.txt").read_text().splitlines()]}
assert len(digest)==len(old)
assert P("recurrence/Balanced.lean").read_bytes()==P("split/Balanced.lean").read_bytes()
prev={t:a for _,t,a in [ln.split('\t') for ln in P('inherited/previous-axioms.tsv').read_text().splitlines()[1:]]}
assert len(prev)==141
allnames=[]
for m in mods:
    f=P('inherited' if m=='Exclusion' else 'formal' if m in new1 else 'split')/(m+'.lean')
    text=f.read_text()
    if m in old: assert hashlib.sha256(f.read_bytes()).hexdigest()==digest[str(f)]
    assert not re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|run_cmd|extern)\b',text)
    (build/f.name).write_bytes(f.read_bytes())
    out=run(m,['lean','-o',m+'.olean',m+'.lean'])
    ns=re.findall(r'^namespace (\w+)',text,re.M)
    assert len(ns)==1,ns
    names=[ns[0]+'.'+t for t in re.findall(r'^theorem (\S+)',text,re.M)]
    assert names
    audit='Audit'+m
    q='import '+m+'\n'+''.join(f'#check {name}\n#print axioms {name}\n' for name in names)
    (build/(audit+'.lean')).write_text(q)
    (target/(audit+'.lean')).write_text(q)
    ans=run(audit,['lean',audit+'.lean'])
    for name in names:
        ax=[l for l in ans.splitlines() if l.startswith("'"+name+"' ")]
        assert len(ax)==1,(name,ax)
        a=[] if 'does not depend on any axioms' in ax[0] else ax[0].split('[')[1].split(']')[0].split(', ')
        assert set(a)<={'propext','Classical.choice','Quot.sound'},ax
        dep=', '.join(a) or 'none'
        if m in old: assert prev[name]==dep,(name,dep)
        allnames.append(('reused' if m in old else 'new',str(f),name,dep))
assert len({n for _,_,n,_ in allnames})==len(allnames)
(target/'axioms.tsv').write_text('status\tsource\ttheorem\taxioms\n'+''.join('\t'.join(row)+'\n' for row in allnames))
for key,group in [('inherited',old),('binary',new1),('split',new2)]:
    report=run('kernel-'+key,['leanchecker','-v']+group)
    assert set(re.findall(r'^replaying (\S+)',report,re.M))==set(group)
for key in ['new','reused']:
    print(key,sum(r[0]==key for r in allnames))
print('PASS',len(mods),'modules',len(allnames),'public named theorems')
