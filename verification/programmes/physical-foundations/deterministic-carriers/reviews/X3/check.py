"""Line X3: own checks of B7 and C1.  Plain python3, nothing imported from the checked files."""
import itertools,random,sys
from fractions import Fraction as F
from math import prod,log2
bad=[]
def ok(t,c,*i):
    print(("ok   " if c else "FAIL ")+t,*i)
    if not c:bad.append(t)
# ---------- 1. clocks (twelfths of integers: compare 2*r with K)
def side(K,l,d):
    r=min((l-d)%K,(d-l)%K);return (4*r<K)-(4*r>K)
def T(K,x,y):
    p=[(side(K,l,x),side(K,l,y)) for l in range(K)];c=[q for q in p if q[0]*q[1]]
    return F(sum(a*b for a,b in c),len(c)),sum(a for a,b in c),sum(b for a,b in c),F(len(c),sum(a!=0 for a,b in p)),F(len(c),sum(b!=0 for a,b in p))
t=[T(12,x,y) for x,y in((2,1),(2,2),(0,1),(0,2))]
ok("clock 12: 1,1,1,1/2, uniform marginals, smallest matched share 4/5",[q[0] for q in t]==[1,1,1,F(1,2)] and all(q[1]==q[2]==0 for q in t) and min(min(q[3:]) for q in t)==F(4,5))
ok("  at eta = 4/5 the limit 4/eta-2 is 3, so this table does not reach it (the usual four settings do)",4/F(4,5)-2==3)
for K,S in((8,4),(16,F(8,3)),(24,F(12,5))):
    q=[T(K,x*K//4,y) for x in(0,1) for y in(K//8,-K//8%K)];s=q[0][0]+q[1][0]+q[2][0]-q[3][0];e=min(min(u[3:]) for u in q)
    ok(f"clock {K}: S = {s} = 4/eta-2 with eta = {e}",s==S==4/e-2)
# 4/eta-2 against random local models with silence
g=random.Random(5);worst=9
for _ in range(20000):
    H=[[g.choice((1,1,-1,-1,0)) for _ in range(4)] for _ in range(g.randint(2,7))];e=F(1);s=0;good=True
    for x in(0,1):
        for y in(2,3):
            c=[h for h in H if h[x]*h[y]]
            if not c:good=False;break
            e=min(e,F(len(c),sum(h[x]!=0 for h in H)),F(len(c),sum(h[y]!=0 for h in H)));s+=(-1 if x and y==3 else 1)*F(sum(h[x]*h[y] for h in c),len(c))
        if not good:break
    if good:worst=min(worst,4/e-2-s)
ok("S <= 4/eta-2 in 20000 random models, limit reached",worst==0)
# ---------- 2. carriers that wait: a cell law.  cell = [right mover, left mover, setting or None, record]
def step(w):
    n=len(w);o=[]
    for i in range(n):
        R,L,s,r=w[i];nR=w[i-1][0] if i and w[i-1][2] is None else None;nL=w[i+1][1] if i+1<n and w[i+1][2] is None else None
        if s is not None:                       # detector: a carrier (wanted setting, answer) stays until its setting is offered
            c=R or L or None
            if c and c[0]==s and r is None:r=(s,c[1]);c=None
            c=c or nR or nL
            o.append((c,None,1-s,r))
        else:o.append((nR,nL,None,r))
    return o
cnt={};D=6;fin=True;diff=set()
for fa,fb,p,q,r in itertools.product((0,1),repeat=5):
    w=[(None,None,None,None)]*(2*D+1);w[0]=(None,None,fa,None);w[-1]=(None,None,fb,None);w[D]=((q,r^(p&q)),(p,r),None,None);tm=[None,None]
    for k in range(D+3):
        w=step(w)
        for j,z in enumerate((w[0],w[-1])):
            if z[3] and tm[j] is None:tm[j]=k
    a,b=w[0][3],w[-1][3];fin&=bool(a and b)
    if a and b:cnt.setdefault((fa,fb,a[0],b[0]),[]).append((-1)**(a[1]^b[1]));diff.add(tm[0]-tm[1])
S={ph:sum((-1 if x*y else 1)*F(sum(cnt[ph+(x,y)]),len(cnt[ph+(x,y)])) for x in(0,1) for y in(0,1)) for ph in itertools.product((0,1),repeat=2)}
ok("waiting carriers: every carrier clicks once, own partner, settings free, S = 4 for every phase; the only trace is the time difference",fin and set(S.values())=={4} and diff=={-1,0,1},sorted(diff))
# ---------- 3. acceptance rules
def C(d):return {0:F(1),1:F(1,2),2:F(-1,2),3:F(-1)}[min(d%6,-d%6)]
sg=lambda v:(v>0)-(v<0)
rec=lambda d,ra,rb:F(sum(sg(C(l))*sg(C(l-d))*ra(l)*rb(l-d) for l in range(6)))/sum(ra(l)*rb(l-d) for l in range(6))
one=lambda l:F(1);lin=lambda l:abs(C(l));en=lambda l:C(l)**2
ok("six directions: a loading detector that fills with |cos| gives the cosine exactly; with energy cos^2 it gives 2/3 at 60 deg",all(rec(d,one,lin)==C(d) for d in range(6)) and rec(1,one,en)==F(2,3))
ok("  both sides loading with |cos|: 3/5 at 60 deg, stronger than quantum",rec(1,lin,lin)==F(3,5))
p=[F(k,20) for k in range(1,21)];e=[1/(1+2*x) for x in p]          # Gram condition (1+e)^2(1-2e)>=0, local limit e<=1/3
ok("  acceptance p: stronger than quantum for p<1/2, quantum and not classical for 1/2<=p<1, classical at p=1",all(((1+u)**2*(1-2*u)>=0)==(x>=F(1,2)) and (u<=F(1,3))==(x==1) for x,u in zip(p,e)))
import math
for K in(6,10,14,34,102):
    A=[1 if 4*min(l,K-l)<K else -1 for l in range(K)];B=[math.cos(2*math.pi*l/K) for l in range(K)]
    if max(abs(sum(A[l]*B[(l-d)%K] for l in range(K))/sum(map(abs,B))-B[d]) for d in range(K))>1e-12:ok("cos for all K",False)
ok("  the same for K = 10, 14, 34, 102 (no border ties): cosine for all angles",True)
both=F(2,3);ok("  roles exchanged at random, six directions: matched share is 4/5 (2/3 belongs to directions in space)",both/((1+both)/2)==F(4,5) and F(1,2)/((1+F(1,2))/2)==F(2,3))
# ---------- 4. stabiliser sets
def gb(n,k):return prod(2**(n-i)-1 for i in range(k))//prod(2**(i+1)-1 for i in range(k))
L=lambda n:prod(2**k+1 for k in range(1,n+1))
G=lambda m:sum(gb(m,k) for k in range(m+1))
def setup(n):
    N=4**n;q=2**n-1;pc=lambda k:bin(k).count('1');om=lambda u,v:(pc(u>>n&v&q)+pc(v>>n&u&q))&1
    def beta(u,v):
        e=(pc(u>>n&u&q)+pc(v>>n&v&q)+2*pc(u&q&v>>n)-pc((u^v)>>n&(u^v)&q))%4;return e//2     # P(u)P(v) = (-1)^beta P(u+v)
    S={frozenset([0])}
    for _ in range(n):S={s|{x^v for x in s} for s in S for v in range(1,N) if v not in s and all(om(v,x)==0 for x in s)}
    return sorted(map(sorted,S)),om,beta
def add(b,es,N):
    b=dict(b);m=(1<<N)-1
    for e in es:
        while e&m:
            p=(e&m).bit_length()-1
            if p in b:e^=b[p]
            else:b[p]=e;break
        else:
            if e:return None
    return b
def world(n):
    Ls,om,beta=setup(n);N=4**n;mem={}
    def eq(i,j):
        if i>j:i,j=j,i
        if(i,j) not in mem:mem[i,j]={(1<<a)^(1<<b)^(1<<(a^b))^(beta(a,b)<<N) for S,U in((Ls[i],Ls[j]),(Ls[i],Ls[i])) for a in S for b in U if a and b and a!=b and om(a,b)==0}
        return mem[i,j]
    return Ls,eq,N
for n in(2,3):
    Ls,eq,N=world(n);good=len(Ls)==L(n);S=set(Ls[0]);seen={}
    for t in range(1,len(Ls)):
        m=n-(len(S&set(Ls[t])).bit_length()-1);b0=add(add({},eq(0,0),N),eq(0,t),N);b0=add(b0,eq(t,t),N);c=0
        for u in range(len(Ls)):
            b=add(b0,eq(0,u),N)
            for j in(t,u):b=b if b is None else add(b,eq(j,u),N)
            c+=b is not None
        seen.setdefault(m,set()).add(c);good&=c<=3*2**m*G(m)*L(n)//L(m)
    ok(f"n = {n}: third sets that can share a full start with two given ones, by distance; B7's bound holds",good,{m:(sorted(c),3*2**m*G(m)*L(n)//L(m)) for m,c in seen.items()})
Ls,eq,N=world(2);best=0
def grow(f,b,c):
    global best;best=max(best,f and len(f) or 0)
    for k,i in enumerate(c):
        if len(f)+len(c)-k<=best:return
        nb=b
        for j in f+[i]:
            nb=add(nb,eq(j,i),N)
            if nb is None:break
        if nb is not None:grow(f+[i],nb,c[k+1:])
grow([],{},list(range(15)))
ok("n = 2: at most 5 sets share a full start (two questions suffice), the published value 5*3^(n-2)",best==5)
ok("naming a stabiliser preparation needs more than n(n+3)/2 bits, n(n+3)/2+2 suffice",all(2**n*L(n)>2**(n*(n+3)//2) and 2**n*L(n)<=2**(n*(n+3)//2+2) for n in range(1,60)))
lg=lambda x:log2(x>>max(0,x.bit_length()-60))+max(0,x.bit_length()-60)
Gs=[1,2]
for m in range(1,130):Gs.append(2*Gs[m]+(2**m-1)*Gs[m-1])
def b7(n):
    near=best=0
    for m in range(n+1):near+=gb(n,m)*2**(m*(m+1)//2);best=max(best,min(near,3*2**m*Gs[m]*L(n)//L(m)))
    return n+lg(L(n))-lg(best)
lift=lambda n,m,c:sum(gb(n-m,i)*2**(i*m+i*(i+1)//2) for i in range(min(n-m,c)+1))
def mine(n):return n+lg(L(n))-lg(max(min(3*2**m*Gs[m],3*(2*n+2)*4**(n+1))*lift(n,m,m//2) for m in range(n+1)))
kwb=lambda n:n+lg(L(n))-log2(5)-(n-2)*log2(3)
ok("lift count adds up",all(lift(n,m,n)*L(m)==L(n) for n in range(1,9) for m in range(n+1)))
v=[(n,round(b7(n)),round(mine(n)),round(kwb(n))) for n in(20,60,100)]
ok("bits needed (n, B7, two-question bound of X3, published)",v[0][1]==53 and v[2][1]==960 and all(a<b<c for _,a,b,c in v),v)
# ---------- 5. certificate of C1: exact count over the outside cells that matter
f=lambda s:2<=s<=4
Y=[(y,z) for y in range(-4,5) for z in range(-4,5) if abs(y)+abs(z)<=4]
nb=lambda c:[(c[0]+1,c[1]),(c[0]-1,c[1]),(c[0],c[1]+1),(c[0],c[1]-1)]
v0=lambda c:int(c==(1,0))
rel=[c for c in Y if sum(map(v0,nb(c)))==1]                         # only here slice 2 of the face depends on slice 1 outside
near=[c for c in Y if any(d in rel for d in nb(c)) or c in rel]
from collections import defaultdict
tot=0;cert=[0,0];short=[0,0];wrong=0;s23=[defaultdict(int),defaultdict(int)];four=[defaultdict(int),defaultdict(int)]
core=[c for c in near if c in nb((0,0))];rest=[c for c in near if c not in core]
for b in(0,1):
    for e in itertools.product((0,1),repeat=len(rel)):
        s2=dict(zip(rel,e));s2[0,0]^=b;g2=lambda c:s2.get(c,0);v1=dict(zip(rel,e))
        # rest cells: fair bits of slice 2 at x=1, each enters one face cell only: number of choices that keep that cell 0
        free=1
        for c in rest:
            if abs(c[0])+abs(c[1])<=3:free*=sum((v0(c)^f(k+sum(map(g2,nb(c)))))==0 for k in(0,1))
            else:free*=2
        for o in itertools.product((0,1),repeat=len(core)):
            x1=dict(zip(core,o));s3={c:v0(c)^f(x1[c]+sum(map(g2,nb(c)))) for c in core};s3o0=v0((0,0))
            for far in(0,1):
                out=v1[0,0]^f(g2((0,0))+far+sum(x1[c] for c in core));s3o=s3o0^f(sum(map(g2,nb((0,0)))))   # origin: x1 at origin adds one more
                for xo in(0,1):
                    s3o=f(xo+sum(map(g2,nb((0,0)))))
                    s4=g2((0,0))^f(sum(s3.values())+out)
                    pat=s3o==0 and all(s3[c]==(c==(-1,0)) for c in core)
                    wt=2**len(rest)
                    if pat:short[b]+=wt;wrong+=s4!=1-b
                    if pat and all(g2(c)==0 for c in rel if c!=(0,0)):cert[b]+=free;wrong+=s4!=1-b
                    k=tuple(g2(c) for c in rel)+tuple(s3[c] for c in core)+(s3o,)
                    s23[b][k]+=1;four[b][k+(s4,)]+=1
N0=2**(len(rel)+len(core)+2)
ok("certificate: exactly 1/256 per value of b, shorter one 3/256, never wrong",[F(c,N0*2**len(rest)) for c in cert]==[F(1,256)]*2 and [F(c,N0*2**len(rest)) for c in short]==[F(3,256)]*2 and wrong==0)
ok("  slices 2 and 3 of these face cells have the same law for b = 0 and 1",s23[0]==s23[1])
sure=[F(sum(n for k,n in four[b].items() if k not in four[1-b]),N0) for b in(0,1)]
ok("  a device that keeps slices 2 and 3 of nine face cells and slice 4 of the marked cell is sure with chance",min(sure)>=F(9,256),sure)
# ---------- 6. trade bound of C1, random laws of two views with one clean value
good=True
for _ in range(3000):
    n=g.randint(2,5);a=[g.randint(0,9) for _ in range(n)];b=[g.randint(0,9) for _ in range(n)];a[0]+=1;b[0]+=1
    a=[F(x,sum(a)) for x in a];b=[F(x,sum(b)) for x in b];tv=sum(abs(x-y) for x,y in zip(a,b))/2
    good&=sum(max(x,y) for x,y in zip(a,b))/2-F(1,2)==tv/2<=(2-a[0]-b[0])/2
ok("best success - 1/2 = half the distance <= mean chance of a wrong reading",good)
print("all as expected" if not bad else "NOT as expected: "+"; ".join(bad))
