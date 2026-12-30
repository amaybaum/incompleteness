"""Exact finite checks for the one-event spatial analyzer. Requires NumPy."""

import json
from itertools import product

import numpy as np


def check(condition):
    if not np.all(condition):
        raise AssertionError("analyzer check failed")


def neighbors(a):
    return sum(np.roll(a, s, axis=k) for k in (-3, -2, -1) for s in (-1, 1))


def rounded(n):
    return (n + 1) // 3


def sign(n):
    return 1 - 2 * (n % 2)


def pulse(shape, n):
    return shape[n % len(shape)] * (n >= 0) * (n < len(shape))


def launch():
    z = np.arange(-24, 24)
    a, b = 0 * z, -3 * (z == 0) + 2 * (z == 2)
    for t in range(1, 8):
        a, b = b, rounded(np.roll(b, -1) + np.roll(b, 1)) - a
        check(abs(b) <= 3)
        if t >= 6:
            check(b == sign(t) * (pulse(F, 3*z-t-2) + pulse(G, -3*z-t+6)))
    for shape in [F, G]:
        n = np.arange(-3, len(shape) + 3)
        check(rounded(pulse(shape, n-3) + pulse(shape, n+3)) ==
              -pulse(shape, n-1) - pulse(shape, n+1))


F = np.array([1, 0, -2, 0, 2, 0, -1])
G = np.array([1, 0, -2, 0, 2, 0, -2, 0, 1])
R = np.array([1, 1, -1, -1])
C = np.array([1, 0, -1, 0])
x, y, z = np.ogrid[:4, :4, -32:32]
pairs = list(product((-1, 0, 1), repeat=2))
p, r = np.array(pairs).T
field = (p[:, None, None, None] * C[x-1] * C[y] +
         r[:, None, None, None] * C[x] * C[y-1]).astype(np.int16)
names = ["U+", "U-", "V+", "V-", "absent"]
mask = np.zeros((5, 1, 4, 4, 1), dtype=np.int16)
for i, ((a, b), (c, d)) in enumerate(product([(0, 2), (2, 0)], [(1, 1), (1, 3)])):
    mask[i, 0, a, b, 0] = 1
    mask[i, 0, c, d, 0] = mask[i, 0, -c, -d, 0] = -1


def collision():
    check(abs(neighbors(mask * (z == 0))) <= 1)
    check((field**2).sum(axis=(1, 2, 3)) == 4*(p*p+r*r))

    def start(u):
        return (sign(u)*field*pulse(F, 3*z-u-2)
                + mask*(z == 0)*R[u % 4]).astype(np.int16)

    a, b = start(-18), start(-17)
    lo, hi, peak = 0, 0, 0
    for u in range(-18, 0):
        if u >= -16:
            a, b = b, rounded(neighbors(b)) - a
        state = a if u == -18 else b
        occupied = np.flatnonzero(state.any(axis=(0, 1, 2, 3))) - 32
        lo, hi = min(lo, int(occupied.min())), max(hi, int(occupied.max()))
        peak = max(peak, int(abs(state).max()))
        if u == -2:
            event = state[:, :, 0, 0, 33]
        if u in (-3, -1):
            check(state[:, :, 0, 0, 33] == 0)
    check(b[:4, :, 2, 2, 32] == -event[3::-1])
    check(b[4, :, 2, 2, 32] == 0)
    check(lo >= -11 and hi < 30 and peak <= 3)
    return event, {"w_range": [lo, hi], "peak": peak}


