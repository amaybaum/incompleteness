from sympy import *
f,S=symbols('f S',real=True)
for e in(1,-1): print('world, any d: |v|^2-weight^2 =',expand((f+e*S)**2+(1-S**2)*(1-f**2)-(1+e*f*S)**2))
import numpy as np
P=1000003
def rk(R):
    A=np.array(R,dtype=np.int64)%P;r=0
    for c in range(A.shape[1]):
        nz=np.nonzero(A[r:,c])[0]
        if not len(nz):continue
        k=r+nz[0];A[[r,k]]=A[[k,r]];A[r]=A[r]*pow(int(A[r,c]),P-2,P)%P
        m=A[:,c].copy();m[r]=0;A=(A-np.outer(m,A[r]))%P;r+=1
        if r==len(A):break
    return r
def clos(G):
    B=[]
    q=list(G)
    while q:
        g=q.pop()
        if rk([b.reshape(-1) for b in B+[g]])>len(B):
            q+=[g@b-b@g for b in B];B.append(g)
    return len(B)
I=np.eye(2,dtype=int);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J=np.array([[0,-1],[1,0]]);K=np.kron
CZ=np.diag([1,1,1,-1])
for n,W in(('1',I),('reflection',X),('turn',J)):
    U=K(I,W)@CZ;Ui=np.round(np.linalg.inv(U)).astype(int)
    G=[K(J,I),K(I,J)];print('real pair, W=',n,': dimension',clos(G+[U@g@Ui for g in G]))
c12=np.kron(CZ,I);c23=np.kron(I,CZ);T=[K(K(J,I),I),K(K(I,J),I),K(K(I,I),J)]
print('three cells, chain:',clos(T+[c12@t@c12 for t in T]+[c23@t@c23 for t in T]))
print('one-sided, J in the middle:',clos(T+[K(K(X,J),I),K(K(I,J),X)]),' pair one-sided:',clos([K(J,I),K(I,J),K(X,J)]))
