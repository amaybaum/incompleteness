# exact integer check of the three-cell test (Gaussian integers as pairs of int64), bounds E1, E2
import numpy as np, itertools, math
from fractions import Fraction as F
def stab(n):                                  # affine subspace + phases i^l (-1)^q, amplitudes 0,1,i,-1,-i
    out=set()
    for k in range(n+1):
        for B in itertools.combinations(range(1,2**n),k):
            span=[0]
            for b in B: span+=[s^b for s in span]
            if len(set(span))<2**k: continue
            for o in range(2**n):
                for l in itertools.product(range(4),repeat=k):
                    pr=list(itertools.combinations(range(k),2))
                    for q in itertools.product((0,2),repeat=len(pr)):
                        v=[None]*2**n
                        for t in range(2**k):
                            T=[t>>j&1 for j in range(k)]
                            v[o^span[t]]=(sum(a*b for a,b in zip(l,T))+sum(c*T[i]*T[j] for c,(i,j) in zip(q,pr)))%4
                        f=next(x for x in v if x is not None)
                        out.add(tuple(None if x is None else (x-f)%4 for x in v))
    ph={None:0,0:1,1:1j,2:-1,3:-1j}
    return np.array([[ph[x] for x in v] for v in out])   # small integers: complex floats are exact here
S3,S2,S1=stab(3),stab(2),stab(1);print('toy states',len(S1),len(S2),len(S3))
def search(perm,name):
    o=S3[:,perm].reshape(-1,2,2,2);best=F(0);vis=F(1)
    for c in range(3):
        x=np.einsum('iab,jb->ija',np.moveaxis(o,c+1,1).reshape(-1,2,4),S2.conj())
        w=(abs(x[...,0])**2+abs(x[...,1])**2);w=np.rint(w).astype(int);z=np.conj(x[...,0])*x[...,1]
        m=np.rint(2*abs(z.real)+2*abs(z.imag)+abs(abs(x[...,0])**2-abs(x[...,1])**2)).astype(int)
        n3=(abs(S3)**2).sum(1).round().astype(int)[:,None];n2=(abs(S2)**2).sum(1).round().astype(int)[None]
        for a,b,d in set(zip(m.ravel(),w.ravel(),(n3*n2*np.ones_like(w)).ravel())):
            if b:
                best=max(best,F(int(a),int(b)))
                ex=F(int(a-b),int(d))
                if ex>0: vis=min(vis,F(1,4)/(F(1,4)+ex))
    print(name,'largest sum of means',best,'least visibility',vis)
search([0,1,2,3,4,5,7,6],'one decision:');search(list(range(8)),'none:')
# the test itself: psi=T(n,n,r); cell 2 read n, recorder read y
def test(rd):
    amp=[0,0]
    for c1 in(0,1):
        for c2 in(0,1): amp[c1]+=np.conj(rd[c1&c2])
    p,q=amp;w=int(abs(p)**2+abs(q)**2+.5);z=np.conj(p)*q
    return amp,w,[F(int(round(2*t)),w) for t in(z.real,z.imag)]+[F(int(round(abs(p)**2-abs(q)**2)),w)]
a,w,M=test((1,1j));print(a,'weight',F(w,16),M,'chances',[(1+abs(x))/2 for x in M],'sum',sum((1+abs(x))/2 for x in M))
a,w,M=test((1,0));print('recorder asked r: weight',F(w,8),M)
def e1(H): 
    h=0
    while 2**h<H:h+=1
    x=.5*4.**-h;return h,(x/(1+math.sqrt(1+x)))**2
for S in range(1,60):
    h,e=e1(math.comb(S,S//2));assert h<=max(S-1,0) and e>=.75*16.**-S and e>=1/(320*math.comb(S,S//2)**4)
for S in(2,3,4,6,8): print('S',S,'E1: h,eps',e1(math.comb(S,S//2)),'E2',1/(12*S))
for m in(2,3):
    e=1/(8*m);b=8/3*(math.sqrt(m)+m);print('E2 factor',m,2*math.sqrt(m)+b+2*(1+(1+b*e)*math.sqrt(m)))
