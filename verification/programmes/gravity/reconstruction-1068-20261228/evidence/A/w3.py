# World 3: n sites, signal at site 0. RK4 for (x,y); absorption at x<1; H kept.
import numpy as np
h=lambda a,q:a+q*q/(2*a)
K=2.0; n=6; rng=np.random.default_rng(1)
def H(v,a,q,x,y):
    D=-x*y; r=q/a
    return h(a+D/K,q) if v=='a' else h(a,q)+D/(1+r)
def rhs(v,a,q,x,y):
    e=1e-6; f=lambda X,Y:H(v,a,q,X,Y)
    return (f(x,y+e)-f(x,y-e))/(2*e), -(f(x+e,y)-f(x-e,y))/(2*e)
def run(v,A,Q,D0):
    a=A/n;q=Q/n;x=20.0;y=-D0/x;dt=0.02;t=0;xs=[];ts=[];H0=H(v,a,q,x,y)
    while x>1:
        xs.append(x);ts.append(t);z=np.array([x,y]);g=lambda z:np.array(rhs(v,a,q,*z))
        k1=g(z);k2=g(z+dt/2*k1);k3=g(z+dt/2*k2);k4=g(z+dt*k3);x,y=z+dt/6*(k1+2*k2+2*k3+k4);t+=dt
    kap=-np.polyfit(ts,np.log(xs),1)[0]
    lo,hi=a,a*1.5     # new a0 with h(a0,q)=H0
    for _ in range(200):
        m=(lo+hi)/2; (lo,hi)=(m,hi) if h(m,q)<H0 else (lo,m)
    dA=lo-a; Ein=H0-h(a,q); E1=n*h((A+dA)/n,q)-n*h(a,q)
    return kap,dA,Ein,Ein-E1
for v in 'ab':
    print('version',v)
    for _ in range(6):
        A=rng.uniform(6,40);Q=A*rng.uniform(0.1,1.2)
        out=[run(v,A,Q,D) for D in (2e-2,1e-2)]
        k,dA,Ein,heat=out[1]
        print("A %.2f Q/A %.3f kappa %.5f K_eff %.5f heat/dA^2 %.5f %.5f"%(A,Q/A,k,Ein/(k*dA),out[0][3]/out[0][1]**2,heat/dA**2))
