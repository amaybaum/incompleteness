import numpy as np
g=np.random.default_rng(3);d=6
def inv():
    q,_=np.linalg.qr(g.normal(size=(d,d))+1j*g.normal(size=(d,d)));return q @ np.diag(g.permutation([1,-1]*(d//2)))@q.conj().T
I=np.eye(d);X=np.array([[0,1],[1,0]]);Z=np.diag([1,-1]);P=np.diag([0,1]);c=lambda A,B:A @ B-B @ A
a,a2,b,b2=[inv() for _ in range(4)]
K=np.kron
M1=1j*K(X,a);N=lambda x,y:K([[0,1],[0,0]],x @ y)-K([[0,0],[1,0]],y @ x)
ok=np.allclose
print('commutator gives N',ok(c(M1,1j*K(P,b)),-N(a,b)),'N^2=-1',ok(N(a,b)@N(a,b),-np.eye(2*d)))
for M2,name in((1j*K(X,a2),'a,a2'),(N(a2,b),'a,a2 b')):
    s=-(M1 @ M2+M2 @ M1)
    print(name,'central',all(ok(c(s,m),0) for m in(M1,M2,K(Z,I))),'identity',ok(c(c(M1,M2),M1),-2*s @ M1+4*M2),'next',ok(c(c(M1,M2),s @ M1),-2*s @ s @ M1+4*s @ M2))
print('upper entry step 2',ok(s[:d,:d],1j*(a @ b @ a2-a2 @ b @ a)))
s=-(N(a,b)@N(a,b2)+N(a,b2)@N(a,b));print('two recorders',ok(s[:d,:d],a@(b @ b2+b2 @ b)@a))
# yes-branch: after V=exp(f(s)M1), record with an unrelated tag, read yes: s is sharp
M2=1j*K(X,a2);s=-(M1 @ M2+M2 @ M1);w,v=np.linalg.eigh(s);w=w.round(8);E1=v[:,w==w[0]]@v[:,w==w[0]].conj().T
V=E1+(np.eye(2*d)-E1)@M1;p=K(np.diag([1,0]),I);q=inv();k0=np.array([[1],[0]])
W=K(np.eye(2),np.eye(2*d)-K(P,I))+1j*K(X,K(P,q))
A=K(k0.T,np.eye(2*d))@W @ K(k0,np.eye(2*d))@V @ p; r=A @ A.conj().T;r/=np.trace(r).real
print('values of s',len(set(w)),'yes branch: chance of s=first',np.trace(r @ E1).real.round(6),'fresh',np.trace(p @ E1).real/d)
