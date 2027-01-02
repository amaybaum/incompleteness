"""Reading exported bits without disturbing the primary stream."""
from itertools import product
import json
import numpy as np

T = 1628
COPY = np.arange(432, 473, 8)
F = np.array([1, 0, -2, 0, 2, 0, -1], dtype=np.int16)


def check(test):
    if not np.all(test):
        raise ArithmeticError("export check")


def clock(t):
    return (1, 0, -1, 0)[t % 4]


def pulse(z, t, c):
    k = 3*z - t + c - 2
    return (2*(t % 2)-1)*F[k % 7]*(k >= 0)*(k <= 6)


def step(a, b):
    # Zero exterior. The two boundary cells must stay zero.
    new = -a
    new[:, 1:-1] += (b[:, :-2]+b[:, 2:]+1)//3
    if new[:, 0].any() or new[:, -1].any() or abs(new).max() > 3:
        raise ArithmeticError("invalid lift")
    return b, new


def scatter():
    z = np.arange(-50, 51)
    a, b = [(pulse(z, t, 2)+clock(t)*(z == 0))[None, :].astype(np.int16)
            for t in (-50, -49)]
    exceptional = {-11: {-1: 1}, -10: {-2: 1, 0: -1},
                   -9: {-3: 1, -1: -1}, -8: {-4: 1, -2: -1}, -7: {-3: -1}}
    for t in range(-48, 49):
        a, b = step(a, b)
        delta = b[0]-pulse(z, t, 2)
        if t in exceptional:
            check(delta == sum(v*(z == x) for x, v in exceptional[t].items()))
        else:
            check(delta == clock(t)*(z == (0 if t <= -12 else -4)))
    return exceptional


def train():
    # Compare the two alternating streams with and without eight readers.
    # A fifth lane has only one reader, deliberately misaligned by two cells.
    z = np.arange(-3456, 3456)
    words = np.array([[310, 514]*3, [514, 310]*3]*2 + [[310, 514]*3])
    centers = np.r_[COPY, 712, 984]
    initial = np.r_[COPY-4, 708, 976]
    # Compare every cell outside the possible clock corrections on every tick.
    protected = ~np.any((z[:, None] >= initial) & (z[:, None] <= centers), axis=1)
    mutable = np.flatnonzero(~protected)
    mask = abs(z) <= 90

    def base(t):
        return clock(t)*(abs(z) == 72) + pulse(z, t, 0)

    def start(t):
        v = base(t) + sum(pulse(z, t, j*T+lag[:, None])+pulse(-z, t, j*T+310)
                          for j, lag in enumerate(words.T))
        v[2:4] += clock(t)*np.isin(z, initial)
        v[4] += clock(t)*(z == 438)
        return v.astype(np.int16)

    def at(v, loc):
        return v[:, loc+3456]

    a, b = start(-1), start(0)
    samples = []
    for t in range(1, 2*T+3*812+400+1):
        a, b = step(a, b)
        diff = b[:2]-b[2:4]
        diff[:, mutable] = 0
        check(not diff.any())
        j, phase = divmod(t, T)
        if phase == 660:
            check(at(b, 72)[:4] == (words[:4, j] == 310))
            if j < 2:
                samples.append(int(at(b, 72)[4])+3)
        if phase == 0:
            for v, tt in [(a, -1), (b, 0)]:
                check(v[:4, mask] == base(tt)[mask])
                if j == 1:
                    check(v[4, mask] == base(tt)[mask])
        if phase == 36 and j:
            # One tick after this test both inputs at 438 and 440
            # jointly control the response at the intervening site.
            check(at(b, 438)[2:4] == (words[:2, j-1] == 310))
            check(at(b, 440)[2:4] == 1)
            check(at(a, 439)[2:4] == 0)
        if phase == 37 and j:
            check(at(b, 439)[2:4] == (words[:2, j-1] == 310))
            check(at(b, 439)[:2] == 0)
        if phase == 152 and j:
            check(at(b, COPY-4)[2:4] == (words[:2, j-1:j] == 310))
            check(at(b, COPY)[2:4] == (words[:2, j-1:j] == 514))
            check(at(b, COPY-4)[:2] == 0)
        for m, region in [(1, COPY), (2, np.array([712])), (3, np.array([984]))]:
            idx, dt = divmod(t-812*m, T)
            if idx >= 0 and dt == 968:
                check(at(b, region-4)[2:4] == (words[:2, idx:idx+1] == 310))
            if idx >= 0 and dt in (399, 400):
                near = (z >= region[0]-8) & (z <= region[-1]+4)
                check(b[2:4, near] == clock(t)*np.isin(z[near], region))
    check(samples == [4, 4])
    return dict(initial_clocks=initial.tolist(), compared_ticks=t,
                primary_misaligned=samples, primary_correct=[4, 3])


