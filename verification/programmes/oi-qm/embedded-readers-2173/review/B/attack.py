"""Independent adversarial checks, #2175 B. Run with assertions enabled."""
import itertools as it
from fractions import Fraction as Q
from math import hypot, sqrt
from pathlib import Path
import sys

import numpy as np


# A support is the set of questions allowed by a split hint. Keep the full
# 7-variable problem, without symmetrizing masses or using the ordered losses.
subsets = [s for s in it.product((0, 1), repeat=3) if any(s)]


def vertices(G):
    """All basic solutions with three row totals of one and mass 3G."""
    for active in it.combinations(range(7), 4):
        mat = [[Q((subsets[j] + (1,))[r]) for j in active] + [v]
               for r, v in enumerate((Q(1), Q(1), Q(1), 3 * G))]
        for c in range(4):
            pivot = next((k for k in range(c, 4) if mat[k][c]), None)
            if pivot is None:
                break
            mat[pivot], mat[c] = mat[c], mat[pivot]
            mat[c] = [v / mat[c][c] for v in mat[c]]
            for i in range(4):
                if i != c:
                    mat[i] = [a - mat[i][c] * b for a, b in zip(mat[i], mat[c])]
        else:
            out = [Q(0)] * 7
            for j, row in zip(active, mat):
                out[j] = row[-1]
            if min(out) >= 0:
                yield tuple(out)


def signs():
    """Exhaustive classical support via deterministic signed messages."""
    for message in it.product((-1, 1), repeat=4):
        yield tuple(abs(sum(a * b for a, b in zip(message, q))) / 4
                    for q in ((1, 1, -1, -1), (1, -1, 1, -1), (1, -1, -1, 1)))


def discrepancy(corners, g, qubit):
    messages = list(signs())

    def gap(p):
        # p is parity's share of the total weight in original-label scores.
        # No ordering of the weights. Symmetry allows equal shares for X and Y.
        weights = (g * (1 - p) / 4, g * (1 - p) / 4, p / 2)
        per_column = []
        for s in subsets:
            v = [w * present for w, present in zip(weights, s)]
            if qubit:
                per_column.append(hypot(*v))
            else:
                per_column.append(max(sum(a * b for a, b in zip(v, f)) for f in messages))
        best = max(sum(m * v for m, v in zip(c, per_column)) for c in corners)
        return 0.35 * (1 - p) + 0.5 * p - best

    # Numerical cross-check of a concave objective, including both endpoints.
    a, b = 0.0, 1.0
    for _ in range(85):
        l, r = (2 * a + b) / 3, (a + 2 * b) / 3
        if gap(l) < gap(r):
            a = l
        else:
            b = r
    return max(0., gap(0), gap(1), gap(a), gap(b))


def budgets(table):
    rows = table.read_text(encoding="utf-8").splitlines()[1:]
    tested = set()
    for row in rows:
        gs, gain, *intervals = row.split()
        G, g = Q(gs), Q(gain)
        corners = [tuple(map(float, c)) for c in set(vertices(G))]
        values = [discrepancy(corners, float(g), quantum) for quantum in (True, False)]
        if G == Q(1, 3):
            expected = ((24 - sqrt(282)) / 60 if g == 1 else (189 - 7 * sqrt(231)) / 498)
            assert abs(values[0] - expected) < 1e-14
        assert len(intervals) == 2
        for x, bound in zip(values, intervals):
            lower, upper = (int(y) / 10**10 for y in bound.split(".."))
            assert lower - 1e-14 <= x <= upper + 1e-14
        print("G", G, "g", g, "vertices", len(corners), "qubit %.10f bit %.10f" % tuple(values))
        tested.add((G, g))
    assert len(tested) == 14
    print("parity optimum %.9f%%" % (50 * (1 + sqrt(.02))))


def marginal_only():
    # Marginal independence of H and the flip is weaker than the paper's model.
    # Questions 0,1,2 request X,Y,parity respectively.
    def hint(q, flip):
        return 1-q if q < 2 and flip else q

    flips = ((0, Q(17, 20)), (1, Q(3, 20)))
    for f, _ in flips:
        assert sorted(hint(i, f) for i in range(3)) == [0, 1, 2]
    G = sum(max(sum(p for f, p in flips if hint(q, f) == h) for q in range(3))
            for h in range(3)) / 3
    assert G == Q(9, 10)
    for x, y, q in it.product(range(2), range(2), range(3)):
        accuracy = Q(0)
        for f, p in flips:
            h = hint(q, f)
            message = (x ^ f, y ^ f, x ^ y)[h]
            target = (x, y, x ^ y)[q]
            if q != h:
                accuracy += p / 2
            else:
                noise = Q(3, 34) if q != 2 else 0
                accuracy += p * ((1 - noise) if message == target else noise)
        assert accuracy == (1 if q == 2 else Q(17, 20))
    print("weakened independence, exact one-bit simulation at G", G)


if __name__ == "__main__":
    assert __debug__
    marginal_only()
    budgets(Path(sys.argv[1]) / "B/depth/margin.txt")
