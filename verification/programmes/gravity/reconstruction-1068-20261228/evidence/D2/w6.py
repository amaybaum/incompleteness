import numpy as np
r=np.random.default_rng(5);q=2**16;M=4000000
X=r.integers(0,q,(7,M));y=X[6];xp=((X[:6].sum(0)+1)//3-y)%q
c=lambda v:(v-(q-1)/2)/np.sqrt((q*q-1)/12)
b=[float(np.mean(c(xp)*c(X[i]))) for i in range(7)]
print('coef neighbours',np.round(b[:6],4),'before',round(b[6],4),'nonlinear share',round(1-sum(z*z for z in b),4))
z=(r.normal(size=(2,M))+1j*r.normal(size=(2,M)))/np.sqrt(2);g=.3
print('one tick',np.mean(np.exp(-1j*g*(abs(z)**2).sum(0))*abs(z[0])**2),'paper',(1+1j*g)**-3)
