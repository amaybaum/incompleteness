"""A reusable measurement on arbitrary bit streams. Python 3 and NumPy."""
from itertools import product
import json
import numpy as np

T = 1628
F = np.array([1, 0, -2, 0, 2, 0, -1], dtype=np.int16)


def check(ok):
    if not np.all(ok):
        raise ArithmeticError("renewal certificate")


def pulse(z, t, c):
    n = 3*z - t + c - 2
    return (2*(t % 2)-1)*F[n % 7]*(n >= 0)*(n <= 6)


def wall(z, t):
    return (1, 0, -1, 0)[t % 4]*(abs(z) == 72)


def step(a, b):
    return b, (np.roll(b, -1, axis=-1) + np.roll(b, 1, axis=-1) + 1)//3 - a


def guard(b):
    check(not b[..., [0, -1]].any())
    check(abs(b).max() <= 3)


def crossing():
    z = np.arange(-80, 80)
    n = np.arange(-4, 11)
    u = lambda j: F[j % 7]*(j >= 0)*(j <= 6)
    check((u(n-3)+u(n+3)+1)//3 == -u(n-1)-u(n+1))
    pairs = []
    for d in (0, 2, 4):
        a, b = [pulse(z, t, d)+pulse(-z, t, 0) for t in (-30, -29)]
        for t in range(-28, 31):
            a, b = step(a, b)
            guard(b)
            check(not b[abs(z) > 18].any())
        good = [[i, j] for i, j in product(range(-12, 13, 2), repeat=2)
                if all(np.array_equal(state, pulse(z, t, d+i)+pulse(-z, t, j))
                       for t, state in ((29, a), (30, b)))]
        pairs.append(good)
    check(pairs == [[], [[-4, 0]], [[0, -4]]])
    return pairs


def module(control):
    z = np.arange(-640, 640)
    lag = np.array([[310], [514]])
    a, b = [(control != "walls")*wall(z, t)
            + (control != "probe")*pulse(z, t, 0)
            + (control != "data")*pulse(z, t, lag)
            + (control != "balance")*pulse(-z, t, 310)
            for t in (-1, 0)]
    for t in range(1, T+1):
        a, b = step(a, b)
        guard(b)
        if t < 899 and control == "intact":
            check(not b[:, abs(z) > 300].any())
        if t == 660:
            sample = (3+b[:, z == 72]).ravel().tolist()
        if control != "intact":
            continue
        if 620 <= t <= 730:
            region = (z >= 70) & (z <= 80)
            check(b[:, region] == (1, 0, -1, 0)[t % 4]
                  * (z[region] == np.array([[72], [76]])))
        if t in (899, 900, T-1, T):
            c = 780 if t <= 900 else T
            check(b == wall(z, t)+pulse(z, t, c)
                  + pulse(z, t, lag+52)+pulse(-z, t, 470))
        if 899 <= t <= T:
            outside = abs(z) > 80
            check(b[:, outside] == pulse(z[outside], t, lag+52)
                  + pulse(-z[outside], t, 470))
    return sample


def train(n):
    z = np.arange(-600*n, 600*n)
    lags = np.array(list(product([310, 514], repeat=n)), dtype=np.int16).T[:, :, None]

    def state(t, end):
        if end:
            return wall(z, t)+pulse(z, t, n*T)+sum(
                pulse(z, t, j*T+lag+52-4*(n-1-j))
                + pulse(-z, t, j*T+470-4*(n-1-j))
                for j, lag in enumerate(lags))
        return wall(z, t)+pulse(z, t, 0)+sum(
            pulse(z, t, j*T+lag)+pulse(-z, t, j*T+310)
            for j, lag in enumerate(lags))

    a, b = state(-1, False), state(0, False)
    inside = abs(z) <= 90
    for t in range(1, n*T+1):
        a, b = step(a, b)
        guard(b)
        j, tick = divmod(t, T)
        if tick == 660:
            check(b[:, z == 72] == (lags[j] == 310))
        if tick in (0, T-1):
            check(b[:, inside] == wall(z[inside], t)+pulse(z[inside], t, (j+bool(tick))*T))
        if t >= n*T-1:
            check(b == state(t, True))
    return len({(x.tobytes(), y.tobytes()) for x, y in zip(a[:, z > 90], b[:, z > 90])})


def oscillator():
    z = np.arange(-180, 180)
    lag = np.arange(-96, 100, 4)[:, None]
    m = abs(z) < 8

    def clock(t):
        return (1, 0, -1, 0)[t % 4]*(z == 0)

    a, b = [clock(t)-pulse(z, t, lag)-pulse(-z, t, 0)
            for t in (-132, -131)]
    for t in range(-130, 133):
        a, b = step(a, b)
        guard(b)
    restores = np.all(a[:, m] == clock(131)[m], axis=1)
    restores &= np.all(b[:, m] == clock(132)[m], axis=1)
    check(restores[25] and not restores[-1])
    return int(restores.sum())


def failed_reset():
    z = np.arange(-840, 840)
    a, b = [wall(z, t)+pulse(z, t, 0)-sum(
        pulse(z, t, 328+d)+pulse(-z, t, 324+d) for d in (0, 868))
        for t in (-1, 0)]
    m = abs(z) <= 90
    answers = []
    for t in range(1, 1737):
        a, b = step(a, b)
        guard(b)
        if t in (868, 1736):
            answers.append(all(np.array_equal(row[m],
                                wall(z[m], s)+pulse(z[m], s, t))
                               for s, row in ((t-1, a), (t, b))))
    check(answers == [True, False])
    return answers


def raw():
    x, y, z = np.ogrid[:4, :4, -640:640]
    k = (x+y) % 4
    eta = (1-2*(y % 2))*(k % 2 == 0)
    lag = np.where(k == 0, 310, 514)
    a, b = [(3+eta*(wall(z, t)+pulse(z, t, 0)+pulse(z, t, lag)
                    + pulse(-z, t, 310))).astype(np.int16) for t in (-1, 0)]
    for t in range(1, T+1):
        total = sum(np.roll(b, j, axis=i) for i in range(3) for j in [-1, 1])
        a, b = b, ((total+1)//3-a) % 8
        if t == 660:
            check(b[:, :, 712:713] == 3+eta*(k == 0))
        if t in (T-1, T):
            check(b == 3+eta*(wall(z, t)+pulse(z, t, T)
                               + pulse(z, t, lag+52)+pulse(-z, t, 470)))
    return [4, 4, 1280]


def run():
    results = {c: module(c) for c in ("intact", "probe", "walls", "balance", "data")}
    check(list(results.values()) == [[4, 3], [3, 3], [3, 3], [4, 4], [3, 3]])
    different = train(3)
    check(different == 8)
    return dict(short_control=failed_reset(), oscillator_resets=oscillator(),
                period=T, sample=660, raw_by_omission=results,
                distinct_exports=different, crossing_shifts=crossing(), raw_grid=raw())


if __name__ == "__main__":
    print(json.dumps(run(), sort_keys=True))