def certify(event):
    for i, (arm, diag) in enumerate(product((p, r), (1, -1))):
        check(event[i] == ((arm != 0) & (p*r == 0) | (p*r == diag)))
        check(event[i] + event[3-i] == ((p != 0) | (r != 0)))
    check(event[4] == 0)
    contrast = event[:, [0, 8]].sum(axis=1) - event[:, [2, 6]].sum(axis=1)
    check(contrast == [2, -2, 2, -2, 0])
    # Cardinal and diagonal analyzers, plus oblique directions, in integers.
    directions = [(1, 0), (0, 1), (1, 1), (1, -1), (3, 4), (-5, 12)]
    for a, b in directions:
        norm = a*a + b*b
        weights = np.array([i*j for i, j in product(
            [a*a, b*b], [(a+b)**2, (a-b)**2])])
        check(weights.sum() == 2*norm*norm)
        check((weights @ event[:4])*(p*p+r*r) == 2*norm*(a*p+b*r)**2)
    return {"contrast": contrast.tolist(), "directions": directions}


def background(mirror, lab):
    if mirror == 0:
        return 8, 3, np.zeros((4, 4, 64), dtype=np.int16)
    a, b, c = x+1, mirror*y+1, lab
    wave = (sign(b)*((a+b) % 2)*C[c % 4]
            + sign(c)*((b+c) % 4 == 1)*C[a % 4]
            + sign(a)*((c+a) % 4 == 3)*C[b % 4])
    check(neighbors(wave) == 0)
    check(wave[0, 0] == 0)
    check(wave[2, 2] == 0)
    return 20, 5, wave.astype(np.int16)


def shifted_launches():
    """Move only V, keeping the mask, readout and first source fixed."""
    d = 15
    controls = {}
    for shift in [-2, -1, 0, 1, 2]:
        train = -3*(z == 0) + 2*(z == 2)
        source = (p[:, None, None, None]*C[x-1]*C[y]*train
                  + r[:, None, None, None]*C[x]*C[y-1]*np.roll(train, shift, axis=-1))
        check((source**2).sum(axis=(1, 2, 3)) == 52*(p*p+r*r))
        a = 3 + R[-1]*mask*(z == d)
        b = 3 + R[0]*mask*(z == d) + source
        for t in range(1, 3*d-1):
            a, b = b, (rounded(neighbors(b)) - a) % 8
        corners = (b[:, [0, 2, 6, 8], 0, 0, 33+d] % 2 == 0).astype(int)
        check(corners[4] == 0)
        controls[str(shift)] = (corners @ np.array([1, -1, -1, 1])).tolist()
    return controls


def raw_trials(event):
    counts = {"flat": 0, "direct": 0, "mirror": 0}
    for d, mirror, reverse in product(range(12, 16), [0, 1, -1], [False, True]):
        q, base, wave = background(mirror, d-z if reverse else z)
        for h in range(4):
            def start(t):
                source = field * (-3*(z == 0) + 2*(z == 2)) * (t == 0)
                raw = base + R[t % 4]*wave + source + mask*(z == d)*R[(t-h) % 4]
                check((raw >= 0) & (raw < q))
                return raw.astype(np.int16)

            a, b = start(-1), start(0)
            for t in range(1, 3*d):
                a, b = b, (rounded(neighbors(b)) - a) % q
                if t >= 3*d-3:
                    value = b[:, :, 0, 0, 33+d]
                    if t == 3*d-2:
                        check((value % 2 == 0) == event)
                        check(value == base + R[(3*d+1-h) % 4]*event)
                        counts[{0: "flat", 1: "direct", -1: "mirror"}[mirror]] += value.size
                    else:
                        check(value == base)
                    if t == 3*d-1:
                        second = b[:, :, 2, 2, 32+d]
                        check(second[:4] == base - R[(3*d+1-h) % 4]*event[3::-1])
                        check(second[4] == base)
    return counts


if __name__ == "__main__":
    launch()
    hits, bounds = collision()
    checks = certify(hits)
    trials = raw_trials(hits)
    shifts = shifted_launches()
    print(json.dumps({"shift_contrast": shifts, "inputs": pairs, "hit_rows": dict(zip(names, hits.tolist())),
                      "collision": bounds, "raw_trials": trials, **checks},
                     indent=2, sort_keys=True))
