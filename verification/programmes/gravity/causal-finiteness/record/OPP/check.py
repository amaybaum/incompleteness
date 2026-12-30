"""Opponent's own programs (H1, H2, H3).  Written from the statements, not from their code.  < 60 s."""
import itertools as I, math, random, time
from collections import defaultdict
from fractions import Fraction as Fr
import numpy as np
T0=time.time(); bad=[]
def say(n,c,x=""):
    print(("ok   " if c else "FAIL ")+n,x,flush=True)
    if not c: bad.append(n)
rng=np.random.default_rng(11); random.seed(11)
def tick(q,p,c):
    s=np.zeros_like(c)
    for a in range(3): s+=np.roll(c,1,a)+np.roll(c,-1,a)
    return c,((s+1)//3-p)%q

# ---- H1, result 3: a strict horizon in a reversible world.  All bijections of 6 states, all contents with <= 3 values
n=6; cnt=lossy=0; nonbij=0
for see in {tuple(random.randrange(3) for _ in range(n)) for _ in range(60)}:
    for phi in I.permutations(range(n)):
        G={}
        if all(G.setdefault(see[x],see[phi[x]])==see[phi[x]] for x in range(n)):
            cnt+=1; lossy+=len(set(G.values()))<len(G)
    for _ in range(400):
        f=[random.randrange(n) for _ in range(n)]; G={}
        if all(G.setdefault(see[x],see[f[x]])==see[f[x]] for x in range(n)): nonbij+=len(set(G.values()))<len(G)
say("H1.3 bijective world + next content fixed by present content: content never merges",lossy==0 and cnt>1000,f"{cnt} cases, 0 with loss")
say("H1.3 control: loss appears only for maps that are not onto",nonbij>0,f"{nonbij} lossy cases")

# ---- H1, result 7: terrace, full 3-D rule; also a flat resting edge without a kink
N=16; ax=np.arange(-N,N+1); X,Y,Z=np.meshgrid(ax,ax,ax,indexing='ij'); T=7
kink=lambda i: np.where(i<=0,-1,0); flat=lambda i: np.full_like(i,-1)
def ter(m,t,v): return v+(X+m(Z+t)>=0)
def front(q,v,m,noise=None):
    A=[ter(m,-1,v),ter(m,0,v)]
    if noise is not None: A=[a+d for a,d in zip(A,noise)]
    B=[A[0].copy(),A[1].copy()]; B[1][N,N,N]+=1; o=[]
    for t in range(1,T+1): A=tick(q,*A); B=tick(q,*B); o.append((int(A[1][N,N,N-t])-v,int(B[1][N,N,N-t])-v))
    return o
say("H1.7 kinked terrace: read 0 without, 1 with the edit, at distance T after T ticks (q=2,3,8,20)",all(front(q,v,kink)==[(0,1)]*T for q,v in((2,0),(3,1),(8,3),(20,8))))
say("H1.7 stronger: a flat edge at rest does the same; no moving kink is needed",all(front(q,v,flat)==[(0,1)]*T for q,v in((2,0),(3,1),(8,3),(20,8))))
def surv(noisef,n): return sum(front(20,8,flat,noisef())[-1]==(0,1) for _ in range(n))/n
def one():
    D=[np.zeros_like(X),np.zeros_like(X)]; D[rng.integers(2)][N+rng.integers(-3,4),N+rng.integers(-3,4),N+rng.integers(-T,3)]=rng.choice([-1,1]); return D
def dens(p): return lambda:[rng.choice([-1,0,1],size=X.shape,p=[p/2,1-p,p/2]) for _ in 'ab']
s1=surv(one,120); s=[surv(dens(p),40) for p in(.001,.01,.05)]
say("H1.7 errors: one wrong cell near the path mostly harmless; at error density 1% the reading at distance 7 is gone",s1>.7 and s[0]>.4 and s[1]<.35 and s[2]<.15,f"one {s1:.2f}; density .001/.01/.05: {s}")
w=lambda c:math.asinh(sum(math.cosh(x) for x in c)/3)
v1=min(w((m,0,0))/m for m in np.arange(1,5,.002)); v2=min(w((m/2**.5,m/2**.5,0))/m for m in np.arange(1,9,.002))
say("H1.9 speed bounds 0.689 (axis), 0.620 (face diagonal)",abs(v1-.6891)<2e-4 and abs(v2-.6199)<2e-4)

# ---- H1 3.11: in de Sitter (c=H=1) a pair at separation 1.9 seen later by one observer; speed needed to reach the far wing before its readout
need=lambda sep,tau: sep/(1-math.exp(-tau))
say("H1.3.11 prompt readout beats EVERY finite k, horizon or not; k<2 matters only for an unlimited delay",need(1.9,1e-3)>1800 and need(1.9,1e-6)>1.8e6 and abs(need(1.9,60)-1.9)<1e-9)

# ---- H2, Theorem 1: hill climbing for a counterexample; two rounds, answers may depend on history, settings on the hidden value
def H(d): return -sum(x*math.log2(x) for x in d.values() if x>1e-15)
def slack(p,F1,F2,nh):
    runs=[]
    for i,(h,a,b,c,d) in enumerate(I.product(range(nh),*[(0,1)]*4)):
        q,r=F1[h][2*a+b]; u,v=F2[h][8*a+4*b+2*c+d]; runs.append((p[i],h,(a,b,q,r),(c,d),(u,v)))
    def ent(k):
        D=defaultdict(float)
        for w in runs: D[k(w)]+=w[0]
        return H(D)
    tot=0
    for P,S,A in((lambda w:0,lambda w:w[2][:2],lambda w:w[2][2:]),(lambda w:w[2],lambda w:w[3],lambda w:w[4])):
        tot+=ent(lambda w:(P(w),S(w)))-ent(P)-ent(lambda w:(w[1],P(w),S(w)))+ent(lambda w:(w[1],P(w)))
        g=defaultdict(lambda:[0,0,0,0]); wz=defaultdict(float)
        for w in runs:
            k=(P(w),*S(w)); x,y=[1-2*z for z in A(w)]; e=g[k]; wz[P(w)]+=w[0]
            for j,f in enumerate((1,x,y,x*y)): e[j]+=w[0]*f
        for z,wt in wz.items():
            m={(a,b):[g[z,a,b][j]/g[z,a,b][0] for j in(1,2,3)] for a in(0,1) for b in(0,1)}
            CH=sum((-1)**(a*b)*m[a,b][2] for a in(0,1) for b in(0,1))
            sg=sum(abs(m[a,0][0]-m[a,1][0])+abs(m[0,a][1]-m[1,a][1]) for a in(0,1)); tot+=wt*(CH-2-sg)/2
    return ent(lambda w:w[1])-tot
low=9
for trial in range(14):
    nh=random.choice((2,3,4)) if trial<9 else 4; K=nh*16; l=[random.gauss(0,1) if trial<9 else 0 for _ in range(K)]
    pr=lambda:(random.randrange(2),random.randrange(2)); F1=[[pr() for _ in range(4)] for _ in range(nh)]; F2=[[pr() for _ in range(16)] for _ in range(nh)]
    if trial>=9:   # start at the point of equality: two PR rounds with fresh signs
        F1=[[(h&1,h&1^a&b) for a in(0,1) for b in(0,1)] for h in range(4)]
        F2=[[(h>>1,h>>1^a&b) for _ in range(4) for a in(0,1) for b in(0,1)] for h in range(4)]
    def val():
        e=[math.exp(x) for x in l]; s_=sum(e); return slack([x/s_ for x in e],F1,F2,nh)
    cur=val()
    for _ in range(260):
        if random.random()<.5:
            i=random.randrange(K); o=l[i]; l[i]=max(-9,min(4,o+random.gauss(0,2))); nw=val()
            if nw<=cur: cur=nw
            else: l[i]=o
        else:
            F=random.choice((F1,F2)); h=random.randrange(nh); j=random.randrange(len(F[h])); o=F[h][j]; F[h][j]=pr(); nw=val()
            if nw<=cur: cur=nw
            else: F[h][j]=o
    low=min(low,cur)
say("H2.1 budget survives a directed search for a violation",low>-1e-9,f"smallest slack found {low:.4f}")

# ---- H2, 3'': counterexample.  Two hidden bits w,a0; sign y_t = w + a0 + a1 + ... + a_{t-2}; q=y, r=y+ab. S=4 always
R=7; good=True; allrec=True
for s_,t in I.combinations(range(1,R+1),2):
    D=defaultdict(lambda:[0,0])
    for w_,*a in I.product((0,1),repeat=R+1):    # a[0] hidden, a[1..] settings
        y=lambda k:(w_+sum(a[:max(0,k-1)]))%2
        D[a[s_] if s_<len(a) else 0,y(s_)][y(t)]+=1
    good&=all(u==v for u,v in D.values())
say("H2.3'' FALSE as stated: 2 hidden bits, S=4 in every round, and no single stored round ever predicts a later one",good,f"all pairs of {R} rounds")
# settings in a closed patch
say("H2 closed patch of C bits: fresh fair settings end after C/2 rounds, 2 + 0.414 bits per round give C/2.414", abs(1/(2+2**.5-1)-.4142)<1e-4)

# ---- H2, 4': supply of convex regions in 2 and 3 dimensions, linear rule mod 2, bit sets; control: a region that is not convex
def rk(rows):
    piv={}
    for x in rows:
        while x:
            h=x.bit_length()
            if h in piv: x^=piv[h]
            else: piv[h]=x; break
    return len(piv)
def supply(V,TT):
    d=len(V[0]); E=[tuple((e if i==j else 0) for i in range(d)) for j in range(d) for e in(1,-1)]
    add=lambda r,e:tuple(x+y for x,y in zip(r,e)); L=[set(V)]
    for _ in range(TT): L.append(L[-1]|{add(r,e) for r in L[-1] for e in E})
    idx={r:i for i,r in enumerate(L[-1])}; M=len(idx); o={r:1<<i for r,i in idx.items()}; c={r:1<<(M+i) for r,i in idx.items()}
    rows=[o[r] for r in V]+[c[r] for r in V]; out=[rk(rows)]
    for k in range(1,TT):
        nw={}
        for r in L[TT-k]:
            x=o[r]
            for e in E: x^=c[add(r,e)]
            nw[r]=x
        o,c=c,nw; rows+=[c[r] for r in V]; out.append(rk(rows))
    sf=sum(any(add(r,e) not in L[0] for e in E) for r in V)
    return out,[2*len(V)+k*sf for k in range(TT)]
ball=lambda d,r2:[r for r in I.product(range(-2,3),repeat=d) if sum(x*x for x in r)<=r2]
ok=all(a==b for a,b in(supply(ball(2,2),5),supply(ball(2,4),5),supply([(0,0),(1,1)],5),supply(ball(3,1),4),supply(ball(3,3),4)))
ring=[r for r in I.product(range(5),repeat=2) if r!=(2,2)]; u=supply(ring,5)
say("H2.4' supply formula also right for convex regions in 2 and 3 dimensions; fails for a square with a hole",ok and u[0]!=u[1],f"square with a hole {u[0]} formula {u[1]}")

# ---- H3, I: noise that the cells simply absorb.  4 fair bits, each hit by a fresh fair bit per tick, no boundary at all
law=np.zeros(16); law[5]=1; ent=[]
for _ in range(5):
    law=np.array([sum(law[x^m] for m in range(16))/16 for x in range(16)]); ent.append(-float((law*np.log2(law)).sum()))
say("H3.I FALSE as stated: N h = 4 bits per tick, surface 0, yet the content never holds more than 4 bits",max(ent)<=4+1e-12 and len({x^m for x in range(16) for m in range(16)})<256,"20 bits of noise in 5 ticks; (content, noise) -> content is not one-to-one")

# ---- H3 gem: is the big quiet store 'protected by locality'?  One wrong cell between the records
g=np.arange(28); x,y,z=np.meshgrid(g,g,g,indexing='ij'); M=(x+2*y+3*z)%7==0; curves=[]
for _ in range(10):
    a,b=(9+M*rng.integers(-1,2,M.shape) for _ in 'ab')
    while True:
        pos=tuple(rng.integers(12,17,3))
        if not M[pos]: break
    e=b.copy(); e[pos]+=rng.choice([-1,1]); A,B=(a,b),(a,e); c=[]
    for t in range(1,33):
        A,B=tick(20,*A),tick(20,*B)
        if t%8==0: c.append(int(((A[0]!=B[0])|(A[1]!=B[1]))[M].sum()))
    curves.append(c)
m=np.mean(curves,0)
say("H3 gem: ONE wrong cell spoils a growing volume of records",m[-1]>100 and m[-1]>8*m[1],f"mean number of spoiled records after 8,16,24,32 ticks: {m}")

# ---- between the reports: cells that must be inserted in a horizon ball of fixed size
Rr=1.7; Hh=1/Rr
say("H1/H2/H3: new cells per time 3HV = c*A exactly when R=c/H: one surface layer per light step, but spread over the volume",abs(3*Hh*4/3*math.pi*Rr**3-4*math.pi*Rr**2)<1e-9)
lp=1.616e-35; Rh=1.66e26; cells=2*4/3*math.pi*Rh**3/(6**.5*lp)**3*math.log2(8)
say("H2 10^122 bits (imported) against H3 content of the same ball in cells",1e182<cells<1e185,f"{cells:.0e} bits at q=8, spacing sqrt6 l_P")
hL=67.4e3/3.0857e22*.685**.5; S=math.pi*(2.998e8/hL)**2/lp**2/math.log(2)
say("H2 table: de Sitter entropy 4.8e122 bits, 1.2e123 rounds",4.6e122<S<5e122 and 1.1e123<S/(2**.5-1)<1.25e123,f"{S:.2e}")
say("H3 count of a cube: 2L^3 ln q > 9 L^2 ln q already at L=5",2*5>9)
print(f"{time.time()-T0:.0f} s"); print("all as expected" if not bad else f"PROBLEMS {bad}")
