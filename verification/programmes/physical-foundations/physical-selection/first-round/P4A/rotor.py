import numpy as np,time,sys
def run(T,L=10,dt=0.08,steps=6000,seed=1):
    r=np.random.default_rng(seed); V=L**3
    th=np.zeros((L,)*3); p=r.normal(0,np.sqrt(T),(L,)*3)
    def frc(t): return sum(np.sin(np.roll(t,s,a)-t) for a in range(3) for s in(1,-1))
    # Langevin warm-up, then pure energy-conserving run
    f=frc(th)
    for i in range(1500):
        p+=dt/2*f; th+=dt*p; f=frc(th); p+=dt/2*f
        p=p*.95+np.sqrt(T*(1-.95**2))*r.normal(size=p.shape)
    p-=p.mean(); x=np.arange(L); out=[];cs=[]
    ph=[np.exp(2j*np.pi*x/L).reshape([-1 if a==b else 1 for b in range(3)]) for a in range(3)]
    ss=[]
    for i in range(steps):
        p+=dt/2*f; th+=dt*p; f=frc(th); p+=dt/2*f
        out.append([(np.sin(th-np.angle(np.exp(1j*th).mean()))*q).mean() for q in ph])
        if i%20==0:
            cs.append(np.mean([np.cos(np.roll(th,1,a)-th).mean() for a in range(3)]))
            ss.append(np.mean([np.sin(np.roll(th,1,a)-th).sum()**2 for a in range(3)]))
    kin=(p**2).mean()
    ups=np.mean(cs)-np.mean(ss)/(T*V)
    z=np.array(out);z=z-z.mean(0); n=len(z)
    S=(abs(np.fft.fft(z*np.hanning(n)[:,None],8*n,axis=0))**2).sum(1); w=2*np.pi*np.fft.fftfreq(8*n,dt)
    S=S[1:4*n]+S[:-4*n:-1]; w=w[1:4*n]
    k2=2*(1-np.cos(2*np.pi/L)); w0=np.sqrt(k2); m=(w>.3*w0)&(w<1.5*w0)
    wp=(w*S)[m].sum()/S[m].sum(); wpk=w[m][S[m].argmax()]
    return kin,np.mean(cs),ups,wpk/np.sqrt(k2)
if __name__=="__main__":
    t=time.time()
    for T in(.05,.5,1.0,1.5):
        k,c,u,v=run(T); print("T=%.2f kinetic T %.3f <cos> %.3f stiffness %.3f sqrt %.3f measured speed %.3f"%(T,k,c,u,np.sqrt(max(u,0)),v),round(time.time()-t,1),flush=True)
