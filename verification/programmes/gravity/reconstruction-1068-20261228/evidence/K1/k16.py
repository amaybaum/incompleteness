import numpy as np
S=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1.+0j,-1])];I2=np.eye(2)
rng=np.random.default_rng(11)
def A(k):
    r=I2+0j
    for q,s in zip(k,S):r=r @ (np.cos(q)*I2-1j*np.sin(q)*s)
    return r
# T1 class: half-turns, unit determinant, m on axes; also other massless points of the walk
for j in range(3):
    k=rng.uniform(-3,3,3);g=-k.copy();g[j]=k[j];print("half-turn",j,abs(A(g)-S[j] @ A(k) @ S[j]).max(),end=" ")
C=np.exp(-1j*np.pi/3)*0+(I2-1j*(S[0]+S[1]+S[2]))/2 # three-fold turn on spinor
k=rng.uniform(-1,1,3);print("\nthree-fold misfit",min(abs(A(np.roll(k,r))-V @ A(k) @ V.conj().T).max() for r in(1,-1) for V in(C,C.conj().T)))
h=1e-5
for nm,k0 in(("0",(0,0,0)),("(pi,pi,0)",(np.pi,np.pi,0)),("(pi,0,0)",(np.pi,0,0)),("pi/2(1,1,1)",(np.pi/2,)*3),("pi/2(1,1,-1)",(np.pi/2,np.pi/2,-np.pi/2))):
    k0=np.array(k0,float);U0=A(k0);ph=U0[0,0];J=np.zeros((3,3))
    for j in range(3):
        d=(A(k0+h*np.eye(3)[j])/ph-A(k0-h*np.eye(3)[j])/ph)/(2*h)*1j
        for a in range(3):J[a,j]=np.trace(S[a] @ d).real/2
    print("light point",nm,"U0=phase",np.round(ph,6),"scalar",abs(U0-ph*I2).max()<1e-12,"speeds",np.round(np.linalg.svd(J)[1],4),"handedness",round(np.linalg.det(J),3))
# T2 worded without spinor: scalar wave rule has full cubic symmetry, two components, finite reach both ways
def W0(k):s=2*sum(np.cos(k))/3;return np.array([[s,-1],[1,0]])
for n in((1,0,0),(1,1,1),(1,1,0)):
    n=np.array(n)/np.linalg.norm(n);print("wave rule speed",n.round(2),abs(np.angle(np.linalg.eigvals(W0(1e-3*n)))).max()/1e-3)
# T3: partner's own light waves
f=.3;X=np.array([[0,1],[1,0]]);m=np.kron(np.cos(f/2)*I2-1j*np.sin(f/2)*X,I2)
def W(k):U=A(k);return m @ np.block([[U,0*U],[0*U,-U.conj().T]]) @ m
for nm,k0 in(("0",(0,0,0)),("(pi,0,0)",(np.pi,0,0))):
    p=np.sort(np.angle(np.linalg.eigvals(W(np.array(k0)+1e-4*np.array([0,.6,.8])))));print("T3 near",nm,"frequencies",p.round(6),"cos f*1e-4",np.cos(f)*1e-4)
    w,v=np.linalg.eig(W(np.array(k0)+1e-4*np.array([0,.6,.8])));print("   light waves' share in the partner",[(round(float((abs(v[2:,i])**2).sum()),3)) for i in range(4) if abs(np.angle(w[i]))<.1])
