# Which contacts of continuous strength can two 'ball' bodies have?   Body: arrow in d dimensions, chance (1+a.n)/2.  Two bodies: joint tables only.
# A contact starts as s -> s + t A s + t^2/2 A^2 s + ...  on tables s (a (d+1)x(d+1) array).  A chance that is 0 must stay >= 0 to first and second order.
import numpy as np
rng=np.random.default_rng(7)
def unit(n,d): v=rng.normal(size=(n,d)); return v/np.linalg.norm(v,axis=1,keepdims=True)
def zero(n,d):   # pairs (start a,b) with a look (a',b') of chance 0: a'=-a or b'=-b
    a,b,c,e=unit(n,d),unit(n,d),unit(n,d),unit(n,d); m=rng.random(n)<.5
    a2=np.where(m[:,None],-a,c); b2=np.where(m[:,None],e,-b); o=np.ones((n,1))
    k=lambda x,y:np.einsum('ni,nj->nij',np.hstack([o,x]),np.hstack([o,y])).reshape(n,-1)
    return k(a,b),k(a2,b2)
def first(d):
    D=(d+1)**2; n=int(1.3*D*D)+50; G=np.zeros((D*D,D*D))
    for _ in range(0,n,2000): s,e=zero(2000,d); R=np.einsum('ni,nj->nij',e,s).reshape(2000,-1); G+=R.T @ R
    for j in range(D): G[j,j]+=2000.                        # total chance stays 1: first row of A is 0
    w,v=np.linalg.eigh(G); k=int((w<1e-6*w[-1]).sum()); return v[:,:k].T.reshape(k,D,D)
def split(B,d):  # remove turns of each body alone
    loc=[]
    for i in range(1,d+1):
        for j in range(1,i):
            L=np.zeros((d+1,d+1)); L[i,j]=1; L[j,i]=-1
            loc+=[np.kron(L,np.eye(d+1)),np.kron(np.eye(d+1),L)]
    Q,_=np.linalg.qr(np.array([x.ravel() for x in loc]).T); C=B.reshape(len(B),-1); assert np.allclose(C.T @ (C @ Q),Q,atol=1e-5)
    u,sv,vt=np.linalg.svd(C-(C @ Q) @ Q.T,full_matrices=False); r=int((sv>1e-5).sum()); return len(loc),vt[:r].reshape(r,*B.shape[1:]),Q
def cond(A,a,b,c,grad=False):
    """start (a,b), look (-a + small, c) whose chance is 0.  The look may be tilted by t*eta; the best tilt gives  q*f - |g|^2 >= 0  with
    q = <e|A^2|s>, f = 1 + b.c, g = <(0,.)c|A|s> at right angles to a.  Needed for every a, b, c (and with the bodies exchanged)."""
    n,d=a.shape; o=np.ones((n,1)); h=lambda x:np.hstack([o,x]); S=np.einsum('ni,nj->nij',h(a),h(b)).reshape(n,-1); E=np.einsum('ni,nj->nij',h(-a),h(c)).reshape(n,-1)
    As=S @ A.T; eA=E @ A; q=(eA*As).sum(1); f=1+(b*c).sum(1); R=As.reshape(n,d+1,d+1); g=np.einsum('nij,nj->ni',R[:,1:],h(c)); g=g-(g*a).sum(1)[:,None]*a
    v=q*f-(g*g).sum(1)
    if not grad: return v,q*f
    w=np.minimum(v,0); G=np.einsum('n,ni,nj->ij',w*f,E,As)+np.einsum('n,ni,nj->ij',w*f,eA,S)
    K=np.einsum('ni,nj->nij',np.hstack([0*o,g]),h(c)).reshape(n,-1); return v,2*(G-2*np.einsum('n,ni,nj->ij',w,K,S))/n
def swap(A,d): D=d+1; return A.reshape(D,D,D,D).transpose(1,0,3,2).reshape(D*D,D*D)
def loss(A,d,n): 
    t=0
    for X in (A,swap(A,d)): v,r=cond(X,unit(n,d),unit(n,d),unit(n,d)); t+=(np.minimum(v,0)**2).mean()/(r**2).mean()
    return (t/2)**.5
