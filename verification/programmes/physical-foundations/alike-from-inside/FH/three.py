"""FH 2: 'three in one', part of ordinary quantum theory: a body = three equal small bodies aligned with the arrow a; question n = product of their three answers. Profile (a.n)^3."""
import numpy as np
from lp import nnls
X=np.array([[0,1],[1,0]],complex); Y=np.array([[0,-1j],[1j,0]]); Z=np.diag([1,-1]).astype(complex); I=np.eye(2)
k3=lambda A:np.kron(np.kron(A,A),A); s=lambda n:n[0]*X+n[1]*Y+n[2]*Z; Q=lambda n:k3(s(n)); st=lambda n:k3((I+s(n))/2)
e=np.eye(3); rng=np.random.default_rng(3); U=lambda:(lambda v:v/np.linalg.norm(v))(rng.normal(size=3)); z=np.allclose
a,n=U(),U(); print("average of question n on arrow a is (a.n)^3:",z(np.trace(st(a) @ Q(n)).real,(a @ n)**3),"; questions at right angles exclude each other (anticommute):",z(Q(e[0]) @ Q(e[2]),-Q(e[2]) @ Q(e[0])))
K=[np.kron(Q(v),Q(v)) for v in e]; print("full comparison: XX·YY·ZZ = -1:",z(K[0] @ K[1] @ K[2],-np.eye(64)),"; the three fit:",z(K[0] @ K[1],K[1] @ K[0]),"; the same in letters of one body turned about Z by any angle:",end=' ')
t=.7; m=np.array([np.cos(t),np.sin(t),0]); mp=np.array([-np.sin(t),np.cos(t),0]); L=[np.kron(Q(m),Q(e[0])),np.kron(Q(mp),Q(e[1])),K[2]]; print(z(L[0] @ L[1] @ L[2],-np.eye(64)))
sph=np.array([v for v in rng.normal(size=(2500,3))]+list(e)+list(-e)); sph/=np.linalg.norm(sph,axis=1,keepdims=True); look=rng.normal(size=(60,3)); look/=np.linalg.norm(look,axis=1,keepdims=True)
for phi in (.3,.8):
    b=np.array([np.cos(phi),np.sin(phi),0]); r=np.kron(st(e[0]),st(b)); P=(np.eye(64)+K[2])/2; r=2*P @ r @ P; H=Q(e[2]); out=0    # Q_Z acts as the half turn about Z
    for sg in (1,-1):
        R=np.kron(np.eye(8),(np.eye(8)+sg*Q(e[0]))/2); w=(R @ r @ R).reshape(8,8,8,8).trace(axis1=1,axis2=3); out=out+(w if sg>0 else H @ w @ H)
    av=np.array([np.trace(out @ Q(v)).real for v in look]); pred=look[:,0]**3*np.cos(phi)**3+look[:,1]**3*np.sin(phi)**3
    eq=[abs(np.trace(out @ Q(np.array([np.cos(p),np.sin(p),0]))).real-(np.cos(p)*np.cos(phi))**3-(np.sin(p)*np.sin(phi))**3) for p in np.linspace(0,3,9)]
    M=(look @ sph.T)**3; x=nnls(np.vstack([M,30*np.ones(len(sph))]),np.r_[av,30]); print(f"after ZZ with a helper at {phi}: trace {np.trace(out).real:.3f}; rule in the plane kept to {max(eq):.1e}; in all directions a spread of arrows along X, Y shows it to {abs(av-pred).max():.3f}; best spread of any arrows: rms miss {np.sqrt(np.mean((M @ x/x.sum()-av)**2)):.4f}")
seq=lambda r,m,n:sum(x*y*np.trace((np.eye(8)+y*Q(n))/2 @ (np.eye(8)+x*Q(m))/2 @ r @ (np.eye(8)+x*Q(m))/2).real for x in (1,-1) for y in (1,-1))
mm=(e[0]+e[1])/2**.5
for nm,v in (("X",e[0]),("Z",e[2])): r=(st(v)+st(-v))/2; print(f"even mixture along {nm}: single answers fair:",z([np.trace(r @ Q(U())).real for _ in range(5)],0),f"; X read gently, then a question at 45 degrees: average product {seq(r,e[0],mm):.4f}")
