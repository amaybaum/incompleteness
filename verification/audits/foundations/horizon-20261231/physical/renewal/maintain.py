"""Three-tick measurement in the infinite binary rounded rule with zero exterior."""
from collections import Counter
from itertools import product, combinations
from pathlib import Path
import re

A = (0, 0, 0)
P = (0, 0, 1)
# Coordinate lists, independent of the compact masks used in Lean.
OLD = {(-2, 0, 0), (-1, 0, -1), (-1, 1, 0), (0, -2, 0),
       (0, -1, -1), (0, 0, 0), (0, 1, -1), (2, 0, 0)}
ZERO = {(-3, 0, 0), (-2, 0, -1), (-2, 0, 1), (-1, 0, 2),
        (-1, 1, -1), (-1, 1, 1), (0, -2, 1), (0, -1, 0),
        (0, -1, 2), (0, 0, -3), (0, 1, -2), (0, 1, 2),
        (0, 2, -1), (1, -1, -1), (1, 0, 2), (2, -1, 0), (2, 0, 1)}
DIFF = {(-2, -1, 0), (-2, 0, 1), (-2, 1, 0), (-1, -2, 0),
        (-1, 0, 2), (-1, 2, 0), (0, -2, 1), (0, -1, 0),
        (0, -1, 2), (0, 0, 3), (1, 2, 0), (2, 0, 1), (3, 0, 0)}


def neighbors(p):
    x, y, z = p
    for h in (-1, 1):
        yield x+h, y, z
        yield x, y+h, z
        yield x, y, z+h


def advance(a, b):
    s = Counter(q for p in b for q in neighbors(p))
    return a ^ {p for p, v in s.items() if 2 <= v <= 4}


def cone():
    current = {A}
    for _ in range(3):
        previous, current = current, {q for p in current for q in neighbors(p)}
    assert previous.isdisjoint(current)
    assert (len(previous), len(current)) == (19, 44)
    return previous, current


def key(p):
    x, y, z = p
    return 400 + x + 9*y + 81*z


def check_translation(coords):
    ids = {key(p) for p in product(range(-3, 4), repeat=3)}
    assert len(ids) == 7**3
    src = Path(__file__).with_name("Maintain.lean").read_text()
    raw = src.split("def faults : List Nat :=")[1].split("def ok")[0]
    assert sorted(map(int, re.findall(r"\d+", raw))) == [0] + sorted(map(key, coords))
    for sample in (OLD, ZERO, ZERO ^ DIFF):
        assert str(sum(1 << key(p) for p in sample)) in src


def run():
    earlier, later = cone()
    coords = sorted(earlier | later)
    assert OLD <= earlier and (ZERO | DIFF) <= later and not {A, P} & DIFF
    check_translation(coords)
    print("active sites per slice", len(OLD), len(ZERO), len(ZERO ^ DIFF))
    for bit, sample in enumerate((ZERO, ZERO ^ DIFF)):
        for n in range(3):
            counts = Counter()
            for bad in combinations(coords, n):
                a, b = OLD ^ set(bad), sample ^ set(bad)
                c = advance(a, b)
                d = advance(b, c)
                e = advance(c, d)
                outcome = int(P in d) == bit, int(A in e) == bit
                counts[outcome] += 1
                if n <= 1:
                    assert all(outcome)
                if n == 0:
                    assert A in c
                    assert (set(neighbors(A)) - {P}) & d == {
                        (-1, 0, 0), (1, 0, 0), (0, 0, -1), (0, 1, 0)}
                    assert (A in advance(c, d ^ {P})) != bool(bit)
            print(bit, "faults", n, "both correct", counts[True, True],
                  "target wrong", sum(v for (_, y), v in counts.items() if not y),
                  "tests", sum(counts.values()))
            if n == 2:
                assert sum(v for (_, y), v in counts.items() if not y) > 0


if __name__ == "__main__":
    run()
