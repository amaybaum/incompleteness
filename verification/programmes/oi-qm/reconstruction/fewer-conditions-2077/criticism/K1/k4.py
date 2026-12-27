import numpy as np
rng=np.random.default_rng(1)
for m in (1,2,3):
    n=m+1; P=np.diag([0]+[1]*m).astype(complex); I=np.eye(n); z=I-2*P
    def x(v):
        M=np.zeros((n,n),complex); M[0,1:]=np.conj(v); M[1:,0]=v; return M
    basis=[I,z]+[x(c*np.eye(m)[a]) for a in range(m) for c in (1,1j)]
    B=np.array([np.kron(a,b).ravel() for a in basis for b in basis]).T
    v,w=[rng.normal(size=m)+1j*rng.normal(size=m) for _ in 'ab']
    g=np.kron(I,I)-2*np.kron(P,P); c=lambda U,A:U@A @ U.conj().T
    s=[np.allclose(c(g,np.kron(x(v),I)),np.kron(x(v),z)),np.allclose(c(g,np.kron(x(v),x(w))),np.kron(x(1j*v),x(1j*w)))]
    th=0.7; U=np.eye(n*n)+(np.exp(1j*th)-1)*np.kron(P,P)
    res=0
    for k in range(B.shape[1]):
        y=c(U,B[:,k].reshape(n*n,n*n)).ravel(); q=np.linalg.lstsq(np.vstack([B.real,B.imag]),np.r_[y.real,y.imag],rcond=None)[0]; res=max(res,np.abs(B@q-y).max())
    u=rng.normal(size=2*m+1);u/=np.linalg.norm(u)
    e=(I+u[0]*z+x(u[1:m+1]+1j*u[m+1:]))/2
    print("d=",1+2*m,"gate rules",s,"continuous contact leaves span, defect %.1e"%res,"sharp reading min/max eigenvalue %.3f %.3f"%tuple(np.linalg.eigvalsh(e)[[0,-1]]))
