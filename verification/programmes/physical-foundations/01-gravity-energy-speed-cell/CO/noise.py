# own check of C1: white noise on time links cancels kappa. delta = (a/2)(1/2 + w_t*Int cos k_t/K), a = 4 pi alpha C v
import numpy as np
def f(N,x2=3.):
    k=(np.arange(N)+.5)*np.pi/N; h=2-2*np.cos(k); s=(h[:,None,None]+h[None,:,None]+h[None,None,:]).ravel(); c=0
    for a,q in zip(h,k): c+=np.cos(q)*np.mean(1/(s+x2*a))
    return x2*c/N
a,b=f(20),f(40); c=(4*b-a)/3; print('w_t C_t',c,'needed v =',0.28954132*2/(4*np.pi*(0.5+c)))
