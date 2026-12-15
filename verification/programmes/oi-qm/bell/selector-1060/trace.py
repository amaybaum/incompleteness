"""F4, one exact pass. Run under Python 3 with assertions enabled.

The sole argument is a new path for the lossless evidence stream. Standard
output carries the compact tables. See DETAILS.md for the table key.
"""

import atexit
import hashlib
import resource
import sys
import time
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("assertions required")
if len(sys.argv) != 2:
    raise SystemExit("supply one new path for the evidence stream")

start = time.monotonic()
resource.setrlimit(resource.RLIMIT_CPU, (10, 11))
resource.setrlimit(resource.RLIMIT_AS, (2**30, 2**30))


@atexit.register
def usage():
    r = resource.getrusage(resource.RUSAGE_SELF)
    print(f"wall_s={time.monotonic()-start:.6f} user_s={r.ru_utime:.6f} "
          f"system_s={r.ru_stime:.6f} maxrss_KiB={r.ru_maxrss}", file=sys.stderr)


stream = open(sys.argv[1], "xb")
digest = hashlib.sha256()
Z = range(16)
E = range(2)
C = (4, 5)
SIDE = ("A", "B")
POS = dict(A=4, B=0)
FIRST = (0, 4, 8, 12)
BASE = 5
N = 64
R = range(N)
H = {}
DUE = {}
LAW = {}
# Preimage masks for residue exclusions, restricted to verified shift cases.
RES = {}
counts = Counter()
out = []


def row(*args):
    line = (repr(args) + "\n").encode("ascii")
    digest.update(line)
    stream.write(line)


def show(*args):
    out.append(" ".join(map(str, args)))


def ids(zs):
    return "".join(format(z, "x") for z in sorted(zs)) or "-"


def tally(items):
    return ",".join(f"{k}:{n}" for k, n in sorted(Counter(items).items())) or "-"


def val(h, t, i):
    return h[t + 1][i % N]


def pair(h, t, i):
    return val(h, t - 1, i), val(h, t, i)


def addr(c, i):
    return (i + (1 if c[(i + 1) % N] else 2)) % N


def forward(h, end):
    # Each transition has one stored successor. A second, indicator-based
    # expression verifies it from the two validated inputs, by induction.
    while len(h) < end + 2:
        p, c = h[-2:]
        a = [addr(c, i) for i in R]
        n = bytes((c[i-1] + c[a[i]] - p[i]) % 4 for i in R)
        for i in R:
            u = c[(i+1) % N]
            v = c[(i+2) % N]
            r = int(u != 0) * u + int(u == 0) * v
            assert a[i] == (i + 1 + int(u == 0)) % N
            assert n[i] == (c[(i + 63) % N] + r - p[i]) % 4
            assert p[i] == (c[i-1] + r - n[i]) % 4
        counts["steps"] += 1
        h.append(n)
    return tuple(h)


def save(key, h):
    assert key not in H and 3 <= len(h) <= 14
    assert all(len(c) == N and max(c) <= 3 for c in h)
    H[key] = h
    # Every selector address follows independently from this mask.
    masks = [format(sum((b == 0) << i for i, b in enumerate(c)), "016x") for c in h[1:]]
    row("trace", key, ["".join(map(str, c)) for c in h], masks)


