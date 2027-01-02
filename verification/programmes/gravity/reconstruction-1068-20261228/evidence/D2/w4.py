import numpy as np
rng=np.random.default_rng(2);N=256;R=60;J=.7;g=1.
k=2*np.pi*np.fft.fftfreq(N)
def run(d,T):
    z=(rng.normal(size=(R,N))+1j*rng.normal(size=(R,N)))/np.sqrt(2)
    p=np.fft.ifft(z*np.sqrt(1+.8*np.cos(k)))*np.sqrt(N)
    c,s=np.cos(J*d),1j*np.sin(J*d);o=[]
    N0=np.sum(abs(p)**2)
    for i in range(int(round(T/d))+1):
        t=i*d
        if min(abs(t-x) for x in (0,2,5,10,20,50,100,200,400))<d/2:
            o.append((round(t),round((np.mean(np.conj(p)*np.roll(p,-1,1)).real/np.mean(abs(p)**2)),4)))
        a,b=p[:,0::2],p[:,1::2];a,b=c*a+s*b,s*a+c*b
        a2=np.roll(a,-1,1);b,a2=c*b+s*a2,s*b+c*a2;a=np.roll(a2,1,1)
        p[:,0::2]=a;p[:,1::2]=b
        p*=np.exp(-1j*g*d*(p.real**2+p.imag**2))
    f=np.mean(abs(np.fft.fft(p,axis=1))**2,0)/N
    print('d',d,'c1(t):',[(t,float(v)) for t,v in o],'N drift %.1e'%(np.sum(abs(p)**2)/N0-1),
      'n(k) in 8 bands',np.round(np.sort_complex(f*0+0).real[:0],2),np.round([f[(abs(k)>=np.pi*j/8)&(abs(k)<np.pi*(j+1)/8)].mean() for j in range(8)],3),flush=True)
run(1.,400);run(.1,400)
