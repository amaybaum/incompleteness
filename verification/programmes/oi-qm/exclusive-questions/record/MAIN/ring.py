"""Coordinator's independent check: SM's ring with state-dependent links, one-digit starts (random fillings of all unknown digits; exact criterion on the sample)."""
import random
random.seed(3)
def step(n,b,q,link):
    L=len(n); g=lambda i:n[i%L]
    return [ (g(i-1)+(g(i+1) if (g(i+1)!=0 or not link) else g(i+2))-b[i])%q for i in range(L)], n
for q,L in((2,6),(2,9),(3,6),(3,8),(5,7)):
    for link in(True,False):
        A={};B={}
        for k in range(1500):
            n0=[random.randrange(q) for _ in range(L)]; b0=[random.randrange(q) for _ in range(L)]
            n0[-1]=0;n0[1]=1;n0[L-3]=0;b0[L-2]=0
            for x in range(q):
                for p in range(q):
                    n=list(n0);b=list(b0);n[0]=x;b[0]=p
                    for _ in range(2): n,b=step(n,b,q,link)
                    A.setdefault(tuple((n[i],b[i]) for i in(0,L-2)),set()).add((x,p))
                    B.setdefault(tuple((n[i],b[i]) for i in(L-1,1,2,3)),set()).add((x,p))
        print('q',q,'L',L,'state-dependent' if link else 'additive control','| pairs left open: ',max(map(len,A.values())),max(map(len,B.values())))
