"""Finite controls for the common-switch test. Pure Python, no file operations."""

from functools import lru_cache
from math import comb


def masks(n):
    return (1 << (1 << n)) - 1, [
        sum(1 << j for j in range(1 << n) if (j >> i) & 1) for i in range(n)
    ]


def adjacent(x, y, z):
    return ((x + 1, y, z), (x - 1, y, z), (x, y + 1, z),
            (x, y - 1, z), (x, y, z + 1), (x, y, z - 1))


def forward(past, now):
    result = past.copy()
    for site, word in now.items():
        for dest in adjacent(*site):
            result[dest] = result.get(dest, 0) ^ word
    return {a: b for a, b in result.items() if b}


def display(T):
    """All truths, requests and programme settings in the C=4 installation."""
    one, (X, Y, R, *pad) = masks(11)
    L = T + 6
    past, now = {}, {(0, 4, 4): R}
    lanes = [(0, -1, X), (8, 1, Y)]
    rays = []
    for i, (s, direction, d) in enumerate(lanes):
        now[0, s, 0] = d
        now[0, s, -1] = now[0, s, -3] = one
        constants = [one * (j % 2) ^ (one if i and j >= 2 else 0)
                     ^ pad[4 * i + j] for j in range(4)]
        for j in range(4):
            z = 2 * j
            x = L - z
            now[x, s, -x] = constants[j] ^ (constants + [0])[j + 1]
            expected = d ^ constants[j] ^ (R if j >= 2 else 0)
            rays.append(((x, s, z), (x, s + direction, z), expected))

    for t in range(L + 2):
        for s, direction, d in lanes:
            if t == 1:
                assert now.get((0, s, 0), 0) == one
                assert now.get((0, s, -1), 0) == d
            if t == 4:
                assert past.get((0, s, 0), 0) == 0
                assert now.get((0, s, 0), 0) == d
            if t >= 1:
                assert now.get((-t, s, 0), 0) == d
                assert now.get((0, s + direction * t, 0), 0) == d
            if t == 3:
                for u in range(2):
                    for z in range(4 - u):
                        point = (t - z - u, s + direction * u, z)
                        parity = comb(t, z) * comb(t - z, u) % 2
                        assert now.get(point, 0) == parity * d
        for act, probe, expected in rays:
            if t < L:
                assert not now.get(act, 0)
            if t <= L:
                assert not now.get(probe, 0)
            if t == L:
                assert now.get(act, 0) == expected
                assert all(not now.get(n, 0) for n in adjacent(*probe) if n != act)
            if t == L + 1:
                assert now.get(probe, 0) == expected == past.get(act, 0)
        if t <= L:
            past, now = now, forward(past, now)

    # The eight unmodified cases have four one-hot votes each.
    for j in range(8):
        wanted = (Y if j & 4 else X) >> j & 1
        lamps = [(now.get(b, 0) >> j) & 1 for a, b, exp in rays]
        assert all(lamps[k] + lamps[k + 1] == 1 for k in range(0, 8, 2))
        assert sum(v == wanted for v in lamps[::2]) == 3
    print(f"four acts | T={T} | 2048 launches to tick {L+1} | 3 of 4 on every live input")


def affine_ports(T):
    """Eight predeclared positions, both orientations of each complementary pair."""
    L = T + 6
    one, variables = masks(3)
    sources = [(0, 0, 0), (0, 8, 0), (0, 4, 8)]
    positions = [(L + 1, 0, 0), (L, 0, 0), (L, 8, 0), (L - 4, 4, 0),
                 (L, 4, 8), (T, 0, 6), (T, 8, 6), (T, 4, 2)]
    for mask, (x, y, z) in enumerate(positions):
        linear = 0
        for i in range(3):
            if (mask >> i) & 1:
                linear ^= variables[i]
        for bias in (0, 1):
            past = {}
            now = dict(zip(sources, variables))
            now[((2 * bias - 1) * x, y, z + L)] = one
            for tick in range(L + 2):
                for side, expected in [(1, linear ^ (bias * one)),
                                       (-1, linear ^ ((1 - bias) * one))]:
                    act = (side * x, y, z)
                    probe = (side * (x + 1), y, z)
                    if tick <= L:
                        assert now.get(act, 0) == (expected if tick == L else 0)
                        assert not now.get(probe, 0)
                    else:
                        assert now.get(probe, 0) == expected
                if tick <= L:
                    past, now = now, forward(past, now)
    print(f"affine actions | T={T} | all 16 tables times 8 inputs, with relay")


def scaled_rays():
    """Check the leading coefficients before relying on spatial replication."""
    def first(site, end, t):
        a, b, c = [abs(i - j) for i, j in zip(site, end)]
        assert a + b + c >= t
        return int(a + b + c == t and (a & b) == (b & c) == (a & c) == 0)

    for C in (4, 8, 16, 32):
        for scale in (1, 2, 4):
            L = 4*C - 2
            for j in range(C):
                z = 2*j*scale
                x = scale*L - z
                for delay in range(2*scale):
                    end = (x, -delay, z)
                    t = scale*L + delay
                    assert first((0, 0, 0), end, t) == 1
                    assert first((0, C*scale, C*scale), end, t) == int(2*j >= C)
                    for k in range(C):
                        p = scale * (L - 2*k)
                        assert first((p, 0, -p), end, t) == int(k >= j)
    print("leading path parities | C=4,8,16,32 | scales 1,2,4 | one lane")


