"""Checks of the single-terminal four-pair XOR channel, Python 3.11+."""
from collections import Counter
from fractions import Fraction
from itertools import product

# Byte's low and high nibbles are the two rails. The columns of a grid
# are the eight low words of one parity. A raw row is a high nibble.
def parity(a):
    return a.bit_count() & 1

def byte(a,b):
    return a + 16*b

A = [a for a in range(16) if not parity(a)]
B = set(A).symmetric_difference([0,9,1,8])
H = set(A) | {16*b for b in B}
G = set()
for t in range(16):
    hi = t & ((t >> 1) | ((t & 1) << 3))
    G.add(byte(t ^ hi,hi))
for S in (G,H):
    assert len(S)==16
    for i in range(4):
        assert Counter((x>>i)&17 for x in S)=={0:8,1:4,16:4}
    print('H' if S==H else 'G', 'both rails',sum(x>=16 and x%16!=0 for x in S), 'of 16')
assert len({x^(17*y) for x in G for y in range(16)}) == 256
print('G tiles with equal-rail shifts')

# Quotient the high rows by the two-element period of B.
R = (0,3,5,6)
V = R + tuple(x^1 for x in R)
def raw(v):
    return (v, v^9)
assert {r for v in V for r in raw(v)} == set(range(16))
N = {v:{w for w in V if v^w in B} for v in V}
for v,w in product(V,repeat=2):
    assert (w in N[v]) == ((v!=w and parity(v)==parity(w)) or v^w==1)
    for i,j in product(raw(v),raw(w)):
        assert (w in N[v]) == (i^j in B)

# Choose a single representative listed word per occupied raw row.
# Bound vertical gains of those representatives by a directed cut
# between occupied and empty raw rows. Every extra word gains <=8.
best = -1000
possible = []
for profile in product(range(3),repeat=8):
    r = dict(zip(V,profile))
    d = sum(profile)
    cut = sum(r[v]*(2-r[w]) for v in V for w in N[v])
    best = max(best, cut-2*d)
    if d>11:
        continue
    # Necessary conditions for a complete cover with <=11 words.
    # At least five of eight columns are singletons. At most six slots
    # remain for rows outside the set of potential singleton vertices.
    missing = {v for v in V if r[v]<2}
    singles = {v for v in V if r[v] and missing<=N[v]}
    outside = {v for v in V if r[v]} - singles
    if not singles or sum(r[v] for v in outside)>6:
        continue
    possible.append(profile)
    # Equality forces three double columns, each entirely outside.
    assert sum(r[v] for v in outside)==6
    assert all(not missing <= (N[v]|N[w]) for v,w in product(outside,repeat=2))
assert best==32
print('H row profiles',3**8,'max(cut - 2d)',best,'K=16 cover <=',2*best+10*16)
print('profiles passing singleton filter for <=11 words in a grid',len(possible),
      'passing double filter',0)

def cols(p):
    return [a for a in range(16) if parity(a)==p]

# Use four whole high vertices, with no two matched, in both grids.
rows16 = [i for v in (0,3,4,7) for i in raw(v)]
book16 = [byte(a,b) for p in range(2) for a,b in zip(cols(p),rows16)]
assert len(set(book16))==16
def serve16(x):
    valid = [y for y in book16 if x^y in H]
    return max(valid,default=book16[-1])

def errors(serve):
    # Uniform input translation first, translation undone after decoding.
    return Counter(x^serve(x) for x in range(256))
e16 = errors(serve16)
covered = sum(e16[h] for h in H)
tv16 = Fraction(sum(abs(e16[h]-16*(h in H)) for h in range(256)),512)
print('H 16-word example covered',covered,'TV',tv16)
assert covered==224 and tv16==Fraction(1,8)

# A 12-word grid. The only wholly unlisted vertices are 0 and 2.
# Index the low columns by increasing order within their parity.
colrows = [[3],[10],[1],[8],[5,4],[12,13],[6,7],[15,14]]
book24 = {byte(a,b) for p in range(2) for a,C in zip(cols(p),colrows) for b in C}
assert len(book24)==24
def build_grid(p):
    choice = {}
    even_spares = []
    for j,(a,C) in enumerate(zip(cols(p),colrows)):
        for b in range(16):
            x = byte(a,b)
            vert = [byte(a,d) for d in C if b^d in B]
            horiz = [y for y in book24 if y//16==b and parity(y%16)==p]
            assert max(len(vert),len(horiz))==1
            if not horiz:
                choice[x] = vert[0]
            elif vert and parity((vert[0]^x)//16) and j in (4,5):
                choice[x] = vert[0]
            else:
                choice[x] = horiz[0]
                if vert and not parity((vert[0]^x)//16):
                    even_spares.append((x,vert[0]))
    assert len(even_spares)==48
    choice.update(even_spares[:24])
    assert len(choice)==128
    for x,y in choice.items():
        assert y in book24 and x^y in H
    return choice
response = build_grid(0) | build_grid(1)
e24 = errors(response.get)
def orbit(x):
    return (x!=0)+(x>=16)+(x>=16 and parity(x//16))
orbits = Counter()
for x,n in e24.items():
    orbits[orbit(x)]+=n
print('H 24-word translated counts by orbit', [orbits[i] for i in range(4)])
assert orbits == {0:16,1:112,2:96,3:32}

# Symmetries of H. Low rail: cycle 7 nonzero vectors of span(3,5,9),
# fixing the odd representative 1. High rail: rotate the quotient
# 3 -> 5 -> 6 -> 3, fix the odd coordinate and add a linear form
# of the three quotient bits in the period direction 9.
def vector(q):
    return (3 if q&1 else 0) ^ (5 if q&2 else 0) ^ (9 if q&4 else 0)
def low_map(turn):
    def rotate(q):
        for _ in range(turn):
            q = (q<<1) ^ (11 if q&4 else 0)
        return q
    return {vector(q)^b:vector(rotate(q))^b for q in range(8) for b in range(2)}

def high_map(turn,c):
    perm = {}
    for j,o,h in product(range(4),range(2),range(2)):
        a = R[j]
        b = 0 if j==0 else R[1+(j-1+turn)%3]
        perm[a^o^(9*h)] = b ^ o ^ (9*(h^parity(c & (j+4*o))))
    return perm

lmaps = [low_map(t) for t in range(7)]
hmaps = [high_map(t,c) for t in range(3) for c in range(8)]
for m in lmaps+hmaps:
    assert set(m.values()) == set(range(16))
    assert all(m[i^j]==m[i]^m[j] for i,j in product(range(16),repeat=2))
sym = Counter()
for l,h in product(lmaps,hmaps):
    def g(x):
        return byte(l[x%16],h[x//16])
    assert {g(x) for x in H}==H
    for x,n in e24.items():
        sym[g(x)]+=n
assert sym=={h:2688 for h in H}
print('H 24-word symmetrized counts',len(sym),'errors x',sym[0],'occurrences of',sum(sym.values()))
