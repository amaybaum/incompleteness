"""How fast does a ring of exact columns decay from its end, when everything else (also its inner columns) is random with density r?"""
import numpy as np
from raw3d import rnd_step
def erode(r,H,T,seed,pad=4):
    g=np.random.default_rng(seed); nx,ny,nz=3+2*pad,4+2*pad,2*H+81; c=nz//2
    X,Y=np.meshgrid(np.arange(nx)-pad-1,np.arange(ny)-pad-1,indexing='ij');X=X[:,:,None];Y=Y[:,:,None];z=(np.arange(nz)-c)[None,None,:]
    bg=lambda t:((t//2+X+Y)%2*np.ones_like(z)).astype(np.int8)
    ring=(abs(X)<=1)&(Y>=-1)&(Y<=2)&~((X==0)&(Y>=0)&(Y<=1)); ok=ring&(abs(z)<=H); w=[]
    for t in(0,1): w.append(np.where(ok,bg(t),bg(t)^(g.random((nx,ny,nz))<r)).astype(np.int8))
    o,n=w; low=H; tr=[]
    for t in range(2,T+1):
        o,n=n,rnd_step(o,n); b=((n!=bg(t))&ring).any((0,1)); hs=np.abs(np.nonzero(b)[0]-c); low=min(low,hs.min() if len(hs) else H); tr.append(int(low))
    return tr
if __name__=='__main__':
    for r in (.5,.1,.03,.01):
        T=400; a=[erode(r,150,T,s) for s in range(4)]
        print('density',r,'inner end of the damage, H=150, ticks 50,100,200,400:',[[x[k-2] for k in(50,100,200,400)] for x in a],flush=True)
