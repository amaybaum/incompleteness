"""Open-ended axial slab with two checked quiet guard layers on each end."""
from itertools import product
import numpy as np

dirs = ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
pairs = list(product(range(2), repeat=2))
K = (1,3,-3)
O = (0,0,0)
menu = {'K': (K,(29,33,41)), 'W': (O,(4,6,10))}


def nbr(x,d):
    i,j,w = (v+z for v,z in zip(x,d))
    return (i%4,j%4,w)


def val(b,p):
    return b[(...,)+p]


def word(a):
    return ''.join(map(str,a))


def step(a,b):
    h = sum(np.roll(b,s,axis=k)
            for s in (-1,1) for k in (-3,-2,-1))
    return ((h+1)//3-a)%8


def guard(b):
    m=b.shape[-1]//2
    assert (b[...,m-2:m+2]==3).all()


def launch(name,end,side=4,repeat=True,prior=None,hand=1,extra=(),defect=True):
    assert __debug__ and side%4 == 0
    spare = pairs if name=='W' else [(0,0)]
    n = len(spare)*4
    x,y = np.array(pairs*len(spare)).T
    p,q = np.repeat(np.array(spare),4,axis=0).T
    drives = {}

    def add(t,i,j,w,v,rep=True):
        for u,l in product(range(0,side if rep else 4,4),repeat=2):
            drives.setdefault(t,[]).append((u+i%4,l+j%4,w,v))

    def pulse(t,r,P,d,c):
        for j in range(4):
            for z in (-1,1):
                add(t-4,P-j,j,r+z,(-1)**j)
                if c:
                    add(t,P-j,j,r+z,(-1)**j*(-z*c))
            add(t-3,P-j,j,r,(1-d)*(-1)**j)

    if prior is not None:
        pulse(-48,-3,0,prior[0],prior[2])
        pulse(-48,3,0,prior[1],prior[2])
    if name=='K':
        if defect:
            add(-6,2,2,0,-1,repeat)
    else:
        assert name=='W' and hand==1
        for r,d,c in ((-23,p,1),(-17,0,1),(17,1,-1),(23,q,-1)):
            pulse(-46,r,2,d,c)
        add(-8,1,3,0,1,repeat)
        add(-7,1,2,0,-1,repeat)
    pulse(0,-3,0,x,hand if name=='K' else 0)
    pulse(0,3,0,y,hand if name=='K' else 0)
    for contact in extra:
        add(*contact)
    a = b = np.full((n,side,side,128),3,dtype=np.int16)
    h = {}
    for t in range(min(drives),end+1):
        z=step(a,b)
        assert np.array_equal(step(z,b),a)
        for i,j,w,v in drives.get(t,()):
            z[:,i,j,w]=(z[:,i,j,w]+v)%8
        guard(z)
        a,b=b,z
        if t>=1:
            h[t]=z
    return h


def controls(name,h):
    p,ts = menu[name]
    target = ('3434','4334','4433') if name=='K' else ('4433','3232','4232')
    for t,s in zip(ts,target):
        for off in (-1,0,1):
            assert word(val(h[t+off],p))==('3333' if off else s)*(1 if name=='K' else 4)


def contexts(name,h):
    p,ts = menu[name]
    for t in ts:
        for d in dirs:
            n=nbr(p,d)
            old=val(h[t-1],n)
            others=sum(val(h[t],nbr(n,e)) for e in dirs if nbr(n,e)!=p)
            natural=val(h[t+1],n)
            assert np.array_equal(natural,((1+others+val(h[t],p))//3-old)%8)
            print(name,t,dirs.index(d),word(old),','.join(map(str,others)),
                  word(natural))
            alpha = sorted(set(val(h[t],p)))
            for u in range(-3,4):
                parts = [set(((1+others+z+u)//3-old)%8) for z in alpha]
                if sum(map(len,parts))==len(set.union(*parts)):
                    print('bias',u,'separates',alpha)


if __name__=='__main__':
    for name in menu:
        h=launch(name,max(menu[name][1])+1)
        controls(name,h)
        contexts(name,h)
