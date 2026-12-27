from fractions import Fraction as F
from itertools import product
# A. K2.36 per-n undisturbed, shared noise. F_y=(z+-x)/2. joint (b0,b1') given beam has marginals m0,m1 and E=0
def pj(m0,m1): return {(s,t):(1+s*m0+t*m1)/4 for s,t in product((1,-1),repeat=2)}
beams={0:[(1,0),(-1,0)],1:[(0,1),(0,-1)]}; m=lambda v:(F(v[0]+v[1],2),F(v[0]-v[1],2))
for x in(0,1): print("pair record, x=%d:"%x,{k:str(sum(pj(*m(v))[k] for v in beams[x])/2) for k in pj(0,0)})
S=0
for x in(0,1):
    for y in(0,1):
        e=F(0)
        for v in beams[x]:
            m0,m1=m(v)
            # unmeasured run: b0 has mean m0; b1=b0 if m1=m0, -b0 if m1=-m0; a=b0
            assert abs(m0)==abs(m1); b1=1 if m1==m0 else -1
            e+=F(1,2)*(1 if y==0 else b1)
        S+=-e if x==y==1 else e
print("S undisturbed runs:",S)
# B. joint record (click at y=1, noise) in the same world signals: u in quarters, b0=+ iff u<(1+m0)/2
def b(y,v,k):
    m0,m1=m(v);b0=1 if F(k,4)<(1+m0)/2 else -1
    return b0 if y==0 or m1==m0 else -b0
for y in(0,1): print("P(click+, u-quarter) y=%d"%y,[[str(sum(F(1,8) for v in beams[x] if b(y,v,k)==1)) for k in range(4)] for x in(0,1)])
# C. K2.35 with noise tied to t: lam, r fair; t=(r, lam^x); a=r; b=r^(y&(t2^lam))
E=lambda x,y:sum(F(1,4)*(1 if r==(r^(y&((l^x)^l))) else -1) for r in(0,1) for l in(0,1))
print("K2.35 tied noise S",E(0,0)+E(0,1)+E(1,0)-E(1,1),"law of t:",[sorted((r,l^x) for r in(0,1) for l in(0,1)) for x in(0,1)])
