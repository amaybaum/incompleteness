"""Exact finite controls. Parallel assignment bits share a sparse cubic grid.

Only T in 4, 8, 16 and the listed pulse families are simulated. Unlisted
sites on Z^3 and the entire previous slice start at zero. No periodic
aliases enter. The output bound uses a separate finite table enumeration.
"""
from itertools import product


def variables(n):
    count = 1 << n
    masks = [sum(1 << j for j in range(count) if (j >> i) & 1)
             for i in range(n)]
    return (1 << count) - 1, masks


def scatter(previous, current):
    """Return the next slice in one field, with current optionally transformed."""
    new = previous.copy()
    for (x, y, z), value in current.items():
        if value:
            for site in ((x + 1, y, z), (x - 1, y, z), (x, y + 1, z),
                         (x, y - 1, z), (x, y, z + 1), (x, y, z - 1)):
                new[site] = new.get(site, 0) ^ value
    return {site: value for site, value in new.items() if value}


def scalar(T):
    all_rows, (X, Y, address, enable, flip_x, flip_y, side) = variables(7)
    cases = [(0, X, enable & (all_rows ^ address), flip_x),
             (4 * T, Y, enable & address, flip_y)]
    p, c = {}, {}
    for s, bit, marker, flip in cases:
        c[0, s, 0] = bit
        c[1, s, 0] = c[-3, s, 0] = all_rows
        c[T, s, 1 - T] = marker
        c[T, s, -T] = flip
        c[T, s - 1, 1 - T] = c[T, s + 1, 1 - T] = side

    for t in range(2 * T + 1):
        def pair(x, y, z):
            return p.get((x, y, z), 0), c.get((x, y, z), 0)

        for s, bit, marker, flip in cases:
            if 1 <= t < T:
                assert pair(t, s, 0) == (all_rows, bit)
            if t == T - 1:
                assert pair(T, s - 1, 0) == pair(T, s + 1, 0) == (0, side)
            if t == T:
                assert pair(T, s, 0) == (all_rows ^ marker, bit ^ flip)
            if T < t < 2 * T:
                assert pair(T, s, t - T) == (marker, bit ^ flip)
            if t == 2 * T:
                assert pair(T, s, T) == (all_rows ^ marker, flip)
            if t == 1:
                assert pair(0, s, 0) == (bit, all_rows)
            if t % 2 == 0 and 4 <= t < 2 * T:
                assert pair(0, s, 0) == (0, bit)
            if t >= 1:
                assert pair(0, s, t) == (0, bit)
        if t < 2 * T:
            p, c = c, scatter(p, c)

    print(f"scalar T={T} | 128 assignments, checked to tick {2*T}")


def nonlinear(T):
    all_rows, (X, Y, R, E, V, U, W, H, J, S, M) = variables(11)
    src, arm = (0, 0, 0), (T, 0, -T)
    c = [{src: X, (1, 0, 0): H, (-3, 0, 0): J, arm: U},
         {src: Y, arm: W}, {src: V}, {arm: E}, {arm: R}, {}, {}, {}, {},
         {src: S}, {arm: M}]
    p = [{} for _ in c]
    chosen = ((X ^ U) & (all_rows ^ R)) ^ ((Y ^ W) & R)
    open_write = all_rows ^ S
    payload = tuple(z & open_write for z in (X, Y, V))
    live = E & V & open_write & (all_rows ^ M)
    rails = (live & (all_rows ^ chosen), live & chosen)

    for t in range(T + 3):
        def word(fields, site):
            return tuple(field.get(site, 0) for field in fields)

        front = (t, 0, 0)
        if 1 <= t < T:
            assert word(c, front)[:3] == payload
        if t == T:
            assert word(c, front)[:5] == (payload[0] ^ U, payload[1] ^ W,
                                           payload[2], E, R)
        if t == 1:
            assert word(c, src)[0] == H
        if t % 2 == 0 and t >= 4:
            assert word(c, src) == (X, Y, V) + (0,) * 6 + (S, 0)
            assert tuple(z & open_write for z in word(p, src)) == (
                (H ^ J) & open_write,) + (0,) * 10
        if t >= 1:
            assert word(c, (0, 0, t))[:3] == payload
        if 1 <= t <= T + 2:
            # Nominal and substitution arms with open launch.
            diff = (X, Y, V) if t < T else (X ^ U, Y ^ W, V)
            got = word(c, front)
            for z, desired in zip(got[:3], diff):
                assert not ((z ^ desired) & open_write)
        if t <= T:
            assert not any(c[5:9])
        if t <= T + 1:
            assert not any(c[7:9])
        if t == T + 1:
            assert word(c, front)[5:7] == rails
        if t == T + 2:
            assert word(c, front)[7:9] == rails
            assert word(p, (T + 1, 0, 0))[5:7] == rails
            break

        x, y, v, e, r, a0, a1, _, _, block, mute = c
        f0, f1 = {}, {}
        for site in v.keys() & e.keys():
            gate = v[site] & e[site] & (all_rows ^ mute.get(site, 0))
            bit = x.get(site, 0)
            bit ^= r.get(site, 0) & (bit ^ y.get(site, 0))
            f1[site] = gate & bit
            f0[site] = gate ^ f1[site]
        signals = [{site: val & (all_rows ^ block.get(site, 0))
                    for site, val in ch.items()} for ch in (x, y, v)]
        fields = signals + [e, r, f0, f1, a0, a1, {}, mute]
        p, c = c, [scatter(a, b) for a, b in zip(p, fields)]

    print(f"nonlinear T={T} | 2048 assignments, checked to tick {T+2}")


def terminal():
    best = {}
    for offset, a, b, d, f in product(range(4), range(4), range(4),
                                     range(4), range(16)):
        hits = 0
        for x, y, r in product(range(2), repeat=3):
            word = offset ^ (x * a) ^ (y * b) ^ (r * d)
            hits += ((f >> word) & 1) == (y if r else x)
        assert hits <= 6
        rank = len({0, a, b, a ^ b})
        best[rank] = max(hits, best.get(rank, 0))
    assert best == {1: 4, 2: 6, 4: 6}
    print("one phase pair | 256 affine maps times 16 fixed binary tables")
    print("best hits out of 8 by number of source images", best)

    packed_best = 0
    for source in product(range(4), repeat=4):
        for d, f in product(range(4), range(16)):
            hits = 0
            for x, y, r in product(range(2), repeat=3):
                word = source[2*x+y] ^ (d * r)
                hits += ((f >> word) & 1) == (y if r else x)
            packed_best = max(hits, packed_best)
    assert packed_best == 7
    print("arbitrary packing | 256 maps times 4 shifts times 16 tables")
    print("best hits out of 8 with arbitrary packing", packed_best)


for delay in (4, 8, 16):
    scalar(delay)
    nonlinear(delay)
terminal()
