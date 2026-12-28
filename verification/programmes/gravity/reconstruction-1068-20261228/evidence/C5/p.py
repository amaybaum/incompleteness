import numpy as np, itertools
rng=np.random.default_rng(5)
sx=np.array([[0,1],[1,0]],complex);sy=np.array([[0,-1j],[1j,0]]);sz=np.diag([1.+0j,-1]);S=(sx,sy,sz);I=np.eye(2)
def A(k):
    r=np.broadcast_to(I,k.shape[:-1]+(2,2)).astype(complex)
    for j in range(3): r=r@(np.cos(k[...,j])[...,None,None]*I-1j*np.sin(k[...,j])[...,None,None]*S[j])
    return r
def ex(H,a):
    w,v=np.linalg.eigh(H); return (v*np.exp(1j*a*w))@v.conj().T
O=np.array(list(itertools.product((1,-1),repeat=3)))
neg=[int(np.where((O==-s).all(1))[0][0]) for s in O]
def kron(a,b): return np.einsum('...ij,kl->...ikjl',a,b).reshape(a.shape[:-2]+(a.shape[-2]*b.shape[0],)*2)
H3=np.array([[0,1,1],[1,0,0],[1,0,0]],complex)
def W1(k,e,th):
    m=np.kron(ex(H3,-e/2),I);D=np.zeros(k.shape[:-1]+(6,6),complex);D[...,:2,:2]=A(k)
    for j,p in((2,th),(3,th),(4,-th),(5,-th)):D[...,j,j]=np.exp(1j*p)
    return m@D@m
X=np.zeros((17,17));X[0,1:]=X[1:,0]=1/8**.5
def W2(k,e):
    m=np.kron(ex(X,-e/2),I);D=np.zeros(k.shape[:-1]+(17,17),complex)
    for a in range(8):
        f=np.exp(-1j*(k@O[a])); D[...,1+neg[a],1+a]=1j*f; D[...,9+neg[a],9+a]=-1j*f
    D=kron(D,I); D[...,:2,:2]=A(k); return m@D@m
def W3(k,d):  # on (psi(k), conj psi(-k))
    def bl(a,b):
        return np.concatenate([np.concatenate([a,0*a],-1),np.concatenate([0*b,b],-1)],-2)
    AA=bl(A(k),A(-k).conj()); M=lambda d:np.block([[np.cos(d)*I,np.sin(d)*sy],[np.sin(d)*sy.conj(),np.cos(d)*I]])
    return M(d)@AA@M(-d)@AA
fr=lambda M:np.sort(abs(np.angle(np.linalg.eigvals(M))),-1)
e,th=.3,1.2;q=1e-4
for n in((1,0,0),(1,1,1),(1,-2,.5)):
    n=np.array(n)/np.linalg.norm(n)
    print("dir",np.round(n,2),"P1",np.round(fr(W1(q*n,e,th))[:3]/q,5)[:2],"pred %.5f"%(1/(1+np.tan(e/2**.5)**2/np.sin(th/2)**2)),
      "P2",np.round(fr(W2(q*n,e))[:2]/q,5),"pred %.5f"%(1/(1+2*np.tan(e/2**.5)**2)),"P3",np.round(fr(W3(q*n,.7))/q,5),"pred %.5f"%(2*np.cos(.7)))
P=np.pi
pts=np.array([(0,0,0),(P,P,0),(P,0,P),(0,P,P),(P/2,P/2,-P/2),(P/2,-P/2,P/2),(-P/2,P/2,P/2),(-P/2,-P/2,-P/2),(P,0,0),(P/2,P/2,P/2)])
a,b,c=fr(A(pts)),fr(W1(pts,e,th)),fr(W2(pts,e))
for i in range(len(pts)): print(np.round(pts[i]/P,2),"A",np.round(a[i],6),"P1 three lowest",np.round(b[i][:3],6),"P2",np.round(c[i][:3],6))
g=2*P*np.arange(16)/16+.01; K=np.stack(np.meshgrid(g,g,g,indexing='ij'),-1).reshape(-1,3)
print("grid: smallest THIRD frequency P1 %.4f (partner floor)"%fr(W1(K,e,th))[:,2].min(),"P2 %.4f"%fr(W2(K,e))[:,2].min(),"| W2 unitary",abs(W2(K[:5],e)@W2(K[:5],e).conj().swapaxes(-1,-2)-np.eye(34)).max())
# never waits: average of W2 over k (zero step) and total
g=2*P*np.arange(8)/8; K=np.stack(np.meshgrid(g,g,g,indexing='ij'),-1).reshape(-1,3); print("P2 zero-step coefficient",abs(W2(K,e).mean(0)).max())
w=np.linalg.eigvals(W3(np.zeros(3),.7)); print("P3 at k=0",np.round(w,12))
