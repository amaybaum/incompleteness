# Clifford model T_m (m=3,4): cell readings Sigma_1..m, cell states (1+x.Sigma)/4 on C^4, reversal G anticommutes with all Sigma.
import numpy as np, sys
np.random.seed(1)
I=np.eye(2);X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1.,-1]).astype(complex)
S3=[np.kron(p,Z) for p in(X,Y,Z)]; S4=S3+[np.kron(I,X)]; G5=np.kron(I,Y)
one=np.eye(4)
def model(m):
    S=S3 if m==3 else S4; G=np.kron(I,X) if m==3 else G5
    for s in S: assert np.allclose(s @ G+G @ s,0)
    return S,G
def unit(m): v=np.random.normal(size=m); return v/np.linalg.norm(v)
def cell(S,x): return (one+sum(a*b for a,b in zip(x,S)))/4
def vis(S,r):
    B=[one]+S; return np.array([[np.trace(r @ np.kron(p,q)).real for q in B] for p in B])
SW=np.zeros((16,16))
for i in range(4):
    for j in range(4): SW[4*i+j,4*j+i]=1
def spin(S,th,i,j): return np.cos(th/2)*one+np.sin(th/2)*S[i]@S[j]
def rloc(S,m):
    U=one
    for _ in range(3):
        i,j=np.random.choice(m,2,replace=False);U=U @ spin(S,np.random.uniform(0,6.3),i,j)
    return U
def contact(S,a,L):
    A=sum(p*q for p,q in zip(a,S)); return np.kron((one+A)/2,one)+np.kron((one-A)/2,L)
for m in(3,4):
    S,G=model(m); a=np.eye(m)[0]
    # recording contact on a: visible table must be P a.y+(1-P)a'.y'
    x,y=unit(m),unit(m); C=contact(S,a,G); r=np.kron(cell(S,x),cell(S,y)); z=C @ r @ C.conj().T
    want=np.zeros((m+1,m+1)); 
    for p,s in(((1+x[0])/2,1),((1-x[0])/2,-1)): want+=p*np.outer(np.r_[1,s*a],np.r_[1,s*y])
    print('m',m,'record looks separate:',np.abs(vis(S,z)-want).max()<1e-12,' undone returns x:',np.allclose(C.conj().T @ z @ C,r))
    if m==4:
        L=lambda t: spin(S,t,0,1)@spin(S,t,2,3)
        print('gradual end is reversal:',np.allclose(L(np.pi)@S[1]@L(np.pi).conj().T,-S[1]), 'intermediate keeps e_a:',all(np.allclose(contact(S,a,L(t))@np.kron(S[0],one),np.kron(S[0],one)@contact(S,a,L(t))) for t in(.3,1.,2.)))
    for kind in(['rev'] if m==3 else ['rev','gradual']):
        best=0
        for trial in range(1500):
            r=np.kron(cell(S,unit(m)),cell(S,unit(m)))
            for k in range(np.random.randint(2,9)):
                if kind=='rev': L_=G
                else:
                    t=np.random.uniform(0,6.3); L_=spin(S,t,0,1)@spin(S,t,2,3)
                    U=rloc(S,m)if 0 else one; 
                U=contact(S,unit(m),L_)
                if np.random.rand()<.5: U=SW @ U @ SW
                U=np.kron(rloc(S,m),rloc(S,m))@U if kind=='rev' else U
                r=U @ r @ U.conj().T
                best=max(best,np.linalg.svd(vis(S,r)[1:,1:],compute_uv=0).sum())
        print(' ',kind,'largest sum of singular values of visible correlation table (separate cells <=1):',round(best,6))
# control: ordinary quantum bits exceed 1
B=[I,X,Y,Z];C=np.kron((I+Z)/2,I)+np.kron((I-Z)/2,X);r=C @ np.kron((I+X)/2,(I+Z)/2)@C.conj().T
print('control qubits:',np.linalg.svd(np.array([[np.trace(r @ np.kron(p,q)).real for q in B[1:]] for p in B[1:]]),compute_uv=0).sum())
