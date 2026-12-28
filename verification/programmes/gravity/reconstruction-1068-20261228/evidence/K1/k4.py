import numpy as np
from numpy.linalg import solve
pi=np.pi
# 1. D: chain, spacing 1, mass m; thermal n=T/w vs equal action n=const. C(x,t)=int dq/2pi (n/w) cos(qx)cos(wt)
q=pi*(np.arange(200000)+.5)/200000
for m in (.2,.05,.0125):
    w=np.sqrt(m*m+4*np.sin(q/2)**2); X=round(1/m); t=.9*X; y=np.sqrt(X*X-t*t)
    C=lambda n,x,t:(n/w*np.cos(q*x)*np.cos(w*t)).mean()
    for nm,n in (('thermal',m/w),('equal action',1+0*w)):
        print('m',m,nm,'C(x,.9x)/C(x,0) %.6f  boost form needs %.4f'%(C(n,X,t)/C(n,X,0),C(n,y,0)/C(n,X,0)))
# 1b. nonlinear check: sine-Gordon chain at T, <f_x(t) sin-type obs>: use A=f_x-f_{x+1}-like differences -> use cos/sin local readout; response cone => static outside
rng=np.random.default_rng(7); N,R,mu,T=64,4000,.6,.35
f=np.zeros((R,N)); p=rng.normal(size=(R,N))*T**.5
F=lambda f:np.roll(f,1,1)+np.roll(f,-1,1)-2*f-mu*mu*np.sin(f)
dt=.1
for s in range(3000):
    p+=dt/2*F(f); f+=dt*p; p+=dt/2*F(f)
    if s%10==0 and s<2700: p=p*np.exp(-.3)+np.sqrt(1-np.exp(-.6))*T**.5*rng.normal(size=p.shape)
s0=np.sin(f); 
def cor(a,b,x): 
    v=(a*np.roll(b,x,1)).mean(1); return v.mean(),v.std()/R**.5
c0=[cor(s0,s0,x) for x in range(6)]
for s in range(20): p+=dt/2*F(f); f+=dt*p; p+=dt/2*F(f)
c1=[cor(np.sin(f),s0,x) for x in range(6)]
print('nonlinear chain, readout sin f, t=2 against t=0'); 
for x in range(6): print(x,'C(x,0) %.4f C(x,2) %.4f +- %.4f'%(c0[x][0],c1[x][0],c1[x][1]*1.4))
# 2. C: continuum number and a non-constant n with zero long-wave shift for one M
x=np.linspace(-20,20,80001); dx=x[1]-x[0]
k=lambda M,m=1.:1/(4*M*M*np.cosh(x)**2-m*m)
d2=lambda a:np.gradient(np.gradient(a,dx),dx)
sh=lambda n,M:-(d2(k(M))*n).sum()*dx/(2*pi)/(2*M*M)
for M in (.8,1,2): print('C thermal shift M',M,'%.6f'%sh(1/np.cosh(x),M),' const %.1e'%sh(1+0*x,M))
a=1/np.cosh(x); b=1/np.cosh(x)**4; lam=-sh(a,1)/sh(b,1)
n=1+.5*(a+lam*b); print('C nonconstant n>0: min %.3f max %.3f, lam %.3f shift at M=1: %.1e, at M=2: %.2e'%(n.min(),n.max(),lam,sh(n,1.),sh(n,2.)))
# 3. A: static discrete kink (own route: Newton on chain at one phase), M, M*=sum f'^2 with 8th-order derivative; three potentials incl. asymmetric wells
def kink(U,dU,ddU,f1,f2,mu,N=400):
    i=np.arange(N)-(N-1)/2; f=f1+(f2-f1)/(1+np.exp(-mu*i)); 
    for it in range(60):
        g=np.roll(f,1)+np.roll(f,-1)-2*f; g[0]=f[1]+f1-2*f[0]; g[-1]=f[-2]+f2-2*f[-1]; g-=mu*mu*dU(f)
        J=np.diag(-2-mu*mu*ddU(f))+np.diag(np.ones(N-1),1)+np.diag(np.ones(N-1),-1); s=solve(J,-g); f+=s*min(1,.5/abs(s).max())
        if abs(s).max()<1e-12:break
    e=np.pad(f,8,mode='edge'); D=sum(cc*(np.roll(e,-j)-np.roll(e,j)) for j,cc in ((1,8/9),(2,-14/45),(3,56/495),(4,-7/198),(5,56/6435),(6,-2/1287),(7,8/45045),(8,-1/102960)))[8:-8]
    d=np.diff(np.concatenate([[f1],f,[f2]])); return (d**2/2).sum()+mu*mu*U(f).sum(),(D**2).sum()
def pred(U,dU,f1,f2):
    z=np.linspace(f1,f2,200001)[1:-1]; dz=z[1]-z[0]; r=np.sqrt(2*U(z)); return 4*(1/24)*(dU(z)**2/r).sum()/r.sum()
P={'sine':(lambda f:1-np.cos(f),np.sin,np.cos,0,2*pi),
 'asymmetric':(lambda f:.5*f**2*(f-1)**2*(1+2*f)*2,None,None,0.,1.)}
import sympy as S
z=S.symbols('z'); u=z**2*(z-1)**2*(1+2*z)
P['asymmetric']=tuple(S.lambdify(z,S.diff(u,z,j)) for j in (0,1,2))+(0.,1.)
for nm,(U,dU,dd,f1,f2) in P.items():
    pr=pred(U,dU,f1,f2)
    for mu in (.5,.35,.25): M,Ms=kink(U,dU,dd,f1,f2,mu); print('A',nm,mu,'(1-cin^2)/mu^2 %.5f pred %.5f'%((1-M/Ms)/mu**2,pr))
# 4. B: numbers
z=(np.arange(200000)+.5)/200000*2*pi; U=1-np.cos(z)
for e in (1.,-.4): Y=1+e*U; print('B',e,'c_in^2 %.4f'%(np.sqrt(U*Y).sum()/np.sqrt(U/Y).sum()),'Pmax/mu %.3f'%(np.sqrt(2*U/np.maximum(Y-min(1,Y.min()),1e-12)).mean()*2*pi))
