"""U3 checks.  Exact enumeration of small worlds (floating point sums), two routes for the main identity; controls that must fail."""
import numpy as np, itertools, subprocess, sys, os
rng=np.random.default_rng(1); L2=np.log2
def H(p): p=np.asarray(p,float).ravel(); p=p[p>1e-300]; return float(-(p*L2(p)).sum())
def h(p): return H([p,1-p])
def I(j):  # 2-D joint
    return H(j.sum(0))+H(j.sum(1))-H(j)
bad=[]
def ok(name,c,extra=""):
    print(("ok   " if c else "BAD  ")+name,extra); c or bad.append(name)
def flips(n,p): return np.array([p**bin(e).count('1')*(1-p)**(n-bin(e).count('1')) for e in range(2**n)])

# 1. random worlds: O n bits, E of size m, random bijection at every tick.  Route A: law only.  Route B: every history separately.
def world(n,m,T,d,f,Us):
    P=flips(n,d/2); N=2**n; idx=np.arange(N); s=f.copy(); tr=[]
    for t in range(T):
        tr.append(s.copy())
        s2=np.zeros_like(s)
        for e in range(N): s2[:,idx^e]+=P[e]*s
        new=np.zeros(m*N); new[Us[t]]=s2.ravel(); s=new.reshape(m,N)
    tr.append(s); return tr
