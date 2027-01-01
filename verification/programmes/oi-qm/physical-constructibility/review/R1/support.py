"""Independent test of the paper extension to actual, correlated supports."""
from itertools import combinations, permutations, product
from math import prod, lcm
from collections import Counter
from json import dumps

def bracket(x,y):
    return ((x & (y>>1) & 5) ^ (y & (x>>1) & 5)).bit_count()%2

def maps():
    for a,b,c,d in permutations(range(1,16),4):
        if (bracket(a,b),bracket(c,d),bracket(a,c),bracket(a,d),
            bracket(b,c),bracket(b,d))!=(1,1,0,0,0,0):
            continue
        src=[0,a,b,a^b]
        app=[0,c,d,c^d]
        yield [[s^e for e in app] for s in src]

def subsets(words):
    return [c for size in range(1,len(words)+1) for c in combinations(words,size)]

def volume(support):
    # One site. A singleton or affine line has internal rank zero,
    # a support of size three or four spans the rank-two plane.
    return 1+(len(support)>2)

def power(counts):
    return prod(x**x for x in counts)

def test():
    stats=Counter()
    example=None
    for T in maps():
        stats['symplectic_maps']+=1
        valid=[[e for e in range(4) if T[s][e]&3==s] for s in range(4)]
        if len(set(map(tuple,valid)))==1:
            continue
        for fibres in product(*map(subsets,valid)):
            E=set().union(*fibres)
            if all(E.issubset(row) for row in valid):
                continue
            # Every source occurs. The product enlarged to include all
            # apparatus values would change that source on some start.
            Z={T[s][e]>>2 for s,es in enumerate(fibres) for e in es}
            assert volume(E)==volume(Z) and len(Z)<=2**volume(E)
            stats['supports']+=1
            if len(E)<4 or len(Z)<4:
                stats['incomplete_supports']+=1
            if E!=Z: stats['changed_supports']+=1
            # Two conditional laws, one uniform per fibre and one tilted.
            for bias in (0,1):
                base=[{e:1+bias*((e+s)%4) for e in es} for s,es in enumerate(fibres)]
                units=lcm(*(sum(row.values()) for row in base))
                total=4*units
                X=[[0]*4 for _ in range(4)]
                Y=[[0]*4 for _ in range(4)]
                for s,row in enumerate(base):
                    for e,m in row.items():
                        n=m*units//sum(row.values())
                        X[s][e]=n
                        Y[s][T[s][e]>>2]+=n
                px=power(sum(X,[]))
                py=power(sum(Y,[]))
                pz=power(map(sum,zip(*Y)))
                assert px==py
                # Equality of exponentiated charges (logs base two).
                lhs=(2**volume(E))**total*px*total**total*pz
                rhs=(2**volume(Z))**total*pz*4**total*py*units**total
                assert lhs==rhs and 4**total*py>=pz
                guess=sum(map(max,zip(*Y)))
                ceiling=2**volume(E)*max(map(max,X))
                assert guess<=ceiling
                stats['laws']+=1
                if guess==ceiling:
                    stats['peak_equalities']+=1
                if example is None and guess==ceiling and len(Z)==4 and 1<guess<total:
                    example=dict(map=T,initial=X,exterior=Y)
    assert stats['symplectic_maps']==720 and stats['peak_equalities']>0
    assert stats['supports']>0 and stats['changed_supports']>0
    assert example is not None
    return dict(stats=stats,example=example)

if __name__=='__main__':
    assert __debug__
    print(dumps(test(),indent=2,sort_keys=True))
