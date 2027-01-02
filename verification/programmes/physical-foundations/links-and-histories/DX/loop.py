# own check of theorem D step 6: every contact mirrors its device (partial transpose before and after). One pair: no negative chance; loop 1-2, 2-3, 1-3: lowest chance
import numpy as np
from itertools import product
I=np.eye(2); 
def R(k): t=np.pi/6*k; return np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])
def on(M,i,n): 
    o=np.eye(1)
    for j in range(n): o=np.kron(o,M if j==i else I)
    return o
def cn(i,j,n):
    U=np.zeros((2**n,2**n))
    for b in range(2**n): U[b^(((b>>(n-1-i))&1)<<(n-1-j)),b]=1
    return U
def pt(r,i,n): a=r.reshape((2,)*(2*n)); return np.swapaxes(a,i,n+i).reshape(2**n,2**n)
def C(r,i,j,n): U=cn(i,j,n); return pt(U @ pt(r,j,n) @ U.T,j,n)
def low(seq,n,ks=range(0,6)):
    m=9
    vec=[R(k)[:,0] for k in range(12)]
    P=[np.outer(v,v) for v in vec[:6]]
    Q=np.array([1.0]).reshape(1,1)
    for st in product(ks,repeat=n):
        r=np.eye(1)
        for k in st: r=np.kron(r,P[k])
        for i,j in seq: r=C(r,i,j,n)
        t=r.reshape((2,)*(2*n))
        A=np.array(P)                                     # all final questions at once
        if n==2: v=np.einsum("abcd,xac,ybd->xy",t,A,A,optimize=True)
        else: v=np.einsum("abcdef,xad,ybe,zcf->xyz",t,A,A,A,optimize=True)
        m=min(m,v.min())
    return m
print("pair twice:",round(low([(0,1),(0,1)],2),4)," pair, roles exchanged:",round(low([(0,1),(1,0),(0,1)],2),4)," chain 1-2,2-3:",round(low([(0,1),(1,2)],3),4)," loop 1-2,2-3,1-3:",round(low([(0,1),(1,2),(0,2)],3),4))
