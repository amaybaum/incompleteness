import numpy as np
I=np.eye(2);X=np.array([[0,1],[1,0.]]);Z=np.diag([1.,-1]);Y=np.array([[0,-1j],[1j,0]]);K=np.kron
tr=lambda A:np.trace(A).real; s=lambda v:(I+v[0]*Z+v[1]*X+v[2]*Y)/2
CN=np.array([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
T=lambda a:CN@K(a,s((1,0,0)))@CN.T
wp,wm=T(s((0,1,0))),T(s((0,-1,0)))
def report(name,Xout,Zout=K(Z,I)):
    F=lambda w:tr(w@Xout)
    # constructed device records f1,f3 as effects on B
    pt=lambda A,P:np.einsum('iajb,ji->ab',A.reshape(2,2,2,2),P)
    f1=pt(Xout,X)/2; f3=pt(Xout,Y)/2; Kmat=np.array([[tr(wp@K(P,f)) for f in(f1,f3)] for P in(X,Y)])
    ok=[round(tr(K(s((z,0,0)),s((z,0,0)))@Zout),3) for z in(1,-1)]
    print(name,"| restores a1,a2:",ok,"V=",round((F(wp)-F(wm))/2,3),"<X f1>=",round(Kmat[0,0],3),"<Y f3>=",round(Kmat[1,1],3),"best sing.",round(np.linalg.svd(Kmat)[1][0],3),"CHSH from it %.4f"%(2*np.hypot(1,np.linalg.svd(Kmat)[1][0])))
report("undo by flip (X_out=XX)        ",K(X,X))
report("undo with X_out=-YY            ",-K(Y,Y))
report("coin between both (ball A)     ",(K(X,X)-K(Y,Y))/2)
# step 3 identity + error bound, random divided/undivided data in the disc: A disc, B a generic GPT given by functionals.
rng=np.random.default_rng(2)
# errors: real qubit A, X_out=c*XX, Z_out with deficit; r1,r2 noisy
worst=9
for _ in range(2000):
    eps=rng.uniform(0,.3); p=rng.uniform(0,.3); th=rng.uniform(0,.6)
    # T: flip then B bit-flip noise eps and A,B phase noise p ; R_u: flip then rotate A by angle th*sign (imperfect)
    ch=lambda w:(1-eps)*w+eps*K(I,X)@w@K(I,X); ph=lambda w:(1-p)*w+p*K(Z,I)@w@K(Z,I)
    W=[ph(ch(T(s((0,q,0))))) for q in(1,-1)]
    Zo=np.cos(th)*K(Z,I)+np.sin(th)*K(X,X); Xo=np.cos(th)*K(X,X)-np.sin(th)*K(Z,I)
    A=[ch(T(s((z,0,0)))) for z in(1,-1)]
    dl=max(1-tr(A[0]@Zo),1+tr(A[1]@Zo)); V=(tr(W[0]@Xo)-tr(W[1]@Xo))/2
    f1=np.einsum('iajb,ji->ab',Xo.reshape(2,2,2,2),X)/2
    Ze=(tr(W[0]@K(Z,Z))+tr(W[1]@K(Z,Z)))/2; Xg=(tr(W[0]@K(X,f1))-tr(W[1]@K(X,f1)))/2
    if V>(2*dl)**.5: worst=min(worst,np.hypot(Ze,Xg)-np.hypot(1-2*eps,V-(2*dl)**.5))
print("K5.2 margin (>=0):",worst)
# K5.4 odd-record world
import math
def f(name): return {'e':lambda t:1 if math.cos(t-math.pi/4)>0 else -1,'g':lambda t:1 if math.cos(t+math.pi/4)>1e-12 else -1}[name]
e,g=f('e'),f('g'); t1,t2=.1,math.pi/2-.1
print("K5.4 S=",e(t1)+e(t2)+g(t1)-g(t2)," odd:",all(h(t)==-h(t+math.pi) for h in(e,g) for t in np.linspace(.01,3,50)))
# K5.3 no L: key world. visible data divided; mixtures: outputs affine
def vis(a): return np.array([a[0],0,a[0],0,1,0,0,0])  # z1,x1,z2,x2,zz,zx,xz,xx
a=[np.array(v) for v in((1,0),(-1,0),(0,1),(0,-1))]
print("K5.3 key world: average records equal:",np.allclose(vis(a[0])+vis(a[1]),vis(a[2])+vis(a[3])))
