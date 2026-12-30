import numpy as np
from core import *
z=np.arange(-1100,1101); m=abs(z)<=90
Bs=np.arange(-500,1500,2)
for s in (1,-1):
  A=np.repeat([310,514],len(Bs))[:,None];B=np.tile(Bs,2)[:,None]
  def st(t): return (clock(t)*(abs(z)==72)+pulse(z,t,0)+pulse(z,t,A)+s*pulse(-z,t,B)).astype(np.int8)
  a,b=st(-1),st(0)
  ov=((clock(0)*(abs(z)==72)+pulse(z,0,0)+pulse(z,0,A)!=0)&(pulse(-z,0,B)!=0)).any(1)
  smp=[]
  for t in range(1,T+1):
    a,b=step(a,b)
    if t==660: smp=b[:,1100+72].copy(), b[:,1100-72].copy(),b[:,1100-76].copy()
  C=np.arange(0,1628*2,2)
  # compare with walls+any probe lag
  walls=[ (clock(t)*(abs(z)==72)) for t in(-1,0)]
  exact=((a[:,m]==(walls[0]+pulse(z,-1,0))[m]).all(1)&(b[:,m]==(walls[1]+pulse(z,0,0))[m]).all(1))
  n=len(Bs)
  good=[int(x) for i,x in enumerate(Bs) if exact[i] and exact[i+n]]
  print(s,'both reset',[(g,smp[0][list(Bs).index(g)],smp[0][list(Bs).index(g)+n],smp[1][list(Bs).index(g)],smp[2][list(Bs).index(g)]) for g in good])
  one=[(int(B[i,0]),int(A[i,0])) for i in range(2*n) if exact[i]]
  print(len(one),[o for o in one if o[0] not in good])
  gs=set(good); print('pairs +204',[g for g in good if g+204 in gs])
