"""Does a classical wave law keep random starts with equal action (1/2) in every mode? Couplings: lam f^4/4 on sites, or al d^3/3 + be d^4/4 on links."""
import numpy as np
def long(lam=0.,al=0.,be=0.,L=12,dt=.05,times=(0,50,200,800),win=40.,seed=2,flat=True):
    r=np.random.default_rng(seed); q=2*np.pi*np.fft.fftfreq(L); K=np.meshgrid(q,q,q,indexing='ij'); w=np.sqrt(sum(2-2*np.cos(k) for k in K)); z0=w==0; w[z0]=1
    s=np.full(w.shape,.5) if flat else .5*w[~z0].mean()/w
    n=lambda:np.fft.fftn(r.normal(size=w.shape)); a,b=n()*np.sqrt(s/w),n()*np.sqrt(s*w); a[z0]=b[z0]=0; f,p=np.fft.ifftn(a).real,np.fft.ifftn(b).real
    def F(f):
        o=-lam*f**3 if lam else 0.
        for x in range(3):
            d=np.roll(f,-1,x)-f; j=d*(1+d*(al+be*d)); o=o+j-np.roll(j,1,x)
        return o
    H=lambda:float((p*p/2+lam*f**4/4).sum()+sum((lambda d:(d*d/2+al*d**3/3+be*d**4/4).sum())(np.roll(f,-1,x)-f) for x in range(3)))
    bins=[(w<.6)&~z0,(w>.7)&(w<1.1),(w>1.8)&(w<2.3),(w>3)]; out=[]; t=0.; i=0; g=F(f); H0=H()
    for T in times:
        A=B=0.; m=0
        while t<T+win:
            p+=dt/2*g; f+=dt*p; g=F(f); p+=dt/2*g; t+=dt; i+=1
            if t>T and i%16==0: A=A+abs(np.fft.fftn(p))**2; B=B+abs(np.fft.fftn(f))**2; m+=1
        out.append([float(np.sqrt(A[y].mean()*B[y].mean())/m/L**3) for y in bins])
    return np.array(out),float((p*p).mean()),H()/H0-1
if __name__=='__main__':
    import sys,time; t=time.time()
    for kw in (dict(),dict(lam=3.),dict(lam=20.),dict(al=.7,be=.5),dict(al=.7,be=.5,flat=False)):
        o,T,e=long(**kw); print(kw,'T',round(T,3),'energy drift',f'{e:.1e}','\n',o.round(3),round(time.time()-t,1),flush=True)
