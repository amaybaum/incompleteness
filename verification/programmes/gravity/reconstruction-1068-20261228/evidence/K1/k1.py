import numpy as np, itertools
pi=np.pi
# --- A. E2: Jordan block of the cubic wave law at k=0 : powers grow, spectral radius 1
U=np.array([[2.,-1.],[1.,0.]]); print('A |U(0)^t| t=1,10,100',[round(np.linalg.norm(np.linalg.matrix_power(U,t),2),2) for t in (1,10,100)],'eig',np.linalg.eigvals(U))
# --- B. fake reach: U=[[0,W^2],[1,0]], W = 2D two-component unitary walk; lam^2=eig(W^2)
s=[np.eye(2),np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
def W(kx,ky): # split step, unitary, reach: hull of (+-1,+-1)
    Sx=lambda k:np.diag([np.exp(-1j*k),np.exp(1j*k)]); H=np.array([[1,1],[1,-1]])/2**.5
    return Sx(kx)@H@Sx(ky)@H
def Ublk(kx,ky): Z=np.zeros((2,2)); return np.block([[Z,W(kx,ky)@W(kx,ky)],[np.eye(2),Z]])
for th in (0,pi/8,pi/4):
    n=np.array([np.cos(th),np.sin(th)]); out=[]
    e=1e-5; kap=60.
    w=np.angle(np.linalg.eigvals(W(*(e*n)))); g=np.linalg.eigvals(Ublk(*(1j*kap*n)))
    # group speed max along the line for U
    m=0
    for z in np.linspace(.01,3,1500):
        a=np.sort(np.angle(np.linalg.eigvals(W(*(z*n))))); b=np.sort(np.angle(np.linalg.eigvals(W(*((z+1e-6)*n))))); m=max(m,min(abs(b-a).max()/1e-6,9))
    R1=max(np.array(r)@n for r in itertools.product((-2,0,2),repeat=2))
    print('B th %.3f long-wave speed %.5f max group %.5f per-tick block reach %.5f true reach %.5f'%(th,abs(w).max()/e,m,R1,np.log(abs(g).max())/kap))
# --- C. damped branch touching the circle: biased lazy walk with matrices; control: unstable law must break it
rng=np.random.default_rng(5); bad=0;worst=9;ctrl=0;cnt=0
for trial in range(4000):
    K=2; A=[rng.dirichlet(np.ones(2*3),size=2).reshape(2,3,2).transpose(1,0,2)]; A=A[0] # A[r][i,j], row-stochastic total: rad<=1, eigenvalue 1 at k=0
    B=lambda z:sum(A[j]*np.exp(-1j*z*(j-1)) for j in range(3))
    e=1e-4; l=lambda z:(lambda v:v[np.argmin(abs(v-1))])(np.linalg.eigvals(B(z)))
    v=-(np.angle(l(e))-np.angle(l(-e)))/(2*e); worst=min(worst,1-abs(v)); cnt+=1; bad+=abs(v)>1
    s2=rng.uniform(1.01,4); ctrl+= (np.sqrt(s2)>1)  # x'+x''=2(1-s2(1-cos k)) unstable, speed sqrt(s2) > reach 1
print('C damped matrix laws',cnt,'broken',bad,'min margin %.4f'%worst,'| control: unstable laws with speed>reach',ctrl)
# --- D. Gaussian field by dense determinant of a finite slab chain (different method), integrate transverse modes
def eta(m,nrm,N,L=60):
    q=(np.arange(N)+.5)/N; k=2*pi*(q-np.sin(2*pi*q)/(2*pi)); w=(1-np.cos(2*pi*q))/N; tot=0
    for i in range(N):
        kk,qq=k[i],k
        if nrm==1:a=6+m*m-2*np.cos(kk)-2*np.cos(qq);t=np.ones(N);d=1
        if nrm==2:a=6+m*m-2*np.cos(kk)+0*qq;t=abs(1+np.exp(1j*qq));d=2**-.5
        if nrm==3:a=6+m*m+0*qq;t=abs(1+np.exp(1j*kk)+np.exp(1j*qq));d=3**-.5
        # entropy of halves by recursion: Schur complements from each end; precision tri-diagonal
        f=a.copy()
        for _ in range(4000 if m==0 else 400):
            f2=a-t*t/f
            if np.max(abs(f2-f))<1e-13: f=f2;break
            f=f2
        # marginal var of end sites: I=1/2 ln[ var(x0)var(x1)/det cov2 ]; precision 2x2 [[f,-t],[-t,f]]
        tot+=d*w[i]*(w*(-.5)*np.log(np.maximum(1-(t/f)**2,1e-300))).sum()
    return tot
for m in (1.,.1):
    x=[eta(m,j,240) for j in (1,2,3)]; print('D field m',m,x,x[1]/x[0],x[2]/x[0])
