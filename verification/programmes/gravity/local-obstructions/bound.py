"""Exact check over Z/2, d = 2, of the time from which two cubes are independent.

Cubes of half-widths R and S; all centre displacements that influence can reach are tried.
The contents (both slices) of the first cube and those of the second one T updates later are
independent for independent uniform initial values if and only if no nonzero solution of
v(t+1) = A v(t) - v(t-1) is supported in the first cube at one pair of times and in the second
cube at the pair T updates later. The program solves that linear system over Z/2.
Expected: the last dependent T is R + S + 1 in every case.
"""


def independent(R, S, c, T):
    cells = [(a, b) for a in range(-R, R + 1) for b in range(-R, R + 1)]
    n = len(cells)
    u = {p: 1 << i for i, p in enumerate(cells)}
    v = {p: 1 << (n + i) for i, p in enumerate(cells)}
    for _ in range(T):
        w = {}
        for (a, b), m in v.items():
            for d in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                k = (a + d[0], b + d[1])
                w[k] = w.get(k, 0) ^ m
        for k, m in u.items():
            w[k] = w.get(k, 0) ^ m
        u, v = v, {k: m for k, m in w.items() if m}
    pivots = {}
    for slice_ in (u, v):
        for (a, b), m in slice_.items():
            if max(abs(a - c[0]), abs(b - c[1])) <= S:
                continue
            while m:
                h = m.bit_length()
                if h not in pivots:
                    pivots[h] = m
                    break
                m ^= pivots[h]
    return len(pivots) == 2 * n


bad = 0
for R in range(4):
    for S in range(4):
        last = max(T for T in range(R + S + 5) for x in range(T + R + S + 1) for y in range(x + 1)
                   if not independent(R, S, (x, y), T))
        bad += last != R + S + 1
        print(f"R={R} S={S} last dependent T={last} expected {R + S + 1}")
print("all as expected" if bad == 0 else f"{bad} cases differ")
raise SystemExit(bad != 0)
