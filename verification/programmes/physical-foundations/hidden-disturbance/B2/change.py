"""Unavoidable change: least numbers, optimal models, local models.  Exact unless marked."""
from fractions import Fraction as F
from itertools import product, permutations, combinations
import math, random
import numpy as np
bad=0
def say(n,ok,e=''):
    global bad; bad+=not ok; print(('ok   ' if ok else 'FAIL ')+n,e)
# ---- strings of n letters as (x,z) bit masks, T = i^{x.z} X^x Z^z ; product sign for commuting ones
pc=lambda a:bin(a).count('1')
def sign(a,b):
    """T_a T_b = s T_{a+b} for commuting a,b"""
    (x,z),(u,w)=a,b
    # X^x Z^z X^u Z^w = (-1)^{z.u} X^{x+u} Z^{z+w}
    k=pc(x&z)+pc(u&w)-pc((x^u)&(z^w))+2*pc(z&u); k%=4
    assert k in(0,2); return 1 if k==0 else -1
comm=lambda a,b:(pc(a[0]&b[1])+pc(a[1]&b[0]))%2==0
def lines(n):
    P=[(x,z) for x in range(2**n) for z in range(2**n) if x|z]; ix={p:i for i,p in enumerate(P)}; L=set()
    for a,b in combinations(P,2):
        if comm(a,b):
            c=(a[0]^b[0],a[1]^b[1]); s=sign(a,b)
            L.add((tuple(sorted((ix[a],ix[b],ix[c]))),s))
    return P,sorted(L)
print('== 1. least number of runs in which a settled list must fail ==')
sq=[((0,1,2),-1),((3,4,5),-1),((6,7,8),-1),((0,3,6),1),((1,4,7),1),((2,5,8),1)]
def least(n,L):
    """exact minimum over all 2^n lists, bit-parallel"""
    N=1<<n; V=[((np.arange(N)>>i)&1).astype(np.uint8) for i in range(n)]
    t=np.zeros(N,dtype=np.int16)
    for q,s in L: t+=(np.bitwise_xor.reduce([V[i] for i in q])!=(s<0))
    return int(t.min())
say('three couples, six runs (the round before): 1 of 6', least(9,sq)==1)
P2,L2=lines(2); neg=sum(s<0 for _,s in L2)
say('two bodies with single questions: 15 questions, 15 runs of three, 3 of them odd; at least 3 fail', (len(P2),len(L2),neg,least(15,L2))==(15,15,3,3))
ghz=[((0,1,2),1),((0,4,5),-1),((3,1,5),-1),((3,4,2),-1)]
say('three linked bodies, single questions only: 1 of 4', least(6,ghz)==1)
P3,L3=lines(3); random.seed(5); best=999
inc=[[] for _ in P3]
for k,(q,s) in enumerate(L3):
    for i in q: inc[i].append(k)
for trial in range(12):
    v=[random.choice((1,-1)) for _ in P3]; b=[v[q[0]]*v[q[1]]*v[q[2]]!=s for q,s in L3]; T=2.0
    for step in range(6000):
        i=random.randrange(63); d=sum(1-2*b[k] for k in inc[i])
        if d<=0 or random.random()<math.exp(-d/T):
            v[i]=-v[i]
            for k in inc[i]: b[k]=not b[k]
        T=max(.25,T*.9993)
        best=min(best,sum(b)) if step%20==0 or d<0 else best
say('three bodies, 315 runs: a list with 63 failures exists (search); averaging over pairs of bodies shows that 63 = 1/5 is least', len(L3)==315 and best==63, f'found {best}')
# trace identity:  sum over commuting ordered (a,b) of f(a)f(b)f(a+b)sign = tr F^3 / 2^n
def mat(p,n):
    X=np.array([[0,1],[1,0]],complex); Z=np.diag([1,-1]).astype(complex); M=np.eye(1)
    for i in range(n):
        m=np.eye(2,dtype=complex)
        if p[0]>>i&1: m=m @ X
        if p[1]>>i&1: m=m @ Z
        M=np.kron(M,m)
    return (1j)**pc(p[0]&p[1])*M
