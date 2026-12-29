import numpy as np,sys
def step(a,d,law):
    S=a.sum(0);sw=a[[i^1 for i in range(2*d)]];ev=S%d==0
    lone=(np.abs(a).sum(0)==1)&~ev if law=='R1' else np.zeros_like(ev)
    o=np.where(ev,S//d-sw,np.where(lone,sw,a))
    return np.stack([np.roll(o[i],1-2*(i&1),i//2) for i in range(2*d)]),lone.mean()
def fit(C):
    t=np.arange(len(C));best=(9,)
    for w in np.arange(0.02,0.3,0.002):
        for g in np.arange(0,0.12,0.002):
            e=np.exp(-g*t);X=np.stack([e*np.cos(w*t),e*np.sin(w*t)]);G=X@X.T;b=X@C
            c=np.linalg.solve(G,b);r=(C**2).sum()-b@c
            if r<best[0]:best=(r,w,g)
    return best
def meas(d,law,V,j,L,T,mult,rng,reps):
    X=np.meshgrid(*[np.arange(L)]*d,indexing='ij');ph=2*np.pi*sum(a*b for a,b in zip(j,X))/L;k=2*np.pi*np.linalg.norm(j)/L;C=np.zeros(T);B=0
    for _ in range(reps):
        a=mult*np.rint(rng.normal(0.35*V**.5*np.cos(ph),V**.5,(2*d,)+(L,)*d)).astype(np.int64);e0=(a*a).sum();A0=a.sum()
        for t in range(T):
            C[t]+=(a.sum(0)*np.cos(ph)).sum();a,b=step(a,d,law);B+=b/T/reps
        assert (a*a).sum()==e0 and a.sum()==A0
    C/=C[0];r,w,g=fit(C);return w/k,g,(r/T)**.5,2*np.pi/w,B
rng=np.random.default_rng(2)
if sys.argv[1]=='2':
    for law,V,mult in (('node',4,1),('R1',4,1),('R1',1,1),('R1',.25,1),('R1',.12,3)):
        for j in ((4,0),(3,3)):
            c,g,m,P,B=meas(2,law,V,j,128,110,mult,rng,2)
            print("d=2",law,"V",V,"units of",mult,"wave",j,"speed %.3f damping %.3f period %.0f damping*period %.2f misfit %.3f lone share %.4f"%(c,g,P,g*P,m,B))
else:
    for law,V in (('R1',4),('R1',1)):
        for j in ((2,0,0),(1,1,1)):
            c,g,m,P,B=meas(3,law,V,j,48,75,1,rng,1)
            print("d=3",law,"V",V,"wave",j,"speed %.3f (1/sqrt3=0.577) damping %.3f period %.0f damping*period %.2f misfit %.3f lone share %.5f"%(c,g,P,g*P,m,B))
