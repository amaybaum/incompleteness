"""Opponent of line B, own programs for switching by a fact.  Contents of n bodies: bits q_i (i) and p_i (n+i)."""
from fractions import Fraction as F
from itertools import product,combinations
from collections import Counter
import random, numpy as np
par=lambda x:bin(x).count('1')&1
def om(a,b,n): m=(1<<n)-1; return par((a&m)&(b>>n))^par((b&m)&(a>>n))
def spanned(gs):
    S={0}
    for g in gs: S|={x^g for x in S}
    return S
def iso(n):                                        # all largest sets of differences that fit one another
    L={frozenset([0])}
    for _ in range(n): L={K|{x^v for x in K} for K in L for v in range(1,1<<2*n) if v not in K and all(om(v,x,n)==0 for x in K)}
    return L
g=lambda z:(z>>1&z>>2&1)|(z&z>>2&1)<<1|(z&z>>1&1)<<2      # lossless recoil on (k_u,k_v,k_w), z=(u,v,w)
half={frozenset(x^o for x in K) for K in iso(3) for o in range(64)}
def miss(S): c=Counter((x>>3)^g(x&7) for x in S); return tuple(c[e] for e in range(8))
M={miss(S) for S in half}; even=(0,3,5,6); odd=(1,2,4,7)
ok=lambda P,t:all(4*P[e]>=sum(P[i] for i in even)-sum(P[i] for i in odd) for e in even) and all(4*P[e]>=sum(P[i] for i in odd)-sum(P[i] for i in even) for e in odd)
print("1  half-known spreads",len(half),"; laws of the miss",len(M),"; all obey the linear rule P(e) >= |S|/4:",all(ok(m,8) for m in M))
corner={tuple(4*(i in(a,b)) for i in range(8)) for a in even for b in odd}|{tuple(2*(i in s) for i in range(8)) for s in(even,odd)}
print("   the 18 corners occur among them:",corner<=M,". Short proof that they suffice: take |S| times the even spread over the heavier kind; what is left weighs the same on both kinds, so it's a mixture of pairs")
T=lambda P:sum(P[e]*(-1)**par(a&e) for a in range(1,8) for e in range(8))
assert all(T([F(x,8) for x in m])==8*F(m[0],8)-1 for m in M)
bad=[F(0)]*8; bad[0]=bad[3]=F(1,2); print("2  T = 8*P(no miss) - 1, nothing else. A law with T =",T(bad),"(right half the time, otherwise kicks k_u and k_v together): allowed by the rule?",ok(bad,1))
# how it exposes: k_w always right, k_u+k_v always right
t={}
for z in range(8):
    for e in(0,3):
        k=g(z)^e; t.setdefault((k>>2&1,),Counter())[(z&7,k)]+=F(1,16)
hull=max(sum(w*F(m[e],8) for e,w in enumerate([1,0,0,1,0,0,0,0])) for m in M); print("   weight on these two misses: here 1, half-known matter at most",hull)
print("3  from three bodies to five: each corner applied to linked half-known spreads of five bodies")
random.seed(5); cnt=fine=0
def randhalf(n):
    gs=[]
    while len(gs)<n:
        v=random.randrange(1,1<<2*n)
        if v not in spanned(gs) and all(om(v,x,n)==0 for x in gs): gs.append(v)
    o=random.randrange(1<<2*n); return frozenset(x^o for x in spanned(gs))
n=5
# bodies c=0,a=1,b=2 ; u=q_c, v=q_a, w=p_b ; partners p_c,p_a,q_b ; helpers 3,4
U=lambda x:(x&1)|(x>>1&1)<<1|(x>>(n+2)&1)<<2
kick=lambda x,k:x^((k&1)<<n)^((k>>1&1)<<(n+1))^((k>>2&1)<<2)
for _ in range(400):
    S=randhalf(n); a,b=random.choice(even),random.choice(odd); f=a^b
    for s in(0,1):                                  # sort by the lost fact f.z
        R=[x for x in S if par(U(x)&f)==s]
        if not R: continue
        out=Counter(kick(x,g(U(x))^e) for x in R for e in(a,b)); K=set(out); o=next(iter(K)); D={x^o for x in K}
        cnt+=1; fine+=len(set(out.values()))==1 and len(K)==1<<n and all(x^y in D for x in D for y in D) and all(om(x,y,n)==0 for x in D for y in D)
