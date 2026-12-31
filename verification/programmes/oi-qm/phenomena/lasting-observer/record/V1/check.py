"""Checks for the opponent report V1. Exact joint laws unless marked [random]. Second programs, written apart from slab.cpp / helper.cpp / area.py."""
import numpy as np, itertools, sys
from math import log, lgamma, exp
ln2=log(2); ok=True
def ck(name,v,info=''):
    global ok; ok&=bool(v); print(('ok   ' if v else 'FAIL ')+name,info)
def h(r): r=np.abs(np.asarray(r,float)); q=(1-r)/2; p=(1+r)/2; return ln2+p*np.log(p)+np.where(q>0,q*np.log(np.where(q>0,q,1)),0)
def J(p): p=np.asarray(p,float).ravel(); s=p[p>0]; return log(p.size)+(s*np.log(s)).sum()
lim=lambda d,b:(1-d)**2/(1-(1-d)**2)*2*b*ln2
bound=lambda n,b,d,m:(1-d)**(2*m)*2*n*ln2+lim(d,b)
# 1. raw rule in full 3-D on a 4x4x4 torus; errors on a small region; every error history enumerated, so the law is exact
N=4; rng=np.random.default_rng(1)
def tick(o,w): 
    m=sum(np.roll(w,s,a) for a in (1,2,3) for s in (1,-1)); return w,((m+1)//3-o)%2
worst=0;bad=0;cnt=0;fails=0
for R in ([(0,0,0),(0,0,1),(0,1,0)],[(1,1,1),(1,1,2),(1,2,1),(1,2,2)]):
    n=len(R); idx=tuple(np.array(R).T); S=set(R)
    b=len({tuple((np.array(r)+e)%N) for r in R for e in np.vstack([np.eye(3,dtype=int),-np.eye(3,dtype=int)])}-S)
    T=4 if n==3 else 4; H=np.array(list(itertools.product((0,1),repeat=n*T)),dtype=np.int8).reshape(-1,T,n)
    for d in (.6,.8,.95):
        wt=np.prod(np.where(H,d/2,1-d/2),axis=(1,2))
        for start in range(3):
            o=np.broadcast_to(rng.integers(0,2,(1,N,N,N)),(len(H),N,N,N)).astype(np.int8).copy(); w=np.broadcast_to(rng.integers(0,2,(1,N,N,N)),o.shape).astype(np.int8).copy()
            for t in range(T):
                o,w=tick(o,w); w=w.copy(); w[(slice(None),)+idx]^=H[:,t]
                key=np.zeros(len(H),int)
                for s in (o,w):
                    for k in range(n): key=key*2+s[(slice(None),)+R[k]]
                r=J(np.bincount(key,wt,4**n))/bound(n,b,d,(t+1)//2); worst=max(worst,r);bad+=r>1+1e-9;cnt+=1
ck('raw rule, region of 3 or 4 cells, b outer neighbours, even and odd ticks: never above the bound',bad==0,f'{cnt} cases, largest share {worst:.2f}')
# 2. assumptions
n,d=15,.1; P=np.zeros((n+1,)); P[0]=1        # irreversible: every cell takes the majority of the slice; only the number of wrong cells matters
binom=lambda k,q:exp(lgamma(n+1)-lgamma(k+1)-lgamma(n-k+1))*q**k*(1-q)**(n-k)
B=np.array([binom(k,d/2) for k in range(n+1)]); 
for t in range(1000): p=P[n//2+1:].sum(); P=(1-p)*B+p*B[::-1]
mean=(P*np.arange(n+1)).sum()/n
ck('voting law (irreversible), no outside: knowledge of order volume after 1000 ticks, reversible bound 0',2*n*h(1-2*mean)>.7*2*n*ln2,f'{2*n*h(1-2*mean)/(2*n*ln2):.3f} of 2n ln 2; bit wrong with probability {p:.1e}')
def flipmix(P,pat,q): return (1-q)*P+q*P[np.arange(P.size)^pat]
P=np.zeros(8);P[0]=1
for _ in range(400): P=flipmix(P,7,.25)       # all three cells flipped together or none; each cell alone sees an unbiased error d=1/2
ck('fully correlated errors: n-1 of n bits stay for ever',abs(J(P)-2*ln2)<1e-9)
d,pi=.3,np.array([.9,.1]); p=np.array([.0,1.])
for _ in range(300): p=(1-d)*p+d*pi
ck('biased errors, law = rest, no outside: 2nJ(pi) stays (Lean term is reached)',abs(J(p)-J(pi))<1e-9,f'J(pi)={J(pi):.3f} per value')
Q=np.zeros(8)
for N_ in range(8): Q[N_^(bin(N_).count('1')&1)]+=1/8     # d=1, outside foresees the errors and sends their parity
ck('outside that foresees the errors: J = ln 2 with d = 1, stated bound 0',abs(J(Q)-ln2)<1e-12)
# 3. sharpness
def reset_pipe(L,d,T):                        # one slice of L cells: shift, last value cancelled by the border value c = that value; law followed exactly
    P=np.zeros(2**L);P[rng.integers(2**L)]=1
    for _ in range(T):
        Q=np.zeros(2**L); np.add.at(Q,(np.arange(2**L)<<1)&(2**L-1),P); P=Q
        for i in range(L): P=flipmix(P,1<<i,d/2)
    return P
d=.3;L=10; P=reset_pipe(L,d,60); a=2*J(P); f=2*sum(h((1-d)**k) for k in range(1,L+1))
ck('reset pipe, one border cell, exact law = 2*sum h((1-d)^k)',abs(a-f)<1e-9,f'share of the limit at d=0.3: {a/lim(d,1):.3f}')
share=lambda d:2*sum(h((1-d)**k) for k in range(1,int(20/d)))/lim(d,1)
ck('reset pipe reaches 81 % for small d (first checkpoint said 40 %)',.80<share(.003)<.82,' '.join(f'd={d}: {share(d):.3f}' for d in(.3,.1,.03,.01,.003)))
def tilted(m,rho,d):                          # blocks loaded with the lightest 2^(m-k) words of m cells; lower bound of the share, from cell marginals
    r=int(m*(1-rho)/2); lb=lambda k:lgamma(m+1)-lgamma(k+1)-lgamma(m-k+1)
    v=np.array([lb(k) for k in range(max(0,r-4000),r+1)]); lnA=v.max()+log(np.exp(v-v.max()).sum()); kbits=m*ln2-lnA   # nats paid at the border
    ro=1-2*r/m; return sum(m*h(ro*(1-d)**j) for j in range(1,int(15/d)))/(kbits*(1-d)**2/(1-(1-d)**2))
s=[tilted(m,r,.03) for m,r in((10**3,.3),(10**4,.2),(10**5,.1),(10**6,.05),(10**7,.03))]
ck('tilted blocks: share of the limit tends to 1, so the constant is sharp',all(x<1 for x in s) and s[-1]>.97,' '.join(f'{x:.3f}' for x in s))
Hb=lambda p:-p*log(p)-(1-p)*log(1-p)
sy=lambda d:2*(ln2/Hb(d/2)-1)*ln2/lim(d,1)
print('     helper that learns error syndromes only, best codes, share of the limit:',' '.join(f'd={d}: {sy(d):.2f}' for d in(.3,.1,.01,.001,1e-4)))
# exact example: Hamming code, helper sees the syndrome only; its record is independent of the message
G=np.array([[1,0,0,0,0,1,1],[0,1,0,0,1,0,1],[0,0,1,0,1,1,0],[0,0,0,1,1,1,1]]);Hc=np.array([[0,1,1,1,1,0,0],[1,0,1,1,0,1,0],[1,1,0,1,0,0,1]])
E=np.array(list(itertools.product((0,1),repeat=7)));d=.02;we=np.prod(np.where(E,d/2,1-d/2),1);laws=[]
for m in itertools.product((0,1),repeat=4): laws.append(np.bincount(((np.array(m)@G+E)@Hc.T%2)@[4,2,1],we,8))
ck('syndrome record has the same law for all 16 messages',np.ptp(np.array(laws),axis=0).max()<1e-15)
# 4. errors as ignorance: n cells can have independent errors only if n H(d/2) <= b ln 2; the limit says something only if n > b k/(1-k)
g=lambda d:ln2/Hb(d/2)-(1-d)**2/(1-(1-d)**2)
lo,hi=1e-3,.9
for _ in range(60): mid=(lo+hi)/2; lo,hi=(mid,hi) if g(mid)<0 else (lo,mid)
ck('ignorance of the outside: below d* no region is both possible and limited',g(.01)<0<g(.5),f'd*={lo:.3f}')
# 5. [random] raw rule, slab of L layers, helper acting only on the two border layers; second program
def slab(S,L,d,T,helper,seed):
    g=np.random.default_rng(seed); x,y=np.meshgrid(range(S),range(S),indexing='ij'); st=lambda t:((t//2)+x+y)%2
    o=np.repeat(st(0)[...,None],L,2);w=np.repeat(st(1)[...,None],L,2);out=[]
    tog=np.array([0,0,1,1,1,0,0])
    for t in range(1,T+1):
        want=st(t+1); s=sum(np.roll(w,k,a) for a in(0,1) for k in(1,-1)); m=s.copy();m[...,1:]+=w[...,:-1];m[...,:-1]+=w[...,1:]
        for z in (0,L-1):
            c=st(t).copy()
            if helper: good=lambda c:((tog[m[...,z]+c]+o[...,z])%2)==want; c=np.where(~good(c)&good(1-c),1-c,c)
            m[...,z]+=c
        nw=(tog[m]+o)%2; hit=g.random(nw.shape)<d; nw=np.where(hit,g.integers(0,2,nw.shape),nw); o,w=w,nw
        if t>T//2: out.append((w!=want[...,None]).mean())
    return float(np.mean(out))
a,bb,c=slab(16,5,.003,3000,1,1),slab(16,5,.003,3000,0,1),slab(16,16,.003,3000,1,1)
ck('rounded rule: helper at the border keeps 5 layers, not 16; without helper 5 layers melt',a<.05 and bb>.3 and c>.2,f'wrong cells: {a:.3f} / {c:.3f} / {bb:.3f}')
print('all as expected' if ok else 'UNEXPECTED')
