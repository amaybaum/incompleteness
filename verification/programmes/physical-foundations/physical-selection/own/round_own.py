"""Own check of E1, Theorems 2 and 5.
T2: value of a box world seen through Gaussian weights: (pi/2) E|g.Mh|, M=p(q+q')+p'(q-q'). Quadrature, random settings, and one direct finite world.
T5: pairs of regular polygons; largest and smallest pair body; ratio of outer to inner ellipsoid, minimised over all ellipsoids invariant under the local turns."""
import numpy as np, itertools as I
g=np.random.default_rng(5); x,w=np.polynomial.hermite_e.hermegauss(80); w=w/w.sum()
def S(p,p2,q,q2):
    M=np.outer(p,q+q2)+np.outer(p2,q-q2); s=np.linalg.svd(M,compute_uv=0); assert abs((s**2).sum()-4)<1e-9
    return np.pi/2*np.sqrt(2/np.pi)*(w[:,None]*w[None]*np.sqrt((s[0]*x[:,None])**2+(s[1]*x[None])**2)).sum()
u=lambda d:(lambda v:v/np.linalg.norm(v))(g.normal(size=d)); r=[S(u(4),u(4),u(4),u(4)) for _ in range(3000)]
e=np.eye(4); best=S(e[0],e[1],(e[0]+e[1])/2**.5,(e[0]-e[1])/2**.5); b2=S(e[0],e[1],e[0],e[1])
N=1500; G=g.normal(size=(N,2)); H=g.normal(size=(N,2)); ws=lambda A,p:A@p/np.abs(A@p).sum()
a=[ws(G,e[k][:2]) for k in(0,1)]; b=[ws(H,e[k][:2]) for k in(0,1)]; F=np.outer(a[0],b[0]+b[1])+np.outer(a[1],b[0]-b[1]); direct=np.abs(F).sum()
print("T2: best",round(best,5),round(b2,5),"pi/sqrt2",round(np.pi/2**.5,5),"largest of 3000 random",round(max(r),5),"direct world",round(direct,4)); ok=abs(max(best,b2)-np.pi/2**.5)<2e-2 and max(r)<np.pi/2**.5+1e-3 and abs(direct-np.pi/2**.5)<.05
def poly(n): t=2*np.pi*np.arange(n)/n; V=np.c_[np.cos(t),np.sin(t)]/np.cos(np.pi/n); c=t+(np.pi/n); return V,-np.c_[np.cos(c),np.sin(c)]   # inner radius 1, faces 1+e.s>=0
def pair(s,t): return np.concatenate([s,t,np.outer(s,t).ravel()])
for n,m in((3,3),(4,4),(5,5),(4,3),(6,4)):
    (VA,EA),(VB,EB)=poly(n),poly(m); lA,lB=1/np.cos(np.pi/n),1/np.cos(np.pi/m)
    X=np.array([pair(s,t) for s in VA for t in VB]); Y=np.array([pair(s,t) for s in EA for t in EB])
    # invariant forms: a on A, a' on B; on A(x)B two scalars b+,b- (R2(x)R2 splits under two turns): the pair space is NOT irreducible
    J=np.array([[0,-1],[1,0]]); K=np.kron(J,J); P=[(np.eye(4)+K)/2,(np.eye(4)-K)/2]
    f=lambda Z:np.array([(Z[0,:2]**2).sum(),(Z[0,2:4]**2).sum(),Z[0,4:]@P[0] @ Z[0,4:],Z[0,4:]@P[1] @ Z[0,4:]]); p,q=f(X),f(Y)
    lam=np.sqrt(p*q).sum()                       # min over positive forms of sqrt(sum p a * sum q/a), by Cauchy-Schwarz, attained
    print("T5",n,m,"necessary ratio",round(lam,4),"claimed (1+A)(1+B)-1",round((1+lA)*(1+lB)-1,4)); ok&=lam>=(1+lA)*(1+lB)-1-1e-9
print("all as expected" if ok else "UNEXPECTED")
