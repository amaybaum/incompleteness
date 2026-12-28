import numpy as np
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1.,-1]).astype(complex);I=np.eye(2);O=np.eye(4)
S=[np.kron(p,Z) for p in(X,Y,Z)];G=np.kron(I,X)
C=lambda A:np.kron((O+A)/2,O)+np.kron((O-A)/2,G)
U=C(S[0])@C(S[1]);z=U @ np.kron((O+S[2])/4,(O+S[0])/4)@U.conj().T
B=[O]+S
print('reversals only: visible',np.array([[np.trace(z @ np.kron(p,q)).real for q in B] for p in B]).round(12).tolist())
print('distance from c x centre (0 if unlinked):',np.linalg.norm(z-np.kron((O+S[2])/4,O/4)))
# error: separate-cell strategy meets the bound 2eps; random separate pairs never beat it
rng=np.random.default_rng(0);p=rng.normal(size=(200000,3));p/=np.linalg.norm(p,axis=1)[:,None];q=rng.normal(size=(200000,3));q/=np.linalg.norm(q,axis=1)[:,None]
print('max of |sum of 2 complementary products| - (1-|AF|):',(np.abs(p[:,0]*q[:,0]+p[:,1]*q[:,1])-(1-np.abs(p[:,2]*q[:,2]))).max())
