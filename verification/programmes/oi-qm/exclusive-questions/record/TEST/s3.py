# independent check of the step-3 writings: run the law forward on a closed lattice with random numbers, read only the region
import numpy as np, random
from s import search, pair
L=21
for q in (2,3,5):
    z=search(3,q,3,60,random.Random(4)); w2,w1=z[1],z[2]; regs=[]
    for w in (w2,w1):
        a,b=pair(w,3,q); regs.append(set(a)|set(b)); ok=True; bad=False
        for s in range(5):
            g=np.random.default_rng(s); u0=g.integers(0,q,(L,)*3); u=u0; v=g.integers(0,q,(L,)*3)
            for _ in range(3): u,v=(sum(np.roll(u,k,i) for i in range(3) for k in (1,-1))-v)%q,u
            read=(sum(c*int(v[n]) for n,c in a.items())-sum(c*int(u[n]) for n,c in b.items()))%q
            want=sum(c*int(u0[n]) for n,c in w.items())%q; ok&=read==want
            n0=next(iter(a)); bad|=(read-a[n0]*int(v[n0]))%q!=want
        print("q",q,"weight at record",w[(0,0,0)],"region",len(regs[-1]),"known digits used",len(w)-1,"reads x + known:",ok,"| control (one cell left out) fails:",bad)
    print("   regions disjoint:",not regs[0]&regs[1],"largest coordinate",max(abs(c) for r in regs for n in r for c in n))
