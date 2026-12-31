"""Exact reversible ring and shared tests for the registered finite comparison."""
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from hashlib import sha256
from itertools import product
from pathlib import Path
import json
import os
import resource
import signal
import sys
import time

SIZE = 80
SITES = range(SIZE)
BITS = (0, 1)
EMPTY = bytes(SIZE)
CUBE = tuple(product(BITS, repeat=3))
STRIPS = {"A": (16, 17, 18, 19, 20), "B": (78, 79, 0)}
PORTS = {"A": 16, "B": 0}


def digits(seq):
    return "".join(map(str, seq))


def start(seconds):
    if not __debug__:
        raise RuntimeError("Assertions required")
    signal.setitimer(signal.ITIMER_REAL, seconds)
    assert len(os.sched_getaffinity(0)) == 1
    assert 0 < resource.getrlimit(resource.RLIMIT_AS)[0] <= 512 * 1024**2
    return time.monotonic_ns()


def finish(t0, paths):
    stats = resource.getrusage(resource.RUSAGE_SELF)
    sizes = {name: Path(name).stat().st_size for name in paths}
    assert max(sizes.values()) < 900000 and sum(sizes.values()) < 64 * 1024**2
    print(json.dumps(dict(python=sys.version.split()[0], cpu=list(os.sched_getaffinity(0)),
                          rss_KiB=stats.ru_maxrss, bytes=sizes,
                          elapsed_ns=time.monotonic_ns() - t0), sort_keys=True))


def save_json(name, obj):
    with open(name, "x", encoding="ascii", newline="\n") as f:
        json.dump(obj, f, sort_keys=True, indent=2, allow_nan=False)
        f.write("\n")
    return name


def save_rows(name, columns, rows):
    with open(name, "x", encoding="ascii", newline="\n") as f:
        keys = columns.split()
        f.write("\t".join(keys) + "\n")
        for row in rows:
            cells = [str(int(a) if type(a) is bool else a) for a in row]
            assert len(cells) == len(keys)
            assert all(x and "\n" not in x and "\t" not in x for x in cells)
            f.write("\t".join(cells) + "\n")
    return name


def dist(i, j):
    return min((i - j) % SIZE, (j - i) % SIZE)


def early(i, s, j, t):
    return t >= s and dist(i, j) > t - s


def lift(i, j, steps):
    """Check a forward displacement, including copies across the cut in the ring."""
    assert 0 <= steps <= 18 and 3 * steps < SIZE
    return any(-2 * steps <= j - i + k <= steps for k in (-SIZE, 0, SIZE))


def vector(fields):
    raw = bytearray(SIZE)
    for i, value in fields.items():
        raw[i % SIZE] = value % 4
    return bytes(raw)


def single_read(p, c, i, address):
    """Value returned at the supplied address and resulting current."""
    assert address in ((i + 1) % SIZE, (i + 2) % SIZE)
    value = c[address]
    return value, (c[i - 1] + value - p[i]) % 4


def step(p, c, override):
    """Resolve and execute the update, then check it from the output pair."""
    address = bytearray(SIZE)
    output = bytearray(SIZE)
    for i in SITES:
        j = (i + 1) % SIZE
        address[i] = (i + 2) % SIZE if c[j] == 0 else j
        if i == 14 and override != 255:
            address[i] = override
        _, output[i] = single_read(p, c, i, address[i])
    newp, newc = c, bytes(output)
    recovered = bytearray(SIZE)
    for i in SITES:
        n = newp[(i + 1) % SIZE]
        f = newp[(i + 2) % SIZE]
        want = i + 1 + int(n == 0)
        value = n * (n != 0) + f * (n == 0)
        if i == 14 and override != 255:
            want = override
            value = n * (want == 15) + f * (want == 16)
        assert address[i] == want % SIZE
        assert newp[address[i]] == value
        recovered[i] = (newp[(i + 79) % SIZE] + value + 4 - newc[i]) & 3
    assert bytes(recovered) == p and newp == c
    return newp, newc, bytes(address)


def pack(data):
    return bytes((a << 6) | (b << 4) | (c << 2) | d
                 for a, b, c, d in zip(*[iter(data)] * 4)).hex()


def unpack(code):
    return bytes((v >> k) & 3 for v in bytes.fromhex(code) for k in (6, 4, 2, 0))


@dataclass
class Trace:
    name: str
    first: int
    last: int
    override: int = 255
    p: dict = field(default_factory=dict)
    c: dict = field(default_factory=dict)
    idx: dict = field(default_factory=dict)

    def pair(self, t, i):
        return self.p[t][i], self.c[t][i]

    def read(self, t, i):
        """(lag, left, near, resolved index, returned value, new current)."""
        c = self.c[t]
        j = self.idx[t][i]
        return self.p[t][i], c[i - 1], c[(i + 1) % SIZE], j, c[j], self.c[t + 1][i]

    def digest(self):
        h = sha256(bytes((self.first, self.last, self.override)))
        for t in range(self.first, self.last + 1):
            h.update(self.p[t] + self.c[t])
            if t < self.last:
                h.update(self.idx[t])
        return h.hexdigest()

    def compact(self):
        data = self.p[self.first] + b"".join(self.c.values())
        code = pack(data)
        assert unpack(code) == data
        return self.name, self.first, self.last, self.override, self.digest(), code

    def incoming(self, t, i):
        """Edges entering the new current, tagged by their actual role."""
        j = self.idx[t][i]
        n = (i + 1) % SIZE
        return ((0, i, "D"), (1, (i - 1) % SIZE, "L"),
                (1, n, "S"), (1, j, "N" if j == n else "F"))


