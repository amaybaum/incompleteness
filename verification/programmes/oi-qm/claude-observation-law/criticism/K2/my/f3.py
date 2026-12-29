import numpy as np,sys
sys.argv
exec(open('my/f2.py').read().split('# conservation')[0])
# sound decay by simulation, axis and diagonal, for hot and cold backgrounds
def run(sig,k,eps,L=64,n=24,T=480):
    X,Y=np.meshgrid(np.arange(L),np.arange(L),indexing='ij');ph=2*np.pi*(k[0]*X+k[1]*Y)/L
    a=np.rint(sig*rng.standard_normal((n,4,L,L))+eps*np.cos(ph)).astype(np.int32)
    K=2*np.pi*np.hypot(*k)/L;om=K/2**.5;c=[];f=[]
    for t in range(T+1):
        if t%4==0:
            S=a.sum(1);c.append((S*np.cos(ph)).sum((1,2)).mean()*2/L/L/4);f.append((S%2==0).mean())
        a=step(a)
    c=np.array(c);t=np.arange(0,T+1,4)
    # fit amplitude: least squares over decay g, freq near om
    best=None
    for g in np.linspace(-.05,1.0,106):
      for w in om*np.linspace(.9,1.1,21):
        E=np.exp(-g*K*K*t);B=np.c_[E*np.cos(w*t),E*np.sin(w*t),np.ones(len(t))];x,r,_,_=np.linalg.lstsq(B,c,rcond=None);r=((B@x-c)**2).sum()
        if best is None or r<best[0]:best=(r,g,w/K)
    print('sig',sig,'k',k,'eps',eps,'start amp',round(c[0],3),'frac S even',round(float(np.mean(f)),3),'decay/k^2 = %.3f speed %.3f rms resid %.4f'%(best[1],best[2],(best[0]/len(t))**.5),flush=True)
run(2.,(1,0),1.);run(2.,(2,0),1.,T=240);run(2.,(1,1),1.,T=400);run(.35,(1,0),.25)
