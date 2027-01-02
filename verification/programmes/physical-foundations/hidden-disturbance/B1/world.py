# The law: bodies with two bits q, p. Exact counts only.
# linear contacts: read i->j (q_j+=q_i, p_i+=p_j), turn i (q<->p), shear i (p+=q).
# deciding contact c,a,b: q_b+=q_c q_a, p_a+=q_c p_b, p_c+=q_a p_b  (c decides whether a is read by b).
from fractions import Fraction as F
from itertools import product, permutations
from math import log, sqrt
def enc(v): return sum(b<<i for i,b in enumerate(v))
def dec(x,n): return [x>>i&1 for i in range(2*n)]          # q_i at 2i, p_i at 2i+1
def table(f,n): 
    t=[]
    for x in range(4**n):
        v=dec(x,n); f(v); t.append(enc(v))
    return t
def read(i,j):
    def f(v): v[2*j]^=v[2*i]; v[2*i+1]^=v[2*j+1]
    return f
def turn(i):
    def f(v): v[2*i],v[2*i+1]=v[2*i+1],v[2*i]
    return f
def shear(i):
    def f(v): v[2*i+1]^=v[2*i]
    return f
def decide(c,a,b):
    def f(v):
        qc,qa,pb=v[2*c],v[2*a],v[2*b+1]; v[2*b]^=qc&qa; v[2*a+1]^=qc&pb; v[2*c+1]^=qa&pb
    return f
def linear(n): return [table(read(i,j),n) for i,j in permutations(range(n),2)]+[table(turn(i),n) for i in range(n)]+[table(shear(i),n) for i in range(n)]
def sharp(S,n):   # number of bodies whose q AND p are both fixed by the q's of the bodies outside the sharp group (simultaneously)
    best=0
    for m in range(1,2**n):
        G=[i for i in range(n) if m>>i&1]; R=[i for i in range(n) if not m>>i&1]; d={}
        if all(d.setdefault(tuple(x>>2*i&1 for i in R),k)==k for x in S for k in [tuple(x>>2*i&3 for i in G)]): best=max(best,len(G))
    return best
def reach(start,n,moves,stop=True,cap=60000):
    seen={start}; fr=[start]; depth=0; mx=sharp(start,n)
    while fr and len(seen)<cap:
        if stop and mx: return depth,len(seen),mx
        new=[]
        for S in fr:
            for mv in moves:
                for T in mv(S):
                    if T not in seen: seen.add(T); new.append(T); mx=max(mx,sharp(T,n))
        fr=new; depth+=1 if new else 0
    reach.seen=seen; return depth,len(seen),mx
mk=lambda t:(lambda S:[frozenset(t[x] for x in S)])
def carrier(c,a,b,n,leave=True):   # a fresh carrier e (q_e=0, p_e even) copies q_c, decides whether b reads a, and leaves for ever
    def g(S):
        out={0:{},1:{}}
        for x in S:
            for pe in (0,1):
                v=dec(x,n); qe=v[2*c]; v[2*c+1]^=pe; v[2*b]^=qe&v[2*a]; v[2*a+1]^=qe&v[2*b+1]
                y=enc(v); out[qe][y]=out[qe].get(y,0)+1
        r=[]
        for d in out.values():
            if d:
                assert len(set(d.values()))==1      # still an even spread on its support
                r.append(frozenset(d))
        return r
    return g
n=3; L=[mk(t) for t in linear(n)]
start=frozenset(enc([0,a,0,b,0,c]) for a,b,c in product((0,1),repeat=3))
print("1  three bodies, q known, p even")
print("   linear contacts only: (rounds, knowledge states, most exposed bodies) =",reach(start,n,L,False))
C=[carrier(*t,n) for t in permutations(range(n),3)]
r=reach(start,n,L+C,False); print("   plus deciding carriers that leave:",r,"; half-known states in all:",3*5*9*8); assert r[1:]==(1080,0)
ALL=reach.seen; ok=0; quiet=0
for S in ALL:
    for f in range(1,64):      # question f = sum of chosen q's and p's; its kick d swaps the roles of q and p
        d=sum(((f>>2*i&1)<<(2*i+1))|((f>>(2*i+1)&1)<<2*i) for i in range(n))
        hid=frozenset(x^d for x in S)==S; cert=len({bin(x&f).count('1')&1 for x in S})==1
        ok+=hid==cert; quiet+=hid
assert ok==1080*63; print('   reading any of the 63 questions in any of the 1080 states: kick invisible exactly when the answer was already certain:',ok,'cases, invisible in',quiet)
def direct(c,a,b,n):   # a copy of q_c leaves for good; then body c decides ITSELF
    t=table(decide(c,a,b),n); cp=[x^(2<<2*c) for x in range(4**n)]
    def g(S):
        r=[]
        for v in (0,1):
            T=frozenset(x for x in S if x>>2*c&1==v)
            if T:
                U=[y for x in T for y in (x,cp[x])]; m=[U.count(y) for y in set(U)]; assert len(set(m))==1
                r.append(frozenset(t[y] for y in U))
        return r
    return g
