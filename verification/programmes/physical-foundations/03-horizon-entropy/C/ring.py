# ring, site: q in -1,0,1 ; u in 0,1 (energy quantum) ; link n (n,n+1): E in -B..B.  R_n=E_n-E_{n-1}-q_n
import itertools,random,sys
def viol(q,E): return [E[n]-E[n-1]-q[n] for n in range(len(q))]
def repair(q,E,B):
    N=len(q);R=viol(q,E);q2=list(q);E2=list(E)
    for n in range(N):
        if R[n]>0:
            m=(n+1)%N
            if E[n]>-B: E2[n]-=1
            elif q[m]>-1: q2[n]+=1;q2[m]-=1
    return q2,E2
def gates(q,u,E,B,s):
    N=len(q);q=list(q);u=list(u);E=list(E)
    for x in range(s,N,2):
        y=(x+1)%N
        if u[x]!=u[y]:
            e=E[x]+q[y]-q[x]
            if -B<=e<=B: q[x],q[y]=q[y],q[x];E[x]=e;u[x],u[y]=u[y],u[x]
    return q,u,E
def F(st,N,B,rep=True):
    q,u,E=st[:N],st[N:2*N],st[2*N:]
    q,u,E=gates(q,u,E,B,0);q,u,E=gates(q,u,E,B,1)
    if rep:q,E=repair(q,E,B)
    return tuple(q)+tuple(u)+tuple(E)
# A repair alone, exhaustive neutral
for N,B in((3,1),(4,1),(5,1),(3,2),(4,2)):
    worst=0;cnt=0
    for q in itertools.product((-1,0,1),repeat=N):
        if sum(q):continue
        for E in itertools.product(range(-B,B+1),repeat=N):
            cnt+=1;a,b=q,E;t=0
            while any(viol(a,b)):
                a,b=repair(a,b,B);t+=1
                assert sum(a)==0 and all(abs(x)<=1 for x in a) and all(abs(x)<=B for x in b) and t<1000
            worst=max(worst,t)
    print("repair only N",N,"B",B,"neutral starts",cnt,"all healed, worst ticks",worst)
# B full law, N=4 B=1 exhaustive
N,B=4,1
X=[q+u+E for q in itertools.product((-1,0,1),repeat=N) if sum(q)==0 for u in itertools.product((0,1),repeat=N) for E in itertools.product((-1,0,1),repeat=N)]
C={s for s in X if not any(viol(s[:N],s[2*N:]))}
f={s:F(s,N,B) for s in X}
assert all(sum(s[N:2*N])==sum(t[N:2*N]) and sum(t[:N])==0 for s,t in f.items())
print("full law N=4: starts",len(X),"constrained",len(C),"image of C = C:",{f[s] for s in C}==C)
f0={F(s,N,B,False) for s in X}
print("control, no repair: one-to-one:",len(f0)==len(X))
S=set(X);k=0
while True:
    T={f[s] for s in S};
    if len(T)==len(S):break
    S=T;k+=1
print("eventual image",len(S),"= C:",S==C,"after",k,"ticks; recurring states that move:",sum(f[s]!=s for s in C),"charges move:",sum(f[s][:N]!=s[:N] for s in C))
# weights per energy
from collections import Counter
w=Counter()
for s in X:
    t=s
    for _ in range(k):t=f[t]
    w[t]+=1
seen=set();cy=[]
for s in C:
    if s in seen:continue
    c=[s];t=f[s]
    while t!=s:c.append(t);t=f[t]
    seen.update(c);cy.append((sum(s[N:2*N]),len(c),sum(w[x] for x in c)))
for e in range(N+1):
    d=[(l,b) for (a,l,b) in cy if a==e]
    print("energy",e,"recurring",sum(l for l,b in d),"all starts",sum(b for l,b in d),"cycles",len(d),"basin/length min max",min(b/l for l,b in d),max(b/l for l,b in d))
# C larger rings random + blocks
random.seed(1)
for N in(6,8,12,16):
    worst=0
    for tr in range(150):
        q=[1]*(N//2)+[-1]*(N//2)
        if tr: 
            z=random.randint(0,N//2);q=[1]*z+[-1]*z+[0]*(N-2*z);random.shuffle(q)
        s=tuple(q)+tuple(random.randint(0,1) for _ in q)+tuple(random.randint(-1,1) for _ in q);t=0
        while any(viol(s[:N],s[2*N:])): s=F(s,N,1);t+=1;assert t<5000
        worst=max(worst,t)
        if tr==0:b=t
    print("full law N",N,"150 starts healed, block start",b,"worst",worst)
