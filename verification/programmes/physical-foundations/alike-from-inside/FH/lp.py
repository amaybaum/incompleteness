"""FH 1: body X+, helper at angle phi, gentle ZZ, helper read in X, half turn if '-'. Rules give the body's averages along m(psi) in the XY plane: h(cos psi)h(cos phi) + h(sin psi)h(sin phi).
Is there a spread of arrows that shows these averages? Best spread by non-negative least squares (own active-set routine); given is its root mean square miss over 24 directions; arrows from a grid on the half sphere z>=0 (z and -z look the same for m in the plane)."""
import numpy as np
T=np.pi/180
arr=np.array([(np.cos(b*T)*np.cos(a*T),np.cos(b*T)*np.sin(a*T)) for b in range(0,91,6) for a in np.arange(0,360,3 if b==0 else 6)])
psi=np.arange(0,180,7.5)*T; m=np.array([np.cos(psi),np.sin(psi)]).T
def nnls(A,y):
    n=A.shape[1]; on=np.zeros(n,bool); x=np.zeros(n)
    for _ in range(300):
        g=A.T @ (y-A @ x); g[on]=-1; j=int(np.argmax(g))
        if g[j]<1e-11: break
        on[j]=True
        while True:
            z=np.zeros(n); z[on]=np.linalg.lstsq(A[:,on],y,rcond=None)[0]
            if z[on].min()>-1e-13: x=np.maximum(z,0); break
            bad=on&(z<=0); t=np.min(x[bad]/(x[bad]-z[bad]+1e-300)); x=x+t*(z-x); on&=x>1e-13; x[~on]=0
            if not on.any(): break
    return x
def miss(h,phi):
    M=h(np.clip(m @ arr.T,-1,1)); y=h(np.cos(psi))*h(np.cos(phi))+h(np.sin(psi))*h(np.sin(phi))
    x=nnls(np.vstack([M,30*np.ones(len(arr))]),np.r_[y,30]); x/=x.sum(); return np.sqrt(np.mean((M @ x-y)**2))
mix=lambda b:(lambda c:(1-b)*c+b*(5*c**3-3*c)/2)
P={'linear c':lambda c:c,'1+3, weight +0.05':mix(.05),'1+3, weight +0.15':mix(.15),'1+3, weight -0.05':mix(-.05),'1+3, weight -0.15':mix(-.15),'majority of three (3c-c^3)/2':lambda c:(3*c-c**3)/2,
 'half c + half c^3':lambda c:(c+c**3)/2,'angle law 1-2 angle/pi':lambda c:1-2*np.arccos(c)/np.pi,'cube c^3':lambda c:c**3,'fifth power':lambda c:c**5,'sine of angle law (steep)':lambda c:np.sin(np.pi*c/2),'near threshold tanh(5c)':lambda c:np.tanh(5*c)/np.tanh(5)}
if __name__=="__main__":
    print("profile".ljust(32),"S of agreement couple | smallest miss at phi = 6, 15, 30, 45 degrees")
    for n,h in P.items():
        th=np.linspace(0,np.pi/2,2001); S=np.max(3*h(np.cos(th))-h(np.cos(3*th)))
        print(n.ljust(32),f"{S:.3f} |",' '.join(f"{miss(h,f*T):.5f}" for f in (6,15,30,45)))
