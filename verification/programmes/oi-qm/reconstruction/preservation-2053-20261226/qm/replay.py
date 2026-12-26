"""Offline 4.33.0 verification. Usage from package root: python3 replay.py NEW_DIR.
For incremental collection only, supply specific primary file paths after the directory.
The default always starts with an empty directory. The build does not use prebuilt project files."""
import os,sys,time,resource,json,hashlib,subprocess,re,shutil,csv
from pathlib import Path as P
if not __debug__ or len(sys.argv)<2: raise SystemExit(__doc__)
os.umask(0o077)
out=P(sys.argv[1]).resolve()
os.chdir(P(__file__).resolve().parent)
collect=bool(sys.argv[2:])
out.mkdir(parents=True,exist_ok=collect)
obj=out/'build'
obj.mkdir(exist_ok=collect)
os.environ['LEAN_PATH']=str(obj)
os.environ['LEAN_NUM_THREADS']='2'
def cpu():
 c=resource.getrusage(resource.RUSAGE_CHILDREN)
 return c.ru_utime+c.ru_stime
def run(tag,*args):
 start,t=cpu(),time.perf_counter()
 p=subprocess.run(args,cwd=obj,capture_output=True,text=True,timeout=150)
 s=(p.stdout+p.stderr).replace(str(obj)+'/', '')
 (out/(tag+'.txt')).write_text(s)
 with open(out/'time.jsonl','a') as log:
  print(json.dumps(dict(tag=tag,args=args,exit=p.returncode,cpu=round(cpu()-start,6),wall=round(time.perf_counter()-t,4))),file=log)
 if p.returncode or 'warning:' in s:
  raise AssertionError((tag,s[:1200]))
 return s
def sha(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
def lines(f):return P(f).read_text().splitlines()
def table(f):return list(csv.DictReader(open(f),delimiter='\t'))
def pinfile(f):return {path:d for d,path in [r.split() for r in lines(f)]}
pins=pinfile('prior/PINS')
history={P(r['source']).name:r['sha256'] for r in table('seal/lean-sources.tsv') if r['record']=='S'}
ax={r['theorem']:r['axioms'] for r in table('prior/STRUCTURE.tsv')}
if not collect:
 full=pinfile('proofs.sha256')
 for p,d in full.items(): assert sha(p)==d,p
targets=[P(p) for p in (sys.argv[2:] if collect else lines('modules.txt'))]
pool={}
for d in ['prior','extension','geometry','operations','comparison','trit']:
 for p in P(d).glob('*.lean'):
  assert p.stem not in pool,(p,pool.get(p.stem))
  pool[p.stem]=p
ordered={}
def order(p):
 if p.stem in ordered:return
 assert pool[p.stem]==p,p
 s=p.read_text()
 assert not re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|run_cmd|extern|implemented_by)\b',s),p
 for row in s.splitlines():
  if re.match('^import ',row):
   m=re.fullmatch(r'import (\w+)\s*',row).group(1)
   if m!='Std':order(pool[m])
 ordered[p.stem]=p
for t in targets:order(t)
if not (out/'toolchain.txt').exists():
 assert 'version 4.33.0,' in run('toolchain','lean','--version')
listing=out/'inventories'
listing.mkdir(exist_ok=True)
new=[]
for m,p in ordered.items():
 old=p.parts[0]=='prior'
 if old:assert sha(p)==pins[str(p)]==history[p.name],p
 inv=listing/(m+'.tsv')
 if inv.exists():
  assert collect and sha(obj/p.name)==sha(p)
  assert (listing/(m+'.hash')).read_text()==sha(obj/(m+'.olean'))
  if not old and not any('replaying '+m in file.read_text().splitlines() for file in out.glob('kernel-*.txt')): new.append(m)
  continue
 shutil.copyfile(p,obj/p.name)
 print(m,round(cpu(),3),flush=True)
 run(m,'lean','-o',m+'.olean',p.name)
 raw=p.read_text()
 namespace,=set(re.findall(r'^namespace ([\w.]+)',raw,re.M))
 thms=[namespace+'.'+t for t in re.findall(r'^(?:@\[[^\]]+\] )?(?:theorem|lemma) ([^\s(:]+)',raw,re.M)]
 structural=(m=='Nodes')
 if structural:
  assert not thms
  thms=[namespace+'.'+t for t in re.findall(r'^def ([^\s(:]+)',raw,re.M)]
 assert thms and (old or not re.search(r'^(?:private|protected|noncomputable) (?:lemma|theorem) ',raw,re.M)),p
 q='Types_'+m
 (obj/(q+'.lean')).write_text('import '+m+'\n'+''.join('#check '+n+'\n#print axioms '+n+'\n' for n in thms))
 shutil.copyfile(obj/(q+'.lean'),out/(q+'.lean'))
 stdout=run(q,'lean',q+'.lean')
 dest=[]
 for n in thms:
  line,=[l for l in stdout.splitlines() if l.startswith("'"+n+"' ")]
  ds=[] if 'does not depend on any axioms' in line else line.split('[',1)[1].split(']',1)[0].split(', ')
  assert set(ds)<={'propext','Quot.sound','Classical.choice'},(n,ds)
  a=', '.join(ds) or 'none'
  if old:assert ax[n]==a,(n,ax[n],a)
  dest.append('\t'.join(('inherited' if old else 'structure' if structural else 'new',str(p),n,a)))
 if not old:new.append(m)
 (listing/(m+'.hash')).write_text(sha(obj/(m+'.olean')))
 inv.write_text('\n'.join(dest)+'\n')
if new:
 group='kernel-'+new[0]
 call=run(group,'leanchecker','-v',*new)
 assert set(re.findall(r'^replaying (\S+)',call,re.M))==set(new),call[:1200]
allrows=[r for f in sorted(listing.glob('*.tsv')) for r in lines(f)]
assert len(allrows)==len(set(x.split('\t')[2] for x in allrows))
(out/'EVIDENCE.tsv').write_text('status\tsource\ttheorem\taxioms\n'+'\n'.join(allrows)+'\n')
if not collect:
 assert set(full)=={str(p) for p in ordered.values()}
 assert sorted(allrows)==sorted(lines('EVIDENCE.tsv')[1:])
print('Completed with',len(allrows),'named declarations. Replayed',new,'CPU',round(cpu(),3))
