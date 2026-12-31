import numpy as np, itertools, time
from fractions import Fraction as F
rng=np.random.default_rng(1)
# b wiring
def PR(a,b,x,y): return F(1,2) if (a^b)==(x&y) else F(0)
def C(a,b,x,y): return F(1,2) if a==b else F(0)
def W(a,b,x,y): return F(1,4)
def wire(P):
    Q={}
    for x,y in itertools.product((0,1),repeat=2):
        for a,b in itertools.product((0,1),repeat=2): Q[a,b,x,y]=0
        for a1,b1,a2,b2 in itertools.product((0,1),repeat=4):
            Q[a1^a2,b1^b2,x,y]+=P[a1,b1,x,y]*P[a2,b2,x&a1,y&b1]
    return Q
K=list(itertools.product((0,1),repeat=4))
def S(P): 
    E=lambda x,y: sum((-1)**(a^b)*P[a,b,x,y] for a in(0,1) for b in(0,1))
    return E(0,0)+E(0,1)+E(1,0)-E(1,1)
for e in [F(1,100),F(1,7),F(1,2),F(9,10)]:
    P={k:e*PR(*k)+(1-e)*C(*k) for k in K}; Q=wire(P); ee=(3*e-e*e)/2
    print(e, all(Q[k]==ee*PR(*k)+(1-ee)*C(*k) for k in K), S(P), S(Q))
for d in [0,.001,.01,.02,.05,.1,.2]:
    P={k:.3*float(PR(*k))+.7*float(C(*k)) for k in K}
    for _ in range(400):
        P=wire(P); P={k:(1-d)*P[k]+d*.25 for k in K}
    print('white noise',d,'S after noise',S(P))
# d cube parent
def cube(N,m=2,reps=3):
    out=[]
    for _ in range(reps):
        g=rng.normal(size=(N,2));h=rng.normal(size=(N,2))
        q,qq=h.T; num=np.abs(np.outer(g[:,0]/np.abs(g[:,0]).sum(),q/abs(q).sum()+qq/abs(qq).sum())+np.outer(g[:,1]/np.abs(g[:,1]).sum(),q/abs(q).sum()-qq/abs(qq).sum())).sum()
        out.append(num)
    return np.mean(out)
for N in [2,5,20,200,3000]: print('cube',N,cube(N,reps=200 if N<100 else 2),np.pi/2**.5)
# quantum parent
def gue(d):
    a=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d)); a=(a+a.conj().T)/2; return a/np.sqrt(d)
for d in [10,30,60,120,240]:
    A=[gue(d) for _ in range(2)];B=[gue(d) for _ in range(2)]
    nn=lambda M: abs(np.linalg.eigvalsh(M)).max()
    A=[a/nn(a) for a in A];B=[b/nn(b) for b in B]
    V=rng.normal(size=(d,d))+0j;V/=np.linalg.norm(V)
    f=lambda V: A[0] @ V@(B[0]+B[1]).T+A[1] @ V@(B[0]-B[1]).T
    for _ in range(600 if d<200 else 300):
        U=f(V);l=np.linalg.norm(U);V=U/l
    print('GUE',d,l)
