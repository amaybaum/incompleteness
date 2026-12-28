# Theorem 3: cell 1 with four tags al, al', be, be' and a recorder 6 with its own tag; every sign pattern.
import numpy as np, itertools
from functools import reduce
I=np.eye(2);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);Y=1j*X @ Z
k=lambda *a:reduce(np.kron,a)
def tags(n,anti):
    out=[]
    for i in range(n):
        f=[I]*n; f[i]=X
        for j in range(i):
            if anti(j,i): f[j]=Z
        out.append(k(*f))
    return out
ex=lambda H,t: np.cos(t)*np.eye(len(H))+1j*np.sin(t)*H     # H^2=1
bad=0
for aa,ab,bb in itertools.product([0,1],repeat=3):
    kind=[0,0,1,1,1]   # al, al' (into 1); be, be', gamma (out of 1)
    anti=lambda i,j:[aa,ab,bb][kind[i]+kind[j]]
    T=tags(5,anti); T=[np.kron(t,I) for t in T]; D=len(T[0])
    one=lambda m:np.kron(np.eye(32),m)
    al,al2,be,be2,ga=T; Pp=(np.eye(D)-one(Z))/2
    comm=lambda A,B:A @ B-B @ A
    # half turn turns P' into P
    h=ex(one(X)@al,np.pi/2); Pb=h@(Pp @ be)@h.conj().T; s=1 if not ab else -1
    assert np.allclose(Pb, s*(np.eye(D)-Pp)@be)
    if not aa: S=one(X); t1,t2=al,al2
    elif ab:
        C=comm(one(X)@al,be); t1=1j*al @ be; t2=al2; S=one(X); assert np.allclose(C,-2j*S @ t1)
    else:
        S=one(Y); t1=al @ be; t2=al @ be2 if not bb else al2 @ be2
        assert np.allclose(comm(one(X)@al,one(Z)@be),-2j*S @ t1)
    assert np.allclose(comm(t1,t2),0) and np.allclose(t1 @ t1,np.eye(D)) and np.allclose(t2 @ t2,np.eye(D))
    V=ex(S @ t1,np.pi/4)@ex(S @ t2,-np.pi/4); TT=t1 @ t2
    assert abs(np.trace(TT))<1e-9
    # start: cell 1 in a, tags random; recorder 6 in a
    rho=(np.eye(D)+one(Z))/2; rho=rho/np.trace(rho); r=V @ rho @ V.conj().T
    R=np.kron(r,(I+Z)/2)
    W=np.kron(np.eye(D)-Pp,I)+1j*np.kron(Pp @ ga,X)
    R=W @ R @ W.conj().T; Q=np.kron(np.eye(D),(I+Z)/2); R=Q @ R @ Q; p=np.trace(R).real; R/=p
    ev=lambda A:np.trace(R @ np.kron(A,I)).real
    res=(round(p,6),round(ev(one(Z)),6),round(ev(TT),6))
    # show: V again, against fresh product
    a=np.trace(np.kron(V,I)@R @ np.kron(V,I).conj().T @ np.kron(one(Z),I)).real; b=np.trace(V @ rho @ V.conj().T @ one(Z)).real
    print(aa,ab,bb,'p,Z,tag',res,'Z after turns: made %.3f fresh %.3f'%(a,b)); bad+=not(abs(abs(res[2])-1)<1e-6 and res[1]>.999 and abs(abs(a)-1)<1e-6 and abs(b)<1e-6)
print('patterns failing the claim:',bad)
# pair: rank of the algebra over tags e12,e21 anticommuting, cells read by X,Z: Lie algebra dimension (sp(4): 36)
e1,e2=X,Y; g=[1j*k(np.diag([0,1]),X,e1),1j*k(X,np.diag([0,1]),e2),k(X @ Z,I,I),k(I,X @ Z,I)]
def close(g):
    B=[]
    def add(m):
        v=np.r_[m.real.ravel(),m.imag.ravel()]
        for b in B0: v=v-b*(b @ v)
        for b in B0: v=v-b*(b @ v)
        n=np.linalg.norm(v)
        if n>1e-9: B0.append(v/n);B.append(m/np.linalg.norm(m));return True
    B0=[]
    for m in g:add(m)
    i=0
    while i<len(B):
        for j in range(i): add(B[i]@B[j]-B[j]@B[i])
        i+=1
    return B
print('pair Lie algebra with one-cell turns',len(close(g)),' without',len(close(g[:2])))
