"""Synthetic exact controls. Run with python3 -B check.py from this directory."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product
from math import comb

assert __debug__
B = range(2)
V = tuple(product(B, repeat=3))
U = tuple(product(B, repeat=4))
P = tuple(product(B, repeat=2))


def code(j, b, x):
    return 4*j + 2*b + x


def table(f):
    return tuple(code(*f(*v)) for v in V)


def mul(a, b):
    return tuple(a[x] for x in b)


def formed(l, a, c, g, r):
    def f(j, b, x):
        d = b ^ g ^ (r*j)
        return l, d, (a, c)[d]
    return table(f)


F = tuple(formed(*u) for u in product(B, repeat=5))
assert len(set(F)) == 32 and all(len(set(f)) == 2 for f in F)


def letter(previous, u):
    k, r = previous
    l, g, a, c = u

    def f(j, b, x):
        d = b ^ g ^ (r*j)
        return l ^ (k*j), d, (a, c)[d] ^ (d*x)
    return table(f)


def flat(items, size, count):
    vals = Counter(items)
    return len(vals) == size and set(vals.values()) == {count}


def fresh():
    alphabet = {letter(p, u) for p in P for u in U}
    ranks = Counter(len(set(x)) for x in alphabet)
    assert ranks == {3: 32, 6: 32}
    for p in P:
        for f in F:
            assert flat((mul(letter(p, u), f) for u in U), 16, 1)
            assert flat((mul(f, letter(q, v+p)) for q in P for v in P), 4, 4)
    # Equal slopes defeat an arbitrary multiplier test. See reachable.py for actual cones.
    assert not flat((mul(F[1], letter((k, k), u)) for k in B for u in U), 4, 8)
    # Only use tables to decide formation and component count.
    outcomes = Counter()
    for p, u, v in product(P, U, U):
        a, b = letter(u[2:], v), letter(p, u)
        outcomes[len(set(mul(a, b))) == 2, len({x//4 for x in b})] += 1
    total = sum(outcomes.values())
    first = outcomes[True, 1] + outcomes[True, 2]
    assert Q(first, total) == Q(5, 16)
    assert Q(outcomes[True, 2], first) == Q(1, 5)
    # Acquisition. The unmatched exterior enters only site -1 here.
    visits = 0
    for h, v in product(B, U):
        if v[1] != 1:
            continue
        w = (h, 1, 1, 0)
        y = (0, 1, 0, 0)
        x0 = letter(w[2:], y)
        assert mul(x0, letter((0, 0), w)) == formed(h, 0, 1, 0, 0)
        assert mul(letter(y[2:], v), x0) == formed(v[0], v[2], v[3], 0, 0)
        visits += 1
    assert visits == 16
    # Protected variation. All free parameters that feed the changed sites.
    pairs = 0
    for c2, l, z, c0, v in product(B, B, B, B, U):
        if v[1] != 1:
            continue
        for a in B:
            row = [(l, z, 0, 0), (0, 1, a, c0), (0, 1, 0, 1 ^ a), v]
            prev = (0, c2)
            maps = []
            for u in row:
                maps.append(letter(prev, u))
                prev = u[2:]
            y0, y1, y2 = [mul(t, s) for s, t in zip(maps, maps[1:])]
            assert y0 == formed(0, a, c0, 1 ^ z, c2)
            assert y1 == formed(0, 0, 1, 0, 0)
            assert y2 == formed(v[0], v[2], v[3], 0, c0)
        pairs += 1
    assert pairs == 128
    return ranks, outcomes, pairs


def all3():
    for l, g, r in product(B, repeat=3):
        for w in product(B, repeat=8):
            f = table(lambda j, b, x: (l, b ^ g ^ (j*r), w[code(j, b, x)]))
            if len(set(f)) == 3:
                yield f


def tilt():
    maps = tuple(all3())
    assert len(set(maps)) == 448
    weights = {}
    for x in maps:
        # Tilt parameter = 1/2. Use mapped indices for component 0, output side 0.
        z = [1 - 2*(v % 2) for v in x[:4] if v//2 % 2 == 0]
        assert len(z) == 2
        weights[x] = 4 + sum(z)
    assert min(weights.values()) > 0 and sum(weights.values()) == 448*4
    rights = {}
    for f in F:
        left = Counter()
        right = Counter()
        for x, val in weights.items():
            left[mul(f, x)] += val
            right[mul(x, f)] += val
        assert len(left) == 4 and set(left.values()) == {448}
        key = (f[0]//4, (f[0]//2 ^ f[4]//2) % 2)
        assert rights.setdefault(key, right) == right
    means = []
    for l in B:
        means.append(Q(sum((1 - 2*next(v % 2 for v in c if v//2 % 2 == 0))*val
                           for c, val in rights[l, 0].items()), 448*4))
    assert means[0] - means[1] == Q(1, 7)
    # Reachability, using all rank-three letter pairs.
    lefts, cuts = defaultdict(set), defaultdict(set)
    for a in maps:
        for b in maps:
            f = mul(a, b)
            if len(set(f)) == 2:
                lefts[f].add(mul(f, b))
                cuts[f].add(mul(a, f))
    assert set(lefts) == set(cuts) == set(F)
    assert all(len(lefts[f]) == 2 and len(cuts[f]) == 6 for f in F)
    return means, sum(map(len, cuts.values()))


def tv(p, q):
    z1, z2 = sum(p.values()), sum(q.values())
    assert z1 and z2
    return sum(abs(Q(p[a], z1) - Q(q[a], z2)) for a in p.keys() | q.keys())/2


def evolution(x):
    reply = []
    while x:
        reply.append(x[0])
        x = tuple(a ^ b for a, b in zip(x, x[1:]))
    return tuple(reply)


def weights(x, q):
    n = sum(a != b for a, b in zip(x, x[1:]))
    return (q**n)*(4-q)**(len(x)-1-n)


def pascal():
    n, m = 4, 7
    gaps = []
    for q in [1, 2]:
        trials = defaultdict(Counter)
        for tail in product(B, repeat=n+m):
            x = (1,)+tail
            y = evolution(x)
            if y[n] == 1:
                trials[x[:n]][y[n+1:]] += weights(x, q)
        assert len(trials) == 8
        for u, p in trials.items():
            for v, r in trials.items():
                d = [a ^ b for a, b in zip(u, v)]
                k = sum(d[i % n] != d[(i+1) % n] for i in range(n, n+m))
                target = 1-Q(sum(comb(k, i)*min(q**i*(4-q)**(k-i),
                                                  q**(k-i)*(4-q)**i)
                                 for i in range(k+1)), 4**k)
                assert tv(p, r) == target
                gaps.append(target)
        if q == 1:
            assert max(gaps) > 0
        else:
            assert max(gaps[-64:]) == 0
    return len(gaps), max(gaps)


def nondyadic():
    n, m = 3, 8
    trials = 0
    counter = 0
    for u, v in product(product(B, repeat=n-1), repeat=2):
        d = [0] + [a ^ b for a, b in zip(u, v)]
        for j in range(m+1):
            d.append(sum(comb(n, i)*d[j+i] for i in range(n)) % 2)
        assert d[:-4] == d[4:]
        if evolution(tuple(d[i % n] for i in range(n+m+1)))[n:] != (0,)*(m+1):
            counter += 1
        seen = set()
        for tail in product(B, repeat=m+1):
            x = (1,)+u+tail
            w = tuple(a ^ b for a, b in zip(x, d))
            assert w[:n] == (1,)+v
            assert evolution(x)[n:] == evolution(w)[n:]
            seen.add(w[n:])
            trials += 1
        assert len(seen) == 2**(m+1)
    assert trials > 0 and counter > 0
    return trials, counter


def lags():
    # In site order 0, -1, -2, ... . T = 1. Both histories have a0 = a[-1] = 0.
    distributions = []
    for bit in B:
        a = (0, 0, bit, bit, bit)
        raw, observable = Counter(), Counter()
        for u in product(B, repeat=4):
            z = (1, 0, 0, 0, 0) + u
            direct = sum(3**sum(a[i] == z[i+j] for i, j in enumerate(lags))
                         for lags in product(range(1, 4), repeat=5))
            integrated = 1
            for i, x in enumerate(a):
                integrated *= 6 + (-1)**x * sum((-1)**v for v in z[i+1:i+4])
            assert direct == integrated and direct > 0
            raw[u] += direct
            observable[evolution(z)[5:]] += direct
        for j in range(4):
            for prefix in product(B, repeat=j):
                mass = Counter()
                for u, count in raw.items():
                    if u[:j] == prefix:
                        mass[u[j]] += count
                odds = Q(mass[bit], mass[1-bit])
                assert Q(9, 7)**(3-j) <= odds <= Q(5, 3)**(3-j)
        distributions.append((raw, observable))
    d1, d2 = [tv(p, q) for p, q in zip(*distributions)]
    assert 0 < d1 == d2 < 1
    return d1


def preview():
    trials = defaultdict(Counter)
    for tail in product(B, repeat=6):
        x = (1,)+tail
        y = evolution(x)
        for aux in product(B, repeat=3):
            # S_i maps (b,x) to (d, a_i XOR d*x) in a single square.
            maps = [tuple(2*(b ^ k)+(a ^ ((b ^ k)*s)) for b, s in P)
                    for k, a in zip(x, aux)]
            cut = mul(mul(maps[0], maps[1]), mul(maps[1], maps[2]))
            trials[x[:3], aux[:2], cut, aux[2]][y[3:]] += 3**sum(
                a == b for a, b in zip(aux, x[1:]))
    gaps = []
    for (x, a, s, bit), p in trials.items():
        gaps.append(tv(p, trials.get((x, a, s, bit ^ 1), {})))
    assert len(gaps) == 32 and set(gaps) == {Q(1, 2)}
    return gaps[0]


def flank():
    m = 4
    distances = []
    for q in [0, 1, 2]:
        counts = [Counter(), Counter()]
        for r in product(B, repeat=m+3):
            wt = weights(r, q)
            if not wt:
                continue
            for g in product(B, repeat=m+3):
                for h in B:
                    row = list(zip(g, r))
                    rec = []
                    while len(row) >= 3:
                        rec.append((row[-3], row[-1]))
                        row = [(b ^ a ^ (s * h * (i == len(row)-2)), t)
                               for i, ((a, t), (b, s)) in enumerate(zip(row, row[1:]))]
                    counts[h][tuple(rec)] += wt
        distances.append(tv(*counts))
        assert distances[-1] == 1-Q(4-q, 4)**(m-1)
    return distances


if __name__ == "__main__":
    outputs = [(fn.__name__, fn()) for fn in (fresh, tilt, pascal, preview, flank, nondyadic, lags)]
    for name, value in outputs:
        print(name, value)
