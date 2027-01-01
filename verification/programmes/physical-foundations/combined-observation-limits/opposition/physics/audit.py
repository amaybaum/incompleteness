"""Finite independent opposition checks. Python standard library. No file access."""

from itertools import product
from functools import reduce
from operator import xor


def parity(items):
    return reduce(xor, items, 0)


def packets():
    def collide(s, r):
        return s ^ r ^ (3, 2, 0, 1)[r], r ^ s

    pairs = list(product(range(4), repeat=2))
    assert len({collide(s, r) for s, r in pairs}) == 16
    dummy = 0
    for s, r in pairs:
        left, receipt = collide(s, r)
        assert left != s and receipt ^ r == s
        assert collide(left, r)[0] == s
        dummy += collide(left, 0)[0] == s
    assert dummy == 8
    print("Packets    16 starts restored. Ungated zero filler also restores 8 of 16.")


def step(q, p):
    n = len(q)
    return [q[i - 1] ^ p[i] ^ q[(i + 1) % n] for i in range(n)], q


def rings():
    for x, y, u, v in product(range(2), repeat=4):
        state = ([x, 0, v], [y, u, 0])
        z = [state]
        for _ in range(6):
            z.append(step(*z[-1]))
        assert z[1][0][2] == z[2][1][2] == x
        assert z[4][0][1] == z[5][1][1] == z[2][0][2] ^ z[2][1][1] == y
        assert z[-1] == state
    cases = {}
    for x, y, *h in product(range(2), repeat=7):
        state = ([x] + [0] * 5, [y] + h)
        q, p = state
        for t in range(6):
            cases.setdefault((t, x, tuple(q[1:])), [0, 0])[y] += 1
            if t == 3:
                assert q[1] ^ q[3] == x and q[2] ^ p[3] == y
            q, p = step(q, p)
        assert (q, p) == state
    assert all(a == b for a, b in cases.values())
    print("Rings      3 sites restoration and relay. 6 sites Y fair in every offsite current class.")

    # Bit masks name independent coefficient directions, including the two truths.
    counts = [0, 0]
    for ready in product(range(2), repeat=6):
        q = [1] + [o << i for i, o in enumerate(ready, 2)]
        p = [2] + [(1 - o) << i for i, o in enumerate(ready, 2)]
        q, p = step(*step(q, p))
        available = [{q[i], p[i], q[i] ^ p[i]} for i in (1, -1)]
        for j in (0, 1):
            counts[j] += all(1 << j in a for a in available)
            assert not (1 << j in available[0] and 2 >> j in available[1])
    assert counts == [4, 1]
    print("Ring 7     64 layouts at tick 2. Both ports X in 4, both Y in 1, crossed in 0.")

    # After the commitment, forcibly replace every later source transmission.
    for x, y, *h in product(range(2), repeat=10):
        q, p = [x] + [0] * 6, [y] + h[:6]
        for _ in range(3):
            q, p = step(q, p)
        q[0] = h[6]
        q, p = step(q, p)
        for s in (1, -1):
            assert q[2*s] ^ q[3*s] ^ p[2*s] ^ p[3*s] == x
            assert q[-3*s] ^ p[3*s] == y
        q[0] = h[7]
        q, p = step(q, p)
        for s in (1, -1):
            assert p[2*s] ^ q[3*s] == y
    print("Time test  1024 starts with substitutions. Both ports X at 4, both Y at 5.")


def neighbors(site):
    x, y, z = site
    for d in (-1, 1):
        yield x + d, y, z
        yield x, y + d, z
        yield x, y, z + d


