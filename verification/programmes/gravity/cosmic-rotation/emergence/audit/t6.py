from core import *
import itertools
# which PAIRS of +-1 errors ignite the flat vacuum?  sites on both slices, same causal parity as (0,0,0; slice b)
N=48;c=N//2
def grow(errs,T=44,q=1000,base=500):
    a=np.full((N,)*3,base);b=a.copy()
    for sl,(x,y,z),d in errs: (a,b)[sl][c+x,c+y,c+z]+=d
    s=Sim(q,a,b,0); s.to(T); return int((s.b!=base).sum()+(s.a!=base).sum())
ign={}
for sl in (0,1):
  for r in itertools.product(range(0,4),repeat=3):
    if not (r[0]>=r[1]>=r[2]): continue
    if sl==1 and r==(0,0,0): continue
    if (sum(r)+(1-sl))%2: continue
    for d in (1,-1):
        g=grow([(1,(0,0,0),1),(sl,r,d)]); ign[(sl,r,d)]=g
print({k:v for k,v in ign.items()})
print('single 3:',grow([(1,(0,0,0),3)]),' single -3:',grow([(1,(0,0,0),-3)]))
