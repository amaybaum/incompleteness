import numpy as np
# s=-1 static: Lap u = k rho - u'^2/2, N=e^u, u(inf)=0; ball mass m1 radius 1, shell mass mu in 9.5..10.5
def solve(m1,mu,k,n=4000,R=11.):
    r1=m1/(4*np.pi/3); r2=mu/(4*np.pi/3*(10.5**3-9.5**3)); z=np.zeros(4) # u, r^2u', m-weighted e^{u/2}, e^{u}(ball)
    for a,b in((1e-5,1),(1,9.5),(9.5,10.5),(10.5,R)):
        c=r1 if b==1 else r2 if a==9.5 else 0.; h=(b-a)/n
        f=lambda r,y:np.array([y[1]/r**2,r*r*k*c-.5*(y[1]/r)**2,4*np.pi*r*r*c*np.exp(y[0]/2),4*np.pi*r*r*c*np.exp(y[0])*(b==1)])
        for i in range(n):
            r=a+i*h;p=f(r,z);q=f(r+h/2,z+h/2*p);s=f(r+h/2,z+h/2*q);t=f(r+h,z+h*s);z=z+h/6*(p+2*q+2*s+t)
    q=z[1]/R**2/2; w=1/(1+q*R); sh=2*np.log(w)-z[0]; B=(1-w)*R
    return 8*np.pi*B/k, z[2]*np.exp(sh/2), z[3]*np.exp(sh)/m1, np.exp(sh)
for k in(.5,2.):
  for mu in(0,10.,40.):
    E,Q,Nav,N0=solve(1.,mu,k); e=1e-3; dE=(solve(1+e,mu,k)[0]-solve(1-e,mu,k)[0])/(2*e)
    print(f"k={k} mu={mu}: E={E:.6f} sum m sqrtN={Q:.6f} bare={1+mu} dE/dm(ball)={dE:.6f} mean N in ball={Nav:.6f} N(centre)={N0:.6f}",flush=True)
for mu in(1e2,1e4,1e6):
    E,_,_,N0=solve(1e-9,mu,.5,n=8000); print(f"k=.5 shell mass {mu:.0e}: k*E/8pi={.5*E/8/np.pi:.5f} (bound: outer radius 10.5) N(centre)={N0:.2e}",flush=True)
