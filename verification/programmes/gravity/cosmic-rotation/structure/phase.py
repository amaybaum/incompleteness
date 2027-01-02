"""Exact controls for a source, waiting oscillator and phase-sensitive routing."""
from itertools import product
import json
import numpy as np

F = (1, 0, -2, 0, 2, 0, -1)
G = (1, 0, -2, 0, 2, 0, -2, 0, 1)
R = np.array([-1, -1, 1, 1])


def check(condition, label):
    if not np.all(condition):
        raise AssertionError(label)


def packet(shape, n):
    return np.where((n >= 0) & (n < len(shape)), np.array(shape)[n % len(shape)], 0)


def step(a, b):
    return (np.roll(b, 1) + np.roll(b, -1) + 1) // 3 - a


def finite_proof():
    for shape in (F, G):
        n = np.arange(-3, len(shape) + 3)
        v = lambda shift: packet(shape, n + shift)
        check((v(-3) + v(3) + 1) // 3 == -v(-1) - v(1), "travel")
    z = np.arange(-50, 51)
    a = 0 * z
    b = -3 * (z == 0) + 2 * (z == 2)
    for t in range(8):
        check(abs(b).max() <= 3 and not b[z >= 6].any(), "source bound")
        if t >= 6:
            check(b == (1-2*(t % 2)) * (packet(F, 3*z-t-2) + packet(G, -3*z-t+6)), "emission")
        a, b = b, step(a, b)
    table = []
    for k, l in product((-1, 1), repeat=2):
        reference = (k, l, -k, -l)
        def incident(t):
            return (1-2*(t % 2)) * packet(F, 3*z-t-2) + reference[t % 4] * (z == 0)
        a, b = incident(-18), incident(-17)
        low, peak = 0, 0
        for t in range(-17, 20):
            low = min(low, int(z[b != 0].min()))
            peak = max(peak, int(abs(b).max()))
            if t >= 18:
                moved = k == 1 and t % 2 == 0
                predicted = reference[t % 4] * (z == (-4 if moved else 0))
                n = 3*z-t-2 if k == 1 else -3*z-t-10
                check(b == predicted + (1-2*(t % 2)) * packet(F, n), "scattering")
            a, b = b, step(a, b)
        check(low >= -12 and peak <= 3, "collision bounds")
        table.append([k, l, low, peak])
    return table


def raw_trials(mode, q):
    # Directed z coordinate points from source to receiver. Reverse by exchanging ends.
    settings = list(product(range(12, 16), range(4), (-1, 1), (-1, 1),
                            (-1, 1) if q == 20 else (1,), (0, 1)))
    d, offset, p, s, mirror, reverse = np.array(settings).T[:, :, None, None, None]
    L = 56 if mode == 'joint' else 40
    x, y, lab = np.ogrid[:4, :4, -L:L]
    z = (np.where(reverse, d-lab, lab) + L) % (2*L) - L
    c = np.array([1, 0, -1, 0])
    U, V = c[x-1]*c[y], c[x]*c[y-1]
    m = (y * mirror) % 4
    background = ((1-2*(m % 2))*((x+m) % 2)*c[lab % 4]
                  + (1-2*(lab % 2))*((m+lab) % 4 == 1)*c[x]
                  + (1-2*(x % 2))*((lab+x) % 4 == 3)*c[m])
    if q == 8:
        background *= 0
    def base(t):
        return (5 if q == 20 else 3) + (1 if t % 4 < 2 else -1)*background
    if mode == 'blank':
        p, s = p*0, s*0
    def ref(t, i):
        return R[(t-offset-2*i*(mode == 'inverted')) % 4] * (mode != 'absent')
    pair = ((x == 0) & (y == 2)).astype(int) - ((x == 2) & (y == 0))
    def seed(t):
        return (base(t) + (mode == 'joint')*pair*(z == d+16)*R[t % 4] + (p*U+s*V)*(-3*(z == 0)+2*(z == 2))*(t == 0)
                + (U*ref(t, 0)+V*ref(t, 1))*(z == d))
    def onward(t, i, sign):
        return (sign == ref(d, i)) | (mode == 'absent')
    def after(t, i, sign):
        passed = onward(t, i, sign)
        anchor = d-4*(passed & ((t-d) % 2 == 0))
        outgoing = np.where(passed, 3*z-t-2, -3*z-t+6*d-10)
        return (sign*(1-2*(t % 2)) * (packet(F, outgoing)+packet(G, -3*z-t+6))
                + ref(t, i)*(z == anchor))
    a, b = seed(-1), seed(0)
    check((a >= 0) & (a < q) & (b >= 0) & (b < q), "seed bounds")
    total = failures = 0
    for t in range(1, 121 if mode == 'joint' else 71):
        nn = sum(np.roll(b, step, axis=axis) for axis in (1, 2, 3) for step in (-1, 1))
        a, b = b, ((nn+1)//3-a) % q
        if mode == 'joint':
            w = (t-3*(d+16)).ravel()
            window = (w >= -7) & (w <= 26)
            lab_index = np.where(reverse, -16, d+16).ravel() + L
            record = (a-b)[np.arange(len(settings)), 0, 0, lab_index] % 2
            check(record[window] == (p != s).ravel()[window], "joint raw record")
            total += int(window.sum())
            failures += int(((w == 27) & (record != (p != s).ravel())).sum())
        elif t >= 64:
            check(b == base(t)+U*after(t, 0, p)+V*after(t, 1, s), "entire raw field")
    if mode == 'joint':
        check(total == 34 * len(settings), "joint window")
        check(failures == len(settings)//2, "joint failure tick")
        return {"trials": len(settings), "two_slice_checks": total, "failures_at_27": failures}
    def memory(xi, yi):
        def sample(grid, delta):
            j = np.where(reverse, -delta, d+delta).reshape(-1)
            return grid[np.arange(len(j)), xi, yi, L+j]
        return sum(abs(sample(grid, -4)-sample(grid, 4)) for grid in (a, b))
    left, right = memory(1, 0), memory(0, 1)
    for i, flag, sign in [(0, left, p), (1, right, s)]:
        check(flag == ((sign == ref(d, i)) & (mode not in ('absent', 'blank'))).ravel(),
              "raw record")
    if mode in ('common', 'inverted'):
        check((left == right) == ((p == s).ravel() ^ (mode == 'inverted')), "relative sign")
    return {"trials": len(settings), "moved": [int(left.sum()), int(right.sum())],
            "record_agreements": int((left == right).sum())}


def junction():
    # Local coordinates at the second detector. Input signs describe transmitted fields.
    inputs = [(0, 0), (1, 1), (-1, -1), (1, 0), (-1, 0), (0, 1), (0, -1)]
    cases = list(product(inputs, range(4)))
    x, y, z = np.ogrid[:4, :4, -56:57]
    c = np.array([1, 0, -1, 0])
    U, V = c[x-1]*c[y], c[x]*c[y-1]
    pair = ((x == 0) & (y == 2)).astype(int) - ((x == 2) & (y == 0))
    def seed(t):
        return np.stack([(i*U+j*V)*(1-2*(t % 2))*packet(F, 3*z-t-2)
                         + pair*(z == 0)*R[(t-h) % 4] for (i, j), h in cases])
    a, b = seed(-18), seed(-17)
    different = np.array([i != j for (i, j), h in cases])
    latest = 0
    peak = 0
    for t in range(-16, 28):
        nn = sum(np.roll(b, s, axis=ax) for ax in (1, 2, 3) for s in (-1, 1))
        a, b = b, (nn+1)//3-a
        peak = max(peak, int(abs(b).max()))
        check(not b[:, :, :, :56-12].any(), "junction isolation")
        active = ((a[:, 0, 0, 56]-b[:, 0, 0, 56]) % 2) != 0
        if -7 <= t <= 26:
            check(active == different, "joint parity")
        if t == 27:
            latest = int((active != different).sum())
    check(peak <= 3 and latest == 16, "junction limit")
    return {"cases": len(cases), "peak": peak, "failures_at_27": latest}


if __name__ == "__main__":
    result = {"collision": finite_proof(), "junction": junction(),
              "combined": raw_trials("joint", 20), "raw": {
        str(q): {mode: raw_trials(mode, q) for mode in ('common', 'inverted', 'absent', 'blank')}
        for q in (8, 20)}}
    print(json.dumps(result, sort_keys=True))