r=reach(start,n,L+[direct(*t,n) for t in permutations(range(n),3)],False); print("   plus bodies that decide themselves, one copy lost:",r); assert r[1:]==(1080,0)
D=[mk(table(decide(*t),n)) for t in permutations(range(n),3) if t[0]<t[1]]
r=reach(start,n,L+D,True); print("   plus deciding bodies that leave no trace: first exposed body after",r[0],"contacts"); 
one=frozenset(enc([0,0,0,b,0,c]) for b,c in product((0,1),repeat=2))
r=reach(one,n,L,False); print("2  one exposed body at the start, linear contacts, all plans:",r); assert r[2]==1

print("3  second reading of the same q: target t, old record r, new meter m (q_m=0)")
for bt,bm in ((F(0),F(0)),(F(1,2),F(1,2)),(F(0),F(1)),(F(1),F(1)),(F(1,2),F(0))):
    bef={};aft={};ch=F(0)
    for q,pt,pr,pm in product((0,1),repeat=4):
        w=F(1,4)*(1+bt*(-1)**pt)/2*(1+bm*(-1)**pm)/2
        if not w: continue
        v=[q,pt,q,pr,0,pm]; s=tuple(v[:4]); read(0,2)(v); t=tuple(v[:4])
        bef[s]=bef.get(s,0)+w; aft[t]=aft.get(t,0)+w; ch+=w*(s[1]!=t[1])
    same={k:x for k,x in bef.items() if x}=={k:x for k,x in aft.items() if x}
    print(f"   lean of p: target {bt}, meter {bm}: p really changed in {ch} of runs; law of (t,r) unchanged: {same}"); assert same==(bt*(1-bm)==0)

for known in (False,True):
    laws=[]
    for kick in (True,False):
        d={}
        for q,pt,pr,pm in product((0,1),repeat=4):
            if known and pt: continue                       # p of the target known before the FIRST reading
            v=[q,pt,0,pr,0,pm]; read(0,1)(v); old=v[1]; read(0,2)(v)
            if not kick: v[1]=old
            d[tuple(v)]=d.get(tuple(v),0)+1
        laws.append(d)
    print(f"   both meters in hand, p known before the first reading: {known}; second kick invisible: {laws[0]==laws[1]}"); assert (laws[0]==laws[1])!=known
b=F(1,2); bef={};aft={};ch=0
for p1,p2 in product((0,1),repeat=2):   # replacing instead of adding: the body changes places with a spare of the same make
    x=(1+b*(-1)**p1)/2*(1+b*(-1)**p2)/2; bef[p1]=bef.get(p1,0)+x; aft[p2]=aft.get(p2,0)+x; ch+=x*(p1!=p2)
print("   replaced by a spare, lean 1/2: p changed in",ch,"of runs, law unchanged:",bef==aft)
print("4  sorting: two bodies, q known, p leans by b")
for b in (F(1,100),F(1,3)):
    agree=F(0);up=F(0)
    for p1,p2 in product((0,1),repeat=2):
        w=(1+b*(-1)**p1)/2*(1+b*(-1)**p2)/2; v=[0,p1,0,p2]; read(0,1)(v)
        if v[1]==0: assert v[2]==0; agree+=w; up+=w*(-1)**v[3]
    assert up/agree==2*b/(1+b*b); print(f"   lean {b}: kept with chance {agree}, then q known and p leans by {up/agree}")
b=0.01;cost=1;k=0
while (1+b)/2<0.95: cost*=2/((1+b*b)/2); b=2*b/(1+b*b); k+=1
need=log(1+(2*0.45)**2)/log(1+1e-4)
print(f"   from lean 0.01: {k} rounds, about {cost:.0f} bodies on average give one with q known and p guessed at {(1+b)/2:.3f}; any plan needs at least {need:.0f}")
print("5  matter read by its own kind: lean b -> b*b; from 0.9:",[round(0.9**(2**i),6) for i in range(7)])

print("6  signs: X=q, Z=p, Y=q+p; three bodies with X certain, ZZ12 and ZZ23 read by meters, both 'agree'")
res=set()
for p in product((0,1),repeat=3):
    for k1,k2 in product((0,1),repeat=2):
        v=[0,p[0],0,p[1],0,p[2],0,k1,0,k2]     # bodies 0,1,2, meters 3,4
        for m,(i,j) in ((3,(0,1)),(4,(1,2))):
            for i in (i,j): turn(i)(v); read(i,m)(v); turn(i)(v)
        if v[6]==0==v[8]:
            X=v[0:6:2]; Y=[v[2*i]^v[2*i+1] for i in range(3)]
            res.add(tuple((-1)**s for s in (X[0]^X[1]^X[2],X[0]^Y[1]^Y[2],Y[0]^X[1]^Y[2],Y[0]^Y[1]^X[2])))
print("   (XXX, XYY, YXY, YYX) =",res,"; quantum rules: (1, -1, -1, -1)"); assert res=={(1,1,1,1)}
