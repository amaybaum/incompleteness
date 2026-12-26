#!/usr/bin/env python3
"""Offline verification. Writes to a NEW directory. No Lake, no Git or network."""
import hashlib, json, os, pathlib, re, resource, shutil, subprocess, sys, time
from datetime import datetime, timezone
P=pathlib.Path
root=P(__file__).resolve().parent
os.chdir(root)
os.umask(0o077)
out=P(sys.argv[1] if len(sys.argv)>1 else 'replayed').resolve()
out.mkdir(parents=True,exist_ok=False)
obj=out/'build'
obj.mkdir()
os.environ['LEAN_PATH']=str(obj)
os.environ['LEAN_NUM_THREADS']='2'
if not __debug__:raise RuntimeError('Run without Python -O')
os.environ.pop('PYTHONOPTIMIZE',None)
def cpu():
    r=resource.getrusage(resource.RUSAGE_CHILDREN)
    return r.ru_utime+r.ru_stime
def run(kind,label,cmd,timeout=150):
    print(label,flush=True)
    start=datetime.now(timezone.utc).isoformat()
    t,c=time.perf_counter(),cpu()
    result=subprocess.run(cmd,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=timeout)
    with (out/'time.jsonl').open('a') as log:
        print(json.dumps(dict(kind=kind,label=label,start=start,elapsed=round(time.perf_counter()-t,4),
                              cpu=round(cpu()-c,4),exit=result.returncode)),file=log)
    text=result.stdout.replace(str(obj)+'/','').replace(str(root)+'/','')
    (out/(label+'.txt')).write_text(text)
    if result.returncode:
        print(text[-2800:]); raise RuntimeError(label)
    return text
ver=run('lean','toolchain',['lean','--version'])
assert 'version 4.33.0,' in ver,ver
modules='Exclusion Contacts Dichotomy Distill Join Threshold Family Quantum Wigner Maximal Factor Protocol Tests Projection Agreement'.split()
assert set(modules)=={p.stem for p in P('lean').glob('*.lean')}
spec=[]
for i,line in enumerate(P('legacy/SOURCES').read_text().splitlines()):
    digest,filename=line.split()
    f=P(filename)
    assert hashlib.sha256(f.read_bytes()).hexdigest()==digest
    spec.append(('Legacy'+str(i+1),f))
spec.extend((name,P('lean')/(name+'.lean')) for name in modules)
report=[]
for name,f in spec:
    data=f.read_text()
    assert not re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|run_cmd|extern)\b',data),f
    source=obj/(name+'.lean')
    shutil.copyfile(f,source)
    assert source.read_bytes()==f.read_bytes()
    run('lean',name,['lean','-R',str(obj),'-o',str(obj/(name+'.olean')),str(source)])
    ns=re.findall(r'^namespace (\w+)',data,re.M)
    assert len(ns)<=1
    names=['.'.join(ns+[t]) for t in re.findall(r'^theorem (\S+)',data,re.M)]
    assert names
    audit=obj/('Audit'+name+'.lean')
    audit.write_text('import '+name+'\n'+''.join(f'#check {t}\n#print axioms {t}\n' for t in names))
    cert=run('lean','Audit'+name,['lean','-R',str(obj),str(audit)])
    for t in names:
        lines=[s for s in cert.splitlines() if s.startswith("'"+t+"' ")]
        assert len(lines)==1,(t,lines)
        line=lines[0]
        if 'does not depend on any axioms' in line: ax=[]
        else:
            ax=line.split('[')[1].split(']')[0].split(', ')
            assert set(ax) <= {'propext','Classical.choice','Quot.sound'},(t,ax)
        report.append((str(f),t,', '.join(ax) or 'none'))
(out/'axioms.tsv').write_text('source\ttheorem\taxioms\n'+''.join('\t'.join(r)+'\n' for r in report))
for group,targets in [('current',modules),('prior',[n for n,f in spec if n.startswith('Legacy')])]:
    replay=run('lean','kernel-'+group,['leanchecker','-v',*targets])
    assert set(re.findall(r'^replaying (\S+)',replay,re.M))==set(targets)
for f in ['exclusion','trits','costs']:
    run('compute','check-'+f,[sys.executable,'checks/'+f+'.py'])
print('Completed',len(spec),'modules,',len(report),'named theorems, two named kernel replay groups and three exact check scripts.')