rng=np.random.default_rng(1); err=0
for n in(1,2):
    A=[(x,z) for x in range(2**n) for z in range(2**n)]; M=[mat(a,n) for a in A]
    for _ in range(4):
        f=dict(zip(A,rng.choice([1,-1],len(A)))); S=sum(f[a]*f[b]*f[(a[0]^b[0],a[1]^b[1])]*sign(a,b) for a in A for b in A if comm(a,b))
        Fm=sum(f[a]*m for a,m in zip(A,M)); err=max(err,abs(S-np.trace(Fm @ Fm @ Fm).real/2**n), abs(np.trace(Fm @ Fm).real-8**n))
say('trace identity behind the bound 1/2 - 2^(-n/2) (numerical, n=1,2)', err<1e-9, f'{err:.0e}')
def tb(n):
    D=2**n; N=(D**4+D*D)/2; d=3*D*D-2; return .5*(1-(D**3.5-d)/(N-d))
say('bound for proper runs', all(tb(n)>=.5-2**(-n/2) for n in range(2,40)) and [round(((2**n)**4-5*(2**n)**2+4)/12) for n in(2,3)]==[15,315], str({n:round(tb(n),3) for n in(3,4,5,6,8,10,20)}))
print('== 2. n like bodies, each holding settled x,y,z: c = xyz; a full comparison of two with equal c must fail ==')
say('least share of failing couples = (m-1)/(2m-1) for n=2m and for n=2m-1... exact', all(min(F(math.comb(k,2)+math.comb(n-k,2),math.comb(n,2)) for k in range(n+1))==F((n+1)//2-1,2*((n+1)//2)-1) for n in range(2,60)),
    str([str(min(F(math.comb(k,2)+math.comb(n-k,2),math.comb(n,2)) for k in range(n+1))) for n in(2,3,4,6,8,20)]))
print('== 3. a local world: each contact changes only the two bodies it touches ==')
# body: [x,y,z] bits as +-1, memory (partner, {letter: answer})
def contact(w,i,j,l):
    a,b=w[i],w[j]; kick=0
    if a[3] is None or a[3][0]!=j or b[3] is None or b[3][0]!=i: a[3]=(j,{}); b[3]=(i,{})
    mem=a[3][1]; oth=[k for k in range(3) if k!=l]
    if l not in mem and all(k in mem for k in oth):
        want=-mem[oth[0]]*mem[oth[1]]
        if a[l]*b[l]!=want: a[l]=-a[l]; kick=1
    r=a[l]*b[l]; mem[l]=r; b[3][1][l]=r
    return r,kick
runs=[[(c,l) for l in range(3)] for c in range(3)]+[[(c,l) for c in range(3)] for l in range(3)]; cp=[(0,1),(1,2),(0,2)]
def total(start,orders=True):
    """start: list of (weight, three bodies).  Returns set over orders of (kicks, all products right, laws uniform or as expected)"""
    res=set(); ok=True; laws=[]
    for r in range(6):
        ks=set()
        for o in permutations(runs[r]):
            k=F(0); L={}
            for p,bodies in start:
                w=[list(b)+[None] for b in bodies]; a=[]; kk=0
                for c,l in o: x,q=contact(w,*cp[c],l); a.append((c,l,x)); kk|=q
                ok&=math.prod(x for *_,x in a)==(-1 if r<3 else 1); k+=p*kk
                a=tuple(x for *_,x in sorted(a)); L[a]=L.get(a,0)+p
            ks.add(k); laws.append((r,tuple(sorted(L.items()))))
        ok&=len(ks)==1; res.add((r,ks.pop()))
    return sum(k for _,k in res),ok,laws
pm=(1,-1); body=[(x,x*z*c,z) for x,z,c in product(pm,repeat=3)]
iid=[(F(1,512),b) for b in product(body,repeat=3)]
link=[(p,b) for p,b in iid if len({math.prod(q) for q in b})==2]; link=[(F(1,len(link)),b) for _,b in link]
t,ok,laws=total(iid); say('independent fair bodies: right products in every run and every order, change 3/2 = 1/2 per full comparison', ok and t==F(3,2) and all(v==F(1,4) for _,L in laws for _,v in L) and all(len(L)==4 for _,L in laws), str(t))
t,ok,laws2=total(link); say('bodies with c not all equal: change exactly 1, same statistics in every run and order', ok and t==1 and laws2==laws, str(t))
xp=[(F(1,64),b) for b in product([b for b in body if b[0]==1],repeat=3)]
t,ok,l3=total(xp); say('three X+ bodies: products right in every order, change 3/2 (XX is NOT kept: fair after YY and ZZ)', ok and t==F(3,2), str(t))
print('== 4. which run is going to be changed may even be known ==')
L=[(v,[c for c,(q,s) in enumerate(sq) if math.prod(v[i] for i in q)!=s]) for v in product(pm,repeat=9)]; L=[(v,c[0]) for v,c in L if len(c)==1]
good=True
for c0 in range(6):
    S=[v for v,c in L if c==c0]; good&=len(S)==16
    for c,(q,s) in enumerate(sq):
        cnt={}
        for v in S:
            u=[v[i] for i in q]
            if c==c0: u[2]=-u[2]
            cnt[tuple(u)]=cnt.get(tuple(u),0)+1
        good&=sorted(cnt.values())==[4]*4 and all(math.prod(k)==s for k in cnt)
    good&=all(sum(v[i] for v in S)==0 for i in range(9))
say('sorted by the run that will be changed: all six runs still show the same uniform statistics', good)
print('== 5. is the total 1 reached for every table of averages? linear programme (floating point) ==')
def lp(A,b,c):
    """max c.x, A x<=b, x>=0, b>=0; Bland after many steps"""
    m,n=A.shape; T=np.zeros((m+1,n+m+1)); T[:m,:n]=A; T[:m,n:n+m]=np.eye(m); T[:m,-1]=b; T[m,:n]=-c; B=list(range(n,n+m))
    for it in range(5000):
        r=T[m,:-1]; 
        if it<300:
            j=int(np.argmin(r)); 
            if r[j]>-1e-9: break
        else:
            J=np.where(r<-1e-9)[0]
            if len(J)==0: break
            j=int(J[0])
        col=T[:m,j]; R=np.where(col>1e-9,T[:m,-1]/np.where(col>1e-9,col,1),np.inf); i=min(np.where(R<=R.min()+1e-12)[0],key=lambda k:B[k])
        T[i]/=T[i,j]; 
        for k in range(m+1):
            if k!=i: T[k]-=T[k,j]*T[i]
        B[i]=j
    x=np.zeros(n+m); x[B]=T[:m,-1]; return T[m,-1],x[:n]
A1=[];
for q,s in sq:
    for t in product(pm,repeat=3):
        if math.prod(t)==s:
            r=np.zeros(18)
            for i,ti in zip(q,t): r[i]=-ti; r[9+i]=ti
            A1.append(r)
A1=np.array(A1); b1=np.ones(len(A1))
var=[(v,c,j) for v,c in L for j in(1,2)]; V=np.array([v for v,_,_ in var],float)
Z=np.zeros((12,len(var)))
for k,(v,c,j) in enumerate(var): Z[2*c+j-1,k]=v[sq[c][0][j]]
A2=np.vstack([np.ones(len(var)),Z,-Z]); b2=np.r_[1+0*1.,1e-9*np.arange(1,25)]
types={}; worst=0
for _ in range(60):
    w=rng.integers(-9,10,9).astype(float)
    o1,x=lp(A1,b1,np.r_[w,-w]); m=x[:9]-x[9:]; o2,_=lp(A2,b2,V @ w); worst=max(worst,o1-o2)
    k=(int(sum(abs(m)>.999)),int(sum(abs(m)<.001))); types[k]=types.get(k,0)+1
say('60 random directions: every table with chances >= 0 in all six runs is reached with total change 1', worst<1e-5, f'gap {worst:.1e}; corners (number certain, number fair): {types}')
print('all as expected' if not bad else f'{bad} FAILED')
