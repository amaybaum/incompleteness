"""Standard library verification. The positive channel and witnesses run on physical vertices."""
from collections import Counter
from itertools import product
from functools import lru_cache
import sys
if not __debug__:
    sys.exit("Run without -O so all checks are active.")

# The masks representing the message blocks and their physical site words.
# Face index 3*y+z, site index 4*y+z.
code = ((273,68,495,186), (84,257,495,186))
cells = ((0xca53,0x33cc,0x9669,0x6ff6),(0x35ac,0xcc33,0x9669,0x6ff6))

def expand(m,h,w):
    result=0
    for y,z in product(range(h-1),range(w-1)):
        if m & (1<<(y*(w-1)+z)):
            result ^= (3|(3<<w)) << (y*w+z)
    return result

def vertex_set(slices,h,w):
    return {(x,y,z) for x,m in enumerate(slices)
            for y,z in product(range(h),range(w)) if m>>(y*w+z)&1}

def tick(s,h,w,period=0):
    """Open transverse boundaries. Optional longitudinal period of an infinite repeating state."""
    t=set()
    for x in (range(period) if period else range(min(a for a,b,c in s)-1,max(a for a,b,c in s)+1)):
        for y,z in product(range(-1,h),range(-1,w)):
            tetra=[set(),set()]
            for i,j,k in product((0,1),repeat=3):
                pos=((x+i)%period if period else x+i,y+j,z+k)
                tetra[(i+j+k)%2].add(pos)
            if tetra[0]<=s or tetra[1]<=s:
                t.symmetric_difference_update(tetra[0]|tetra[1])
    return t

def witness(masks,length,period=0):
    s=vertex_set([expand(m,3,4) for m in masks],3,4)
    states=[]
    for _ in range(length):
        assert s not in states
        states.append(s)
        s=tick(s,3,4,period)
    assert s==states[0]
    return states

witness([12,30,51,33],4)
cycle=witness([12,33,30,51,33,12,51,30],8,8)
assert {((x+3)%8,y,z) for x,y,z in cycle[0]}==cycle[1]
witness([12,30,51,33,0,1,11,19,10,25,26,16],12)
print("Physical 3 x 4 periods 4, 8, 12 verified.")

# Every internal 3-slice input neighbourhood occurs inside a pair of blocks.
for b in (0,1):
    assert tuple(expand(m,4,4) for m in code[b])==cells[b]
for a,b in product((0,1),repeat=2):
    s=vertex_set(cells[a]+cells[b],4,4)
    t=tick(s,4,4)
    target=vertex_set((0,)+cells[1-a]+cells[1-b],4,4)
    assert {(x,y,z) for x,y,z in t if 1<=x<=6}=={p for p in target if 1<=p[0]<=6}
print("All four block pairs shift one slice and invert the data.")

# Check explicit first-arrival formula on a finite, non-repeating input.
# The read location is the first vertex of slice 20.
bits=[0,1,1,0,0,1,0,1,0,0,1]
s=vertex_set(sum((cells[b] for b in bits),()),4,4)
for t in range(21):
    ref=cells[bits[(20-t)//4]^(t%2)][(20-t)%4]
    assert int((20,0,0) in s)==(ref&1)
    if t%4==3:
        assert int((20,0,0) in s)==1-bits[5-(t+1)//4]
    s=tick(s,4,4)
print("Finite 44-slice sample at x=20, ticks 0..20 verified.")

# One way to see a damaging end. On an all-0 train truncated just after D,
# compare the *final four* slices after four steps, before the left end can matter.
s=vertex_set(cells[0]*4,4,4)
for _ in range(4):s=tick(s,4,4)
end=tuple(sum(1<<(4*y+z) for x,y,z in s if x==i) for i in range(12,16))
assert end==tuple(expand(m,4,4) for m in [16,0,0,16])
print("Blank right end of zero train: last masks after four ticks = 16 0 0 16.")

# Separate implementation of the local rule for single-site tests.
# Arrange physical masks as integers. Check each of 9 diagonal pairs.
squares=[(33<<i,18<<i) for i in (0,1,2,4,5,6,8,9,10)]
@lru_cache(None)
def fire(x,y):
    return sum(1<<j for j,(a,b) in enumerate(squares)
               if (x&a==a and y&b==b) or (x&b==b and y&a==a))

@lru_cache(None)
def vertex(m):return expand(m,4,4)

@lru_cache(None)
def dead(x):return fire(x,65535)==0

def clipped(v):
    f=[fire(x,y) for x,y in zip(v,v[1:])]
    return [vertex(x^y) for x,y in zip(f,f[1:])]

def classify(seq,slot,corner):
    v=list(sum((cells[b] for b in seq),()))
    p=8+slot
    v[p]^=1<<corner
    assert not any(map(dead,v))
    for t in range(1,5):
        v=clipped(v)
        pristine=sum((cells[b^(t%2)] for b in seq),())[:len(v)]
        if tuple(v)==pristine:return 0
        if any(map(dead,v)):return t
    raise AssertionError("Unclassified")

totals=[Counter() for _ in range(4)]
for seq in product((0,1),repeat=5):
    healed=[]
    for j in range(4):
        c=Counter(classify(seq,j,k) for k in range(16))
        totals[j].update(c)
        healed.append(c[0])
    assert healed==[6,8,0,4]
print("Single flip. Columns: repaired at 1, first cut at 2, 3, 4.")
for j,c in enumerate(totals):print("ABCD"[j],*(c[i] for i in (0,2,3,4)))
print("Every one of 32 contexts gives 18 repairs and 46 permanent cuts out of 64.")
print("PASS")
