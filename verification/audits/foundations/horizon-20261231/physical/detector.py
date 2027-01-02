"""Finite reversible detector. Explicit contact schedule, exact enumeration."""
from collections import Counter


def gates(n, plans, d, weights, shared):
    # Wires are (register, index). Controls always precede the target.
    k = len(plans[0])
    for s in range(len(plans)):
        yield ("x", ("seed", s), ("copy", s))
    for s, groups in enumerate(plans):
        for j, group in enumerate(groups):
            for i in group:
                yield ("x", ("seed", s), ("in", i), ("out", j))
    for j in range(k):
        yield ("swap", ("out", j), ("bus", j))
    for s, groups in enumerate(plans):
        for j, group in enumerate(groups):
            for coin in range(d):
                i = group[0 if shared and weights[s] == 1 else coin % len(group)]
                yield ("x", ("copy", s), ("bus", j), ("tmp", 0))
                yield ("x", ("tmp", 0), ("coin", coin), ("memo", i))
                yield ("x", ("copy", s), ("bus", j), ("tmp", 0))
    for i in range(n):
        yield ("x", ("memo", i), ("act", i))


def run(values, circuit):
    for op, *controls, target in circuit:
        if op == "swap":
            x, = controls
            values[x], values[target] = values[target], values[x]
        elif all(values[c] for c in controls):
            values[target] ^= 1


def assess(n, k, shared, offset=0):
    if shared:
        assert k == n - 1
        d, plans, weights = 2, [], []
        for i in range(0, n, 2):
            pair = [i, i+1] if i+1 < n else [0, i]
            groups = [pair] + [[a] for a in range(n) if a not in pair]
            plans.append(groups)
            weights.append(2 if i+1 < n else 1)
    else:
        d = (n+k-1)//k
        plans = [[[i for i in range(n) if i % k == j] for j in range(k)]]
        weights = [1]
    circuit = list(gates(n, plans, d, weights, shared))
    s = len(plans)
    wires = {t for g in circuit for t in g[1:]}
    assert len(circuit) == s+s*n+k+3*s*k*d+n
    assert len(wires) == 3*n + 2*k + 2*s + d + 1
    success = Counter()
    for j, weight in enumerate(weights):
        for i in range(n):
            for u in range(d):
                values = {w: 0 for w in wires}
                values["in", i] = values["seed", j] = values["coin", u] = 1
                first = values.copy()
                run(values, circuit[:s])
                if offset:
                    values["copy", j] = 0
                    values["copy", (j+offset) % s] = 1
                run(values, circuit[s:])
                assert values["tmp", 0] == 0
                assert sum(values["act", t] for t in range(n)) == 1
                assert all(values["act", t] == values["memo", t] for t in range(n))
                assert sum(values["bus", t] for t in range(k)) == 1
                # The last singleton never receives a correct answer on its seed.
                # Force the pair decoder's coin to zero on that seed by wiring
                # both receiver choices to the first label in that group.
                success[i] += weight * values["act", i]
                if not offset:
                    run(values, reversed(circuit))
                    assert values == first
    return min(success[t] for t in range(n)), d * sum(weights)


if __name__ == "__main__":
    for n in range(2, 13):
        for k in range(1,n+1):
            a,b = assess(n,k,False)
            assert a*((n+k-1)//k) == b
        a,b = assess(n,n-1,True)
        assert n*a == b*(n-1)
    a,b = assess(3,2,True,1)
    assert 3*a < 2*b
    print("77 private and 11 shared circuits, reverse replay passed; wrong seed control", a, "/", b)
