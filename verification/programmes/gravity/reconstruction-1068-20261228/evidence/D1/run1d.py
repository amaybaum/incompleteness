import numpy as np
import sys
DIV=int(sys.argv[1]); n=512; Lx=80.; dx=Lx/n; x=np.arange(n)*dx; kx=2j*np.pi*np.fft.fftfreq(n,dx); kx[n//2]=0
filt=(np.abs(kx.imag)<np.abs(kx.imag).max()*2/3)
d=lambda f: np.fft.ifft(kx*np.fft.fft(f)).real
F=lambda f: np.fft.ifft(filt*np.fft.fft(f)).real
ms=np.array([4.,8.,0.])
def ham(S,s,k):
    f,p,A,P=S[:3],S[3:6],S[6],S[7]; g=np.array([d(a) for a in f]); v=(p-A*g)/(1-A*A)
    e=.5*(p-A*g)**2/(1-A*A)+.5*g*g+.5*ms[:,None]**2*f*f
    return g,v,e,s*k*P*P/2
def rhs(S,s,k):
    f,p,A,P=S[:3],S[3:6],S[6],S[7]; g,v,_,_=ham(S,s,k); c=g-A*v
    return np.array([*v,*[F(d(c[i]))-ms[i]**2*f[i] for i in range(3)],s*k*P,F((v*c).sum(0))])
def run(s,k,T=6.):
    S=np.zeros((8,n)); b=lambda c,w: np.exp(-(x-c)**2/2/w**2)
    S[0]=.7*b(30,2.5)/2; S[4]=0; S[3]=0
    S[1]=.5*b(50,2.5)/2                      # kinds 4 and 8 at rest
    g=b(12,2.)*np.cos(3*(x-12)); S[2]=.5*g; S[5]=-.5*d(g)  # right-moving radiation
    P=np.zeros(n)
    for _ in range(200):
        S[7]=P; *_,e,fe=ham(S,s,k); h=e.sum(0)+fe; r=h-h.mean(); q=np.fft.fft(r); q[1:]=np.where(kx[1:]!=0,q[1:]/np.where(kx[1:]==0,1,kx[1:]),0); q[0]=0; P=np.fft.ifft(q).real
    S[7]=P; 
    def rep(S):
        *_,e,fe=ham(S,s,k); h=e.sum(0)+fe; G=h-d(S[7]); mom=-(S[3:6]*np.array([d(a) for a in S[:3]])).sum()*dx-(S[7]*d(S[6])).sum()*dx
        cen=[(x*e[i]).sum()/e[i].sum() for i in(0,1)]
        return h.sum()*dx,e.sum()*dx,fe.sum()*dx,mom,G.max()-G.min(),cen
    dt=dx/DIV; N=int(T/dt); r0=rep(S); g0=s*k*S[7]; *_,e,_=ham(S,s,k); pred=[(g0*e[i]).sum()/e[i].sum() for i in(0,1)]
    for _ in range(N):
        a=rhs(S,s,k);b_=rhs(S+dt/2*a,s,k);c=rhs(S+dt/2*b_,s,k);e_=rhs(S+dt*c,s,k); S=S+dt/6*(a+2*b_+2*c+e_)
    r1=rep(S); t=N*dt
    print(f"s={s:+d} k={k}: total {r0[0]:.6f}->{r1[0]:.6f} matter {r0[1]:.5f}->{r1[1]:.5f} field {r0[2]:.5f}->{r1[2]:.5f} momentum {r0[3]:.6f}->{r1[3]:.6f} constraint spread {r0[4]:.1e}->{r1[4]:.1e} max|A|={abs(S[6]).max():.3f}")
    print("   accelerations kinds 4, 8:",[round(2*(r1[5][i]-r0[5][i])/t**2,6) for i in(0,1)],"predicted (mean A')",[round(p,6) for p in pred],flush=True)
run(1,.004); run(-1,.004); run(-1,.008)
