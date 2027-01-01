"""Independent finite tests. Python 3, standard library, assertions enabled."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from math import comb, prod

bits = (0, 1)
pair = list(product(bits, repeat=2))


def tv(a, b):
    assert sum(a.values()) == sum(b.values()) == 1
    return sum(abs(a.get(t, 0) - b.get(t, 0)) for t in set(a) | set(b)) / 2


def ent(counts):  # 2 to the power of (sample size times entropy)
    n = sum(counts)
    return F(n**n, prod(x**x for x in counts))


def gain(n, h):
    return F(1) if 2*h <= n else 2**n / ent([h, n-h])


def balance():
    paid = [False]*7
    for i in range(32):
        rows = []
        for t, u, x, c, r, d in product(bits, bits, pair, bits, bits, bits):
            m = ((x[0] + t + c) % 2, (x[1] + u + i*c + t*u) % 2)
            z = (r*d, (sum(m)+d+i*r) % 2)
            weight = 1 + i%5 + (i//5)*t + c*t + 2*u*x[0] + d*c
            if i % 2 and r != m[0]:
                continue
            rows.append((dict(a=t, u=u, x=x, m=m, z=z, r=r), weight))

        def h(indices, given=''):
            def joint(ii):
                mass = Counter()
                for row, w in rows:
                    mass[tuple(row[k] for k in ii)] += w
                return ent(list(mass.values()))
            return joint(indices + given) / joint(given)

        # Charge steps in order, including the dependent-request correction.
        n = sum(w for _, w in rows)
        change = h('z') / (h('a') * h('u', 'a'))
        cost = [4**n / h('x', 'au'), h('au', 'mx'), h('m', 'zr'), h('m') / h('m', 'r')]
        deductions = [h('m', 'aux'), h('z', 'mr'), h('z') / h('z', 'r')]
        paid = [a or b > 1 for a, b in zip(paid, cost + deductions)]
        assert 4**n / h('x', 'm') == change * prod(cost) / prod(deductions)
        assert (cost[-1] > 1) == bool(i % 2)
    assert all(paid)
    print("open laws 32, including 16 with request information, all 7 corrections active")


def stages():
    weights = [1, 2, 4]
    words = list(product(pair, repeat=2))
    n = sum(weights)*len(words)*len(pair)
    power = (3**sum(weights) / ent(weights))**64
    above = 0
    for seed in range(16):
        code, marg = Counter(), [Counter() for _ in range(4)]
        hits, asked = [0]*4, [0]*4
        errs = [Counter(), Counter()]
        for req in pair:
            support, tail = set(), Counter()
            for stock, word in product(range(3), words):
                state, errors, successes = stock, [], 0
                wt = weights[stock]
                for i, ((a, b), q) in enumerate(zip(word, req)):
                    cut = ((-1)**(b if not i else a)*(state - (2 if not i else 0))
                           + (a if not i else b)) % 3
                    err = []
                    for j, x in enumerate((a, b)):
                        flag = (seed >> (2*i+j)) & 1
                        guess = 2 if (flag and cut == 2) else int(cut == 1) ^ int(flag and j == i)
                        hit = int(guess == x)
                        hits[2*i+j] += wt*hit
                        if j == q:
                            asked[2*i+j] += wt*hit
                            successes += hit
                        err.append(x ^ int(guess == 1))
                    errs[i][tuple(err)] += wt
                    errors.extend(err)
                    state = ((-1)**q * cut + i) % 3
                support.add((state, tuple(errors)))
                code[req, state, tuple(errors)] += wt
                for col, e in zip(marg, errors):
                    col[e] += wt
                tail[successes] += wt
            assert len(support) == len(weights)*len(words)
            for k in range(3):
                limit = 3*4*sum(comb(2, j) for j in range(3-k))
                assert sum(tail[j] for j in range(k, 3)) <= sum(sorted(weights*16, reverse=True)[:limit])
        assert hits == [2*x for x in asked]
        joint = prod(4**n / ent(list(c.values())) for c in errs)
        assert gain(4*n, sum(hits)) <= prod(gain(n, h) for h in hits) <= joint <= power
        above += sum(hits) > 2*n
        kl = prod(F(w*12*n**3, prod(col[x] for col, x in zip(marg, e)))**w
                  for (_, _, e), w in code.items())
        assert kl >= 1 and kl*prod(2**n/ent(list(c.values())) for c in marg) == power
    assert above == 4
    print("16 two-stage devices, 3072 launches, exact KL and budgets, 4 above chance pooled")

    # Row profile holds in heavy-first order although it is unrelated to stock.
    rows = [(t, x, r, 1 + 2*(t == x[r])) for t, x, r in product(bits, pair, bits)]
    assert sorted((w for _, _, _, w in rows), reverse=True) == [3]*8 + [1]*8
    assert all(sum(w for s, _, _, w in rows if s == t) == 16 for t in bits)
    for j in bits:
        assert sum(w for t, x, r, w in rows if t == x[j]) == 20
        assert sum(w for t, x, r, w in rows if r == j and t == x[j]) == 12
    assert all(sum(w for t, x, r, w in rows if (x, r) == key) == 4 for key in product(pair, bits))
    print("profile only, stock uniform, common columns 5/8, requested columns 3/4")


def intervals():
    total = 0
    for n in range(1, 7):
        values = defaultdict(set)
        for rows in combinations_with_replacement(list(product(bits, repeat=3)), n):
            a, b, r = [sum(x) for x in zip(*rows)]
            c = sum(1-2*(u ^ w) for u, v, w in rows)
            d = sum(1-2*(v ^ w) for u, v, w in rows)
            values[a, b, r, c, d].add(sum(u == v for u, v, w in rows))
        for (a, b, r, c, d), s in values.items():
            assert 2*min(s) == max(2*abs(a+b-n), abs(c+d))
            assert 2*(n-max(s)) == max(2*abs(a-b), abs(c-d))
        total += len(values)
    print("single-setting marginal tables", total, "from triple histograms through 6")


def frontier(delta):
    # Use local positive submasses within each transformed remote bin.
    low, high = F(4, 25), F(9, 25)
    price = max(F(0), (low-delta)/4, (delta-high)/2)
    drop = max(F(0), (low-delta)/4)
    rise = max(F(0), (delta-high)/2)
    mix = max(F(0), min(F(1), (delta-low)/(high-low)))
    flags, errors = [], []
    for y in bits:
        marginal = [Counter(), Counter()]
        target = [Counter(), Counter()]
        flag = 0
        for w in bits:
            mass = F(1, 2) if y else F(9-8*w, 10)
            old = [F(50 if w == j else 32, 100) if y else F(81-80*w, 100) for j in bits]
            if y:
                p, q = [a-drop/2 if w == j else a+drop/2-rise for j, a in enumerate(old)]
                both = min(p, q)
            else:
                p = q = old[0]+(2*w-1)*drop/2
                both = mix*p+(1-mix)*max(0, p+q-mass)
            hist = [both, p-both, q-both, mass-p-q+both]
            assert min(hist) >= 0
            flag += hist[1]+hist[2]
            for j in bits:
                target[j][w, 0], target[j][w, 1] = old[j], mass-old[j]
                for uv, weight in zip(pair, hist):
                    marginal[j][w, uv[j]] += weight
        errors.extend(tv(a, b) for a, b in zip(marginal, target))
        flags.append(flag)
    assert flags[1]-flags[0] == delta and max(errors) == price
    return price


def restoration():
    p = F(3, 4)
    majority = lambda n: sum(comb(n, j) * p**j * (1-p)**(n-j) for j in range(n//2+1, n+1))
    assert majority(3) == F(27, 32) and majority(5) == F(459, 512)
    print("independent majority of three and five", majority(3), majority(5))


def rate():
    # Every deterministic one-pair simulation. The event is fixed across scripts.
    for k in range(1, 5):
        for bias in range(9):
            w = [F(bias, 8), F(8-bias, 8)]
            chosen = [j for j in bits if w[j] > F(k, 4)]
            delta = sum((w[j]-F(k, 4) for j in chosen), F(0))
            for table in product(range(4), repeat=4):
                if len(set(table)) <= k:
                    mass = sum(w[j] for j in chosen)
                    wins = sum(y == (x ^ (3*j)) for x, y in enumerate(table) for j in chosen)
                    assert mass - F(wins, 4) >= delta
    print("all one-pair deterministic tables within each of 4 capacities and 9 mask laws")
    # Two frames, duplicated mask. Enumerate proposals and rejection branches.
    weights = [F(289, 400), F(51, 400), F(51, 400), F(9, 400)]
    accept = [min(1, 2*w) for w in weights]
    clipped = sum(accept) / 2
    for first, second in product(range(4), repeat=2):
        ideal = {(first ^ m, second ^ m): w for m, w in enumerate(weights)}
        parity = {(u, u ^ first ^ second): F(1, 4) for u in range(4)}
        assert tv(ideal, parity) == F(189, 400)
        sample = Counter()
        for proposals in product(range(4), repeat=3):
            for ok in product(bits, repeat=3):
                chance = F(1, 64)
                for i, v in enumerate(proposals):
                    a = accept[first ^ v]
                    chance *= a if ok[i] else (1-a)
                u = proposals[ok.index(1) if any(ok) else 0]
                sample[u, u ^ first ^ second] += chance
        assert tv(ideal, sample) <= 1-clipped+(1-clipped/2)**3
    print("two-frame parity TV 189/400, proposals and acceptance branches 8192")


if __name__ == '__main__':
    balance()
    stages()
    intervals()
    eps = [frontier(F(k, 100)) for k in range(101)]
    print("fixed flag changes 101, errors at 0, .16, .36, 1", *(eps[k] for k in (0, 16, 36, 100)))
    restoration()
    rate()
