"""Reversible lattice gas on Z^3: six moving bits per cell (64 values), head-on pairs turn x->y->z->x where the target is free.
First order, exact conservation of particles and momentum.  Uniform random start at half filling."""
import numpy as np
def collide(f):
    # f: list of 6 bool arrays +x,-x,+y,-y,+z,-z. exactly one full pair and the other four empty: rotate; mirror image for holes
    g=[a.copy() for a in f]; tot=sum(a.astype(np.int8) for a in f)
    pr=[f[2*i]&f[2*i+1] for i in range(3)]; em=[~f[2*i]&~f[2*i+1] for i in range(3)]
    for i in range(3):
        j=(i+1)%3
        m=(tot==2)&pr[i]
        for a in(2*i,2*i+1): g[a]=g[a]&~m
        for a in(2*j,2*j+1): g[a]=g[a]|m
        m=(tot==4)&em[i]
        for a in(2*i,2*i+1): g[a]=g[a]|m
        for a in(2*j,2*j+1): g[a]=g[a]&~m
    return g
def move(f): return [np.roll(a,1 if i%2==0 else -1,i//2) for i,a in enumerate(f)]
def wave(n,L,T,amp,rng):
    # density wave with mode vector n on an L^3 torus; returns the normalised cosine amplitude
    x=np.arange(L); ph=2*np.pi/L*(n[0]*x[:,None,None]+n[1]*x[None,:,None]+n[2]*x[None,None,:])
    r=.5+amp*np.cos(ph); f=[rng.random((L,)*3)<r for _ in range(6)]; out=[]
    e=np.cos(ph); 
    for t in range(T+1):
        if t%4==0: out.append(sum((a*e).mean() for a in f)*2/6/amp)
        f=move(collide(f))
    return np.array(out)
def fit(y):
    t=4*np.arange(len(y)); best=None
    for w in np.linspace(.005,.4,400):
        for g in np.linspace(0,.06,61):
            m=np.exp(-g*t); A=np.stack([m*np.cos(w*t),m*np.sin(w*t),m],1); c,res,_,_=np.linalg.lstsq(A,y,rcond=None); r=((y-A@c)**2).sum()
            if best is None or r<best[0]: best=(r,w,g)
    return best
if __name__=='__main__':
    rng=np.random.default_rng(7)
    for L,n in((48,(3,0,0)),(48,(2,0,0)),(48,(2,2,0)),(48,(1,1,1)),(48,(1,0,0))):
        k=2*np.pi/L*np.sqrt(sum(a*a for a in n)); T=int(2.5*2*np.pi/(k/3**.5)); y=wave(n,L,T,.15,rng); r,w,g=fit(y)
        print('mode',n,'wavelength',round(2*np.pi/k,1),'speed*sqrt3',round(w/k*3**.5,3),'damping/tick',round(g,4),'periods to 1/e',round(w/2/np.pi/max(g,1e-9),2))
