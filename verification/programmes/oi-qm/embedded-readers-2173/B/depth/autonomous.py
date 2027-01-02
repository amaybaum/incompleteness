"""Two-slice initialization in open space. Absolute digits and all six neighbours."""
from packet import inject, stationary, val, word, guard, step, np, ref0, switch, K, M
from material import expected, responses, replace
from explore import advance
from itertools import product

# These are absolute axial coordinates. Values are signed displacements.
seeds={
0:({-20:-1,-18:-1,-16:-1,-14:1},{-19:-1,-17:1}),
29:({-20:-2,-16:-1},{-19:-2,-17:2,-15:1}),
33:({-20:-2,-18:-2,-16:1,-14:2,-12:-2},{-21:1,-19:-1,-17:1,-15:1,-13:-2}),
41:({-20:-1,-18:-1,-16:1,-14:1},{-19:-2,-15:-1})}


def reference(base,q,post=False,until=48):
    s=0 if post else q
    h={-8:inject(base[-8],seeds[s][0]),-7:inject(base[-7],seeds[s][1])}
    for u in range(-6,until+1):
        b=step(h[u-2],h[u-1])
        if u==-6:
            b[:,2,2,0]=(b[:,2,2,0]-1)%8
        if u==-4:
            b=inject(b,{-4:1,-2:1,2:1,4:1})
        if u==-3:
            for j,z in enumerate((1,-1,1,-1)):
                b[:,-j,j,-3]=(b[:,-j,j,-3]+z*np.array([1,1,0,0]))%8
                b[:,-j,j,3]=(b[:,-j,j,3]+z*np.array([1,0,1,0]))%8
        if u==0:
            b=inject(b,{-4:1,-2:-1,2:1,4:-1})
        if u==1 and post:
            b=inject(b,switch[q])
        guard(b)
        h[u]=b
    return h


def appointments(h,t):
    return tuple(map(word,val(replace(h,t)[48],M)))


def check():
    base=stationary()
    allrows={q:reference(base,q) for q in seeds}
    for q,h in allrows.items():
        # Independent reduced backward construction of the preparation.
        v={0:ref0,1:switch[q]}
        for u in range(-1,-9,-1):
            v[u]=advance(v[u+2],v[u+1])
        assert (v[-8],v[-7])==seeds[q]
        for u in range(-8,2):
            assert np.array_equal(h[u],inject(base[u],v[u]))
        print('setting',q,'at -1',v[-1],'at 1',v[1])
        for u in range(-8,1):
            assert np.array_equal(h[u][...,np.arange(-4,5)],base[u][...,np.arange(-4,5)])
        z=reference(base,q,post=True)
        assert all(np.array_equal(z[u],allrows[0][u]) for u in range(-8,1))
        assert all(np.array_equal(z[u],h[u]) for u in range(49))
        if q:
            assert all(np.array_equal(val(h[u],K),val(base[u],K)) for u in range(-8,q+1))
            assert appointments(h,q)==responses[q]
            print(' contact',word(val(h[q],K)),'memory',word(val(h[48],M)),
                  'replacements',*appointments(h,q))
    # Distinguish the physical contents of the old and current slice.
    for q,r in product(expected,repeat=2):
        h=allrows[q]
        alt=allrows[r]
        assert np.array_equal(h[0],alt[0])
        assert np.array_equal(h[-1][...,np.arange(-14,15)],alt[-1][...,np.arange(-14,15)])
        z=h[-1].copy()
        for w in (-19,-17,-15):
            z[...,w]=alt[-1][...,w]
        assert np.array_equal(z,alt[-1])
        assert np.array_equal(step(z,h[0]),alt[1])
        # Try just the most informative old stripe instead.
        z=h[-1].copy()
        z[...,-15]=alt[-1][...,-15]
        a,b=z,h[0]
        for u in range(1,49):
            a,b=b,step(a,b)
            guard(b)
        print('one old stripe',q,r,word(val(b,M)),
              'matches full terminal',np.array_equal(b,alt[48]))
    for w in (-15,-17,-19):
        print('old stripe j=0',w,[int(allrows[q][-1][0,0,0,w]) for q in expected])


if __name__=='__main__':
    check()
