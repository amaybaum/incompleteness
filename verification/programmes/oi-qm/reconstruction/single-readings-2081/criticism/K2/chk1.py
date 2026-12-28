# independent: world T rule vs local list, each cell keeps S_k = multiset of (origin,sign mean) by symmetric difference only. Exact.
import random, itertools
from fractions import Fraction as F
random.seed(7)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def rot():  # random rational rotation in 3D from quaternion
    while 1:
        q=[random.randint(-3,3) for _ in range(4)]; N=sum(x*x for x in q)
        if N: break
    a,b,c,d=q
    M=[[a*a+b*b-c*c-d*d,2*(b*c-a*d),2*(b*d+a*c)],[2*(b*c+a*d),a*a-b*b+c*c-d*d,2*(c*d-a*b)],[2*(b*d-a*c),2*(c*d+a*b),a*a-b*b-c*c+d*d]]
    return [[F(x,N) for x in r] for r in M]
def ap(M,v): return tuple(dot(r,v) for r in M)
def T(M): return [list(c) for c in zip(*M)]
z=(F(0),F(0),F(1)); bad=0; nz=0
for run in range(150):
    n=random.choice([2,3,4]); lab=range(1,2**n)
    N={v:z for v in lab}; own=[]; S=[]; tok=0
    for k in range(n):
        v=ap(rot(),z); N[1<<k]=v; own.append(v); S.append(frozenset())
    val={}  # token -> vector (mixed)
    for step in range(random.randint(2,9)):
        if random.random()<.3:
            k=random.randrange(n); R=rot(); N[1<<k]=ap(R,N[1<<k]); own[k]=ap(R,own[k]); continue
        i,j=random.sample(range(n),2); R=rot()
        M=dict(N)
        for v in lab:
            if v>>i&1: M[v]=N[v^(1<<j)]
        M[1<<i]=ap(R,M[1<<i]); e=(1<<i)|(1<<j); M[e]=ap(T(R),M[e]); N=M
        # local list: tokens held by i and j and by no other cell = content of label e. Pair may only use own histories:
        only=[t for t in S[i]&S[j] if not any(t in S[k] for k in range(n) if k not in(i,j))]
        assert len(only)<=1
        inc=val[only[0]] if only else z
        Sj=S[i]^S[j]; Si=S[i]
        if only: Si=Si-{only[0]}; Sj=Sj-{only[0]}
        tok+=1; val[tok]=ap(T(R),own[i]); own[i]=ap(R,inc)
        S[i]=Si|{tok}; S[j]=Sj|{tok}
    us=[ap(rot(),z) for _ in range(n)]
    for f in lab:
        a=F(1);b=F(1);X=frozenset()
        for k in range(n):
            if f>>k&1: a*=dot(N[1<<k],us[k]); b*=dot(own[k],us[k]); X^=S[k]
        for v in lab:
            if v&(v-1) and bin(v&f).count('1')%2: a*=dot(N[v],z)
        for t in X: b*=dot(val[t],z)
        bad+=a!=b; nz+=a!=0
print("150 circuits; mismatches",bad,"nonzero values",nz)
