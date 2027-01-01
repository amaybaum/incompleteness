"""Independent raw-field audit. Run with python3 -IB controls.py and NumPy."""
from collections import Counter
from functools import cache
from itertools import product
import numpy as np

pairs = tuple(product((0, 1), repeat=2))
# Axial position followed by transverse j, at i = -j modulo the period.
sites = [(w, j) for w in (-4, -2, 2, 4) for j in range(-1, 2)
         if abs(w) + 2 * abs(j) <= 4]
ask = np.array([1 if (w in (-4, 2)) == (j == 0) else -1 for w, j in sites])
digits = np.arange(-3, 5, dtype=np.int8)
drives = [digits.reshape((1,)*k + (8,) + (1,)*(7-k)) for k in range(8)]


def cylinder(L, x, y):
    commands = {(w, j % L): drives[k] for k, (w, j) in enumerate(sites)}

    @cache
    def cell(t, i, j, w):
        if t < -4:
            return 3
        adjacent = [(i, j, w+1), (i, j, w-1), (i, j-1, w), (i, j+1, w),
                    (i+1, j, w), (i-1, j, w)]
        s = sum(cell(t-1, a % L, b % L, c) for a, b, c in adjacent)
        v = (1+s)//3 - cell(t-2, i, j, w)
        if (i+j) % L == 0:
            if t == -4 and abs(w) in (2, 4):
                v += (-1)**j
            elif t == -3 and abs(w) == 3:
                v += (-1)**j * (1 - (x if w < 0 else y))
            elif t == 0:
                v = v + commands.get((w, j), 0)
        return v % 8

    out = cell(4, 0, 0, 0)
    cell.cache_clear()
    return out


