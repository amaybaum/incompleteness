import numpy as np
def expm(A):
    A=A/1024;S=np.eye(len(A));T_=S
    for k in range(1,25): T_=T_ @ A/k;S=S+T_
    for _ in range(10): S=S @ S
    return S
rng=np.random.default_rng(0); eta=np.diag([-1.,1.])
# --- item 3: sliding places on a ring (closed with a fixed spatial period), 1+1 flat
def setup(n):
    X=np.zeros((n,2)); X[:,1]=np.arange(n)+.15*rng.normal(size=n); X[:,0]=.12*rng.normal(size=n); return X
def chord(X):
    n=len(X); D=np.roll(X,-1,0)-np.roll(X,1,0); D[0,1]+=n; D[-1,1]+=n; return D
def frame(X):
    D=chord(X); L=np.sqrt(-D[:,0]**2+D[:,1]**2); t=D/L[:,None]; return L,t,t[:,::-1].copy()   # n=(t1,t0): n.n=-1
def V(N,X): return N[:,None]*frame(X)[2]
def br(N,M,X,h=1e-5):
    d=lambda A,B:(V(A,X+h*V(B,X))-V(A,X-h*V(B,X)))/(2*h)
    return d(M,N)-d(N,M)
for n in (11,12):
    X=setup(n);N,M=rng.normal(size=(2,n)); B=br(N,M,X); L,t,nn=frame(X)
    print(n,"bracket: along slice %.3f, normal part %.1e"%(abs(np.einsum('ia,ab,ib->i',B,eta,t)).max(),abs(np.einsum('ia,ab,ib->i',B,eta,nn)).max()),end='; ')
    I=np.eye(n); C=[]
    for j in range(n):
        for k in range(j): C.append(np.einsum('ia,ab,ib->i',br(I[j],I[k],X),eta,t))
    print("independent momentum conditions from all brackets:",np.linalg.matrix_rank(np.array(C),tol=1e-6),"of",n)
# alternating states p_j=(-1)^j lam*chord_j on the even ring: preserved?
n=12;X=setup(n);sg=(-1.)**np.arange(n);lam=.7
def H(X,p,N): return np.sum(N*np.einsum('ia,ab,ib->i',p,eta,frame(X)[2]))
N=1+.3*rng.normal(size=n)
def rhs(Y):
    X,p=Y; Xd=V(N,X); g=np.zeros_like(X); h=1e-6
    for i in range(n):
        for a in (0,1):
            E=np.zeros_like(X);E[i,a]=h; g[i,a]=(H(X+E,p,N)-H(X-E,p,N))/(2*h)
    return np.array([Xd,-g @ eta])
Y=np.array([X,sg[:,None]*lam*chord(X)]);dt=.02
for _ in range(25):
    k1=rhs(Y);k2=rhs(Y+dt/2*k1);k3=rhs(Y+dt/2*k2);k4=rhs(Y+dt*k3);Y=Y+dt/6*(k1+2*k2+2*k3+k4)
print("alternating state after t=0.5: deviation %.1e (moved %.2f), max|h| %.1e"%(abs(Y[1]-sg[:,None]*lam*chord(Y[0])).max(),abs(Y[0]-X).max(),abs(np.einsum('ia,ab,ib->i',Y[1],eta,frame(Y[0])[2])).max()))
# --- item 2: corner wave, two copies: canonical generator, sign of its energy
T=np.array([[-2.,-1],[1,0]]); J=np.array([[0,1.],[-1,0]])   # (y,p)->(-2y-p,y); Omega=J
Nn=-T-np.eye(2); assert np.allclose(Nn @ Nn,0)      # T=-(1+Nn)
R=np.array([[0,-1.],[1,0]]); Xg=np.pi*np.kron(R,np.eye(2))+np.kron(np.eye(2),Nn)
Om=np.kron(np.eye(2),J); print("exp X=T+T:",np.allclose(expm(Xg),np.kron(np.eye(2),T)),"canonical:",np.allclose(Xg.T @ Om+Om @ Xg,0))
Hm=-Om @ Xg; print("energy eigenvalues",np.round(np.linalg.eigvalsh((Hm+Hm.T)/2),3))
for nm,TT in (("constant",np.array([[2.,-1],[1,0]])),("corner",T)):
    X2=TT @ TT-np.eye(2); assert np.allclose(X2 @ X2,0); print("two ticks,",nm,"energy eigenvalues",np.round(np.linalg.eigvalsh(-J @ X2),3))
