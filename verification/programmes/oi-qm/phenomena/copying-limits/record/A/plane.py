# independent raw check of the plane reader: full 3-D rule, finite apparatus, arbitrary junk outside the light cone
import numpy as np
def step(P,C):
    s=sum(np.roll(C,d,a) for a in range(3) for d in(1,-1)); return P^((s>=2)&(s<=4))
rng=np.random.default_rng(5)
def F(k): return (k>=2)&(k<=4)
def run(n,m,junk,drop=None):
    pad=5; Z=11; z0=5; X=n+2*pad; Y=m+2*pad
    P=rng.integers(0,2,(Z,X,Y)).astype(bool) if junk else np.zeros((Z,X,Y),bool); C=rng.integers(0,2,(Z,X,Y)).astype(bool) if junk else P.copy()
    # known region: everything within distance 3 (max norm in the plane) of the pattern, layers -5..5
    b=slice(pad-3,pad+n+3),slice(pad-3,pad+m+3)
    for z in range(-5,6):
        P[z0+z][b]=False;C[z0+z][b]=False
    lay=[(2,0),(2,1),(3,0),(-2,0)]
    for i,(z,s) in enumerate(lay):
        if i!=drop: (C if s else P)[z0+z][b]=True
    p=rng.integers(0,2,(n,m)).astype(bool);c=rng.integers(0,2,(n,m)).astype(bool); d=slice(pad,pad+n),slice(pad,pad+m)
    P[z0][d]=p;C[z0][d]=c
    k=np.pad(c,1).astype(int); k=(k[2:,1:-1]+k[:-2,1:-1]+k[1:-1,2:]+k[1:-1,:-2]); q=p^F(k)
    H=[P,C]
    for t in range(3): H.append(step(H[-2],H[-1]))
    o,w=H[-2],H[-1]
    return [np.array_equal(~o[z0+2][d],c),np.array_equal(o[z0-1][d],q),np.array_equal(~w[z0+3][d],c),np.array_equal(w[z0-2][d],q)]
if __name__=="__main__":
    ok=all(all(run(n,m,True)) for n in range(1,9) for m in range(1,9) for _ in range(20)); print("plane reader, 1280 random patterns with junk outside:",ok)
    print("controls, one layer left out:",[run(6,6,True,i) for i in range(4)])
