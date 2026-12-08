"""REACH-NS-1060 exploratory probes (plan section 5), re-derived; planning aids, not verdict inputs.

P1  T-RS on product cells: lambda_A uniform on two binary response tables, lambda_B uniform on two,
    independent (65536 models): how many are no-signalling, and whether any exceeds 2.
P2  two-state cells (one record cell, two equally weighted states, binary tables): no-signalling
    violations, and whether each has R-tab false and remote dependence; the number of laws with both
    features and |S| <= 2.
P3  L-REACH on the Z_2 ring of 6, wings 0 and 3, all 4096 states: the rules for which R-pair holds
    at t = 1, 2, 3 against the rules injective in a neighbour's value.
P4  Z_3 ring of 5, wings 0 and 2, five rules: R-pair at t = 1, 2, 3 against the ordered criterion of L-REACH.
Exit status 0.
"""
import os
import sys
from itertools import product

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import checks  # noqa: E402
import rn  # noqa: E402

T = list(product((0, 1), repeat=4))


def p1_p2():
    n = ns = bad = 0
    st = [(i, j) for i in (0, 1) for j in (0, 1)]
    w = {x: 1 for x in st}
    for A1, A2 in product(T, T):
        for B1, B2 in product(T, T):
            LA, LB = (A1, A2), (B1, B2)
            yA = lambda x, a, b, LA=LA: LA[x[0]][2 * a + b]  # noqa: E731
            yB = lambda x, a, b, LB=LB: LB[x[1]][2 * a + b]  # noqa: E731
            n += 1
            if rn.cell_ns(st, w, yA, yB):
                ns += 1
                bad += rn.max_chsh(st, w, yA, yB) > 2
    print(f"P1 product cells: {n} models, {ns} no-signalling, {bad} of these with |S| > 2")
    vio = vio_feat = both_le2 = 0
    st, w = [0, 1], {0: 1, 1: 1}
    for A1, A2, B1, B2 in product(T, T, T, T):
        LA, LB = (A1, A2), (B1, B2)
        yA = lambda x, a, b, LA=LA: LA[x][2 * a + b]  # noqa: E731
        yB = lambda x, a, b, LB=LB: LB[x][2 * a + b]  # noqa: E731
        if not rn.cell_ns(st, w, yA, yB):
            continue
        S = rn.max_chsh(st, w, yA, yB)
        feat = (not rn.cell_rtab(st, w, yA, yB)) and rn.remote_dep(st, yA, yB)
        if S > 2:
            vio += 1
            vio_feat += feat
        elif feat:
            both_le2 += 1
    print(f"P2 two-state cells: {vio} no-signalling laws with |S| > 2, {vio_feat} of them with R-tab false and "
          f"remote dependence; {both_le2} no-signalling laws with both features and |S| <= 2")


def p3():
    nl, _ = rn.nlreach_modules()
    inj = [r for r in range(16)
           if all(nl.z2_rule_table(r)[0, c] != nl.z2_rule_table(r)[1, c] for c in (0, 1))
           or all(nl.z2_rule_table(r)[c, 0] != nl.z2_rule_table(r)[c, 1] for c in (0, 1))]
    for t in (1, 2, 3):
        reach = [r for r in range(16) if checks.rpair_all(nl, nl.ring(6, 2, nl.z2_rule_table(r)), 3, t)]
        print(f"P3 Z_2 ring of 6, wings 0 and 3, t = {t}: R-pair at every state for rules {reach}; "
              f"rules injective in a neighbour's value {inj}; equal {reach == inj}")


def p4():
    M, L, W = 3, 5, (0, 2)
    rules = {"l + r": lambda l, r: (l + r) % M, "l + r^2": lambda l, r: (l + r * r) % M,
             "l r": lambda l, r: (l * r) % M, "r^2 - l^2": lambda l, r: (r * r - l * l) % M,
             "l + r l": lambda l, r: (l + r * l) % M}
    states = [tuple(zip(p, c)) for p in product(range(M), repeat=L) for c in product(range(M), repeat=L)]
    for name, f in rules.items():
        def step(x, f=f):
            c = [s[1] for s in x]
            return tuple((x[i][1], (f(c[(i - 1) % L], c[(i + 1) % L]) - x[i][0]) % M) for i in range(L))
        res = []
        for t in (1, 2, 3):
            seen, ok = {}, True
            for x in states:
                hist, y = [], x
                for s in range(t + 1):
                    hist.append(tuple(y[i] for i in range(L) if i not in W))
                    if s < t:
                        y = step(y)
                if seen.setdefault(tuple(hist), (y[0], y[2])) != (y[0], y[2]):
                    ok = False
                    break
            res.append(ok)
        print(f"P4 Z_3 ring of 5, rule {name}: R-pair at t = 1, 2, 3: {res}; ordered criterion: "
              f"{ordered(f, M, L, W)}")


def ordered(f, M, L, W):
    """Some order of the wings in which each wing w has a non-wing neighbour j, whose other input is
    non-wing or an earlier wing, with F_j injective in w's value for every value of the other input."""
    def inj(j, w):
        pos = 0 if (j - 1) % L == w else 1
        return all(len({(f(v, o) if pos == 0 else f(o, v)) for v in range(M)}) == M for o in range(M))
    for order in (W, W[::-1]):
        done, ok = set(), True
        for w in order:
            good = False
            for j in ((w - 1) % L, (w + 1) % L):
                other = (j + 1) % L if (j - 1) % L == w else (j - 1) % L
                if j in W or (other in W and other != w and other not in done):
                    continue
                if inj(j, w):
                    good = True
                    break
            if not good:
                ok = False
                break
            done.add(w)
        if ok:
            return True
    return False


if __name__ == "__main__":
    p3()
    p4()
    p1_p2()
