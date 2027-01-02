# Which noisy switches keep protected matter protected?  Exact counts, fractions only.
# Three quantities u (decides), v (is read), w (partner of the reader's answer); partners k_u,k_v,k_w.
# The switch without loss:  k_u += v w,  k_v += u w,  k_w += u v.   Contents x = z | k<<3, z=(u,v,w), k=(k_u,k_v,k_w).
from switch_core import *
from collections import Counter
from itertools import combinations, product
lag={frozenset([0])}
for d in range(3): lag={K|frozenset(x^v for x in K) for K in lag for v in range(64) if v not in K and all(br(v,x)==0 for x in K)}
flats={frozenset(x^o for x in K) for K in lag for o in range(64)}
assert (len(lag),len(flats))==(135,1080)
def mis(L):                      # how often the recoil misses the lossless one by e = 0..7
    c=[0]*8
    for x in L: c[(x>>3)^g(x&7)]+=1
    return tuple(c)
C={mis(L) for L in flats}
def solve(A,b):                  # is there x>=0 with A x = b ?  exact simplex, Bland
    m,n=len(A),len(A[0]); T=[[F(v) for v in A[i]]+[F(b[i])] for i in range(m)]; B=[None]*m; cost=[sum(T[i][j] for i in range(m)) for j in range(n+1)]
    while True:
        e=next((j for j in range(n) if cost[j]>0),None)
        if e is None: return cost[n]==0
        i=min((T[i][-1]/T[i][e],-1 if B[i] is None else B[i],i) for i in range(m) if T[i][e]>0)[2]
        p=T[i][e]; T[i]=[v/p for v in T[i]]
        for k in range(m):
            if k!=i and T[k][e]: f=T[k][e]; T[k]=[x-f*y for x,y in zip(T[k],T[i])]
        f=cost[e]; cost=[x-f*y for x,y in zip(cost,T[i])]; B[i]=e
def inhull(p,V): return solve([[F(q[i]) for q in V] for i in range(8)],[8*x for x in p])
vert=[p for p in sorted(C) if not inhull([F(x,8) for x in p],[q for q in C if q!=p])]
ev=(0,3,5,6)
pairs={tuple(4*(i in (a,b)) for i in range(8)) for a in ev for b in range(8) if b not in ev}
uni={tuple(2*(i in s) for i in range(8)) for s in (ev,(1,2,4,7))}
print("1  half-known spreads of three bodies:",len(flats),"; different laws of the miss e:",len(C),"; corners:",len(vert)); assert set(vert)==pairs|uni
print("   corners = 16 pairs (one even e, one odd e, half each) and the two spreads even over all even / all odd e:",True)
print("   most weight any of them gives to one value of e:",max(max(p) for p in C),"of 8")
def crit(p): S=sum(p[e] for e in ev)-sum(p[e] for e in range(8) if e not in ev); return all(p[e]>=abs(S)/4 for e in (ev if S>0 else (1,2,4,7)))
assert all(crit([F(x,8) for x in p]) for p in C)
n=0;yes=0
for t in product(range(5),repeat=8):
    if sum(t)==4: p=[F(x,4) for x in t]; a=crit(p); n+=1; yes+=a; assert a==inhull(p,vert)
print(f"2  rule: with S = P(even e)-P(odd e), each e of the heavier kind has P(e) >= |S|/4.  Against exact linear programs on {n} laws: {yes} inside, all agree")
def prod_rule(V): a,b,c=V; return min((1+a)*(1-b)*(1-c),(1-a)*(1+b)*(1-c),(1-a)*(1-b)*(1+c))>=2*a*b*c
k=0
for V in product([F(i,10) for i in range(11)],repeat=3): assert crit(noise(V))==prod_rule(V); k+=1
print(f"   independent noise: (1+Vu)(1-Vv)(1-Vw) >= 2VuVvVw and its two companions; same as the rule in {k} of {k} cases")
def largest(rule):
    lo,hi=F(0),F(1)
    if rule(hi): return 1.0
    for _ in range(40):
        m=(lo+hi)/2; lo,hi=(m,hi) if rule(m) else (lo,m)
    return float(lo)
for s in (F(0),F(1,100),F(1,10),F(1,2)): print(f"   V of the other two = {float(1-s)}: largest V of the decider = {largest(lambda a:prod_rule((a,1-s,1-s))):.6f}")
print(f"   V of the other two = 1 and 0.5: largest V of the decider = {largest(lambda a:prod_rule((a,F(1),F(1,2)))):.6f}")
lo,hi=F(0),F(1)
for _ in range(40):
    m=(lo+hi)/2; lo,hi=(m,hi) if prod_rule((m,m,m)) else (lo,m)
print(f"   all three alike: largest V = {float(lo):.6f} (root of V+V^2+V^3=1), that is a wrong kick in {float((1-lo)/2):.4f} of runs")
def linear(pts,free):      # a linear reciprocal act (symmetric matrix M, constant c) equal to the switch on these z, up to kicks in 'free' that the lost copies make even
    for m in product((0,1),repeat=6):
        M=(m[0]|m[1]<<1|m[2]<<2, m[1]|m[3]<<1|m[4]<<2, m[2]|m[4]<<1|m[5]<<2)
        r=[g(z)^sum(par[M[i]&z]<<i for i in range(3)) for z in pts]
        if all(x^r[0] in free for x in r): return True
    return False
