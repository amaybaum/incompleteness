import numpy as np
L=48;R=10;k=2*np.pi*np.fft.fftfreq(L);c=np.cos(k);K=(c[:,None,None]+c[None,:,None]+c[None,None,:])/3
Ph=.5+.5*K;bh=np.fft.fft((np.arange(L)<R)*1.);B=bh[:,None,None]*bh[None,:,None]*bh[None,None,:]
for seed in(0,1):
    for t0 in(0,100):
        r=np.random.default_rng(seed);e=r.integers(0,2,(L,)*3)*1.;e-=e.mean();E=np.fft.fftn(e);a=E*0;v=E*0;S=E*0
        for t in range(1,t0+401):
            a,v=2*Ph*a-v+E,a
            if t>t0:
                S+=a;T=t-t0
                if T in(1,10,50,200,400):print(seed,t0,T,round((abs(B*((2-2*Ph)*S/T-E))**2).mean()/L**3/250,5))
