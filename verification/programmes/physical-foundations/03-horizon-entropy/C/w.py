import itertools
from fractions import Fraction as Q
from math import comb,log
from collections import Counter
def late(f):
    X=list(f);S=set(X);k=0
    while True:
        T={f[s] for s in S}
        if len(T)==len(S):break
        S=T;k+=1
    b=Counter()
    for s in X:
        t=s
        for _ in range(k):t=f[t]
        b[t]+=1
    avg={};cyc=[]
    for s in S:
        if s in avg:continue
        c=[s];t=f[s]
        while t!=s:c.append(t);t=f[t]
        m=Q(sum(b[x] for x in c),len(c)*len(X))
        for x in c:avg[x]=m
        cyc.append(c)
    return S,b,avg,cyc
# 1 three states
print("3 states",dict(late({'a':'a','b':'b','c':'b'})[2]))
# 2 affine law on registers mod M, fixed matter, ring N: E'_n=E_n+R_{n+1}-R_n
for N,M,q in((4,3,(1,-1,0,0)),(4,2,(1,-1,0,0)),(4,2,(1,1,1,1)),(3,3,(1,1,1)),(4,4,(1,1,-1,-1)),(4,5,(1,0,0,-1))):
    f={}
    for E in itertools.product(range(M),repeat=N):
        R=[E[n]-E[n-1]-q[n] for n in range(N)]
        f[E]=tuple((E[n]+R[(n+1)%N]-R[n])%M for n in range(N))
    S,b,a,c=late(f)
    con=sum(all((E[n]-E[n-1]-q[n])%M==0 for n in range(N)) for E in S)
    print("affine N,M,q",N,M,q,"starts",len(f),"recurring",len(S),"constrained among them",con,"basin sizes",set(b.values()))
# 3 units: energy 0: 1 state; energy 1: g states, r survive (state j->min(j,r-1))
K,g,r=6,3,1
f={s:tuple(0 if x==0 else 1+min(x-1,r-1) for x in s) for s in itertools.product(range(g+1),repeat=K)}
S,b,a,c=late(f)
for k in range(K+1):
    al=sum(b[s] for s in S if sum(x>0 for x in s)==k);re=sum(1 for s in S if sum(x>0 for x in s)==k)
    assert al==comb(K,k)*g**k and re==comb(K,k)*r**k
print("units K,g,r",K,g,r,"late weight C(K,k)g^k, survivors C(K,k)r^k; slope shift",log(g/r))
# 4 reversal: visible 0,1,2; hidden +/-; extra state z (visible 0) falls on + cycle
def flux(f,vis):
    S,b,a,c=late(f);J=Counter()
    for s in S:J[vis(s),vis(f[s])]+=a[s]
    return J,a
f={(v,h):((v+h)%3,h) for v in range(3) for h in(1,-1)}
vis=lambda s:s[0]
J,a=flux(f,vis);print("one-to-one, 6 states",J[0,1],J[1,0])
f[(0,9)]=(1,1)
J,a=flux(f,vis);print("7 states, merging",J[0,1],J[1,0],"P01/P10",J[0,1]/J[1,0], "visible weights",[sum(w for s,w in a.items() if s[0]==v) for v in range(3)])
# exhaust: maps on n<=4 states, 2 visible: symmetric after settling
for n in(2,3,4):
    ok=True
    for t in itertools.product(range(n),repeat=n):
        for v in itertools.product((0,1),repeat=n):
            J,_=flux(dict(enumerate(t)),lambda s:v[s]); ok&=J[0,1]==J[1,0]
    print("all maps, n",n,"two visible states: settled flux symmetric",ok)
# 5 rule 184, register := new occupancy
for N in(4,6,8,10,12):
    rec=set();mx=0
    for s in itertools.product((0,1),repeat=N):
        if 2*sum(s)!=N:continue
        t=0;x=s
        def bad(x):return any(x[n]-x[n-1]!=2*x[n]-1 for n in range(N))
        while bad(x):
            x=tuple(int((x[n-1] and not x[n]) or (x[n] and x[(n+1)%N])) for n in range(N));t+=1;assert t<=N
        mx=max(mx,t);rec.add(x)
    print("rule184 half full N",N,"all reach Div s = charge, ticks",mx,"end states",len(rec))
