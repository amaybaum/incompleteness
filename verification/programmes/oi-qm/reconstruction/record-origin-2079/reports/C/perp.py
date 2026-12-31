# numerical look only: l^p-ball cell, CNOT along perpendicular axes; min of 1+... over pure x,y, readings b,b'
import numpy as np
from numpy.random import default_rng
P=[np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
C=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
B=[np.kron(P[i],P[j]) for i in range(4) for j in range(4)]
G=np.array([[np.trace(B[i]@C @ B[j]@C.T).real/4 for j in range(16)] for i in range(16)])
def run(p,rng,n=300,it=250):
    q=p/(p-1)
    def nor(v,p): return v/(np.abs(v)**p).sum(1,keepdims=True)**(1/p)
    f=lambda v:np.concatenate([np.ones((len(v),1)),v],1)
    k=lambda a,b:np.einsum('ni,nj->nij',f(a),f(b)).reshape(len(a),16)
    x,y,b,c=[rng.normal(size=(n,3)) for _ in range(4)]
    x,y=nor(x,p),nor(y,p);b,c=nor(b,q),nor(c,q)
    # alternating exact minimisation: min over l^r ball of g.v at v=-dual(g)
    def mn(g,r):
        s=r/(r-1); w=-np.sign(g)*np.abs(g)**(s-1); return nor(w,r)
    for _ in range(it):
        M=(k(x,y)@G.T).reshape(-1,4,4)
        b=mn(np.einsum('nij,nj->ni',M,f(c))[:,1:],q); c=mn(np.einsum('nij,ni->nj',M,f(b))[:,1:],q)
        M=(k(b,c)@G).reshape(-1,4,4)
        x=mn(np.einsum('nij,nj->ni',M,f(y))[:,1:],p); y=mn(np.einsum('nij,ni->nj',M,f(x))[:,1:],p)
    v=np.einsum('ni,ij,nj->n',k(b,c),G,k(x,y)); i=v.argmin(); return v[i],x[i],y[i],b[i],c[i]
for p in (2,2.2,3,4,1.8,1.3): r=run(p,default_rng(1)); print(p,round(r[0],5),*[np.round(z,3) for z in r[1:]])
