"""(a) random test of the theorem in Closed.lean; (b) least blankness for N directions in a plane (numerical linear programme)."""
import random,math
from itertools import product
P=1000003
class Sp:                                   # span over a prime field (a dimension can only be underestimated, never over)
    def __init__(s): s.rows={}
    def add(s,v):
        v=[a%P for a in v]
        for i in range(len(v)):
            if v[i]:
                if i in s.rows: c=v[i]; v=[(a-c*b)%P for a,b in zip(v,s.rows[i])]
                else: inv=pow(v[i],P-2,P); s.rows[i]=[a*inv%P for a in v]; return True
        return False
def dim_lumps(n,acts):
    sp=Sp(); todo=[[1]*n]; sp.add(todo[0]); basis=[todo[0]]; depth=0; longest=0
    while todo:
        nx=[]
        for f in todo:
            for e,T in acts:
                for r in (0,1):
                    g=[f[T[x]] if e[x]==r else 0 for x in range(n)]
                    if sp.add(g): nx.append(g); basis.append(g)
        depth+=1
        if nx: longest=depth
        todo=nx
    return len(basis),len({tuple(f[x] for f in basis) for x in range(n)}),longest
random.seed(1); bad=0; lo=0; gap=0; N=1500; L=0; strict=0
for t in range(N):
    n=random.randint(2,8); acts=[]; acts2=[]
    for _ in range(random.randint(1,3)):
        e=[random.randint(0,1) for _ in range(n)]; T=list(range(n)); random.shuffle(T)
        acts.append((e,T)); acts2.append((e,[random.randrange(n) for _ in range(n)]))
    d,l,k=dim_lumps(n,acts); bad+=d!=l; L=max(L,k-(d-1)); strict+=l<n
    d,l,k=dim_lumps(n,acts2); gap+=d<l
print("one-to-one laws:",N,"random worlds; accessible numbers differ from number of lumps in",bad,"; worlds with real lumps:",strict,"; longest plan needed minus (numbers - 1), largest:",L)
print("laws that aren't one-to-one: genuine likeness (fewer numbers than lumps) in",gap,"of",N)

def simplex(A,b,c):                          # min c x, A x = b, x >= 0; two phases, Bland
    m,n=len(A),len(A[0]); T=[]
    for i in range(m):
        s=-1 if b[i]<0 else 1; T.append([s*a for a in A[i]]+[1.0 if i==j else 0.0 for j in range(m)]+[s*b[i]])
    bas=[n+i for i in range(m)]
    def go(cost,lim):
        while True:
            z=[cost[j]-sum(cost[bas[i]]*T[i][j] for i in range(m)) for j in range(lim)]
            j=next((j for j in range(lim) if z[j]<-1e-9),None)
            if j is None: return sum(cost[bas[i]]*T[i][-1] for i in range(m))
            best=None
            for i in range(m):
                if T[i][j]>1e-9:
                    q=(T[i][-1]/T[i][j],bas[i],i)
                    if best is None or q[0]<best[0]-1e-12 or (abs(q[0]-best[0])<=1e-12 and q[1]<best[1]): best=q
            i=best[2]; p=T[i][j]; T[i]=[a/p for a in T[i]]
            for k in range(m):
                if k!=i and abs(T[k][j])>1e-14:
                    f=T[k][j]; T[k]=[a-f*q for a,q in zip(T[k],T[i])]
            bas[i]=j
    assert go([0.0]*n+[1.0]*m,n+m)<1e-7
    return go(c+[1e6]*m,n)
def least(N):
    """N directions, 180/N apart. By turning all worlds round and averaging, one spread nu (after reading 0) on sign patterns with s0=+ is enough."""
    pats=[(0,)+p for p in product((0,1),repeat=N-1)]
    def turn(p): q=tuple(p[1:])+(1-p[0],); return q if q[0]==0 else tuple(1-a for a in q)
    orb={}; reps=[]
    for p in pats:
        if p not in orb:
            o=[p]; q=turn(p)
            while q!=p: o.append(q); q=turn(q)
            for q in o: orb[q]=len(reps)
            reps.append(len(o))
    n=len(pats); k=len(reps); A=[];b=[]
    for j in range(1,N): A.append([float(p[j]) for p in pats]+[0.0]*(k+n)); b.append(math.sin(math.pi*j/N/2)**2)
    A.append([1.0]*n+[0.0]*(k+n)); b.append(1.0)
    for i,p in enumerate(pats):                 # nu(p) + slack = M(orbit)
        r=[0.0]*(n+k+n); r[i]=1.0; r[n+orb[p]]=-1.0; r[n+k+i]=1.0; A.append(r); b.append(0.0)
    return simplex(A,b,[0.0]*n+[float(s) for s in reps]+[0.0]*n)
for N in (3,4,5,6):
    print(f"{N} directions {180/N:.0f} degrees apart: least factor {least(N):.4f}; arcs model {(N*math.sin(math.pi/2/N) if N%2 else N/2*math.sin(math.pi/N)):.4f}")