def run(name, first, last, p, c, override=255):
    assert 0 <= first < last <= 18 and len(p) == len(c) == SIZE
    assert max(p + c) < 4
    assert override == 255 or (first == 3 and override in (15, 16))
    trace = Trace(name, first, last, override)
    trace.p[first], trace.c[first] = p, c
    for t in range(first, last):
        p, c, trace.idx[t] = step(p, c, override if t == 3 else 255)
        trace.p[t + 1], trace.c[t + 1] = p, c
    assert len(trace.idx) == last - first
    return trace


def trace_table(name, traces):
    return save_rows(name, "id first last override sha256 fields",
                     (traces[k].compact() for k in sorted(traces)))


def fingerprint(traces):
    data = "".join(k + " " + traces[k].digest() + "\n" for k in sorted(traces))
    return sha256(data.encode("ascii")).hexdigest()


def unit(a, b):
    return a[0] == b[0] and (b[1] - a[1]) % 4 == 1


def diff(a, b, t, i):
    return tuple((y - x) % 4 for x, y in zip(a.pair(t, i), b.pair(t, i)))


def chain(a, b, s):
    """One bit per successful far link. Check arrival and prefix independently."""
    mask = []
    for k in range(8):
        t, i = s + k, 14 - 2 * k
        p, left, n, j, val, out = a.read(t, i)
        q, other, m, h, alt, end = b.read(t, i)
        mask.append(int(p == q and left == other and n == m == 0 and j == h == i + 2
                        and (alt - val) % 4 == (end - out) % 4 == 1))
    prefix = all(a.pair(t, 0) == b.pair(t, 0) for t in range(a.first, s + 8))
    arrival = diff(a, b, s + 8, 0) == (0, 1)
    switch = diff(a, b, s, 16) == (0, 1)
    return digits(mask), prefix, arrival, switch and all(mask) and prefix and arrival


def factors(cube):
    """In order S,N,R compare the four pairs per block with other blocks fixed."""
    assert len(cube) == 8
    axes = tuple(digits(int(cube[i] != cube[i + bit]) for i in range(8) if not i & bit)
                 for bit in (4, 2, 1))
    active = "".join(s for s, mask in zip("SNR", axes) if "1" in mask) or "-"
    a, r, n, nr, s, _, _, b = cube
    moves = a != b
    joint = moves and nr == b
    transfer = moves and s == b
    return dict(edges=axes, active=active, moves=moves, restored=moves and nr == a,
                transfer=transfer, competitor=joint, N=moves and n == b, R=moves and r == b,
                both_needed=joint and n != b and r != b, redundant=joint and transfer,
                switch_only=moves and all(cube[i] == cube[4 * (i // 4)] for i in range(8)))


def preimages(values):
    table = defaultdict(list)
    for index, atom in enumerate(values):
        table[atom].append(index)
    return dict(table)


def compare(x, y):
    """Equal-size empirical laws. Return all signed numerators and shared support."""
    assert len(x) == len(y) > 0
    left, right = preimages(x), preimages(y)
    keys = left.keys() | right.keys()
    gaps = {k: len(left.get(k, ())) - len(right.get(k, ())) for k in sorted(keys)}
    shared = sorted(left.keys() & right.keys())
    kind = "E" if not any(gaps.values()) else ("S" if shared else "D")
    assert (Counter(x) == Counter(y)) == (kind == "E")
    assert sum(gaps.values()) == 0 and (kind == "D") == (not shared)
    return kind, left, right, gaps, shared


def paths(a, b, source, slot, port, due, target, end, avoid=0, changes=False,
          via=None):
    """One witness per reachable target slot in graph a, without mixing graphs.

    The launch and first cut belong to a. For an edge carrying change require
    both endpoint fields to differ, and a differing return for any right edge.
    The selector role additionally requires different resolved addresses.
    via=(t, i, role) forces the indicated role entering c[i] from cut t.
    """
    first = a.first
    frontier = {(slot, source): ""}
    if avoid == 2 and source == port:
        frontier = {}
    for t in range(first, end):
        nxt = {}
        for (which, i), prefix in frontier.items():
            if which:
                edges = [(0, i, "P"), (1, (i + 1) % SIZE, "L"),
                         (1, (i - 1) % SIZE, "S")]
                for delta, role in ((1, "N"), (2, "F")):
                    j = (i - delta) % SIZE
                    if a.idx[t][j] == i:
                        edges.append((1, j, role))
            else:
                edges = [(1, i, "D")]
            for out, j, role in edges:
                if avoid == 1 and out and t + 1 == due and j == port:
                    continue
                if avoid == 2 and j == port:
                    continue
                if via is not None and t == via[0] and (j, role) != via[1:]:
                    continue
                if changes:
                    if a.pair(t, i)[which] == b.pair(t, i)[which]:
                        continue
                    if a.pair(t + 1, j)[out] == b.pair(t + 1, j)[out]:
                        continue
                    if role in "SNF":
                        aa, bb = a.idx[t][j], b.idx[t][j]
                        if a.c[t][aa] == b.c[t][bb] or (role == "S" and aa == bb):
                            continue
                nxt.setdefault((out, j), prefix + role)
        frontier = nxt
        if not frontier:
            break
    ans = tuple(frontier.get((k, target), "-") for k in BITS)
    assert ans == ("-", "-") or lift(source, target, end - first)
    return ans
