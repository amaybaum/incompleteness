"""finite glider of the rounded rule in the flat vacuum, recogniser, helpers. displacements, unwrapped."""
import numpy as np, itertools
from core import Sim
# G0[k] : slice k=0..4 for the glider moving towards (+1,+1,+1): list of (cell,value);  d_{t+5}(r+(1,1,1)) = -d_t(r)
def raw():
    P=lambda *a:set(itertools.permutations(a))
    # read off the run of a small seed, mirrored to direction (+,+,+), overall sign +
    g=[{},{},{},{},{}]
    for c in P(0,0,-1): g[0][c]=1
    g[1][(0,0,0)]=2
    for c in P(1,0,0): g[2][c]=1
    for c in P(1,1,0): g[3][c]=1
    g[3][(0,0,0)]=-1
    g[4][(1,1,1)]=1
    for c in P(1,0,0): g[4][c]=-1
    return g
G=raw()
def glider(t,dirn=(1,1,1),org=(0,0,0),s=1,ph=0):
    """dict of cells at time t"""
    n=t+ph; k,m=divmod(n,5); sg=s*(-1)**(k%2)
    return {tuple(org[i]+dirn[i]*(c[i]+k) for i in range(3)):sg*v for c,v in G[m].items()}
def put(cells,arr,H):
    for c,v in cells.items(): arr[tuple(i+H for i in c)]+=v
def evolve(a,b,T):
    s=Sim(0,a,b,0); s.to(T); return s.a,s.b
def cells(arr,H): return {tuple(int(u)-H for u in i):int(arr[tuple(i)]) for i in np.argwhere(arr)}
LIB={}
for d in itertools.product((1,-1),repeat=3):
    for ph in range(10):
        A,B=glider(-1,d,ph=ph),glider(0,d,ph=ph)
        o=min(list(A)+list(B)); key=(frozenset((tuple(c[i]-o[i] for i in range(3)),v) for c,v in A.items()),frozenset((tuple(c[i]-o[i] for i in range(3)),v) for c,v in B.items()))
        LIB[key]=(d,ph,o)
def clusters(A,B):
    pts=set(A)|set(B); out=[]
    while pts:
        st=[pts.pop()]; cl=set(st)
        while st:
            p=st.pop()
            for q in [q for q in pts if max(abs(p[i]-q[i]) for i in range(3))<=2]: pts.discard(q); cl.add(q); st.append(q)
        out.append(cl)
    return out
def parse(A,B):
    """decompose two slices into gliders ('G',dir,phase,org), resting blinkers ('O',cell,(a,b)), or '?' """
    res=[]
    for cl in clusters(A,B):
        a={c:A[c] for c in cl if c in A}; b={c:B[c] for c in cl if c in B}; o=min(cl)
        key=(frozenset((tuple(c[i]-o[i] for i in range(3)),v) for c,v in a.items()),frozenset((tuple(c[i]-o[i] for i in range(3)),v) for c,v in b.items()))
        if key in LIB: d,ph,oo=LIB[key]; res.append(('G',d,ph,tuple(o[i]-oo[i] for i in range(3)))); continue
        # resting: |neighbour sums| <=1 on both slices
        ok=True
        for s in(a,b):
            cnt={}
            for c,v in s.items():
                for i in range(3):
                    for e in(1,-1): n=list(c);n[i]+=e;n=tuple(n);cnt[n]=cnt.get(n,0)+v
            ok&=all(abs(v)<=1 for v in cnt.values())
        res.append(('O' if ok else '?',tuple(sorted((c,a.get(c,0),b.get(c,0)) for c in cl))))
    return sorted(res)
if __name__=='__main__':
    H=30;N=61
    for d in itertools.product((1,-1),repeat=3):
        a=np.zeros((N,)*3,np.int32);b=a.copy();put(glider(-1,d),a,H);put(glider(0,d),b,H);A,B=evolve(a,b,100)
        assert cells(A,H)==glider(99,d) and cells(B,H)==glider(100,d); print(d,parse(cells(A,H),cells(B,H)))
