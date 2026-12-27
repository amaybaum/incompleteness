import numpy as np
rng=np.random.default_rng(1)
s=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1.+0j,-1])]; I=np.eye(2)
G=[np.kron(s[0],s[0]),np.kron(s[0],s[1]),np.kron(s[0],s[2]),np.kron(s[1],I)]   # own choice of matrices
print("anticommute:",max(np.abs(G[i]@G[j]+G[j]@G[i]-2*(i==j)*np.eye(4)).max() for i in range(4) for j in range(4)))
v=lambda t:np.array([3**.5/2*np.cos(t),3**.5/2*np.sin(t),.5*np.cos(3*t),.5*np.sin(3*t)])
X=lambda t:sum(a*g for a,g in zip(v(t),G)); H=.5j*(G[0]@G[1]+3*G[2]@G[3])
def ex(t): w,u=np.linalg.eigh(H); return (u*np.exp(1j*t*w))@u.conj().T
print("H hermitian",np.allclose(H,H.conj().T)," one fixed H turns X_0 into X_t:",min(max(np.abs(ex(q*t)@X(0)@ex(-q*t)-X(t)).max() for t in np.linspace(0,7,30)) for q in(1,-1)))
m=0;pts=[]
for _ in range(4000):
    p=rng.normal(size=4)+1j*rng.normal(size=4); p/=np.linalg.norm(p); r=np.array([(p.conj()@g@p).real for g in G]); m=max(m,np.linalg.norm(r))
print("reduced states stay in the unit 4-ball, max length",round(m,4)); t=np.linspace(0,2*np.pi,20001)
print("surface state (0,0,1,0): max |x_t|",np.abs(np.array([v(a)[2] for a in t])).max()," uniqueness: v(t).v(0)=1 only at t=0 mod 2pi:",sum(np.array([v(a)@v(0) for a in t[1:-1]])>1-1e-9))
# bicone
bad=0
for _ in range(2000):
    z=rng.uniform(-1,1); r=1-abs(z); bad+=abs(max(abs(r*np.cos(a)+z) for a in(0,np.pi))-1)>1e-12
print("bicone surface states without certain x_t:",bad)
print("qubit, one clock about y: state (0,1,0) extreme, x_t mean 0 for all t -> C2 fails")
