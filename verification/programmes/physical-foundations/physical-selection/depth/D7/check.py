"""Controls for D7. Numerical, a few seconds. Own octonion code; nothing taken from the proof except what is tested."""
import numpy as np, math
from glued import S as Sglued, unpack
rng=np.random.default_rng(3); ok=[]; R2=2*math.sqrt(2)
def say(n,v,x=""): ok.append(bool(v)); print(("ok   " if v else "FAIL ")+n+("  "+x if x else ""))
# --- octonions by doubling, and Hermitian 3x3 matrices over them (27 numbers)
def conj(a): r=-a.copy(); r[0]=a[0]; return r
def mul(a,b):
    n=len(a)
    if n==1: return a*b
    h=n//2; a,b2,c,d=a[:h],a[h:],b[:h],b[h:]
    return np.concatenate([mul(a,c)-mul(conj(d),b2),mul(d,a)+mul(b2,conj(c))])
def mat(A,B):
    C=np.zeros((3,3,8))
    for i in range(3):
        for j in range(3):
            for k in range(3): C[i,j]+=mul(A[i,k],B[k,j])
    return C
def J(A,B): return (mat(A,B)+mat(B,A))/2
def ip(A,B): return float((A*B).sum())            # trace form
Id=np.zeros((3,3,8)); Id[range(3),range(3),0]=1
def pure(d=8):                                      # one real entry, two in the first d units
    x,y=np.zeros(8),np.zeros(8); x[:d]=rng.normal(size=d); y[:d]=rng.normal(size=d)
    r=np.zeros(8); r[0]=rng.normal(); v=[r,x,y]; p=rng.permutation(3); v=[v[i] for i in p]
    P=np.array([[mul(a,conj(b)) for b in v] for a in v]); return P/sum(P[i,i,0] for i in range(3))
P=pure(); say("octonionic pure states: P.P = P, trace 1",np.abs(J(P,P)-P).max()<1e-12)
a_=np.array([rng.normal(size=8) for _ in range(3)])
say("the entries really do not associate",np.abs(mul(mul(a_[0],a_[1]),a_[2])-mul(a_[0],mul(a_[1],a_[2]))).max()>.1)
# e = first diagonal place; parts of a state: yes (1), mixed (1/2), no (0)
def parts(X):
    A=np.zeros_like(X); A[0,0]=X[0,0]; B=np.zeros_like(X); B[1:,1:]=X[1:,1:]; return A,X-A-B,B
def tri(X,g): return [ip(g,p) for p in parts(X)]
# 1. the flow (yes e^t, mixed 1, no e^-t) keeps the cone
m=9
for _ in range(300):
    G1,g,G0=tri(pure(),pure())
    m=min(m,min(G1*math.exp(t)+g+G0*math.exp(-t) for t in np.linspace(-4,4,33)))
say("octonionic cell: the flow of a sharp question never gives a negative chance",m>-1e-12,"least %.1e"%m)
# 2. "not both yes" on a pair of octonionic cells, separate starts and tests, with factor k at mixed-mixed
def N(T,U,k): (G1,g,G0),(F1,h,F0)=T,U; return G0*(F0+h+F1)+g*(F0+k*h)+G1*F0
def NM(T,U,k): (G1,g,G0),(F1,h,F0)=T,U; return N(T,(F0,h,F1),k)   # the question "A yes, B no"
def worst(k,f,n=60000):
    s=rng.normal(size=(n,4))*np.array([1,1,1,1]); c=rng.choice([-1,1,0.3],size=(n,2)); w=9
    s*=10**rng.uniform(-2,2,(n,4))
    G=(s[:,0]**2,2*s[:,0]*s[:,1]*c[:,0],s[:,1]**2); F=(s[:,2]**2,2*s[:,2]*s[:,3]*c[:,1],s[:,3]**2)
    return (f(G,F,k)/((G[0]+G[2])*(F[0]+F[2]))).min()
m=min(N(tri(pure(),pure()),tri(pure(),pure()),.5) for _ in range(400))
say("octonionic pair: 'both yes' can be read gently, seen through separate tests",m>-1e-12 and worst(.5,N)>-1e-12)
r={k:round(min(worst(k,N),worst(k,NM)),4) for k in(.3,.45,.5,.55,.7)}
say("control: any factor other than 1/2 gives negative chances",r[.5]>-1e-9 and all(r[k]<-1e-3 for k in r if k!=.5),str({k:float(q) for k,q in r.items()}))
# 3. S <= 2 sqrt 2 for octonionic cells with any partner: largest eigenvalue of |A0+A1|+|A0-A1|
def eig(X):                                         # X = own cubic equation: from traces of powers
    p1=ip(X,Id); X2=J(X,X); p2=ip(X2,Id); p3=ip(X2,X)
    return np.roots([1,-p1,(p1**2-p2)/2,-(p1**3-3*p1*p2+2*p3)/6]).real
worstS=0;w2=0
for _ in range(200):
    A0,A1=2*pure()-Id,2*pure()-Id
    w2=max(w2,np.abs(J(A0+A1,A0+A1)+J(A0-A1,A0-A1)-4*Id).max())
    c=np.clip(eig(J(A0,A1)),-1,1); worstS=max(worstS,max(np.sqrt(2+2*c)+np.sqrt(2-2*c)))
say("octonionic cells: squares add to 4, and S <= 2 sqrt 2",w2<1e-10 and 2.8<worstS<=R2+1e-9,"largest %.5f"%worstS)
# 4. two discs glued at one point: every two-level face is a disc or a segment, but S is larger
v=np.array([0.928,18.365,11.841,-10.324,-6.851,0,-18.224,23.212,-17.571,1.377,-0.108,-0.719,-0.719,1.538,-0.156,-3.544,-15.357,21.426])
s=Sglued(v); A,(r1,r2,r3,x,y),sp=unpack(v)
# independent test of the value: build the four conditional states and check that they are states and fit together
def sq(M): w,U=np.linalg.eigh(M); return (U*np.sqrt(np.clip(w,0,None)))@U.T
tot=0; rho=np.array([[r1,x,y],[x,r2,0],[y,0,r3]]); fit=0; least=9
for t in(0,1):
    X=np.array(A[0])+(1-2*t)*np.array(A[1]); summ=np.zeros((3,3))
    for (j,rr) in((1,np.array([[sp[t],x],[x,r2]])),(2,np.array([[r1-sp[t],y],[y,r3]]))):
        XX=np.array([[X[0],X[2*j-1]],[X[2*j-1],X[2*j]]]); q=sq(rr); w,U=np.linalg.eigh(q@XX@q)
        for z in(1,-1):
            c=q@((U*(z*w>0))@U.T)@q; least=min(least,np.linalg.eigvalsh(c).min()); tot+=z*np.trace(c@XX)
            I=np.ix_([0,j],[0,j]); summ[I]+=c
    fit=max(fit,np.abs(summ-rho).max())
norm=max(np.abs(np.linalg.eigvalsh(np.array([[a[0],a[2*j-1]],[a[2*j-1],a[2*j]]]))).max() for a in A for j in(1,2))
say("glued discs: S = 3.05 with all two-level faces round",s>3.049 and abs(tot-s)<1e-6 and fit<1e-9 and least>-1e-12 and norm<1+1e-9,"S=%.5f"%s)
print("all as expected" if all(ok) else "SOMETHING FAILED")
