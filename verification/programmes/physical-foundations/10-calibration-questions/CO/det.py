# central detector in de Sitter (kappa=1), lattice (sine) dispersion, spacing d. Zero-frequency slope b0/2pi = (2/pi) Im(c/f0),
# f=chi*T, c=-int ln z f' dz. Exact control: chi=e^{iz} gives 1.
import numpy as np, sys
from scipy.integrate import solve_ivp
from concurrent.futures import ProcessPoolExecutor
def G(z,d): return np.sinc(z*d/2/np.pi)
def run(a):
    d,kind,frac=a; z0=np.pi/d
    if kind=='control': g=lambda z:1.0
    else: g=lambda z:G(z,d)
    # WKB start: W from iterated adiabatic series (order 0 = instantaneous ground state with W'=0)
    zs=z0*frac
    if kind=='adiab':
        zz=zs+np.linspace(-.35,.35,29)*zs*.5; lg=np.array([g(z) for z in zz]); s=zz/zs-1
        W=lg.copy()
        for _ in range(3):
            p=np.polynomial.Chebyshev.fit(zz,W**-.5,16); W=np.sqrt(lg**2+p.deriv(2)(zz)/p(zz))
        pw=np.polynomial.Chebyshev.fit(zz,W,16); w0=pw(zs); w1=pw.deriv()(zs)
    else: w0=g(zs); w1=0.
    y=1/np.sqrt(w0)+0j; yp=(1j*w0-w1/(2*w0))*y
    b=zs; a0=.1*zs
    def T(z):
        t=np.clip((z-a0)/(b-a0),0,1); return 1-t**5*(126-420*t+540*t**2-315*t**3+70*t**4), -630*t**4*(1-t)**4/(b-a0)
    def f(z,q):
        t,t1=T(z); return [q[1],-g(z)**2*q[0],np.log(z)*(q[1]*t+q[0]*t1)]
    zend=1e-9
    s=solve_ivp(f,[zs,zend],[y,yp,0j],method='DOP853',rtol=1e-12,atol=1e-14).y[:,-1]
    # c=-int_0^{zs} ln z f' dz ; integration ran downward so s[2] = -int ; tail below zend negligible
    al=(s[0]+s[1]/1j)/2; be=(s[0]-s[1]/1j)/2
    slope=(2/np.pi)*(s[2]/s[0]).imag
    pred=((al-be)/(al+be)).real
    return d,kind,frac,slope-1,pred-1,abs(be/al)
jobs=[(d,k,1. if k!='adiab' else .6) for d in (.2,.14,.1,.07,.05,.035,.025) for k in ('control','edge','adiab')]
if __name__=='__main__':
    with ProcessPoolExecutor(4) as ex:
        for r in ex.map(run,jobs): 
            d=r[0]; print('d=%.3f %-8s slope-1=% .3e  formula-1=% .3e  |b/a|=%.2e  | /d=% .4f /d^2=% .4f'%(d,r[1],r[3],r[4],r[5],r[3]/d,r[3]/d/d),flush=True)
