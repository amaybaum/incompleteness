"""Two counterpropagating finite trains and a clocked threshold detector.
All lattice operations use integer representatives. NumPy is required.
"""
from itertools import product
import json
import math
import numpy as np


def check(ok):
    if not np.all(ok):
        raise ArithmeticError("phase control failed")


def lookup(n, device):
    # Angular units k/2. Amplitude is set by the hardware size.
    a = 4*device*device
    half = [a*math.cos(math.pi*i/(8*n)) for i in range(8*n)]
    check(min(.5-abs(x-round(x)) for x in half) > 1e-8)
    low = np.array([round(x) for x in half], dtype=np.int32)
    return np.concatenate((low, -low))


def estimate(signs):
    # Inputs: two ticks, one signed comparison per station pair.
    # Return twice the estimated index in the n-phase circle.
    n = len(signs[0])
    holes = [np.flatnonzero(row == 0) for row in signs]
    for row, holes_t in zip(signs, holes):
        if not len(holes_t):
            extended = np.append(row, -row[0])
            cuts = np.flatnonzero(extended[1:] != extended[:-1])
            check(len(cuts) == 1)
            return 2*int(cuts[0])+1
    singles = [int(h[0]) for h in holes if len(h) == 1]
    check(len(singles) >= 1)
    if singles[0] == singles[-1]:
        return 2*singles[0]
    x, y = singles
    if (y-x) % n == 1:
        return 2*x+1
    check((x-y) % n == 1)
    return 2*y+1


def signs_from_hits(hits, n):
    a, b = np.split(hits, [n], axis=-1)
    check(~(a & b))
    return a.astype(int) - b.astype(int)


def bank_test(n):
    # Exhaustive rounded-input comparison at the detector for half-tick
    # offsets of each phase. The raw evolution is independently checked below.
    table = lookup(n, n)
    p = len(table)
    # With common phase in k/2, relative phase in k/2, D=T.
    i = np.arange(-n, n)
    shift = np.array([0, -2])[:, None]
    first = 8*i + shift
    last = -8*i + shift
    count = exact = ambiguous = 0
    errors = []
    for alpha in range(p):
        for delta in range(p):
            a = table[(first+alpha) % p]
            b = table[(last+alpha+delta) % p]
            signs = signs_from_hits(a > b, n)
            est = estimate(signs)
            gap = abs(est*8 - delta)
            gap = min(gap, p-gap)
            check(gap <= 8)
            errors.append(gap)
            count += 1
            if delta % 16 == 0:
                check(gap == 0)
                exact += 1
                ambiguous += int(not signs[0].any())
    return {"trials": count, "coarse_grid_trials": exact,
            "first_tick_all_silent_on_coarse_grid": ambiguous,
            "max_error_in_half_ticks": max(errors)}


def lattice(n, sigma, mirror, settings, mode="both", device=None):
    # Each row (D_plus, D_minus, alpha, delta) uses phases in units k/2.
    # Positive s is the chosen flight direction.
    if device is None:
        device = n
    table = lookup(n, device)
    a = 4*device*device
    m = 4*a
    T = 10*device
    q = 12*m*(T+3)
    length = 2*T+20*device
    x, y, s = np.ogrid[0:4, 0:4, -length//2:length//2]
    z = (sigma*s-x-y) % 4
    c = np.array([1, 0, -1, 0], dtype=np.int32)
    w = c[x]*c[y]*c[z]
    b = (mirror*y) % 4
    f = ((1-2*(b % 2))*((x+b) % 2)*c[z]
         + (1-2*(z % 2))*((b+z) % 4 == 1)*c[x]
         + (1-2*(x % 2))*((z+x) % 4 == 3)*c[b])
    dp, dm, phase, delta = np.asarray(settings).T[:, :, None, None, None]
    h = q//4-1
    clock = (h, h-m, -h, -h+m) if mode != "no_gate" else (0,)*4
    centers = np.arange(-n, n)*4 + length//2
    def lifted(t):
        c0 = 3*q//4 + (t-T)*m
        u, v = s-t+dp, -s-t+dm
        left = table[(2*u+phase) % len(table)]*(abs(u) <= 6*device)
        right = table[(2*v+phase+delta) % len(table)]*(abs(v) <= 6*device)
        return (c0 + clock[(t-T) % 4]*w + (1 if t % 4 < 2 else -1)*f
                + left - (mode != "missing")*right).astype(np.int32)
    prev, raw = lifted(-1), lifted(0)
    check((prev >= 0) & (prev < q) & (raw >= 0) & (raw < q))
    pair = []
    for t in range(1, T+3):
        # Quotient by in-plane translations. A step in x or y also changes s.
        total = np.zeros_like(raw)
        for k in (-1, 1):
            layer = np.roll(raw, k*sigma, axis=3)
            total += layer+np.roll(layer, k, axis=1)+np.roll(layer, k, axis=2)
        prev, raw = raw, ((total+1)//3-prev) % q
        if t == T:
            check(raw == lifted(t) % q)
        if t >= T+1:
            fire = raw[:, 0, 0, centers+1] < q//2
            check(fire == (lifted(t-1)[:, 0, 0, centers] >= q))
            pair.append(fire)
    hits = np.stack(pair, axis=1)
    signs = signs_from_hits(hits, n)
    if mode == "no_gate":
        check(not hits.any())
        return 0
    estimates = [estimate(z) for z in signs]
    if mode == "missing":
        return estimates[0]
    for est, (u, v, alpha, delta) in zip(estimates, settings):
        expected = (delta + 2*(v-u)) % (16*n)
        gap = abs(est*8-expected)
        gap = min(gap, 16*n-gap)
        check(gap <= 8)
        if expected % 16 == 0:
            check(gap == 0)
    return estimates


def main():
    n = 8
    T = 10*n
    settings = [(D,D,a,16*j) for D,a,j in
                product([T-n,T,T+n], [0,1], range(n))]
    delayed = [(T,T+8,0,16*j) for j in range(n)]
    fractional = [(T,T,1,16*j+3) for j in range(n)]
    count = 0
    for orientation, mirror in product([-1,1], repeat=2):
        count += len(lattice(n, orientation, mirror, settings+delayed+fractional))
    check(lattice(n, 1, 1, settings[:n], "no_gate") == 0)
    missing = lattice(n, 1, 1, [(T,T,0,0)], "missing")
    check(missing == 9)
    # Same physical preparation parameters at both frequencies.
    # Express phases in half-ticks at the lower frequency.
    paired = [(i, d) for i in range(16) for d in range(-4,5)]
    low = lattice(n, 1, 1, [(T, T+d, 1, 8*i) for i,d in paired], device=n)
    high = lattice(n//2, 1, 1, [(T, T+d, 3, 4*i) for i,d in paired], device=n)
    worst = 0
    for (i, d), l, h in zip(paired, low, high):
        residual = (16*l - 16*h - 8*i) % (16*n)
        worst = max(worst, min(residual, 16*n-residual))
    check(worst <= 32)
    return {"two_frequencies": {"trials": len(paired),
                                "max_error_in_low_half_ticks": worst},
            "rounded_detector": {n: bank_test(n) for n in [4,8,16]},
            "six_neighbour_trials": count, "n": n,
            "missing_reference_spurious_half_index": missing}


if __name__ == '__main__':
    print(json.dumps(main(), sort_keys=True))
