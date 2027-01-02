import numpy as np
from w2 import S
rng=np.random.default_rng(1); N=4096;R=18;dt=.1;mu=.5;T=60;ns=int(T/dt)
q=2*np.pi*np.fft.fftfreq(N); w=np.sqrt(mu*mu+4*np.sin(q/2)**2)
wl=2/dt*np.arcsin(w*dt/2)
def lap(u):return np.roll(u,1,-1)+np.roll(u,-1,-1)-2*u
Ks=[0,int(round(.3*N/2/np.pi)),int(round(.6*N/2/np.pi))]; x=np.arange(N)
for case in 'BT':
  n=np.ones(N) if case=='B' else mu/w
  for M,fr in ((.5,.01),(1.,.01),(1.,.004)):
    # choose h2 so that S(0)=.03 M^2
    h2=fr*M*M/S(0,mu,M,1,case); h=np.sqrt(h2); res=[]
    for r in range(R):
        A=np.fft.fft(rng.normal(size=N))*np.sqrt(n/w/2);B=np.fft.fft(rng.normal(size=N))*np.sqrt(n/w/2)
        # real stationary Gaussian field: sum of right and left movers
        z=(rng.normal(size=N)+1j*rng.normal(size=N))*np.sqrt(N*n/w/2)
        F=lambda t:(lambda y:(y+np.conj(np.roll(y[::-1],1)))/np.sqrt(2))(z*np.exp(-1j*wl*t))
        f0=np.fft.ifft(F(0)).real;f1=np.fft.ifft(F(dt)).real
        if r==0: var=np.var(f0),np.mean(n/w)
        g0=[];g1=[]
        for sg in (1,-1):
            for j in Ks:
                k=2*np.pi*j/N;W=2/dt*np.arcsin(np.sqrt(M*M+4*np.sin(k/2)**2)*dt/2)
                g0.append(np.exp(1j*k*x));g1.append(np.exp(1j*k*x-1j*W*dt))
        g0=np.array(g0);g1=np.array(g1);H=np.repeat([h,-h],3)[:,None];ph=np.conj(g0);amp=[]
        for s in range(ns):
            f2=2*f1-f0+dt*dt*(lap(f1)-mu*mu*f1); g2=2*g1-g0+dt*dt*(lap(g1)-M*M*g1-H*f1*g1)
            f0,f1,g0,g1=f1,f2,g1,g2; amp.append((ph*g1).mean(1))
        res.append(np.array(amp))
    res=np.array(res);t=(np.arange(ns)+2)*dt
    def fit(a):
        out=[]
        for i in range(3):
            k=2*np.pi*Ks[i]/N;W=2/dt*np.arcsin(np.sqrt(M*M+4*np.sin(k/2)**2)*dt/2)
            y=(a[:,i]+a[:,i+3])*np.exp(1j*W*t); p=np.unwrap(np.angle(y)); sl=np.polyfit(t[50:],p[50:],1)[0]
            out.append(sl*2*W)   # = S measured  (Omega' = W - S/2W)
        return np.array(out)
    m=fit(res.mean(0)); jk=np.array([fit(np.delete(res,r,0).mean(0)) for r in range(R)])
    err=np.sqrt((R-1)/R*((jk-jk.mean(0))**2).sum(0))
    pr=np.array([S(2*np.pi*j/N,mu,M,h2,case) for j in Ks])
    print(case,'M',M,'var',var,'S sim',m.round(5),'+-',err.round(5),'pred',pr.round(5))
    print('   S(K)/S(0) sim',(m/m[0]).round(3),'pred',(pr/pr[0]).round(3),flush=True)
