# Counterexample run: vector field with POSITIVE energy (s=+1) + scalar sigma with positive energy, mass m e^{g sigma}. d=1, own code (finite differences, 4th order).
import numpy as np
n=800;Lx=80.;dx=Lx/n;x=np.arange(n)*dx
d=lambda f:(8*(np.roll(f,-1,-1)-np.roll(f,1,-1))-(np.roll(f,-2,-1)-np.roll(f,2,-1)))/(12*dx)
kk=2*np.pi*np.fft.fftfreq(n,dx);dk=(8*np.sin(kk*dx)-np.sin(2*kk*dx))/(6*dx)
def inv(r):
    q=np.fft.fft(r-r.mean());o=np.zeros_like(q);m=np.abs(dk)>1e-9;o[m]=q[m]/(1j*dk[m]);return np.fft.ifft(o).real
ms=np.array([3.,4.])
def dens(S,k,g):
    f,p,A,P=S[:3],S[3:6],S[6],S[7];fx=d(f);v=(p-A*fx)/(1-A*A);M=ms[:,None]**2*np.exp(2*g*f[2])
    h=.5*(1-A*A)*v**2+.5*fx**2;h[:2]+=.5*M*f[:2]**2
    return fx,v,M,h,k*P*P/2
def rhs(S,k,g):
    f,p,A,P=S[:3],S[3:6],S[6],S[7];fx,v,M,h,_=dens(S,k,g);c=fx-A*v;pd=d(c)
    pd[:2]-=M*f[:2];pd[2]-=g*(M*f[:2]**2).sum(0)
    return np.array([*v,*pd,k*P,(v*c).sum(0)])
def run(k,g,T=9.):
    S=np.zeros((8,n));b=lambda c:np.exp(-(x-c)**2/2/2.**2)
    S[0]=.4*b(32);S[1]=.3*b(48)
    for _ in range(60):
        *_,M,h,fe=dens(S,k,g);src=g*(M*S[:2]**2).sum(0);S[2]=.5*S[2]+.5*inv(inv(src));S[2]-=S[2].mean()
        h=h.sum(0)+k*S[7]**2/2;S[7]=.5*S[7]+.5*inv(h)
    def rep():
        *_,h,fe=dens(S,k,g);tot=h.sum(0)+fe;G=tot-d(S[7]);w=[(x*h[i]).sum()/h[i].sum() for i in(0,1)]
        return tot.sum()*dx,G,w[1]-w[0],tot.min(),h[0].sum()*dx,h[1].sum()*dx
    r0=rep();dt=dx/4
    for _ in range(int(T/dt)):
        a=rhs(S,k,g);b1=rhs(S+dt/2*a,k,g);c=rhs(S+dt/2*b1,k,g);e=rhs(S+dt*c,k,g);S=S+dt/6*(a+2*b1+2*c+e)
    r=rep();print(f"kappa={k} g^2={g*g:.3f}: E {r0[0]:.5f}->{r[0]:.5f}; drift of (h-divPi) max {abs(r[1]-r0[1]).max():.1e}; separation {r0[2]:.4f}->{r[2]:.4f}; least energy density {min(r0[3],r[3]):.1e}; max|A| {abs(S[6]).max():.3f}",flush=True)
run(.004,0.);run(.004,.012**.5);run(.004,.024**.5)
