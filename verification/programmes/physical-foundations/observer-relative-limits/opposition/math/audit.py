"""Independent adversarial controls, using exact arithmetic. Run with python3 -I -B."""

from fractions import Fraction as F
from functools import cache
from itertools import product
from math import ceil, comb, gcd


def contacts(equal, den):
    """All two-intact-label contacts with masses on a denominator grid and t = 2."""
    rows = [(a, b, den-a-b) for a in range(den+1) for b in range(den-a+1)]
    for (a, b, c), (x, y, z) in product(rows, repeat=2):
        if equal and c != z:
            continue
        # sqrt(a*x)+sqrt(b*y) >= den-2*max(c,z), by two exact squarings
        bound = den-2*max(c, z)
        diff = bound**2-a*x-b*y
        if bound <= 0 or diff <= 0 or diff**2 <= 4*a*x*b*y:
            yield a, b, c, x, y, z


def tree(steps, den, equal, err, damage):
    actions = list(contacts(equal, den))

    def value(n, p, q):
        # Homogeneity and sign exchange are symmetries of this menu.
        if p*q == 0:
            return 0
        g = gcd(p, q)
        return g*minimize(n, min(p, q)//g, max(p, q)//g)

    @cache
    def minimize(n, p, q):
        # p and q are masses. Remaining denominator den**n covers all continuations.
        best = err * p * den**n
        if n:
            for a, b, c, x, y, z in actions:
                now = (p*c+q*z)*damage*den**(n-1)
                if now >= best:
                    continue
                cost = now + value(n-1, p*a, q*x) + value(n-1, p*b, q*y)
                best = min(best, cost)
        return best

    ans = F(value(steps, 1, 1), 2*den**steps)
    print("depth", steps, "equal hazards", equal, "actions", len(actions),
          "weights", err, damage, "minimum", ans)
    return ans


# Every node can stop or select any contact anew based on the entire history.
assert tree(5, 6, True, 1, 1) == F(1, 3)
for u, v in [(3, 2), (3, 1)]:
    assert tree(5, 6, True, u*u-v*v, (2*u-v)*v) >= (u-v)*v
assert tree(4, 6, False, 1, 4) >= F(1, 4)
assert F(1, 16) <= tree(4, 6, False, 1, 1) < F(1, 3)

# k=3, drive 1/8. Probability of intact success by counting ordered pulse strings.
success = sum(comb(129, r)*9**r*7**(129-r) for r in range(65, 130))
loss = 1-F(success, 16**129)*F(511, 512)**129
assert 282461 < 10**6*loss < 282462
print("three thresholds, loss floor in millionths", int(10**6*loss))


def stage_test(alpha, tau):
    # Dyadic starting drive. Count paths backwards using only the one-pulse law.
    s = F(1)
    while 8*s > alpha*tau:
        s /= 2
    schedule = []
    while F(1, 4)**len(schedule) > tau:
        schedule.append((s, ceil(3/(alpha*s))))
        s *= 2
    loss, mean, cap = F(1, 2), F(0), 0
    for s, count in reversed(schedule):
        quiet = (1-s*s)*(1-alpha*s/2)
        reach_end = quiet**count
        loss = reach_end*loss + s*s*(1-reach_end)/(1-quiet)
        mean = reach_end*mean + (1-reach_end)/(1-quiet)
        cap += count
    assert loss <= tau
    assert 1 <= 36*tau*alpha*alpha*mean
    assert mean <= cap < 128/(alpha*alpha*tau)
    print("disclosure", alpha, "budget", tau, "loss floor in millionths",
          int(loss*10**6), "call cap", cap)


for alpha, tau in [(F(3, 8), F(1, 5)), (F(7, 8), F(3, 20)), (F(1, 4), F(3, 16))]:
    stage_test(alpha, tau)


def address_test():
    # First address position noiseless, second flips with probability 1/4,
    # third and later positions are fair. Equal weights on each nonempty list.
    settings = list(product(range(2), range(4)))
    cells = list(product(range(2), range(8)))
    positive = 0
    for mask in range(1, 1 << len(settings)):
        qs = [(rail, q) for i, (rail, q) in enumerate(settings) if mask >> i & 1]
        r = len({(rail, q % 2) for rail, q in qs})
        # The cell masses below scale each conditional distribution by eight.
        weights = [sum(3 if (q^z)&2 == 0 else 1 for mode, q in qs
                       if rail == mode and (q^z)&1 == 0) for rail, z in cells]
        assert sum(weights) == 8*len(qs)
        blocked = sum(sorted(weights)[:8])
        assert (blocked > 0) == (r > 2)
        if r > 2:
            positive += 1
            if len(qs) == r:
                assert F(blocked, 16*r) >= F(3*(r-2)**2, 8*r*r)
    print("noisy-address lists", mask, "positive", positive)


address_test()


def code_test():
    # All four-preparation three-question tables with nonuniform probabilities.
    # Compute minimum mean by choosing two reproduction words, then assigning
    # each preparation to the nearer one. Evaluate distinctness by drawing triples.
    mu, weights = (1, 2, 3, 4), (2, 1, 1)
    differences = [sum(w for j, w in enumerate(weights) if bits >> j & 1)
                   for bits in range(8)]
    books = [[min(differences[i^a], differences[i^b]) for i in range(8)]
             for a in range(8) for b in range(a+1)]
    cases = positive = 0
    for table in product(range(8), repeat=4):
        cases += 1
        risk = F(min(sum(w*dist[r] for w, r in zip(mu, table)) for dist in books), 40)
        distinct, tail = 0, 0
        for i, j in product(range(3), repeat=2):
            cols = (1 << i) | (1 << j)
            masses = [sum(w for w, r in zip(mu, table) if (r & cols) == k)
                      for k in range(8)]
            omitted = sum(sorted(masses)[:-2])
            weight = weights[i]*weights[j]
            tail += weight*omitted
            # For three draws, subtract collisions for each pair, adding back
            # two copies of the three-way collision.
            distinct += weight*(1000 - 30*sum(m*m for m in masses)
                                + 2*sum(m**3 for m in masses))
        d = F(distinct, 16000)
        assert risk**2 <= d <= 3*F(tail, 160) <= 6*risk
        assert (d > 0) == (risk > 0)
        positive += d > 0
    print("two-message tables", cases, "positive", positive)


code_test()
