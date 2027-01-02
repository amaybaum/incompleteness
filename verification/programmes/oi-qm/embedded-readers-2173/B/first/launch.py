"""Look for one-frame launches. Match only a target half-space and allow debris."""
from itertools import product
from audit import tests, station, launch, val, controls, K, check, actual
import numpy as np


def target(t,d):
    f={0:1,2:-2,4:2,6:-1}
    s=1 if (t+d)%2 else -1
    return [s*f.get(3*x-t+6+2*d,0) for x in range(-24,25)]


def waves():
    rows=list(product(range(-3,4),repeat=4))
    for d in (0,1):
        found=[]
        for t in range(1,8):
            a=np.zeros((len(rows),49),dtype=int)
            b=a.copy()
            z=[x for x in range(-4,5) if (x+t)%2==0][:4]
            b[:,24+np.array(z)]=rows
            good=np.ones(len(rows),dtype=bool)
            for u in range(t+1,23):
                s=(np.roll(b,-1,axis=1)+np.roll(b,1,axis=1)+1)//3
                a,b=b,s-a
                good&=(abs(b)<=3).all(axis=1)
                if u>=13:
                    good&=(b[:,24:]==np.array(target(u,d))[24:]).all(axis=1)
            for k in np.where(good)[0]:
                charges=tuple((p,w) for p,w in zip(z,rows[k]) if w)
                found.append((len(charges),sum(abs(w) for p,w in charges),t,charges))
            print('frame',d,t,int(good.sum()))
        print('candidate',d,sorted(found)[:5])
        print('at two',d,min(k for k in found if k[2]==2))


def check_two():
    for t,r,d in tests:
        a=launch('K',48,extra=station(r,d))
        displacement=np.array(target(1,d))
        increment=np.array(target(2,d))-(1+np.roll(displacement,1)+np.roll(displacement,-1))//3
        extra=[(u,-j,j,r+x-24,int(z)*(-1)**j)
               for u in (1,2) for j in range(4)
               for x,z in enumerate(displacement if u==1 else increment) if z]
        b=launch('K',48,extra=extra)
        assert all(np.array_equal(a[u],b[u]) for u in range(4,49))
        print('two-frame',t,len(extra),*actual(b,t),*check(b,t))


if __name__=='__main__':
    check_two()
    waves()


def single(r,d):
    row=[(-4,-2),(-2,2),(0,-2),(2,-1)] if d else [(-2,1),(0,-2)]
    return [(2,-j,j,r+p,v*(-1)**j) for p,v in row for j in range(4)]


if __name__=='__main__':
    for t,r,d in tests:
        package=single(r,d)
        a=launch('K',48,extra=station(r,d))
        b=launch('K',48,extra=package)
        first=[u for u in range(1,t+1) if not np.array_equal(val(a[u],K),val(b[u],K))]
        divergence=[u for u in range(1,49) if not np.array_equal(a[u],b[u])]
        print('single',t,len(package),*actual(b,t),*check(b,t),
              'early differences',first,'field differs on',len(divergence),'slices')


def one(r,d,T=5,e=1,repeat=True):
    return [(u+T-5,i,j,w*e,v,repeat) for u,i,j,w,v in single(r,d)]
