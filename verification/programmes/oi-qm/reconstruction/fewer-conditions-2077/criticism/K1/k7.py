import numpy as np
I=np.eye(2);X=np.array([[0,1],[1,0.]]);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1.]);J=np.array([[0,-1.],[1,0]])
# real pair 12 (+ partner 3): recording contact CNOT 1->3; act on an entangled state with hidden number
def run(ref,v,s=1):   # ref: pair state 4x4; partner real pure v
    r=np.kron(ref,np.outer(v,v)); P0=np.diag([1,0.]);P1=np.diag([0,1.])
    g=np.kron(np.kron(P0,I),I)+np.kron(np.kron(P1,I),X)
    o=(g@r @ g.T).reshape(4,2,4,2); return np.einsum('aibi->ab',o)
H=lambda r:np.trace(r @ np.kron(J,J)).real
psi=np.array([1,0,0,1.])/2**.5; rho=np.outer(psi,psi)
b=2**-.5
for n,v in dict(r=[1,0],rp=[0,1],w=[b,b],wp=[b,-b]).items(): print("real pair, partner",n,"H before/after",round(H(rho),3),round(H(run(rho,np.array(v))),3))
# parity: product of d half turns about axes
for d in range(2,8):
    M=np.eye(d)
    for a in range(d): S=-np.eye(d);S[a,a]=1;M=M@S
    print("d",d,"cell factor",int(M[0,0]),"H factor",(-1)**d,"det S",round(np.linalg.det(S)))
# sign world: |00> with labels z1z2=+1 : sharp cell, compare with product (labels random): number <z1z2 sz sz>
print("sign world: z1z2*Z*Z = 1 on |00>,s=+1 ; 0 on the product: CU fails; CNOT phase exp(i pi s P Q) equal for s=+-1:",np.isclose(np.exp(1j*np.pi),np.exp(-1j*np.pi)))
