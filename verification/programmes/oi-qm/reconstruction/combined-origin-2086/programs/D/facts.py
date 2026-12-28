import numpy as np, itertools
Z=np.diag([1.,-1]);X=np.array([[0,1.],[1,0]]);I=np.eye(2);k=lambda *m:__import__('functools').reduce(np.kron,m)
# order of cells: 1 (near), R (friend's recorder), 2 (far)
psi=np.zeros(8);psi[0]=psi[5]=2**-.5                     # linked pair, R ready
P=[np.diag([1.,0]),np.diag([0,1.])]
C=k(P[0],I,I)+k(P[1],X,I)                                  # record of question Z on R; its own inverse
def run(v,w):
    rho=w*np.outer(psi,psi)+(1-w)*k(np.eye(2)/2,P[0],np.eye(2)/2)
    rec=C @ rho @ C.T
    D=k(I,Z,I);rec2=(1+v)/2*rec+(1-v)/2*D @ rec @ D            # part of the record has leaked
    und=C @ rec2 @ C.T
    th=np.arctan(v) if v>0 else 0
    B=[np.cos(th)*Z+np.sin(th)*X,np.cos(th)*Z-np.sin(th)*X]
    E=lambda r,O:np.trace(r @ O)
    e=[E(rec2,k(I,Z,B[0])),E(rec2,k(I,Z,B[1])),E(und,k(X,I,B[0])),E(und,k(X,I,B[1]))]
    return e[0]+e[1]+e[2]-e[3]
for v,w in((1,1),(.5,1),(.1,1),(0,1),(1,.72),(1,.70)):print('undo contrast',v,'link',w,'S',round(run(v,w),5),'formula',round(2*w*(1+v*v)**.5,5))
# inequality S <= 2 + Delta + delta: every table given c, by random search over vertices-like tables
rng=np.random.default_rng(1);worst=9;tight=9
for _ in range(200000):
    c=1;T=rng.dirichlet(np.ones(4)*rng.choice([.05,.3]),2)  # x=2: joint of (a,b) for y=1,2, order ++,+-,-+,--
    A=T@[1,1,-1,-1];Bp=T@[1,-1,1,-1];K=T@[1,-1,-1,1];B=np.clip(Bp+rng.choice([0,.3])*rng.normal(size=2),-1,1)
    S=c*(B[0]+B[1])+K[0]-K[1];b=2+abs(A[0]-A[1])+abs(B-Bp).sum();worst=min(worst,b-S)
print('least slack of S<=2+Delta+delta',worst)
# model with facts: each new answer drawn from the quantum chance given the records that exist now; kept records never change
s=2**-.5;q1,q2=np.array([1,0]),np.array([0,1]);b=[np.array([s,s]),np.array([s,-s])]
E2=[];sh=[]
for y in(0,1):
    m=0;corr=0
    for bb in(1,-1):
        pb=(1+bb*(q1 @ b[y]))/2                               # given c=+1
        m+=pb*bb*(q2 @ b[y])
    corr=q2 @ b[y];E2.append(corr);sh.append((1+m)/2)
print('facts model S',q1 @ b[0]+q1 @ b[1]+E2[0]-E2[1],'chance a=+ given undone c=+, for y=1,2:',sh)
