import numpy as np
pi=np.pi
for N in(60,120):
    k=2*pi*(np.arange(N//2)+.5)/N;w=2*(1-np.cos(k));A=(w[:,None,None]+w[None,:,None]+w[None,None,:]).ravel()
    I=1/np.sqrt(A*(A+12)); I0=I.mean()       # avg over theta of 1/(A+6(1-cos))
    kt2=(1-A*I).mean()                        # avg of w0 khat0^2/K
    Ct=I0-kt2/6                               # avg cos k0/K
    g=2*pi*(.5+3*Ct)
    print(N,"I",I0,"Ct",Ct,"shift per eps*alpha",g,"eps* =",.28954/g,"Wilson <A_t^2>/(4 pi alpha)=xi*I/w0",3**.5*I0/3)
