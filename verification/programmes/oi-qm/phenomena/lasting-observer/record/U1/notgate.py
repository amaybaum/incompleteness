"""Dual-rail NOT: two isolated wires that change places inside an exact background. Passive, no supply, works for ever.
Raw rule in 3-D. rail 0 enters at (2,4), rail 1 at (8,4); far above rail 0 leaves at (8,4) and rail 1 at (2,4)."""
import numpy as np, wire, sys
def path(w):
    p=[w[0]]
    for q in w[1:]:
        while p[-1]!=q:
            c=list(p[-1])
            for a in range(3):
                if c[a]!=q[a]: c[a]+=1 if q[a]>c[a] else -1;break
            p.append(tuple(c))
    return p
def build(seed=0,Z=22):
    A=path([(2,4,0),(2,4,5),(2,1,5),(8,1,5),(8,1,14),(8,4,14),(8,4,Z-1)])
    B=path([(8,4,0),(8,4,8),(8,7,8),(2,7,8),(2,7,14),(2,4,14),(2,4,Z-1)])
    A=path([(2,4,0),(2,4,5),(2,1,5),(8,1,5),(8,1,16),(8,4,16),(8,4,Z-1)])
    B=path([(8,4,0),(8,4,6),(8,7,6),(2,7,6),(2,7,16),(2,4,16),(2,4,Z-1)])
    return A,B,wire.bgsat((11,10,Z),[A,B],torus=(1,1,0),tmo=60,seed=seed,tie=2)
if __name__=='__main__':
    A,B,x=build();print('SAT' if isinstance(x,dict) else x)
    if isinstance(x,dict):
        Z=22;M=60;g0=np.zeros((11,10,Z),int)
        for c,v in x.items(): g0[c]=v
        np.save('not_g.npy',g0)
        g=np.concatenate([np.repeat(g0[:,:,:1],M,2),g0,np.repeat(g0[:,:,-1:],M,2)],2)
        u=sum((np.roll(g,s,a)!=g).astype(int) for a in range(3) for s in (1,-1))[:,:,1:-1];print('valid',u.min(),u.max())
