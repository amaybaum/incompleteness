import numpy as np
rng=np.random.default_rng(5)
H=lambda a:a.conj().T
def ru(n): q,r=np.linalg.qr(rng.normal(size=(n,n))+1j*rng.normal(size=(n,n))); return q*(np.diag(r)/abs(np.diag(r)))
def upd(y,z):   # m Y + Y m^+ = 1 ; x' = (Y^-1 - m)(z^+)^-1
    n=len(y); m=y @ H(z); I=np.eye(n)
    Y=np.linalg.solve(np.kron(m,I)+np.kron(I,m.conj()),I.ravel()).reshape(n,n)
    return (np.linalg.inv(Y)-m) @ np.linalg.inv(H(z))
for n in(2,3,6):
    w=[]
    for _ in range(20):
        z=sum(ru(n) for _ in range(6)); y=ru(n); x=upd(y,z); L=(x+y) @ H(z); R=H(z) @ (x+y)
        w.append([abs(H(x) @ x-np.eye(n)).max(),abs(np.trace((x-y) @ H(z)).real),abs(L-H(L)).max(),abs(upd(x,z)-y).max(),abs(R-H(R)).max()])
    print(n,'unitary, energy, left charges, inverse, right charges(control)',np.median(np.array(w),0).round(13))
# vector law on 6x6 matrices of norm 1, box 6^3: calm start with blocks 3,2,1 plus noise
def step(x,y):
    z=sum(np.roll(x,s,a) for a in(0,1,2) for s in(1,-1)); u=z/np.sqrt((abs(z)**2).sum((3,4),keepdims=True))
    return 2*u*(u.conj()*y).sum((3,4),keepdims=True).real-y,x
P=np.linalg.qr(np.array([[1,1,0,0,0,0],[1,-1,0,0,0,0],[0,0,1,1,0,0],[0,0,1,-1,0,0],[0,0,0,0,1,1],[0,0,0,0,1,-1.]]).T)[0]
T=P[:,[1,3,5]];S=P[:,[0,2,4]];one=S.sum(1);one/=np.linalg.norm(one);A=np.outer(one,one);E=S @ S.T-A;TT=T @ T.T
e=np.sqrt(.2675)*TT+np.sqrt(.0675)*E+.25*A; e=e/np.linalg.norm(e)
g=lambda:e+.02*(rng.normal(size=(6,6,6,6,6))+1j*rng.normal(size=(6,6,6,6,6)))/6
nn=lambda x:x/np.sqrt((abs(x)**2).sum((3,4),keepdims=True)); x,y=nn(g()),nn(g())
en=lambda x,y:sum((abs(np.roll(x,s,a)-y)**2).sum() for a in(0,1,2) for s in(1,-1))/2
e0=en(x,y); acc=0
for t in range(150):
    x,y=step(x,y); acc=acc+np.einsum('abcij,abckj->ik',x,x.conj())/216
print('energy drift',en(x,y)-e0,'eigenvalues',np.linalg.eigvalsh(acc/150)[::-1].round(4),'start',np.linalg.eigvalsh(e @ e.T)[::-1].round(4))
