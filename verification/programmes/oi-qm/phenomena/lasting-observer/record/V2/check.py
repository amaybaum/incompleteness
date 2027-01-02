"""V2 checks.  Small worlds, enumerated completely.  Controls must fail where stated."""
import numpy as np, itertools, sys
from fractions import Fraction as Fr
from math import comb, log, log2
rng=np.random.default_rng(5); bad=[]
def ok(n,c,x=""): print(("ok   " if c else "BAD  ")+n,x); c or bad.append(n)
def H(p): p=np.asarray(p,float).ravel(); p=p[p>1e-300]; return float(-(p*np.log2(p)).sum())
def noise(n,d): # kernel on 2^n states
    k=np.array([[1-d/2,d/2],[d/2,1-d/2]]); K=np.ones((1,1))
    for _ in range(n): K=np.kron(K,k)
    return K
# 1. past states of the observer: all paths (start, states after the errors); I(E_T ; past states | O_T) against T d(2-d) J0 - n
def paths(n,m,T,d,f,U):
    N=2**n; K=noise(n,d); P={}
    for e in range(m):
        for o in range(N):
            if f[e,o]==0: continue
            for x in itertools.product(range(N),repeat=T):
                w=f[e,o]; s=(e,o); before=[]
                for t in range(T):
                    before.append(s[1]); w*=K[s[1],x[t]]; s=divmod(int(U[t][s[0]*N+x[t]]),N)
                P[(e,o,x,tuple(before),s)]=w
    return P
def ent(P,f):
    d={}
    for k,w in P.items(): d[f(*k)]=d.get(f(*k),0)+w
    return H(list(d.values()))
def told(P,what): # I(E_T ; what | O_T), I(E_T ; what)
    ET=lambda e,o,x,b,s:s[0]; OT=lambda e,o,x,b,s:s[1]; g=lambda *k:what(*k)
    a=ent(P,lambda *k:(ET(*k),OT(*k)))+ent(P,lambda *k:(g(*k),OT(*k)))-ent(P,lambda *k:(ET(*k),OT(*k),g(*k)))-ent(P,OT)
    b=ent(P,ET)+ent(P,g)-ent(P,lambda *k:(ET(*k),g(*k)))
    return a,b
sl=9; sl2=9; pos=0
for tr in range(16):
    n,m,T=2,5,3; N=4; d=rng.uniform(.05,.9); f=rng.dirichlet(np.full(m*N,rng.choice([.05,.3]))).reshape(m,N); U=[rng.permutation(m*N) for _ in range(T)]
    P=paths(n,m,T,d,f,U)
    J=[]; s=f.copy(); K=noise(n,d)
    for t in range(T):
        J.append(n-H(s.sum(0))); new=np.zeros(m*N); new[U[t]]=(s@K).ravel(); s=new.reshape(m,N)
    a,b=told(P,lambda e,o,x,bf,s:x); lb=d*(2-d)*sum(J)-n; pos+=lb>0
    sl=min(sl,a-lb); sl2=min(sl2,b-(H(s.sum(1))-H(f.sum(1))))
ok("16 random worlds: outside tells past states (after errors) beyond the observer itself",sl>-1e-9 and sl2>-1e-9,"slack %.3f, bound positive in %d"%(sl,pos))
# clean tape, one cell exchanged for a blank one each tick: bound positive and nearly exact; states BEFORE the errors: nothing
n,T,d=1,6,.1; m=2**(2*T)   # tape = T cells, position t written at tick t
m=2**T; U=[]
for t in range(T):
    u=np.zeros(m*2,int)
    for e in range(m):
        for o in range(2):
            b=e>>t&1; u[e*2+o]=(e&~(1<<t)|(o<<t))*2+b
    U.append(u)
f=np.zeros((m,2)); f[0,0]=1; P=paths(1,m,T,d,f,U)
a,_=told(P,lambda e,o,x,b,s:x); c,c1=told(P,lambda e,o,x,b,s:b); h=H([d/2,1-d/2])
ok("supply of blank cells: past states after errors T h(d/2)",abs(a-T*h)<1e-9 and a>=T*d*(2-d)-1,"%.3f, bound %.3f"%(a,T*d*(2-d)-1))
ok("counterexample: states before the errors (repaired states): outside tells 0",abs(c)<1e-9 and abs(c1)<1e-9)
# 2. sharp lifetime of a private bit
def om(n,p): # overlap for opposite words
    return sum(comb(n,k)*min(p**k*(1-p)**(n-k),p**(n-k)*(1-p)**k) for k in range(n+1))
