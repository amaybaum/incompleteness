"""Exact detector and echo checks for the transverse correlation carrier."""
from itertools import product
import json
import numpy as np


def check(x, name):
    if not np.all(x):
        raise ArithmeticError(name)


def pulse(n):
    return np.where((0 <= n) & (n <= 6), np.array([1, 0, -2, 0, 2, 0, -1])[n % 7], 0)


def source():
    for shape in ([1, 0, -2, 0, 2, 0, -1], [1, 0, -2, 0, 2, 0, -2, 0, 1]):
        def value(j):
            return shape[j] if 0 <= j < len(shape) else 0
        for j in range(-3, len(shape)+3):
            check((value(j-3)+value(j+3)+1)//3 == -value(j-1)-value(j+1), "free pulse")
    z = np.arange(-24, 25)
    a, b = 0*z, -3*(z == 0)+2*(z == 2)
    for t in range(8):
        check(abs(b).max() <= 3 and not b[abs(z) > 5].any(), "launch extent")
        if t >= 6:
            n = -3*z-t+6
            g = np.array([1, 0, -2, 0, 2, 0, -2, 0, 1])[n % 9]*((0 <= n) & (n <= 8))
            check(b == (1-2*(t % 2))*(pulse(3*z-t-2)+g), "emission")
        a, b = b, (np.roll(b, 1)+np.roll(b, -1)+1)//3-a
    return True


def collision():
    # Normalized incident pulse. A and B follow separate axial time parities.
    z = np.arange(-280, 281)
    bounds = {}
    for L in (0, 16, 17):
        last = 19 if not L else 9*L+31
        peak, lowest = 0, 0
        for k, l in product((1, -1), repeat=2):
            def r(t):
                return (k, l, -k, -l)[t % 4]

            def incoming(t):
                return ((1-2*(t % 2))*pulse(3*z-t-2) + r(t)*(z == 0)
                        - bool(L)*r(t-L)*(z == L))

            def outgoing(t):
                moved = k == 1 and L != 16
                first = r(t)*(z == (-4 if moved and t % 2 == 0 else 0))
                second = -bool(L)*r(t-L)*(z == (L-4 if moved and (t-L) % 2 == 0 else L))
                if k == -1:
                    n = -3*z-t-10
                elif L == 0:
                    n = 3*z-t-2
                elif L == 16:
                    n = -3*z-t+6*L-10
                else:
                    n = 3*z-t+6*L+6
                return first + second + (1-2*(t % 2))*pulse(n)

            a, b = incoming(-18), incoming(-17)
            for t in range(-17, last+1):
                peak = max(peak, int(abs(b).max()))
                if t <= 19:
                    if L == 0:
                        check(not b[abs(z) > 11].any(), "single collision support")
                    lowest = min(lowest, int(z[b != 0].min()))
                if t >= last-1:
                    check(b == outgoing(t), "scattering")
                a, b = b, (np.roll(b, 1)+np.roll(b, -1)+1)//3-a
        check(peak <= 3 and lowest >= -11, "isolation")
        bounds[str(L)] = dict(cases=4, peak=peak, first_low=lowest, last=last)
    return bounds


def observe(prev, now):
    def channel(i):
        def delta(f):
            return np.roll(f, -1, axis=i) - np.roll(f, 1, axis=i)
        a = now*delta(prev) - prev*delta(now)
        return a + sum(np.roll(a, k, axis=j) for j in (1, 2) for k in (1, -1))
    x, y = channel(1), channel(2)
    return np.sign(x-y), np.sign(x+y)


def raw(mode, L=0):
    # All shifts of the carrier on one nonalternating transverse period.
    # Vary laboratory and device parameters within these trials.
    if mode == "settings":
        params = list(product((-1, 1), (-1, 1), range(12, 16), range(4), (1, -1), (1, -1)))
        settings = [(u, v, d, h, m, w, (h+d) % 8, (h-d) % 8)
                    for u, v, d, h, m, w in params]
    elif mode == "shifts":
        settings = [(u, v, 12, 0, 1, 1, i, j)
                    for u, v, i, j in product((-1, 1), (-1, 1), range(8), range(8))]
    else:
        settings = [(u, v, 12, 1, -1, 1, 3, 2)
                    for u, v in product((-1, 1), repeat=2)]
    u, v, d, h, m, w, i, j = np.array(settings, dtype=np.int16).T[:, :, None, None, None]
    span = 112 if L else 40
    x, y, z = np.ogrid[:8, :8, -span:span]
    lab = np.where(w == 1, z, d-z)
    b = m*y
    c = np.array([1, 0, -1, 0], np.int16)
    F = ((1-2*(b % 2))*((x+b) % 2)*c[lab % 4]
         + (1-2*(lab % 2))*((b+lab) % 4 == 1)*c[x % 4]
         + (1-2*(x % 2))*((lab+x) % 4 == 3)*c[b % 4]).astype(np.int16)
    P, Q = np.array([[1, 1, -1, -1], [-1, 1, 1, -1]], np.int16)
    r, s = (x+i)+(y+j), (x+i)-(y+j)
    eta = 1-2*((y+j) % 2)
    A = eta*np.where(r % 2 == 0, P[(r//2) % 4], Q[(s//2) % 4])
    B = eta*np.where(r % 2 == 0, v*Q[(s//2) % 4], u*P[(r//2+1) % 4])
    if mode == "blank":
        A, B = A*0, B*0
    W = np.array([1, 1, -1, -1], np.int16)
    sigma = W[x % 4]*W[y % 4]*(mode != "absent")

    def osc(t):
        return sigma*(-W[(t-h) % 4])

    def base(t):
        return 5 + (1-2*((t//2) % 2))*F

    def seed(t):
        S = -3*(z == 0)+2*(z == 2)
        source = -B*S if t == -1 else A*S+B*((z == -1).astype(int)-(z == 3))
        return (base(t) + source + osc(t)*(z == d)
                - bool(L)*osc(t-L)*(z == d+L)).astype(np.int16)

    a, b = seed(-1), seed(0)
    ind = np.arange(len(settings))[:, None, None, None], x, y

    def layer(grid, offset):
        return grid[ind+(span+d+offset,)]

    samples = 0
    held = 0
    last = 3*12+9*L+31 if L else 70
    for t in range(1, last+1):
        nn = sum(np.roll(b, step, axis=ax) for ax in (1, 2, 3) for step in (-1, 1))
        a, b = b, ((nn+1)//3-a) % 20
        if L and 3*12+21 <= t <= 3*12+6*L-19:
            first, second = observe(*(layer(grid, -4)-layer(grid, 0) for grid in (a, b)))
            check((first == u) & (second == v), "before echo")
            held += 1
        if t < last-3:
            continue
        C = [layer(x0, -4)-layer(x0, 0) for x0 in (a, b)]
        out = observe(*C)
        quiet = mode in ("blank", "absent") or L == 16
        for actual, target in zip(out, (u, v)):
            check(actual == (0 if quiet else target), "direction")
        if not quiet:
            target = np.where((t-d) % 2 == 0, A, B)*(1-2*(((t-d)//2) % 2))
            check(C[1] == target, "stored pattern")
            motion = layer(b, -4)-layer(base(t), -4)
            check(motion == np.where(target == osc(t), target, 0), "record location")
        if L == 16:
            check(layer(b, 0)-layer(base(t), 0) == osc(t), "restored")
        samples += int(out[0].size)
    if L:
        check(held == 6*L-39, "hold time")
        return dict(trials=len(settings), paired_reads=samples, hold_ticks=held)
    return dict(trials=len(settings), paired_reads=samples)


if __name__ == "__main__":
    print(json.dumps({"source": source(), "scattering": collision(),
                      "raw": {case: raw(case) for case in ("settings", "shifts", "blank", "absent")},
                      "echo": {str(L): raw("echo", L) for L in (16, 17)}}, sort_keys=True))
