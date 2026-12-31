# exact witness: new contact on a ring of three cells gives a negative probability
import numpy as np
from fractions import Fraction as F
exec(open('check4b.py').read().split("for name,eps")[0])
M,n=G([[1,1],[1,-1]]); fr=np.vectorize(lambda x:F(int(x)),otypes=[object])
def rat(v):
    f=v[1:]/np.linalg.norm(v[1:]); k=int(np.argmax(abs(f))); sg=1 if f[k]>0 else -1
    q=[F(round(12*x/(1+abs(f[k]))),12) if i!=k else F(0) for i,x in enumerate(f)]; N=sum(x*x for x in q)
    return np.array([F(1)]+[2*x/(1+N) if i!=k else sg*(1-N)/(1+N) for i,x in enumerate(q)],dtype=object)
# equatorial start: no axis component
S=[np.array([F(1),F(0),F(3,5),F(0),F(4,5),F(0)],dtype=object)]*3
T=np.einsum('i,j,k->ijk',*[s.astype(float) for s in S])
for p in((0,1),(1,2),(0,2)): T=ap(M,T,p)
best=(9,None)
for _ in range(60):
    r=[u(n) for _ in range(3)]
    for _ in range(15):
        for c in range(3):
            o=[i for i in range(3) if i!=c]; w=np.einsum(np.moveaxis(T,c,0),[0,1,2],r[o[0]],[1],r[o[1]],[2],[0])
            nv=np.linalg.norm(w[1:])
            if nv>1e-9: r[c]=np.r_[1,-w[1:]/nv]
    val=np.einsum('ijk,i,j,k',T,*r)/8
    if val<best[0]: best=(val,r)
E=np.multiply.outer(np.multiply.outer(S[0],S[1]),S[2])
def exact(eps):
    M,n=G(eps);T=E
    for p in((0,1),(1,2),(0,2)): T=ap(fr(M),T,p)
    v=T
    for r in best[1]: v=np.tensordot(rat(r),v,axes=(0,0))
    return v/8
print("start: three times (0; 3/5,0,4/5,0); contacts 12,23,13; readings:")
for r in best[1]: x=rat(r); assert sum(y*y for y in x[1:])==1; print([str(y) for y in x[1:]])
p=exact([[1,1],[1,-1]]); print("probability, new contact:",p,float(p)," | T_m, same readings:",float(exact([[1,1],[1,1]])))
