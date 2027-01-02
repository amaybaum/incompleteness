"""Two actual samples per experiment via the eight-level axial reduction."""
import json
import numpy as np


def check(ok):
    if not np.all(ok):
        raise AssertionError("echo check failed")


def f(x):
    return np.array([1, 0, -2, 0, 2, 0, -1], dtype=np.int8)[x % 7]*((x >= 0) & (x <= 6))


def run(calibrated):
    n = np.arange(24)
    s, r = n//4, n % 4
    plus = np.array([4, 3, 1, 0, 1, 3])
    if calibrated:
        a, b = np.array([2, 2, 1, 0, 0, 1]), np.array([0, 1, 2, 2, 1, 0])
    else:
        a, b = np.array([1, 2, 1, 0, 0, 0]), np.array([0, 1, 3, 3, 1, 0])
    first = r < plus[s]
    second = np.where(first, r < a[s], r-plus[s] < b[s])
    writes = np.hstack([np.arange(180) < 36*s[:, None], np.arange(27) < 9*r[:, None]])
    check(writes.sum(axis=1) == 9*n)
    M = 72*23+32
    bases = [96*207+240, 96*207+240+6*M+216*23+240]
    times = [base+3*M-12 for base in bases]
    lag = []
    for base, bit in zip(bases, (first, second)):
        targets = np.flatnonzero(bit)
        check(len(targets) == 12)
        lag.extend(base+216*targets+4*np.arange(11, -1, -1))
    check((np.diff(lag) >= 212) & (np.diff(lag) % 12 == 8))
    check(lag[12]-lag[11] > 6*M+120)

    # Only parity w+t even is active. Column j has w=2*j+(t mod 2).
    radius = times[1]//6+80
    axis = 2*np.arange(-radius, radius+1)
    def seed(t):
        w = axis+t % 2
        arr = np.zeros((24, len(w)), dtype=np.int8)
        arr[:, radius] = (1, 0, -1, 0)[t % 4]
        for i in range(207):
            pos = (t-96*i)//6+radius+np.arange(-3, 4)
            arr[:, pos] += (1-2*(t % 2))*writes[:, i, None]*f(3*w[pos]-t+96*i-2)
        for delay in lag:
            arr -= (1-2*(t % 2))*f(3*w-t+delay-2)
        return arr

    old, cur = seed(-18), seed(-17)
    tmp = np.empty_like(old)
    samples = []
    for t in range(-16, times[-1]+1):
        side = cur[:, 2:] if t % 2 else cur[:, :-2]
        np.add(cur[:, 1:-1], side, out=tmp[:, 1:-1])
        old[:, 1:-1] = (tmp[:, 1:-1]+1)//3-old[:, 1:-1]
        old, cur = cur, old
        check(cur.max() <= 2 and cur.min() >= -2 and not cur[:, [0, 1, -2, -1]].any())
        if t in times:
            samples.append(cur[:, radius-M//2].copy())
            check(cur[n, radius-18*n] == 1)
    check(samples[0] == 2*first)
    check(samples[1] == 2*second)
    joint = np.stack([np.bincount((samples[0]+samples[1]//2)[s == k], minlength=4)
                      for k in range(6)])
    check(joint[:, 3] == a)
    check(joint[:, 1] == b)
    return {"site": -M, "ticks": times, "counts_00_01_10_11": joint.tolist()}


if __name__ == "__main__":
    print(json.dumps({name: run(flag) for name, flag in
                      (("marginals", False), ("mixtures", True))}, sort_keys=True))
