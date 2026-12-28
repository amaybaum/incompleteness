import numpy as np
rng=np.random.default_rng(7)
# D: closed polygon-line of n places in flat 1+1 (t,x), periodic in x; push along unit normal to chord of neighbours
n=12;W=float(n);eta=np.array([-1.,1.])
X0=np.stack([.25*rng.normal(size=n)*.6,np.arange(n)+.15*rng.normal(size=n)],1)
def geo(X):
    c=np.roll(X,-1,0)-np.roll(X,1,0);c[0,1]+=W;c[-1,1]+=W
    l=np.sqrt(c[:,1]**2-c[:,0]**2);t=c/l[:,None];return t,t[:,::-1]
def flow(X,N,s,m=20):
    h=s/m;f=lambda X:N[:,None]*geo(X)[1]
    for _ in range(m):
        a=f(X);b=f(X+h/2*a);c=f(X+h/2*b);d=f(X+h*c);X=X+h/6*(a+2*b+2*c+d)
    return X
N=rng.uniform(.3,1,n);M=rng.uniform(.3,1,n)
for s in(.1,.05,.025):
    A=flow(flow(X0,N,s),M,s);B=flow(flow(X0,M,s),N,s);d=(A-B)/s**2;t,u=geo(X0)
    tan=(d*eta*t).sum(1);nor=-(d*eta*u).sum(1)
    # formula: delta n_y along t: n_y = swap(t_y); dn = t*(-(dc . n))... tangential: t.(dn)= -(n.dt)= -(n.dc)/l
    c=np.roll(X0,-1,0)-np.roll(X0,1,0);c[0,1]+=W;c[-1,1]+=W;l=np.sqrt(c[:,1]**2-c[:,0]**2)
    def dn(N):
        v=N[:,None]*u;dc=np.roll(v,-1,0)-np.roll(v,1,0);return -(dc*eta*u).sum(1)/l
    # M n(X+sN n)-M n(X) minus swap
    f=M*dn(N)-N*dn(M)
    print("D step",s,"tangential max %.4f"%abs(tan).max(),"normal max %.5f"%abs(nor).max(),"formula diff %.5f"%abs(tan-f).max(),"min gap between places %.2f"%l.min())
# E: their slice example; rounding on/off, push size, reading window
def ex(eps,rnd,H,Lg=1e6,n=200001):
    s=np.linspace(0,2*np.pi,n);r=np.rint if rnd else (lambda x:x)
    u=r(Lg*(s+.4*np.sin(s))/(2*np.pi));v=r(-Lg*(s-.3*np.cos(s))/(2*np.pi));N=eps*Lg*(1.2+np.sin(s));M=eps*Lg*(1.2+np.cos(2*s));h=s[1]
    def der(f):
        p=np.concatenate([f[-1-H:-1]-(f[-1]-f[0]),f,f[1:H+1]+(f[-1]-f[0])]);return (p[2*H:]-p[:-2*H])/(2*H*h)
    bad=0
    def push(u,v,A):
        nonlocal bad
        a=der(u);b=-der(v);bad+=int((a<=0).sum()+(b<=0).sum());a=np.maximum(a,1e-9);b=np.maximum(b,1e-9)
        return r(u+A*np.sqrt(a/b)),r(v+A*np.sqrt(b/a))
    P=push(*push(u,v,N),M);Q=push(*push(u,v,M),N);u0=Lg*(1+.4*np.cos(s))/(2*np.pi);v0=Lg*(1+.3*np.sin(s))/(2*np.pi)
    d=((P[0]-Q[0])-(P[1]-Q[1]))/(u0+v0);f=(M*np.gradient(N,s)-N*np.gradient(M,s))/(u0*v0)
    e=min(abs(d-f).max(),abs(d+f).max());print("E eps",eps,"round",rnd,"window",H,"formula max %.1f cells, rel diff %.3f, folded reads %d"%(abs(f).max()*Lg/6.28,e/abs(f).max(),bad))
ex(.01,True,200);ex(.01,False,200);ex(.005,False,200);ex(.0025,False,200);ex(.02,False,200);ex(.01,True,1);ex(.01,True,5)
