# scalar QED on an anisotropic Euclidean lattice: closed form vs direct 4-d sum
import numpy as np, math, time
def ive01(z):  # exp(-z) I0, I1 by periodic trapezoid / asymptotics
    z=np.asarray(z,float); n=400
    th=(np.arange(n)+.5)*math.pi/n; c=np.cos(th)
    e=np.exp(z[:,None]*(c[None,:]-1)); a=e.mean(1); b=(e*c).mean(1)
    big=z>300
    x=z[big]; a[big]=(1+1/(8*x)+9/(128*x*x)+225/(3072*x**3))/np.sqrt(2*np.pi*x)
    b[big]=(1-3/(8*x)-15/(128*x*x)-315/(3072*x**3))/np.sqrt(2*np.pi*x)
    return a,b
def pieces(xi2,m2=0.):
    t=np.linspace(-14,30 if m2==0 else 8,4000); u=np.exp(t); h=t[1]-t[0]
    a,b=ive01(2*u); A,B=ive01(2*xi2*u); G=a**3*A*np.exp(-m2*u); r=b/a; R=B/A
    du=u*h; I=(G*du).sum()
    Ts=(G*2*u*(1-r)*du).sum(); Tt=(G*2*u*xi2*(1-R)*du).sum()
    Sg=3*(1-r)+xi2*(1-R)
    def J(w,q): return (u*G*(13/6*q+u*w/3*(1-q*q)-u*q/3*Sg)*du).sum()
    return I,Ts,Tt,J(1,r),J(xi2,R)
def kappa(xi2):
    I,Ts,Tt,_,_=pieces(xi2)
    return -math.pi*math.sqrt(xi2)*(Ts*(1-3/xi2)+Tt*(1+1/xi2)),I-3*Ts-Tt,Ts,Tt
print("xi^2  kappa_S  sumrule  Ts  Tt")
for x in (1/3,1,1.2,2,3,4,16,50,400): print("%7.3f"%x,"%.6f %.1e %.6f %.6f"%kappa(x))
# direct sum, with mass, no use of proper time
def direct(xi2,m2,L,eps=.02):
    k=2*np.pi*np.arange(L)/L; f=2-2*np.cos(k)
    w=[xi2,1,1,1]
    def K(p):
        g=[w[i]*(2-2*np.cos(k-p[i])) for i in range(4)]
        return g[0][:,None,None,None]+g[1][None,:,None,None]+g[2][None,None,:,None]+g[3][None,None,None,:]+m2
    K0=K([0]*4); I=(1/K0).mean()
    def Jp(p):
        D=1/(K0*K(p)); s=0
        for i in range(4):
            v=w[i]*(2-2*np.cos(p[i]+k)); D1=D.mean(axis=tuple(j for j in range(4) if j!=i)); s+=(v*D1).mean()
        return s
    j0=Jp([0]*4); jt=(Jp([eps,0,0,0])-j0)/eps**2; js=(Jp([0,eps,0,0])-j0)/eps**2
    return I,js,jt
for x in (3.,):
    m2=.36; t0=time.time(); I,js,jt=direct(x,m2,40); p=pieces(x,m2)
    print("direct",I,js,jt,time.time()-t0); print("closed",p[0],p[3],p[4])
