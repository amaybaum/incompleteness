"""Physical source coding on remote signed stripes."""
from material import (stationary, expected, responses, guard, step, val, word,
                      dirs, K, M, replace)
import numpy as np

ref0={-20:1,-18:1,-16:-1,-14:1}
switch={
    29:{-15:-2},
    33:{-19:-2,-17:-1,-15:2},
    41:{-19:1,-17:1,-15:1},
    0:{}
}


def inject(b,f):
    c=b.copy()
    for w,x in f.items():
        for j,s in enumerate((1,-1,1,-1)):
            c[...,(-j)%4,j,w]=(c[...,(-j)%4,j,w]+s*x)%8
    return c


def emit(t,end=48):
    base=stationary()
    h={u:base[u].copy() for u in (-1,0)}
    h[0]=inject(h[0],ref0)
    for u in range(1,end+1):
        h[u]=step(h[u-2],h[u-1])
        if u==1:
            # Natural t=1 displacement on -19 from the two positive units.
            h[u]=inject(h[u],{-19:-1})
            h[u]=inject(h[u],switch[t])
            assert np.array_equal(h[1],inject(base[1],switch[t]))
        guard(h[u])
    if t:
        assert all(word(val(h[u],K))==word(val(base[u],K)) for u in range(1,t+1))
    return h


def table(t,end=52):
    h=emit(t)
    d=replace(h,t,end)
    assert tuple(map(word,val(d[48],M)))==responses[t]
    return d


def nbr(p,d):
    return ((p[0]+d[0])%4,(p[1]+d[1])%4,p[2]+d[2])


def contexts(t):
    d=table(t)
    for i,e in enumerate(dirs):
        n=nbr(M,e)
        old=val(d[47],n).ravel()
        parents=[nbr(n,f) for f in dirs if nbr(n,f)!=M]
        raw=np.array([val(d[48],p).ravel() for p in parents])
        h=1+raw.sum(axis=0)-3*old
        print(t,i,'M',word(val(d[48],M).ravel()),
              'old',word(old),'H mod 2',word(h%2),
              'other',','.join(map(word,raw)))


if __name__=='__main__':
    for t in expected:
        contexts(t)
