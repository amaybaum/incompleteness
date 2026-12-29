import numpy as np,itertools
from c import *
L=128;K=4;q=(64,64)
flip=lambda a:a[[1,0,3,2]]
def C(a):
    S=a.sum(0);m=(S&1)==0;V=S>>1;return np.stack([np.where(m,V-a[i^1],a[i]) for i in range(4)])
def packet(T0,row,sgn):
    a=np.zeros((4,1,L,L),np.int16);put(a,q,2,0)
    s=8;a[0,0,q[0]-s,q[1]+row]=1
    if row==1:a[0,0,q[0]-s,q[1]+row]=1
    for t in range(T0+s):a=step(a)
    y=a.copy();z=flip(C(y))*sgn;b=z.copy()
    for t in range(T0+s):b=step(b)
    good=bool(ok(b,q,-2*sgn)[0]);return z,T0+s,good,int((z**2).sum()),int((z!=0).sum())
seqs=np.array(list(itertools.product((0,1),repeat=K))).T;best=None
def service(clear,tb,T0,row,withp=True):
    z=[packet(T0,row,s) for s in(1,-1)];lead=z[0][1];a=np.zeros((4,2**K,L,L),np.int16);put(a,q,2,0);good=np.ones((K,2**K),bool);sg=1
    per=tb
    signs=[1 if k%2==0 else -1 for k in range(K+1)]
    for t in range(per*K+10):
        for k in range(K):
            t0=per*k+4
            if t==t0:a[0,:,q[0]-4,q[1]]+=seqs[k].astype(np.int16)
            if t==t0+8:good[k]&=ok(a,q,2*signs[k])==(seqs[k]==0)
            if t==t0+12:good[k]&=(seqs[k]==0)|(a[0,:,q[0]+8,q[1]]==1)
            if withp and t==t0+4+clear:a[0,:,q[0]-4,q[1]]+=1
            if withp and k<K-1 and t==per*(k+1)-lead:a+=z[0 if signs[k]>0 else 1][0]
        a=step(a)
    return good
z=packet(4,0,1);print('D7 packet rebuilds ring (reversed sign):',z[2],'energy',z[3],'units',z[4],'lead',z[1])
g=service(6,30,4,0,False);print('no packets: share correct per use',g.mean(1),'all sequences perfect for first uses:',int(np.cumprod(g.all(1)).sum()))
n=0
for T0 in(4,):
  for row in(0,1):
    for clear in(6,8,10):
      for per in(26,28,30,32,34,36):
        if n>=20:break
        n+=1;g=service(clear,per,T0,row);s=int(np.cumprod(g.all(1)).sum())
        if best is None or s>best[0]:best=(s,T0,row,clear,per,g.mean(1).tolist())
        if s==K:break
      if best and best[0]==K:break
print('D7 trials',n,'best (perfect uses over all command sequences,T0,row,clear,period,share)',best)
