# X: own checks, exact integers (brute force), no author code
import itertools, math
from collections import Counter
def droplet(L,g):   # number of sets by (E,|B|), then labels
    C=Counter()
    for m in range(1<<(L*L)):
        s=[[0]*(L+2) for _ in range(L+2)]
        for i in range(L*L): s[i//L+1][i%L+1]=m>>i&1
        E=sum(s[i][j]!=s[i+1][j] for i in range(L+1) for j in range(1,L+1))+sum(s[i][j]!=s[i][j+1] for i in range(1,L+1) for j in range(L+1))
        C[E,bin(m).count('1')]+=1
    O=Counter()
    for (E,b),c in C.items(): O[E]+=c*g**b
    return C,O
for L in (2,3,4):
    C,O=droplet(L,16); assert sum(O.values())==17**(L*L)
    W=2*L*(L+1); ok=True
    for E in sorted(O):
        n=E//2; mb=max(b for (e,b) in C if e==E)
        if E and E<=4*L: ok&= mb==n*n//4 and (n*n//4)*math.log(16)<=math.log(O[E])+1e-9<=(n*n//4)*math.log(16)+E*math.log(math.e*W/E)+1e-9
        assert all(16*b<=e*e for (e,b) in C)
    print("droplet",L,"Thm2 bounds & max area n^2/4:",ok,{E:round(math.log(O[E]),2) for E in sorted(O)})
# price per added cell: dE/d|B| for squares a: 4a/a^2
# ring: cells a,m,b1..bg
def ring(L,g):
    free=lambda x,y:(x,y) in (('a','a'),('m','b'),('b','m')); C=Counter()
    for w in itertools.product('amb',repeat=L):
        C[sum(not free(w[i],w[(i+1)%L]) for i in range(L))]+=g**w.count('b')
    return C
for L in (3,5,7,9):
    C=ring(L,3); print("ring",L,C[0],C[1],L*(3**((L-1)//2)+3**((L+1)//2)))
# marginal family vs shell with ground energy z per cell (A P6 'zero-point included'; B Q10)
h=lambda u:-u*math.log(u)-(1-u)*math.log(1-u); dh=lambda u:math.log((1-u)/u)
u=.1
for z in (0,.1,2*h(u)/dh(u)-u): print("u=.1 ground energy z=%.3f: shell/family slope = %.4f"%(z,dh(u)*(z+u)/(2*h(u))))
# chains, 1 and N_c, transfer: free ends pinned; concavity for other g and unequal sizes
def chain(L,g):
    P={0:[1],1:[]} ; add=lambda p,q:[(p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q)))]
    for _ in range(L): P={0:add(P[0],P[1]),1:[g*t for t in add([0]+P[0],P[1])]}
    return add(P[0],P[1])
def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return r
bad=[]
for g in (1,2,3,16):
    for L in range(1,41):
        p=chain(L,g); assert sum(p)==(g+1)**L
        if any(p[i]**2<p[i-1]*p[i+1] for i in range(1,len(p)-1)): bad.append((g,L))
print("single chain not log-concave at (g,L):",bad[:8],len(bad))
# Q2 and signs: SdS horizon, G=R=1
def r(m):
    x=1.
    for _ in range(80): x-=(x*(1-x*x)-2*m)/(1-3*x*x)
    return x
S=lambda m:r(m)**2; e=1e-4
print("S'/S0 %.5f(-2) S''/S0 %.4f(-4) => with b=2,E=1: -2b/E=-4"%((S(e)-S(-e))/2/e,(S(e)-2*S(0)+S(-e))/e/e), "S(m*)=%.4f"%(1/3), "b m*=%.4f"%(2/27**.5))
