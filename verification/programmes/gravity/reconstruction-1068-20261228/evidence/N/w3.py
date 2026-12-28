import numpy as np
L=48;R=10;k=2*np.pi*np.fft.fftfreq(L);c=np.cos(k);K=(c[:,None,None]+c[None,:,None]+c[None,None,:])/3
Ph=.5+.5*K; b=np.zeros(L);b[:R]=1;bh=np.fft.fft(b);B=bh[:,None,None]*bh[None,:,None]*bh[None,None,:]
om=np.arccos(Ph);V=R**3
print("limit W2h",(abs(B)**2/(2*np.cos(om/2)**2)).mean()/V)
for seed in(0,1):
    r=np.random.default_rng(seed);e=r.integers(0,2,(L,)*3)*1.;e-=e.mean();E=np.fft.fftn(e)
    # direct recursions in Fourier space (exact for linear rules)
    u=E*0;a=E*0;v=E*0;o1=[];o2=[]
    for t in range(1,401):
        u=Ph*u+E;a,v=2*Ph*a-v+E,a
        o1.append((abs(B*((1-Ph)*u-E))**2).mean()/L**3/(V*.25))
        o2.append((abs(B*((2-2*Ph)*a-E))**2).mean()/L**3/(V*.25))
    print(seed,"W1h",o1[0],o1[49],o1[199],o1[399],"W2h",o2[0],o2[49],"mean200-400",np.mean(o2[200:]))
