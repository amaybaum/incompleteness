"""Count two independently coded inputs, retain the comparison and route a later probe."""
from itertools import product
import json

import numpy as np


def check(condition, label):
    if not np.all(condition):
        raise ArithmeticError(label)


def sign(t):
    return 1 - 2*(t % 2)


def f(n):
    return np.where((0 <= n) & (n <= 6), np.array([1, 0, -2, 0, 2, 0, -1])[n % 7], 0)


def r(t):
    return (1, 0, -1, 0)[t % 4]


def step(a, b):
    return b, (np.roll(b, 1)+np.roll(b, -1)+1)//3-a


def tables():
    n = np.arange(-3, 10)
    check((f(n-3)+f(n+3)+1)//3 == -f(n-1)-f(n+1), "free pulse")
    z = np.arange(-60, 61)
    results = {}
    for mode in ("pass", "reflect", "cross"):
        def state(t, after):
            if mode == "cross":
                return -sign(t)*(f(3*z-t+4) + f(-3*z-t-4*after))
            if mode == "reflect":
                n = -3*z-t-10 if after else 3*z-t-2
                return r(t)*(z == 0)-sign(t)*f(n)
            return r(t)*(z == -4*after)+sign(t)*f(3*z-t-2)

        a, b = state(-18, False), state(-17, False)
        peak, reach = int(abs(a).max()), int(abs(z[a != 0]).max())
        for t in range(-17, 20):
            if t >= 18:
                check(b == state(t, True), mode)
            peak = max(peak, int(abs(b).max()))
            reach = max(reach, int(abs(z[b != 0]).max(initial=0)))
            a, b = step(a, b)
        check(peak <= 3 and reach <= 11, "bounds")
        results[mode] = [peak, reach]
    return results


def events(p, q, e, h):
    return [(u != 0) & ((j == 0) | (u == v))
            for u, v in ((p, e), (q, h)) for j in (0, 1)]


def pulse(z, t, lag):
    return sign(t)*f(3*z-t+lag-2)


def trains():
    # All nine inputs on all four stripe types share these axial histories.
    rows = np.array(list(product((-1, 0, 1), (-1, 0, 1), (-1, 1), (-1, 1))))
    p, q, e, h = rows.T[:, :, None]
    slots = events(p, q, e, h)
    m = sum(slots)
    check((m == 3) == (p*q == -e*h), "threshold identity")
    z = np.arange(-640, 641)
    counts = []
    for data, lags in [((0, 96, 192, 288), (576, 872, 1168, 1464)),
                       ((0, 108, 228, 372), (660, 968, 1348, 1692))]:
        def seed(t):
            return (r(t)*(z == 0)
                    + sum(s*pulse(z, t, data[i]) for i, s in enumerate(slots))
                    - sum(pulse(z, t, k) for k in lags))

        a, b = seed(-36), seed(-35)
        checks = 0
        for t in range(-35, lags[-1]+145):
            check(abs(b).max() <= 2 and not b[:, [0, -1]].any(), "train support")
            for lag in lags:
                if t in (lag-100, lag-99):
                    check(b[:, z == -32] == 2*(t == lag-100), "arriving probe")
                if t in range(lag-12, lag+85, 24):
                    check(b[:, z == -32] == 2*(t == lag+84-24*m), "joint response")
                    checks += len(rows)
                if t in (lag-128, lag-126, lag+108, lag+110):
                    inner = (z >= -20) & (z <= 4)
                    check(b[:, inner] == r(t)*(z[inner] == -4*m), "stable count")
            a, b = step(a, b)
        counts.append(checks)
    return counts


def raw():
    x, y, w = np.ogrid[:8, :8, -256:256]
    k = (x+y) % 8
    e, h = 1-2*(k//4), 1-2*((k//2) % 2)
    active = (k % 2 == 0)
    eta = sign(y)*active
    c = np.array([1, 0, -1, 0])
    pairs = list(product((-1, 1), repeat=2))
    allpairs = list(product((-1, 0, 1), repeat=2))
    counts = {}
    for mode in ("both", "copy", "no_probe", "absent", "equal", "opposite", "slip"):
        runs = 0
        cases = (list(product(allpairs, [(12, 0), (24, 1), (18, -1)]))
                 if mode == "both" else list(product(pairs, [(12, 0)])))
        for (p, q), (D, mirror) in cases:
            slots = events(p, q, e, h)
            m = sum(slots)
            installed = {"absent": False, "equal": e != h, "opposite": e == h}.get(mode, True)
            Q = 20 if mirror else 8
            Y, Z = mirror*y, w+D
            F = (sign(Y)*((x+Y) % 2)*c[Z % 4] + sign(Z)*((Y+Z) % 4 == 1)*c[x % 4]
                 + sign(x)*((Z+x) % 4 == 3)*c[Y % 4]).astype(np.int16) if mirror else 0

            def base(t):
                return 5+sign((t+3*D)//2)*F if mirror else 3

            def seed(t):
                loc = -4*m if mode == "copy" else 0
                d = eta*sum(s*pulse(w, t, 96*i) for i, s in enumerate(slots))
                check((d*d).sum() == 192*((p != 0)+(q != 0)), "input strength")
                if mode == "copy":
                    d *= 0
                d += eta*installed*r(t)*(w == loc)
                if mode != "no_probe":
                    d -= eta*pulse(w, t, 578 if mode == "slip" else 576)
                X = (base(t)+d).astype(np.int16)
                check((X >= 0) & (X < Q), "initial range")
                return X

            a, b = seed(-3*D-1), seed(-3*D)
            for t in range(1-3*D, 689):
                nn = sum(np.roll(b, j, axis=i) for i in range(3) for j in (-1, 1))
                a, b = b, ((nn+1)//3-a) % Q
                d = b-base(t)
                check(not d[:, :, [0, -1]].any() and abs(d).max() <= 2, "raw support")
                if t in (410, 412, 684, 686):
                    near = slice(236, 261)
                    count = m+int(mode == "slip" and t >= 684)
                    check(d[:, :, near] == eta*installed*r(t)*(w[:, :, near] == -4*count),
                          "raw record")
                if t == 476:
                    check(d[:, :, 224:225] == eta*2*(mode != "no_probe")
                          *(-1 if mode == "slip" else 1), "unchanged incident")
                if t in range(564, 661, 24):
                    hit = (t == 660-24*m)*installed*(mode not in ("no_probe", "slip"))
                    check(d[:, :, 224:225] == 2*eta*hit, "raw echo")
                    if t == 588 and mode == "both":
                        check(d[:, :, 224:225] == 2*eta*(p*q == -e*h), "truth table")
            runs += 1
        counts[mode] = runs
    return counts


if __name__ == "__main__":
    print(json.dumps({"scattering": tables(), "train_slots": trains(),
                      "raw_runs": raw()}, sort_keys=True))
