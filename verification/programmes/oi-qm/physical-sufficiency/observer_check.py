"""Finite controls for the proofs in OBSERVERS.md. Standard library only."""
from itertools import product
from collections import Counter
from fractions import Fraction as F
import json


def square():
    # The vertex integer 2*b+j has side b. Enumerate all maps directly.
    def adj(i,j):
        return i//2 != j//2
    maps={s for s in product(range(4),repeat=4)
          if all(not adj(i,j) or adj(s[i],s[j]) for i,j in product(range(4),repeat=2))}
    assert len(maps)==32
    def flip(s):
        return s[0]//2
    def image(s):
        return frozenset(s)
    def after(s,a):
        return tuple(s[j] for j in a)
    ranks=Counter(len(image(s)) for s in maps)
    assert ranks=={2:8,3:16,4:8}
    pairs=triples=0
    for s,a in product(maps,repeat=2):
        u=after(s,a)
        pairs+=1
        assert u in maps and image(u)<=image(s)
        assert flip(u)==flip(s)^flip(a)
        if len(image(s))==2:
            assert len(image(u))==2
            for v in maps:
                assert (after(s,v)==u)==(flip(v)==flip(a))
        for v in maps:
            two=after(u,after(a,v))
            if min(map(lambda x:len(image(x)),[s,a,v]))==2:
                assert len(image(two))==2
            assert flip(two)==flip(s)^flip(v)
            triples+=1
    return [pairs,triples]


def driven(n,rev):
    seen=set()
    t=n*(1+rev)
    for seq in product((0,1),repeat=t):
        x=(0,)*n
        old=x
        for b in seq:
            z=(b,)+x[:-1]
            old,x=x,tuple(u^(v if rev else w) for u,v,w in zip(z,old,x))
        seen.add((x,old) if rev else x)
    assert len(seen)==2**t
    return len(seen)


def filter_test():
    # Immediately after a launch, next center has the known class of
    # the last launch and its incoming edge is known to miss.
    q=F(3,7)
    def hit(i,j):
        return ((i<3)!=(j<3)) or (i>=3 and j>=3 and (i-3)^(j-3)==1)
    def symbol(i):
        return 'A' if i<3 else 'B'
    p=[F(1)]
    for _ in range(80):
        p.append(q*(1-p[-1])/(1-q*p[-1]))
    assert len(set(p))==len(p)
    assert all(abs(p[i]-p[j])>=(1-q)*(q*(1-q))**i
               for j in range(1,len(p)) for i in range(j))
    validated=0
    for seed in (0,3):
        # Unlumped counts use all seven identities.
        states=Counter({('',seed,True):1})
        for n in range(1,14):
            nxt=Counter()
            yes=Counter()
            mass=Counter()
            for (path,i,prev),mult in states.items():
                for j in range(7):
                    miss=not hit(i,j)
                    mark=symbol(i) if prev and miss else '-'
                    nxt[(path+mark,j,miss)]+=mult
                    mass[path]+=mult
                    yes[path]+=mult*(mark!='-')
            assert sum(mass.values())==7**n
            for path,c in mass.items():
                k=len(path)-len(path.rstrip('-'))
                assert F(yes[path],c)==q*p[k]
                validated+=1
            states=nxt
    return validated


if __name__=='__main__':
    print(json.dumps(dict(square=square(),reversible=[driven(n,True) for n in range(1,8)],
                          rule60=[driven(n,False) for n in range(1,10)],
                          marked=filter_test()),sort_keys=True))
