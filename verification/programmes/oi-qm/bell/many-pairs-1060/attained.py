#!/usr/bin/env python3
"""Tables that reach the bounds of the theorem on the CHSH values of many pairs (papers/Main.md, section 3.3), in exact fractions,
and examples that show what happens when a condition is dropped. Expected last line: all as expected"""
from fractions import Fraction as F
from itertools import combinations, product
from math import prod

R = (1, -1)
good = True


def check(name, ok):
    global good
    good &= bool(ok)
    print(("ok    " if ok else "FAILED"), name)


def bound(n):
    """least of (n^2 + n - 2 + 2 m^2) / (m n) over positive m with n - m odd"""
    return min(F(n * n + n - 2 + 2 * m * m, m * n) for m in range(1, 2 * n + 3) if (n - m) % 2)


def law(n):
    """chances {k: weight} that k of n products are -1 (evenly over which), with mean of (sum)^2 = n + n(n-1)/2 and largest mean sum"""
    cap, best = F(n * (n + 1), 2), None
    for k in range(n // 2 + 1):
        for l in range(k, n // 2 + 1):
            a, b = (n - 2 * k) ** 2, (n - 2 * l) ** 2
            if a == b:
                if a != cap:
                    continue
                t = F(1)
            else:
                t = (cap - b) / (a - b)
                if not 0 <= t <= 1:
                    continue
            m = t * (n - 2 * k) + (1 - t) * (n - 2 * l)
            if best is None or m > best[0]:
                best = (m, {k: t, l: 1 - t} if k != l else {k: F(1)})
    return {k: w for k, w in best[1].items() if w}


def signs(n):
    """the same law on lists of n signs"""
    out = {}
    for k, w in law(n).items():
        sets = list(combinations(range(n), k))
        for s in sets:
            u = tuple(-1 if i in s else 1 for i in range(n))
            out[u] = out.get(u, 0) + w / len(sets)
    return out


def comparison(c):
    """law of (f, g): f = u q_i q_j and g = w v q_i q_j, never both -1, each with mean c"""
    e = (1 - c) / 2
    return {(1, 1): 1 - 2 * e, (-1, 1): e, (1, -1): e}


def literal(n):
    """tables of all runs for every list of far settings: far outcomes q fair and independent, x_i = q_i U_i, p_i = (-1)^(s_i) q_i V_i"""
    L = signs(n)
    Q = list(product(R, repeat=n))
    assert sum(L.values()) == 1 and min(L.values()) >= 0
    S = [F(0)] * n
    silent, keep, even = set(), True, True
    lists = list(product((0, 1), repeat=n))
    for s in lists:
        X = {(q, tuple(a * b for a, b in zip(q, u))): w / len(Q) for q in Q for u, w in L.items()}
        P = {(q, tuple((-1) ** t * a * b for t, a, b in zip(s, q, u))): w / len(Q) for q in Q for u, w in L.items()}
        for i in range(n):
            S[i] += F(2, len(lists)) * sum(w * q[i] * (x[i]) for (q, x), w in X.items())
            S[i] += F(2, len(lists)) * (-1) ** s[i] * sum(w * q[i] * p[i] for (q, p), w in P.items())
            even &= sum(w * x[i] for (q, x), w in X.items()) == 0 == sum(w * p[i] for (q, p), w in P.items())
        for i, j in combinations(range(n), 2):
            right_x = sum(w * q[i] * q[j] * x[i] * x[j] for (q, x), w in X.items())
            right_p = sum(w * q[i] * q[j] * p[i] * p[j] for (q, p), w in P.items())
            c = sum(w * u[i] * u[j] for u, w in L.items())
            T = {}
            for q in Q:
                for (f, g), w in comparison(c).items():
                    k = (q[i] * q[j], q[i] * q[j] * f, (-1) ** (s[i] + s[j]) * q[i] * q[j] * g)
                    T[k] = T.get(k, 0) + w / len(Q)
            assert sum(T.values()) == 1 and min(T.values()) >= 0
            keep &= sum(w * u * z for (z, u, v), w in T.items()) == right_x
            keep &= sum(w * v * z for (z, u, v), w in T.items()) == right_p
            silent.add(tuple(sum(w for (z, u, v), w in T.items() if (u, v) == n2) for n2 in product(R, repeat=2)))
    # the whole table of the two results is the same for all lists of far settings, which is more than condition (b)
    return S, keep, len(silent) == 1, even


def reduced(n):
    q = law(n)
    mean = sum(w * F(n - 2 * k, n) for k, w in q.items())
    c = sum(w * F((n - 2 * k) ** 2 - n, n * (n - 1)) for k, w in q.items())
    T = comparison(c)
    ok = sum(q.values()) == 1 and min(T.values()) >= 0 and sum(w * f for (f, g), w in T.items()) == c == sum(w * g for (f, g), w in T.items())
    return 4 * mean, ok and sum(w * f * g for (f, g), w in T.items()) == 0


for n in range(2, 7):
    S, keep, silent, even = literal(n)
    check(f"N = {n}, all tables built: every S = {S[0]}, preservation {keep}, silence {silent}, single outcomes even {even}, bound reached",
          keep and silent and even and set(S) == {bound(n)})
for n in list(range(2, 17)) + [50]:
    S, ok = reduced(n)
    check(f"N = {n}, by symmetry: every S = {S} = {float(S):.4f}, bound reached", ok and S == bound(n))


# Two pairs; far outcomes fair. U, V: values of q x and (-1)^s q p. S with the far setting on the other pair fixed at t or averaged.
def value(U, V, t=None):
    ts = (0, 1) if t is None else (t,)
    return [sum(F(2, 2 * len(ts)) * (U[(a, t2) if i == 0 else (t2, a)][i] + V[(a, t2) if i == 0 else (t2, a)][i]) for a in (0, 1) for t2 in ts) for i in (0, 1)]


full = {s: (1, 1) for s in product((0, 1), repeat=2)}
w = {s: (-1) ** sum(s) for s in full}


def example(comparison_law):
    """runs with x_i = q_i, p_i = (-1)^(s_i) q_i, q fair; returns (preservation, silence)"""
    keep, uv = True, set()
    for s in full:
        m = [F(0)] * 3
        for q in product(R, repeat=2):
            p = [(-1) ** s[i] * q[i] for i in (0, 1)]
            for (u, v), c in comparison_law(q, p).items():
                for k, f in enumerate((u * q[0] * q[1], v * q[0] * q[1], u * v)):
                    m[k] += c * f / 4
        # in the runs: <x x q q> = 1, <p p q q> = w
        keep &= m[0] == 1 and m[1] == w[s]
        uv.add(m[2])
    return keep, len(uv) == 1


a1 = example(lambda q, p: {(q[0] * q[1], p[0] * p[1]): F(1)})
a2 = example(lambda q, p: {uv: F(1, 4) for uv in product(R, repeat=2)})
check(f"u = x x, v = p p: both pairs have 4, preservation {a1[0]}, silence {a1[1]}", value(full, full) == [4, 4] and a1 == (True, False))
check(f"u, v independent fair signs: both pairs have 4, preservation {a2[0]}, silence {a2[1]}", value(full, full) == [4, 4] and a2 == (False, True))
# a half answers at random when the far setting on the OTHER pair is 1; comparison: u = v always, u q q = 1 at (0, 0) and fair otherwise
mean = {s: (1 - s[1], 1 - s[0]) for s in full}
prod_ = {s: prod(mean[s]) for s in full}
uqq = {s: 1 if s == (0, 0) else 0 for s in full}
keep = all(uqq[s] == prod_[s] and uqq[s] == w[s] * prod_[s] for s in full)  # <v q q> = <u q q>, and <p p q q> = w <V V>
check(f"far settings on the other pair fixed at 0: values {[str(z) for z in value(mean, mean, 0)]}, averaged {[str(z) for z in value(mean, mean)]}; preservation {keep}, <uv> = 1 throughout",
      keep and value(mean, mean, 0) == [4, 4] and value(mean, mean) == [2, 2])
print("all as expected" if good else "NOT as expected")
raise SystemExit(0 if good else 1)
