"""Clean, local Lean 4.33.0 replay of the three modules. Supply a new output path."""
from pathlib import Path
import os, sys, subprocess, time, csv, re, hashlib, resource, json
if not __debug__ or len(sys.argv)!=2: raise SystemExit("Use python3 replay_lean.py NEW_OUTPUT with assertions enabled.")
os.umask(0o077)
base=Path(__file__).resolve().parent
out=Path(sys.argv[1]).resolve()
out.mkdir(parents=True,exist_ok=False)
obj=out/'build'
obj.mkdir()
os.environ['LEAN_PATH']=str(obj)
os.environ['LEAN_NUM_THREADS']='2'
def cpu():
    p=resource.getrusage(resource.RUSAGE_CHILDREN)
    return p.ru_utime+p.ru_stime
def run(tag,*cmd):
    print(tag,flush=True)
    t,w=cpu(),time.monotonic()
    c=subprocess.run(cmd,cwd=obj,capture_output=True,text=True,timeout=35)
    with (out/'time.jsonl').open('a') as f:
        print(json.dumps(dict(task=tag,cpu=round(cpu()-t,5),wall=round(time.monotonic()-w,5),exit=c.returncode)),file=f)
    answer=(c.stdout+c.stderr).replace(str(obj)+'/','')
    (out/(tag+'.txt')).write_text(answer)
    if c.returncode or 'warning:' in answer:
        raise RuntimeError(tag+' '+answer[:750])
    return answer
assert 'version 4.33.0,' in run('toolchain','lean','--version')
srcs=['formal/N1.lean','bounds/Mask.lean','bounds/Enclosing.lean']
names=[]
audit=[]
with (out/'sources.sha256').open('w') as sig:
    for p in srcs:
        v=(base/p).read_bytes()
        print(hashlib.sha256(v).hexdigest()+'  '+p,file=sig)
        m=Path(p).stem
        names.append(m)
        s=v.decode('utf8')
        assert not re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|run_cmd|extern)\b',s)
        assert re.findall('^namespace (\\S+)',s,re.M)==[m]
        (obj/(m+'.lean')).write_bytes(v)
        run(m,'lean','-o',m+'.olean',m+'.lean')
        thms=[m+'.'+x for x in re.findall(r'^theorem (\S+)',s,re.M)]
        assert thms
        q='import '+m+'\n'+''.join(f'#check {t}\n#print axioms {t}\n' for t in thms)
        check='Audit'+m
        for d in [obj,out]: (d/(check+'.lean')).write_text(q)
        rep=run(check,'lean',check+'.lean')
        for t in thms:
            lines=[l for l in rep.splitlines() if l.startswith("'"+t+"' ")]
            assert len(lines)==1,(t,lines)
            ax=[] if 'does not depend on any axioms' in lines[0] else lines[0].split('[',1)[1].split(']',1)[0].split(', ')
            assert set(ax)<={'propext','Classical.choice','Quot.sound'},(t,ax)
            audit.append((p,t,', '.join(ax) or 'none'))
        print(m,len(thms))
assert len(set(t for _,t,_ in audit))==len(audit)
(out/'axioms.tsv').write_text('source\ttheorem\taxioms\n'+''.join('\t'.join(row)+'\n' for row in audit))
r=run('kernel','leanchecker','-v',*names)
assert set(re.findall(r'^replaying (\S+)',r,re.M))==set(names)
print('PASS',len(names),'modules',len(audit),'public named theorems')
