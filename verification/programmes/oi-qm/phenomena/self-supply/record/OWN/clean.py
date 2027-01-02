"""Own check: completely unknown cells in a quarter of the stripe columns become exactly known by themselves (raw rounded rule, q=2, 3-D)."""
import numpy as np
rng=np.random.default_rng(11); K=8; Z=160; x,y,z=np.indices((K,K,Z)); bg=lambda t:(t//2+x+y)%2
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return C,((s+1)//3-P)%2
q=(x%2==0)&(y%2==0)
def run(mask,T):
    P,C=bg(0).copy(),bg(1).copy(); P=np.where(mask,rng.integers(0,2,P.shape),P);C=np.where(mask,rng.integers(0,2,C.shape),C)
    last=0; stray=0; w=abs(z-80)<=6
    for t in range(2,T+2):
        P,C=step(P,C); e=C!=bg(t)
        if (e&w).any(): last=t-1
        stray+=int((e&~q).sum())
    return last,stray
one=[run(q&(z==80+((x//2+y//2)%3)),60) for _ in range(40)]
print('one unknown cell in each quarter column, slightly different heights: last wrong tick within 6 cells of the middle:',max(o[0] for o in one),'; wrong cells in the other columns:',max(o[1] for o in one))
for L in(4,8,12):
    r=[run(q&(z>=80-L//2)&(z<80-L//2+L),60) for _ in range(40)]; print('L',L,'unknown cells per column: last wrong tick in the window',max(o[0] for o in r),'; other columns',max(o[1] for o in r))
adj=[run(((x==0)|(x==1))&(y==0)&(abs(z-80)<=1),60) for _ in range(60)]
print('control, two adjacent unknown columns (3 cells each): still wrong at the end in',sum(o[0]>=59 for o in adj),'of 60')
