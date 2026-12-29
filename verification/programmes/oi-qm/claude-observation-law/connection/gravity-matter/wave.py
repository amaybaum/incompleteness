import numpy as np
from math import *
def step(a):
    S=a.sum(0); ok=S%2==0; o=a[[1,0,3,2]]; b=np.where(ok,S//2-o,a)
    return np.stack([np.roll(b[0],1,0),np.roll(b[1],-1,0),np.roll(b[2],1,1),np.roll(b[3],-1,1)])
rng=np.random.default_rng(3)
def run(diag,sig,S0=8,L=64,W=320,T=600):
    if diag: W=L*5
    x=np.arange(L)[:,None]; y=np.arange(W)[None,:]; k=2*pi/64
    ph=k*(x+y) if diag else k*x+0*y
    S=S0*np.cos(ph); f=np.stack([S/2,0*S,S/2,0*S]) if diag else np.stack([S/4+S/2**1.5,S/4-S/2**1.5,S/4,S/4])
    a=np.rint(f+sig*rng.normal(size=(4,L,W))).astype(np.int64)
    # remove the noise's own net flux and J is not needed
    E0=(a*a).sum(); J0=[int((a[0]-a[1]).sum()),int((a[2]-a[3]).sum())]; P0=None
    for t in range(T+1):
        if t%100==0:
            P=int((a[0]**2-a[1]**2).sum()+(a[2]**2-a[3]**2).sum()*(1 if diag else 0))
            am=abs((a.sum(0)*np.exp(-1j*ph)).mean())*2
            P0=P0 or P; am0=am if t==0 else am0
            print(t,'E exact',int((a*a).sum())==E0,'J same',[int((a[0]-a[1]).sum()),int((a[2]-a[3]).sum())]==J0,'P/P0 %.3f amp^2/amp0^2 %.3f'%(P/P0,(am/am0)**2),'exp(-k2t/4) %.3f'%exp(-k*k*t/4))
        a=step(a)
for diag,sig in((0,2.),(1,2.),(0,.35)):
    print('diagonal' if diag else 'axis','sigma',sig); run(diag,sig)