def histories(n,m,T,d,f,Us):
    P=flips(n,d/2); N=2**n; out=[]
    for hh in itertools.product(range(N),repeat=T):
        pos=np.arange(m*N); w=1.
        for t,e in enumerate(hh): pos=Us[t][(pos//N)*N+((pos%N)^e)]; w*=P[e]
        v=np.zeros(m*N); v[pos]=f.ravel()*w; out.append(v)
    return np.array(out)          # [history, state]
worst=9; gerb=9
from bisect import bisect
def hinv(x):
    a,b=0.,.5
    for _ in range(60):
        c=(a+b)/2
        if h(c)<x: a=c
        else: b=c
    return a
for trial in range(24):
    n,m,T=2,6,3; d=rng.uniform(.02,.9); f=rng.dirichlet(np.full(m*4,rng.choice([.05,.3,2]))).reshape(m,4)
    Us=[rng.permutation(m*4) for _ in range(T)]
    A=world(n,m,T,d,f,Us); B=histories(n,m,T,d,f,Us)
    assert abs(B.sum(0)-A[-1].ravel()).max()<1e-12
    assert abs(I(B)-(H(A[-1])-H(A[0])))<1e-9                                   # produced = history
    J=[n-H(a.sum(0)) for a in A]; Jc=[n-(H(a)-H(a.sum(1))) for a in A]
    rise=H(A[-1].sum(1))-H(A[0].sum(1)); lb=d*(2-d)*sum(J[:T])-n
    BE=B.reshape(len(B),m,4).sum(2)
    assert rise>=lb-1e-9 and I(BE)>=lb-1e-9 and I(BE)>=H(A[-1])-H(A[0])-n-1e-9
    assert I(B.reshape(len(B),m,4).sum(1))<=n+1e-9
    for t in range(T):
        prod=H(A[t+1])-H(A[t]); worst=min(worst,prod-d*(2-d)*Jc[t])
        x=1-Jc[t]/n; a=hinv(x); q=a*(1-d/2)+(1-a)*d/2; gerb=min(gerb,prod-n*(h(q)-x))
ok("24 random worlds: entropy produced = information on the errors (law route = history route); both export bounds",worst>-1e-9,"smallest slack %.4f"%worst)
ok("sharper cell bound n[h(a*p)-h(a)] holds in the same worlds",gerb>-1e-7,"smallest slack %.4f"%gerb)

# 2. tightness: one cell in state iid(a), exchanged each tick for a fresh one of the same kind
r=[]
for a in (0,.1,.3,.45,.499):
    d=.02;p=d/2;q=a*(1-p)+(1-a)*p; r.append((h(q)-h(a))/(1-h(a)))
ok("exchange with fresh cells: cost per bit of knowledge falls to d(2-d)",all(x>=d*(2-d)-1e-9 for x in r) and abs(r[-1]/(d*(2-d))-1)<.01,str([round(x,4) for x in r]))

# 3. repetition code, clean repair, error word exported: message never outside
def rep(n,d,T):
    P=flips(n,d/2); N=2**n; full=N-1
    dec=lambda w: 0 if bin(w).count('1')<=n//2 else 1          # n odd
    q=sum(P[e] for e in range(N) if dec(e))                     # flips the message
    # exported word e' = e or complement; law of (flip, e')
    ex={}
    for e in range(N): ex[(dec(e), e if not dec(e) else e^full)]=P[e]
    Hprime={}
    for (k,s),w in ex.items(): Hprime[s]=Hprime.get(s,0)+w
    # exact: joint of M, M_T, exports for T ticks (T small)
    J={}
    for m in (0,1):
        for hh in itertools.product(range(N),repeat=T):
            c=m; out=[]; w=.5
            for e in hh:
                x=(full*c)^e; c2=dec(x); out.append(x^(full*c2)); c=c2; w*=P[e]
            J[(m,c,tuple(out))]=J.get((m,c,tuple(out)),0)+w
    outs=sorted({k[2] for k in J}); jm=np.zeros((2,len(outs))); jmc=np.zeros((2,2)); joint=np.zeros((2,2*len(outs)))
    for (m,c,o),w in J.items(): i=outs.index(o); jm[m,i]+=w; jmc[m,c]+=w; joint[m,2*i+c]+=w
    return I(jm),I(jmc),I(joint),H(jm.sum(0))/T,q,H(list(Hprime.values()))
for n,T in((3,3),(5,2)):
    d=.1; a,b,both,rate,q,hs=rep(n,d,T)
    ok(f"repetition {n}, d={d}: outside knows nothing of M, all errors exported",a<1e-12 and abs(rate-hs)<1e-9,f"I(out;M)={a:.1e} I(obs;M)={b:.4f} per tick {rate:.3f} bits, bound {d*(2-d):.3f}, flip/tick {q:.1e}")
    ok("  private part shrinks no slower than allowed by d^n", both<=(1-d**n)**T+1e-12, f"{both:.5f} <= {(1-d**n)**T:.5f}")
# at most one error per tick: for ever, by induction over one tick
good=all((lambda x:(0 if bin(x).count('1')<=1 else 7,x^(0 if bin(x).count('1')<=1 else 7))==(7*m,e))((7*m)^e) for m in(0,1) for e in(0,1,2,4))
ok("at most one error in three cells per tick: exact for ever, export = error word, same for both messages",good)

# 4. dropping assumptions
n=3
maj=lambda x:7 if bin(x).count('1')>=2 else 0
ok("control, irreversible step (overwrite by majority): record kept, nothing exported",len({(maj((7*m)^e)) for m in(0,1) for e in(0,1,2,4)})==2)
K=np.array([[1,0],[d,1-d]]); K3=np.kron(np.kron(K,K),K); v=np.zeros(8); v[0]=1; w=v.copy()
for _ in range(50): w=w@K3
ok("control, biased errors (cell reset to 0): record 000 known for ever with an idle outside, although d(2-d)J0 = %.2f > 0"%(d*(2-d)*3),H(w)==0 and w[0]==1)
# errors listed in advance outside: outside = list; repair xors the same entry again; its law never changes
P=flips(2,.2); lst=np.array([P[a]*P[b] for a in range(4) for b in range(4)])
ok("control, errors already listed outside: exact repair, entropy of outside unchanged",all((3*m)^e^e==3*m for m in(0,1) for e in range(4)),f"H(list) stays {H(lst):.3f}")
# pad: single tick
j=np.zeros((2,2)); 
for m in(0,1):
    for e in(0,1): j[e,m^e]+=.25
ok("pad: one unbiased error exported with the message as key, outside alone tells nothing about it",I(j)<1e-12)
def padT(T,p):
    j=np.zeros((2**T,2**T))
    for m in(0,1):
        for e in range(2**T):
            w=.5*np.prod([p if e>>i&1 else 1-p for i in range(T)]); j[e,e^((2**T-1)*m)]+=w
    return I(j),T*h(p)
v=[padT(T,.5) for T in(1,2,5)]
ok("  the key works once: over T ticks at most one bit is hidden",all(t-i<=1+1e-9 for i,t in v),str([(round(i,3),round(t,3)) for i,t in v]))
# 5. archive: a shift tape gives back any one entry, but the state of n cells never holds more than n bits
T=12; tape=list(rng.integers(0,2,T)); back=[]
for k in range(T):   # move the tape by k, look, move back
    tp=tape[k:]+tape[:k]; back.append(tp[0])
ok("control, unbounded clean archive: every past error can be fetched later, one at a time",back==tape)
# 6. archive cells with errors: growth needed to keep all errors of all reachable cells
p=.005; 
def frac(size,T): s=sum(size(t) for t in range(T)); return 2*size(T)/(h(p)*s)
ok("reachable region growing like t^3: readable share of all errors in it goes to 0",frac(lambda t:(2*t+5)**3,10**4)<.02<1<frac(lambda t:(2*t+5)**3,50),f"{frac(lambda t:(2*t+5)**3,10**4):.4f} at 10^4 ticks")
# 7. raw rule
here=os.path.dirname(os.path.abspath(__file__))
import mirror
sh=(12,12,40); c=6
a=mirror.run([[(1,c,c,20)]],16,sh); b=mirror.run([[]],16,sh)
ok("raw rule, clean stripes ahead: the two waste signals run at one cell per tick, nothing comes back",all(np.argwhere(a[t][0]!=b[t][0]).tolist()==([[c,c,20]] if t==0 else [[c,c,20-t],[c,c,20+t]]) for t in range(17)))
import sparse
m,ob=(6,6,32),(5,6,36); A=sparse.go([ob],[m],24); B=sparse.go([ob],[],24)
a=mirror.run([[(1,)+m,(0,)+ob]],24,(12,12,96)); b=mirror.run([[(0,)+ob]],24,(12,12,96))
same=all(sorted(A[t]^B[t])==[tuple(p) for p in np.argwhere(a[t][0]!=b[t][0]).tolist()] for t in range(25))
ok("control, one prepared mark ahead: a trace of the waste signal comes back through the start region (two programs)",same and (5,6,32) in A[5]^B[5] and (6,6,18) in A[20]^B[20])
print("all as expected" if not bad else "FAILED: "+str(bad))
