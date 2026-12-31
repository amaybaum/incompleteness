import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import sici
Si=sici(np.pi/2)[0]
def run(d,c):  # c=1 lattice, c=0 control
    Q=lambda z:np.sinc(c*d*z/2/np.pi)**2
    q=lambda y:(np.sinh(d*y/2)/(d*y/2))**2 if c and y>1e-9 else 1.
    o=dict(method='DOP853',rtol=1e-11,atol=1e-13)
    m=solve_ivp(lambda y,v:v*v-q(y),[30,0],[q(30)**.5],**o).y[0,-1]
    z0=np.pi/d; p=Q(z0)**.5
    Y=solve_ivp(lambda z,y:[y[1],-Q(z)*y[0],-y[0]/z],[z0,1e-7],
                [p**-.5,1j*p**.5,0j],**o).y[:,-1]
    x=Y[0]-1e-7*Y[1]
    return 1/m/abs(x)**2-1, 2/np.pi*((Y[2]/x).imag+1e-7*(Y[1]/x).imag)-1
for d in (.02,.03,.05,.07,.1,.14,.2):
    s=-d/4*np.sin(4*Si/d); t=s-d/np.sqrt(2*np.pi)*np.cos(2*Si/d)
    print(d,*run(d,1),s,t,*run(d,0),2/np.pi*sici(np.pi/d)[0]-1)
