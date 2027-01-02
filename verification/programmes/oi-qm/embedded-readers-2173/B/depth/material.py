"""Direct open-axis rounded trajectories and localized diagnoses."""
from itertools import product
import numpy as np

pairs=list(product((0,1),repeat=2))
K=(1,3,-3)
M=(1,3,-4)
expected={29:'3434',33:'4334',41:'4433'}
responses={29:('6322','0717'),33:('1044','3335'),41:('4225','1116')}
dirs=[(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]


def step(a,b):
    u=sum(np.roll(b,z,axis=i) for i in (-1,-2,-3) for z in (-1,1))
    return ((u+1)//3-a)%8


def word(a):
    return ''.join(map(str,a))


def val(a,p):
    return a[(...,)+p]


def guard(a):
    assert (a[...,62:66]==3).all()


def stationary(name='K',start=-8):
    a=b=np.full((4,4,4,128),3,dtype=np.int16)
    h={start:a,start+1:b}
    for u in range(start+2,49):
        a,b=b,step(a,b)
        if u==-6 and name=='K':
            b[:,2,2,0]=2
        for j,s in enumerate((1,-1,1,-1)):
            for i,r in enumerate((-3,3)):
                if u in (-4,0):
                    for z in (-1,1):
                        b[:,-j,j,r+z]=(b[:,-j,j,r+z]+s*(1 if u==-4 else -z))%8
                if u==-3:
                    b[:,-j,j,r]=(b[:,-j,j,r]+s*(1-np.array(pairs)[:,i]))%8
        h[u]=b
        guard(b)
    assert all(word(val(h[t],K))==s for t,s in expected.items())
    return h


def stripe(row):
    h={1:{},2:{}}
    for w,x in row.items():
        h[1 if w%2 else 2][w]=x
    return h


def activate(base,h,t):
    a,b=(base[u].copy() for u in (1,2))
    for v,u in ((a,1),(b,2)):
        for w,x in h[u].items():
            for j,s in enumerate((1,-1,1,-1)):
                assert (v[:,-j,j,w]==3).all()
                v[:,-j,j,w]=3+s*x
    out={1:a,2:b}
    for u in range(3,t+1):
        a,b=b,step(a,b)
        guard(b)
        out[u]=b
    return out


def replace(h,t,end=48):
    a,b=h[t-1],np.stack((h[t],h[t]))
    b[(...,)+K]=np.array([3,4])[:,None]
    out={t:b}
    for u in range(t+1,end+1):
        a,b=b,step(a,b)
        guard(b)
        out[u]=b
    return out


def score(base,t,row):
    h=activate(base,stripe(row),t)
    unchanged=all(np.array_equal(val(base[k],K),val(h[k],K)) for k in range(1,t+1))
    dst=replace(h,t)
    result=tuple(map(word,val(dst[48],M)))
    return unchanged,result,result==responses[t]


if __name__=='__main__':
    b=stationary()
    for t,u in [(29,-2),(41,1)]:
        row={-14:u,-16:2,-17:-2,-20:-1}
        print('binary',t,score(b,t,row))
    for t,r in zip(expected,[(-2,0,1,0,0,1,1),(0,2,1,0,-2,1,1),(-1,2,1,0,0,1,1)]):
        print('three',t,score(b,t,dict(zip(range(-14,-21,-1),r))))