one=lambda f:all(linear([z for z in range(8) if par[z&f]==s],{0,f}) for s in (0,1))
print("   copy of a fact f lost before the switch: is the rest a linear act for each value of f?",{n:one(f) for n,f in (('u',1),('v',2),('w',4),('u+v+w',7),('u+v',3),('u+w',5),('v+w',6))})
two=all(linear([z for z in range(8) if (par[z&3],par[z&5])==s],{0,3,5,6}) for s in product((0,1),repeat=2)); print("   copies of both u+v and u+w lost:",two); assert two and [one(f) for f in (1,2,4,7,3,5,6)]==[True]*4+[False]*3
types=Counter()
for L in flats:
    o=next(iter(L)); img={x^(g(x&7)<<3) for x in L}
    flat=all((a^b^c) in img for a in img for b in img for c in img) and all(br(a^b,a^c)==0 for a in img for b in img for c in img)
    cert=lambda f:len({par[x&f] for x in L})==1
    t='one of u, v, w certain' if any(map(cert,(1,2,4))) else 'u+v+w certain' if cert(7) else 'u+v and u+w certain' if cert(3) and cert(5) else 'none of these'
    types[t,flat]+=1
print("3  the switch WITHOUT loss on all 1080 half-known spreads; still half-known afterwards?")
for t in sorted(types): print("  ",t,types[t])
assert all(f==(t!='none of these') for t,f in types)
bad=[s for s in combinations(range(8),5) if all(br((i|g(i)<<3)^(j|g(j)<<3),(i|g(i)<<3)^(l|g(l)<<3))==0 for i,j,l in combinations(s,3))]
print("4  five contents that obey the lossless law and fit pairwise:",len(bad),"of 56 choices (so at most 4 of 8 in a half-known spread)")
print("5  seven short experiments, sum T of the seven averages")
f={1:lambda u,v,w:v&w,2:lambda u,v,w:u&w,4:lambda u,v,w:u&v}
def T(L,pred): return sum(sum((-1)**(par[a&(x>>3)]^pred(a,x&7)) for x in L) for a in range(1,8))
own=lambda a,z:par[a&g(z)]
h=lambda z:int(z==7)
qu=lambda a,z:h(z)^h(z^a)           # quantum prediction for the phase (-1)^{uvw}
al=frozenset(z|g(z)<<3 for z in range(8))
print("   own predictions: lossless switch",F(T(al,own),8),"; largest half-known",F(max(T(L,own) for L in flats),8))
q=sum(F(sum((-1)**(h(z)^h(z^a)^qu(a,z)) for z in range(8)),8) for a in range(1,8))
print("   QUANTUM list: quantum theory",q,"; lossless matter",F(T(al,qu),8),"; largest half-known",F(max(T(L,qu) for L in flats),8))
# quantum bodies on the MATTER's list: seven fitting products as operators; (-1)^{pred} times X on the set a, Hermitian (a=7: Y on body 1)
def step(v,sy):
    w=[0j]*8
    for a in range(1,8):
        for z in range(8):
            if a==7: ph=(-1)**(own(a,z)^(z&1))*(1j if z&1==0 else -1j)*sy      # YXX times a function of u+v, u+w
            else: ph=(-1)**own(a,z)
            w[z^a]+=ph*v[z]
    return w
best=[]
for sy in (1,-1):
    v=[1+.1j*i+.03*i*i for i in range(8)]
    for _ in range(3000):
        w=step(v,sy); w=[x+7*y for x,y in zip(w,v)]; n=sum(abs(x)**2 for x in w)**.5; v=[x/n for x in w]
    best.append(sum((x.conjugate()*y).real for x,y in zip(v,step(v,sy))))
print("   MATTER's list: lossless matter",F(T(al,own),8),"; quantum bodies at most",[round(x,4) for x in best],"(the two senses of Y) [numerical]")
P=[F(1,2),0,0,F(1,2),0,0,0,0]; print("6  T = 8 P(no miss) - 1 in all half-known spreads:",all(T(L,own)==8*mis(L)[0]-8 for L in flats),"; no miss in half the runs, k_u and k_v kicked together in the other half: T =",8*P[0]-1,", allowed:",crit(P))
r=1-(1+lo)/2; print(f"   equal independent kicks at the limit: some miss in {float(1-(1-r)**3):.3f} of runs; always at least 1/2 is needed")
# readable in one run?  products of k's along a, with functions of z that fit it
for a in range(1,8):
    fit=[s for s in range(8) if par[s&a]==0]                      # parities of z that fit k_a
    for pred,extra in ((qu,0),(own,1 if a==7 else 0)):
        d={}; assert all(d.setdefault(tuple(par[s&z] for s in fit),pred(a,z)^(par[z&extra]))==pred(a,z)^par[z&extra] for z in range(8)),(a,extra)
print("   each of the seven is read in one run from facts that fit one another: True")
