import numpy as np
def solve(m1,mu,k,a,n=3000,R=11.):
    r1=m1/(4*np.pi/3); r2=mu/(4*np.pi/3*(10.5**3-9.5**3)); z=np.zeros(3)
    for p0,b in((1e-5,1),(1,9.5),(9.5,10.5),(10.5,R)):
        c=r1 if b==1 else r2 if p0==9.5 else 0.; h=(b-p0)/n
        f=lambda r,y:np.array([y[1]/r**2,r*r*k*c-a*(y[1]/r)**2,4*np.pi*r*r*c*np.exp(y[0])*(b==1)])
        for i in range(n):
            r=p0+i*h;p=f(r,z);q=f(r+h/2,z+h/2*p);s=f(r+h/2,z+h/2*q);t=f(r+h,z+h*s);z=z+h/6*(p+2*q+2*s+t)
    q=a*z[1]/R**2; w=1/(1+q*R); sh=np.log(w)/a-z[0]; B=(1-w)*R
    return 4*np.pi*B/(a*k), z[2]*np.exp(sh)/m1
for a in(.25,.5,1.):
  for mu in(0,40.):
    E,N=solve(1.,mu,.5,a); e=1e-3; dE=(solve(1+e,mu,.5,a)[0]-solve(1-e,mu,.5,a)[0])/(2*e)
    print(f"a={a} mu={mu}: E={E:.5f} dE/dm={dE:.5f} mean N={N:.5f} ratio={dE/N:.5f}",flush=True)
