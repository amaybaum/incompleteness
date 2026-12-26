# Y: own rewrite of C's law 6 (N=4,B=Q=1); weights per VISIBLE fibre, rate balance; own small examples
import itertools
from fractions import Fraction as Fr
from collections import Counter,defaultdict
N=4
def gate(s,x):
    q,u,E=map(list,s);y=(x+1)%N
    if u[x]!=u[y] and abs(E[x]+q[y]-q[x])<=1:
        E[x]+=q[y]-q[x];q[x],q[y]=q[y],q[x];u[x],u[y]=u[y],u[x]
    return tuple(q),tuple(u),tuple(E)
def R(s): return [s[2][n]-s[2][n-1]-s[0][n] for n in range(N)]
def rep(s):
    r=R(s);q=list(s[0]);E=list(s[2]);q0,E0=s[0],s[2]
    for n in range(N):
        if r[n]>0:
            if E0[n]>-1:E[n]-=1
            elif q0[(n+1)%N]>-1:q[n]+=1;q[(n+1)%N]-=1
    return tuple(q),s[1],tuple(E)
def G(s):
    for x in(0,2,1,3): s=gate(s,x)
    return s
def ana(f):
    X=list(f);S=set(X);k=0
    while 1:
        T={f[s] for s in S}
        if len(T)==len(S):break
        S=T;k+=1
    b=Counter()
    for s in X:
        t=s
        for _ in range(k):t=f[t]
        b[t]+=1
    a={};cyc=[]
    for s in S:
        if s in a:continue
        c=[s];t=f[s]
        while t!=s:c.append(t);t=f[t]
        m=Fr(sum(b[x] for x in c),len(c))
        for x in c:a[x]=m
        cyc.append((len(c),m,c))
    return S,a,cyc
X=[(q,u,E) for q in itertools.product((-1,0,1),repeat=N) if sum(q)==0 for u in itertools.product((0,1),repeat=N) for E in itertools.product((-1,0,1),repeat=N)]
g={s:G(s) for s in X}
print("control one-to-one without repair:",len(set(g.values()))==len(X), "energy kept", all(sum(s[1])==sum(t[1]) for s,t in g.items()), "R kept",all(R(s)==R(t) for s,t in g.items()))
Sg,ag,_=ana(g);print("control weights all 1:",set(ag.values())=={1})
f={s:rep(g[s]) for s in X}
S,a,cyc=ana(f);print("law6 recurring",len(S),"=C",S=={s for s in X if not any(R(s))})
print("ratio range per shell",{e:(str(min(m for l,m,c in cyc if sum(c[0][1])==e)),str(max(m for l,m,c in cyc if sum(c[0][1])==e))) for e in range(5)})
def fib(vis,name):
    W=defaultdict(lambda:[0,0]);J=Counter()
    for s in S:
        e=sum(s[1]);W[e,vis(s)][0]+=1;W[e,vis(s)][1]+=a[s]
        J[e,vis(s),vis(f[s])]+=a[s]
    print(name)
    for k in sorted(W): print("  shell",k[0],"vis",k[1],"survivors",W[k][0],"mean basin",round(float(W[k][1]/W[k][0]),4))
    bad=[(k,round(float(J[k]),2),round(float(J[k[0],k[2],k[1]]),2)) for k in J if k[1]<k[2] and J[k]!=J[k[0],k[2],k[1]]]
    print("  unbalanced pairs",len(bad),bad[:4])
fib(lambda s:s[1][0],"u at place 0")
fib(lambda s:s[1][0]+s[1][1],"energy of places 0,1")
fib(lambda s:(s[1][0],s[1][1]),"(u0,u1)")
fib(lambda s:s[0][0],"charge at place 0")
# smaller than 7? all maps that fail need 3+3+1: check one-cycle-pair logic by brute force n=6 with reversal: ratio basins need extra state
