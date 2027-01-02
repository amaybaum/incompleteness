"""Line B7: exact checks (fractions / integers only, no floating point verdicts)."""
from fractions import Fraction as F
from itertools import product, combinations
from math import log2 as _l2
def log2(x):
    x=F(x); f=lambda k:(k.bit_length()-60 if k.bit_length()>60 else 0); a,b=x.numerator,x.denominator
    return _l2(a>>f(a))+f(a)-_l2(b>>f(b))-f(b)
import sys
def ok(name, c):
    print(("ok   " if c else "FAIL ")+name)
    if not c: sys.exit("NOT as expected")
sg=lambda v:(v>0)-(v<0)
# ---------- 1. clock with K directions, answer = side of the hand, tie = no click
def side(K,l,d):               # sign of cos(2 pi (l-d)/K), exact, K divisible by 4
    r=(l-d)%K
    return 0 if r in(K//4,3*K//4) else (1 if r<K//4 or r>3*K//4 else -1)
def rec(fa,fb,H):              # recorded runs: correlation, share both, share A, share B
    n=len(H); c=sum(1 for h in H if fa(h) and fb(h)); s=sum(fa(h)*fb(h) for h in H)
    return F(s,c),F(c,n),F(sum(1 for h in H if fa(h)),n),F(sum(1 for h in H if fb(h)),n)
def bell(K,a,b,neg):
    T={(x,y):rec(lambda l:side(K,l,a[x]),lambda l:side(K,l,b[y]),range(K)) for x in(0,1) for y in(0,1)}
    S=sum((-1 if (x,y)==neg else 1)*T[x,y][0] for x,y in T)
    eta=min(min(t[1]/t[2],t[1]/t[3]) for t in T.values())
    return T,S,eta
for K in(8,16,24,32,64):
    T,S,eta=bell(K,(0,K//4),(K//8,-K//8%K),(1,1))
    ok(f"clock {K}: S in recorded runs {S}, unmatched share {1-eta}, bound 4/eta-2 reached",S==4/eta-2==F(2)/(1-F(4,K)))
T,S,eta=bell(12,(0,2),(1,2),(0,1))
ok("clock 12: recorded table is the control table (1,1,1,1/2), S = 5/2",[T[1,0][0],T[1,1][0],T[0,0][0],T[0,1][0]]==[1,1,1,F(1,2)] and S==F(5,2))
ok("clock 12: marginals of the recorded runs are uniform",all(sum(side(12,l,a) for l in range(12) if side(12,l,a) and side(12,l,b))==0 for a in range(12) for b in range(12)))
for K in range(12,101,4):
    T,S,_=bell(K,(0,2),(1,2),(0,1))
    if not(T[0,0][0]==T[1,0][0]==T[1,1][0]==1 and T[0,1][0]==1-F(4,K-4)!=1): ok("tie chain",False)
ok("clocks 12..100: always (1,1,1,1-4/(K-4)), not quantum at any size although S = 2 + 4/(K-4) <= 5/2",True)
# best CHSH over all settings, all counted (silence = 0 or any fixed sign)
def smax(fA,fB,H,n):
    M=[[sum(fA(h,a)*fB(h,b) for h in H) for b in range(n)] for a in range(n)]
    return max(abs(M[a][b]+M[a][d]+M[c][b]-M[c][d]) for a in range(n) for c in range(n) for b in range(n) for d in range(n))/F(len(H))
ok("clock 12, all runs counted, silence = 0: S <= 2",smax(lambda l,a:side(12,l,a),lambda l,b:side(12,l,b),range(12),12)<=2)
ok("clock 12, all runs counted, silence = +1: S <= 2",smax(lambda l,a:side(12,l,a) or 1,lambda l,b:side(12,l,b) or 1,range(12),12)<=2)
# ---------- 2. exact finite Gisin-Gisin: 6 directions, one extra bit
cos2=lambda r:{0:2,1:1,5:1,2:-1,4:-1,3:-2}[r%6]
H=[(l,u) for l in range(6) for u in(0,1)]
A=lambda h,a:sg(cos2(h[0]-a))
B=lambda h,b:(sg(cos2(h[0]-b)) if abs(cos2(h[0]-b))==2 or h[1] else 0)
good=all(rec(lambda h:A(h,a),lambda h:B(h,b),H)==(F(cos2(a-b),2),F(2,3),F(1),F(2,3)) for a in range(6) for b in range(6))
ok("clock 6 with one bit: recorded correlation = cos(angle) exactly for all 36 settings, B records 2/3",good)
E=lambda a,b:F(cos2(a-b),2)
ok("  its best recorded S is 5/2, the same number as the control table",max(E(a,b)+E(a,d)+E(c,b)-E(c,d) for a in range(6) for b in range(6) for c in range(6) for d in range(6))==F(5,2))
ok("  all runs counted: S <= 2",smax(A,B,H,6)<=2)
ok("  B's device exchanged for A's: every run recorded, correlation at 60 deg falls from 1/2 to 1/3",rec(lambda h:A(h,0),lambda h:A(h,1),H)==(F(1,3),1,1,1) and rec(lambda h:A(h,0),lambda h:B(h,1),H)[0]==F(1,2))
ok("clock 12: share of runs recorded on both sides depends on both settings (8/12 at 30 deg, 10/12 at 0 deg)",[rec(lambda l:side(12,l,0),lambda l:side(12,l,b),range(12))[1] for b in(0,1,2)]==[F(10,12),F(8,12),F(8,12)])
# acceptance changed: weight p for |cos|=1/2 -> other tables, cosine only at p=1/2
def Ep(a,b,p):
    w=lambda l:F(1) if abs(cos2(l-b))==2 else p
    return sum(w(l)*sg(cos2(l-a))*sg(cos2(l-b)) for l in range(6))/sum(w(l) for l in range(6))
ok("  acceptance p instead of 1/2: E(60 deg) = 1/(1+2p), cosine only at p = 1/2",all(Ep(0,1,F(k,8))==1/(1+2*F(k,8)) for k in range(9)))
# ---------- 3. one cell law on a line: carriers move one cell per tick, detector writes a record
# cell = (right-mover or None, left-mover or None, setting or None, record or None); next value reads cells -1,0,+1
def step(w,K):
    n=len(w); out=[]
    for i in range(n):
        R=w[i-1][0] if i else None; L=w[i+1][1] if i+1<n else None
        _,_,s,r=w[i]
        if s is not None:
            if R is not None: r=side(K,R,s); R=None
            if L is not None: r=side(K,L,s); L=None
        out.append((R,L,s,r))
    return out
D=9; fine=True
for l,a,b in product(range(12),repeat=3):
    w=[(None,None,None,None)]*(2*D+1); w[0]=(None,None,a,None); w[-1]=(None,None,b,None); w[D]=(l,l,None,None)
    for t in range(D+3): w=step(w,12)
    fine&=(w[0][3],w[-1][3])==(side(12,l,a),side(12,l,b))
ok("cell law: 1728 runs give exactly the clock-12 answers, records stay",fine)
# ---------- 4. integer wave, period 6, two paths, loading detectors, guided carrier
f=[2,1,-1,-2,-1,1]; en=lambda g:sum(x*x for x in g)
for s in range(6):
    p=[f[(t-s)%6]+f[t] for t in range(6)]; m=[f[(t-s)%6]-f[t] for t in range(6)]
    want={0:F(1),1:F(3,4),2:F(1,4),3:F(0),4:F(1,4),5:F(3,4)}[s]
    P1=F(sum(1 for u in range(48) if u+en(p)>=48),48); P2=F(sum(1 for u in range(48) if u+en(m)>=48),48)
    both=F(sum(1 for u in range(48) for v in range(48) if u+en(p)>=48 and v+en(m)>=48),48*48)
    ball=[(u<en(p)) for u in range(48)]                       # carrier goes to port 1 iff u < energy there
    if not(P1==want and P1+P2==1 and both==P1*P2 and F(sum(ball),48)==want): ok("wave",False)
ok("integer wave: single-detector shares are cos^2(30 deg * s) exactly; loading detectors double-click with P1 P2 (g2 = 1); guided carrier g2 = 0",True)
ok("empty path is not empty: a loading detector there clicks with share 12/48 although the carrier is elsewhere",F(sum(1 for u in range(48) if u+en(f)>=48),48)==F(1,4))
# second carrier's wave added in the same medium: port share of carrier 2 depends on the phase of carrier 1's empty wave
sh=[F(en([f[(t-s)%6]+f[t] for t in range(6)]),en([f[(t-s)%6]+f[t] for t in range(6)])+en([f[(t-s)%6]-f[t] for t in range(6)])) for s in range(6)]
ok("two carriers in one medium: share of the second runs over 0..1 with the phase of the first (quantum value with one carrier per source: 1/2)",min(sh)==0 and max(sh)==1)
# ---------- 5. records changed when compared
flip=[[1,1],[1,-1]]
ok("records amended at the comparison: S = 4 with 1/4 of the runs amended = (S-2)/8",sum(flip[x][y]*flip[x][y] for x in(0,1) for y in(0,1))==4 and F(sum(1 for x in(0,1) for y in(0,1) if flip[x][y]<0),4)==F(4-2,8))
# ---------- 6. capacity: stabiliser states
def lagr(n):
    vec=range(1,4**n); mask=2**n-1
    om=lambda u,v:(bin((u>>n)&v&mask).count('1')+bin((v>>n)&u&mask).count('1'))&1
    S={frozenset([0])}
    for k in range(n):
        N=set()
        for s in S:
            for v in vec:
                if v not in s and all(om(v,x)==0 for x in s): N.add(s|{x^v for x in s})
        S=N
    return sorted(S,key=sorted),om
Lag=lambda n:eval('*'.join(str(2**k+1) for k in range(1,n+1)) or '1')
def gb(n,k):
    r=F(1)
    for i in range(k): r*=F(2**(n-i)-1,2**(i+1)-1)
    return int(r)
G=lambda m:sum(gb(m,k) for k in range(m+1))
def dec(S,T): return {a^b:(a,b) for a in S for b in T}
def clash(S,T,U,om,d):
    V=[d[u] for u in U if u in d and om(*d[u])==0]
    return any(om(a1,b1) for a1,_ in V for _,b1 in V)
for n in(2,3):
    Ls,om=lagr(n); ok(f"{n} two-level carriers: {len(Ls)} maximal commuting sets",len(Ls)==Lag(n))
    S=Ls[0]; good=True
    for T in Ls:
        k=(len(S&T)).bit_length()-1; m=n-k; d=dec(S,T)
        free=sum(1 for U in Ls if not clash(S,T,U,om,d))
        good&=free<=3*2**m*G(m)*Lag(n)//Lag(m)
    ok("  number of third sets without clash obeys the bound, for every second set",good)
# sign of the clash, with Pauli products as (phase power of i, x, z)
mul=lambda p,q,:( (p[0]+q[0]+2*bin(p[2]&q[1]).count('1'))%4,p[1]^q[1],p[2]^q[2])
X1,X2,Z1,Z2=(0,1,0),(0,2,0),(0,0,1),(0,0,2)
l=mul(mul(X1,X2),mul(Z1,Z2)); r=mul(mul(X1,Z2),mul(X2,Z1))
ok("  sign: (A1A2)(B1B2) = - (A1B2)(A2B1)",l[1:]==r[1:] and (l[0]-r[0])%4==2)
def bits(n):
    g=[1]                                   # numbers of k-dimensional subspaces, by recursion
    for i in range(n): g.append(g[-1]*(2**(n-i)-1)//(2**(i+1)-1))
    G=[1,2]                                 # numbers of all subspaces (Galois recursion)
    for m in range(1,n): G.append(2*G[m]+(2**m-1)*G[m-1])
    best,near,L=-1,0,1
    for m in range(n+1):                    # m = largest distance inside the family
        near+=g[m]*2**(m*(m+1)//2)          # sets within distance m of one set
        if m: L*=2**m+1
        far=n and log2(3*2**m*G[m])+log2(Lag(n))-log2(L)
        best=max(best,min(log2(near),far))
    return n+log2(Lag(n))-best
ok('distance count adds up to all maximal sets',all(sum(gb(n,j)*2**(j*(j+1)//2) for j in range(n+1))==Lag(n) for n in range(1,9)))
for n in(10,20,50,100,200,400):
    b=bits(n); print(f"  n={n}: needed bits >= {b:.0f}, b/n^2 = {b/n/n:.4f}")
ok("needed bits grow like 0.0858 n^2",abs(bits(400)/160000-0.0858)<0.006)
print("all as expected")
