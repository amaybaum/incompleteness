# OI's state-dependent ring rule (SM 3.1 line 110) as a store, q=2, exact over all starts; compare RAND and wave
import numpy as np
g=np.random.default_rng(1)
def make(k,N):
    n=N//2;s=np.arange(2**N);a=s&(2**n-1);b=s>>n   # a = x(t-1), b = x(t)
    if k=="RAND": return g.permutation(2**N)
    f=np.zeros_like(s);B=lambda i:(b>>(i%n))&1
    for i in range(n): f|=(B(i-1)^((B(i+1)|B(i+2)) if k=="OI-switch" else B(i+1)))<<i
    P=b|((a^f)<<n);assert len(np.unique(P))==2**N;return P
def ent(p): q=p[p>0];return -(q*np.log2(q)).sum()
for N in (8,10,12,14,16):
    for k in ("wave","OI-switch","RAND"):
        P=make(k,N);n=N//2;W=(np.arange(2**N)>>n)&1       # visible: site 0 now
        x=np.arange(2**N);out=[]
        for t in range(N+3): out.append(W[x]);x=P[x]
        dep=None;pat=np.zeros(2**N,int)
        for l in range(N+3):
            pat|=out[l]<<l;c=np.bincount(pat)
            if dep is None and ent(c/2**N)<l+1-1e-9: dep=l+1
        L=min(14,N);pp=np.zeros(2**N,int)
        for l in range(L+1): pp|=out[l]<<l
        c=np.bincount(pp,minlength=2**(L+1)).astype(float);h=1
        while h<len(c): c=c.reshape(-1,2*h);c=np.concatenate([c[:,:h]+c[:,h:],c[:,:h]-c[:,h:]],1).reshape(-1);h*=2
        bias=np.abs(c[2**L:]).max()/2**N
        x=np.arange(2**N);first={};best=0;cap=3000 if N<16 else 1500
        for t in range(1,cap+1):
            x=P[x]
            if t<2: continue
            v=abs(1-2*np.mean(W[x]!=W));best=max(best,v)
            for th in(.25,.5):
                if v>=th and th not in first: first[th]=t
        print("N",N,k,"| first dependent output",dep,"| best parity of up to",L,"earlier outputs %.3f"%bias,"| waiting: first tick with advantage",first,"best up to",cap,"%.2f"%best,flush=True)
