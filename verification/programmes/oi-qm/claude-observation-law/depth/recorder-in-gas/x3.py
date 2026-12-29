import numpy as np,itertools
from c import *
rng=np.random.default_rng(6)
L=100;K=12;q=(50,50)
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
seqs0=np.random.default_rng(9).integers(0,2,(12,24));best=None
def service(clear,tb,T0,row,withp=True,n=0,rep=1):
    z=[packet(T0,row,s) for s in(1,-1)];lead=z[0][1];seqs=np.repeat(seqs0,rep,1);R=seqs.shape[1];a=gas(rng,(R,L,L),n) if n else np.zeros((4,R,L,L),np.int16);put(a,q,2);good=np.ones((K,R),bool);sg=1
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
        a=openstep(rng,a,n)
    return good


for n,rep in((0,1),(.0005,2),(.005,2)):
    for w in(True,False):
        g=service(6,44,4,0,w,n,rep);u=np.cumprod(g,0).sum(0);print('F1 n',n,'packets',w,'mean correct uses of 12: %.2f +- %.2f'%(u.mean(),u.std()/len(u)**.5),'share by use',g.mean(1).round(2).tolist())