def cubic():
    # The two-tick cones lie inside a 9-cube. Unknown slots have distinct basis bits.
    center = (0, 0, 0)
    ends = [(1, 0, 0), (-1, 0, 0)]
    cells = list(product(range(-4, 5), repeat=3))
    for want in (1, 2):
        q, p = {center: 1}, {center: 2}
        free_q = set(ends) if want == 1 else {
            j for i in ends for j in neighbors(i) if j != center}
        for k, i in enumerate(cells, 2):
            if i != center:
                (q if i in free_q else p)[i] = 1 << k
        for _ in range(2):
            q, p = {i: p.get(i, 0) ^ parity(q.get(j, 0) for j in neighbors(i))
                    for i in cells}, q
        for i in ends:
            assert (p if want == 1 else q).get(i, 0) == want
    # A genuinely pooled address obtains both under a third layout.
    i = ends[0]
    q = {center: 1, i: 4}
    p = {j: 1 << k for k, j in enumerate(cells, 3) if j != i}
    p[center] = 2
    for _ in range(2):
        q, p = {a: p.get(a, 0) ^ parity(q.get(j, 0) for j in neighbors(a))
                for a in cells}, q
    assert p[i] == 1
    assert q[i] ^ parity(p[j] for j in neighbors(i) if j != center) == 2
    print("Cubic      Two independent layouts work on both axial ports. A pooled layout reads XY.")


def actions():
    # Exhaust all subsets of successful trials. A separate contrast is allowed per win.
    rows = list(product(range(2), repeat=3))
    want = sum((y if r else x) << i for i, (x, y, r) in enumerate(rows))
    raw = {sum((b ^ a*x ^ c*y ^ d*r) << i for i, (x, y, r) in enumerate(rows))
           for a, c, d, b in product(range(2), repeat=4)}
    broad = {sum((((h >> (2*x + y)) & 1) ^ d*r) << i for i, (x, y, r) in enumerate(rows))
             for h in range(16) for d in range(2)}

    def eligible(tests, desired, wins):
        for side in (desired, 255 ^ desired):
            opposite = wins & ~side
            marked = 0
            for test in tests:
                if not test & opposite:
                    marked |= test
            if (wins & side) & ~marked:
                return False
        return True

    for tests in (raw, broad):
        assert {f for f in range(256) if eligible(tests, f, 255)} == tests
        assert max(w.bit_count() for w in range(256) if eligible(tests, want, w)) == 6
    quiet = {255}
    for a in raw:
        quiet |= {b & a for b in quiet}
    assert len(quiet) == 52
    assert min((w ^ f).bit_count() for f in (want, 255 ^ want) for w in quiet) == 2
    print("Effects    Perfect tables 16 affine and 32 separated. Mux at most 6 of 8 in each.")
    print("Silence    52 possible raw affine silence masks. Two misses necessary and sufficient.")


def make_kernel(limit):
    # Every scalar test below uses one impulse evolved independently of the layouts.
    origin = (0, 0, 0)
    layers = [{origin}]
    previous = set()
    for _ in range(limit):
        level = previous.copy()
        for site in layers[-1]:
            level.symmetric_difference_update(neighbors(site))
        previous = layers[-1]
        layers.append(level)

    def field(inputs, tick, point):
        if tick < 0:
            return 0
        return parity(w for (a, b, c), w in inputs.items()
                      if (point[0]-a, point[1]-b, point[2]-c) in layers[tick])

    return field


def lanes(field):
    for t in (4, 8, 16):
        # Independent coefficients for datum, both meters, marker, flip and side input.
        data = {(0, 0, 0): 1, (1, 0, 0): 2, (-3, 0, 0): 4, (t, 0, 1-t): 8,
                (t, 0, -t): 16, (t, 1, 1-t): 32, (t, -1, 1-t): 32}
        for i in range(t+1):
            port = t, 0, i
            assert field(data, t+i, port) == 16 | int(i != t)
            assert field(data, t+i-1, port) == 8 | (2 if i in (0, t) else 0)
        for i in range(1, 2*t+1):
            assert field(data, i, (0, 0, i)) == 1
            if i >= 4 and i < 2*t and i % 2 == 0:
                assert field(data, i, (0, 0, 0)) == 1
                assert field(data, i-1, (0, 0, 0)) == 6
    print("Scalar     Marker, substitution, independent meters and audit on T = 4, 8, 16.")


