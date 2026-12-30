"""One-event Boolean readout of a reusable counter. Python and NumPy."""
import json
import numpy as np


def check(condition):
    if not np.all(condition):
        raise ArithmeticError("counter check failed")


def f(x):
    return np.array([1, 0, -2, 0, 2, 0, -1], dtype=np.int8)[x % 7]*((x >= 0) & (x <= 6))


def schedule(selected, bound, base):
    targets = np.flatnonzero(selected)
    lag = base+216*targets+4*np.arange(len(targets)-1, -1, -1)
    check((np.diff(lag) >= 212) & (np.diff(lag) % 12 == 8))
    check((targets >= 0) & (targets <= bound))
    return lag


def run(mode):
    # Row and column zero are missing. Four signal symbols in the prior order.
    table = np.zeros((5, 5), dtype=bool)
    table[1:, 1:] = [[1, 1, 0, 0], [0, 0, 1, 1], [0, 1, 0, 1], [1, 0, 1, 0]]
    i, j = np.indices(table.shape).reshape(2, -1)
    n = 5*i+j
    limit = 24
    if mode == "compare":
        use = np.hstack([np.arange(180) < 45*i[:, None], np.arange(36) < 9*j[:, None]])
        selected = table.flatten()
    else:
        # Two settings and an independent fair random bit in three disjoint blocks.
        i, j, r = np.indices((4, 4, 2)).reshape(3, -1)
        n = i+3-j+7*r
        limit = 13
        use = np.hstack([np.arange(27) < 9*i[:, None], np.arange(27) < 9*(3-j[:, None]),
                         np.arange(63) < 63*r[:, None]])
        diff = (np.arange(14) % 7-3) % 4
        selected = (diff == 0)
        if mode == "projection":
            selected |= (diff % 2 == 1) & (np.arange(14) < 7)
    count = 9*n
    M = 72*limit+32
    base = 96*9*limit+240
    T = base+3*M-12
    probes = schedule(selected, limit, base)
    check(use.sum(axis=1) == count)
    half = (T+256)//3+128
    z = np.arange(-half, half+1)
    def start(t):
        a = np.zeros((len(n), len(z)), dtype=np.int8)
        a[:, half] = (1, 0, -1, 0)[t % 4]
        for k in range(use.shape[1]):
            pos = np.arange(-6, 6)+(t-96*k)//3
            a[:, half+pos] += use[:, k, None]*f(3*pos-t+96*k-2)*(1-2*(t%2))
        for lag in probes:
            a -= f(3*z-t+lag-2)*(1-2*(t%2))
        return a

    a, b = start(-18), start(-17)
    # Axial reduction in signed representatives. Verify no wrap,
    # closed supports, and the oscillator before and after readout.
    tmp = np.empty_like(b)
    low, high = -2, 2
    for t in range(-16, T+1):
        np.add(b[:, :-2], b[:, 2:], out=tmp[:, 1:-1])
        a[:, 1:-1] = (tmp[:, 1:-1]+1)//3-a[:, 1:-1]
        a, b = b, a
        check(not b[:, [0, 1, -2, -1]].any())
        low = min(low, int(b.min()))
        high = max(high, int(b.max()))
        check(low >= -3 and high <= 3)
        if t == T:
            check(b[np.arange(len(n)), half-4*count] == 1)
        elif 0 <= base-t <= 108*limit and (base-t) % 108 == 0:
            k = (base-t)//108
            check(b[n == k, half-36*k] == 1)
    result = b[:, half-M]
    check(result == 2*selected[n])
    data = dict(alphabet=8, sample=[-M, T], reads=probes.tolist(), cases=len(n), range=[low, high])
    if mode == "compare":
        data["raw"] = (3+result.reshape(5, 5)).tolist()
    else:
        totals = (result.reshape(4, 4, 2) == 2).sum(axis=2)
        target = [2, 1, 0, 1] if mode == "projection" else [2, 0, 0, 0]
        check(totals == np.array([np.roll(target, a) for a in range(4)]))
        data["hits_per_two"] = totals.tolist()
    return data


if __name__ == "__main__":
    print(json.dumps({key: run(key) for key in ("compare", "projection", "equal")}, sort_keys=True))
