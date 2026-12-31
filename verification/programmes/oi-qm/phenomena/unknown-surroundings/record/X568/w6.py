import numpy as np,sys
r=np.random.default_rng(4)
def step(o,X):
    m=np.zeros(X.shape,np.uint8)
    for a in(1,2,3): m+=np.roll(X,1,a)+np.roll(X,-1,a)
    return o^((m>=2)&(m<=4))
R={0:("100","0.0","001"),1:("111","0.0","111"),2:("001","0.0","100"),3:("101","1.1","101")}
Z=24;N=8;W=60
def ringstart(p_h,W=W,lo=0,hi=Z-1,N=N):
    P=[]
    for _ in(0,1):
        A=(r.random((W,N,N,Z))<p_h).astype(np.uint8)
        for z in range(lo,hi+1):
            for y in range(3):
                for x in range(3):
                    if R[z%4][y][x]!='.': A[:,2+x,2+y,z]=int(R[z%4][y][x])
            if z%4==3: A[:,3,3,z]=1
        P.append(A)
    return P
A,B=ringstart(.5); b=r.integers(0,2,(W,6),dtype=np.uint8); s=np.arange(0,Z,4); A[:,3,3,s]=b
A2=A.copy(); A2[:,3,3,8]^=1
o,n=A,B;o2,n2=A2,B; spread=set(); seen=[]
for t in range(2,400):
    o,n=n,step(o,n); o2,n2=n2,step(o2,n2); d=n!=n2
    spread|=set(map(tuple,np.argwhere(d)[:,1:])); seen.append(int(d.sum())//W)
print('endless ring, one stored bit reversed, 400 ticks, random outside: cells that ever differ:',spread,'pattern',seen[:6])
def H2(p): return 0 if p in(0,1) else float(-p*np.log2(p)-(1-p)*np.log2(1-p))
for p in(.5,.2,.05,.004):
    W2=40000 if p>.01 else 40000; h=r.random(W2)<p; # local world is enough: 7x7x9 box
    A,B=ringstart(p,W=4000); A[:,3,3,s]=r.integers(0,2,(4000,6)); b=A[:,3,3,s].copy(); S2=step(A,B)[:,3,3,s]
    e=float((S2!=b).mean()); print('hidden cells one with chance %.3f: s at tick 2 shows b in %.3f of the cases; information %.3f bit (1-H(p) = %.3f)'%(p,1-e,1-H2(e),1-H2(p)))
