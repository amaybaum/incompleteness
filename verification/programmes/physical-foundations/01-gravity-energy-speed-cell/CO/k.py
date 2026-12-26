import numpy as np
def T(N,x2):
    k=(np.arange(N)+.5)*np.pi/N; h=2-2*np.cos(k)
    s=(h[:,None,None]+h[None,:,None]+h[None,None,:]).ravel(); hs=np.broadcast_to(h[:,None,None],(N,)*3).ravel()
    tt=ts=0.
    for a in h:
        K=s+x2*a; tt+=np.mean(x2*a/K**2); ts+=np.mean(hs/K**2)
    return ts/N,tt/N
for x2 in (1.,3.,9.):
    v=[]
    for N in (20,40): v.append(T(N,x2))
    Ts,Tt=[(4*v[1][i]-v[0][i])/3 for i in (0,1)]
    x=np.sqrt(x2); print(x2,Ts,Tt,'kappa',-np.pi*x*(Ts*(1-3/x2)+Tt*(1+1/x2)))