def program(a, b):
    # a,b encode a wing's two requests. p stores x,y,u,v in descending order.
    return 8*(a//2) + 4*(b//2) + 2*(a % 2) + (b % 2)


def codes(w, a, b):
    return program(a, b) if w == "A" else program(b, a)


def launches(t):
    return ((8, t, 4, 4+t), (4, t, 0, -t), (2, t+3, 4, 7+t), (1, t+3, 0, -t-3))


def inject(h, cut, p, end):
    c = bytearray(h[cut+1])
    c[4] = (c[4] + bool(p & 8)) % 4
    c[0] = (c[0] + bool(p & 4)) % 4
    return forward(list(h[:cut+1]) + [bytes(c)], end)


def strip(t, w):
    return range(4, t+8) if w == "A" else range(-t-3, 1)


def initialize():
    for t in C:
        # A lift of all record cones. The extrema hold at every tick
        # because a backward current edge goes at most -1 or +2.
        left, right = -(t+3)-(t+7), 4+(t+3)+2*(t+7)
        assert -64 < left and right < 64 and right - left < 64
        assert len({j % N for j in range(left, right+1)}) == right-left+1
        sites = {i % N for _, _, _, i in launches(t)}
        assert len(sites) == 4 and sites.isdisjoint(range(5))
        row("lift", t, left, right)
        for z in Z:
            for p in Z:
                lag, cur = bytearray([1]*N), bytearray([1]*N)
                lag[2], cur[2] = divmod(z, 4)
                for bit, _, _, j in launches(t):
                    cur[j % N] += bool(p & bit)
                h = forward([bytes(lag), bytes(cur)], t+7)
                assert pair(h, 0, 2) == divmod(z, 4)
                assert all(pair(h, 0, j) == (1, 1) for j in (0, 1, 3, 4))
                assert sum((h[1][j % N]-1)*bit for bit, _, _, j in launches(t)) == p
                save(("A", t, z, p), h)
            source = H["A", t, z, 0]
            for kind, cut in (("D", t), ("S", t+1)):
                for p in FIRST:
                    h = inject(source, cut, p, t+2)
                    assert h[:cut+1] == source[:cut+1]
                    for j in R:
                        inc = int((j == 4 and p & 8) or (j == 0 and p & 4) or 0)
                        assert val(h, cut, j) == (val(source, cut, j)+bool(inc)) % 4
                    save((kind, t, z, p), h)
        for z in Z:
            for kind in ("D", "S"):
                assert H[kind, t, z, 0] == H["A", t, z, 0][:t+4]
    for z in Z:
        assert H["A", 4, z, 0] == H["A", 5, z, 0][:-1]
    for label, edit in (("open", None), ("block", 3), ("sham", 12)):
        for x in E:
            c = bytearray(N)
            c[4] = x
            if edit is not None:
                c[edit] = 1
            save((label, x), forward([bytes(N), bytes(c)], 2))
    assert Counter(k[0] for k in H) == dict(A=512, D=128, S=128, open=2, block=2, sham=2)
    assert counts["steps"] == 512*11 + 256 + 128*2 + 128 + 12


def cone(h, s, roots):
    # Union of actually read inputs, including the selector even on skips.
    # Continue through additive cuts by the identity on the old current.
    seen, todo = set(), set(roots)
    while todo:
        t, i = todo.pop()
        assert -20 <= i <= 36 and -1 <= t <= 12
        seen.add((t, i))
        if t > s:
            j = i+1 if val(h, t-1, i+1) else i+2
            assert j % N == addr(h[t], i)
            todo |= {(t-2, i), (t-1, i-1), (t-1, i+1), (t-1, j)} - seen
    return seen


def cut_fields(h, s, roots):
    return {a for a in cone(h, s, roots) if a[0] <= s}


def delta(h, g, t, i):
    return (val(g, t, i) - val(h, t, i)) % 4


def contact(h, g, s):
    # Two tests, one for each intermediate gate. Track the competing
    # terms in each addition explicitly, even when the path is closed.
    c3, c1 = val(h, s, 3), val(h, s+1, 1)
    stable = all(delta(h, g, u, j) == 0 for u, j in
                 ((s, 3), (s+1, 1), (s, 1), (s-1, 2), (s+1, -1), (s, 0)))
    change = delta(h, g, s+2, 0)
    step = delta(h, g, s+1, 2)
    driven = stable and delta(h, g, s, 4) == 1
    op = (c3 == c1 == 0)
    if driven:
        assert step == int(c3 == 0) and change == int(op)
    return (c3, c1, int(driven), int(op), step, change)


def score(law):
    e = []
    for p in FIRST:
        bits = law[p]
        e.append(Fraction(sum((-1)**(a+b) for a, b in bits), len(bits)))
    return e, sum(e[:3])-e[3]


def partitions(values):
    data = defaultdict(list)
    for z, item in enumerate(values):
        data[item].append(z)
    return {k: tuple(v) for k, v in data.items()}


def compare(a, b):
    l, r = partitions(a), partitions(b)
    # Include balanced histories as well as positive and negative differences.
    rows = []
    for k in dict.fromkeys((*l, *r)):
        ll, rr = l.get(k, ()), r.get(k, ())
        rows.append((len(ll)-len(rr), ll, rr))
    assert sum(d for d, _, _ in rows) == 0
    return tuple(rows)


def differs(rows):
    return any(d for d, _, _ in rows)


def controls():
    for name in ("open", "block", "sham"):
        h, g = H[name, 0], H[name, 1]
        con = contact(h, g, 0)
        assert con[2] and con[-1] == int(name != "block")
        assert all(pair(h, t, 0) == pair(g, t, 0) for t in (0, 1))
        if name == "sham":
            for x in E:
                assert all(pair(H["open", x], t, j) == pair(H["sham", x], t, j)
                           for t in range(3) for j in range(5))
        row("path_control", name, con)
    for t in C:
        for i, j, bit in ((0, 4, 8), (4, 0, 4)):
            assert j % N not in {(i+b) % N for b in (-1, 0, 1, 2)}
            for z in Z:
                for p in FIRST:
                    h, g = H["S", t, z, p], H["S", t, z, p ^ bit]
                    assert all(pair(h, u, i) == pair(g, u, i) for u in range(t+3))
    for constant in (False, True):
        law = {}
        for p in FIRST:
            xy = int(p == 12)
            law[p] = [(0, 0) if constant else (r, r ^ xy) for r in E]
            counts["abstract"] += 2
        for wing, bit in enumerate((4, 8)):
            for p in FIRST:
                left, right = law[p], law[p ^ bit]
                assert not differs(compare([v[wing] for v in left], [v[wing] for v in right]))
                extra = compare([(v[wing], r) for r, v in enumerate(left)],
                                [(v[wing], r) for r, v in enumerate(right)])
                assert differs(extra) == (wing == 1 and not constant and bool(p & 4))
        assert score(law)[1] == (2 if constant else 4)
        row("mask_control", constant, law, str(score(law)[1]))
    # Losing prefix invariance invalidates the balance criterion, even if
    # the baseline residues of the sole open prefix have equal counts.
    a, b = [(0, r) for r in range(4)], [(1, (r+1) % 4) for r in range(4)]
    assert len(set(Counter(a).values())) == 1 and differs(compare(a, b))
    assert not differs(compare([r for _, r in a], [r for _, r in b]))
    a, b = [0, 1], [1, 2]
    assert differs(compare(a, b)) and not differs(compare(a, [r % 2 for r in b]))
    counts["abstract"] += 12
    assert len(H) + counts["abstract"] == 802
    show("validated", len(H), "ring", counts["abstract"], "abstract", counts["steps"],
         "steps", counts["steps"]*64, "cell checks")
    show("pass inverse indicator addresses lift accounting path early block sham screen mask constant prefix parity")


def first(seq):
    return next(iter(seq), None)


def stopmask(seq):
    return sum(1 << j for j in seq)


def deliveries():
    show("DEL T bit n ok early own0 wrong extra hit0 hit2+ late pre1 at1 at2 earliestOwn earliestRemote")
    for t in C:
        for bit, due, own, launch in launches(t):
            remote = 4-own
            c = Counter()
            own_times, other_times = [], []
            for z in Z:
                for p in Z:
                    if p & bit:
                        continue
                    h, g = H["A", t, z, p], H["A", t, z, p+bit]
                    ticks = range(t+8)
                    # Per-tick deltas of current and address. The lag delta
                    # is the preceding current delta, initially zero.
                    ds = [bytes((v-u) % 4 for u, v in zip(a, b)) for a, b in zip(h, g)]
                    masks = [stopmask(j for j in R if (a[j] == 0) != (b[j] == 0))
                             for a, b in zip(h[1:], g[1:])]
                    assert ds[0] == bytes(N) and sum(ds[1]) == ds[1][launch % N] == 1
                    assert sum(ds[2]) == 2 and ds[2][(launch-1) % N] == ds[2][(launch+1) % N] == 1
                    affected = [u for u in ticks if any(ds[u][:5] + ds[u+1][:5])]
                    own_hits = [u for u in ticks if ds[u+1][own]]
                    other_hits = [u for u in ticks if ds[u+1][remote]]
                    isolated = [u for u in affected if not any(ds[u][:5])
                                and sum(ds[u+1][:5]) == ds[u+1][own] == 1]
                    early = any(u < due for u in affected)
                    extra = bool(sum(ds[due][:5]) + sum(ds[due+1][:5]) - ds[due+1][own])
                    raw = ds[due+1][own]
                    ok = not early and not extra and raw == 1
                    assert ok == (not early and due in isolated)
                    DUE[t, z, p, bit] = ok
                    c.update(dict(n=1, ok=ok, early=early, suppress=raw == 0, wrong=raw > 1,
                                  extra=extra, none=not isolated, multiple=len(isolated) >= 2,
                                  late=bool(isolated and isolated[0] > due),
                                  before=any(u < t for u in affected), at1=t+2 in affected,
                                  at2=t+3 in affected))
                    own_times.append(first(own_hits) if own_hits else 99)
                    other_times.append(first(other_hits) if other_hits else 99)
                    if own == 0:
                        assert not own_hits or own_hits[0] >= due
                        assert not other_hits or other_hits[0] >= due+4
                    else:
                        assert not own_hits or 2*own_hits[0] >= due
                        assert not other_hits or 2*other_hits[0] >= due+4
                    row("toggle", t, z, p, bit, ok, affected, own_hits, other_hits, isolated,
                        raw, extra, ["".join(map(str, d)) for d in ds], masks)
            assert c["n"] == 128
            show(t, bit, *c.values(), tally(own_times), tally(other_times))
    assert len(DUE) == 1024


def delivered(t, z, p, bit):
    return DUE[t, z, p & ~bit, bit]


def source_and_storage():
    show("SOURCE T wing z>first/losses on zero program, first/loss-event counts all programs")
    for t in C:
        for w, i in POS.items():
            starts, losses, detail, returns = [], [], [], Counter()
            for z, p in product(Z, Z):
                h, b = H["A", t, z, p], H["A", t, BASE, p]
                live = [u for u in range(t+8) if pair(h, u, i) != pair(b, u, i)]
                lost = [u+1 for u in live if u < t+7 and u+1 not in live]
                row("source", t, w, z, p, live, lost)
                starts.append(first(live) if live else 99)
                losses.extend(lost)
                if p == 0:
                    detail.append(f"{z:x}>{ids(live[:1])}/{ids(lost)}")
                for s in (t, t+3):
                    stored, old = pair(h, s+3, i)
                    assert stored == val(h, s+2, i)
                    j = addr(h[s+4], i)
                    left, sel, right = [val(h, s+3, k) for k in (i-1, i+1, j)]
                    actual = val(h, s+4, i)
                    assert actual == (left+right-stored) % 4
                    returns["lag"] += 1
                    returns["nonzero"] += stored != 0
                    row("return", t, w, z, p, s, stored, old, left, sel, j, right, actual)
            assert returns["lag"] == 512
            show(t, w, *detail, tally(starts), tally(losses), "stored/nonzero", *returns.values())
    show("CARRY T wing bit use n storedDiff netDiff cancelled")
    for t, (w, i), bit, u in product(C, POS.items(), (8, 4, 2, 1), (0, 1)):
        s = t + 3*u
        cases = []
        for z, p in product(Z, Z):
            if p & bit:
                continue
            h, g = H["A", t, z, p], H["A", t, z, p+bit]
            old = delta(h, g, s+2, i)
            total = delta(h, g, s+4, i)
            left = delta(h, g, s+3, i-1)
            right = (val(g, s+3, addr(g[s+4], i))-val(h, s+3, addr(h[s+4], i))) % 4
            assert total == (left+right-old) % 4
            row("carry", t, w, bit, u+1, z, p, old, left, right, total)
            cases.append((bool(old), bool(total), bool(old and not total)))
        show(t, w, bit, u+1, len(cases), *(sum(a) for a in zip(*cases)))


def roots(s, i):
    return {(s+1, i), (s+2, i)}


def bypass(h, s, own, opposite, target):
    # Check a structural path from the launch to the opposite pair while
    # omitting just the due node, then omitting this port at every tick.
    start_site = 4+s if own == 4 else -s
    def reaches(all_times):
        todo = roots(target, opposite)
        seen = set()
        while todo:
            u, i = todo.pop()
            seen.add((u, i))
            if i == own and (all_times or u == s):
                continue
            if u == 0 and i == start_site:
                return True
            if u > 0:
                j = i + (1 if val(h, u-1, i+1) else 2)
                todo |= {(u-2, i), (u-1, i-1), (u-1, i+1), (u-1, j)} - seen
        return False
    return reaches(False), reaches(True)


def provenance():
    show("REACH T bit read paths omitting due / omitting port out of 256")
    for t in C:
        for bit, s, i, _ in launches(t):
            for u in (t, t+3):
                found = []
                for z, p in product(Z, Z):
                    result = bypass(H["A", t, z, p], s, i, 4-i, u)
                    row("bypass", t, z, p, bit, u, result)
                    found.append(result)
                show(t, bit, u+2, *(sum(a) for a in zip(*found)))
    show("CUT T use fixed launch/pre/adjusted | size:changedZ/differentLaws vs 00/nonlocalZ")
    for t, second in product(C, E):
        s = t + 3*second
        for fixed in (FIRST if second else range(4)):
            progs = [fixed+q//4 if second else fixed+q for q in FIRST]
            runs = {(z, q): H["A", t, z, p] for z in Z for q, p in zip(FIRST, progs)}
            nodes = {0: set(), s-1: set(), s: set()}
            for key, h in runs.items():
                for i in (0, 4):
                    visited = cone(h, 0, roots(s, i))
                    row("cone", t, s, fixed, key, i, sorted(visited))
                    for u, fields in nodes.items():
                        fields.update(cut_fields(h, u, roots(s, i)))
            # All joint distributions use the same ordered list of fields.
            # Remove just the two controlled increments from each comparison.
            checks = []
            for u, fields in nodes.items():
                maps = {}
                for q in FIRST:
                    pos = (4+(s if u == 0 else 0), -(s if u == 0 else 0))
                    adjustments = {(u, pos[0]): int(bool(q & 8)), (u, pos[1]): int(bool(q & 4))}
                    if u == s-1:
                        adjustments.clear()
                    maps[q] = [tuple((val(runs[z, q], *a)-adjustments.get(a, 0)) % 4
                                     for a in sorted(fields)) for z in Z]
                    row("joint", t, s, fixed, u, q, sorted(fields), maps[q])
                changed = {z for z in Z if any(maps[q][z] != maps[0][z] for q in FIRST)}
                laws = sum(Counter(maps[q]) != Counter(maps[0]) for q in FIRST[1:])
                outside = set()
                for k, (_, i) in enumerate(sorted(fields)):
                    for q, z in product(FIRST, Z):
                        if ((i < 4 and maps[q][z][k] != maps[q ^ 8][z][k]) or
                                (i > 0 and maps[q][z][k] != maps[q ^ 4][z][k])):
                            outside.add(z)
                if u == 0:
                    assert not changed and not laws and not outside
                checks.append(f"{len(fields)}:{len(changed)}/{laws}/{len(outside)}")
            show(t, second+1, fixed, *checks)


def cut_pair(h, g, s):
    # Exact k=2 hypothesis of first_arrival. Fields outside need no check
    # for that implication, but they are kept for all other comparisons.
    eq = all(pair(h, s, j) == pair(g, s, j) for j in range(-2, 4))
    good = eq and delta(h, g, s, 4) == 1
    con = contact(h, g, s)
    if good:
        assert con[2] and all(pair(h, u, 0) == pair(g, u, 0) for u in (s, s+1))
    return good, con


def shared(t, z):
    return all(pair(H["A", t, z, 0], t, i) != pair(H["A", t, BASE, 0], t, i)
               for i in (0, 4))


def vs_direct(t, z, y):
    masks = []
    for x in E:
        p = 8*x+4*y
        h, d = H["A", t, z, p], H["D", t, z, p]
        h0, d0 = H["A", t, BASE, p], H["D", t, BASE, p]
        interval = all(pair(h, u, i) == pair(d, u, i) for u in range(t+1) for i in range(5))
        full = all(pair(h, t, j) == pair(d, t, j) for j in range(-2, 4))
        full &= val(h, t, 4) == val(d, t, 4)
        if full:
            assert pair(h, t+2, 0) == pair(d, t+2, 0)
        same_source = True
        results = []
        for i in (0, 4):
            root = roots(t, i)
            actual = cut_fields(h, t, root) | cut_fields(d, t, root)
            mismatch = sorted(a for a in actual if val(h, *a) != val(d, *a))
            if not mismatch:
                assert pair(h, t+2, i) == pair(d, t+2, i)
            results.extend((not mismatch, pair(h, t+2, i) == pair(d, t+2, i)))
            past = set().union(*(cone(k, 0, root) for k in (h, d, h0, d0)))
            source = [a for a in past if a[0] <= t and (val(h, *a) != val(h0, *a)
                                                        or val(d, *a) != val(d0, *a))]
            changed = sorted(a for a in source if val(h, *a) != val(d, *a)
                             or val(h0, *a) != val(d0, *a))
            same_source &= not changed
            row("vs_direct", t, z, p, i, mismatch, changed)
        masks.append((interval, same_source, full, *results))
    return tuple(all(test) for test in zip(*masks))


def paths():
    show("MATCH both x | T y interval source envelopeBob cutBob readBob cutAlice readAlice")
    match = {}
    for t, y in product(C, E):
        sets = defaultdict(list)
        for z in Z:
            match[t, y, z] = vs_direct(t, z, y)
            for j, ok in enumerate(match[t, y, z]):
                if ok:
                    sets[j].append(z)
        show(t, y, *(ids(sets[j]) for j in range(7)))
    show("PATH mode T y shared delivered verifiedCut open drivenOpen raw parity formed")
    paths = {}
    for kind, t, y in product(("D", "A"), C, E):
        records = {}
        for z in Z:
            p = 4*y
            h, g = H[kind, t, z, p], H[kind, t, z, p+8]
            ok, con = cut_pair(h, g, t)
            c3, c1, driven, op, step, change = con
            delivery = kind == "D" or (delivered(t, z, p, 8)
                                       and all(delivered(t, z, x*8, 4) for x in E))
            if kind == "D":
                assert ok and all(pair(h, u, 0) == pair(g, u, 0) for u in range(t+2))
                assert all(pair(H[kind, t, z, x*8], u, 4) == pair(H[kind, t, z, x*8+4], u, 4)
                           for x in E for u in range(t+3))
            records[z] = (shared(t, z), delivery, ok, op, driven and op, change, change % 2)
            row("first", kind, t, y, z, records[z], con)
        control = records[BASE][1] and not records[BASE][5]
        formed = {z for z in Z if control and records[z][0] and records[z][1] and records[z][4]}
        paths[kind, t, y] = formed
        show(kind, t, y, *(ids(z for z in Z if records[z][j]) for j in range(7)), ids(formed))
    for y in E:
        direct = paths["D", 4, y] & paths["D", 5, y]
        both = paths["A", 4, y] & paths["A", 5, y]
        same = {z for z in both if all(all(match[t, y, z][:2]) for t in C)}
        show("PERSIST y direct bothAuto sameHistoryAuto", y, ids(direct), ids(both), ids(same))


def removal():
    show("REMOVE T x v rawSwitch drivenClosure earlyFree alice2 both2 bob1 all cut shared")
    for t, x, v in product(C, E, E):
        s = t+3
        buckets = [[] for _ in range(9)]
        for z in Z:
            q = 8*x+v
            cuts, contacts, prefixes = [], [], []
            for y in E:
                p = q+4*y
                h, g = H["A", t, z, p], H["A", t, z, p+2]
                cut, con = cut_pair(h, g, s)
                cuts.append(cut)
                contacts.append(con)
                prefixes.append(all(pair(h, u, 0) == pair(g, u, 0) for u in range(s+2)))
                row("next", t, z, p, con, cut, prefixes[-1], delivered(t, z, p, 2))
            changed = [bool(con[-1]) for con in contacts]
            switched = changed[0] != changed[1]
            closure = switched and all(con[2] for con in contacts)
            if closure:
                assert contacts[0][3] != contacts[1][3]
            first_bob = all(delivered(t, z, q+2*u, 4) for u in E)
            first_alice = all(delivered(t, z, q+4*y+2*u, 8) for y, u in product(E, E))
            alice = all(delivered(t, z, q+4*y, 2) for y in E)
            bob = all(delivered(t, z, q+4*y+2*u, 1) for y, u in product(E, E))
            # Leave a full list of differing residual fields under the
            # proposed blocker, for each of the second Alice choices.
            for u in E:
                p = q+2*u
                h, g = H["A", t, z, p], H["A", t, z, p+4]
                nodes = cut_fields(h, s, roots(s, 0)) | cut_fields(g, s, roots(s, 0))
                row("blocker", t, z, p, sorted(a for a in nodes if val(h, *a) != val(g, *a)),
                    switched, closure, all(cuts), all(prefixes), alice, bob, first_bob, first_alice)
            running = True
            for bucket, ok in zip(buckets, (switched, closure, all(prefixes), alice, bob,
                                             first_bob, first_alice, all(cuts), shared(t, z))):
                running &= bool(ok)
                if running:
                    bucket.append(z)
        show(t, x, v, *map(ids, buckets))


def local_bit(records, registered_failure):
    if registered_failure or len(records) != 1:
        return 0
    return records[0][1] % 2


def scores():
    show("SCORE mode T | p jointParity(00,01,10,11) E | S cmp2 cmp2sqrt2 cmp4 | S_z | abs4")
    for kind, t in product(("D", "A", "S"), C):
        law, summary = {}, []
        for p in FIRST:
            h = [H[kind, t, z, p] for z in Z]
            # Scheduled reads are unique. The ring has no local failure flag.
            raw = [tuple(pair(g, t+2, i) for i in (4, 0)) for g in h]
            law[p] = [(local_bit([a], False), local_bit([b], False)) for a, b in raw]
            assert law[p] == [(a[1] % 2, b[1] % 2) for a, b in raw]
            assert len(raw) == 16 and all(len(a) == len(b) == 2 for a, b in raw)
            row("read", kind, t, p, raw, law[p])
        e, total = score(law)
        for p, mean in zip(FIRST, e):
            summary.append(f"{p}=" + ",".join(str(law[p].count(v)) for v in product(E, E))
                           + f"@{mean}")
        local = []
        for z in Z:
            (a, b), (aa, c), (d, f), (dd, g) = (law[p][z] for p in FIRST)
            assert a == aa and d == dd
            n = sum((-1)**(i+j) * (1 if p != 12 else -1) for p, (i, j) in
                    zip(FIRST, (law[p][z] for p in FIRST)))
            assert (abs(n) == 4) == (b == c and b ^ f == a ^ d and c ^ g != a ^ d)
            if kind == "S":
                assert (b, c) == (f, g) and abs(n) == 2
            local.append(n)
        assert total == Fraction(sum(local), 16)
        cmp = "".join("<" if total**2 < v else "=" if total**2 == v else ">" for v in (4, 8, 16))
        show(kind, t, *summary, total, cmp, tally(local), ids(z for z in Z if abs(local[z]) == 4))
        row("scores", kind, t, local)


def log(h, t, wing, outer):
    sites = strip(t, wing) if outer else (POS[wing],)
    return tuple(bytes(b for j in sites for b in pair(h, u, j)) for u in range(len(h)-1))


def witness(rows, tick):
    for d, a, b in rows:
        if d:
            return f"{tick},{d:+d},{ids(a)},{ids(b)}"
    return "-"


def residue(key, menu, left, right, ok, opened):
    # For Bob the current at site 0 is the final byte in either strip.
    # Remove just that coordinate to expose everything else as the prefix.
    def split(entry):
        if menu in ("I", "O"):
            return (entry[:-1], entry[-1][:-1]), entry[-1][-1]
        if menu == "Q":
            return entry[0], entry[1]
        return (), entry

    m = 2 if menu == "P" else 4
    by_prefix = {}
    invalid = set()
    for z in Z:
        ha, a = split(left[z])
        hb, b = split(right[z])
        if not ok[z] or ha != hb:
            invalid.add(z)
            continue
        assert b == (a + opened[z]) % m
        cells = by_prefix.setdefault(ha, [set() for _ in range(m)])
        if opened[z]:
            cells[a].add(z)
    groups = list(by_prefix.values())
    RES[key, menu] = (invalid, groups)
    label = "".join(map(str, key))
    if not invalid:
        same = all(len(set(map(len, cells))) == 1 for cells in groups)
        assert same == (not differs(LAW[key, menu]))
        show(label, menu, "=", int(same), " ".join("/".join(map(ids, cells))
                                                    for cells in groups if any(cells)) or "empty")
    else:
        show(label, menu, "skip", ids(invalid))
    row("residues", key, menu, sorted(invalid),
        [[sorted(s) for s in cells] for cells in groups])


def transcripts():
    show("M key menu = uniformEquality openPreimagesByResidue, or skip invalid")
    summaries = []
    for kind, t, w in product(("D", "A", "S"), C, SIDE):
        programs = range(4) if kind == "A" else (0, 2)
        port = POS[w]
        for a, (b, c) in product(programs, combinations(programs, 2)):
            key = kind, t, w, a, b, c
            rows = ["".join(map(str, key))]
            hs = [[H[kind, t, z, codes(w, a, d)] for z in Z] for d in (b, c)]
            test = kind != "S" and w == "B" and c == b+2
            if test:
                checks = [cut_pair(h, g, t) for h, g in zip(*hs)]
                ok = [r[2] for _, r in checks]
                opened = [r[3] for _, r in checks]
            for menu in ("I", "O"):
                logs = [[log(h, t, w, menu == "O") for h in group] for group in hs]
                earliest = "-"
                for u in range(len(logs[0][0])):
                    left, right = [[e[:u+1] for e in group] for group in logs]
                    result = compare(left, right)
                    row("prefix", key, menu, u, result)
                    if earliest == "-":
                        earliest = witness(result, u)
                    else:
                        assert differs(result)
                    if u == t+2:
                        LAW[key, menu] = result
                        if test:
                            residue(key, menu, left, right, ok, opened)
                if kind == "A":
                    LAW[key, menu.lower()] = result
                if kind == "S":
                    assert earliest == "-"
                rows.append(earliest)
            if kind == "A":
                # A bare current or one local pair may already expose a
                # distinction, without an archive of the preceding ticks.
                for coordinate in ("current", "pair"):
                    bare = "-"
                    for u in range(t+8):
                        lr = [[val(h, u, port) if coordinate == "current" else pair(h, u, port)
                               for h in group] for group in hs]
                        result = compare(*lr)
                        row("bare", key, coordinate, u, result)
                        if bare == "-":
                            bare = witness(result, u)
                    rows.append(bare)
            for s in ((t, t+3) if kind == "A" else (t,)):
                for menu in ("Q", "C", "P"):
                    def read(h):
                        x = pair(h, s+2, port)
                        return x if menu == "Q" else x[1] if menu == "C" else x[1] % 2
                    left, right = [[read(h) for h in group] for group in hs]
                    result = compare(left, right)
                    row("snapshot", key, menu, s+2, result)
                    if s == t:
                        LAW[key, menu] = result
                        if test:
                            residue(key, menu, left, right, ok, opened)
                        rows.append(witness(result, s+2))
                        if kind == "S":
                            assert not differs(result)
            summaries.append(rows)
    assert len(summaries) == 112
    show("LAWS key I O [firstBareCurrent firstBarePair for A] Q C P | tick,leftMinusRight,left,right")
    for r in summaries:
        show(*r)
    show("COUNT mode T wing n | unequal laws I O Q C P i o")
    for kind, t, w in product(("D", "A", "U", "S"), C, SIDE):
        keys = select(kind, (t,), (w,))
        assert len(keys) == (24 if kind == "A" else 2)
        menus = "IOQCPio" if kind in ("A", "U") else "IOQCP"
        show(kind, t, w, len(keys), *(sum(differs(LAW[key, m]) for key in keys) for m in menus))


def select(mode, clocks, wings):
    kind = "A" if mode == "U" else mode
    return sorted(key for key, menu in LAW if menu == "I" and key[0] == kind and key[1] in clocks
                  and key[2] in wings and (mode != "U" or key[3:] in ((0, 0, 2), (2, 0, 2))))


def eliminate(label, keys, menu):
    alive = set(Z)
    rounds = []
    while alive:
        doomed = set()
        reasons = []
        def drop(target, cause):
            new = (target & alive) - doomed
            if new:
                row("delete", label, len(rounds)+1, sorted(alive), sorted(new), cause)
                reasons.append(ids(new) + "@" + cause)
                doomed.update(new)
        # A full log projects to its first prefix. A shift test is used
        # only after every unverified start has already been discarded.
        for key in keys:
            rkey = key, menu.upper()
            tag = "".join(map(str, key[1:]))
            if rkey in RES:
                invalid, groups = RES[rkey]
                if not (alive & invalid):
                    for cells in groups:
                        for i, cell in enumerate(cells):
                            if not (alive & cell):
                                drop(set().union(*cells), f"{tag}M{i}")
                                break
        for key in keys:
            tag = "".join(map(str, key[1:]))
            for _, left, right in LAW[key, menu]:
                l, r = set(left), set(right)
                if not (r & alive):
                    drop(l, f"{tag}L")
                if not (l & alive):
                    drop(r, f"{tag}R")
        if not doomed:
            break
        assert doomed <= alive
        alive -= doomed
        rounds.append(",".join(reasons))
    assert len(rounds) <= 16
    return ids(alive), " ".join(rounds) or "-"


def supports():
    show("SUPPORT mode clocks wings | menu survivingIDs proofNumber")
    proofs = {}
    for kind, clocks, wings in product(("D", "U", "A", "S"), ((4,), (5,), C), ("A", "B", "AB")):
        menus = "IOQCPio" if kind in ("A", "U") else "IOQCP"
        scope = kind + "".join(map(str, clocks)) + wings
        result = [scope]
        for menu in menus:
            left, why = eliminate(scope+menu, select(kind, clocks, wings), menu)
            n = proofs.setdefault(why, len(proofs))
            result.append(f"{menu}:{left}:{n}")
        show(*result)
    show("PROOFS number dropped@keySideOrMissingResidue (space separates waves)")
    for why, n in proofs.items():
        show(n, why)


initialize()
controls()
deliveries()
source_and_storage()
provenance()
paths()
removal()
scores()
transcripts()
supports()
stream.close()
show("evidence_sha256", digest.hexdigest())
print("\n".join(out))
