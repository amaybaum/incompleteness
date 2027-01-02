# q=4, d=1: the staggered conserved quantity found by b1.py; explicit form; then exhaustive check on a ring. Also modular-energy shell counts.
import numpy as np, itertools
q=4;G=lambda s:(s+1)//3;L=6
def F(p,y): return y,(G(np.roll(y,1,-1)+np.roll(y,-1,-1))-p)%q
rng=np.random.default_rng(0)
U=q**4;sg=(-1.)**np.arange(8)
def cnt(p,y,sg):
    s=p*q+y;i=s*16+np.roll(s,-1,1);M=np.zeros((len(p),U))
    for j in range(p.shape[1]): np.add.at(M,(np.arange(len(p)),i[:,j]),sg[j])
    return M
a,c=rng.integers(0,q,(2,700,8));M=cnt(*F(a,c),sg)-cnt(a,c,sg)
u,s,v=np.linalg.svd(M,full_matrices=False);print("null dim",int((s<1e-8).sum()))
N=v[s<1e-8]
# remove trivial g(shift)+g
T=[]
for k in range(16):
    t=np.zeros((16,16));t[k,:]+=1;t[:,k]+=1;T.append(t.ravel())
Q,_=np.linalg.qr(np.array(T).T);X=N-(N@Q)@Q.T;w=np.linalg.svd(X)[2][0].reshape(16,16)
w=w/np.abs(w).max();np.set_printoptions(linewidth=170,precision=3,suppress=True)
print("rank of pair part",np.linalg.matrix_rank(w,1e-6))
D=lambda t:t.reshape(4,4,4,4) # p0,y0,p1,y1
d=D(w)
for nm,ax in (("p0y1",(1,2)),("y0p1",(0,3)),("p0p1",(1,3)),("y0y1",(0,2)),("p0y0",(2,3))): print(nm,"mean over the rest:\n",d.mean(ax))
# shells of the linear rule's modular energy, p=5, d=1 ring of 4: E=p^2+y^2-p*Sy
P=5;st=np.array(list(itertools.product(range(P),repeat=6)));p3,y3=st[:,:3],st[:,3:]
E=((p3**2+y3**2).sum(1)-(p3*(np.roll(y3,1,1)+np.roll(y3,-1,1))).sum(1))%P
print("modular shells p=5, ring 3:",np.bincount(E))