def residual(profiles):
    # All 00, period four. Support through tick 45 stays in |w| <= 53.
    cur = np.full((len(profiles), 4, 4, 128), 3, dtype=np.int8)
    old = cur.copy()
    for t in range(-4, 46):
        s = 1 + sum(np.roll(cur, r, a) for r in [-1, 1] for a in [1, 2, 3])
        old, cur = cur, (s//3 - old) % 8
        if t in (-4, -3):
            for w in ((-4, -2, 2, 4) if t == -4 else (-3, 3)):
                for j in range(4):
                    cur[:, -j, j, w] += (-1)**j
        if t == 0:
            for (w, j), c in zip(sites, profiles.T):
                cur[:, -j, j, w] = (cur[:, -j, j, w]+c) % 8
        if t == 4:
            assert (cur[:, 0, 0, 0] == 4).all()
    return sum(np.count_nonzero(f[..., -7:] != 3, axis=(1, 2, 3)) +
               np.count_nonzero(f[..., :8] != 3, axis=(1, 2, 3)) for f in [old, cur])


def match_report(a, b, c, d):
    # Cross-check the *paper* factorization against the raw output arrays.
    def M(t):
        return (t+3)%8 - 3
    def R(t):
        return (t+1)//3
    def summary(inner, outer, l, r, x):
        u, v = M(inner+x-1), M(outer+x-1)
        l, r = M(l+1-x), M(r+1-x)
        h, k = R(u), M(2+R(u+v))
        g, G = R(l), R(r)
        p, P = R(u+l), R(u+r)
        return h, M(R(h+k+2*(p+P))-u), g, G, R(h+p+g), R(h+P+G)
    lo = [summary(*(drives[k] for k in (2,0,1,3)), x) for x in (0,1)]
    hi = [summary(*(drives[k] for k in (5,7,4,6)), x) for x in (0,1)]
    table = np.stack(np.broadcast_arrays(*lo[0], *lo[1]), axis=-1)
    assert len(np.unique(table.reshape(-1,12), axis=0)) == 1032
    for (x,y), raw in zip(pairs, (a,b,c,d)):
        h,q,g,G,i,j = lo[x]
        H,Q,f,F,I,J = hi[y]
        m = R(h+H)
        z = M(R(m+q+2*(i+j))-h)
        Z = M(R(m+Q+2*(I+J))-H)
        u = R(m+R(g+f)+i+I)
        v = R(m+R(G+F)+j+J)
        assert np.array_equal(3+M(R(z+Z+2*(u+v))-m), raw)
    print("Raw vs arm formula", 4*8**8, "digits, 1032 local classes")


def audit(L):
    a, b, c, d = [cylinder(L, x, y) for x, y in pairs]
    match_report(a,b,c,d)
    assert a.shape == (8,)*8
    parity = np.argwhere((a == 4) & (b == 3) & (c == 3) & (d == 4)) - 3
    reverse = np.count_nonzero((a == 3) & (b == 4) & (c == 4) & (d == 3))
    sizes = Counter(map(int, np.count_nonzero(parity, axis=1)))
    least = abs(parity).max(axis=1).min()
    assert (len(parity), reverse, least) == (1053, 1756, 3)
    assert sizes == {4: 1, 6: 38, 7: 340, 8: 674}
    assert not any(all((z[k]+z[m])%8 == 0 for k,m in [(1,2),(3,2),(4,5),(6,5)])
                   for z in parity)
    print("L", L, "literal", len(parity), "reverse", reverse,
          "min peak", least, "active", sorted(sizes.items()))
    injective = (a != b) & (a != c) & (a != d) & (b != c) & (b != d) & (c != d)
    changed = sum((v != z).astype(np.int8) for v,z in zip(drives, ask))
    hist = np.bincount(changed[injective]).tolist()
    assert hist[:4] == [0, 0, 0, 53] and not injective[(slice(2,5),)*8].any()
    striped = [(u,v,w,z) for u,v,w,z in product(range(-3,5), repeat=4)
               if injective[tuple((h+3)%8 for h in (u,-v,v,-v,-w,w,-w,z))]]
    assert len(striped) == 192 and all(4 in s for s in striped)
    print("L", L, "injective by Hamming distance from Ask U", hist,
          "signed stripes", len(striped))
    def test(v, expected):
        assert tuple(r[tuple(v+3)] for r in (a,b,c,d)) == expected
    test(ask, (4,4,3,3))
    test(-ask, (4,3,4,3))
    for k, expected in [(5,(3,4,3,3)), (6,(5,4,4,3))]:
        v = ask.copy()
        v[k] *= -1
        test(v, expected)
    v = ask.copy()
    v[4:7] = 2
    test(v, (6,5,4,3))
    if L == 4:
        r = np.concatenate([residual(p) for p in np.array_split(parity, 18)])
        assert r.min() == 161
        print("L 4 min literal residual on 00", r.min())


for L in (4,12):
    audit(L)


def followup(L):
    # In a second run test the history cut and destructive controls.
    # Ordinary U,V, old flag, individual trit, stripe trit, XOR, joint, whole joint.
    def frame(old, cur, labels, questions, last):
        x, y = np.array(labels).T
        questions = np.asarray(questions)
        for t in range(-4, last+1):
            s = sum(np.roll(cur, r, a) for a in [1,2,3] for r in [-1,1])
            old, cur = cur, ((1+s)//3-old) % 8
            if t == -4:
                assert np.all(old[..., -8:] == 3) and np.all(cur[..., -8:] == 3)
                assert np.all(old[..., :9] == 3) and np.all(cur[..., :9] == 3)
            if t in (-4,-3,0):
                for j in range(L):
                    sign = (-1)**j
                    beam = cur[:, -j, j, :]
                    if t == -3:
                        beam[:, -3] += sign*(1-x)
                        beam[:, 3] += sign*(1-y)
                        continue
                    for w in (-4,-2,2,4):
                        u = sign if w in (-4,2) else -sign
                        single = -u if (w,j) == (2,0) else u
                        trit = -u if (w,j) == (2,1) else u
                        parity = 0 if j else (2 if abs(w) == 2 else -3)
                        joint = 2 if w == 2 and j in (0,1,L-1) else u
                        whole = 2 if w == 2 else u
                        vals = np.array([u,-u,single,trit,-sign,parity,joint,whole])
                        beam[:, w] = (beam[:, w] + (sign if t == -4 else vals[questions])) % 8
            if t == 4:
                expected = np.array([4-x,4-y,4-(x | (1-y)),5-x-y,5-x-y,4-(x^y),
                                     6-2*x-y,6-2*x-y])[questions, np.arange(len(x))]
                assert np.array_equal(cur[:,0,0,0], expected)
            if t in (4,22):
                assert np.all(cur[questions == 0,0,0,6] ==
                              4-(y if t == 4 else x)[questions == 0])
            if t == 45:
                cleared = np.logical_and.reduce([np.all(a[..., -7:] == 3, axis=(1,2,3)) &
                                                np.all(a[..., :8] == 3, axis=(1,2,3))
                                                for a in (old,cur)])
                assert np.array_equal(cleared, questions < 2)
        return old, cur

    labels = list(pairs)*8
    choices = np.repeat(np.arange(8),4)
    flat = np.full((32,L,L,192),3,dtype=np.int8)
    frame(flat, flat, labels, choices, 45)
    a,b = frame(flat[:8], flat[:8], labels[:8], choices[:8], 43)
    frame(a.repeat(32,0), b.repeat(32,0), labels*8, list(choices)*8, 22)
    print("L", L, "clear frames 8/32, ordered prefix and terminal controls 256/256")


for L in (4,12):
    followup(L)


# The original two-tick geometry. Radii up to four do not wrap on length nine.
def two_ticks(old, current):
    for _ in range(2):
        s = sum(np.roll(current,r,a) for a in range(3) for r in [-1,1])
        old, current = current, ((s+1)//3-old) % 8
    return current


for x,y in pairs:
    old = np.full((9,9,9),3,dtype=np.int8)
    cur = old.copy()
    for axis in np.eye(3,dtype=int):
        old[tuple(axis)] -= x
        cur[tuple(2*axis)] += y
        cur[tuple(-2*axis)] += 1-x
    for s in range(-3,5):
        cur[0,0,0] = 3+s
        got = two_ticks(old, cur)
        assert got[0,0,0] == (3+(y if s%3 == 1 else x)-s//3)%8
        if s in (0,1):
            translated = old.copy()
            translated[3,0,0] = translated[-3,0,0] = 1
            extended = two_ticks(translated,cur)
            assert (extended[0,0,0],extended[2,0,0],extended[-2,0,0]) == (got[0,0,0],4-y,3+x)
    cur[0,0,0] = 6
    cur[1,-1,0],cur[1,0,-1],cur[0,1,1],cur[0,-1,-1] = 6,7,4,2
    assert two_ticks(old,cur)[0,0,0] == 3+(x^y)
print("Original central levels 32, translated reads 8, diagonal parities 4")
