"""CX: escapes from 'one spread kept by every contact', built independently of C2's programs (exact fractions)."""
from fractions import Fraction as F
from itertools import product, permutations
from math import sin,pi
Q=[(i,j) for i in range(3) for j in range(3)]
LN=[frozenset((i,j) for j in range(3)) for i in range(3)]+[frozenset((i,j) for i in range(3)) for j in range(3)]
par=lambda L:1 if LN.index(L)<3 else 0             # lines odd, columns even
X=[(k,frozenset(zip(sorted(L),v))) for k,L in enumerate(LN) for v in product((0,1),repeat=3) if sum(v)%2==par(L)]
def step(q,bit,x):                                 # settled: shown; unsettled: bit shown, the one fitting value kept, third filled
    k,v=x; d=dict(v)
    if q in d: return d[q],x
    r=next(r for r in d if r[0]==q[0] or r[1]==q[1]); m=next(m for m,L in enumerate(LN) if r in L and q in L)
    t=next(iter(LN[m]-{r,q})); n={r:d[r],q:bit,t:(d[r]+bit+par(LN[m]))%2}; return bit,(m,frozenset(n.items()))
n=len(X); even={x:F(1,n) for x in X}
def push(mu,q):
    o={x:F(0) for x in X}
    for x,p in mu.items():
        for b in (0,1): o[step(q,b,x)[1]]+=p/2
    return o
each=[push(even,q)==even for q in Q]
av={x:sum(push(even,q)[x] for q in Q)/9 for x in X}
print("1 odd nine-comparison world: contents",n,"; even spread kept by single contacts:",sum(each),"of 9 ; kept by 'some contact at random':",av==even)
# 2 same world with its digits inside: contents (x, endless fair bits). Reading an unsettled q uses the first bit and shifts; the bits stay fair and independent of the new x?
T=4; ok=True
for q in Q:
    for x in X:
        out={}
        for bits in product((0,1),repeat=T):
            unsettled=q not in dict(x[1]); b,y=step(q,bits[0],x); rest=bits[1:] if unsettled else bits[:-1]
            out.setdefault(y,[]).append(rest)
        for y,l in out.items(): ok&=len({l.count(r) for r in product((0,1),repeat=T-1)})==1
print("2 digits inside, no device digit: law of the remaining bits stays fair after each of the 9 contacts, given x and given the answer:",ok)
# 3 one body, six settled directions of X,Y,Z and the intermediate test
f=lambda t:sin(t/2)**2
print("3 one body: differ 0-90 deg %.4f ; 0-45 plus 45-90 %.4f"%(f(pi/2),2*f(pi/4)),"; largest lower bound on failed repeats: N, 1/N-sin^2(pi/2N):",max((1/N-f(pi/N),N) for N in range(2,12)))
# 4 controls that keep the spread: lambda uniform on the circle, answer = half circle, new lambda uniform in the half circle shown (m=24 points)
m=24; h=lambda a,l:int((l-a)%m<m//2)
def rd(a,l): return [(h(a,l),y) for y in range(m) if h(a,y)==h(a,l)]
kept=all([sum(F(1,m//2) for l in range(m) for b,y in rd(a,l) if y==z) for z in range(m)]==[1]*m for a in range(m))
dif=lambda a,c:sum(F(1,m*(m//2)) for l in range(m) for b,y in rd(a,l) if h(c,y)!=b)
print("4 kept circle: kept",kept,"; differ 0-90:",dif(0,6),"; 0-45 + 45-90:",dif(0,3)+dif(3,9-3),"; linear:",[str(dif(0,k)) for k in (1,2,3,6,12)])
# 5 label couples: every plan of up to 4 J-contacts, left plan x adaptive or not: law of the right record doesn't depend on left acts
fr=None
def J(side,l,s):
    me,ot=s[side],s[1-side]
    if me is not None: return [(F(1),me[1],s)]
    o=[]
    for b in (0,1):
        p=F(1,2) if ot is None else F(int(b==ot[1]^(l&ot[0])))
        if p: t=list(s); t[side]=(l,b); o.append((p,b,tuple(t)))
    return o
starts=[(fr,fr)]+[((a,b),fr) for a in (0,1) for b in (0,1)]+[(fr,(a,b)) for a in (0,1) for b in (0,1)]
bad=0;cnt=0
def laws(s,acts):   # acts: list of ('L',l) or ('R',l); returns law of right record
    cur={(s,()):F(1)}
    for sd,l in acts:
        nxt={}
        for (t,r),p in cur.items():
            for pp,b,u in J(0 if sd=='L' else 1,l,t):
                k=(u,r+((l,b),) if sd=='R' else r); nxt[k]=nxt.get(k,0)+p*pp
        cur=nxt
    o={}
    for (t,r),p in cur.items(): o[r]=o.get(r,0)+p
    return o
for s in starts:
    for L in range(1,5):
        for a in product(product('LR',(0,1)),repeat=L):
            cnt+=1; bad+=laws(s,a)!=laws(s,[c for c in a if c[0]=='R'])
print("5 label couples: plans",cnt,"; right record changed by left acts:",bad)
