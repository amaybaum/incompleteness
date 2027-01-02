"""Autonomous clock cycles on the rounded rule. Requires Python and NumPy."""
from itertools import product
from math import gcd
import json
import numpy as np


def check(ok, label):
    if not np.all(ok):
        raise ArithmeticError(label)


def sign(t):
    return 1-2*(t % 2)


def r(t):
    return (1, 0, -1, 0)[t % 4]


def pulse(z, t, lag):
    n = 3*z-t+lag-2
    f = np.array([1, 0, -2, 0, 2, 0, -1], dtype=np.int16)
    return sign(t)*f[n % 7]*((n >= 0) & (n <= 6))


def seed(z, t, slots, case):
    n = sum(slots)
    writes = sum(v*pulse(z, t, 96*i) for i, v in enumerate(slots))
    if case == "retain":
        return r(t)*((z == 0)*1+(z == -240))-pulse(z, t, 576)+writes
    clock = (z == 0)*(case != "absent")
    if case == "copy":
        clock = z == -4*n
        writes = 0
    late = sum((1-v)*pulse(z, t, 768+96*i) for i, v in enumerate(slots))
    walls = (z == 432)*1+(z == -432)
    return (r(t)*(clock-walls)+writes+late
            + (case != "no_probe")*pulse(z, t, 578 if case == "slip" else 576))


def step(a, b):
    return b, (np.roll(b, -1, axis=-1)+np.roll(b, 1, axis=-1)+1)//3-a


ALL = np.array(list(product((0, 1), repeat=4)), dtype=np.int16)
SLOTS = ALL.T[:, :, None]
M = ALL.sum(axis=1)[:, None]


def cycle(case):
    z = np.arange(-512, 512)
    a, b = seed(z, -37, SLOTS, case), seed(z, -36, SLOTS, case)
    start = a.copy(), b.copy()
    peak = 0
    for t in range(-35, 5117 if case == "cycle" else 531):
        a, b = step(a, b)
        peak = max(peak, int(abs(b).max()))
        check(not b[:, [0, -1]].any() and peak <= 3, "margin")
        if t in (400, 401, 412, 414, 420, 650, 652, 1200, 1202, 4000, 4001, 4002):
            near = abs(z) <= 22
            count = M if t < 600 else M+1 if t < 1000 else 5 if t < 2000 else 0
            expected = r(t)*(z[near] == -4*count)*(case != "absent")
            check(b[:, near] == expected, "counter")
        if t == 529:
            hits = b[:, z == -13]
            if case == "slip":
                check(hits == 0, "slip")
            else:
                expected = (1+(M == 3)) if case in ("cycle", "copy") else int(case == "absent")
                check(hits == expected, "sample")
        if t in (5115, 5116):
            check(b == start[t-5115], "whole cycle")
    return dict(peak=peak, sample_displacements=hits.ravel().tolist())


def retain():
    z = np.arange(-768, 768)
    a, b = seed(z, -37, SLOTS, "retain"), seed(z, -36, SLOTS, "retain")
    periods = 1424-24*np.arange(5)
    for t in range(-35, 1834):
        a, b = step(a, b)
        check(not b[:, [0, -1]].any() and abs(b).max() <= 2, "support")
        if t >= 408:
            check(not b[:, (z >= 4) & (z <= 24)].any(), "separation")
            check(b[:, z > 24] == sum(v*pulse(z[z > 24], t, 96*i)
                                        for i, v in enumerate(SLOTS)), "escaped writes")
        if t in (408, 409):
            near = z <= 12
            expected = (r(t)*((z[near] == -240)*1+(z[near] == -4*M))
                        - pulse(z[near], t, 576))
            check(b[:, near] == expected, "capture")
            if t == 408:
                initial = [b[:, near].copy()]
            else:
                initial.append(b[:, near].copy())
        if t == 606:
            check(b[:, z == -38] == 2*(M == 3), "first return")
        for n, period in enumerate(periods):
            offset = t-408-period
            if offset in (0, 1):
                which = M[:, 0] == n
                check(b[which][:, near] == initial[offset][which], "period")
    # Certify the external schedule by enumerating a full residue orbit per count.
    counts = []
    for n, period in enumerate(periods):
        residues = sorted({(606+13520*j) % period for j in range(period//gcd(period, 13520))})
        counts.append(len(residues))
        # Sample every distinct phase in the periodic subsystem in an independent replay.
        z = np.arange(-320, 64)
        def stored(t):
            return (r(t)*((z == -240)*1+(z == -4*n))-pulse(z, t, 576))
        a, b = stored(408), stored(409)
        check(a[z <= 12] == initial[0][np.flatnonzero(M[:, 0] == n)[0], 448:],
              "cut 408")
        check(b[z <= 12] == initial[1][np.flatnonzero(M[:, 0] == n)[0], 448:],
              "cut 409")
        seen = 0
        for t in range(408, 408+period):
            if t % period in residues:
                check(a[z == -38] == 2*int(n == 3), "phase-alias control")
                seen += 1
            a, b = step(a, b)
        check(seen == len(residues), "orbit")
    return dict(periods=periods.tolist(), phases=counts)


def lattice():
    # Two distinct stripe tests per run, flat and mirrored grids.
    x, y, z = np.ogrid[:4, :4, -512:512]
    k = (x+y) % 4
    eta = sign(y)*(k % 2 == 0)
    pairs = [(1, 1), (1, -1), (0, 1), (0, 0)]
    c = np.array([1, 0, -1, 0])
    runs = []
    for (p, q), mirror in zip(pairs, [0, 0, 1, -1]):
        Y = mirror*y
        F = (sign(Y)*((x+Y) % 2)*c[z % 4]+sign(z)*((Y+z) % 4 == 1)*c[x]
             + sign(x)*((z+x) % 4 == 3)*c[Y % 4]).astype(np.int16)
        modulus = 20 if mirror else 8
        slots = (int(p != 0), int(p == 1), int(q != 0), (q == sign(k//2))*1)

        def base(t):
            return 5+sign(t//2)*F if mirror else 3

        def start(t):
            return (base(t)+eta*seed(z, t, slots, "cycle")).astype(np.int16)

        a, b = start(-37), start(-36)
        for t in range(-35, 5117):
            total = sum(np.roll(b, j, axis=i) for i in (0, 1, 2) for j in (-1, 1))
            a, b = b, ((total+1)//3-a) % modulus
            if t == 529:
                d = b-base(t)
                check(d[:, :, 499:500] == eta*(1+(p*q == -sign(k//2))), "raw result")
            if t in (5115, 5116):
                check(b == start(t-5152), "raw reset")
        runs.append([p, q, mirror])
    return runs


if __name__ == "__main__":
    checks = {name: cycle(name) for name in ("cycle", "copy", "absent", "no_probe", "slip")}
    print(json.dumps(dict(counter=checks, retained=retain(), raw=lattice()), sort_keys=True))
