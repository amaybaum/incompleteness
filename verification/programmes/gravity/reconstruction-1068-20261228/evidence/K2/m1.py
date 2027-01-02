"""K2 on D15. Predictions written before running (own code, doubled grid: comp ij at parity e_i+e_j, D_a f(X)=f(X+a)-f(X-a)).
P1 (T-1) nilpotent part: blocks up to size 4 at generic k (growth t^3) on free starts; on allowed starts only size 2, growth in pure shifts D_iu_j.
P2 energy p:Kp/2 negative for p=delta; on allowed starts the kept form is >=0.
P3 floor((h+3)/6) breaks the cubic turn at ties (off-diagonals change sign); odd rounding and h/6 don't.
P4 shift symmetries: h+=Du and p+=inc(delta n) both finite reach, exact for h/6 (second one: h then drifts by a pure shift).
P5 free waves of OI's unrounded rule keep total energy, centre velocity (total flow) exactly; angular sum of the natural flow: unknown to me.
P6 whole coefficient a=1 instead of 1/6: growing waves."""
import numpy as np, itertools
from fractions import Fraction as F
e=np.zeros((3,3,3),int)
for a,b,c in((0,1,2),(1,2,0),(2,0,1)):e[a,b,c]=1;e[a,c,b]=-1
T=[(i,k,l,j,m,q,e[i,k,l]*e[j,m,q]) for i,k,l in itertools.product(range(3),repeat=3) if e[i,k,l] for j,m,q in itertools.product(range(3),repeat=3) if e[j,m,q]]
D=lambda f,a:np.roll(f,-1,a)-np.roll(f,1,a)
def inc(h):
    o=np.zeros_like(h)
    for i,k,l,j,m,q,s in T:o[i,j]+=s*D(D(h[l,q],k),m)
    return o
def K(p):
    o=2*p;t=p[0,0]+p[1,1]+p[2,2]
    for i in range(3):o[i,i]=o[i,i]-t
    return o
V=lambda p:np.array([sum(D(p[i,j],i) for i in range(3)) for j in range(3)])
def s(h):
    t=h[0,0]+h[1,1]+h[2,2];return sum(D(D(h[i,j],i),j) for i in range(3) for j in range(3))-sum(D(D(t,i),i) for i in range(3))
