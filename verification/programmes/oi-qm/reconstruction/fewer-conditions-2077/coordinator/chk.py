# world without free turns: d=1+2m; cell vector (z, x) with x in R^{2m}, J complex structure on R^{2m}
# gate g: z1->z1, z2->z2, zz->zz, x1 -> x1 z2, x2 -> z1 x2, x1 z2 -> x1, z1 x2 -> x2, x1 x2 -> (Jx)(Ju)
import numpy as np, itertools
from fractions import Fraction as F
import random
def world(m):
    d=1+2*m; N=1+d
    J=np.zeros((2*m,2*m),int)
    for i in range(m): J[2*i+1,2*i]=1; J[2*i,2*i+1]=-1
    G=np.zeros((N*N,N*N),int); idx=lambda i,j:i*N+j      # 0 = unit, 1 = z, 2.. = x
    for i in range(N):
        for j in range(N):
            xi,xj=i>=2,j>=2
            if not xi and not xj: G[idx(i,j),idx(i,j)]=1
            elif xi and not xj: G[idx(i,1-j),idx(i,j)]=1
            elif not xi and xj: G[idx(1-i,j),idx(i,j)]=1
            else:
                for k in range(2*m):
                    for l in range(2*m):
                        G[idx(2+k,2+l),idx(i,j)]=J[k,i-2]*J[l,j-2]
    return d,N,G,J
def ratunit(n):   # rational unit vector (stereographic)
    t=[F(random.randint(-5,5),random.randint(1,4)) for _ in range(n-1)]; s=sum(x*x for x in t)
    v=[2*x/(1+s) for x in t]+[(1-s)/(1+s)]; random.shuffle(v); return v
random.seed(1)
for m in (1,2,3):
    d,N,G,J=world(m); assert (G@G==np.eye(N*N,dtype=int)).all()
    lo=1
    for _ in range(1500):
        a,b,p,q=[[F(1)]+ratunit(d) for _ in range(4)]
        s=[x*y for x in a for y in b]; r=[x*y for x in p for y in q]
        gs=[sum(int(G[i,j])*s[j] for j in np.nonzero(G[i])[0]) for i in range(N*N)]
        v=sum(x*y for x,y in zip(r,gs))/4; assert v>=0; lo=min(lo,v)
    # Bell state: a=x-direction, b=x-direction; correlation matrix of g(a x b)
    a=np.zeros(N,int);a[0]=1;a[2]=1; s=np.kron(a,a); M=(G@s).reshape(N,N)
    T=M[1:,1:]; ev=sorted(np.linalg.eigvalsh((T.T@T).astype(float)))[::-1][:2]
    # a full turn mixing z and one x axis, conjugated: does positivity fail when all turns are allowed? (d=5,7)
    best=0
    R=np.eye(N); R[1,1]=0;R[2,2]=0;R[1,2]=1;R[2,1]=-1        # quarter turn z->-x
    Q=np.eye(N); 
    if m>1: Q[2,2]=0;Q[4,4]=0;Q[2,4]=-1;Q[4,2]=1              # quarter turn x1->x3 (does not commute with J)
    gens=[np.kron(R,np.eye(N)),np.kron(np.eye(N),R),np.kron(Q,np.eye(N)),np.kron(np.eye(N),Q),G]
    rng=np.random.default_rng(0)
    def mins(vec):
        M=vec.reshape(N,N); A=M[1:,0];B=M[0,1:];T=M[1:,1:]; mn=9
        for _ in range(6):
            q=rng.normal(size=d); q/=np.linalg.norm(q)
            for _ in range(12):
                p=-(A+T@q); p/=max(np.linalg.norm(p),1e-12); q=-(B+T.T@p); q/=max(np.linalg.norm(q),1e-12)
            mn=min(mn,(1+A@p+B@q+p@T@q)/4)
        return mn
    for trial in range(150):
        v=np.kron(a,a).astype(float)
        for _ in range(8): v=gens[rng.integers(len(gens))]@v
        best=min(best,mins(v))
    print(f"d={d}: g*g=1; 1500 exact random probabilities all >=0 (smallest {float(lo):.2e}); Bell state: two largest squared singular values {ev}, CHSH={2*np.sqrt(sum(ev)):.4f}; with turns that mix z and x or break J: lowest probability {best:.4f}")
