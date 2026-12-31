# exact: K=y@y real; generation of so(2^n) by edge laws on trees; PLT for the other pairs; random turns
import itertools, numpy as np
from check2lib import comm, close, pairgens
for n,E in ((4,[(0,1),(0,2),(0,3)]),(5,[(0,1),(1,2),(2,3),(2,4)])):
    print(n,E,len(close(pairgens(E,n,True))),"of",2**n*(2**n-1)//2)
I=np.eye(2,dtype=int);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);e=np.array([[0,-1],[1,0]]);K=-np.kron(e,e)
print("K^2=1, trace 0, symmetric:",(K@K==np.eye(4)).all(),np.trace(K)==0,(K==K.T).all())
# real 3-bit pure states: conditional pair states are rank one (integer vectors, all 2x2 minors of p r)
rng=np.random.default_rng(0); ok=True
for _ in range(20):
    v=rng.integers(-5,6,size=(2,2,2)); c=rng.integers(-5,6,size=2)
    w=np.tensordot(c,v,axes=(0,0)).reshape(4); r=np.outer(w,w)
    ok&=all(r[i,j]*r[k,l]==r[i,l]*r[k,j] for i in range(4) for j in range(4) for k in range(4) for l in range(4))
print("conditional states pure:",ok)
# not fixed by local statistics: complex pair in the disc, |0>+i|1> against |0>-i|1>, times |0>
P=np.array([[1,-1j],[1j,1]]); Q=P.conj(); z=np.diag([1,0])
print("complex pair in the disc: equal visible numbers:",all(np.trace(np.kron(P-Q,z)@np.kron(a,b))==0 for a in(I,X,Z) for b in(I,X,Z)))
