import numpy as np,sys
from c import *
rng=np.random.default_rng(4)
def d5(kind,n,reps,M=16):
    L=100;a=gas(rng,(reps,L,L),n) if n else np.zeros((4,reps,L,L),np.int16)
    q=[(6+5*k,6+5*k) for k in range(M)]
    for x in q:
        if kind=='ring':put(a,x,2)
        if kind=='scr':
            a[:,:,x[0]:x[0]+2,x[1]:x[1]+2]=0
            for r in range(reps):
                s=rng.permutation(16)[:4]
                for i,v in zip(s,(-2,2,-2,2)):a[i//4,r,x[0]+(i//2)%2,x[1]+i%2]=v
    c=rng.integers(0,2,(M,reps));good=np.ones((M,reps),bool);alone=np.zeros((M,reps),bool)
    for t in range(0,10*M+14):
        for k in range(M):
            x,y=q[k];r=np.arange(reps)
            if t==10*k+6:a[0,r,(x-4)%L,y]=np.where(c[k]==1,1,a[0,r,(x-4)%L,y])
            if t==10*k+14:good[k]&=ok(a,q[k],2)==(c[k]==0);alone[k]=ok(a,q[k],2)
            if t==10*k+18:good[k]&=(c[k]==0)|(a[0,:,(x+8)%L,y]==1)
        a=step(a)
    f=np.cumprod(good,0).sum
    return [round(float(np.cumprod(good,0)[:m].sum(0).mean()),2) for m in(1,2,4,8,16)],round(float(np.cumprod(good,0).sum(0).std()/reps**.5),2),good.mean().round(2)
print('D5 vacuum ring',d5('ring',0,6))
for n in(.005,.02):
    for kind,reps in(('ring',160),('none',80),('scr',80)):print('D5 n',n,kind,'mean correct uses M=1,2,4,8,16, error of last, share correct',d5(kind,n,reps))
n=.005
for R in(1,2,4,8):
    reps=70;a=gas(rng,(reps,210,36),n);Q=[(80+6*i,17) for i in range(R)]
    for x in Q:put(a,x,2)
    al=np.ones((R,reps),bool);end=np.full(reps,200)
    first=np.full(reps,200)
    for t in range(0,200,2):
        for i,x in enumerate(Q):al[i]&=ok(a,x,2)
        end=np.where((end==200)&~al.any(0),t,end);first=np.where((first==200)&~al.all(0),t,first)
        if not al.any():break
        a=step(step(a))
    print('D6 R',R,'time until none left %.0f +- %.0f'%(end.mean(),end.std()/reps**.5),'first loss %.0f'%first.mean(),'independent %.0f'%(50*sum(1/i for i in range(1,R+1))))
