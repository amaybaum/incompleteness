"""Own encoding: fewest hidden states for the nine-question square. Three lists of demands.
Question (r,c); line L: 0-2 rows, 3-5 columns; product +1 on every line except column 5: -1. (0/1 values, sum = need[L])"""
import itertools, sys, time, random
from pysat.solvers import Cadical153
Q=[(r,c) for r in range(3) for c in range(3)]; need=[0,0,0,0,0,1]
line=lambda L:[q for q in Q if (q[0]==L if L<3 else q[1]==L-3)]
def common(a,b):
    if a==b: return None
    return a[0] if a[0]==b[0] else (a[1]+3 if a[1]==b[1] else -1)
comp=lambda a,b: a==b or common(a,b)>=0
def complete(d,L):
    "d: values on two or three points of L -> all three"
    p=[q for q in line(L) if q not in d]
    if p: d=dict(d); d[p[0]]=(need[L]+sum(d[q] for q in line(L) if q in d))%2
    return d
# knowledge machines: K -> (promised values dict, successor function)
def full_start(): return (0,(0,0,0))
def full_known(K): return dict(zip(line(K[0]),K[1]))
def full_step(K,q,a):
    d=full_known(K)
    if q in d: return K
    L=[L for L in range(6) if q in line(L) and any(p in d for p in line(L)) and L//3!=K[0]//3][0]
    p=[p for p in line(L) if p in d][0]; e=complete({p:d[p],q:a},L)
    return (L,tuple(e[x] for x in line(L)))
# compatible stretches only. K=(alive asked values, last stretch inside one line); alive kept only if keep=True
def small(keep):
    def known(K):
        d=dict(K[0]); s=dict(K[1])
        d.update(s)
        qs=list(s)
        if len(qs)>=2: d.update(complete(s,common(qs[0],qs[1])))
        return d
    def step(K,q,a):
        s=dict(K[1]); alive={p:v for p,v in K[0] if comp(p,q)} if keep else {}
        inline=[L for L in range(6) if q in line(L) and all(p in line(L) for p in s)]
        if not inline: # longest suffix: order needed -> K[2]
            o=list(K[2])
            while o and not any(q in line(L) and all(p in line(L) for p in o) for L in range(6)): o.pop(0)
            s={p:v for p,v in s.items() if p in o}
        o=[p for p in K[2] if p in s and p!=q]+[q]
        s[q]=a; alive[q]=a
        if not keep: alive={}
        return (tuple(sorted(alive.items())),tuple(sorted(s.items())),tuple(o))
    return ((),(),()),known,step
def solve(m,start,known,step,sym=True,fix=None,Solver=Cadical153):
    ks=[start]; ix={start:0}; tr={}
    for K in ks:
        d=known(K)
        for q in Q:
            for a in (0,1):
                if q in d and d[q]!=a: tr[K,q,a]=None; continue
                N=step(K,q,a); tr[K,q,a]=N
                if N not in ix: ix[N]=len(ks); ks.append(N)
    n=itertools.count(1); S=Solver(); sup=[[next(n) for _ in range(m)] for _ in ks]; S.add_clause([sup[0][0]])
    A={(l,q):next(n) for l in range(m) for q in Q}; G={(l,q,k):next(n) for l in range(m) for q in Q for k in range(m)}
    for l in range(m):
        for q in Q:
            S.add_clause([G[l,q,k] for k in range(m)])
            for j,k in itertools.combinations(range(m),2): S.add_clause([-G[l,q,j],-G[l,q,k]])
            for K in ks:
                i=ix[K]
                for a in (0,1):
                    lit=-A[l,q] if a else A[l,q]
                    N=tr[K,q,a]
                    if N is None: S.add_clause([-sup[i][l],lit])
                    elif N!=K:
                        for k in range(m): S.add_clause([-sup[i][l],lit,-G[l,q,k],sup[ix[N]][k]])
                    else:
                        for k in range(m): S.add_clause([-sup[i][l],lit,-G[l,q,k],sup[i][k]])
    if sym and m>1: # states numbered in order of first appearance (l,q scan)
        order=[(l,q) for l in range(m) for q in Q]; mx={}
        for t,(l,q) in enumerate(order):
            for k in range(1,m):
                # seen[t,k]: some earlier or this transition goes to k
                mx[t,k]=next(n)
                S.add_clause([-mx[t,k],G[l,q,k]]+([mx[t-1,k]] if t else [])); 
                S.add_clause([mx[t,k],-G[l,q,k]])
                if t: S.add_clause([mx[t,k],-mx[t-1,k]])
                if k>1: S.add_clause([-G[l,q,k]]+([mx[t-1,k-1]] if t else []))
        for l in range(1,m): # l must be reached before its own row is scanned
            S.add_clause([mx[l*9-1,l]])
    if fix:
        for (l,q),(o,k) in fix.items(): S.add_clause([G[l,q,k]]); S.add_clause([A[l,q] if o else -A[l,q]])
    if not S.solve(): return (False,len(ks))
    mo={x for x in S.get_model() if x>0}
    T={(l,q):(int(A[l,q] in mo),[k for k in range(m) if G[l,q,k] in mo][0]) for l in range(m) for q in Q}
    return (T,len(ks))
def renumber(T):
    "states in order of first appearance from state 0"
    o=[0]
    for l in o:
        for q in Q:
            if T[l,q][1] not in o: o.append(T[l,q][1])
    return {(o.index(l),q):(a,o.index(k)) for (l,q),(a,k) in T.items() if l in o},len(o)
def replay(T,start,known,step,runs=300,L=40,seed=0):
    R=random.Random(seed)
    for _ in range(runs):
        l=0;K=start
        for _ in range(L):
            q=R.choice(Q); a,l=T[l,q]; d=known(K)
            if q in d and d[q]!=a: return False
            K=step(K,q,a)
    return True
TEN={(0, (0, 0)): (0, 0), (0, (0, 1)): (0, 0), (0, (0, 2)): (0, 0), (0, (1, 0)): (0, 6), (0, (1, 1)): (0, 8), (0, (1, 2)): (1, 7), (0, (2, 0)): (0, 6), (0, (2, 1)): (0, 8), (0, (2, 2)): (0, 7), (1, (0, 0)): (0, 6), (1, (0, 1)): (0, 8), (1, (0, 2)): (0, 7), (1, (1, 0)): (0, 6), (1, (1, 1)): (0, 8), (1, (1, 2)): (1, 7), (1, (2, 0)): (0, 1), (1, (2, 1)): (0, 1), (1, (2, 2)): (0, 1), (2, (0, 0)): (0, 6), (2, (0, 1)): (0, 8), (2, (0, 2)): (0, 5), (2, (1, 0)): (0, 2), (2, (1, 1)): (0, 2), (2, (1, 2)): (0, 2), (2, (2, 0)): (0, 6), (2, (2, 1)): (0, 8), (2, (2, 2)): (1, 5), (3, (0, 0)): (0, 4), (3, (0, 1)): (0, 8), (3, (0, 2)): (0, 5), (3, (1, 0)): (1, 4), (3, (1, 1)): (0, 8), (3, (1, 2)): (0, 5), (3, (2, 0)): (1, 3), (3, (2, 1)): (0, 3), (3, (2, 2)): (1, 3), (4, (0, 0)): (0, 4), (4, (0, 1)): (0, 0), (4, (0, 2)): (0, 0), (4, (1, 0)): (1, 4), (4, (1, 1)): (0, 9), (4, (1, 2)): (1, 9), (4, (2, 0)): (1, 4), (4, (2, 1)): (0, 3), (4, (2, 2)): (1, 3), (5, (0, 0)): (0, 0), (5, (0, 1)): (0, 0), (5, (0, 2)): (0, 5), (5, (1, 0)): (0, 2), (5, (1, 1)): (0, 2), (5, (1, 2)): (0, 5), (5, (2, 0)): (1, 3), (5, (2, 1)): (0, 3), (5, (2, 2)): (1, 5), (6, (0, 0)): (0, 6), (6, (0, 1)): (0, 0), (6, (0, 2)): (0, 0), (6, (1, 0)): (0, 6), (6, (1, 1)): (0, 2), (6, (1, 2)): (0, 2), (6, (2, 0)): (0, 6), (6, (2, 1)): (0, 1), (6, (2, 2)): (0, 1), (7, (0, 0)): (0, 0), (7, (0, 1)): (0, 0), (7, (0, 2)): (0, 7), (7, (1, 0)): (1, 9), (7, (1, 1)): (0, 9), (7, (1, 2)): (1, 7), (7, (2, 0)): (0, 1), (7, (2, 1)): (0, 1), (7, (2, 2)): (0, 7), (8, (0, 0)): (0, 0), (8, (0, 1)): (0, 8), (8, (0, 2)): (0, 0), (8, (1, 0)): (0, 2), (8, (1, 1)): (0, 8), (8, (1, 2)): (0, 2), (8, (2, 0)): (0, 1), (8, (2, 1)): (0, 8), (8, (2, 2)): (0, 1), (9, (0, 0)): (0, 4), (9, (0, 1)): (0, 8), (9, (0, 2)): (0, 7), (9, (1, 0)): (1, 9), (9, (1, 1)): (0, 9), (9, (1, 2)): (1, 9), (9, (2, 0)): (1, 4), (9, (2, 1)): (0, 8), (9, (2, 2)): (0, 7)}
if __name__=="__main__":
    which=sys.argv[1]
    mach=(full_start(),full_known,full_step) if which=="full" else small(which=="keep")
    for m in map(int,sys.argv[2:]):
        t=time.time(); r,k=solve(m,*mach); print(which,m,k,"SAT replay %s"%replay(r,*mach) if r else "UNSAT",round(time.time()-t,1),flush=True)
        if r and which=="full": print(r)
