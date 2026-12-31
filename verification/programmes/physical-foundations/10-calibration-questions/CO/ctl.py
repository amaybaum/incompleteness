"""Control for thread A. Chiral field phi, norm form  i(phi*, phi'),  units c=1:
   i w phi = W phi' + g phi''',  W = 1+v,  g = eps^2/24  (leading lattice term of (2/eps) sin(k eps/2)).
   Zero frequency: g rho'' + W rho = 0, rho = phi', rho decays inside.
   b0 = 2 K A^2 / (W+ C^2), A = int rho (oscillation removed), C = amplitude, K = sqrt(W+/g)."""
import numpy as np
from scipy.integrate import solve_ivp
def flow(a,s1,s3):
    return lambda x: np.tanh(a*x)*(1+s1*np.tanh(a*x)+s3*np.tanh(a*x)**3)
def b0(a,s1,s3,g):
    W=flow(a,s1,s3); xl=-min(19/a, 6*(g/a)**(1/3)+30*np.sqrt(g)/0.5+12/a); xr=20/a
    q=np.sqrt(-W(xl)/g)
    r=solve_ivp(lambda x,y:[y[1],-W(x)*y[0]/g,y[0]],[xl,xr],[1,q,1/q],method='DOP853',rtol=1e-12,atol=1e-14*1)
    f,d,A=r.y[:,-1]; Wp=W(xr); K=np.sqrt(Wp/g)
    A=A+d/K**2; C2=f*f+(d/K)**2
    return 2*K*A*A/(Wp*C2)
def ratio(a,s1,s3,g,w):
    """finite w: solution without partner inside, backward projection outside"""
    W=flow(a,s1,s3); xl=-min(19/a,6*(g/a)**(1/3)+30*np.sqrt(g)/0.5+12/a); xr=20/a
    rt=np.roots([-g,0,W(xl),-w]).astype(complex)       # w = W k - g k^3
    k=rt[np.argmin(rt.imag)]                           # exp(ikx) decays to the left for Im k<0
    y0=np.array([1,1j*k,-k*k],complex)
    r=solve_ivp(lambda x,y:[y[1],y[2],(1j*w*y[0]-W(x)*y[1])/g],[xl,xr],y0,method='DOP853',rtol=1e-12,atol=1e-14)
    ks=np.sort(np.roots([-g,0,W(xr),-w]).real); M=np.array([[(1j*q)**n for q in ks] for n in range(3)])
    c=np.linalg.solve(M,r.y[:,-1]); J=np.abs(c)**2*ks*(W(xr)-3*g*ks**2)
    return abs(J[0]/J[2]), J.sum()/abs(J).max()        # k<0 over k>0 incoming, total flux
print('tanh flow: b0*kappa/2pi  against coth(pi p), p=1/(2 a sqrt g)')
for h in (0.2,0.33,0.5,1.0):                           # h = a sqrt g
    print(h, b0(1,0,0,h*h)/(2*np.pi), 1/np.tanh(np.pi/(2*h)))
print('flows with a third derivative term: shift/(g a^2) against -4 c2/a^2 = 4(s1^3+s3)')
for s1,s3 in ((0,.3),(.3,0),(0,-.3),(.3,-.027)):
    print(s1,s3,[round((b0(1,s1,s3,h*h)/(2*np.pi)-1)/h**2,5) for h in (.2,.14,.1)], 4*(s1**3+s3))
print('finite frequency: -ln R * a/(2 pi w), flux check')
for s1,s3,h in ((0,0,.2),(0,.3,.2),(0,0,1.0)):
    z=b0(1,s1,s3,h*h)/(2*np.pi)
    for w in (.1,.03,.01):
        R,J=ratio(1,s1,s3,h*h,w); print(s1,s3,h,w,round(-np.log(R)/(2*np.pi*w),6),'limit',round(z,6),'flux %.0e'%J)
