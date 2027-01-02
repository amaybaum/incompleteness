import numpy as np,sys
from c import *
rng=np.random.default_rng(2)
n,L,W=float(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]);k=2*np.pi/L;x=np.arange(L);T=int(1.1*L*2**.5)
u=rng.random((4,L,W));pp=(n/2*(1+.8*np.cos(k*x)))[:,None]
a=((u<pp).astype(np.int16)-((u>=pp)&(u<n))).astype(np.int16);c=np.exp(-1j*k*x);z=[]
for t in range(T):
    if t%8==0:z.append((a.sum(0).sum(1)*c).sum()/L/W)
    a=step(a)
z=np.array(z).real/abs(z[0]);P=np.nonzero(np.diff(np.sign(z)))[0]
tt=[8*(p+z[p]/(z[p]-z[p+1])) for p in P];q=int(L*2**.5/8)
print('D4 n',n,'wavelength',L,'zero crossings',np.round(tt).tolist(),'speed from crossings %.3f'%(L/2/(tt[1]-tt[0])),'amplitude at half period %.2f, one period %.2f'%(z[q//2],z[q]),'noise',round(1/ (n*.8/2*4/2)*np.sqrt(4*n/L/W/2),3))
