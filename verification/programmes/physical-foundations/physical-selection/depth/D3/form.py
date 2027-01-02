"""Formation from a disordered start: every variable of every cell independent and random, except the gas density n0."""
from world import *
import sys
def clusters(W):
    """largest connected body of matter (periodic), by label spreading"""
    m=W.m>0;N=m.size;lab=np.where(m,np.arange(N).reshape(m.shape),N)
    while True:
        l=lab.copy()
        for a in range(3):
            for s in(1,-1): l=np.minimum(l,np.roll(lab,s,a))
        l=np.where(m,l,N)
        # pointer jumping
        ext=np.append(l.ravel(),N);l2=ext[l];
        if (l2==lab).all(): break
        lab=l2
    v,c=np.unique(lab[m],return_counts=True);i=c.argmax();return lab==v[i],c[i]/m.sum()
def far(b,d=3):
    a=b.copy()
    for _ in range(d):
        o=a.copy()
        for ax in range(3):
            for s in(1,-1): o|=np.roll(a,s,ax)
        a=o
    return ~a
def state(W):
    b,sh=clusters(W);f=far(b);return dict(share=round(float(sh),3),size=int(b.sum()),vac=round(float(W.m[f].mean()),4) if f.any() else 1.,mag=round(float(2*W.s[b].mean()-1),3),T=round(float(W.T()),3))
def start(L,phi,n0,ps,seed,w=0.):
    rng=np.random.default_rng(seed);W=World((L,L,L),n0,rng);W.m[:]=rng.random(W.sh)<phi;W.s[:]=rng.random(W.sh)<.5
    for ch in range(6): W.pulse((slice(None),)*3,ch,0,ps)
    W.c[:]=W.p&rng.integers(0,64,W.sh,dtype=np.uint8); W.wrong(w); return W
if __name__=='__main__':
    for n0 in (.1,.2,.3,.4):
        W=start(32,.2,n0,.02,1)
        for T in (300,1000,3000,10000,30000): W.run(T-W.t); print(n0,T,state(W),flush=True)
