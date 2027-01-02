"""Run python3 -IB test_d.py PATH_TO_EMBEDDED_READERS_2173. No author code imports."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
from pathlib import Path
import json
import re
import sys

root = Path(sys.argv[1])
X = range(256)
N = range(16)
J = range(8)
par = lambda x: (x & 15).bit_count() % 2
A = {x for x in N if not par(x)}
B = {1, 3, 5, 6, 8, 10, 12, 15}
H = A | {b * 16 for b in B}
G = {sum(1 << (j + 4 * bits[(j+1) % 4]) for j in range(4) if bits[j])
     for bits in product([0, 1], repeat=4)}
pi = lambda y, v: min(y, y ^ v)
assert len(H) == len(G) == 16
assert not set(map(par, H)) - {0}

def lean_numbers(file, name):
    source = (root / 'D' / 'depth' / file).read_text()
    arr = re.search(r'def ' + name + r' : List Nat := (\[[^\]]+\])', source)
    return json.loads(arr[1])

assert set(lean_numbers('Within.lean', 'g')) == G
assert set(lean_numbers('Within.lean', 'h')) == H

# Coverage bound of the pinned H predecessor. Charge each occupied row
# exactly once. There are at most eight fresh vertical cells per extra word.
V = [{r ^ b for b in B} for r in N]
for k in range(17):
    for rows in combinations(N, k):
        hits = 8*k + sum(len(V[r].difference(rows)) for r in rows)
        assert hits <= 10*k + 32
# An 11-word fully covering grid must have a singleton column.
# Translate its row to 0. At most 3 excess words over the eight columns.
checked = 0
for count in range(4):
    for extra in combinations(B, count):
        rows = (set(N) - B) | set(extra)
        need = set(N) - rows
        must = {r for r in rows if not need <= V[r]}
        assert must
        for m in range(2, 5):
            for col in combinations(rows, m):
                if need <= set().union(*(V[r] for r in col)):
                    # No combination of larger columns within budget can
                    # include all rows that cannot be used as singletons.
                    assert 3*len(must.intersection(col)) < (m-1)*len(must)
        checked += 1
assert checked == 93
print('H list coverage checked on all 65536 row sets and 93 normalized short grids')

# Odd erasures. Run the fixed 12-symbol table in the v=1 chart and lift
# all other odd cases by reading the unique even representative.
tab = lean_numbers('Split.lean', 'table')
assert len(set(tab)) == 12 and len(tab) == 256
assert set(tab) == set(lean_numbers('Split.lean', 'code'))
assert Counter(t ^ pi(i, 1) for i, t in enumerate(tab)) == Counter({pi(e, 1):16 for e in H})
for v in X:
    if par(v):
        section = {pi(y, v): y for y in X if not par(y)}
        assert len(section) == 128
        for x in X:
            u = section[pi(x, v)]
            assert u ^ (v * par(x)) == x
            assert all(section[pi(x ^ e, v)] == u ^ e for e in H)
print('12 symbols, all 128 odd directions, parity inversion')

# New templates for three hard directions. The default common syndrome
# low[0:3] XOR high[1:4] is bijective on A and on 16*B separately.
# Conjugate by invertible maps of the two nibbles preserving A and B.
def autos(S):
    family = {}
    for basis in permutations(range(1, 16), 4):
        row = [0]
        for b in basis:
            row += [x ^ b for x in row]
        if len(set(row)) == 16 and {row[t] for t in S} == S:
            for i, j in enumerate(row):
                family.setdefault(i, {})[j] = row
    return family

L, R = autos(A), autos(B)
patterns = {
    3: ({0,5,9,12,16,80,128,192}, [215,84,176], [99,67,88]),
    32: ({0,3,9,10,16,96,128,240}, [138,205,156], [24,205,4]),
    48: ({0,5,6,9,10,80,160,192}, [120,181,243], [138,205,188])}
default = (A, [33,66,132], [33,66,132])
def match(v):
    for a, l in L[v%16].items():
        for b, r in R[v//16].items():
            t = a + 16*b
            if t in patterns or (a & 7) == b >> 1:
                return t, [l[x%16] + 16*r[x//16] for x in X]

counts = Counter()
for v in range(1, 256):
    if v == 144:
        assert match(v) is None
        continue
    t, z = match(v)
    split, p, q = patterns.get(t, default)
    counts[t if t in patterns else 0] += 1
    assert len(set(z)) == 256 and {z[e] for e in H} == H
    for which, matrix in ((True, p), (False, q)):
        f = [sum(((z[x] & mask).bit_count() % 2) << j for j, mask in enumerate(matrix)) for x in X]
        assert all(f[x] == f[x^v] for x in X)
        lookup = {f[e]: e for e in H if (z[e] in split) == which}
        assert len(lookup) == 8
        for seed in J:
            code = {pi(x ^ lookup[f[x]^seed], v) for x in X}
            assert len(code) == 16 and all(f[y] == seed for y in code)
print('New 16-message erasure certificates by template', sorted(counts.items()))

# The other case. Use every column permutation. Accumulate the joint
# counts of the image of a fixed column and the preimage of a response.
inverses = [[[Counter() for ret in J] for moved in J] for before in J]
for perm in permutations(J):
    for before, moved in enumerate(perm):
        for ret, target in enumerate(perm):
            inverses[before][moved][target][ret] += 1
book = [0, 0, 1, 1, 2, 3, 4, 5]
for x in X:
    words = sorted(i for i in N if par(i) == par(x))
    before = words.index(x%16)
    hist = Counter()
    for shift, moved in product(J, repeat=2):
        high = (x//16) ^ shift
        hits = {pi(high ^ b, 9) for b in B if book[pi(high ^ b, 9)] == moved}
        assert len(hits) <= 1
        r = next(iter(hits), pi(high, 9))
        for idx, n in inverses[before][moved][book[r]].items():
            hist[16*(r ^ shift) + words[idx]] += n
    expected = Counter(pi(x^e, 144) for e in H)
    assert hist == Counter({y: n * 20160 for y, n in expected.items()})
print('v=144, 256 inputs x 8 row shifts x 40320 permutations')

# Peak and nonpeak incidences directly from the channel. Test both
# parities, all 32 rows, and the grouping used in the quantitative proof.
def row(x):
    return par(x), x//16
def group(x):
    return par(x), pi(x//16, 9)
blocks = {frozenset(x ^ (u*16) for u in [0,3,5,6]) for x in X}
for v in [3,144]:
    law = [Counter(pi(x^e, v) for e in H) for x in X]
    out = set().union(*law)
    assert len(out) == 128
    for y in out:
        peak = {x for x in X if law[x][y] == 2}
        assert len(peak) == 8 and max(d[y] for d in law) == 2
        if v == 3:
            assert peak == {x for x in X if row(y) == row(x)}
        else:
            assert peak == {y ^ (b*16) for b in B}
            hits = Counter(row(x) for x in X if group(x) != group(y) and law[x][y])
            assert max(hits.values()) == 1
    if v == 3:
        assert all(sum(n for y, n in d.items() if row(x)==row(y)) == 8 for x,d in enumerate(law))
    else:
        for block in blocks:
            assert len({group(x) for x in block}) == 4
            assert all(law[x][pi(y, v)] == 2 for x,y in permutations(block, 2))
for vec in product((0,1), repeat=4):
    assert sum(a*b for a,b in permutations(vec, 2)) >= 2*sum(vec)-2
assert Fraction(112, (5*16+18*7)*32 + 5*16*32 + 7*256) == Fraction(7,684)
print('Peak and forbidden incidences, both parities, and block inequality vertices')

# Posterior costs computed as overlap of the two sets of possible inputs.
for S in (G,H):
    assert all(Counter(((e>>i)&1, (e>>(i+4))&1) for e in S)
               == Counter({(0,0):8, (1,0):4, (0,1):4}) for i in range(4))
    fees = []
    for v in (3,144):
        allowed = {y: {x for x in X if (x^y) in S or (x^y^v) in S}
                   for y in X if pi(y,v)==y}
        fees.append(min(len({y^e for e in S} - allowed[z]) for y in X
                        for z in allowed if z != pi(y,v)))
    assert fees == ([9,9] if S == G else [8,8])
assert len({(pi(y,3),pi(y,144)) for y in X}) == 256
ports = [9+24*j+offset for offset in [0,6] for j in range(4)]
distance = lambda u,w: min((u-w)%96, (w-u)%96)
assert min(max(distance(i,z) for z in ports) for i in range(96)) == 39
assert min(distance(ports[i],ports[j]) for i,j in combinations(J,2) if i%4 != j%4) == 18
diff = [int(i in H)-int(i in G) for i in X]
for i in J:
    for x in X:
        y = x ^ (1<<i)
        if y > x:
            diff[x],diff[y] = diff[x]+diff[y],diff[x]-diff[y]
assert sum(bool(z) for z in diff) == 150
print('Costs G=(9,9), H=(8,8), 256 deterministic pairs, geometry 39/18, 150 Walsh modes')

# Rebuild the integrated trajectory directly on alternating signed stripes.
# Deviations are around 3. Four transverse background contributions sum to
# 12; neighboring signs cancel off the stripes. Verify each sign separately.
programs = json.loads((root/'common'/'joint'/'additions.json').read_text())
assert list(map(len, programs)) == [99,108,104]
def trajectory(k,a,b,direction):
    initial = {direction*16:-1, direction*20:2}
    additions = [(-4,w,1) for w in [-4,-2,2,4]]
    additions += [(-3,-3,1-a), (-3,3,1-b), (0,-4,1), (0,-2,-1), (0,2,1), (0,4,-1)]
    additions += programs[k]
    control = Counter()
    for t,w,d in additions:
        control[t,direction*w] += d
    assert max(t for t,w in control) == 66
    past, now = initial, {}
    answers, short = {}, {}
    def update(old,s,c):
        return ((s+1)//3 - old + c + 3) % 8 - 3
    for t in range(-4,220):
        nxt = {}
        for w in range(-260,261):
            old = past.get(w,0)
            s = now.get(w-1,0)+now.get(w+1,0)
            c = control[t,w]
            value = update(old,s,c)
            assert value == -update(-old,-s,-c)
            if value:
                nxt[w] = value
        assert all(abs(w)<259 for w in nxt)
        answers[t] = {i: 3+nxt.get(direction*i,0) for i in [1,2,3,16,17]}
        if 20 <= t <= 34:
            short[t] = nxt
        past, now = now, nxt
    return answers, short

records_short = {}
record = []
for k,a,b,direction in product(range(3),range(2),range(2),[-1,1]):
    d, short = trajectory(k,a,b,direction)
    if direction == 1:
        records_short[k,a,b] = short
    assert (d[9][1],d[9][3]) == (3-a,4-b)
    assert {d[t][j] for t,j in [(21,1),(22,2),(35,3)]} == {3+(a,b,a^b)[k]}
    assert d[118][16] != d[158][16]
    for t in [158,178,198,218]:
        assert d[t][16] == [2,4,3,1][2*a+b]
        assert d[t+1][17] == 3+(a^b)
    if k == 0 and direction == 1:
        record.append(tuple(d[t][16] for t in [118,138,158]))
print('24 signed trajectories through tick 219. Samples 118, 138, 158', record)

def raw(rows,k,edit,g,wipe):
    # Reconstruct the exact signed state on both slices at one cut.
    # Propagate the edited raw digits on the backwards cone of (35, 3).
    first_t, addr, s=edit
    def fill(t):
        return {((-j)%4,j,w): (-1)**j * d for w,d in rows[t].items() for j in range(4)}
    old, now=fill(first_t-1),fill(first_t)
    now[0,0,addr]=s*g
    copy=None
    for t in range(first_t+1,36):
        c={((-j)%4,j,w): (-1)**j*d for n,w,d in programs[k] if n==t for j in range(4)}
        nxt={}
        for i,j,w in product(range(4),range(4),range(3+t-35,4+35-t)):
            q=i,j,w
            h=now.get(((i-1)%4,j,w),0)+now.get(((i+1)%4,j,w),0)
            h+=now.get((i,(j-1)%4,w),0)+now.get((i,(j+1)%4,w),0)
            h+=now.get((i,j,w-1),0)+now.get((i,j,w+1),0)
            x=((h+1)//3-old.get(q,0)+c.get(q,0)+3)%8-3
            if x:nxt[q]=x
        if wipe and t>=23:
            nxt[0,0,1]=0
        if t==22:copy=nxt.get((0,0,2),0)
        old,now=now,nxt
    return copy,now.get((0,0,3),0)

runs = 0
for (k,a,b), rows in records_short.items():
    edits = [(21,1,1),(22,2,1),(24,2,-1),(28,2,-1),(34,2,1)]
    for edit,g,wipe in product(edits, range(2), range(2)):
        copy,act = raw(rows,k,edit,g,wipe)
        if edit[0] == 21:
            assert copy == g
        assert act == g
        runs += 1
print('Positive orientation, independent raw edits steering the short response', runs)

# Onset opportunities, with exact stationary references formed by cycling
# all phases. Constant trajectories are useful negative controls.
for size in range(1,10):
    for cycle in product(range(2),repeat=size):
        val = lambda i: cycle[i % size]
        for h in range(2,12):
            starts, changes = set(), set()
            for i in range(size):
                if val(i)!=val(i+1) and all(val(t)==val(i+1) for t in range(i+1,i+h+1)):
                    starts.add(i)
                if val(i)!=val(i+2) and all(val(t)==val(i+2) for t in range(i+2,i+h+2)):
                    changes.add(i)
            assert changes <= starts | {(i-1)%size for i in starts}
            assert h*len(starts)<=size and h*len(changes)<=2*size
print('All phases of binary cycles of periods 1-9, h=2-11')

# Count all placements of the positive target half on four joint cells.
# No conditional independence given the target is assumed here.
for n in range(2,33,2):
    for a,b in product(range(n+1), repeat=2):
        if (a*b)%n:
            continue
        z, w = (a*b)//n, ((n-a)*(n-b))//n
        for u in range(z+1):
            for v in range(w+1):
                if 0 <= n//2-u-(w-v) <= n-z-w:
                    total = 2*(u+v)+(n-z-w)
                    assert (3*n-total)**2 >= 2*n*n
print('All independent binary reports and fair couplings at even sizes 2-32')

# The setting leakage ambiguity. Hide all but one label parity X.
# Reference uniform on (X, seed), two settings average to the reference.
ref = [Fraction(1,4)]*4
p = [Fraction(n,4) for n in [2,1,0,1]]
q = [Fraction(n,4) for n in [0,1,2,1]]
assert all(a+b == 2*c for a,b,c in zip(p,q,ref))
err = lambda law: (law[1]/sum(law[:2]) + law[2]/sum(law[2:]))/2
tv = sum(abs(x-y) for x,y in zip(ref,p))/2
assert err(ref) - err(p) == Fraction(1,3) > tv == Fraction(1,4)
print('Moved X marginals, joint TV',tv,'uniform conditional flag error',err(ref),'to',err(p))
