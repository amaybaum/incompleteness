"""Equal-count prefixes 10 and 01, same continuation, unknown wrong cells of density rho in the lane (both start slices).
Reduced lane law. upper = 1/2 + half the share of coupled pairs that differ; decoder = majority rule per history, trained on one half of the worlds, tested on the other."""
import numpy as np
def sim(prefix,defs,suf,p,q,T,W,keep):
    """bit-packed worlds; defs: 2 arrays (2W+1, words) of lane defects; suf: (J,words) suffix bits; returns contact and lane window history"""
    Z=2*W+1;nw=defs[0].shape[1];s=[defs[0].copy(),defs[1].copy()];one=~np.uint64(0)
    word=[np.full(nw,one if b else 0,dtype=np.uint64) for b in prefix]+list(suf)
    for j,b in enumerate(word):
        z=-2*(p+q*j)
        for t in(0,1):
            if z+t+W>=0: s[t][z+t+W]^=b
    a,c=s;f=np.zeros(nw,np.uint64);g=f.copy();H=[]
    for t in range(1,T+1):
        if t>=keep: H.append(np.vstack([g[None],c[W-2:W+3]]))
        l=np.zeros_like(c);r=np.zeros_like(c);l[1:]=c[:-1];r[:-1]=c[1:]
        x=l|r;x[W]=(x[W]&~g)|(l[W]&r[W]&g)
        f,g=g,f^(c[W] if t%2==0 else 0);a,c=c,a^x
    return np.array(H)          # time, 6 cells, words
def unpack(h): return np.unpackbits(h.view(np.uint8).reshape(*h.shape[:-1],-1),axis=-1,bitorder='little')
def key(b):  # rows of bits -> ids
    n=b.shape[0];m=np.random.RandomState(3).randint(1,2**61,size=n,dtype=np.int64)|1
    return (b.astype(np.int64)*m[:,None]).sum(0)
def go(rho,T1,mode,nw=4096,p=2,q=2,seed=0,span=16):
    rng=np.random.default_rng(seed);W=T1+6;M=64*nw
    def bern(shape,r):
        return np.packbits(rng.random((shape[0],shape[1]*64),dtype=np.float32)<r,axis=1,bitorder='little').view(np.uint64)
    D=[bern((2*W+1,nw),rho) for _ in(0,1)]
    for d in D:d[W-3:W+4]=0
    J=T1//(2*q)+2
    if mode=='ones': suf=np.full((J,nw),~np.uint64(0),np.uint64)
    else: suf=rng.integers(0,2**64,(J,nw),dtype=np.uint64)
    E=p+2*q+1;t0=max(2*E+2+3*2-1,T1-span);h=[sim(w,D,suf,p,q,T1,W,t0) for w in((1,0),(0,1))]
    clean=sim((1,0),[x*0 for x in D],suf,p,q,T1,W,t0)
    out={}
    for nm,sl in (('contact',slice(0,1)),('window',slice(0,6))):
        v=[unpack(x[:,sl]).reshape(-1,M) for x in h];cl=unpack(clean[:,sl]).reshape(-1,M)
        up=(v[0]!=v[1]).any(0).mean()
        k=[key(x) for x in v];tr=M//2
        # majority decoder trained on first half of worlds, tested on second
        u,c0=np.unique(np.concatenate([k[0][:tr],k[1][:tr]]),return_inverse=True)
        sc=np.bincount(c0[:tr],minlength=len(u))-np.bincount(c0[tr:],minlength=len(u))
        good=0
        for i in(0,1):
            x=k[i][tr:];ix=np.clip(np.searchsorted(u,x),0,len(u)-1);val=np.where(u[ix]==x,sc[ix],0)
            good+=np.where(val==0,.5,(val>0)==(i==0)).mean()/2
        ok=[(x==cl).all(0).mean() for x in v]
        out[nm]=dict(upper=round(.5+up/2,3),decoder=round(float(good),3),undisturbed=round(float(np.mean(ok)),3))
    return t0,out
if __name__=='__main__':
    print('no defects',go(0,60,'ones',256))
    for mode in('ones','fair'):
        for rho in(.003,.01,.03,.1):
            for T1 in(40,80): print(mode,rho,T1,go(rho,T1,mode))
