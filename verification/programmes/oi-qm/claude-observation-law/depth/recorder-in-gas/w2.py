import numpy as np,sys
from c import *
rng=np.random.default_rng(4)
def d5(kind,n,reps,M=16):
    L=100 if M==16 else 60;a=gas(rng,(reps,L,L),n) if n else np.zeros((4,reps,L,L),np.int16)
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
        a=openstep(rng,a,n)
    return [round(float(np.cumprod(good,0)[:m].sum(0).mean()),2) for m in(1,2,4,8,16)],round(float(np.cumprod(good,0).sum(0).std()/reps**.5),2),good.mean().round(2)
print('D5 vacuum ring',d5('ring',0,20))
for n in(.005,.02):
    for kind,reps,M in(('ring',160,16),('none',400,8),('scr',400,8)):print('D5 n',n,kind,'mean correct uses M=1,2,4,8,16, error of last, share correct',d5(kind,n,reps,M))
