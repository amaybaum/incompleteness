# Own rebuild, written without B1's code.  Contents of n bodies: an integer; bit 2i = q_i, bit 2i+1 = p_i.  Exact.
from fractions import Fraction as F
from itertools import product, permutations
import math
bit=lambda x,k:x>>k&1
def R(x,i,j): return x ^ (bit(x,2*i)<<2*j) ^ (bit(x,2*j+1)<<2*i+1)      # j reads q_i
def H(x,i): return x ^ ((bit(x,2*i)^bit(x,2*i+1))*(3<<2*i))             # turn
def Sh(x,i): return x ^ (bit(x,2*i)<<2*i+1)
def D(x,c,a,b):                                                          # c decides whether b reads a; reciprocal
    qc,qa,pb=bit(x,2*c),bit(x,2*a),bit(x,2*b+1)
    return x ^ ((qc&qa)<<2*b) ^ ((qc&pb)<<2*a+1) ^ ((qa&pb)<<2*c+1)
def gens(n): return [lambda x,i=i,j=j:R(x,i,j) for i,j in permutations(range(n),2)]+[lambda x,i=i:H(x,i) for i in range(n)]+[lambda x,i=i:Sh(x,i) for i in range(n)]
def br(f,g,n): return sum(bit(f,2*i)&bit(g,2*i+1)^bit(f,2*i+1)&bit(g,2*i) for i in range(n))&1
def span(v):
    s={0}
    for x in v:
        if x not in s: s|={x^y for y in s}
    return frozenset(s)
def orbit(z,n):
    o={z}; st=[z]; G=[[g(x) for x in range(4**n)] for g in gens(n)]
    while st:
        K=st.pop()
        for g in G:
            T=frozenset([g[x] for x in K])
            if T not in o: o.add(T); st.append(T)
    return o
def rank_dim(K,n): rad=[f for f in K if all(br(f,g,n)==0 for g in K)]; d=int(math.log2(len(K))); return d,(d-int(math.log2(len(rad))))//2
def subspaces(n):
    al={frozenset([0])}; fr=al
    while fr:
        fr={K|frozenset(x^v for x in K) for K in fr for v in range(1,4**n) if v not in K}; al=al|fr
    return al
print("1  are size and clash the ONLY conserved amounts for linear contacts? orbits of sets of known facts")
for n in (1,2):
    A=subspaces(n); left=set(A); orb=[]
    while left:
        o=orbit(next(iter(left)),n); left-=o; lab={rank_dim(K,n) for K in o}; assert len(lab)==1; orb.append(lab.pop())
    print(f"   n={n}: {len(A)} sets, {len(orb)} orbits, {len(set(orb))} pairs (size, clash)"); assert len(orb)==len(set(orb))
print("2  reading a question f when the known facts K don't clash but may be fewer than half: is the kick invisible? (2 bodies)")
n=2; c={}
for K in subspaces(n):
    d,cl=rank_dim(K,n)
    if cl: continue
    S=frozenset(x for x in range(4**n) if all(bin(x&f).count('1')&1==0 for f in K))
    for f in range(1,4**n):
        k=sum((bit(f,2*i)<<2*i+1)|(bit(f,2*i+1)<<2*i) for i in range(n))
        hid=frozenset(x^k for x in S)==S; assert hid==all(br(f,g,n)==0 for g in K)
        a=c.setdefault((d,'answer certain' if f in K else 'answer open'),[0,0]); a[0]+=hid; a[1]+=1
for k in sorted(c): print("   facts known",k[0],k[1],": invisible",c[k][0],"of",c[k][1])
print("3  can an inhabitant tell in which runs the body was kicked?  b has q known, p even; m reads q_b; then n reads p_m")
tab={}
for pb,pm,pn in product((0,1),repeat=3):
    x=(pb<<1)|(pm<<3)|(pn<<5); y=R(x,0,1); y=H(y,1); y=R(y,1,2); y=H(y,1)
    k=(bit(x,1)!=bit(y,1), bit(y,4)); tab[k]=tab.get(k,0)+1
