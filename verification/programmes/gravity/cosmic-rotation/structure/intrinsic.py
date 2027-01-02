"""Integer controls for the overlapping pair. Python 3, standard library."""
from itertools import product
import json

if not __debug__:
    raise RuntimeError("Run without optimization so every control is active.")

CELL = tuple(product(range(4), repeat=2))
PAIRS = tuple(product((-1, 0, 1), repeat=2))
STEP = ((-1, 0, 0), (1, 0, 0), (0, -1, 0), (0, 1, 0),
        (0, 0, -3), (0, 0, 3))


def profile(m, n):
    if n % 2:
        return 0
    k = {2: 10, 3: 21, 5: 23}[m]
    j = n // 2
    return (-1 if j % 2 else 1) * sum(
        0 <= j + (k + m - 2) // 2 - i < k for i in range(m))


def u(x, y, n):
    m = (2, 3, 2, 5)[(x + y) % 4]
    return (-1 if y % 2 else 1) * profile(m, n)


def v(x, y, n):
    return u(y, 1 - x, n)


def background(x, y, n, kind):
    if kind == "flat":
        return 0
    if kind == "clock":
        w = (1, 1, -1, -1)
        return w[x % 4] * w[y % 4] * profile(2, (n - 1 + 32) % 64 - 32)
    raise ValueError(kind)


def harmonics(channel):
    # Discrete transform at n = 0 in exact Gaussian integers.
    modes = []
    for i, j in CELL:
        c = sum(channel(x, y, 0) * (1, -1j, -1, 1j)[(i*x+j*y) % 4]
                for x, y in CELL)
        if c:
            modes.append([i, j, int(c.real), int(c.imag)])
    return modes


def sharp_mean():
    def pulse(x, y, n):
        s = (x + 3*y) % 8
        return profile(2, n - 2*(s//2)) if s < 4 else 0

    peak = 0
    for n in range(-16, 17):
        plane = 0
        for x, y in product(range(8), repeat=2):
            total = sum(pulse(x+dx, y+dy, n+dn) for dx, dy, dn in STEP)
            assert (total+1)//3 == -pulse(x, y, n-1) - pulse(x, y, n+1)
            plane += pulse(x, y, n)
        peak = max(peak, abs(plane))
    assert peak == 16
    return {"max_absolute_plane_sum": peak, "sites": 64}


def checks():
    reads = 0
    directions = set()
    for x, y in CELL:
        assert v(y, 1-x, 0) == -u(x, y, 0)
        p, r = u(x, y, 0), v(x, y, 0)
        directions.add((r if p > 0 else -r, abs(p)))
        for n in range(-8, 9, 2):
            codes = {a*u(x, y, n) + b*v(x, y, n) for a, b in PAIRS}
            assert len(codes) == 9 and max(map(abs, codes)) in (5, 7)
            reads += len(codes)
    assert directions == {(-3, 2), (-5, 2), (2, 3), (2, 5)}
    counts = {}
    for kind, lag in (("flat", 0), ("clock", 0), ("clock", 1)):
        good = bad = 0
        for a, b in PAIRS:
            def field(x, y, n, tick):
                raw = 10 + (1 if tick == 0 else -1) * (
                    background(x, y, n, kind)
                    + a*u(x, y, n-lag) + b*v(x, y, n-lag))
                assert 0 <= raw < 20
                return raw
            for x, y in CELL:
                for n in range(-32, 32):
                    for t in (0, 1):
                        total = sum(field(x+dx, y+dy, n+dn, t)
                                    for dx, dy, dn in STEP)
                        nxt = ((total+1)//3 - field(x, y, n+1, 1-t)) % 20
                        if nxt == field(x, y, n-1, 1-t):
                            good += 1
                        else:
                            bad += 1
        assert bool(bad) == bool(lag)
        counts[kind + "_lag_" + str(lag)] = {
            "satisfied": good, "failed": bad}
    return {"sharp_example": sharp_mean(),
            "single_site_decodings": reads, "projective_rows": len(directions),
            "plateau_DFT_i_j_real_imag": [harmonics(u), harmonics(v)],
            "local_update_identities": counts}


if __name__ == "__main__":
    print(json.dumps(checks(), indent=2, sort_keys=True))
