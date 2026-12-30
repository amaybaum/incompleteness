"""re-verifies every computed claim of REPORT.md (W2). < 60 s"""
import numpy as np, subprocess, itertools, os, re
from collections import Counter
from raw import f as rstep, bg
from sparse import run, step, movers
from patch import patch
import find
H=os.path.dirname(os.path.abspath(__file__)); os.chdir(H); ok=[]
def T(name,c,info=''): ok.append(bool(c)); print('ok  ' if c else 'FAIL',name,info,flush=True)
sh=lambda c:subprocess.run(c,shell=True,capture_output=True,text=True).stdout
for n in('multi','rod'): sh(f'g++ -O3 -o {n} {n}.cpp')
# 1 background, raw rule
s=(12,12,140)
T('striped background solves the raw rule at all 4 phases',all((rstep(bg(t-1,s),bg(t,s))[1]==bg(t+1,s)).all() for t in range(4)))
S=lambda c:sum(np.roll(c,i,a) for a in range(3) for i in(1,-1))
T('S takes only the values 2 and 4',set(np.unique(np.concatenate([S(bg(t,s)).ravel() for t in range(4)])))=={2,4})
T('control: 0,0,1,1 in time without the checkerboard is not a solution',(rstep(np.zeros(s,int),np.ones(s,int))[1]!=1).any())
# 2 single errors, raw rule
g=True
for ph,x,y,z in itertools.product(range(4),(0,1),(0,1),(0,1)):
    p,c=bg(ph-1,s),bg(ph,s); c[4+x,4+y,60+z]^=1
    for t in range(1,60):
        p,c=rstep(p,c); g&=sorted(map(tuple,np.argwhere(c!=bg(ph+t,s))))==[(4+x,4+y,60+z-t),(4+x,4+y,60+z+t)]
T('all 32 single errors: exactly the two cells z0+t, z0-t are wrong, 59 ticks',g)
# 3 deviation rule: complete local check + raw against sparse program
fr=lambda S:(S+1)//3%2
g=all((fr(sum(zz)+sum(ss))!=fr(2*v+4*(1-v)))==((n:=sum(a!=v for a in zz))>(k:=sum(a==v for a in ss)) or k>=n+3)
  for v in(0,1) for zz in itertools.product((0,1),repeat=2) for ss in itertools.product((0,1),repeat=4))
T('deviation rule d_new = d_old xor (n>k or k>=n+3): all 128 local cases',g)
rng=np.random.default_rng(3); g=True; box=True; cnt=[]
for _ in range(4):
    e=rng.integers(0,2,(2,3,3,3)); q=[{tuple(a+(4,4,60)) for a in np.argwhere(e[i])} for i in(0,1)]
    p,c=bg(0,s),bg(1,s)
    for a,Q in((p,q[0]),(c,q[1])):
        for u in Q: a[u]^=1
    P,C=q
    for t in range(1,56):
        p,c=rstep(p,c); P,C=step(P,C); d=set(map(tuple,np.argwhere(c!=bg(1+t,s)))); g&=d==C; box&=all(4<=a<=6 and 4<=b<=6 for a,b,_ in d)
    cnt.append(len(C))
T('raw 3-D program and sparse program agree cell by cell on random 3x3x3 blobs',g,cnt)
T('damage never leaves the 3x3 columns it started in',box)
# 4 several errors
o=sh('./multi 2 24 2 120')
T('pairs, same and neighbouring columns, distance < 24, two slices: all leave','leaves         4560' in o and 'grows' not in o)
o=sh('./multi 3 3 3 80'); m=re.findall(r'grows\s+(\d+)',o); T('triples in 3x3x3 x two slices: 256 of 2925 grow',m==['256'] and '2925' in o)
r=Counter()
for col in((0,0),(1,0)):
  for z in range(-12,13):
    for t0 in(0,1):
      p,c=run([(0,0,-1)],[(0,0,0)],80,{t0:[(*col,z)]}); 
      if (0,0,z) in ((0,0,0),) and t0==0 and col==(0,0): r['hits bit']+=1; continue
      n=len(c); r['grows' if n>8 else 'leaves']+=1
      if n>8: r[f'grow at column {col} z {z} slice {t0}']+=1
T('one message bit + one error (100 places): a few start an emitter',0<r['grows']<=8,dict(r))
bits=[0,-16,-24,-40]; far=run([(0,0,u-1) for u in bits],[(0,0,u) for u in bits],120,{0:[(0,0,60)]})
T('message passes an earlier error: all bits late by 2, spacing kept (last entry: the error mover ahead)',set(u-2 for u in bits)<=set(m[2] for m in movers(*far,120)),[m[2] for m in movers(*far,120)])
# 5 side B: the same line cannot sit between silent walls
T('periodic boxes: blinking line with silent walls UNSAT',all(find.solve(a,b,z,t,tl=10)=='UNSAT' for a,b,z,t in((4,4,2,4),(6,6,4,8),(8,8,4,12),(8,8,2,12))))
T('open patch |x|+|y|<=5, 7 layers, 16 slices: UNSAT (hence impossible in Z^3)',patch(5,7,16)=='UNSAT')
T('open patch 6/7/12 UNSAT; control: walls {0,2,3,4,6} SAT',patch(6,7,12)=='UNSAT' and patch(6,7,12,allowed=(0,2,3,4,6))=='SAT')
# local classification: lasting flip of ANY side cell harmless
good=set()
for b in itertools.product((0,1),repeat=6):
    if all(fr(sum(b))==fr(sum(b)+1-2*b[i]) for i in range(4)): good.add((sum(b),sum(b[:4])))
T('side errors harmless iff S in {0,3,6} or (S=2, sides 0) or (S=4, sides 4)',good=={(S,k) for S in(0,3,6) for k in range(5) if 0<=S-k<=2}|{(2,0),(4,4)},sorted(good))
# 6 rod2, two programs
P=np.loadtxt('../MAIN/rod2.txt',skiprows=1).astype(int).reshape(4,5,5,4); np.savetxt('rod2flat.txt',P.reshape(-1),fmt='%d')
o=sh('./rod 400 rod2flat.txt'); print(o); T('rod2, both sublattices, two layers around: 1296 = 800 stay + 32 leave + 464 grow',all(x in o for x in('bounded, stays near      800','grows                    464','leaves                   32')))
sh('g++ -O3 -o v4singles ../V4/singles.cpp -I../V4'); open('r2.in','w').write('5 5 4 4\n'+' '.join(map(str,P.reshape(-1)))+'\n')
o=sh('./v4singles < r2.in'); print(o.strip()); m=re.search(r'singles (\d+): bounded (\d+)',o); T('opponent program on rod2 (one sublattice, one layer around): half of my numbers',m and (int(m[1]),int(m[2]))==(392,192))
# 7 Lean
o=sh('lean Stripe.lean')
T('Lean file: no error, no sorry, standard axioms',o.count('depends on axioms: [propext, Classical.choice, Quot.sound]')==8 and 'error:' not in o and 'sorry' not in o)
print('all as expected' if all(ok) else 'NOT AS EXPECTED')