print("   (body really kicked, record q_n): runs of 8 =",tab); assert set(tab)=={(False,0),(True,1)}
print("4  replacing instead of adding: b and a spare s, both q known, p with lean l; m reads b; b and s change places; s is thrown away")
for l in (F(1,2),F(9,10)):
    bef={};aft={};ch=0
    for pb,ps,pm in product((0,1),repeat=3):
        w=(1+l*(-1)**pb)/2*(1+l*(-1)**ps)/2/2
        x=(pb<<1)|(ps<<3)|(pm<<5); y=R(x,0,2); y=(y&~15)|((y&3)<<2)|(y>>2&3)
        bef[x&3]=bef.get(x&3,0)+w; aft[y&3]=aft.get(y&3,0)+w; ch+=w*((x^y)>>1&1); assert bit(y,4)==0
    print(f"   lean {l}: p of b changed in {ch} of runs; law of b unchanged: {bef==aft}; the two joined contents have chances {bef[0]}, {bef[2]}"); assert bef==aft
print("5  carriers: ANY linear contacts before the decision; then between deciding and leaving")
lag=orbit(span([2,8,32,128]),4); assert len(lag)==2295
memo={}
def good(d):        # an even spread on a shifted half-known set (or less known)?
    if len(set(d.values()))>1: return False
    o=next(iter(d)); V=frozenset([x^o for x in d])
    if V not in memo:
        ort=[f for f in range(64) if all(bin(f&x).count('1')&1==0 for x in V)]
        memo[V]=all(x^y in V for x in V for y in V) and all(br(f,g,3)==0 for f in ort for g in ort)
    return memo[V]
def leave(S):       # body 3 leaves; sort by its q, forget its p
    o=({},{})
    for x in S: d=o[bit(x,6)]; d[x&63]=d.get(x&63,0)+1
    return [d for d in o if d]
T0=[D(x,3,0,1) for x in range(256)]; tot=bad=0
for K in lag:
    seen=set()
    for o in range(256):
        if o in seen: continue
        seen|={o^k for k in K}
        for d in leave([T0[x^o] for x in K]): tot+=1; bad+=not good(d)
print(f"   any half-known state of three bodies and the carrier: {tot} outcomes, not half-known afterwards: {bad}"); assert bad==0
for nm,g in (("carrier's q read by body 2",lambda x:R(x,3,2)),("carrier reads body 2 again",lambda x:R(x,2,3)),("carrier turned",lambda x:H(x,3))):
    t=b=0
    for K in lag:
        for d in leave([g(T0[x]) for x in K]): t+=1; b+=not good(d)
    print(f"   after deciding, '{nm}', then it leaves: {t} outcomes, not half-known: {b}")
print("6  a decider with one lost copy may decide directly itself")
lag3=orbit(span([2,8,32]),3); t=b=0
for K in lag3:
    for o in range(64):
        for d in leave([R(x^o|(pe<<7),2,3) for x in K for pe in (0,1)]):
            d2={}
            for x,w in d.items(): y=D(x,2,0,1); d2[y]=d2.get(y,0)+w
            t+=1; b+=not good(d2)
print(f"   {t} cases, not half-known: {b}"); assert b==0
print("7  decisions without trace (or a caught carrier): fewest that expose a body of three")
def sharp(S):
    for i in range(3):
        d={}
        if all(d.setdefault(x&~(3<<2*i)&21,x>>2*i&3)==x>>2*i&3 for x in S): return True
    return False
G3=[[g(x) for x in range(64)] for g in gens(3)]; DD=[[D(x,c,a,b) for x in range(64)] for c,a,b in permutations(range(3),3)]
S0=span([2,8,32]); cur={S0}; seen={S0}
for used in range(3):
    st=list(cur); lvl=0; hit=False
    while st:
        S=st.pop(0); lvl+=1
        if sharp(S): hit=True; break
        if lvl>12000: break
        for g in G3:
            T=frozenset([g[x] for x in S])
            if T not in seen: seen.add(T); st.append(T); cur.add(T)
    print(f"   {used} decisions: {lvl} states looked at, {'complete' if not st else 'stopped'}; exposed: {hit}")
    if hit or st: break
    cur={T for S in cur for g in DD for T in [frozenset([g[x] for x in S])] if T not in seen}; seen|=cur
print("8  kick k against a bell-shaped spread of width s: distance of the two laws, and runs needed at least for 95 % right")
for r in (1,.1,.01):
    print(f"   k/s={r}: fixed kick {math.erf(r/2/math.sqrt(2)):.5f}, {math.log(1+.81)/(r*r):.0f} runs; kick of either sign {math.log(1.81)/math.log(math.cosh(r*r)):.0f} runs")
print("9  rare but flagged sorting from lean 0.01: bodies that must all agree for a guess of 0.95:",math.ceil(math.atanh(.9)/math.atanh(.01)))
