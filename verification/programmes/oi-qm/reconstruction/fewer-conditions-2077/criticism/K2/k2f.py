import numpy as np
X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);J=np.array([[0,-1],[1,0]]);I=np.eye(2,dtype=int);K=np.kron
yy=K(J,J); H1=K(I,J)  # 1 x e (times private unit)
for n,a in(('x',X),('z',Z)): S=K(a,I); print('half turn',n,'on yy:',(S@yy@S.T==-yy).all(),' on 1xe (disc-read complex pair) unchanged:',(S@H1@S.T==H1).all())
for d in range(2,8):
    M=np.eye(d,dtype=int)
    for i in range(d):
        R=-np.eye(d,dtype=int);R[i,i]=1;M=M@R
    print(d,'product of d half turns = identity:',(M==np.eye(d)).all(),' acts on H as',(-1)**d)
