import numpy as np
from scipy.optimize import curve_fit
def step(a,th):
    S=a.sum(0);e=(a*a).sum(0);sw=a[[1,0,3,2]]
    ev=S%2==0;bo=~ev&(e<=th)
    o=np.where(ev,S//2-sw,np.where(bo,-sw,a))
    return np.stack([np.roll(o[0],1,0),np.roll(o[1],-1,0),np.roll(o[2],1,1),np.roll(o[3],-1,1)]),bo.mean()
def meas(th,V,j,rng,L=128,T=130,mult=1,reps=2):
    I,J=np.mgrid[0:L,0:L];ph=2*np.pi*(j[0]*I+j[1]*J)/L;k=2*np.pi*np.hypot(*j)/L
    C=np.zeros(T);B=0
    for _ in range(reps):
        a=mult*np.rint(rng.normal(0.35*np.sqrt(V)*np.cos(ph),np.sqrt(V),(4,L,L))).astype(np.int64);e0=(a*a).sum()
        for t in range(T):
            C[t]+=(a.sum(0)*np.cos(ph)).sum()
            a,b=step(a,th);B+=b/T/reps
        assert (a*a).sum()==e0
    C/=C[0];t=np.arange(T)
    best=None
    for w0 in (0.05,0.1,0.14,0.2):
        try:
            p,_=curve_fit(lambda t,w,g,A,f:A*np.exp(-g*t)*np.cos(w*t+f),t,C,p0=(w0,0.01,1,0),maxfev=4000)
            r=((C-p[2]*np.exp(-p[1]*t)*np.cos(p[0]*t+p[3]))**2).mean()
            if best is None or r<best[0]:best=(r,p)
        except Exception: pass
    if best is None: return k,None,None,None,B
    r,p=best
    return k,abs(p[0])/k,p[1],r**.5,B
if __name__=="__main__":
    rng=np.random.default_rng(1)
    for th,V,mult in ((0,4,1),(1,4,1),(1,1,1),(1,.25,1),(13,4,1),(13,30,1),(10**9,4,1),(1,.25,3)):
        out=[]
        for j in ((4,0),(3,3)):
            k,c,g,r,B=meas(th,V,j,rng,mult=mult);out.append((c,g,r))
        f=lambda x:'none' if x is None else '%.3f'%x
        print("theta",th,"V",V,"units of",mult,"| axis c=%s damping=%s misfit=%s | diagonal c=%s damping=%s misfit=%s"%tuple(f(x) for o in out for x in o),"| bounce share %.4f"%B)
