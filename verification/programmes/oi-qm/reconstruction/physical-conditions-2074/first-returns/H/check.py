from fractions import Fraction as F
from itertools import combinations, product
import random
random.seed(1)
def I(P,n):  # n-th order term on paths 0..n-1
    return sum((-1)**(n-r)*P(c) for r in range(0,n+1) for c in combinations(range(n),r))
# 1 orders from g(a)=a^d
for d in (1,2,4):
    a=[1,2,3,5,7]; P=lambda S:sum(a[i] for i in S)**d
    print("g=a^%d orders 2..5:"%d,[I(P,n) for n in (2,3,4,5)])
# 1b a^4 multiplies on product events
a=[1,-2,3];b=[2,5,-1]
ok=all(sum(a[i]*b[j] for i in S for j in T)**4==sum(a[i] for i in S)**4*sum(b[j] for j in T)**4
 for r in range(1,4) for S in combinations(range(3),r) for q in range(1,4) for T in combinations(range(3),q))
print("a^4 multiplies on product events:",ok)
# 2 eight-point identity for ARBITRARY tables g,h,k,l : signed sum of defects = third difference of g
from collections import defaultdict
bad=0
for _ in range(200):
    t=[defaultdict(lambda:F(random.randint(-99,99))) for _ in range(4)]; g,h,k,l=t
    u,v,w,z=[F(random.choice([-3,-2,-1,1,2,3])) for _ in range(4)]
    if u*z==v*w: continue
    A,B,C=[F(random.randint(1,9),random.randint(1,5)) for _ in range(3)]
    D=u*z-v*w
    s1=s2=0
    for e1,e2,e3 in product((0,1),repeat=3):
        sg=(-1)**(3-e1-e2-e3)
        x=e1*z*A/D+e2*B/u; y=-e1*w*A/D+e3*C/v
        s1+=sg*(g[u*x+v*y]+h[w*x+z*y]-k[x]-l[y]); s2+=sg*g[e1*A+e2*B+e3*C]
    bad+= s1!=s2
print("eight-point identity failures:",bad)
# 2b integer world
par=lambda n:n%2
g=lambda n:n*n+par(n); h=lambda n:n*n-par(n)
print("integer world conserved:",all(g(a+b)+h(a-b)==2*a*a+2*b*b for a in range(-20,21) for b in range(-20,21)),
 "min",min(min(g(n),h(n)) for n in range(-20,21)),"I3(1,1,1)=",g(3)-3*g(2)+3*g(1)-g(0))
# 2c three outputs, cubic part allowed without nonnegativity: sum c_x (u a+v b)^3 no cross terms
forms=[(1,1),(1,-1),(1,2)]
# solve c: sum c u^2 v=0, sum c u v^2=0
c=(-3,1,2)
c=None
for cc in product(range(-6,7),repeat=3):
    if any(cc) and all(cc) and sum(q*u*u*v for q,(u,v) in zip(cc,forms))==0 and sum(q*u*v*v for q,(u,v) in zip(cc,forms))==0: c=cc;break
print("signed cubic with 3 outputs conserved, c=",c)
# 3 hyperbolic sign: S=1, A=aJ ; copies ; vector v ; u^2=eps
def mul(X,Y,eps): return (X[0]*Y[0]+eps*X[1]*Y[1], X[0]*Y[1]+X[1]*Y[0])
def vis(v,n,a,eps):
    D=[[(1,0),(0,a)],[(0,-a),(1,0)]]; tot=0
    idx=list(product((0,1),repeat=n))
    for x in idx:
        if v[x]==0: continue
        for y in idx:
            if v[y]==0: continue
            e=(1,0)
            for p,q in zip(x,y): e=mul(e,D[p][q],eps)
            tot+=v[x]*v[y]*e[0]
    return tot
def zv(n,im):  # Re / Im of (1,i)^{tensor n}
    r={}
    for x in product((0,1),repeat=n):
        k=sum(x)%4; r[x]=((1,0,-1,0) if not im else (0,1,0,-1))[k]
    return r
for a in (F(1),F(1,2)):
    for eps in (1,0,-1):
        print("a=",a,"eps=",eps,[(n,str(min(vis(zv(n,im),n,a,eps) for im in (0,1)))) for n in range(1,7)])
# 3b as an honest event (a set, not a vector) with a dark-fringe ancilla, eps=+1,a=1,n=3
n=3;v=zv(n,0);
S=[(x,s) for x in v for s in (1,-1) if v[x]==s]
D=[[(1,0),(0,1)],[(0,-1),(1,0)]];tot=0
for x,s in S:
    for y,t in S:
        e=(s*t,0)
        for p,q in zip(x,y): e=mul(e,D[p][q],1)
        tot+=e[0]
print("event probability weight, hyperbolic, 3 copies + dark fringe:",tot,"set size",len(S))
# 4 quaternions
def qm(p,q):
    a,b,c,d=p;e,f,g_,h_=q
    return (a*e-b*f-c*g_-d*h_,a*f+b*e+c*h_-d*g_,a*g_-b*h_+c*e+d*f,a*h_+b*g_-c*f+d*e)
def qs(L): return tuple(map(sum,zip(*L)))
N=lambda q:sum(t*t for t in q)
one,i,j=(1,0,0,0),(0,1,0,0),(0,0,1,0)
print("quaternion: P_AC=",N(qs([qm(one,one),qm(i,i)])),"P_B=",N(j),"P_ABC=",N(qs([qm(qm(one,j),one),qm(qm(i,j),i)])))
rq=lambda:tuple(random.randint(-4,4) for _ in range(4))
A=[rq() for _ in range(3)];B=[rq() for _ in range(3)]
print("quaternion two-system product rule:",N(qs([qm(x,y) for x in A for y in B]))==N(qs(A))*N(qs(B)))
# 5 record, non-quadratic
G=lambda x,y:x*x*(1+y*y)
print("perfect record, nonquadratic: G(0,y)=",[G(0,y) for y in (1,2)],"G(1,0)=",G(1,0),"G(1,1)=",G(1,1))
# 6 nonlinear conserved merger: three unit inputs, out1 gets 3 only if all open
P=lambda S:3 if len(S)==3 else 0
print("nonlinear merger I3=",I(P,3))
