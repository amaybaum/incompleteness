"""Two kinds of rotors on a cubic net. Energy p1^2/2 + p2^2/2 - J1 cos(d th1) - J2 cos(d th2)
 - G cos(d th1) cos(d th2)  [both kinds act on each other, neither turns into the other]
 - K cos(th1-th2)           [the kinds turn into each other]. Speeds of long waves in the warm state."""
import numpy as np, sys
def force(a,b,J1,J2,G,K):
    f=-K*np.sin(a-b); g=-f
    for ax in range(3):
        da=np.roll(a,-1,ax)-a; db=np.roll(b,-1,ax)-b
        sa,ca,sb,cb=np.sin(da),np.cos(da),np.sin(db),np.cos(db)
        ja=sa*(J1+G*cb); jb=sb*(J2+G*ca)
        f=f+ja-np.roll(ja,1,ax); g=g+jb-np.roll(jb,1,ax)
    return f,g
def run(J1,J2,G,K,T,L=12,dt=.08,warm=1500,steps=15000,seed=1):
    r=np.random.default_rng(seed); a=np.zeros((L,)*3); b=a.copy(); s=(2*T)**.5   # half of it goes into the angles
    p=r.normal(0,s,a.shape); q=r.normal(0,s,a.shape); p-=p.mean(); q-=q.mean(); rec=[]
    x=np.exp(2j*np.pi*np.arange(L)/L); f,g=force(a,b,J1,J2,G,K)
    for n in range(warm+steps):
        p+=dt/2*f; q+=dt/2*g; a+=dt*p; b+=dt*q; f,g=force(a,b,J1,J2,G,K); p+=dt/2*f; q+=dt/2*g
        if n>=warm and n%3==0:
            rec.append([(p.mean((1,2))*x).sum(),(p.mean((0,2))*x).sum(),(p.mean((0,1))*x).sum(),(q.mean((1,2))*x).sum(),(q.mean((0,2))*x).sum(),(q.mean((0,1))*x).sum()])
    z=np.array(rec); k=2*np.sin(np.pi/L); w=2*np.pi*np.fft.fftfreq(len(z),3*dt)
    def spec(c): return (abs(np.fft.fft(c*np.hanning(len(z))[:,None],axis=0))**2).sum(1)
    def peak(c,lo,hi):
        S=spec(c); m=(abs(w)/k>lo)&(abs(w)/k<hi); return (S[m]*abs(w[m])).sum()/S[m].sum()/k
    return z,k,w,spec,peak,(p.var()+q.var())/2
def lines(z,k,w,spec):
    """strongest line in the spectrum of kind 1 and of kind 2 (velocity units)"""
    out=[]
    for c in (z[:,:3],z[:,3:]):
        S=spec(c); v=abs(w)/k; e=np.arange(0,4,.04); h=np.array([S[(v>=u)&(v<u+.04)].sum() for u in e]); i=h.argmax()
        j=slice(max(i-2,0),i+3); out.append(round(float((h[j]*(e[j]+.02)).sum()/h[j].sum()),3))
    return out
if __name__=='__main__':
    for T in (.05,.3):
        for G,K in ((0,0),(.5,0),(0,3.),(.5,3.)):
            z,k,w,spec,peak,T1=run(1.5,.4,G,K,T); c1,c2=(1.5+G)**.5,(.4+G)**.5
            print('T',round(T1,3),'G',G,'K',K,'kind 1, kind 2:',lines(z,k,w,spec),'cold values:',[round(c1,3),round(c2,3)] if K==0 else round(((1.9+2*G)/2)**.5,3),flush=True)
