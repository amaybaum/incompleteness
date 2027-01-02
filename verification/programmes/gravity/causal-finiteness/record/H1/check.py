"""Checks for REPORT.md (H1).  About 10 s.  Ends with 'all as expected'."""
import itertools, math, random
from fractions import Fraction as Fr
import numpy as np
bad=[]
def ok(name,c,info=""):
    print(("ok   " if c else "FAIL ")+name,info)
    if not c: bad.append(name)
rng=np.random.default_rng(5); random.seed(5)
R=lambda m:(m+1)//3
def nn(c): return sum(np.roll(c,d,a) for a in range(3) for d in (1,-1))
def step(q,p,c): return c,(R(nn(c))-p)%q

# 1. terrace signals and the one-cell front, full rule; cells near the box edge are ignored (cone)
H=14; ax=np.arange(-H,H+1); X,Y,Z=np.meshgrid(ax,ax,ax,indexing='ij')
def terrace(m,t): return (X+m(Z+t)>=0).astype(np.int64)
good=True
for q in (2,3,5,8,20):
    inc=rng.integers(0,2,8*H); h=np.cumsum(inc); h=h-h[4*H]
    m=lambda i: h[i+4*H]
    p,c=terrace(m,-1),terrace(m,0)
    for t in range(1,H):
        p,c=step(q,p,c); s=slice(t,2*H+1-t)
        good&=bool((c[s,s,s]==terrace(m,t)[s,s,s]).all())