def ports(field):
    for t in (8, 16, 32):
        l = t + 6
        sites = [(l+1, 0, 0), (l, 0, 0), (l, 8, 0), (l-4, 4, 0),
                 (l, 4, 8), (t, 0, 6), (t, 8, 6), (t, 4, 2)]
        for bits, (x, y, z) in enumerate(sites):
            for side in (-1, 1):
                data = {(0, 0, 0): 1, (0, 8, 0): 2, (0, 4, 8): 4,
                        (side*x, y, z+l): 8}
                for sign in (-1, 1):
                    act = sign*x, y, z
                    relay = sign*(x+1), y, z
                    expected = bits | (8 if sign == side else 0)
                    assert all(not field(data, i, act) for i in range(l))
                    assert all(not field(data, i, relay) for i in range(l+1))
                    assert field(data, l, act) == field(data, l+1, relay) == expected
                    assert all(not field(data, l, j) for j in neighbors(relay) if j != act)
                for i in range(1, l+2):
                    assert field(data, i, (0, 0, -i)) == 1
                    assert field(data, i, (0, 8, -i)) == 2
    print("Tables     All 16 on T = 8, 16, 32. Both rails, first arrivals, last hops and audit.")


def votes(field):
    for c, t, a in [(4, 8, 1), (4, 8, 2), (8, 16, 1)]:
        time = a*(t+2*c-2)
        loads = {(0, c*a, c*a): 4}
        rails = []
        for lane in (0, 1):
            y = 2*c*a*lane
            loads[0, y, 0] = 1 << lane
            loads[0, y, -1] = loads[0, y, -3] = 8
            for j in range(c):
                x, z = time-2*a*j, 2*a*j
                program = 1 << (4 + lane*c + j)
                loads[x, y, -x] = program
                rails.append(((x, y, z), 2*lane-1, (1 << lane) | (4 if 2*j >= c else 0),
                              program * ((1 << (c-j)) - 1)))
        for (x, y, z), direction, linear, bias in rails:
            assert all(not field(loads, i, (x, y, z)) for i in range(time))
            for dt in range(2*a):
                end = x, y + direction*dt, z
                assert field(loads, time+dt, end) == linear | bias
                assert not field(loads, time+dt-2, end)
                if dt:
                    upstream = x, y + direction*(dt-1), z
                    assert all(not field(loads, time+dt-1, j) for j in neighbors(end)
                               if j != upstream)
        for lane in (0, 1):
            y = 2*c*a*lane
            assert field(loads, 1, (0, y, -1)) == 1 << lane
            assert field(loads, 1, (0, y, 0)) == 8
            assert field(loads, 4, (0, y, 0)) == 1 << lane
            assert not field(loads, 3, (0, y, 0))
            for i in range(1, time + 2*a):
                assert field(loads, i, (-i, y, 0)) == 1 << lane
                assert field(loads, i, (0, y+(2*lane-1)*i, 0)) == 1 << lane
        if c == 4:
            for x, y, r in product(range(2), repeat=3):
                # Physical slot settings at the two lanes, in increasing z order.
                active = x | y << 1 | r << 2 | 8 | 15 << 4 | 5 << 8
                bits = [((field(loads, time, site) & active).bit_count() & 1)
                        for site, *_ in rails]
                assert all(b != d for b, d in zip(bits[::2], bits[1::2]))
                assert bits[::2] == [x, x ^ r, y, 1 ^ y ^ r]
                assert bits[::2].count(y if r else x) == 3
    print("Votes      3 arrays. All independent programme coefficients, relays and 4 live votes.")


