"""Finite control for the relational setting. Python integers are bit vectors.
No imports from the other experiments. Box boundaries shrink before each use.
"""
from collections import Counter
from itertools import combinations
import json

D = 4
K = 3
W = 1 << K
H = D+2*(K-1)
R = D-2
O = (0, 0, 0)
dates = tuple(range(D, H+1, 2))


def check(test, what):
    if not test:
        raise AssertionError(what)


def ball(n):
    for i in range(-n, n+1):
        m = n-abs(i)
        for j in range(-m, m+1):
            k = m-abs(j)
            for z in range(-k, k+1):
                yield (i, j, z)


def tick(prev, curr, n):
    return {(i, j, k): prev[i, j, k] ^ curr[i+1, j, k] ^ curr[i-1, j, k]
            ^ curr[i, j+1, k] ^ curr[i, j-1, k] ^ curr[i, j, k+1] ^ curr[i, j, k-1]
            for i, j, k in ball(n)}


def stream(a, b):
    result = [b[O]]
    for t in range(1, H+1):
        a, b = b, tick(a, b, H-t)
        result.append(b[O])
    return result


def bits(word, width):
    return [(word >> i) & 1 for i in reversed(range(width))]


def joint():
    sites = list(ball(H))
    dim = len(sites)
    prev = {v: 1 << i for i, v in enumerate(sites)}
    curr = {v: 1 << (i+dim) for i, v in enumerate(sites)}
    y = stream(prev, curr)
    signal = [y[0]] + [y[2*j-1] for j in range(1, K+1)]
    remote = []
    for r in dates:
        # Actually clear a current slot and rerun the stencil.
        v = (r, 0, 0)
        changed = stream(prev, {**curr, v: 0})
        check(changed[:r] == y[:r], "early response")
        check(changed[r] ^ y[r] == curr[v], "remote response")
        remote.append(changed[r])
    # Compute the law using each independent input bit, by convolution
    # on the small joint output space (common factors canceled).
    rows = signal + remote
    counts = Counter({0: 1})
    for i in range(2*dim):
        column = sum(((row >> i) & 1) << j for j, row in enumerate(reversed(rows)))
        if column:
            counts += Counter({v ^ column: n for v, n in counts.items()})
    check(len(counts) == 2*W*W and len(set(counts.values())) == 1, "joint law")
    return counts, 2*dim


def condition(counts):
    law = [Counter() for _ in range(W+1)]
    for word, n in counts.items():
        z, v = divmod(word, W)
        if 0 <= z-v <= W:
            law[z-v][z, v] += n
    total = sum(law[0].values())
    tests = attacks = 0
    for length in range(K+1):
        views = []
        for dist in law:
            obs = Counter()
            for (z, v), n in dist.items():
                obs[z, v >> (K-length)] += n
            check(sum(obs.values()) == total, "normalization")
            views.append(obs)
        for i, j in combinations(range(W+1), 2):
            gap = sum((views[i]-views[j]).values())
            check(W*gap == total*min(W, (j-i) << length), "spatial cost")
            tests += 1
    for j in range(K):
        for x in [0, W >> (j+1)]:
            for z, v in law[x]:
                check((bits(z, K)[j] ^ bits(v, K)[j]) == int(x > 0), "attack")
                attacks += 1
    return tests, attacks


def trial():
    # Parallel trajectories over all eight masks on one patterned background.
    # Apply a deterministic history-dependent, nonlinear edit of both slots.
    initial = R+2*H
    full = (1 << W)-1
    pattern = {r: sum(bits(q, K)[j] << q for q in range(W)) for j, r in enumerate(dates)}
    a = {(i, j, k): full*int((i*j-k+2*i) % 7 < 2) ^ pattern.get(i+1, 0)
         for i, j, k in ball(initial)}
    b = {(i, j, k): full*int((i-k*j+2*k) % 5 < 3) ^ pattern.get(i, 0)
         for i, j, k in ball(initial)}
    memory = nread = 0
    for t in range(H+1):
        for v in ball(R+t):
            check(a[v] in (0, full) and b[v] in (0, full), "record differs")
            nread += 1
        if t == H:
            break
        memory ^= (b[O] | a[1, 0, 0]) & (full ^ a[O])
        for v in ball(R+t):
            if (v[1] + v[2] + t) % 3 == 0:
                a[v], b[v] = b[v] & (a[v] ^ memory), (a[v] | b[v]) ^ memory
        a, b = b, tick(a, b, initial-t-1)
    return nread


if __name__ == "__main__":
    law, basis = joint()
    pairs, attacks = condition(law)
    print(json.dumps(dict(initial_basis=basis, joint=len(law), pairs=pairs, attacks=attacks,
                          masks=W, sites_times=trial()), sort_keys=True))