print("  ",cnt,"sorted cases (pairs); afterwards again half-known, the miss included:",fine)
cnt=fine=0
for _ in range(200):
    S=randhalf(n); ev=random.choice((even,odd))
    for s in range(4):
        R=[x for x in S if (par(U(x)&3),par(U(x)&5))==(s&1,s>>1)]
        if not R: continue
        out=Counter(kick(x,g(U(x))^e) for x in R for e in ev); K=set(out); o=next(iter(K)); D={x^o for x in K}
        cnt+=1; fine+=len(set(out.values()))==1 and len(K)==1<<n and all(x^y in D for x in D for y in D) and all(om(x,y,n)==0 for x in D for y in D)
print("  ",cnt,"sorted cases (two lost facts); half-known:",fine)
V=.5436890126920764; print("4  like independent noise: threshold V =",round(V,6),"wrong kick",round((1-V)/2,4),"; some kick wrong in",round(1-((1+V)/2)**3,4),"of runs; correlated noise can do it with",0.5)
# quantum control
h=lambda z:int(z==7); psi=np.array([(-1)**h(z) for z in range(8)])/8**.5
def op(a,phase): m=np.zeros((8,8)); [m.__setitem__((z^a,z),(-1)**phase(a,z)) for z in range(8)]; return m
qu=lambda a,z:h(z)^h(z^a)
A=sum(op(a,qu) for a in range(1,8)); print("5  quantum: T of the switched state",round(psi @ A @ psi,6),"; T = 8|<switched|state>|^2 - 1:",np.allclose(A,8*np.outer(psi,psi)-np.eye(8)))
stab=set()
def canon(v): i=np.argmax(abs(v)>1e-9); v=v/v[i]; v=v/np.linalg.norm(v); return tuple(np.round(v*16,3)+0)
I=np.eye(2); Hd=np.array([[1,1],[1,-1]])/2**.5; Sg=np.diag([1,1j])
def one(m,i): r=np.eye(1); [r:=np.kron(r,m if j==i else I) for j in range(3)]; return r
gens=[one(m,i) for m in(Hd,Sg) for i in range(3)]+[np.diag([(-1)**((z>>i&1)*(z>>j&1)) for z in range(8)]) for i,j in((0,1),(0,2),(1,2))]
s0=np.zeros(8,complex); s0[0]=1; todo=[s0]; stab.add(canon(s0)); best=0
while todo:
    v=todo.pop(); best=max(best,abs(psi @ v)**2)
    for G in gens:
        w=G @ v; c=canon(w)
        if c not in stab: stab.add(c); todo.append(w)
print("  ",len(stab),"quantum states with half-known style knowledge: overlap at most",round(best,6),"= 9/16, so T <=",round(8*best-1,6))
own=lambda a,z:par(a&g(z)); six=sum(op(a,own) for a in range(1,7)); o7=op(7,own)
assert all(np.allclose(op(a,own),op(a,own).T) for a in range(1,7)) and np.allclose(o7,-o7.T)
# the seventh question is q+p of three bodies: in quantum theory a product with one or three Y, that is +i or -i times o7
best=[round(float(np.linalg.eigvalsh(six+c*1j*o7)[-1]),4) for c in(1,-1)]
print("   the matter's own list of answers put to quantum bodies, best value of T:",best,"; the lossless MATTER on the quantum list: T =",F(sum((-1)**(own(a,z)^qu(a,z)) for a in range(1,8) for z in range(8)),8))
print("6  the arm after copy, switch, copy back: place back; partner y changes in",F(sum(v&w for v,w in product((0,1),repeat=2)),4),"of the runs, by exactly the recoil")
