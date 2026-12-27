import numpy as np
O=np.array([[0,1],[-1,0.]]); Om=np.kron(np.eye(2),O)
def cov(P,w): m=w@P; return (P-m).T@((P-m)*w[:,None])
def mineig(V): return np.linalg.eigvalsh(V+0.5j*Om).min()
def test(name,f,a,D=20000.,M=1e12,pts=None):
    base=np.array(pts if pts is not None else [(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1)],float)
    far=np.array([(D,0),(-D,0),(0,D),(0,-D)])
    P=np.vstack([base,far]); w=np.r_[np.full(len(base),.5/len(base)),np.full(4,.125)]
    F=np.array([f(*p) for p in P]); h=F@np.array(a)
    Vin=np.zeros((4,4)); Vout=np.zeros((4,4))
    Vin[:3,:3]=cov(np.c_[P,h],w); Vout[:3,:3]=cov(np.c_[F,h],w); Vin[3,3]=Vout[3,3]=M
    S=np.diag(1/np.sqrt(np.diag(Vin))); 
    # input test by exact Schur in scaled form
    e=np.linalg.eigvalsh(S@(Vin+0.5j*Om)@S).min()
    n=np.array([a[0],a[1],-1,0.]); m=np.array([-a[1],a[0],0,0.])
    vx=n@Vout@n; vy=m@Vout@m; com=abs(n@Om@m)
    print(name,"input min eig (scaled) %.2e"%e,"| output Var X=%.1e Var Y=%.1e, need product>= %.2f"%(vx,vy,com**2/4))
test("identity (control, must be negative/zero input)",lambda x,p:(x,p),(0,1))
test("identity with one point moved by .1",lambda x,p:(x,p+.1*(x==1 and p==1)),(0,1))
test("shear p+x^2",lambda x,p:(x,p+x*x),(0,1),D=50.,M=1e12)
test("sign map x->sgn x",lambda x,p:(np.sign(x),p),(1,0))
# A2 P2 simplex check: min eig of M for (u,R e_i) scales as R^2
for R in(10,100): 
    P=np.array([(0,0),(R,0),(0,R)],float); print("simplex min eig/R^2",np.linalg.eigvalsh(cov(P,np.full(3,1/3))).min()/R**2)
# K1.16 multi-cell Gaussian shear with G(x1,x2)=x1^2 x2 + x1^4, exact Gaussian moments via Gauss-Hermite
z,wz=np.polynomial.hermite_e.hermegauss(12); wz=wz/wz.sum()
rng=np.random.default_rng(0); worst=9
OO=np.block([[np.zeros((2,2)),np.eye(2)],[-np.eye(2),np.zeros((2,2))]])
for _ in range(200):
    A=rng.normal(size=(4,4)); K=OO@(A+A.T)*.3; 
    import math
    E=np.eye(4);T=np.eye(4)
    for k in range(1,40): T=T@K/k; E=E+T
    V=E@E.T/2                      # pure Gaussian, saturates
    X=V[:2,:2]; L=np.linalg.cholesky(X); C=V[2:,:2]@np.linalg.inv(X); R=V[2:,2:]-C@X@C.T
    g=np.array([(a,b) for a in z for b in z])@L.T; w=np.array([a*b for a in wz for b in wz])
    p=g@C.T+np.c_[2*g[:,0]*g[:,1]+4*g[:,0]**3,g[:,0]**2]
    VV=cov(np.c_[g,p],w); VV[2:,2:]+=R
    d=1/np.sqrt(np.diag(VV)); worst=min(worst,np.linalg.eigvalsh((VV+.5j*OO)*np.outer(d,d)).min())
print("K1.16 worst scaled eigenvalue (>= -rounding)",worst)
# K1.19: qubit code, C absent from accessible (averaged) state, a+b=sqrt2
s=[np.array([(-1)**a,(-1)**b])/2**.5 for a in(0,1) for b in(0,1)]
print("K1.19 qubit: mean Bloch vector C=0",(s[0]+s[3])/2," C=1",(s[1]+s[2])/2," a+b=",sum(abs(v[0])for v in s)/4+sum(abs(v[1])for v in s)/4)
from fractions import Fraction as Fr
P=[(0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1)]; D=20000; far=[(D,0),(-D,0),(0,D),(0,-D)]
W=[Fr(1,12)]*6+[Fr(1,8)]*4; Q=[(Fr(x),Fr(p),Fr(p)+(Fr(1,10) if (x,p)==(1,1) else 0)) for x,p in P+far]
mu=[sum(w*q[i] for w,q in zip(W,Q)) for i in range(3)]
V=[[Fr(0)]*4 for _ in range(4)]
for i in range(3):
    for j in range(3): V[i][j]=sum(w*(q[i]-mu[i])*(q[j]-mu[j]) for w,q in zip(W,Q))
V[3][3]=Fr(10**12)
J=[[0,1,0,0],[-1,0,0,0],[0,0,0,1],[0,0,-1,0]]
B=[[V[i%4][j%4] if i//4==j//4 else (Fr(J[i%4][j%4],2)*(1 if i<4 else -1)) for j in range(8)] for i in range(8)]
assert all(B[i][j]==B[j][i] for i in range(8) for j in range(8))
piv=[]
for k in range(8):
    piv.append(B[k][k])
    for i in range(k+1,8):
        f=B[i][k]/B[k][k]; B[i]=[a-f*b for a,b in zip(B[i],B[k])]
print("exact: single moved point, input strictly inside K:",all(x>0 for x in piv),[float("%.3g"%x) for x in piv])
