from form import *
def fit(y,dt):
    t=dt*np.arange(len(y));best=None
    for w in np.linspace(.02,.35,331):
        for g in np.linspace(0,.08,81):
            m=np.exp(-g*t);A=np.stack([m*np.cos(w*t),m*np.sin(w*t)],1);c=np.linalg.lstsq(A,y,rcond=None)[0];r=((y-A@c)**2).sum()
            if best is None or r<best[0]: best=(r,w,g)
    return best
def sound(L_,nv,n,w,phi,sd,amp=.2):
    rng=np.random.default_rng(sd);W=World((L_,)*3,n,rng);x=np.arange(L_);ph=2*np.pi/L_*(nv[0]*x[:,None,None]+nv[1]*x[None,:,None]+nv[2]*x[None,None,:]);e=np.cos(ph)
    W.g=sum((rng.random(W.sh)<n*(1+amp*e)).astype(np.uint8)*b for b in B).astype(np.uint8);W.m[:]=rng.random(W.sh)<phi;W.s[:]=rng.integers(0,2,W.sh);W.wrong(w)
    k=2*np.pi/L_*sum(a*a for a in nv)**.5;T=int(1.5*2*np.pi/(k/3**.5));cnt=np.array([bin(i).count('1') for i in range(64)]);y=[]
    for t in range(0,T,2): y.append((cnt[W.g]*e).mean()/6*2/n/amp);W.run(2)
    r,om,g=fit(np.array(y),2);return round(float(om/k*3**.5),3),round(float(g),4),round(float(k/3**.5/2/np.pi/max(g,1e-9)),1)
if __name__=='__main__':
    for n,w,phi in((.27,0.,0.),(.27,.1,.01),(.27,.15,.01)):
        for nv in((1,0,0),(1,1,0),(1,1,1)): print('gas',n,'w',w,'mode',nv,'of 64: speed*sqrt3, damping per tick, periods to 1/e',[sound(64,nv,n,w,phi,sd) for sd in(1,2)],flush=True)
