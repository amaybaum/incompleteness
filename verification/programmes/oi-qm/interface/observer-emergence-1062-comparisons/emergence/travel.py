"""Paired counterfactual experiments with and without a collective change."""
from physical import *
def main():
    if not __debug__:raise RuntimeError('Assertions required')
    N=28
    shape=(N,N,N)
    r=np.random.default_rng(313)
    C=thin(r.integers(0,8,(7,)+shape,dtype=np.uint8))
    alt=C.copy()
    alt[:,0,0,0]^=1
    isolated=C.copy()
    isolated[0,0,0,0]^=1
    assert np.array_equal(thin(isolated),thin(C))
    u,v,w=np.indices(shape)
    color=(u+2*v+3*w)%7
    for t in range(1,14):
        C=thin(damage(C,B,(color-t)%7<3,r))
        alt=thin(damage(alt,B,(color+t)%7<3,r))
        for d in D:
            idx=(0,)+tuple(t*h for h in d)
            assert (C[idx]^alt[idx])&1
        norm=sum(np.minimum(i,N-i) for i in (u,v,w))
        assert not np.any((C[0]!=alt[0]) & (norm>t))
    print('Six axial fronts, 13 ticks each: 78/78 collective differences, no exterior effect')
    print('Isolated flip repaired')
    # Recreate data slices from the dormant run.
    a=np.random.default_rng(20261228).integers(0,2,(48,)*3,dtype=np.uint8)
    lines=[]
    from verify import inputs
    for t in range(513):
        if t in (1,16,512):
            b=a>=2
            z=b.astype(int)*2+inputs(b).any(axis=0)
            for row in z[24]:lines.append(''.join(map(str,row)))
        if t<512:a=G(a)
    assert lines==open('slices.txt').read().splitlines()
    print('All three illustrated planes match')
if __name__=='__main__':main()
