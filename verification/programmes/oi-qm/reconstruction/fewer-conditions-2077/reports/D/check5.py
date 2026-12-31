# CU against C1p+IC (d=2): real pairs exact, triple contact with a private unit J: numbers sym x 1 + antisym x J (complex 3-qubit theory, read in the disc)
import numpy as np
I=np.eye(2,dtype=int); X=np.array([[0,1],[1,0]]); Z=np.diag([1,-1]); e=np.array([[0,-1],[1,0]]); P=np.diag([1,0])
k=lambda *a: a[0] if len(a)==1 else np.kron(a[0],k(*a[1:]))
# s = |0><0| x (1 + e x 1 J)/4 : cell 1 certain. J -> e as a real matrix; positivity:
A=k(I,I,I)+0*0; H=k(P,k(I,I),I)-k(P,k(e,I),e)   # 4 x density
ev=np.linalg.eigvalsh(H); print("eigenvalues (integers expected)",sorted(set(ev.round(9))))
print("H^2=2H on the support:",(H@H==2*H).all())
L=[I,X,Z]
print("pair 23 sees a hidden number:",any(np.trace(H@k(P,k(a,b),I))!=np.trace(k(P,k(I,I),I)@k(P,k(a,b),I)) for a in(I,X,Z,e) for b in(I,X,Z,e)))
C=k(X,k(X,X),e); c=lambda m:C@m-m@C
D=H-k(P,k(I,I),I); d=c(D); out=[n for n,m in((a+b+f,k(A1,k(B1,C1),I)) for a,A1 in zip('1xz',L) for b,B1 in zip('1xz',L) for f,C1 in zip('1xz',L)) if np.trace(d@m)!=0]
Hg=k(P,k(P,P),I)
print("first order effect of the triple contact on local numbers after rotating it into view:",out)
