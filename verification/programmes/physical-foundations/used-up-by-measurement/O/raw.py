"""Check on the raw rule in three dimensions: X(t+2,r) = ((sum of six neighbours at t+1 + 1)//3 - X(t,r)) mod 2.
(1) the two-device chain, all in one rod; (2) the one-device observer with the choice made by hand; (3) start states outside the rod random."""
import numpy as np, itertools, sys
from chain import starts, expected
def bg(t,x,y): return (t//2+x+y)%2
def C(n,z): return (2<=z and z+3<=n and (n-z)%6==3) or (z<=-2 and 3<=z+n and (n+z)%6==3) or (abs(z)==1 and n%2==0) or (z==0 and n%6==1)
def D(n,z): return (z<=-2 and 0<=z+n and (n+z)%6==0) or (z==-1 and n%2==1) or (z==0 and n%6==4)
X0,Y0=9,5; NX,NY=16,12                       # columns x=-9..6, y=-5..6
def world(T,H,ta,tb,tm,two=True,noise=None,rod=None):
    L=2*T+H+30; L+=L%2; z0=T+12; X=np.zeros((2,NX,NY,L),np.int8)
    xs=np.arange(NX)-X0; ys=np.arange(NY)-Y0
    for t in (0,1): X[t]=((t//2+xs[:,None]+ys[None,:])%2)[:,:,None]
    if noise is not None:
        for x in range(NX):
            for y in range(NY):
                if not (rod[0]<=x-X0<=rod[1] and rod[2]<=y-Y0<=rod[3]): X[:,x,y]=noise.integers(0,2,(2,L))
    def flip(t,x,y,z): X[t,x+X0,y+Y0,z+z0]^=1
    for t in (0,1):
        for z in range(-4,5):
            if t%2==0 and z==0:
                flip(t,0,1,0)
                if two: flip(t,-4,1,H)
            if C(t,z):
                flip(t,1,1,z)
                if two: flip(t,-5,1,H+z)
            if D(t,z):
                flip(t,1,0,z)
                if two: flip(t,-5,2,H+z)
            if D(t,-z):
                flip(t,2,1,z)
                if two: flip(t,-6,1,H+z)
    for t in ta: flip(0,-2,1,-t); flip(1,-2,1,1-t)
    for t in tb: flip(0,-1,2,t); flip(1,-1,2,t-1)
    for t in tm: flip(0,-3,0,H+t); flip(1,-3,0,H+t-1)
    return X,z0
def step(X):
    u=X[1]; s=sum(np.roll(u,d,a) for a in (0,1,2) for d in (1,-1))
    return np.stack([u,((s+1)//3-X[0])%2])
def watch(X,z0,T,cells,hand={},loose=None):
    out=[[] for _ in cells]
    for n in range(T):
        for i,(x,y,z) in enumerate(cells):
            if X[0,x+X0,y+Y0,z+z0]!=bg(n,x,y): out[i].append(n)
        for (x,y,z) in hand.get(n+1,()): X[1,x+X0,y+Y0,z+z0]^=1
        X=step(X)
    return out
if __name__=='__main__':
    rng=np.random.default_rng(3); H=60; bad=0
    for k in range(6):
        cyc=[(int(r[0]),int(r[1]),int(r[2]),tuple(int(v) for v in r[3:])) for r in rng.integers(0,2,(2,7))]
        X,z0=world(530,H,*starts(cyc)); f,g=watch(X,z0,530,[(-1,1,0),(-3,1,H)]); ef,eg=expected(cyc)
        ok=f==ef and g==eg; bad+=not ok
        print(cyc,'answers',f,'acts',g,'ok' if ok else ('BAD',ef,eg))
    print('chain on the raw rule: bad',bad,'of 6')
    # one device, choice by hand, two cycles, all 64; code of hand.py (slots 12 ticks, cycles 60 ticks, height -5)
    for noisy in (0,1):
        bad=0
        for h in itertools.product(itertools.product((0,1),repeat=3),repeat=2):
            tb=[];hand={};E=[]
            for j,(c,y0,y1) in enumerate(h):
                t0=30+60*j; tb+=[t0+12*y0,t0+12*(2+y1)]
                for s in (2*c,2*c+1): hand.setdefault(t0+12*s+2*j-5,[]).append((-2,1,-5))
                E.append(t0+2*j+12*(2*c+(y0,y1)[c])+1)
            X,z0=world(150,0,[],tb,[],False,np.random.default_rng(5) if noisy else None,(-3,3,-1,3))
            f,=watch(X,z0,150,[(-1,1,0)],hand); bad+=f!=E
        print('one device, choice by hand, raw rule,','random outside the rod' if noisy else 'stripes outside',': bad',bad,'of 64')
