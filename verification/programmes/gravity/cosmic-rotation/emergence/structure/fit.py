import sys,subprocess,numpy as np
def run(L,q,bg,par,eps,m,T,seed,kind,ev,ns,f=None):
    a=['./wave',*map(str,L),str(q),bg,str(par),str(eps),'%d,%d,%d'%tuple(m),str(T),str(seed),kind,str(ev),str(ns)]+([f] if f else [])
    o=subprocess.run(a,capture_output=True,text=True,check=True).stdout
    return np.array([[float(x) for x in l.split()] for l in o.splitlines() if l[0]!='#'])
def fit(d,w0,tmax=None,wr=(0.6,1.4)):
    """a(t)=exp(-g t)(A cos wt+B sin wt), weights from stderr"""
    d=d[d[:,0]>0]
    if tmax: d=d[d[:,0]<=tmax]
    t,y,s=d[:,0],d[:,2],np.maximum(d[:,3],2e-3)
    best=None
    for w in np.linspace(wr[0]*w0,wr[1]*w0,161):
        for g in np.linspace(-0.01,0.05,121):
            M=np.stack([np.cos(w*t),np.sin(w*t)],1)*np.exp(-g*t)[:,None]/s[:,None]
            c,r,_,_=np.linalg.lstsq(M,y/s,rcond=None); chi=((M@c-y/s)**2).sum()
            if best is None or chi<best[0]: best=(chi,w/w0,g,c[0],c[1],len(t))
    return best
