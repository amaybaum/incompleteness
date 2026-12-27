from fractions import Fraction as F
from itertools import product
import random
random.seed(1)
B=(0,1); XY=list(product(B,B))
sg=lambda b:1-2*b
def S_tab(a,b): return sum((-1)**(x*y)*sg(a[x,y])*sg(b[x,y]) for x,y in XY)
def deps(a,b): return [a[0,0]-a[0,1],a[1,0]-a[1,1],b[0,0]-b[1,0],b[0,1]-b[1,1]]
T=[]
for v in product(B,repeat=8):
    a=dict(zip(XY,v[:4])); b=dict(zip(XY,v[4:])); T.append((a,b,S_tab(a,b),deps(a,b)))
# R1
assert all(abs(S)<=2+2*sum(map(abs,d)) for _,_,S,d in T)
print("R1 256 tables: |S|<=2+2*#dependences; S=4 with exactly 1 dependence:",sum(S==4 and sum(map(abs,d))==1 for _,_,S,d in T))
PR1=[t for t in T if t[2]==4 and sum(map(abs,t[3]))==1]
# tightness of eps/8: uniform on the S=4 one-dependence tables
n=len(PR1)
print("   uniform mix: signals",[sum(F(t[3][k],n) for t in PR1) for k in range(4)],"link weights",[sum(F(abs(t[3][k]),n) for t in PR1) for k in range(4)],"(eps/8=1/4)")
# one-shot inequality (R3): (S-2)/2 <= 1-|alpha00| + sum of signals, random mixtures
worst=None
for _ in range(4000):
    k=random.randint(1,6); ts=[random.choice(T if random.random()<.4 else PR1) for _ in range(k)]
    w=[random.randint(1,9) for _ in ts]; W=sum(w)
    S=sum(F(c*t[2],W) for c,t in zip(w,ts)); sig=sum(abs(sum(F(c*t[3][q],W) for c,t in zip(w,ts))) for q in range(4))
    al=abs(sum(F(c*sg(t[0][0,0]),W) for c,t in zip(w,ts)))
    gap=1-al+sig-(S-2)/2; assert gap>=0; worst=gap if worst is None else min(worst,gap)
print("R3 one-shot inequality on 4000 random worlds, smallest slack",worst)
# R2 doubling world: lambda in [0,1), density constant on 2^-m cells; wait n; r=digit n+1; a=r, b=r^(x&y)
def bias(rho,m,n):
    cells=2**(n+1); L=max(m,n+1); t=F(0)
    for i in range(2**L): t+=F(rho[i>>(L-m)],2**L)*sg((i>>(L-n-1))&1)
    return t
m=4; w=[random.randint(1,20) for _ in range(2**m)]; s=sum(w); rho=[F(c*2**m,s) for c in w]
print("R2 m=4 random start, signal |bias r| for wait n=0..6:",[str(abs(bias(rho,m,n))) for n in range(7)],"S=4 for every state")
# Linear density 2*lambda (never dyadic-constant): P(r=1)-P(r=0) after wait n = 2^-(n+1)
for n in range(8):
    N=2**(n+1); assert sum(sg(i&1)*(F((i+1)**2,N*N)-F(i*i,N*N)) for i in range(N))==-F(1,N)
print("R2 density 2*lambda: signal exactly 2^-(n+1), n=0..7")
# R3 budget: worlds with uniform start on 2^h or fewer states, several rounds, play fixed at x=y=0; exact pieces, entropy by log2 (numeric)
from math import log2
def budget(tabs,w):   # tabs[j][lam]=(a,b,S,deps), w = integer weights
    W=sum(w); H=-sum(c/W*log2(c/W) for c in w); ex=F(0); sig=F(0); groups=[list(range(len(w)))]
    for tj in tabs:
        ng=[]
        for g in groups:
            ex+=sum(F(w[l]*(tj[l][2]-2),2*W) for l in g)
            sig+=sum(abs(sum(F(w[l]*tj[l][3][k],W) for l in g)) for k in range(4))
            d={}
            for l in g: d.setdefault((tj[l][0][0,0],tj[l][1][0,0]),[]).append(l)
            ng+=d.values()
        groups=ng
    return ex,sig,H
def prt(r): return next(t for t in PR1 if all(t[0][q]==r for q in XY))
N,J=5,8
print("R3 5-bit cyclic register, 8 rounds S=4 (excess/2, total signal given records, entropy):",budget([[prt((l>>(j%N))&1) for l in range(2**N)] for j in range(J)],[1]*2**N))
m=9.
for _ in range(1500):
    M=random.randint(1,8); w=[random.randint(1,5) for _ in range(M)]
    e,sg_,H=budget([[random.choice(PR1 if random.random()<.8 else T) for _ in range(M)] for _ in range(4)],w)
    m=min(m,H+float(sg_)-float(e))
print("R3 budget on 1500 random 4-round worlds, smallest slack (numeric):",m); assert m>-1e-9
# R4 octagon, exact in Q(sqrt2)
import sympy as sp
r2=sp.sqrt(2); V=[(1,0),(r2/2,r2/2),(0,1),(-r2/2,r2/2)]; V+= [(-a,-b) for a,b in V]
Fc=[]  # facet functionals f with f=1 on adjacent vertices
for i in range(8):
    p,q=V[i],V[(i+1)%8]; f=sp.Matrix([p,q]).LUsolve(sp.Matrix([1,1])); Fc.append((sp.nsimplify(sp.radsimp(sp.simplify(f[0]))),sp.radsimp(sp.simplify(f[1]))))
def norm(v):
    best=None
    for f in Fc:
        c=sp.expand(sp.radsimp(f[0]*v[0]+f[1]*v[1]))
        if best is None or (c-best).is_positive: best=c
    return best
vals=set(sp.radsimp(sp.expand(norm((p[0]+q[0],p[1]+q[1]))+norm((p[0]-q[0],p[1]-q[1])))) for p in V for q in V)
print("R4 octagon: values of ||u+v||+||u-v|| at vertex pairs:",vals)
# nonquantum table below 2sqrt2
print("R4 E=(1,1,1,1/5): S=14/5, S^2<8:",F(14,5)**2<8)
