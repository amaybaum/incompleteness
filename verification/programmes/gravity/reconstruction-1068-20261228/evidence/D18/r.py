import numpy as np, itertools
rng=np.random.default_rng(2)
nb=lambda y:sum(np.roll(y,s,a) for a in range(y.ndim) for s in(1,-1))
for d,N in((2,(12,12)),(3,(6,6,6))):
    for name,f in(("g x^2",lambda x:x*x),("g |x| control",abs)):
        K=d+.25;m=.5;g=.7;p,y=rng.normal(size=N),rng.normal(size=N)
        E=lambda p,y:(K*(p*p+y*y)+g*p*p*y*y+m*p*y-p*nb(y)).sum()
        e=[E(p,y)]
        for _ in range(300): p,y=y,(nb(y)-m*y)/(K+g*f(y))-p; e.append(E(p,y))
        print("d",d,name,"E0 %.4f  max drift %.1e  min E %.3f"%(e[0],max(abs(np.array(e)-e[0])),min(e)))
R=11;ax=np.arange(-R,R+1);sq=ax*ax
g4=np.stack(np.meshgrid(*[ax.astype(np.int16)]*4,indexing='ij'),-1).reshape(-1,4); n4=(g4.astype(int)**2).sum(1)
for Nn in(1,3,10,30,60,120):
    P=[]
    for z in ax:
        s=g4[n4==Nn-z*z] if Nn>=z*z else g4[:0]
        P.append(np.concatenate([s,np.full((len(s),1),z)],1))
    P=np.concatenate(P).astype(float); v=P[rng.choice(len(P),min(200,len(P)),replace=False)]; w=v-.4*v.sum(1,keepdims=True)
    dd=np.sqrt(np.maximum(2*Nn-2*(w@P.T).max(1),0)); print("|v|^2",Nn,"points",len(P),"mean distance %.3f relative %.3f max relative %.3f"%(dd.mean(),dd.mean()/Nn**.5,dd.max()/Nn**.5))
