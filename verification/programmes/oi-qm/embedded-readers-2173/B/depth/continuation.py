"""How far can memory be used without a further script?"""
from certified import *
from blank import prepare
from autonomous import reference


def fresh(base,t):
    h=prepare(base,t,warm[t])
    a,s,b=controls[t]
    x=np.stack([h[t]]*2)
    x[(...,)+K]=np.array([3,4])[:,None]
    add(x,ports,a)
    y=step(h[t-1],x)
    add(y,[N]+side,[s]+list(b))
    return x,y


def split(b):
    # Substitute axis first, then all contexts, then the three site dimensions.
    masks=np.bitwise_or.reduce(1<<b,axis=(1,2))
    s=len(b)//2
    return (np.bitwise_or.reduce(masks[:s],axis=0)&
            np.bitwise_or.reduce(masks[s:],axis=0))==0


def trial(base,t):
    x,y=fresh(base,t)
    # All code values, with A absent after transmission.
    a,b=x.copy(),np.stack([y]*4)
    a[(...,)+K]=3
    b[(...,)+K]=3
    b[(...,)+N]=np.array([0,1,6,7])[:,None,None]
    memories=[]
    for u in range(2,11):
        a,b=b,step(a,b)
        b[(...,)+K]=3
        guard(b)
        hit=split(b)
        memories.append((int(hit[N]),int(hit[L]),int(hit.sum())))
        if u==2:
            assert hit[L]
            l=val(b,L)
            assert set(l[:2].ravel()).isdisjoint(set(l[2:].ravel()))
    # Actual first decision with substituted K. Vary L over all eight.
    z=step(x,y)
    a,b=y,np.stack([z]*8)
    b[(...,)+L]=np.arange(8)[:,None,None]
    onward=[]
    for u in range(3,9):
        a,b=b,step(a,b)
        guard(b)
        hit=split(b)
        onward.append((int((b!=b[0]).any(axis=(0,1,2)).sum()),int(hit.sum())))
    print(' ',t,'memory',memories)
    print(' ',t,'decision',onward)


if __name__=='__main__':
    h=stationary()
    for pulse in (False,True):
        print('with pulse',pulse)
        for t in expected:
            trial(reference(h,t) if pulse else h,t)
