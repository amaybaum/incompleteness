"""Independent integer recheck. Run with python3 -IB challenge.py and NumPy."""
from itertools import product
import numpy as np


def words(n):
    return np.array(list(product((0, 1), repeat=3*n)), dtype=np.int16).reshape(-1, n, 3)


def flat(batch, width=4, length=128):
    return np.full((batch, width, width, length), 3, dtype=np.int16)


def free(a, b):
    # The batch axis is separate. All three spatial axes are periodic.
    p = np.pad(b, ((0, 0), (1, 1), (1, 1), (1, 1)), mode="wrap")
    s = p[:, 2:, 1:-1, 1:-1] + p[:, :-2, 1:-1, 1:-1]
    s += p[:, 1:-1, 2:, 1:-1] + p[:, 1:-1, :-2, 1:-1]
    s += p[:, 1:-1, 1:-1, 2:] + p[:, 1:-1, 1:-1, :-2]
    return ((1+s)//3 - a) % 8


def prior():
    tape = words(3)
    trials = np.arange(len(tape))
    for reserve in (0, 1):
        a, b = flat(len(tape), 8, 8), flat(len(tape), 8, 8)
        a[:, 0, 1, 0] -= reserve
        b[:, 0, 1, 0] += 1
        counts = []
        for t in range(-1, 13):
            k, dt = divmod(t+1, 5)
            x, y, q = tape[:, k, :].T
            if dt == 0:
                b[:, 1, 0, 0] -= x
                b[:, -1, 0, 0] -= y
            if dt == 2:
                b[trials, 1-2*q, 0, 0] += 4
            b %= 8
            if dt == 3:
                hit = b[:, 0, 0, 0] == 4-2*np.where(q, y, x)
                counts.append([int(hit[q == j].sum())//8**(2-k) for j in (0, 1)])
            a, b = b, free(a, b)
        assert counts[0] == [4, 4]
        assert counts[1] == ([32, 32] if reserve else [16, 16])
        if reserve:
            assert counts[2] == [40, 40]
        print("Earlier benchmark, reserve", reserve, "hits by request", counts)


def stripe(c, w, v):
    for j in range(c.shape[1]):
        c[:, -j, j, w] += (-1)**j*v


def probe(a, b, x, y, name):
    # a and b are the actual slices at -1 and 0, before the last command.
    b = b.copy()
    for w, value in zip((-4, -2, 2, 4), (1, -1, 1, -1)):
        if name == "OR":
            stripe(b, w, int(abs(w) == 4))
        elif name == "XOR":
            b[:, 0, 0, w] += (2 if abs(w) == 2 else -3)
        else:
            stripe(b, w, value)
    if name == "flag":
        b[:, 0, 0, 2] -= 2
    if name == "trit":
        b[:, -1, 1, 2] += 2
    if name == "pair":
        b[:, 0, 0, 2] += 1
        b[:, -1, 1, 2] += 3
        b[:, 1, -1, 2] += 3
    b %= 8
    for _ in range(4):
        a, b = b, free(a, b)
    expected = {"OR": 4-(x | y), "XOR": 4-(x ^ y), "flag": 3+((1-x) & y),
                "trit": 5-x-y, "pair": 6-2*x-y}
    assert np.array_equal(b[:, 0, 0, 0], expected[name])


def short(n=3, width=4, length=128, mode="regular"):
    tape = words(n)
    a = flat(len(tape), width, length)
    b = a.copy()
    output, hits = [], []
    for t in range(-4, 48*(n-1)+23):
        c = free(a, b)
        k, dt = divmod(t+4, 48)
        dt -= 4
        x, y, q = tape[:, k, :].T
        if dt == -4:
            for w in (-4, -2, 2, 4):
                stripe(c, w, 1)
            if k == 0 and mode == "loss":
                c[:, 0, 0, -4] -= 1
        if dt == -3:
            stripe(c, -3, 1-x)
            stripe(c, 3, 1-y)
        if dt == 0:
            if k == 2 and mode == "regular":
                for name in ("OR", "XOR", "flag", "trit", "pair"):
                    probe(b[::2], c[::2], x[::2], y[::2], name)
            for w, v in zip((-4, -2, 2, 4), (1, -1, 1, -1)):
                stripe(c, w, (1-2*q)*v)
        if mode == "pulse" and t == 1:
            c[:, 0, 0, 2] += 4
        c %= 8
        output.append(c[:, 0, 0, 0].copy())
        if dt == 4:
            hits.append(int((output[-1] == 4-np.where(q, y, x)).sum()))
        if mode == "regular":
            if dt in (4, 8):
                for h in range(k+1):
                    u, v, r = tape[:, k-h, :].T
                    if dt == 4:
                        assert np.array_equal(c[:, 0, 0, 16*h+4], np.where(r, 3, 2-v))
                        ix = np.arange(len(tape))
                        for off, digit in ((0, np.where(r, v, u)), (6, np.where(r, u, v))):
                            assert np.array_equal(c[ix, 0, 0, (16*h+off)*(1-2*r)], 4-digit)
                    else:
                        assert np.array_equal(c[:, 0, 0, 16*h+6], 5-2*r)
            if dt in (42, 43):
                assert np.all(c[:, :, :, np.arange(-7, 8)] == 3)
            if dt in (4, 22):
                assert np.array_equal(c[q == 0, 0, 0, 6], 4-(y if dt == 4 else x)[q == 0])
        a, b = b, c
    if mode == "regular":
        # Hold all questions and selected values fixed, change arbitrary unasked bits.
        seen = {}
        for w, trace in zip(tape, zip(*output)):
            key = tuple((d[2], d[d[2]]) for d in w)
            assert trace == seen.setdefault(key, trace)
        assert len(seen) == 4**n and hits == [8**n]*n
        print("Short", len(tape), "triples of launches, 5 final probes x 256 cases")
        print("Origin traces agree within", len(seen), "fixed question and answer classes")
    else:
        print("Short", width, length, mode, hits)
    return hits


def train(mode, damaged=False):
    tape = words(2)
    m = len(tape)
    a, b = flat(m, 4, 256), flat(m, 4, 256)
    centers = (-3, -9)
    # Preload at -39 and -38 by translating the elementary 0 and 1 profiles
    # left by 13 sites and negating. Neither slice uses the question bits.
    for k, lane in product(range(2), repeat=2):
        mid = centers[lane] - 13 - 24*k
        d = tape[:, k, lane]
        stripe(a, mid-1, -d)
        stripe(a, mid+1, 2-d)
        stripe(b, mid, -1-d)
        stripe(b, mid+2, 1-d)
    if damaged:
        assert np.all(b[:, 0, 0, -3] == 3)
        b[:, 0, 0, -3] = 1
    sensed = mode in ("sense", "blind", "guard")
    history = {w: [np.zeros((m, 4), bool)]*36 for w in centers}
    cursor = {w: np.zeros((m, 4), int) for w in centers}
    files = np.column_stack([tape[:, :, 2], np.ones(m, dtype=int)])
    col = np.arange(4)
    sign = 1-2*(col % 2)
    hits, out = [], []
    for t in range(-37, 117):
        c = free(a, b)
        k, dt = divmod(t, 72)
        if sensed:
            for w in centers:
                mark = (b[:, -col, col, w]-3)*sign == -2
                past = history[w]
                ready = mark & (~past[-18] if w == -3 else past[-18] & ~past[-36])
                if mode == "guard" and t % 2:
                    ready = np.zeros_like(mark)
                if mode == "blind":
                    ready = mark
                if mode == "sense" and not damaged:
                    assert np.all(ready == (t in (0, 72)))
                past.pop(0)
                past.append(mark)
                q = files[np.arange(m)[:, None], np.minimum(cursor[w], 2)]
                for r in (-1, 1):
                    c[:, -col, col, w+r] += 2*r*sign*(ready & (q == 0))
                cursor[w] += ready
            for w, r in product((-6, -12), (-1, 1)):
                check = (b[:, -col, col, w]-3)*sign == 2
                was = (a[:, -col, col, w+r]-3)*sign > 0
                fire = check & (was == (r > 0))
                if mode == "sense" and not damaged:
                    assert np.all(fire == ((dt == 9) & (tape[:, k, 2, None] == 0)))
                c[:, -col, col, w+r] += 2*r*sign*fire
        elif t >= 0 and (dt == 0 or dt == mode):
            for w, r in product(centers, (-1, 1)):
                stripe(c, w+r-(3 if dt else 0), 2*r*(1-tape[:, k, 2]))
        c %= 8
        if t >= 0:
            x, y, q = tape[:, k, :].T
            if dt == 22:
                out.append(c[:, 0, 0, 0].copy())
                hits.append(int((out[-1] == 4-np.where(q, y, x)).sum()))
            if mode in (9, "sense") and not damaged:
                target = {4: 3+q*(1-x), 8: 3+2*q, 22: 4-np.where(q, y, x),
                          40: 3+(1-q)*(1-y), 44: 5-2*q}
                if dt in target:
                    assert np.array_equal(c[:, 0, 0, 0], target[dt])
                if t in (94, 98):
                    u, v, r = tape[:, 0, :].T
                    if t == 94:
                        assert np.array_equal(c[:, 0, 0, 24], 4-np.where(r, v, u))
                        assert np.array_equal(c[np.arange(m), 0, 0, 18+12*r], 4-np.where(r, u, v))
                    else:
                        assert np.array_equal(c[:, 0, 0, 30], 3+2*r)
        a, b = b, c
    print("Train", mode, "disturbed" if damaged else "intact", hits,
          "first 000,000 digits", list(map(int, np.array(out)[:, 0])))
    return hits, np.array(out), np.stack([a, b])


if __name__ == "__main__":
    prior()
    short()
    assert short(2, 4, 24, "wrap") == [64, 56]
    assert short(2, 4, 128, "loss") == [64, 2]
    assert short(2, 4, 128, "pulse") == [64, 64]
    assert short(2, 5, 256, "odd") == [32, 10]
    base = train(9)
    controlled = train("sense")
    assert np.array_equal(base[2], controlled[2])
    assert train("blind")[0] == [40, 33]
    assert np.array_equal(train(10)[1], train(None)[1])
    assert np.array_equal(base[1], train(9, True)[1])
    assert train("sense", True)[0] == [32, 34]
    assert np.array_equal(base[1], train("guard", True)[1])
