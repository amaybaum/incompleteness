# exact check: shared-axis world, cells (1,u,n), n in C^2, any lines; Gaussian rationals via sympy-free Fractions
from fractions import Fraction as F
import itertools, random
random.seed(5)
class C(tuple):
    def __new__(s,a,b=0): return tuple.__new__(s,(F(a),F(b)))
    def __add__(s,o): return C(s[0]+o[0],s[1]+o[1])
    def __mul__(s,o): return C(s[0]*o[0]-s[1]*o[1],s[0]*o[1]+s[1]*o[0])
    def conj(s): return C(s[0],-s[1])
Pa=[[[C(1),C(0)],[C(0),C(1)]],[[C(1),C(0)],[C(0),C(-1)]],[[C(0),C(1)],[C(1),C(0)]],[[C(0),C(0,-1)],[C(0,1),C(0)]]] # 1,Z,X,Y
def kron(*M):
    R=[[C(1)]]
    for m in M: R=[[x*y for x in r for y in q] for r in R for q in m]
    return R
def mul(A,B): return [[sum((A[i][k]*B[k][j] for k in range(len(B))),C(0)) for j in range(len(B[0]))] for i in range(len(A))]
def dag(A): return [[A[j][i].conj() for j in range(len(A))] for i in range(len(A[0]))]
K=2;D=2+2*K                                       # coordinates 1,u,Re n1,Im n1,Re n2,Im n2
def emb(v):                                       # images of 1,Z,X,Y : e0, eu, v, iv
    f=lambda z:[F(0),F(0)]+[t for c in z for t in c]
    e=lambda j:[F(i==j) for i in range(D)]
    return [e(0),e(1),f(v),f([C(0,1)*c for c in v])]
def J(coef,lines):                                # Pauli table -> table of the world
    n=len(lines);E=[emb(v) for v in lines];T={}
    for ix in itertools.product(range(4),repeat=n):
        if coef[ix]:
            for jx in itertools.product(range(D),repeat=n):
                p=coef[ix]
                for a,b,m in zip(ix,jx,E): p*=m[a][b]
                if p: T[jx]=T.get(jx,0)+p
    return {k:x for k,x in T.items() if x}
def pauli(rho,n):
    out={}
    for ix in itertools.product(range(4),repeat=n):
        M=kron(*[Pa[i] for i in ix]);out[ix]=sum((rho[a][b]*M[b][a] for a in range(2**n) for b in range(2**n)),C(0))[0]
    return out
def imul(j,wrong):                                # i times a direction coordinate: (new coordinate, sign)
    if wrong and j>=4: return (j+1,-1) if j%2==0 else (j-1,1)
    return (j+1,1) if j%2==0 else (j-1,-1)
def contact(T,c,s,wrong=False):                   # on cells 1,2; others untouched
    R={}
    def add(k,x):
        if x: R[k]=R.get(k,0)+x
    for k,x in T.items():
        p,q=k[0],k[1];r=k[2:]
        if (p<2)==(q<2): add(k,x)
        elif p>=2: add(k,c*x);j,g=imul(p,wrong);add((j,1-q)+r,s*g*x)
        else: add(k,c*x);j,g=imul(q,wrong);add((1-p,j)+r,s*g*x)
    return {k:x for k,x in R.items() if x}
def trial(n,wrong):
    ri=lambda:C(random.randint(-3,3),random.randint(-3,3))
    psi=[[ri()] for _ in range(2**n)];rho=mul(psi,dag(psi))
    lines=[[ri() for _ in range(K)] for _ in range(n)]
    c,s=F(3,5),F(4,5)                              # cos, sin theta; U=c'-is' ZZ with half angle 1/sqrt5(2,1)
    U=[[C(0)]*2**n for _ in range(2**n)]
    for x in range(2**n):
        z=(-1)**((x>>(n-1)&1)+(x>>(n-2)&1));U[x]=[C(2,-z) if y==x else C(0) for y in range(2**n)]
    r2=mul(mul(U,rho),dag(U));p2={k:x/5 for k,x in pauli(r2,n).items()}
    return contact(J(pauli(rho,n),lines),c,s,wrong)==J(p2,lines)
for n,N in((2,40),(3,6)):
    print(n,'cells: same linear map for all lines',all(trial(n,False) for _ in range(N)),'| control (i on n1, -i on n2) agrees in',sum(trial(n,True) for _ in range(N)),'of',N)
# record at theta=pi/2 from r=(e1), quiet from a
t=lambda x,y:{(i,j):p*q for i,p in enumerate(x) for j,q in enumerate(y) if p*q}
a=[F(1),F(1),0,0,0,0];b=[F(1),F(-1),0,0,0,0];r=[F(1),0,F(1),0,0,0]
marg=lambda T:[T.get((0,j),F(0)) for j in range(D)]
print('recorder after a, a\':',[[str(x) for x in marg(contact(t(y,r),F(0),F(1)))] for y in(a,b)])
print('quiet from a:',[marg(contact(t(y,a),F(3,5),F(4,5)))==a for y in(a,b)])
