"""Physical routing by a stored correlation carrier. Fail closed on controls."""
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


def train():
    # Probe and data signs in coordinates normalized by the oscillator.
    results = {}
    for lags in ((200, 400, 600, 800), (248, 508, 720, 1016)):
        count = 0
        for p in (-1, 0, 1):
            m = int(p == 1)
            z = np.arange(-800, 801)

            def seed(t):
                query = sum(f(3*z-t+lag-2) for lag in lags)
                return r(t)*(z == 0)+sign(t)*(p*f(3*z-t-2)-query)

            a, b = seed(-18), seed(-17)
            for t in range(-17, lags[-1]+65):
                check(not b[abs(z) >= 790].any() and abs(b).max() <= 3, "train bounds")
                for lag in lags:
                    if t in (lag+12, lag+36):
                        check(b[z == -16] == 2*(t == lag+36-24*m), "echo")
                        count += 1
                    if t in (lag-60, lag-58, lag+60, lag+62):
                        near = abs(z) <= 5
                        check(b[near] == r(t)*(z[near] == -4*m), "unchanged record")
                a, b = step(a, b)
        results[str(lags)] = count
    return results


def raw():
    # Direct q=20 six-neighbour recurrence. Data, transmitter placement,
    # reference and probes are determined on the initial pair only.
    x, y, z = np.ogrid[:8, :8, -160:160]
    D = 18
    w = z-D
    P, Q = np.array([[1, 1, -1, -1], [-1, 1, 1, -1]])
    k, j = (x+y)//2, (x-y)//2
    even = (x+y) % 2 == 0
    eta = sign(y)
    rail = np.where(even, sign(j), sign(k))
    A = eta*np.where(even, P[k % 4], Q[j % 4])
    B0 = eta*np.where(even, Q[j % 4], P[(k+1) % 4])
    # Choose phase with H(D-1) = -B0*rail and H(D) = B0*rail.
    H0 = B0*rail
    counts = {}
    for mode in ("write", "copy", "absent", "no_probe", "blank", "slip", "unmatched"):
        cases = [(0, 0, 1, 0)] if mode in ("blank", "slip") else product(
            (-1, 1), (-1, 1), (1, -1), (0, -12))
        slots, events, pairs, mismatches = 0, 0, 0, 0
        for u, v, mirror, delta in cases:
            B = B0*np.where(even, v, u)
            data = (A if u else 0*A, -B)
            H = H0 if mode != "unmatched" else P[x % 4]*P[y % 4]
            c = np.array([1, 0, -1, 0])
            Y = mirror*y
            F = (sign(Y)*((x+Y) % 2)*c[z % 4] + sign(z)*((Y+z) % 4 == 1)*c[x % 4]
                 + sign(x)*((z+x) % 4 == 3)*c[Y % 4]).astype(np.int16)

            def base(t):
                return 5+sign(t//2)*F

            def seed(t):
                grid = base(t).astype(np.int16)
                for s, p in zip((0, -1), data):
                    b = t-s-3*D
                    h = H*sign(s)
                    if mode != "copy":
                        grid += p*sign(t-s)*f(3*w-b+delta-2)
                    if mode != "absent":
                        loc = -4*(p == h) if mode == "copy" else 0
                        grid += h*sign(D)*r(b)*(w == loc)
                    if mode != "no_probe":
                        lag = 202 if mode == "slip" else 200
                        grid -= h*sign(t-s)*f(3*w-b+lag-2)
                return grid

            a, b = seed(-1), seed(0)
            for t in range(1, 3*D+264):
                nn = sum(np.roll(b, k0, axis=i) for i in range(3) for k0 in (-1, 1))
                a, b = b, ((nn+1)//3-a) % 20
                d = b-base(t)
                check(abs(d).max() <= 3 and not d[:, :, [0, -1]].any(), "raw bounds")
                for s, p in zip((0, -1), data):
                    local = t-s-3*D
                    h = H*sign(s)
                    m = p == h
                    if local in (140, 142, 260, 262):
                        shifted = m.astype(int)
                        stays = 1-shifted
                        if mode == "slip":
                            shifted, stays = int(local > 200), int(local < 200)
                        if mode == "absent":
                            shifted, stays = 0, 0
                        for offset, target in ((-4, shifted), (0, stays)):
                            check(d[:, :, 160+D+offset, None] == h*sign(D)*r(local)*target, "record")
                    if local == 148:
                        probe = d[:, :, 160+D-16, None]
                        check(probe == 2*sign(D)*h*(mode != "no_probe")*(1 if mode != "slip" else -1),
                              "same arriving query")
                    if local in (212, 236):
                        obs = d[:, :, 160+D-16, None]
                        active = mode not in ("absent", "no_probe", "slip")
                        check(obs == 2*sign(D)*h*active*(m == (local == 212)), "slot")
                        slots += obs.size
                        if s == -1 and local == 212 and mode == "unmatched":
                            mismatches += int(np.count_nonzero((obs != 0) != (rail == np.where(even, v, u))))
                        if s == -1 and local == 212 and mode in ("write", "copy", "blank"):
                            check((obs != 0) == (rail == np.where(even, v, u)), "matched bank")
                            events += int(np.count_nonzero(obs))
            pairs += 1
        counts[mode] = dict(runs=pairs, slots=slots)
        if mode in ("write", "copy", "blank"):
            counts[mode]["matched_early_events"] = events
        if mode == "unmatched":
            check(mismatches > 0, "registration control")
            counts[mode]["wrong_registered_label"] = mismatches
    return counts


if __name__ == "__main__":
    print(json.dumps(dict(tables=tables(), train=train(), raw=raw()), sort_keys=True))
