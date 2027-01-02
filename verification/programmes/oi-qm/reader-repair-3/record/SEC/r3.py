# media at rest: local SAT. store S (all cells differ), contents A,B; every flip must be gone from distance<=r of S at ticks K-1,K (K+1 with 'x')
import sys,itertools,time; sys.path.insert(0,'py')
from pysat.solvers import Cadical153
N6=((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)); add=lambda a,b:tuple(x+y for x,y in zip(a,b))
C4=[(p,q) for p in itertools.combinations(range(6),2) for q in itertools.combinations([i for i in range(6) if i not in p],2)]
def build(S,K,r,both=True,exact=False,maxc=None):
    n=[0];cl=[]
    def nv(): n[0]+=1;return n[0]
    s={}
    def v(c):
        if c not in s: s[c]=nv()
        return s[c]
    dist=lambda c:min(sum(abs(x-y) for x,y in zip(c,q)) for q in S)
    ball=set(S);fr=set(S)
    for _ in range(K+1): fr={add(c,e) for c in fr for e in N6}-ball;ball|=fr
    for c in ball:
        for sg in (0,1) if both else (0,):
            xs=[v(q)*(-1 if sg and q in S else 1) for q in (add(c,e) for e in N6)]
            if sg and all(add(c,e) not in S for e in N6): continue
            for p,q in C4: cl.append([-xs[p[0]],-xs[p[1]],xs[q[0]],xs[q[1]]])
    def xor(a,b):
        if b is None:return a
        if a is None:return b
        z=nv();cl.extend([[-z,a,b],[-z,-a,-b],[z,-a,b],[z,a,-b]]);return z
    for sg in (0,1) if both else (0,):
        for q0 in S:
            val=lambda c:v(c)*(-1 if sg and c in S else 1)
            T=nv();cl.append([T]);now={q0:T};old={}
            for t in range(1,K+1):
                cand={add(c,e) for c in now for e in N6};new=dict(old)
                y={c:xor(val(c),now[c]) for c in now}
                for p in cand:
                    f=nv();xs=[y.get(add(p,e)) or val(add(p,e)) for e in N6]
                    for i in range(6):
                        cl.append([-f]+[xs[j] for j in range(6) if j!=i]);cl.append([-f]+[-xs[j] for j in range(6) if j!=i])
                    for a,b in C4: cl.append([f,-xs[a[0]],-xs[a[1]],xs[b[0]],xs[b[1]]])
                    new[p]=xor(f,old.get(p))
                old,now=now,new
                if t>=K-1:
                    for p,x in now.items():
                        if dist(p)<=r: cl.append([-x])
    return cl,s
def shapes(k):
    vec=[v for v in itertools.product(range(-2,3),repeat=3) if sum(map(abs,v))==2]
    G=[(p,s) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)]
    def can(S):
        best=None
        for p,s in G:
            T=[tuple(s[i]*c[p[i]] for i in range(3)) for c in S];m=tuple(min(c[i] for c in T) for i in range(3))
            T=tuple(sorted(tuple(c[i]-m[i] for i in range(3)) for c in T))
            if best is None or T<best:best=T
        return best
    cur={((0,0,0),)}
    for _ in range(k-1): cur={can(S+(add(c,v),)) for S in cur for c in S for v in vec if add(c,v) not in S}
    return sorted(cur)
if __name__=='__main__':
    k,K,r,both=map(int,sys.argv[1:5])
    for S in shapes(k):
        t=time.time();cl,s=build(S,K,r,both)
        with Cadical153(bootstrap_with=cl) as so:
            a=so.solve();m=set(x for x in so.get_model() if x>0) if a else None
        print(S,'SAT' if a else 'UNSAT',len(cl),round(time.time()-t,1),'A='+str([int(s[q] in m) for q in S]) if a else '',flush=True)