def finite():
    z = np.arange(-1600, 1600)
    words = np.array(list(product([310, 514], repeat=2)))

    def init(t):
        wall = (abs(z) == 72) | np.isin(z, COPY-4)
        u = clock(t)*wall + pulse(z, t, 0)
        for j in range(2):
            u += pulse(-z, t, j*T+310)
        return (u + sum(pulse(z, t, j*T+lag[:, None])
                        for j, lag in enumerate(words.T))).astype(np.int16)

    a, b = [init(t) for t in (-1, 0)]
    for t in range(1, 2*T+153):
        a, b = step(a, b)
        if t in (660, 660+T):
            check(b[:, 1600+72] == (words[:, t//T] == 310))
        if t in (T, 2*T):
            mask = abs(z) <= 90
            for v, tt in [(a, -1), (b, 0)]:
                check(v[:, mask] == (clock(tt)*(abs(z[mask]) == 72)+pulse(z[mask], tt, 0)))
        if t == T+152:
            check(b[:, 1600+COPY-4] == (words[:, :1] == 310))
        if t == 2*T+152:
            check(b[:, 1600+COPY-8] == (words[:, 1:] == 310))
    return len(words)


def raw():
    # One stripe starts with a one, the other with a zero. Two-bit prefix.
    x, y, z = np.ogrid[:4, :4, -960:960]
    k = (x+y) % 4
    eta = (1-2*(y % 2))*(k % 2 == 0)
    first = np.where(k == 0, 310, 514)

    def init(t):
        u = clock(t)*((abs(z) == 72) | (z == 436)) + pulse(z, t, 0)
        u = u + pulse(z, t, first) + pulse(z, t, T+310)
        u = u + pulse(-z, t, 310) + pulse(-z, t, T+310)
        return (3+eta*u).astype(np.int16)

    a, b = init(-1), init(0)
    controls = []
    for t in range(1, 1781):
        total = sum(np.roll(b, j, axis=i) for i in range(3) for j in [-1, 1])
        if t == 1665:
            for w in [438, 440]:
                # One-cell intervention, just for the next neighbour outcome.
                check(b[0, 0, 960+w] == 4)
                controls.append(int(((total[0, 0, 1399] - 1 + 1)//3
                                     - a[0, 0, 1399]) % 8))
        a, b = b, ((total+1)//3-a) % 8
        check(b[:, :, [0, -1]] == 3)
        if t in (660, 1665, 1780):
            j = {660: 72, 1665: 439, 1780: 436}[t] + 960
            check(b[:, :, j:j+1] == 3 + eta*(k == 0))
        if t in (T-1, T):
            check(b[:, :, 870:1051] == init(t-T)[:, :, 870:1051])
    check(controls == [3, 3])
    return dict(grid=list(b.shape), remove_one_input=controls, intact=4)


def run():
    return dict(correction=scatter(), repeated=train(), finite_words=finite(), raw=raw())


if __name__ == "__main__":
    print(json.dumps(run(), sort_keys=True))
