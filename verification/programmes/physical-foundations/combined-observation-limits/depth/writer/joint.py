"""Exact small phase-space controls. Inputs are integers, bit 0 is current."""
from itertools import permutations, product
from collections import Counter, defaultdict
from fractions import Fraction as F


def parity(n):
    return n.bit_count() % 2


def bracket(x, y):
    return parity((((x & 5) << 1) | ((x & 10) >> 1)) & y)


def apply(rows, vector):
    return sum(parity(row & vector) << i for i, row in enumerate(rows))


def invertible(rows):
    span = {0}
    for r in rows:
        if r in span:
            return False
        span |= {s ^ r for s in span}
    return True


def transforms():
    for rows in permutations(range(1, 16), 4):
        if invertible(rows):
            yield rows


def success(obs, which, weights):
    ct = defaultdict(lambda: [0, 0])
    for j, y in enumerate(obs):
        ct[y][(j >> which) & 1] += weights[j >> 2]
    return sum(max(v) for v in ct.values())


def linear():
    basis = (1, 2, 4, 8)
    low = [(1, 1), (1, 3), (0, 1)]
    best = Counter()
    common, split, paired = Counter(), Counter(), Counter()
    for r in transforms():
        ok = all(bracket(r[i], r[j]) == bracket(basis[i], basis[j])
                 for i in range(4) for j in range(i))
        # If nonsymplectic, some orthogonal pair of outputs pulls
        # back to a nonorthogonal pair. Verify existence constructively.
        if not ok:
            pull = [0] * 16
            for j in range(1, 16):
                p = j & -j
                pull[j] = pull[j ^ p] ^ r[p.bit_length()-1]
            assert any(not bracket(a, b) and bracket(pull[a], pull[b])
                       for a in range(16) for b in range(a))
            paired['unsafe'] += 1
            continue
        paired['safe'] += 1
        vs = [apply(r, x | (h << 3)) for h in range(2) for x in range(4)]
        for name, obs in [('shared', [[z & 5 for z in vs]] * 2),
                          ('split', [[z & 3 for z in vs], [z >> 2 for z in vs]])]:
            for weights in low:
                correct = [success(obs[i], i, weights) for i in range(2)]
                loss = 8 * sum(weights) - sum(correct)
                assert loss >= 4 * min(weights)
                if weights == (1, 1):
                    assert 4 in correct
                    (common if name == 'shared' else split)[tuple(correct)] += 1
                best[name, weights] = max(best[name, weights], sum(correct))
    assert paired == {'safe': 720, 'unsafe': 19440}
    assert all(b == 8 * sum(w) - 4 * min(w) for (_, w), b in best.items())
    print("All invertible binary maps on four coordinates", dict(sorted(paired.items())))
    print("Uniform best hit counts out of eight, multiplicities")
    print("two current bits", sorted(common.items()))
    print("two disjoint full sites", sorted(split.items()))
    print("optimum total hits for stock weights", sorted(best.items()))


def score_and_mask(mu, d):
    # An explicit sequence of reciprocal couplings and coordinate swaps.
    n = len(mu).bit_length()-1
    k = (d & -d).bit_length()-1
    rows = []
    for h in range(1 << n):
        for t in range(4):
            q = [t & 1] + [0]*n
            p = [t >> 1] + [(h >> i) & 1 for i in range(n)]

            def couple(i, j):
                q[j] ^= q[i]
                p[i] ^= p[j]

            for i in range(n):
                if i != k and (d >> i) & 1:
                    couple(i+1, k+1)
            couple(0, k+1)
            q[0], p[0] = p[0], q[0]
            for i in range(n):
                if i != k:
                    q[i+1], p[i+1] = p[i+1], q[i+1]
            assert q[k+1] == (t & 1)
            rows.append(tuple(q))
    err = 4*sum(mu)-success(rows, 1, mu)
    assert err == 2 * sum(min(w, mu[h ^ d]) for h, w in enumerate(mu))
    return F(err, 4*sum(mu))


def stock():
    count = 0
    # All nonzero translations for every independent product below.
    for n in range(1, 5):
        for ws in product(((1, 1), (1, 2), (5, 2), (3, 0)), repeat=n):
            mu = [1] * (1 << n)
            for h in range(1 << n):
                for i, w in enumerate(ws):
                    mu[h] *= w[(h >> i) & 1]
            l = [score_and_mask(mu, d) for d in range(1, len(mu))]
            half = F(sum(sorted(mu)[:len(mu)//2]), sum(mu))
            assert min(l) == l[-1] == half
            count += len(l)
    print("Mask circuits on product weights checked", count)
    # A correlated stock with complementary strings both heavy
    mu = [5, 1, 1, 5]
    l = [score_and_mask(mu, d) for d in (1, 2, 3)]
    assert l == [F(1, 6), F(1, 6), F(1, 2)]
    print("Correlated exception, ordered losses", *l)
    # One fixed finite stock for which the bottom-half bound need not be exact
    # under a fixed word. Here the support intersects all its translates.
    mu = [int(x in (0, 1, 2, 3, 4, 5, 8, 14)) for x in range(16)]
    l = [score_and_mask(mu, d) for d in range(1, 16)]
    print("Sparse finite stock minimum mask loss", min(l))
    assert min(l) > 0


if __name__ == "__main__":
    linear()
    stock()
