"""Waves of B1: stop the mixing half-way. Helper a=(1,0), energy 1. Exact: b(t)=b/cosh t, C(t)=tanh t a b^T. No strong wave."""
import numpy as np, math
def d(a,b,c): return -c @ b.conj(),-c.T @ a.conj(),np.outer(a,b)
t=math.asinh(1); n=400; h=t/n
names={'X+':[1,1],'X-':[1,-1],'Y+':[1,1j],'Y-':[1,-1j],'Z+':[1,0],'Z-':[0,1]}
for k,v in names.items():
    b0=np.array(v,complex); b0/=np.linalg.norm(b0); y=[np.array([1,0],complex),b0,np.zeros((2,2),complex)]
    for _ in range(n):
        k1=d(*y);k2=d(*[u+h/2*q for u,q in zip(y,k1)]);k3=d(*[u+h/2*q for u,q in zip(y,k2)]);k4=d(*[u+h*q for u,q in zip(y,k3)])
        y=[u+h/6*(p+2*q+2*r+s) for u,p,q,r,s in zip(y,k1,k2,k3,k4)]
    b,c=y[1],y[2][0]; e1,e2=np.vdot(b,b).real,np.vdot(c,c).real
    px=abs(b[0]+b[1])**2/2/e1; pz=abs(c[0])**2/e2
    print(k,'energies of the two parts %.6f %.6f ; part 1 caught for X: chance(+) %.3f ; part 2 caught for Z: chance(+) %.3f'%(e1,e2,px,pz))
