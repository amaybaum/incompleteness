"""numerical control of the network theorem (floating point; not evidence of an exact statement)."""
import numpy as np, itertools, sys
rng=np.random.default_rng(1)
z,x=np.array([0,0,1.]),np.array([1.,0,0])
EV=[(z,-z,x),(-z,x,z),(x,z,-z),(-x,-x,-x)]
v=lambda a:np.r_[1,a]
PI=sum(np.einsum('i,j,k->ijk',v(a),v(b),v(c)) for a,b,c in EV)/8  # Pauli means of the projector sum: chance = PI . (1,m1)(1,m2)(1,m3)
I=np.zeros((4,4,4)); I[0,0,0]=1
def unit(): a=rng.normal(size=3); return a/np.linalg.norm(a)
def rot():
    q,r=np.linalg.qr(rng.normal(size=(3,3))); q=q*np.sign(np.diag(r)); return q*np.linalg.det(q)
# least chance of the four events over products
best=9
for _ in range(60):
    u=[unit() for _ in range(3)]
    for it in range(60):
        for k in range(3):
            w=np.einsum('ijk->'+'ijk'[k],PI*np.einsum('i,j,k->ijk',*[v(u[l]) if l!=k else np.ones(4) for l in range(3)]))
            u[k]=-w[1:]/np.linalg.norm(w[1:])
    best=min(best,np.einsum('ijk,i,j,k',PI,*map(v,u)))
# over (full comparison of two) x (one single question): minimise 1+tr(M O), O = -R
def maxrot(M): # R in SO(3) maximising tr(R^T M)
    U,s,Vt=np.linalg.svd(M); d=np.sign(np.linalg.det(U @ Vt)); return U @ np.diag([1,1,d]) @ Vt
bb=9
for _ in range(60):
    u=unit()
    for it in range(40):
        M=np.einsum('ijk,i->jk',PI,v(u)); R=maxrot(M[1:,1:])
        E=np.zeros((4,4)); E[0,0]=1; E[1:,1:]=-R
        w=np.einsum('ijk,jk->i',PI,E); u=-w[1:]/np.linalg.norm(w[1:])
    bb=min(bb,np.einsum('ijk,i,jk',PI,v(u),E))
print(f'least total chance of the four events: products {best:.4f}, comparison x single {bb:.4f}; proved 1/343 = {1/343:.4f}, 1/98 = {1/98:.4f}')
def value(n,edges,Rs,eps):
    W=PI-eps*I
    args=[]; 
    for a in range(n): args+=[W,[3*a,3*a+1,3*a+2]]
    for (a,b),R in zip(edges,Rs):
        E=np.zeros((4,4)); E[0,0]=1; E[1:,1:]=-R; args+=[E,[a,b]]
    return np.einsum(*args,[],optimize='greedy')
def nets(n):
    L=list(rng.permutation(3*n)); return [(int(L[2*i]),int(L[2*i+1])) for i in range(3*n//2)]
def worst(n,eps,tries,steps):
    m=9
    for _ in range(tries):
        e=nets(n); R=[rot() for _ in e]; f=value(n,e,R,eps)
        for s in range(steps):
            k=rng.integers(len(e)); old=R[k]; h=0.6*0.985**s
            a=unit()*h*rng.random(); K=np.array([[0,-a[2],a[1]],[a[2],0,-a[0]],[-a[1],a[0],0]]); 
            th=np.linalg.norm(a)+1e-12; R[k]=(np.eye(3)+np.sin(th)/th*K+(1-np.cos(th))/th**2*K @ K) @ old
            g=value(n,e,R,eps)
            if g<f: f=g
            else: R[k]=old
        m=min(m,f)
    return m
p=1/343
for eps in (p*p/50,0.005,0.02,0.05):
    print(f'eps {eps:.2g}: excess {(1-eps)/(1-2*eps)-1:.2g}; least weight found, 2 triples {worst(2,eps,25,250):.4f}, 4 triples {worst(4,eps,8,250):.5f}')