def masks_of_effects():
    """One rectangle of two data values and two commands. Bit order 00,01,10,11."""
    even = [i for i in range(16) if bin(i).count("1") % 2 == 0]
    reachable = {0}
    for raw in even:
        reachable.update({old | raw for old in reachable})
    assert len(reachable) == 12
    for desired in range(16):
        possible = set()
        for a in reachable:
            for b in reachable:
                # Either both rails or neither rail active is a failure.
                possible.add(((a & ~desired) | (b & desired)) & (a ^ b))
        assert (15 in possible) == (desired in even)
        if desired in even:
            continue
        assert max(bin(i).count("1") for i in possible) == 3
    print("all 16 targets | 12 possible unions per group | perfection exactly for even parity")


def silence():
    silent = {255}
    x, y, r = masks(3)[1]
    desired = (x & ~r) | (y & r)
    for coeff in range(16):
        event = 0
        for i, v in enumerate((x, y, r, 255)):
            if (coeff >> i) & 1:
                event ^= v
        silent.update({s & ~event for s in silent})
    assert {bin(s).count("1") for s in silent} == {0, 1, 2, 4, 8}
    assert min(bin(s ^ desired).count("1") for s in silent) == 2
    assert min(bin(s ^ (255 ^ desired)).count("1") for s in silent) == 2
    print(f"all {len(silent)} affine silence sets | minimum 2 misses for either polarity")


def quotas():
    """For every N through 16 balance the four physical vote types."""
    for n in range(1, 17):
        worst = n
        for row in range(8):
            x, y, r = [row >> i & 1 for i in range(3)]
            votes = [x, x ^ r, y, 1 ^ y ^ r]
            hits = sum(votes[j % 4] == (y if r else x) for j in range(n))
            worst = min(worst, hits)
        assert worst == (3 * n) // 4
    print("balanced vote counts | N=1..16 | worst hits equal floor(3N/4)")


def nonlinear_recheck(T):
    """Independent backward cone evaluation of the earlier vector law."""
    _, (X, Y, R, U, W, V, E, S, M, H, J) = masks(11)
    O, Q = (0, 0, 0), (T, 0, -T)
    start = {O: (X, Y, V, 0, 0, 0, 0, 0, 0, S, 0),
             (1, 0, 0): (H,) + (0,) * 10,
             (-3, 0, 0): (J,) + (0,) * 10,
             Q: (U, W, 0, E, R, 0, 0, 0, 0, 0, M)}
    blank = (0,) * 11

    @lru_cache(None)
    def field(n, site):
        if n == -1:
            return blank
        if n == 0:
            return start.get(site, blank)
        next_word = list(field(n - 2, site))
        for point in adjacent(*site):
            x, y, v, e, r, a, b, _, _, s, m = field(n - 1, point)
            gate = e & v & ~m
            out = (x & ~r) | (y & r)
            for i, effect in enumerate((x & ~s, y & ~s, v & ~s, e, r, gate & ~out,
                                        gate & out, a, b, 0, m)):
                next_word[i] ^= effect
        return tuple(next_word)

    A, B = (T + 1, 0, 0), (T + 2, 0, 0)
    live = E & V & ~S & ~M
    chosen = ((X ^ U) & ~R) | ((Y ^ W) & R)
    rails = (live & ~chosen, live & chosen)
    assert field(T - 1, (T - 1, 0, 0))[:3] == (X & ~S, Y & ~S, V & ~S)
    assert field(T, (T, 0, 0)) == ((X & ~S) ^ U, (Y & ~S) ^ W, V & ~S,
                                    E, R, 0, 0, 0, 0, 0, M)
    assert all(field(T, a) == blank for a in adjacent(*A) if a != (T, 0, 0))
    assert field(T - 1, A) == blank
    assert field(T + 1, A)[5:7] == rails
    assert all(field(T + 1, a)[5:7] == (0, 0) for a in adjacent(*B) if a != A)
    assert field(T, B)[7:9] == (0, 0)
    assert field(T + 2, B)[7:9] == rails
    assert field(T + 2, (0, 0, T + 2))[:3] == (X & ~S, Y & ~S, V & ~S)
    assert field(T + 2, O) == start[O]
    assert field(T + 1, O) == (H ^ J,) + (0,) * 10
    assert all(field(n, A)[5:7] == (0, 0) for n in range(T + 1))
    assert all(field(n, B)[7:9] == (0, 0) for n in range(T + 2))
    field.cache_clear()
    print(f"backward vector cones | T={T} | 2048 launches | actuator, copy, audit and return")


if __name__ == "__main__":
    masks_of_effects()
    silence()
    quotas()
    affine_ports(8)
    scaled_rays()
    for size in (8, 16):
        display(size)
    for size in (4, 8):
        nonlinear_recheck(size)
