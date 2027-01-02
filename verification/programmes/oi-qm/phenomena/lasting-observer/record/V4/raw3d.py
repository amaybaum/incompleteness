"""V4: raw rounded rule on full 3-D arrays (integers, no live set used in the dynamics). Checks of U1's backgrounds and single errors."""
import numpy as np
def lap(b):
    s=np.zeros(b.shape,np.int16)
    for ax in range(3): s+=np.roll(b,1,ax); s+=np.roll(b,-1,ax)
    return s
def rule(a,b): return ((lap(b)+1)//3-a)%2
def ph(t): return (t//2)%2
def bg(fn,M):
    _,Q,h,G,L=open(fn).read().split();Q,h=int(Q),int(h);P=lambda S:np.array([list(map(int,x)) for x in S.split('/')]).reshape(h+2,Q,Q)
    e=lambda a:np.moveaxis(np.concatenate([a[:1]]*M+[a[1:-1]]+[a[-1:]]*M),0,2)
    return Q,h,e(P(G)).astype(np.int8),e(P(L)).astype(np.int8)
def evolve(g,m0,m1,T,noise=None,each=None):
    """m0,m1: wrong cells at ticks 0,1. The two end layers are held exact (reached late)."""
    a,b=g^m0,g^m1
    for t in range(2,T+1):
        n=rule(a,b).astype(np.int8);n[:,:,:2]=g[:,:,:2]^ph(t);n[:,:,-2:]=g[:,:,-2:]^ph(t)
        if noise is not None: n^=noise(t)
        a,b=b,n
        if each: each(t,a^g^ph(t-1),b^g^ph(t))
    return a^g^ph(T-1),b^g^ph(T)
if __name__=='__main__':
    import sys,glob
    r=np.random.default_rng(4)
    for f in ['D8_3_H16','D8_4_H16','D7_5_H16','D10_4_H16']:
        Q,h,g,l=bg('../U1/%s.bg'%f,130);z=np.zeros_like(g);M=130
        x=evolve(g,z,z,60);exact=not(x[0].any()or x[1].any())
        core=z.copy();core[:,:,M:M+h]=l[:,:,M:M+h];R=lambda:(core&r.integers(0,2,g.shape,dtype=np.int8))
        bad=[0]
        def ch(t,a,b): bad[0]+=int((b&(1-l)).sum())
        evolve(g,R(),R(),110,noise=lambda t:core&(r.random(g.shape)<.01).astype(np.int8),each=ch)
        n=int(core.sum());cells=Q*Q*h
        print(f,'n live',n,'device cells',cells,'quiet share %.2f'%(1-n/cells),'exact',exact,'wrong off the live set',bad[0],flush=True)
