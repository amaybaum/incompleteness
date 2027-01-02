"""Diagnostics for the selected single-frame pulses."""
import numpy as np
from audit import launch, tests, step, edit, val, dirs, dec, M, K, words, guard
from launch import single


def record(h,t):
    a,b=h[t-1],np.stack((h[t],h[t]))
    b[(...,)+K]=np.array([3,4])[:,None]
    z={t:b}
    for u in range(t+1,49):
        a,b=b,step(a,b)
        guard(b)
        z[u]=b
    assert words(val(b,M))==words(edit(h,t))
    return z


def timing(t,z):
    good=[]
    for u in range(t+1,49):
        a,b=z[u-1],z[u].copy()
        b[(...,)+K]=3
        for _ in range(u+1,49):
            a,b=b,step(a,b)
            b[(...,)+K]=3
            guard(b)
        if all((v in dec[t])==(i==0) for i,r in enumerate(val(b,M)) for v in r):
            good.append(u)
    print('clamp with 3 at and after',good)


def action(t,z):
    alphabet=sorted(set(val(z[48],M).ravel()))
    ok=np.array([v in dec[t] for v in alphabet])
    b=np.repeat(z[48][None,...],len(alphabet),axis=0)
    b[(...,)+M]=np.array(alphabet)[:,None,None]
    b[(...,)+K]=3
    a=z[47]
    for u in range(49,53):
        a,b=b,step(a,b)
        b[(...,)+K]=3
        guard(b)
        for radius in [1,4]:
            sites=[(i,j,w) for i in (-1,0,1,2) for j in (-1,0,1,2) for w in range(-radius,radius+1)
                   if 0<abs(i)+abs(j)+abs(w)<=radius and (i+j+w+u)%2==0]
            candidates=[]
            for q in sites:
                p=((M[0]+q[0])%4,(M[1]+q[1])%4,M[2]+q[2])
                vals=val(b,p)
                bad=(vals[ok].ravel()[:,None]==vals[~ok].ravel()[None,:])
                candidates.append(bad)
            if not candidates:
                continue
            failed=np.logical_and.reduce(candidates)
            wins=[(sites[i],sites[j]) for i,c in enumerate(candidates) for j in range(i)
                  if not np.any(c&candidates[j])]
            print('time',u,'radius',radius,'ambiguous pairs',int(failed.sum()),
                  'two-digit wins',len(wins),wins[:1])


if __name__=='__main__':
    for t,r,d in tests:
        h=launch('K',48,extra=single(r,d))
        z=record(h,t)
        print('source',t,'M at 48',words(val(z[48],M)))
        timing(t,z)
        action(t,z)
