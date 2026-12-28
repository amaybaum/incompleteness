import random
from itertools import product
random.seed(1)
def nb(v,n): 
    for i in range(3):
        for d in(1,-1):
            w=list(v);w[i]=(w[i]+d)%n;yield tuple(w)
def st(P,C,n,d): # x+ = -x_prev + sum nbrs (mod d)
    return C,{v:(-P[v]+sum(C[u] for u in nb(v,n)))%d for v in C}
for d in(2,3):
  for n in(3,4,5):
    V=list(product(range(n),repeat=3))
    for _ in range(4):
        z=[({v:random.randrange(d) for v in V},{v:random.randrange(d) for v in V}) for _ in(0,1)]
        w=lambda a,b:sum(a[0][v]*b[1][v]-a[1][v]*b[0][v] for v in V)%d
        x=w(*z)
        for _ in range(3): z=[st(*s,n,d) for s in z]; assert w(*z)==x
print('form conserved, d=2,3, sides 3,4,5')
# two sublattices for even side, bits: type of current reading at (v,t)=parity(|v|+t)
n=4;V=list(product(range(n),repeat=3))
for t in range(3):
    a=({v:0 for v in V},{v:0 for v in V}); a[1][(0,0,0)]=1
# return test on side 5: both sites read at tick 2 (kicked or not), then tick 3
n=5;V=list(product(range(n),repeat=3));e=(1,0,0);m=(4,0,0);o=(0,0,0)
def run(h,j,k): # k: hidden bit of recorder reading site e at tick 2
    P={v:0 for v in V};C=dict(P);P[o]=j;C[e]=h;C[m]=h   # (tick 0 slices: previous, current)
    # tick 1 pair is one update later
    for _ in range(2): P,C=st(P,C,n,2)
    r2=C[e]; P=dict(P); P[e]^=k
    pair=(P[e],C[e])
    P,C=st(P,C,n,2)
    return r2,C[e],C[m]
for h,j in product((0,1),repeat=2): print('h',h,'j',j,'(read @ 2 at e, then @3 at e, @3 at -e):',[run(h,j,k) for k in(0,1)])
