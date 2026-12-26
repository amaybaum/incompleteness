# own check of the healing ring rule: registers -B..B, charges -Q..Q, neutral
import itertools
def tick(E,q,B,Q):
    N=len(E); R=[E[n]-E[n-1]-q[n] for n in range(N)]; e=list(E); c=list(q); act=0
    for n in range(N):
        if R[n]>0:
            if E[n]>-B: e[n]-=1; act=1
            elif q[(n+1)%N]>-Q: c[n]+=1; c[(n+1)%N]-=1; act=1
    return tuple(e),tuple(c),R,act
for N,B,Q in ((3,1,1),(4,1,1),(3,2,1)):
    tot=bad=0; worst=0
    for E in itertools.product(range(-B,B+1),repeat=N):
        for q in itertools.product(range(-Q,Q+1),repeat=N):
            if sum(q): continue
            tot+=1; e,c=E,q; t=0
            while True:
                e2,c2,R,a=tick(e,c,B,Q)
                assert max(map(abs,e2))<=B and max(map(abs,c2))<=Q and sum(c2)==0
                if not any(R): break
                e,c=e2,c2; t+=1
                if t>(2*B+Q)*N*N: bad+=1; break
            worst=max(worst,t)
    print(N,B,Q,'neutral starts',tot,'not healed',bad,'longest',worst,'bound',(2*B+Q)*N*N/2)
# 7-state example
f={(v,h):((v+h)%3,h) for v in range(3) for h in (1,-1)}; f['z']=(1,1); vis=lambda x:0 if x=='z' else x[0]
from fractions import Fraction as F
w={x:F(1,7) for x in f}
w['z']=F(0)
for v in range(3): w[(v,1)]=F(4,21)
W=[sum(w[x] for x in f if vis(x)==i) for i in range(3)]
J=lambda i,j:sum(w[x] for x in f if vis(x)==i and vis(f[x])==j)
push={}
for x in f: push[f[x]]=push.get(f[x],0)+w[x]
print('invariant',all(push.get(x,0)==w[x] for x in f),'W',W,'ratio',J(0,1)/J(1,0))
