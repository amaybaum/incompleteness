"""Own check of W8: wrong cells with share r everywhere; a random block of side ~0.9/sqrt(r) sets off a front in calm zeros, no block does not; without wrong cells nothing leaves the box. Raw rule, one array, periodic box."""
import numpy as np, sys
g=np.random.default_rng(3); N,D,r=128,70,.004; s=14
def step(p,c):
    n=sum(np.roll(c,d,a) for a in range(3) for d in(1,-1)); return c,p^((n>=2)&(n<=4)).astype(np.uint8)
def run(r,seed,T):
    p,c=[(g.random((N,)*3)<r).astype(np.uint8) for _ in(0,1)]; b=slice(N//2-s//2,N//2+s//2)
    if seed:
        for x in(p,c): x[b,b,b]=g.integers(0,2,(s,)*3)
    out=[]
    for t in range(T):
        p,c=step(p,c)
        if t%50==49:
            q=(p|c); k=slice(N//2-5,N//2+5); out.append(q[N//2+45:N//2+55,k,k].mean())     # 50 cells away
    return max(out),out
a=[run(r,1,420)[0] for _ in range(6)]; b=[run(r,0,420)[0] for _ in range(6)]; c=run(0,1,420)[0]
print("activity 50 cells away, block:",np.round(a,3),"none:",np.round(b,3),"block without wrong cells:",c)
print("all as expected" if min(sorted(a)[1:])>.2 and max(b)<.05 and c==0 else "UNEXPECTED")