def first_response(field):
    d = 12
    scores = [0, 0]
    for x, y, r in product(range(2), repeat=3):
        data = {(-d, 0, 0): x, (d+4, 0, 0): y, (0, d+2, 0): r,
                (0, -d-2, 0): 1, (0, 0, -d-6): 1,
                (0, d-2, 0): r, (0, 2-d, 0): r}
        for side in (-1, 1):
            for distance in (11, 15, 19):
                data[side*distance, 0, 0] = 1
        for side in (-1, 1):
            assert field(data, d-3, (0, side, 0)) == r
        for coord, bit, meter in ((-12, x, -11), (16, y, 15)):
            assert field(data, 1, (meter, 0, 0)) == bit
            assert field(data, 1, (coord, 0, 0)) == 1
            assert field(data, 3, (coord, 0, 0)) == 0
            assert field(data, 4, (coord, 0, 0)) == bit
            assert field(data, 8, (coord, 0, -8)) == bit
            assert field(data, 19, (coord, 0, 19)) == bit
        first = [next(i for i in range(d+8) if field(data, i, (0, 0, k))) for k in (0, 1)]
        assert first[1] == first[0] + 1
        # Predeclare every substitution on every start, even after a previous response.
        origin, receiver = (0, 0, 0), (0, 0, 1)
        for t in (12, 14, 16, 18):
            alt = data.copy()
            switch = 0, 0, -t
            alt[switch] = 1 ^ alt.get(switch, 0)
            assert field(alt, t, origin) != field(data, t, origin)
            assert field(alt, t+1, receiver) != field(data, t+1, receiver)
            assert field(alt, t-1, receiver) == field(data, t-1, receiver)
            assert all(field(alt, t, pt) == field(data, t, pt)
                       for pt in neighbors(receiver) if pt != origin)
            assert all(field(alt, i, receiver) == field(data, i, receiver) for i in range(t+1))
            assert all(field(alt, i, origin) == field(data, i, origin) for i in range(t))
        act = first[0] in (d, d+4)
        ok = (act == (y if r else x))
        assert ok == ((x, y, r) != (1, 0, 1))
        scores[r] += ok
    assert scores == [4, 3]
    print("Timing     First arrival at receptor and relay. Hits X 4/4 and Y 3/4, 32 hop controls.")


def vector():
    # Each word encodes the eleven physical channels of a single run, low bit first.
    def transfer(word):
        valid, enable, block, mute = 4, 8, 512, 1024
        out = word & (enable | 16 | mute)
        if not word & block:
            out |= word & 7
        out |= (word & 96) << 2
        if (word & (valid | enable | mute)) == (valid | enable):
            signal = (word >> int(bool(word & 16))) & 1
            out |= 32 << signal
        return out

    cases = 0
    origin = (0, 0, 0)
    for t, x, y, r in product((4, 8), (0, 1), (0, 1), (0, 1)):
        for variant in ("live", "block", "no-v", "no-e", "mute", "flip-x", "flip-y",
                        "flip-both", "missing-first", "missing-last"):
            h, j = int(variant != "missing-first"), int(variant != "missing-last")
            block = variant == "block"
            truth = x + 2*y + 4*(variant != "no-v")
            flip = {"flip-x": 1, "flip-y": 2, "flip-both": 3}.get(variant, 0)
            command = 16*r + 8*(variant != "no-e") + 1024*(variant == "mute")
            q = {origin: truth + 512*block, (1, 0, 0): h, (-3, 0, 0): j,
                 (t, 0, -t): command + flip}
            p = {}
            live = variant not in ("block", "no-v", "no-e", "mute")
            wanted = ((truth ^ flip) >> r) & 1
            action = (32 << wanted) if live else 0
            payload = 0 if block else truth
            act, relay = (t+1, 0, 0), (t+2, 0, 0)
            for i in range(1, t+3):
                new = p.copy()
                for point, word in q.items():
                    sent = transfer(word)
                    if sent:
                        for dest in neighbors(point):
                            new[dest] = new.get(dest, 0) ^ sent
                q, p = {site: val for site, val in new.items() if val}, q
                if i == 1:
                    assert q.get(origin, 0) == h
                front = q.get((i, 0, 0), 0)
                assert q.get((0, 0, i), 0) & 7 == payload
                if i < t:
                    assert front == payload
                if i == t:
                    assert front == (payload ^ flip) | command
                    assert all(not q.get(jj, 0) for jj in neighbors(act) if jj != (t, 0, 0))
                if i >= t and live:
                    assert front & 7 == truth ^ flip
                if i <= t+1:
                    assert q.get(act, 0) & 96 == (action if i == t+1 else 0)
                assert q.get(relay, 0) & 384 == (4*action if i == t+2 else 0)
            assert p.get(act, 0) & 96 == action
            assert q.get(origin, 0) == truth + 512*block
            assert p.get(origin, 0) == h ^ j
            cases += 1
    print("Vector    ", cases, "launches. Honest replies, flipped inputs, disabled gates, audit and return.")

if __name__ == "__main__":
    packets()
    rings()
    cubic()
    actions()
    kernel = make_kernel(39)
    lanes(kernel)
    ports(kernel)
    votes(kernel)
    first_response(kernel)
    vector()
