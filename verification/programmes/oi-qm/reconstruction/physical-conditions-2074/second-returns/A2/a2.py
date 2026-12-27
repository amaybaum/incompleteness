from fractions import Fraction as F
from itertools import product, combinations
# 1. d=2,3: Lagrangian cosets of Z_d^4 which are graphs over the bystander
for d in (2,3):
    V=list(product(range(d),repeat=4)); w=lambda u,v:(u[0]*v[1]-u[1]*v[0]+u[2]*v[3]-u[3]*v[2])%d
    lag=set()
    for u in V:
        for v in V:
            if w(u,v)==0:
                S=frozenset(tuple((i*a+j*b)%d for a,b in zip(u,v)) for i in range(d) for j in range(d))
                if len(S)==d*d: lag.add(S)
    g=set()
    for S in lag:
        if len({z[2:] for z in S})==d*d:
            for t in product(range(d),repeat=2): g.add(frozenset(((z[0]+t[0])%d,(z[1]+t[1])%d)+z[2:] for z in S))
    print("d",d,"Lagrangians",len(lag),"graph cosets = allowed maps",len(g),"expected",d*d*d*(d*d-1))
# 2. two 4-state cells, local exchange/flips, cell exchange, joint reading, plus AND law / reset
pts=list(product((0,1),repeat=4)); ix={p:i for i,p in enumerate(pts)}
mk=lambda fn: tuple(ix[tuple(v%2 for v in fn(*p))] for p in pts)
loc=[mk(lambda x,p,y,q:(p,x,y,q)),mk(lambda x,p,y,q:(x+1,p,y,q)),mk(lambda x,p,y,q:(y,q,x,p))]
AND=mk(lambda x,p,y,q:(x*y,0,0,0)); RESET=mk(lambda x,p,y,q:(0,0,y,q)); CN=mk(lambda x,p,y,q:(x,p+q,y+x,q))
def run(gens):
    g0=tuple(2*p[0]+p[2] for p in pts); S={g0};st=[g0];best=set()
    while st:
        g=st.pop(); r=[]
        for ch in ((1,1,-1,-1),(1,-1,1,-1),(1,-1,-1,1)):
            m=F(0)
            for v in set(g):
                m+=abs(sum(F(ch[2*a+b],8) for a in(0,1) for b in(0,1) for q in(0,1) if g[ix[(a,b,0,q)]]==v))
            r.append(m)
        best.add(tuple(r))
        for h in gens:
            k=tuple(g[h[i]] for i in range(16))
            if k not in S:S.add(k);st.append(k)
    return len(S),[tuple(map(str,t)) for t in sorted(best)]
print("local+AND+reset (a,b,c):",run(loc+[AND,RESET]))
print("local+CNOT          :",run(loc+[CN]))
for n,g in (("AND",AND),("reset",RESET)): print("local+CNOT+"+n+": max c",max(F(t[2]) for t in run(loc+[CN,g])[1]))
# 3. exact covariance violation by the area-preserving shear p->p+x^2, one cell, no bystander
R=3; P=[(-R,-R*R),(0,0),(R,-R*R)]
def det(Q):
    k=len(Q); mx=F(sum(x for x,_ in Q),k); my=F(sum(y for _,y in Q),k)
    c=lambda f:F(sum(f(x-mx,y-my) for x,y in Q),1)/k
    return c(lambda a,b:a*a)*c(lambda a,b:b*b)-c(lambda a,b:a*b)**2
print("det cov before",det(P),"after shear",det([(x,p+x*x) for x,p in P]),"(needs >= 1/4)")
# 4. same shear, two-cell correlated Gaussian: smallest leading minors of V+i Omega/2 (exact), must be >=0
import sympy as s
c,sh=s.Rational(5,4),s.Rational(3,4); k=s.Rational(1,2)   # c^2-sh^2=1
# means 0; <x^2>=<p^2>=c/2, <x x'>=sh/2, <p p'>=-sh/2 ; p->p+k x^2 : var p += k^2 var(x^2)=k^2*2*(c/2)^2, cross terms 0
V=s.Matrix([[c/2,0,sh/2,0],[0,c/2+k**2*2*(c/2)**2,0,-sh/2],[sh/2,0,c/2,0],[0,-sh/2,0,c/2]])
Om=s.Matrix([[0,1,0,0],[-1,0,0,0],[0,0,0,1],[0,0,-1,0]]); M=V+s.I*Om/2
pm=[s.simplify(M.extract(list(I),list(I)).det()) for r in range(1,5) for I in combinations(range(4),r)]
print("correlated Gaussian after shear: all principal minors >=0:",all(m>=0 for m in pm)," min",min(pm))
