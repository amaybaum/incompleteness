"""Exact 4-bit selector controls. Uniform integer sample lists before normalization.

An xor shift partitions the 16 rows into eight pairs. Its total variation
numerator is half the rowwise L1 distance. Both examples have full support.
"""
from itertools import product
from functools import lru_cache
from fractions import Fraction
from collections import Counter

def bisections(cell):
    cuts = set()
    for form in range(1,16):
        left = tuple(x for x in cell if (((x ^ cell[0]) & form).bit_count() % 2 == 0))
        if len(left) < len(cell):
            right = tuple(x for x in cell if x not in left)
            assert len(left) == len(right)
            cuts.add((left,right))
    return cuts

def adaptive(mass):
    # Exactly the 291 non-singleton affine cells and 645 unordered cuts.
    sizes = Counter()
    splits = Counter()
    @lru_cache(None)
    def best(cell):
        sizes[len(cell)] += 1
        if len(cell) == 2:
            return max(mass[x] for x in cell)
        cuts = bisections(cell)
        splits[len(cell)] += len(cuts)
        return max(best(left)+best(right) for left,right in cuts)
    answer = best(tuple(range(16)))
    assert sizes == {16:1,8:30,4:140,2:120}
    assert splits == {16:15,8:210,4:420}
    return answer

def contrast(name, heavy, mask, guess):
    mass = [1 + int(x in heavy) for x in range(16)]
    total = sum(mass)
    tv = [sum(abs(mass[x]-mass[x ^ d]) for x in range(16))//2
          for d in range(1,16)]
    fixed = [sum(max(mass[x],mass[x ^ d]) for x in range(16) if x < (x ^ d))
             for d in range(1,16)]
    assert all(2*s == total + v for s,v in zip(fixed,tv))
    wins = []
    for x in range(16):
        bit = mask(x)
        assert bit in (1,2)
        # The two inputs differ only at the proposed output.
        assert mask(x ^ bit) == bit
        assert guess(x ^ bit) == guess(x)
        right = int(bool(x & bit)) == guess(x)
        assert right == (x in heavy or name == 'sparse' and x == 7)
        if right:
            wins.append(x)
    assert len(wins) == 8
    chosen = sum(mass[x] for x in wins)
    print(name,'heavy',sorted(heavy),'total mass',total)
    print('TV numerators for shifts 1..15',tv)
    print('best fixed pair score',max(fixed),'selected score',chosen,'wins',wins)
    assert chosen == adaptive(mass) == sum(sorted(mass)[-8:])
    print('291 affine cells and 645 splits give optimum',chosen)
    return total, max(fixed), chosen

def sparse_guess(x):
    if not (x & 8):
        return int(bool(x & 4))
    return int(not (x & 4 and x & 1))

def linear_label(x):
    u = x >> 2
    v1 = x & 1
    v2 = (x >> 1) & 1
    return (v1,v2,v1 ^ v2,v1)[u]

def four_sites():
    sparse = {0,2,5,10,11,13,14}
    assert contrast('sparse', sparse, lambda x: 2 if x & 8 else 1,
                    sparse_guess) == (23,14,15)
    heavy = {x for x in range(16) if linear_label(x) == 0}
    assert contrast('linear', heavy, lambda x: 2 if x >> 2 == 1 else 1,
                    lambda x: (x >> 1) & 1 if x >> 2 == 2 else 0) == (24,15,16)
    # The six two-point top sets per 4-element block, all 36 pairs.
    pairs = [set((a,b)) for a in range(4) for b in range(a+1,4)]
    for first,second in product(pairs,repeat=2):
        assert any(all(not ((x ^ d) in block)
                       for block in [first,second] for x in block)
                   for d in (1,2,3))
    print('36 pairs of top sets share a separating shift')

def flags():
    # Unnormalized masses under four iid labels with Pr(0)=2/3.
    mass = [2**(4-x.bit_count()) for x in range(16)]
    assert sum(mass) == 81
    cells = {tuple(range(16))}
    for k,expected in enumerate((1,30,140,120)):
        assert len(cells) == expected
        children = set()
        best = Fraction(0)
        tested = 0
        for cell in cells:
            for left,right in bisections(cell):
                tested += 1
                children.update([left,right])
                a = sum(mass[x] for x in left)
                b = sum(mass[x] for x in right)
                best = max(best,Fraction(max(a,b),a+b))
        assert tested == (15,210,420,120)[k]
        assert best == Fraction(2**(k+1),1+2**(k+1))
        print('control rank',k,'cells',len(cells),'cuts',tested,'best',best)
        cells = children

if __name__ == '__main__':
    four_sites()
    flags()
