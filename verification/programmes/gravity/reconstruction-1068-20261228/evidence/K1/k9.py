import numpy as np
r=np.random.default_rng(2);q=2**16;M=1500000
# exact-in-integral value of coefficient on y: a = S/3 mod 1, S sum of 6 uniforms: E[6a(1-a)]-1
n=2000;u=np.ones(n)/n;f=np.array([1.])
for _ in range(6): f=np.convolve(f,u)
a=((np.arange(len(f))+3)/n/3)%1; print('coef on earlier value, continuum %.4f'%((f*(6*a*(1-a)-1)).sum()))
c=lambda v:(v-(q-1)/2)/np.sqrt((q*q-1)/12)
rule=lambda X,y,al,q:((X.sum(0)+1)//3-y)%q
for nm,sd in (('even count',None),('small values sd q/20',q/20)):
    if sd is None: X=r.integers(0,q,(7,M))
    else: X=np.rint(q/2+sd*r.normal(size=(7,M))).astype(int)
    # centre at q/2 is a rest state? (6*q/2)/3-q/2=q/2
    x=rule(X[:6],X[6],0,q); d=300; X2=X.copy(); X2[0]=(X2[0]+d)
    ok=X2[0]<q; D=(rule(X2[:6],X[6],0,q)-x)[ok]
    A=(X-q/2).astype(float); A/=A.std(1)[:,None]; b=[np.mean((x-q/2)*A[i])/A[i].std()/(X[i].std()) for i in (0,6)]
    print(nm,'| regression on neighbour %.4f, on earlier %.4f | kick %d on neighbour: mean change/kick %.3f, median/kick %.3f, share of wraps %.4f'%(b[0],b[1],d,D.mean()/d,np.median(D)/d,np.mean(abs(D)>q/2)))
