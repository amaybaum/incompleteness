"""Offline replay with Lean 4.33.0 on PATH. From the package root:
python3 production/replay.py NEW-DIR
Maintainer form: NEW-DIR --meter TAG Module ... (append clean modules).
"""
import sys,os,subprocess,hashlib,shutil,re,csv
from pathlib import Path as P
assert __debug__
os.umask(0o077)
root=P(__file__).resolve().parents[1]
output=P(sys.argv[1]).resolve()
os.chdir(root)
live=len(sys.argv)>2
assert not live or sys.argv[2]=='--meter'
output.mkdir(parents=True,exist_ok=live)
obj=output/'build'; obj.mkdir(exist_ok=live)
os.environ.update(LEAN_PATH=str(obj),LEAN_NUM_THREADS='2')
def sha(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
def run(tag,*args):
 cmd=([sys.executable,str(root/'meter.py'),'lean',sys.argv[3]] if live else [])+list(args)
 r=subprocess.run(cmd,cwd=obj,capture_output=True,text=True)
 s=r.stdout+r.stderr
 (output/(tag+'.txt')).write_text(s)
 if r.returncode or 'warning:' in s:raise RuntimeError((tag,s[:1700]))
 return s
if not (output/'toolchain.txt').exists():assert 'version 4.33.0,' in run('toolchain','lean','--version')
pool={}
for d in ['priors','lean','trit','op','effect']:
 for p in P(d).glob('*.lean'):
  assert p.stem not in pool,p
  pool[p.stem]=p
targets=sys.argv[4:] if live else P('modules.txt').read_text().splitlines()
order={}
def visit(m):
 if m in order:return
 f=pool[m]; s=f.read_text()
 assert not re.search(r'\b(axiom|sorry|admit|unsafe|native_decide|extern|implemented_by|run_cmd)\b',s),f
 deps=[]
 for ln in s.splitlines():
  if ln.startswith('import '):
   a,=ln[7:].split()
   if a not in ('Std','Init'):visit(a);deps.append(a)
 order[m]=deps
for m in targets: visit(m)
pins={P(f).stem:h for h,f in (l.split() for l in P('priors/PINS').read_text().splitlines())}
if not live:
 for ln in P('proofs.sha256').read_text().splitlines():
  dig,path=ln.split()
  assert sha(path)==dig
inv=output/'inventory';inv.mkdir(exist_ok=live)
built=[]
def filesrc(m):return pool[m]
for m,deps in order.items():
 p=pool[m]; raw=p.read_text()
 if p.parent.name=='priors':assert pins[m]==sha(p)
 mark=inv/(m+'.tsv')
 if mark.exists():
  assert live and sha(obj/p.name)==sha(p) and sha(obj/(m+'.olean'))==(inv/(m+'.pin')).read_text()
  continue
 print('clean',m,flush=True)
 shutil.copyfile(p,obj/p.name)
 run(m,'lean','-o',m+'.olean',p.name)
 names=[]
 ns=[]
 for ln in raw.splitlines():
  if ln.startswith('namespace '):ns.append(ln.split()[1])
  if ln.startswith('end ') and ns and ln.split()[1]==ns[-1]:ns.pop()
  k=re.match(r'^(?:@\[[^\]]+\] )?(?:(?:private|noncomputable|protected) )?(theorem|lemma|def|inductive|structure|abbrev) ([^\s(:{]+)',ln)
  if k and (k[1] in ['theorem','lemma'] or m=='Nodes' or p.parent.name!='priors'):
   names.append((k[1],'.'.join(ns+[k[2]])))
 if p.parent.name=='priors':
  names=[('construction' if m=='Nodes' else 'theorem',x.split('\t')[2]) for x in P('priors/INHERITED.tsv').read_text().splitlines()[1:] if P(x.split('\t')[1]).stem==m]
 assert names,m
 name='Sig_'+m
 (obj/(name+'.lean')).write_text('import '+m+'\n'+''.join('#check '+n+'\n#print axioms '+n+'\n' for _,n in names))
 res=run(name,'lean',name+'.lean')
 rows=[]
 for typ,n in names:
  s,=[l for l in res.splitlines() if l.startswith("'"+n+"' ")]
  ax=[] if 'does not depend on any axioms' in s else s.split('[',1)[1].split(']',1)[0].split(', ')
  if p.parent.name=='priors':
   expected,=[row.split('\t')[3] for row in P('priors/INHERITED.tsv').read_text().splitlines() if row.split('\t')[2]==n]
   assert expected==(', '.join(ax) or 'none'),(n,expected,ax)
  assert set(ax)<={'propext','Classical.choice','Quot.sound'},(n,ax)
  rows.append('\t'.join(('inherited' if p.parent.name=='priors' else 'new',str(p),typ,n,', '.join(ax) or 'none',','.join(deps))))
 (inv/(m+'.pin')).write_text(sha(obj/(m+'.olean')))
 mark.write_text('\n'.join(rows)+'\n')
 built.append(m)
for m in order:
 if not (inv/(m+'.kernel')).exists():
  proof=run('Replay_'+m,'leanchecker','-v',m)
  assert 'replaying '+m in proof.splitlines(),m
  (inv/(m+'.kernel')).write_text(sha(output/('Replay_'+m+'.txt')))
rows=[line for v in sorted(inv.glob('*.tsv')) for line in v.read_text().splitlines()]
assert len(rows)==len(set(line.split('\t')[3] for line in rows))
(output/'inventory.tsv').write_text('status\tsource\tkind\tname\taxioms\timports\n'+'\n'.join(rows)+'\n')
if not live:
 assert (output/'inventory.tsv').read_bytes()==P('INVENTORY.tsv').read_bytes()
 assert set(order)=={P(l.split()[1]).stem for l in P('proofs.sha256').read_text().splitlines()}
print('Built',built,'Inventory entries',len(rows))