def tick(h,p,f):h=h+K(p);return h,p-inc(f(h))
fl=lambda h:(h+3)//6
odd=lambda h:np.sign(h)*((abs(h)+3)//6)
L=5;N=2*L;S=(N,)*3;X=np.indices(S)%2
mask=np.array([[np.all([X[a]==((a==i)+(a==j))%2 for a in range(3)],axis=0) for j in range(3)] for i in range(3)])
mv=np.array([np.all([X[a]==(a==i) for a in range(3)],axis=0) for i in range(3)]);m0=np.all(X==0,axis=0)
r=np.random.default_rng(5)
def rs(b):
    z=r.integers(-b,b+1,(3,3)+S);z=np.triu(np.ones((3,3)),1)[:,:,None,None,None].astype(int)*z+np.eye(3,dtype=int)[:,:,None,None,None]*z
    d=np.eye(3,dtype=int)[:,:,None,None,None];return (z+(z*(1-d)).transpose(1,0,2,3,4))*mask
sh=lambda u:np.array([[D(u[j],i)+D(u[i],j) for j in range(3)] for i in range(3)])
for start in("allowed","free"):
    h=rs(9);p=rs(9)
    if start=="allowed":h=sh(r.integers(-9,10,(3,)+S)*mv);p=inc(rs(9))
    for nm,f in(("floor",fl),("odd",odd)):
        a,b=h,p;ok=True
        for t in range(25):
            v0,s0=V(b),s(a);a,b=tick(a,b,f);ok&=(V(b)==v0).all() and (s(a)==s0+2*sum(D(v0[j],j) for j in range(3))).all()
        ok2=(a*~mask==0).all() and (a==a.transpose(1,0,2,3,4)).all()
        for t in range(25):b=b+inc(f(a));a=a-K(b)
        print(start,nm,"constraints",ok,"placement/symmetry",ok2,"undone",(a==h).all() and (b==p).all())
# cubic turn (x,y,z)->(-y,x,z)
R=np.array([[0,-1,0],[1,0,0],[0,0,1]]);I=np.indices(S);J=np.tensordot(R.T,I,1)%N
turn=lambda h:np.einsum('ia,jb,abxyz->ijxyz',R,R,h[:,:,J[0],J[1],J[2]])
P3=np.array([[0,0,1],[1,0,0],[0,1,0]]);J3=np.tensordot(P3.T,I,1)%N
turn3=lambda h:np.einsum('ia,jb,abxyz->ijxyz',P3,P3,h[:,:,J3[0],J3[1],J3[2]])
h=rs(9);p=rs(9)
for nm,f in(("floor",fl),("odd",odd),("six*h/6 lin",lambda h:h)):
    A=tick(h,p,f)
    print("turn",nm,[bool(all((tick(g(h),g(p),f)[c]==g(A[c])).all() for c in(0,1))) for g in(turn,turn3)])
# shift symmetries, scaled whole numbers (f=h stands for any linear f)
n=r.integers(-5,6,S)*m0;dn=np.eye(3,dtype=int)[:,:,None,None,None]*n;w=inc(dn);print("K inc(delta n) is pure shift:",abs(inc(K(w))).max(),"V,s of it",abs(V(w)).max(),abs(s(K(w))).max())
f=lambda h:h;A=tick(h,p,f);B=tick(h,p+w,f);print("time shift: p' moves by w",(B[1]-A[1]==w).all(),"h' by K w",(B[0]-A[0]==K(w)).all())
A=tick(h,p,fl);B=tick(h,p+w,fl);print("same with rounding, p' differs from +w at",int((B[1]-A[1]!=w).sum()))
# symbol
def sym(k,a):
    kp=2*np.sin(np.array(k)/2);B=[np.outer(x,x) for x in np.eye(3)]+[(np.outer(np.eye(3)[i],np.eye(3)[j])+np.outer(np.eye(3)[j],np.eye(3)[i]))/2**.5 for i,j in((0,1),(1,2),(0,2))]
    E=np.einsum('ikl,k->il',e,kp);inc_=lambda h:-E @ h @ (-E.T)*-1
    co=lambda m:np.array([np.sum(b*m) for b in B]);Q=np.array([co(-np.einsum('ikl,jmq,k,m,lq->ij',e,e,kp,kp,b)) for b in B]).T
    Kk=np.array([co(2*b-np.eye(3)*np.trace(b)) for b in B]).T;I6=np.eye(6);return np.block([[I6,Kk],[-a*Q,I6-a*Q @ Kk]]),Q,Kk,kp,B
for k in((.7,1.1,2.3),(.2,.3,.1)):
    M,Q,Kk,kp,B=sym(k,1/6);print("k",k,"2cosw",2/3*np.cos(k).sum(),"eig",np.sort_complex(np.round(np.linalg.eigvals(M),3))[:12])
    P=np.eye(12)
    q=M @ M-2/3*np.cos(k).sum()*M+np.eye(12);print(" rank of q(M)(M-1)^j, j=0..5",[np.linalg.matrix_rank(q @ np.linalg.matrix_power(M-np.eye(12),j),tol=1e-9) for j in range(6)])
    # allowed subspace
    C=np.array([[ (kp @ b)[j] for b in B] for j in range(3)]);c=np.array([kp @ b @ kp-kp @ kp*np.trace(b) for b in B])
    G=np.block([[c[None],np.zeros((1,6))],[np.zeros((3,6)),C]]);U=np.linalg.svd(G)[2][4:].T;Ma=U.T @ M @ U;qa=U.T @ q @ U
    print(" allowed dim",U.shape[1],"leaves",abs(M @ U-U @ Ma).max(),"ranks",[np.linalg.matrix_rank(qa @ np.linalg.matrix_power(Ma-np.eye(8),j),tol=1e-9) for j in range(4)])
    # kept energy form: Gm=[[aQ,aQK/2],[.,K/..]]: search via h_t,h_b form
    a=1/6;Hm=np.block([[a*Q,a*Q @ Kk/2],[a*Kk @ Q/2,Kk]]);print(" kept form error",abs(M.T @ Hm @ M-Hm).max(),"eig free",np.round(np.linalg.eigvalsh(Hm)[[0,-1]],3),"eig allowed min",np.round(np.linalg.eigvalsh(U.T @ Hm @ U),4))
    print(" a=1 max |eig|",abs(np.linalg.eigvals(sym(k,1)[0])).max())
x=np.ones((3,3))*0
