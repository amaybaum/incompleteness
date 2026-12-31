from fractions import Fraction as F
from itertools import product
import random
random.seed(1)
# --- 1. c >= a+b-1, exact, plus tight cases
def adv(like):  # like[x]=(p00,p01,p10,p11) likelihoods; uniform prior
    a=b=c=F(0)
    for p in like:
        a+=abs(p[0]+p[1]-p[2]-p[3]); b+=abs(p[0]+p[2]-p[1]-p[3]); c+=abs(p[0]+p[3]-p[1]-p[2])
    return a/4,b/4,c/4
bad=0
for _ in range(3000):
    k=random.randint(1,5); M=[[random.choice([0,0,1,2,5]) for _ in range(4)] for _ in range(k)]
    M.append([1,1,1,1]); s=[sum(r[j] for r in M) for j in range(4)]
    a,b,c=adv([[F(r[j],s[j]) for j in range(4)] for r in M]); bad+= a+b>1+c
print("1. violations of a+b<=1+c:",bad)
c=F(2,5); q=[(1+c)/2,(1-c)/4,(1-c)/4,F(0)]
like=[[q[j^s] for j in range(4)] for s in range(4)]
print("   tight example (a,b,c):",adv(like), "sum columns",[sum(r[j] for r in like) for j in range(4)])
# --- 2. one carrier, 4 states, D4 available + any extra deterministic map f
sw=(0,2,1,3); fa=(2,3,0,1); fb=(1,0,3,2)
D=(1,-1,-1,1)
def visC(g,pts=range(4)): return sum(D[x]*g[x] for x in range(4))!=0
def orbit(gens,g0):
    S={g0};st=[g0]
    while st:
        g=st.pop()
        for f in gens:
            h=tuple(g[f[x]] for x in range(len(f)))
            if h not in S: S.add(h);st.append(h)
    return S
rd=(0,0,1,1); n=0; mism=0; bij=0; const=0
for f in product(range(4),repeat=4):
    ok=not any(visC(g) for g in orbit([sw,fa,fb,f],rd))
    push=[0]*4
    for x in range(4): push[f[x]]+=D[x]
    cond=tuple(push) in {D,tuple(-d for d in D),(0,0,0,0)}
    mism+= ok!=cond; n+=ok; bij+= ok and len(set(f))==4; const+=ok and len(set(f))==1
print("2. maps f keeping C unreadable:",n,"of 256; mismatches with rule f*D in {0,+-D}:",mism,"; bijections:",bij,"; constants:",const)
# --- 3. two cells (x1,p1,x2,p2): system 1 holds (a,b); device x2 known 0, p2 uniform
pts=list(product((0,1),repeat=4)); ix={p:i for i,p in enumerate(pts)}
mk=lambda fn: tuple(ix[tuple(v%2 for v in fn(*p))] for p in pts)
H1=mk(lambda x,p,y,q:(p,x,y,q)); H2=mk(lambda x,p,y,q:(x,p,q,y))
C12=mk(lambda x,p,y,q:(x,p+q,y+x,q)); C21=mk(lambda x,p,y,q:(x+y,p,y,q+p))
T=[mk(lambda x,p,y,q:(x+1,p,y,q)),mk(lambda x,p,y,q:(x,p,y+1,q))]
gens=[H1,H2,C12,C21]+T
x2=tuple(p[2] for p in pts); x12=tuple(2*p[0]+p[2] for p in pts)
def info(g,clean):
    qs=(0,) if clean else (0,1); r=[]
    for ch in ((1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1)):
        d={}
        for a in (0,1):
            for b in (0,1):
                for q in qs:
                    v=g[ix[(a,b,0,q)]]; d[v]=d.get(v,0)+F(ch[2*a+b],4*len(qs))
        r.append(sum(abs(v) for v in d.values()))
    return tuple(r)
for clean in (False,True):
    O=orbit(gens,x12); I=set(info(g,clean) for g in O)
    print("3. device fully known" if clean else "3. device half known",": joint readouts",len(O),"(a,b,c) attained:",[tuple(map(str,t)) for t in sorted(I)])
# group order by orbit of the identity labelling
print("   group order:",len(orbit(gens,tuple(range(16)))))
# --- 4. one extra law on two cells: how often does C stay hidden?
def survives(f):
    S={x2};st=[x2]
    while st:
        g=st.pop()
        if info(g,False)[2]!=0: return False
        for h in gens+[f]:
            k=tuple(g[h[x]] for x in range(16))
            if k not in S: S.add(k);st.append(k)
    return True
tr=0
for i in range(16):
    for j in range(i):
        f=list(range(16)); f[i],f[j]=j,i; tr+=survives(tuple(f))
G=orbit(gens,tuple(range(16)))
rp=[tuple(random.sample(range(16),16)) for _ in range(150)]
print("4. transpositions surviving:",tr,"of 120; random bijections:",sum(survives(f) for f in rp),"of",sum(f not in G for f in rp),
 "outside the group; random maps:",sum(survives(tuple(random.randrange(16) for _ in range(16))) for _ in range(150)),"of 150")
