# own check of the ring of three (written without C's gate code): g as a signed permutation on index pairs, exact
import itertools, random, ast
from fractions import Fraction as F
import numpy as np
# letters: 0=1, 1=axis, 2,3 = plane a, 4,5 = plane b ; J: 2->3, 3->-2, 4->5, 5->-4
J={2:(3,1),3:(2,-1),4:(5,1),5:(4,-1)}; pl=lambda i:(i-2)//2
def g(i,k,eps):
    if i<2 and k<2: return i,k,1
    if i>=2 and k<2: return i,1-k,1
    if i<2: return 1-i,k,1
    (a,s),(b,t)=J[i],J[k]; return a,b,s*t*eps[pl(i)][pl(k)]
def act(T,p,q,eps):
    U={}
    for ix,v in T.items():
        a,b,s=g(ix[p],ix[q],eps); j=list(ix); j[p]=a; j[q]=b; U[tuple(j)]=U.get(tuple(j),0)+s*v
    return U
v0=[F(1),F(0),F(3,5),F(0),F(4,5),F(0)]
def ring(eps):
    T={ix:v0[ix[0]]*v0[ix[1]]*v0[ix[2]] for ix in itertools.product(range(6),repeat=3)}
    T={k:v for k,v in T.items() if v}
    for p,q in((0,1),(1,2),(0,2)): T=act(T,p,q,eps)
    return T
new=[[1,1],[1,-1]]; tm=[[1,1],[1,1]]
R=[[F(1)]+[F(x) for x in ast.literal_eval(l)] for l in open('c4_from_C.out') if l.startswith("['")]
assert len(R)==3 and all(sum(x*x for x in r[1:])==1 for r in R)
val=lambda T,R:sum(v*R[0][i]*R[1][j]*R[2][k] for (i,j,k),v in T.items())/8
print("C's readings, new contact:",val(ring(new),R)," T_m:",float(val(ring(tm),R)))
# own search, float, then the lowest value
rng=np.random.default_rng(7)
for nm,e in(("new",new),("T_m",tm)):
    A=np.zeros((6,6,6))
    for k,v in ring(e).items(): A[k]=float(v)
    lo=9
    for _ in range(80):
        r=[np.r_[1,(lambda u:u/np.linalg.norm(u))(rng.normal(size=5))] for _ in range(3)]
        for _ in range(40):
            for c in range(3):
                o=[i for i in range(3) if i!=c]; w=np.einsum(np.moveaxis(A,c,0),[0,1,2],r[o[0]],[1],r[o[1]],[2],[0]); n=np.linalg.norm(w[1:])
                if n>1e-12: r[c]=np.r_[1,-w[1:]/n]
        lo=min(lo,np.einsum('ijk,i,j,k',A,*r)/8)
    print("own search, lowest,",nm,":",round(lo,5))
# g^2=1 exactly for the new contact
print("g^2=1:",all((lambda a,b,s:(lambda c,d,t:(c,d,s*t)==(i,k,1))(*g(a,b,new)))(*g(i,k,new)) for i in range(6) for k in range(6)))