def best(B,Q,d,tries,steps):   # A = linking part (size 1) + turns; smallest violation found
    D=B.shape[1]; M=np.concatenate([B,Q.T.reshape(-1,D,D)]); r=len(B); out=9
    for _ in range(tries):
        x=rng.normal(size=len(M))*.3; x[:r]/=np.linalg.norm(x[:r]); m1=0*x; m2=0*x
        for t in range(steps):
            A=np.tensordot(x,M,1); g=cond(A,unit(400,d),unit(400,d),unit(400,d),True)[1]+swap(cond(swap(A,d),unit(400,d),unit(400,d),unit(400,d),True)[1],d)
            gx=np.tensordot(M,g,2); m1=.9*m1+.1*gx; m2=.99*m2+.01*gx**2; x=x-.04*(1-t/steps)*m1/(np.sqrt(m2)+1e-15); x[:r]/=np.linalg.norm(x[:r])
        val=loss(np.tensordot(x,M,1),d,20000)
        if val<out: out,keep=val,x
    return out,np.tensordot(keep,M,1)
def finite(A,d,t=1.,n=40000):   # smallest chance after the contact has lasted t, product starts and product looks
    w,V=np.linalg.eig(A); U=(V @ np.diag(np.exp(t*w)) @ np.linalg.inv(V)).real; o=np.ones((n,1)); k=lambda x,y:np.einsum('ni,nj->nij',np.hstack([o,x]),np.hstack([o,y])).reshape(n,-1)
    a,b=unit(n,d),unit(n,d); R=(k(a,b) @ U.T).reshape(n,d+1,d+1); y=unit(n,d)
    for _ in range(30):      # best look: alternate
        x=-(R[:,1:,0]+np.einsum('nij,nj->ni',R[:,1:,1:],y)); x/=np.linalg.norm(x,axis=1,keepdims=True); y=-(R[:,0,1:]+np.einsum('nij,ni->nj',R[:,1:,1:],x)); y/=np.linalg.norm(y,axis=1,keepdims=True)
    return float(((k(x,y))*R.reshape(n,-1)).sum(1).min()/4)
import sys
if __name__=="__main__":
  # control: the quantum contact ZZ and its mirror image, d = 3
  d=3; L=np.zeros((4,4)); L[1,2],L[2,1]=-1,1; S=np.zeros((4,4)); S[0,3]=S[3,0]=1
  if "3" in sys.argv:
   for al,be,nm in ((1,1,"L x S + S x L (quantum)"),(1,-1,"L x S - S x L (quantum, one body mirrored)"),(1,0,"L x S alone: reading without reaction"),(1,.5,"L x S + 1/2 S x L")):
     A=al*np.kron(L,S)+be*np.kron(S,L); print(f"control d=3, {nm}: violation {loss(A,3,20000):.4f}; smallest chance after t=10: {finite(A,3,10.):.4f}")
  for d in map(int,sys.argv[1:]):
    B=first(d); l,E,Q=split(B,d); big=d>3; v,A=best(E,Q,d,{4:3}.get(d,2) if big else 6,{4:1200}.get(d,500) if big else 500)
    print(f"d={d}: first order allows {len(B)} directions; {l} turn one body, {len(E)} link (L x S, S x L, L x L: {d*d*(d-1)+(d*(d-1)//2)**2}). Least violation found at second order {v:.4f}; smallest chance after t=10: {finite(A,d,10.):.4f}, t=20: {finite(A,d,20.):.4f}",flush=True)
    if d==3:   # what are the contacts found?  C: part L_i x S_j, D: part S_i x L_j, R: part L_i x L_j
        Ls=[]; Ss=[]
        for i in range(3):
            j,k=(i+1)%3+1,(i+2)%3+1; X=np.zeros((4,4)); X[k,j],X[j,k]=1,-1; Ls.append(X); Y=np.zeros((4,4)); Y[0,i+1]=Y[i+1,0]=1; Ss.append(Y)
        for r in range(6):
            v,A=best(E,Q,3,1,500); pr=lambda P,R:np.array([[np.sum(A*np.kron(p,q))/np.sum(np.kron(p,q)**2) for q in R] for p in P])
            C,D,R=pr(Ls,Ss),pr(Ss,Ls),pr(Ls,Ls); n=np.linalg.norm
            print(f"   blind search {r+1}: violation {v:.4f}; |L x S| {n(C):.3f}, |S x L| {n(D):.3f}, |L x L| {n(R):.3f}; same hand: {n(C-D)/n(C):.3f}, mirrored: {n(C+D)/n(C):.3f}")
