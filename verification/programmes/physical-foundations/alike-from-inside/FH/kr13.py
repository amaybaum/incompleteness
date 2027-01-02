"""FH 3: KR's test with harmonics 1 and 3.  Contents: arrow a.  Everybody sees only chances (1+h(a.n))/2, h(c) = (1-w) c + w P3(c).  Joint tables F x F (11 x 11 numbers).
A contact of any strength starts s -> s + tAs + t^2/2 A^2 s, one-to-one (t may be negative).  Chances that are 0 must not become negative: first order exactly (linear algebra), second order by search."""
import numpy as np,sys
rng=np.random.default_rng(5)
def unit(n): v=rng.normal(size=(n,3)); return v/np.linalg.norm(v,axis=1,keepdims=True)
r=np.sqrt
def harm(a):   # T(a).T(b) = P3(a.b)
    x,y,z=a.T; return np.array([z*(5*z*z-3)/2, r(3/8)*x*(5*z*z-1), r(3/8)*y*(5*z*z-1), r(15)/2*z*(x*x-y*y), r(15)*x*y*z, r(5/8)*x*(x*x-3*y*y), r(5/8)*y*(3*x*x-y*y)]).T
def state(a,w): o=np.ones((len(a),1)); return np.hstack([o,a]) if w==0 else np.hstack([o,a,harm(a)])
def look(n,w): S=state(n,w); S[:,0]*=.5; S[:,1:4]*=(1-w)/2; S[:,4:]*=w/2; return S
def dlook(n,g,w,h=1e-5): return (look(n+h*g,w)-look(n-h*g,w))/(2*h)     # along a tangent g
def run(w,steps,tries):
    a=unit(200); assert w==0 or np.allclose(harm(a[:5]) @ harm(a[5:10]).T,(lambda c:(5*c**3-3*c)/2)(a[:5] @ a[5:10].T))
    D=state(a,w).shape[1]; a=unit(3000); G=np.einsum('ni,nj->nij',look(-a,w),state(a,w)).reshape(3000,-1); ev,V=np.linalg.eigh(G.T @ G); N=V[:,ev<1e-9*ev[-1]]  # one-body part: zero chances stay zero
    row=N[:D].T; u,sv,vt=np.linalg.svd(row,full_matrices=True); k=(sv>1e-7).sum(); Wd=N @ u[:,:k]; P1=N @ N.T; PW=Wd @ Wd.T          # part that changes the total
    print(f"w = {w}: {D} numbers per body; directions with no zero chance changed at first order, one body: {N.shape[1]-k}; joint: {(N.shape[1])**2-k*k}, of these acting on one body alone {2*(N.shape[1]-k)}",flush=True)
    Id=np.eye(D).ravel()/r(D); sl=(1-w)/2+w*6/2       # slope of the chance at a sure answer
    tens=lambda A:A.reshape(D,D,D,D).transpose(0,2,1,3).reshape(D*D,D*D); back=lambda B:B.reshape(D,D,D,D).transpose(0,2,1,3).reshape(D*D,D*D)
    def proj(A):
        B=tens(A); B=P1 @ B @ P1-PW @ B @ PW; return back(B)
    def link(A):   # size of the part that is not (something x 1) + (1 x something)
        B=tens(A); c=Id @ B @ Id; B=B-np.outer(Id,Id @ B)-np.outer(B @ Id,Id)+c*np.outer(Id,Id); return np.linalg.norm(B)
    sw=lambda A:A.reshape(D,D,D,D).transpose(1,0,3,2).reshape(D*D,D*D)
    kr=lambda x,y:np.einsum('ni,nj->nij',x,y).reshape(len(x),-1)
    def cond(A,n,grad):
        a,b,c=unit(n),unit(n),unit(n); S=kr(state(a,w),state(b,w)); C=look(c,w); E=kr(look(-a,w),C); As=S @ A.T; eA=E @ A; q=(eA*As).sum(1); f=(state(b,w)*C).sum(1)
        g1=np.cross(a,unit(n)); g1/=np.linalg.norm(g1,axis=1,keepdims=True); g2=np.cross(a,g1); F=[kr(dlook(-a,g,w),C) for g in (g1,g2)]; g=[(x*As).sum(1) for x in F]
        v=q*f*sl-g[0]**2-g[1]**2; 
        if not grad: return v,q*f*sl
        m=np.minimum(v,0); G=np.einsum('n,ni,nj->ij',m*f*sl,E,As)+np.einsum('n,ni,nj->ij',m*f*sl,eA,S)
        for x,y in zip(F,g): G-=2*np.einsum('n,ni,nj->ij',m*y,x,S)
        return v,2*G/n
    def lasts(A,t,n=6000):   # smallest chance after the contact has lasted t: product starts, best product look (random, then improved)
        ew,V=np.linalg.eig(A); U=(V @ np.diag(np.exp(t*ew)) @ np.linalg.inv(V)).real; a,b=unit(n),unit(n); R=(kr(state(a,w),state(b,w)) @ U.T).reshape(n,D,D); grid=unit(300); L=look(grid,w); low=9
        for i in range(0,n,10): low=min(low,np.einsum('pi,ij,qj->pq',L,R[i],L).min())
        return low
    best=9
    for _ in range(tries):
        A=proj(rng.normal(size=(D*D,D*D))); A/=link(A); m1=0*A; m2=0.
        for t in range(steps):
            g=cond(A,300,True)[1]+sw(cond(sw(A),300,True)[1]); g=proj(g); m1=.9*m1+.1*g; m2=.99*m2+.01*(g**2).sum(); A=A-.3*(1-t/steps)**1.0*m1/(r(m2)+1e-15)*.5; A=proj(A); A/=link(A)
        t=0
        for B in (A,sw(A)): v,q=cond(B,4000,False); t+=(np.minimum(v,0)**2).mean()/(q**2).mean()
        best=min(best,r(t/2)); print(f"   search: relative violation at second order {r(t/2):.4f}; smallest chance when the contact lasts t = 1, 3, 10: {lasts(A,1.):.3f}, {lasts(A,3.):.3f}, {lasts(A,10.):.3f}",flush=True)
    return best
if __name__=="__main__": run(float(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]))
