# Return time of the additive neighbour law next = sum(neighbours) - before (mod q) on a D-dim torus.
# Claim (gcd(L,q)=1, m = order of q mod L): the period divides q*(q^(2m)-1) (2q.. inside for odd q), for every D.
import numpy as np, time
from math import gcd, lcm
rng=np.random.default_rng(1)
def step(a,b,q,D,law):
    s=sum(np.roll(b,1,k)+np.roll(b,-1,k) for k in range(D))
    if law: s=s+np.where(np.roll(b,1,0)==0,np.roll(b,2,1%D)*np.roll(b,1,1%D),0)   # control: not linear, no own value used
    return b,(s-a)%q
def period(q,L,D,law,cap):
    a=a0=rng.integers(0,q,(L,)*D); b=b0=rng.integers(0,q,(L,)*D)
    for t in range(1,cap+1):
        a,b=step(a,b,q,D,law)
        if (a==a0).all() and (b==b0).all(): return t
    return None
for q,L,D in((2,3,1),(2,7,1),(3,8,1),(2,3,3),(2,5,3),(2,7,3),(2,9,3),(2,15,3),(2,31,3),(3,4,3),(3,8,3),(3,13,3),(5,4,3),(5,6,3)):
    m=1
    while pow(q,m,L)!=1: m+=1
    B=q*(q**(2*m)-1); t0=time.time()
    P=lcm(*[p for p in [period(q,L,D,0,min(B,9000)) for _ in range(2)] if p] or [0])
    C=period(q,L,D,1,9000) if L**D<=4000 else '-'
    print("q",q,"L",L,"D",D,"m",m,"period",P,"bound",B,"divides",(B%P==0 if P else None),"1-D formula qL",q*L,"states",f"{q}^{2*L**D}","| changed law:",C,flush=True)