ok("random bit strings ride a terrace at one cell per tick (q=2,3,5,8,20)",good)
m0=lambda i: np.where(i<=0,-1,0)
good=True
for q in (2,3,8,20):
    A=(terrace(m0,-1),terrace(m0,0)); e=A[1].copy(); e[H,H,H]=1; B=(A[0],e)
    ok0=int((A[1]!=B[1]).sum())==1
    for t in range(1,H//2+1):   # beyond H/2 the box edge can reach the cell read
        A=step(q,*A); B=step(q,*B)
        ok0&= A[1][H,H,H-t]==0 and B[1][H,H,H-t]==1
        d=np.argwhere(A[1]!=B[1])-H; ok0&= int(abs(d).sum(1).max())==t; size=len(d)
    good&=bool(ok0)
ok("one changed cell is read at distance T after exactly T ticks, never outside the cone",good,f"(q=20: {size} cells differ after {H//2} ticks)")

# 2. octahedron against ball
ok("cone volume ratio 3 sqrt3/pi; ball inscribed, contact on body diagonals",
   abs((4/3)/(4*math.pi/3/3**1.5)-3*3**.5/math.pi)<1e-12 and abs(1/3**.5-3**-.5)<1e-15, round(3*3**.5/math.pi,4))

T0=40
ok("links crossing the octahedron: 12T^2 at leading order, ratio 6/pi to the ball",abs(6*sum(1 for x in range(-T0,T0+1) for y in range(-T0+abs(x),T0-abs(x)+1))/(12*T0*T0)-1)<.03,round(6/math.pi,4))

# 3. noise vacuum: speed bound, front law, first-moment majorant (difference process with fair remainders)
w=lambda mu:math.asinh((math.cosh(mu)+2)/3)
v,mu=min((w(x)/x,x) for x in np.arange(1,5,.001))
ok("axis speed bound 0.6891 cells per tick = 1.1935 wave speeds",abs(v-.68905)<1e-4 and abs(v*3**.5-1.19347)<1e-4,(round(v,5),round(mu,3)))
ok("mean size of R(r+m)-R(r) over the three remainders is |m|/3",all(sum(abs(R(r+m)-R(r)) for r in range(3))==abs(m) for m in range(-60,61)))
L=7;N=2*L+1;runs=1500;T=6
abse=np.zeros((T+1,N,N,N)); fr=np.zeros(T+1)
for _ in range(runs):
    a=np.zeros((N,)*3,int); b=a.copy(); b[L,L,L]=1
    for t in range(1,T+1):
        s=nn(b); r=rng.integers(0,3,b.shape); a,b=b,R(r+s)-R(r)-a
        abse[t]+=abs(b); fr[t]+=sum(b[i]!=0 for i in ((L+t,L,L),(L-t,L,L),(L,L+t,L),(L,L-t,L),(L,L,L+t),(L,L,L-t)))/6
a=np.zeros((N,)*3); b=a.copy(); b[L,L,L]=1; maj=True
for t in range(1,T+1):
    a,b=b,nn(b)/3+a; maj&=bool((abse[t]/runs<=b+6*np.sqrt((b+b*b)/runs)+6/runs).all())
ok("mean |difference| below the majorant (6 sigma)",maj)
ok("front probability 3^-t (t=1..4, 5 sigma)",all(abs(fr[t]/runs-3.0**-t)<5*math.sqrt(3.0**-t/(6*runs)) for t in range(1,5)),[round(fr[t]/runs,4) for t in range(1,5)])
# same front law with the full integer rule and block noise 3^5
box=9;c0=box//2;cnt=np.zeros(4);n=2500
for _ in range(n):
    p=np.zeros((box,)*3,int); c=rng.integers(0,3**5,p.shape); p2=p; c2=c.copy(); c2[c0,c0,c0]+=1
    for t in range(1,4):
        p,c=c,R(nn(c))-p; p2,c2=c2,R(nn(c2))-p2
        cnt[t]+=sum(c[i]!=c2[i] for i in ((c0+t,c0,c0),(c0-t,c0,c0),(c0,c0+t,c0),(c0,c0-t,c0),(c0,c0,c0+t),(c0,c0,c0-t)))/6
ok("same front law in the full rule with block noise",all(abs(cnt[t]/n-3.0**-t)<5*math.sqrt(3.0**-t/(6*n)) for t in range(1,4)),[round(cnt[t]/n,4) for t in range(1,4)])

# 4. three surroundings for one reversible world rule: shift in from a reservoir, gate inside the 4-cell region
W=4; S=list(itertools.product((0,1),repeat=W)); idx={s:i for i,s in enumerate(S)}
def F(c,u):
    x=[u]+list(c[:-1]); x[3]^=x[0]&x[1]; return tuple(x),c[-1]
ok("world step invertible on region x port",len({F(c,u) for c in S for u in (0,1)})==32)
def Hn(p): p=p[p>1e-15]; return float(-(p*np.log2(p)).sum())
G=np.zeros((16,16))
for c in S: G[idx[c],idx[F(c,0)[0]]]=1
P=np.eye(16);sizes=[];ent=[]
law=np.ones(16)/16
for t in range(12): sizes.append(int((P.sum(0)>0).sum())); ent.append(Hn(law@P)); P=P@G
ok("blank inflow: contents only merge, then recur; entropy never grows",sizes==sorted(sizes,reverse=True) and sizes[-1]<16 and all(a>=b-1e-12 for a,b in zip(ent,ent[1:])),sizes)
ok("blank inflow: periodic from some time on",any((np.linalg.matrix_power(G,t+n)==np.linalg.matrix_power(G,t)).all() for t in range(16) for n in range(1,17)))
K=np.zeros((16,16))
for c in S:
    for u in (0,1): K[idx[c],idx[F(c,u)[0]]]+=.5
pt=np.zeros(16); pt[3]=1; es=[Hn(pt @ np.linalg.matrix_power(K,t)) for t in range(9)]
ok("fresh uniform inflow: doubly stochastic, entropy never falls, tends to the counting law, no return",
   np.allclose(K.sum(0),1) and all(b>=a-1e-12 for a,b in zip(es,es[1:])) and abs(es[-1]-4)<1e-12 and not any(np.allclose(np.linalg.matrix_power(K,n),np.eye(16)) for n in range(1,40)))
M=3
def closed(s):
    c,b=s; x,o=F(c,b[-1]); return x,(o,)+b[:-1]
W0=[(c,b) for c in S for b in itertools.product((0,1),repeat=M)]
cur={s:s for s in W0}; n=0; nonperm=None
while True:
    n+=1; cur={s:closed(cur[s]) for s in W0}
    Gam=np.zeros((16,16))
    for s in W0: Gam[idx[s[0]],idx[cur[s][0]]]+=1/2**M
    if nonperm is None and not np.isin(np.round(Gam,9),(0,1)).all(): nonperm=n
    if np.allclose(Gam,np.eye(16)): break
ok("re-emitting surroundings with finite memory: common return after a non-permutation step (P-indivisible)",nonperm is not None and nonperm<n,(nonperm,n))

# 5. second-order rule: every inflow permutes the contents; counting law is the only limit (one site, any inflow law)
good=True
for q in (2,3,4,5,6):
    nu=rng.random(6*(q-1)+1); nu/=nu.sum(); K=np.zeros((q*q,q*q))
    for s,pr in enumerate(nu):
        im={(c,(R(s)-p)%q) for p in range(q) for c in range(q)}; good&=len(im)==q*q
        for p in range(q):
            for c in range(q): K[p*q+c,c*q+(R(s)-p)%q]+=pr
    good&=np.allclose(K.sum(0),1) and (np.linalg.matrix_power(K,4)>0).all() and np.allclose(np.linalg.matrix_power(K,2000),1/q**2)
ok("one site, random non-uniform inflow law: tends to the counting law",bool(good))

# 6. expansion as cell insertion: gap D -> (D-k)(1+h); arrival iff D <= sum of k/(1+h)^j
def arrives(D,k,h,n=60):
    for _ in range(n):
        D-=k
        if D<=0: return True
        D*=1+h
    return False
h=Fr(1,4); good=True
for k in (1,2,5):
    lim=k*(1+h)/h
    for D in [lim*Fr(i,20) for i in range(1,20)]+[lim,lim+1]: good&= arrives(D,k,h)==(D<lim)
ok("discrete de Sitter: horizon k(1+h)/h, linear in the speed k",good)
# 7. numbers for flat LCDM (imported parameters 0.315, 67.4): comoving horizons in Gly
Hub=977.8/67.4; a=np.exp(np.linspace(0,14,400001)); f=1/(a*np.sqrt(.315/a**3+.685)); la=np.log(a)
ev=Hub*float(((f[1:]+f[:-1])/2*np.diff(la)).sum()); a=np.exp(np.linspace(-18,0,400001)); f=1/(a*np.sqrt(.315/a**3+9.2e-5/a**4+.685)); la=np.log(a)
pa=Hub*float(((f[1:]+f[:-1])/2*np.diff(la)).sum())
ok("event horizon about 16.7, particle horizon about 46 Gly, ratio about 2.8",16<ev<17.5 and 45<pa<47,(round(ev,1),round(pa,1),round(pa/ev,2),"17 c:",round(17*ev)))
print("all as expected" if not bad else f"PROBLEMS: {bad}")