good=True
for d in (Fr(1,100),Fr(1,3),Fr(9,10)):
    p=d/2
    for n in range(1,7):
        K=lambda x,y:p**bin(x^y).count('1')*(1-p)**(n-bin(x^y).count('1'))
        mn=min(sum(min(K(0,y),K(x,y)) for y in range(2**n)) for x in range(2**n)); good&= mn==om(n,p)
        if n%2: good&= om(n,p)==2*sum(comb(n,k)*p**k*(1-p)**(n-k) for k in range((n+1)//2,n+1))
        good&= om(n,p)>=d**n and (n==1 or om(n,p)>d**n)
ok("least overlap = opposite words = 2 P(majority flipped) for odd n; larger than d^n for n>1 (fractions)",good)
good=True
for n in (1,3,5):
    d=Fr(1,10);p=d/2; w=om(n,p); D={(0,):Fr(1),(1,):Fr(-1)} # bit in O (repaired word); outside gets the pattern of flips relative to the majority
    size=Fr(2); tot=0; lawout={}
    for a in (0,1):
        q={}
        for y in range(2**n):
            z=y if a==0 else y^(2**n-1); k=bin(z).count('1'); m_=int(2*k>n); pat=z^((2**n-1)*m_); pr=p**bin(y).count('1')*(1-p)**(n-bin(y).count('1'))
            q[(m_,pat)]=q.get((m_,pat),0)+pr
        lawout[a]=q
    keys=set(lawout[0])|set(lawout[1])
    diff=sum(abs(lawout[0].get(k,0)-lawout[1].get(k,0)) for k in keys)
    out={}
    for k in keys: out[k[1]]=out.get(k[1],0)+lawout[0].get(k,0)-lawout[1].get(k,0)
    good&= diff==2*(1-w) and all(v==0 for v in out.values())
ok("n copies + majority + blanks: private bit shrinks by exactly 1-overlap, outside shows 0: the bound is reached",good)
for n in (3,11,101): print("     n=%d, d=1%%: 1/overlap = %.2g ticks, old bound 1/d^n = 1e%d"%(n,float(1/om(n,Fr(1,200))),2*n))
# 3. contact only through one surface cell: window of D ticks in which the surface cell is always struck
def run(f,Vs,Ws,d,ds): # f[M,E,s,int]
    k=lambda q:np.array([[1-q/2,q/2],[q/2,1-q/2]])
    M,E,S,I=f.shape; ni=int(log2(I)); Ki=noise(ni,d)
    for V,W in zip(Vs,Ws):
        f=np.einsum('mesi,sS,iI->meSI',f,k(ds),Ki)
        g=np.zeros((M,E*S,I)); g[:,V]=f.reshape(M,E*S,I); g=g.reshape(M,E,S*I); h_=np.zeros_like(g); h_[:,:,W]=g; f=h_.reshape(M,E,S,I)
    return f
def info(f): f=f.reshape(f.shape[0],-1); return H(f.sum(0))+H(f.sum(1))-H(f)
outer=lambda f:info(f.sum((2,3)))
s1=9;s2=9;viol=0
for tr in range(40):
    d=rng.uniform(.1,.6); D=int(rng.integers(2,9)); Vs=[rng.permutation(16) for _ in range(D)]; Ws=[rng.permutation(8) for _ in range(D)]
    f=np.zeros((2,8,2,4)); f[0,rng.integers(8),0,0]=.5; f[1,:,1,3]=0; f[1,rng.integers(8),1,3]=.5
    if tr%2: f=np.zeros((2,8,2,4)); e=rng.integers(8); f[0,e,0,0]=f[1,e,1,3]=.5
    eps=(1-d)**(2*D)*3
    A=run(f,Vs,Ws,d,1.); B=run(f,Vs,Ws,d,d); q=d**D
    s1=min(s1,outer(f)+eps-info(A)); s2=min(s2,(1-q)*info(f)+q*(outer(f)+eps)-info(B)); viol+= info(B)>outer(f)+eps
ok("surface struck for D ticks: what is known of M is at most outside + (1-d)^(2D) n",s1>-1e-9,"slack %.4f"%s1)
ok("one window: both <= (1-d^(bD)) both + d^(bD)(outer+eps)",s2>-1e-9,"slack %.4f"%s2)
ok("control: without the strikes the first line fails",viol>5,"in %d of 40"%viol)
# 4. selection: six cells = word a + word s, one hit cell or none per round; s = parity of the number of hits so far, or the item of round 1
good=True
def dec(w): z=int(sum(w)>=2); return z,([i for i in range(3) if w[i]!=z]+[None])[0]
for es in itertools.product(range(7),repeat=4):
    for a in (0,1):
        A=[a]*3; S=[0]*3; tape=[]
        for e in es:
            if e<3: A[e]^=1
            elif e<6: S[e-3]^=1
            za,ia=dec(A); zs,is_=dec(S); syn=ia if ia is not None else (is_+3 if is_ is not None else 6)
            A=[za]*3; zs^=syn!=6; S=[zs]*3; tape.append(syn)
        good&= tape==list(es) and A==[a]*3 and S==[sum(e!=6 for e in es)%2]*3
ok("chosen summary (parity of all past hits) kept exactly, all 7^4 fault lists, both bits",good)
print("all as expected" if not bad else "FAILED: "+", ".join(bad)); sys.exit(bool(bad))
