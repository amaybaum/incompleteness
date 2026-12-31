"""Replicated physical maps. Index an entry by the logical centre, then
the offset of the actual physical site. All shifts act on the last 3 axes.
A physical site's bits are rearranged by a cubic symmetry along with its ports.
"""
from verify import G,vec
import numpy as np
from itertools import combinations,product,permutations
zero=(0,0,0)
D=tuple(tuple(k if j==i else 0 for j in range(3)) for i in range(3) for k in (1,-1))
B=(zero,)+D
L=tuple((d,e) for d,e in combinations(D,2) if sum(a*b for a,b in zip(d,e))==0)
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def neg(x):return tuple(-a for a in x)
def dist(x,y):return sum(abs(a-b) for a,b in zip(x,y))
def shift(A,d):return np.roll(A,neg(d),axis=(-3,-2,-1))
def rep(a,n):return np.repeat(a[None],n,axis=0)
def vote(a):
    return sum(((np.sum((a>>k)&1,axis=0)>len(a)//2).astype(np.uint8)<<k) for k in range(3))
def three(a,d,e):
    # word of i+d read at sites i, i+d, i+d+e.
    return shift(vote(a[[B.index(neg(d)),0,B.index(e)]]),d)
def thin(a):
    return rep(G(vote(a)),7)
def relay(A):
    C,H,R=A
    # C -> H and C -> R
    h=rep(vote(C),7)
    l=[]
    for d,e in L:
        u=three(C,d,e)
        v=three(C,e,d)
        l.append(rep((u&1)+2*(v&1)+4*((u<2)&(v<2)),3))
    # H,R -> C. Strict majority in ties on an unorganized start.
    w={d:[] for d in D}
    clear=np.ones(H.shape[1:],bool)
    for (d,e),p in zip(L,R):
        u=vote(p)
        w[d].append(u&1)
        w[e].append((u>>1)&1)
        clear&=u>=4
    vals=np.stack([sum(w[d])>2 for d in D]).astype(np.uint8)
    return rep(vec(vote(H),vals,clear),7),h,np.stack(l)

def geometry():
    paths=[]
    def link(src,out):
        paths.extend(dist(a,b) for a in src for b in out)
    link(B,B)
    for d,e in L:
        P=(zero,d,e)
        link(P,B)
        for j in (d,e):
            V=(zero,j,add(d,e))
            assert len(set(V))==3 and all(dist(x,j)<=1 for x in V)
            link(V,P)
    assert max(paths)==2 and len(L)==12
    assert max(dist(add(d,k),u) for d,k,u in product(B,repeat=3))==3
    # All 48 signed axis permutations preserve the route sets.
    for perm in permutations(range(3)):
        for signs in product((1,-1),repeat=3):
            def f(x):return tuple(x[j]*k for j,k in zip(perm,signs))
            assert set(map(f,B))==set(B)
            assert {frozenset(map(f,p)) for p in L}==set(map(frozenset,L))
            for d,e in L: assert f(add(d,e))==add(f(d),f(e))
    print('Maximum physical distances 3 direct, 2 relayed. All 48 symmetries preserve routes')
def damage(a,O,mask,rng):
    a=a.copy()
    for j,d in enumerate(O):
        hit=shift(mask,d)
        a[j][hit]=rng.integers(0,8,hit.sum(),dtype=np.uint8)
    return a

def checks():
    geometry()
    rng=np.random.default_rng(745)
    N=14
    shape=(N,N,N)
    def raw(k):return rng.integers(0,8,(k,)+shape,dtype=np.uint8)
    grid=np.indices(shape)
    colour=(grid[0]+2*grid[1]+3*grid[2])%7
    assert np.all(np.sort(np.stack([shift(colour,u) for u in B]),axis=0)==np.arange(7)[:,None,None,None])
    C=raw(7)
    y=vote(C)
    for t in range(48):
        y=G(y)
        C=thin(C)
        assert np.array_equal(C,rep(y,7))
        mask=(colour-t)%7<3
        C=damage(C,B,mask,rng)
        assert np.array_equal(vote(C),y)
    print('Direct, 48 ticks: 3/7 of physical sites overwritten each tick. Decoded sites tested',48*N**3)
    # Damage when redundancy has formed. Two consecutive subsequences evolve independently.
    A=(raw(7),raw(7),np.stack([raw(3) for _ in L]))
    hist=[]
    for t in range(1,51):
        A=relay(A)
        C,H,R=A
        y=vote(C)
        hist.append(y)
        assert np.array_equal(rep(y,7),C)
        if t>=3:assert np.array_equal(y,G(hist[-3]))
        mask=colour==(t%7)
        C=damage(C,B,mask,rng)
        H=damage(H,B,mask,rng)
        R=np.stack([damage(r,(zero,d,e),mask,rng) for r,(d,e) in zip(R,L)])
        A=C,H,R
        assert np.array_equal(vote(C),y)
    print('Relayed, 50 ticks: 1/7 of physical sites overwritten each tick. Recurrences tested',48*N**3)
    # A single four-site direct fault changes output of the next gate at an adjacent site.
    a=np.zeros((7,)+shape,np.uint8)
    a[:4,0,0,0]=1
    assert thin(a)[0,1,0,0]==1
    # Two faults on relay copies can fake a veto of an otherwise valid birth.
    H=np.zeros_like(a)
    H[:,0,0,0]=1
    R=np.full((12,3)+shape,4,np.uint8)
    assert relay((a,H,R))[0][0,0,0,0]==3
    R[0,:2,0,0,0]=0
    assert relay((a,H,R))[0][0,0,0,0]==1
    print('Overload attacks passed: 4 altered physical sites direct, 2 relayed')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    checks()
