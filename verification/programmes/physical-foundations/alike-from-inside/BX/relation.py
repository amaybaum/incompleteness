"""Opponent of line B, own programs for 'rich control sees everything' and the table of candidates."""
from fractions import Fraction as F
from itertools import product,permutations
import random
from math import asin,sqrt,pi,sin,cos
def rank(rows):
    rows=[list(map(F,r)) for r in rows]; r=0
    for c in range(len(rows[0])):
        p=next((i for i in range(r,len(rows)) if rows[i][c]),None)
        if p is None: continue
        rows[r],rows[p]=rows[p],rows[r]; q=rows[r][c]; rows[r]=[a/q for a in rows[r]]
        for i in range(len(rows)):
            if i!=r and rows[i][c]: f=rows[i][c]; rows[i]=[a-f*b for a,b in zip(rows[i],rows[r])]
        r+=1
    return r
def orb(x,gs,act):
    S={x};st=[x]
    while st:
        y=st.pop()
        for g in gs:
            z=act(g,y)
            if z not in S: S.add(z); st.append(z)
    return S
def show(nm,N,gs,q):
    o=orb((0,1),gs,lambda g,p:(g[p[0]],g[p[1]])); u=len({frozenset(x) for x in o}); L=orb(tuple(q),gs,lambda g,f:tuple(f[g[i]] for i in range(N)))
    print(f"   {nm}: {N} contents, ordered pairs {len(o)}/{N*(N-1)}, unordered {u}/{N*(N-1)//2}, hidden directions {N-rank([list(x) for x in L]+[[1]*N])}"); return L
print("1  ordered against unordered pairs")
show("three contents in a ring, one act (a step)",3,[[1,2,0]],[1,0,0])
sq=[1,2,4]; show("seven contents, steps and doubling",7,[[(i+1)%7 for i in range(7)],[2*i%7 for i in range(7)]],[1,0,0,0,0,0,0])
print("   a closed world has ONE act, its own next step. Ring of N contents, unordered pairs reached from (0,1): ",{N:f"{N}/{N*(N-1)//2}" for N in(3,4,5,36)}," so the class is empty from N = 4 on")
show("closed ring of 6, look at contents 0,1,2",6,[[1,2,3,4,5,0]],[1,1,1,0,0,0])
print("2  a conserved amount hides more than lumping, if there is one last look: tokens on places, acts = all exchanges of places, look = is place 1 occupied?")
n=2; W=list(product((0,1),repeat=n)); ix={w:i for i,w in enumerate(W)}
L=show("two places",4,[[ix[w[::-1]] for w in W]],[w[0] for w in W])
mu=[F(1,2),0,0,F(1,2)]; nu=[0,F(1,2),F(1,2),0]
print("   spreads {00,11} and {01,10}: every act, then one look:",[(str(sum(a*b for a,b in zip(mu,l))),str(sum(a*b for a,b in zip(nu,l)))) for l in L]," single contents lumped:",[(W[i],W[j]) for i in range(4) for j in range(i) if all(l[i]==l[j] for l in L)])
print("3  one kick-free note isn't enough to end likeness: classical bit beside one quantum body (six waves), everything one-to-one")
Z=[2,3,1,0,4,5]; X=[0,1,4,5,3,2]; C=[(b,s) for b in(0,1) for s in range(6)]; ci={c:i for i,c in enumerate(C)}
gs=[[ci[b,g[s]] for b,s in C] for g in(Z,X)]+[[ci[1-b,s] for b,s in C]]+[[ci[b,(Z[s] if b else s)] for b,s in C]]
half=F(1,2); qw=[half]*4+[1,0]; L1=orb(tuple(qw[s] for b,s in C),gs,lambda g,f:tuple(f[g[i]] for i in range(12)))
joint=[[l[i]*(C[i][0]==b) for i in range(12)] for l in L1 for b in(0,1)]
xm=[half*half*(s<2) for b,s in C]; zm=[half*half*(s>3) for b,s in C]
print("   bit noted without any kick, then any act, then a look: X+- and Z+- alike:",all(sum(a*c for a,c in zip(xm,l))==sum(a*c for a,c in zip(zm,l)) for l in joint),"; different spreads:",xm!=zm,"; the bit and its note stay as they are")
print("4  random laws against laws with a conserved amount (own count)")
def frac(nc,laws,cons=None):
    N=nc*nc; tot=two=0
    for T in laws:
        if cons and any(cons(T[w])!=cons(w) for w in range(N)): continue
        tot+=1; g1=T; sw=[(w%nc)*nc+w//nc for w in range(N)]; g2=[sw[T[sw[w]]] for w in range(N)]
        two+=len(orb((0,1),[g1,g2],lambda g,p:(g[p[0]],g[p[1]])))==N*(N-1)
    return two,tot
print("   two contents, two bodies, all laws: %d of %d keep no relation"%frac(2,list(permutations(range(4)))))
random.seed(3); smp=[random.sample(range(9),9) for _ in range(4000)]; a,b=frac(3,smp); print(f"   three contents, two bodies, {b} drawn: {a/b:.3f} (report: 0.533)")
sh={}
for w in range(9): sh.setdefault(w//3+w%3,[]).append(w)
cons=[]
for ps in product(*[list(permutations(v)) for v in sh.values()]):
    T=[0]*9
    for v,p in zip(sh.values(),ps):
        for x,y in zip(v,p): T[x]=y
    cons.append(T)
print("   the same with the sum of the two contents conserved: %d of %d"%frac(3,cons))
print("5  numbers of the arrows, in closed form")
Zc=lambda c:.5-(asin(c)+c*sqrt(1-c*c))/pi; Xc=lambda c:(1-c*c)/2
m=max((abs(Zc(i/1e4)-Xc(i/1e4)),i/1e4) for i in range(10001)); print("   single held arrow: largest gap %.4f at border %.3f"%m)
# P(a_x^2>a_z^2) under density 2|a_x|: midpoint sum over the sphere (y = height, angle f round it): a_x = s cos f
N=2000; s=sum(1 for _ in[0]); num=sum(abs(cos(f)) for i in range(N) for f in[(i+.5)*2*pi/N] if cos(f)**2>sin(f)**2)/sum(abs(cos((i+.5)*2*pi/N)) for i in range(N)); print("   moved partner: yes %.4f against %.4f, gap %.4f (sqrt2-1 = %.4f)"%(num,1-num,2*num-1,sqrt(2)-1))
