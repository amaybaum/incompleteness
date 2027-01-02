"""Exact drift, pinning and slab controls for the rounded lattice. Python 3."""
import json
from fractions import Fraction as F


def check(flag):
    if not flag:
        raise ArithmeticError("threshold control failed")


def evolve(a, b, q):
    # Fields uniform along y and z. Four transverse neighbours are equal.
    post = [((b[i-1]+b[(i+1) % len(b)]+4*v+1)//3 - a[i])
            for i, v in enumerate(b)]
    check(0 <= min(post) and max(post) < q)
    return [v % q for v in post]


def run():
    pattern = [0, 0, 1, 0, 0, 1, 0, 1]
    a = b = [16+x for x in pattern]
    for t in range(40):
        a, b = b, evolve(a, b, 128)
    check(a == [55+x for x in pattern] and b == [57+x for x in pattern])

    # 16-unit torus, slab [-3,3), observation time 1.
    results = {}
    for m in (1, 2, 4, 8):
        n = 40*m
        q = 16*n*n
        coords = range(-8*n, 8*n)
        a = b = [q//2+(pattern[i % 8] if -3*n <= i < 3*n else 0) for i in coords]
        for t in range(n):
            a, b = b, evolve(a, b, q)
        expected = 40*m*m+m
        for i in coords:
            if -2*n <= i < 2*n:
                check(b[i+8*n] == q//2 + pattern[i % 8] + expected)
            elif i < -4*n or i >= 4*n:
                check(b[i+8*n] == q//2)
        inner = sum(b[7*n:9*n])
        outer = sum(b[12*n:14*n])
        drift = F(inner-outer, 2*n**3)
        check(drift == F(1, 40)+F(1, 40*n)+F(3, 8*n*n))
        # Exact nearest samples of x^2/2 + t^2/6 at ticks -1 and 0.
        cell = lambda i: i*(i+1)//2
        for i in range(-2*n, 2*n):
            for t in (-1, 0):
                level = F((2*i+1)**2, 8)+F(t*t, 6)
                check(abs(level-cell(i)) < F(1, 2))
            check(cell(i+1)-2*cell(i)+cell(i-1) == 1)
        results[str(n)] = {"slab_average_difference": str(drift),
                           "pinned_error_at_time_one": str(F(1, 6)+F(1, 8*n*n))}
    return {"tick_39_offset": 39, "tick_40_offset": 41, "steps": results}


if __name__ == "__main__":
    print(json.dumps(run(), sort_keys=True))
