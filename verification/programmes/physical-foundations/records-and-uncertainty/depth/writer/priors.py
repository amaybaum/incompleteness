"""Exact stock-size controls for the prior and scoring theorems. No packages."""
from itertools import product, permutations
from fractions import Fraction as F
from collections import defaultdict, deque
import json

def step(n, rows, i, j):
    # i=j swaps lanes, otherwise i controls j, first n bits q, next n p
    out=[]
    for x in rows:
        if i==j:
            b=((x>>i)^(x>>(n+i))) & 1
            y=x ^ (b<<i) ^ (b<<(n+i))
        else:
            y=x ^ (((x>>i)&1)<<j) ^ (((x>>(n+j))&1)<<(n+i))
        out.append(y)
    return tuple(out)

def orbit(n):
    a=tuple(i<<n for i in range(1<<n))
    seen={a}
    todo=deque([a])
    while todo:
        a=todo.popleft()
        for i,j in product(range(n), repeat=2):
            b=step(n,a,i,j)
            if b not in seen:
                todo.append(b)
                seen.add(b)
    return seen

def partition(n,k,rows):
    groups=defaultdict(lambda:defaultdict(list))
    mask=(1<<k)-1
    for h,x in enumerate(rows):
        groups[(x>>k)&((1<<(n-k))-1)][x&mask,(x>>n)&mask].append(h)
    return tuple(sorted(tuple(sorted(map(tuple,a.values()))) for a in groups.values()))

def all_flats(n,k):
    U=range(1<<n)
    spaces=set()
    for b in permutations(range(1,1<<n),k):
        s={0}
        for x in b:
            s|={y^x for y in s}
        if len(s)==(1<<k):
            spaces.add(tuple(sorted(s)))
    return {tuple(sorted(x^y for y in s)) for x in U for s in spaces}

def laws(n):
    if n<=2:
        return sorted(w for w in product(range(3),repeat=1<<n) if any(w))
    a=range(1<<n)
    # Every nonempty subset indicator, every mixture of one such
    # with a positive uniform weight, and two other laws.
    laws={tuple(c+((mask>>i)&1) for i in a) for mask in range(1,256) for c in (0,1)}
    return sorted(laws | {tuple(2**i for i in a),tuple(3**i.bit_count() for i in a)})

def mass(w,a):
    return sum(w[i] for i in a)

def test(n):
    orb=orbit(n)
    weights=laws(n)
    blocks=[]
    for k in range(1,n+1):
        parts={partition(n,k,r) for r in orb}
        flats=all_flats(n,k)
        fibres={x for part in parts for x in part}
        assert all(len(group)==1<<k for group in fibres)
        for w in weights:
            S=sum(w)
            def best(group):
                return max(mass(w,g) for g in group)
            def total(group):
                return sum(mass(w,g) for g in group)
            actual=max(F(best(f),total(f)) for f in fibres if total(f))
            opt=max(F(max(w[i] for i in a),mass(w,a)) for a in flats if mass(w,a))
            assert actual==opt
            if k==1:
                assert actual==F(max(w),max(w)+min(w))
                full=max(sum(map(best,p)) for p in parts)
                assert full==max(sum(max(w[i],w[i^d]) for i in range(1<<n))//2
                                 for d in range(1,1<<n))
        # Cache accepting sets once to keep the exact loops small.
        guesses={tuple(i for i,x in enumerate(row)
                    if ((x&1)^(((x&ext)&a).bit_count()%2))==c
                    and (((x>>n)&1)^(((x&ext)&b).bit_count()%2))==d)
                for ext in [(1<<n)-2] for row in orb
                for a,b in product(range(0,1<<n,2),repeat=2)
                for c,d in product((0,1),repeat=2)} if k==1 else set()
        if k==1:
            for w in weights:
                assert (max(mass(w,g) for g in guesses)==
                        max(mass(w,a) for a in all_flats(n,n-1)))
        blocks.append(dict(k=k,partitions=len(parts),flats=len(flats),
                           single_site_affine_success_sets=len(guesses)))
    return dict(n=n,words_up_to_rows=len(orb),laws=len(weights),targets=blocks)

if __name__=="__main__":
    checks=list(map(test,(1,2,3)))
    print(json.dumps(dict(exact=True,stocks=checks),sort_keys=True,indent=2))
