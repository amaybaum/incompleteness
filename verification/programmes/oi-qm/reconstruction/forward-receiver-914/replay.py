"""Rounded-Q replay for the two registered cut-9 comparisons. Run with assertions."""
import hashlib
import json
from pathlib import Path
import resource
import sys

if not __debug__:
    raise RuntimeError("Enable Python assertions")

SIGNS = (1, -1)
CASES = ("small", "full")
PREFIX = "HIJZBARSTU"
RECEIVER = PREFIX + "D"
# In the channel's own coordinates. N and M each occur in both lists.
LOCAL = dict(H=(2, 0, 1), I=(1, 0, 1), J=(2, -1, 1), Z=(2, 0, 0),
             D=(3, 0, 1), B=(2, 0, 2), A=(2, 1, 2),
             R=(2, 0, 3), S=(2, 1, 3), T=(2, 0, 4), U=(2, 1, 4),
             C=(3, 0, 2), E=(1, 0, 2), F=(2, -1, 2), X=(2, 1, 1),
             V=(3, 1, 2), N=(1, 1, 2), M=(2, 2, 2),
             L=(2, -2, 2), K=(2, -3, 2))
# Both columns of CURRENTS.md, including the zero entries. No sign symmetry assumed.
TABLE = (
    ((3, 0, 1), -1, -1), ((0, 3, 1), -1, 1),
    ((4, 0, 2), -32767, -32767), ((3, -1, 2), -32768, -32768),
    ((2, -2, 2), -32768, -32768), ((1, -1, 2), -32767, -32767),
    ((0, 0, 2), 0, -3), ((3, 0, 3), -32762, -32764),
    ((1, 0, 3), 32767, 32767), ((2, -1, 3), -5, -3),
    ((5, 1, 2), 32767, 32767), ((4, 1, 3), 32762, 32764),
    ((1, 1, 4), -32767, -32767), ((2, 1, 5), 32767, 32767),
    ((1, 2, 5), 32767, 32767), ((1, -1, 0), 16384, 16384),
    ((4, -1, 1), -32760, -32766), ((2, 0, -2), -32763, -32766),
    ((-1, 1, 2), 0, 6), ((-2, 2, 2), 0, -9), ((-1, 1, 0), 0, -3),
    ((-3, 2, 1), 0, 12), ((0, 2, -2), 0, 6),
)


def frame(j, p):
    i, k, h = p
    return p if j == 1 else (k, i, h)


SITE = {j: {r: frame(j, p) for r, p in LOCAL.items()} for j in SIGNS}
ZONE = {SITE[j][r] for j in SIGNS for r in RECEIVER}
assert len(ZONE) == 22
BOOK = {}


def faces(p):
    i, k, h = p
    return ((i+1, k, h), (i-1, k, h), (i, k+1, h),
            (i, k-1, h), (i, k, h+1), (i, k, h-1))


def operands(t, p, step):
    """For y_t, step = +1 to invert, -1 to go forward. Last operand is subtracted."""
    return (*((t+step, q) for q in faces(p)), (t+2*step, p))


def window():
    requests = set()
    for a in SITE.values():
        requests.update((t, a[r]) for t in range(6, 10) for r in PREFIX)
        requests.update((t, q) for t in (7, 8) for q in faces(a["H"]))
        requests.update((t, a[r]) for r in "BA" for t in range(9, 14))
        # A_11's expansion already includes the alternative X_10 and replacement B_10.
        assert a["X"] in faces(a["A"]) and a["H"] in faces(a["X"])
    nodes = set()
    while requests:
        t, p = requests.pop()
        nodes.add((t, p))
        if t not in (8, 9):
            requests.update(set(operands(t, p, 1 if t < 8 else -1)) - nodes)
    return nodes, {n for n in nodes if n[0] in (8, 9)}


def rho(x):
    return (x+32768) % 65536 - 32768


def g(x):
    return (x+1)//3


def equation(v):
    assert len(v) == 7
    return None if None in v else rho(g(sum(v[:6])) - v[6])


def outer(middle, subtracted):
    # Accumulate all incoming currents before rounding. Omitted inputs are exactly zero.
    sums = dict.fromkeys(subtracted, 0)
    for q, y in middle.items():
        for p in faces(q):
            sums[p] = sums.get(p, 0) + y
    return {p: r for p, s in sums.items() if (r := rho(g(s)-subtracted.get(p, 0)))}


def y(f, t, p):
    return f[t].get(p, 0)


def pair(f, t, p):
    return y(f, t-1, p), y(f, t, p)


def inputs(f, t, p):
    return [y(f, s, q) for s, q in operands(t, p, -1)]


def digest(f):
    h = hashlib.sha256()
    for t in range(max(f)+1):
        h.update(f"@{t}\n".encode())
        for p in sorted(f[t-1].keys() | f[t].keys()):
            h.update(("%d,%d,%d,%d,%d\n" % (*p, *pair(f, t, p))).encode())
    return h.hexdigest()


def charge(key):
    assert key not in BOOK and len(BOOK) < 96
    BOOK[key] = None
    print(key, file=sys.stderr, flush=True)


def evolve(f, a, b):
    """Advance the given prefix and check the complete reverse back to its last pair."""
    assert 0 <= a < b <= 13
    for t in range(a+1, b+1):
        f[t] = outer(f[t-1], f[t-2])
    for t in range(b-2, a-2, -1):
        assert outer(f[t+1], f[t+2]) == f[t]
    return f


def recover(key, lag, now):
    charge(key)
    backward = {8: lag, 9: now}
    for t in range(7, -2, -1):
        backward[t] = outer(backward[t+1], backward[t+2])
    f = evolve({t: backward[t] for t in (-1, 0)}, 0, 13)
    assert all(f[t] == sl for t, sl in backward.items())
    BOOK[key] = digest(f)
    return f


def edit(key, f, t, r, donor):
    """Both sites, both slots. In these edits the two lags agree."""
    charge(key)
    sites = {a[r] for a in SITE.values()}
    h = {s: f[s] for s in range(-1, t)}
    h[t] = f[t].copy()
    for p in sites:
        assert y(donor, t-1, p) == y(f, t-1, p)
        h[t].pop(p, None)
        if p in donor[t]:
            h[t][p] = donor[t][p]
    evolve(h, t, 13)
    # After undoing the suffix, restore the original currents before checking the prefix.
    restored = {p: a for p, a in h[t].items() if p not in sites}
    restored.update({p: f[t][p] for p in sites if p in f[t]})
    assert restored == f[t] and h[t-1] == f[t-1]
    for s in range(t-2, -2, -1):
        assert outer(f[s+1], f[s+2]) == f[s]
    BOOK[key] = digest(h)
    return h


def starts(f, r, since=0):
    return [(t, j) for t in range(since+1, max(f)+1) for j in SIGNS
            if not any(pair(f, t-1, SITE[j][r])) and any(pair(f, t, SITE[j][r]))]


def wanted(x, r):
    return [({"B": 10, "A": 11}[r], x)] if x else []


def prefix_code(fs):
    seen = {}
    for x, f in fs.items():
        for t in (7, 8, 9):
            state = tuple(pair(f, t, a["H"]) for a in SITE.values())
            if seen.setdefault(state, x) != x:
                return False
    return True


def calibration():
    """Reproduce the 22 rule controls and 7 scoring fixtures from #1959."""
    o, u, v, uv, uu = (0, 0, 0), (1, 0, 0), (0, 1, 0), (1, 1, 0), (2, 0, 0)

    def run(key, lag, current, n):
        charge(key)
        f = evolve({-1: lag, 0: current}, 0, n)
        BOOK[key] = digest(f)
        return f

    for x in SIGNS:
        assert run(f"double{x}", {}, {o: 2*x}, 1)[1] == dict.fromkeys(faces(o), x)
    a, b, c = {o: 1, uv: 1}, {u: 1, v: 1}, {o: 1, uv: -1}

    def neg(m):
        return {p: -w for p, w in m.items()}

    assert list(run("K2", a, {}, 6).values()) == [a, {}, neg(a), neg(b), {}, b, a, {}]
    assert list(run("opposite", c, {}, 4).values()) == [c, {}, neg(c), {}, c, {}]
    low = -32768
    assert g(6*low) == -65536 and g(low) == -10923
    assert o not in run("lowSix", {}, dict.fromkeys(faces(o), low), 1)[1]
    assert run("lowLag", {o: low}, {}, 1)[1] == {o: low}

    metrics = {}
    for name, m, n, k, end, expected in (
        ("edge", 32767, 0, 6, 2, [10922, 0, -10922, 1]),
        ("sum", 0, 3, 9, 2, [0, 1, 1, 2]),
        ("bypass", 0, -1, 3, 2, [0]*4),
        ("loss", 0, 1, 3, 4, [0, 0, 0, 1]),
    ):
        fs = [run(name+str(i), {u: -l} if l else {}, {uu: z} if z else {}, end)
              for i, (l, z) in enumerate(((m, 0), (n, 0), (m, k), (n, k)))]

        def values(t, p):
            return [y(f, t, p) for f in fs]

        def contrast(row):
            return row[0] + row[3] - row[1] - row[2]

        for t in (-1, 0, 1):
            for p in set().union(*(f[t] for f in fs)):
                assert rho(contrast(values(t, p))) == 0
        sums = [sum(inputs(f, 2, o)[:6]) for f in fs]
        e = contrast([s-3*g(s) for s in sums])
        defect = rho(contrast(values(2, o)))
        assert values(2, o) == expected and defect == rho(21845*e)
        metrics[name] = dict(centre=expected,
                             law=dict(E=e, crossings=-contrast(sums)//65536,
                                      defect=defect, sums=sums))
        if name == "bypass":
            assert values(1, u) == [0, -1, 1, 0] and values(2, uv) == [0, 0, 1, 0]
        if name == "loss":
            assert values(2, uv) == [0, 0, 1, 1] and values(3, v) == expected
            assert values(3, (-1, 0, 0)) == values(4, o) == [0]*4

    def example(tag, x):
        name = tag+str(x)
        charge(name)
        f = {t: {} for t in range(-1, 14)}
        if tag == "residual":
            f[6][SITE[1]["H"]] = 1
        elif tag != "blank":
            for j, a in SITE.items():
                f[9][a["R"]] = f[10][a["S"]] = j
            if x:
                a = SITE[x]
                f[0][o] = f[9][a["H"]] = f[10][a["B"]] = x
                f[7][a["H"]] = -x
                if tag != "early":
                    f[11][a["A"]] = x
                if tag != "clean":
                    f[6][a["A"]] = x
        BOOK[name] = digest(f)
        return f

    clean = {x: example("clean", x) for x in (1, -1, 0)}
    constant = dict.fromkeys(clean, clean[0])
    assert prefix_code(clean) and not prefix_code(constant)
    for r in "BA":
        assert all(starts(f, r) == wanted(x, r) for x, f in clean.items())
        assert any(starts(f, r) != wanted(x, r) for x, f in constant.items())
    assert not any(pair(example("blank", 0), 7, SITE[1]["H"]))
    assert pair(example("residual", 1), 7, SITE[1]["H"]) == (1, 0)
    assert starts(example("early", 1), "A") == [(6, 1)]
    assert starts(example("duplicate", 1), "A") == [(6, 1), (11, 1)]
    old = dict(histories=BOOK.copy(), L4=metrics, reversedAll22Q=True, boundary=True,
               K2=True, signedSpread=True, scorer=True)
    reference = hashlib.sha256(encoded(old)).hexdigest()
    assert reference == "ab8d92af8083cd3281cfdc9837b0c872f11c0967eeb2cc92bb08d3d984ee5061"
    assert len(BOOK) == 29
    return reference


def check_partial_operator():
    # In the inverse equation a zero fill of the missing operand would give 1.
    v = [1, 1, 0, 0, 0, 0, None]
    masked = equation(v)
    v[-1] = 3
    restored = equation(v)
    assert masked is None and restored == -2
    return dict(hidden=masked, restored=restored, operands=v)


def encoded(obj):
    return (json.dumps(obj, sort_keys=True, separators=(",", ":"))+"\n").encode()


def save(path, obj):
    with path.open("xb") as f:
        f.write(encoded(obj))


def usage():
    print(json.dumps(dict(peakKiB=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss,
                          attempts=len(BOOK))))


def empty_slice(t):
    f = {}
    for j, a in SITE.items():
        for labels, pattern in (("D", [1, 0, -1, 0]), ("RU", [0, -1, 0, 1, 0, 0]),
                                ("ST", [-1, 0, 0, 0, 1, 0])):
            w = j * pattern[t % len(pattern)]
            if w:
                f.update(dict.fromkeys((a[r] for r in labels), w))
    return f


def endpoint(case, x):
    a = SITE[x]
    lag, now = empty_slice(8), empty_slice(9)
    now[a["H"]] = x
    if case == "full":
        lag = {frame(x, p): row[0 if x == 1 else 1] for p, *row in TABLE}
        assert len(lag) == len(TABLE)
        lag = {p: w for p, w in lag.items() if w}
        count = 22 if x == 1 else 28
    else:
        lag[a["L"]] = 2*x
        if case == "small":
            now[a["K"]] = 2*x
            count = 9
        else:
            assert case == "omit"
            count = 8
    assert len(lag) + len(now) == count
    return lag, now


def verify_prefix(f, x, vacancy):
    for j, a in SITE.items():
        for r in PREFIX:
            expected = [0, -x, 0, x] if r == "H" and j == x else [
                y(vacancy, t, a[r]) for t in range(6, 10)]
            assert [y(f, t, a[r]) for t in range(6, 10)] == expected
        for t in (7, 8):
            assert g(sum(y(f, t, q) for q in faces(a["H"]))) == 0


def verify_use(f, x, erased=False):
    """Inputs in the order of the published firing rows, lag last."""
    rows = {}
    for j, a in SITE.items():
        h = x if j == x else 0
        b = 0 if erased else h
        for r, order, t, driver, clock, lag in (
                ("B", "HRACEF", 9, h, j, 0),
                ("A", "BSXVNM", 10, b, j, 0),
                ("A", "BSXVNM", 12, -b, -j, b)):
            p = a[r]
            assert {a[k] for k in order} == set(faces(p))
            v = [y(f, t, a[k]) for k in order] + [y(f, t-1, p)]
            assert v == [driver, clock, 0, 0, 0, 0, lag]
            raw = equation(v)
            assert raw == (driver if t < 12 else -2*b)
            if erased and r == "B":
                assert y(f, t+1, p) == 0
            else:
                assert y(f, t+1, p) == raw
            if driver and t < 12:
                assert equation([driver, 0] + v[2:]) == 0
                if r == "A":
                    assert equation(v[:2] + [0] + v[3:]) == raw
                    assert equation([0] + v[1:]) == equation([0, clock, 0] + v[3:]) == 0
            rows[f"{r}{t+1}/{j}"] = v
        side = inputs(f, 10, a["X"])
        assert side[-1] == 0 and sorted(side[:6]) == sorted([h] + [0]*5)
        assert y(f, 10, a["X"]) == equation(side) == 0
        assert [y(f, t, a["B"]) for t in range(10, 14)] == [b, 0, -b, 0]
        assert [y(f, t, a["A"]) for t in range(10, 14)] == [0, b, 0, -2*b]
    for r in "BA":
        assert starts(f, r, since=7) == wanted(0 if erased else x, r)
    return rows


def changed(f, vacancy, t):
    return {p for p in f[t].keys() | vacancy[t].keys() if y(f, t, p) != y(vacancy, t, p)}


def protected(t, p):
    return sum(p) > max(t, 0)


def cost(f, vacancy):
    """Each array is indexed by cut 0..13. Site classes count changed slots."""
    rows = []
    for t in range(14):
        diffs = [p for s in (t-1, t) for p in changed(f, vacancy, s)]
        rows.append((len(f[t-1])+len(f[t]), len(f[t-1].keys() | f[t].keys()),
                     len(diffs), sum(p in ZONE for p in diffs),
                     sum(sum(p) <= 0 for p in diffs)))
    keys = ("occupiedSlots", "occupiedSites", "changedSlots", "onReceiver", "onSourceSide")
    return dict(zip(keys, zip(*rows)))


def role(p):
    tags = [f"{r}{j:+}" for j, a in SITE.items() for r in a if p == a[r]]
    return ",".join(tags) if tags else "exterior"


def report(f, vacancy):
    active = {f"{r}{j:+}": pair(f, 0, a[r]) for j, a in SITE.items() for r in RECEIVER
              if any(pair(f, 0, a[r]))}
    return dict(initialOccupied=active, starts={r: starts(f, r) for r in "BA"},
                cost=cost(f, vacancy))


def conflicts(f, v):
    for t in range(-1, 10):
        for p in sorted(changed(f, v, t)):
            if protected(t, p):
                yield t, p, y(v, t, p), y(f, t, p)


def release(key, f, v, out):
    counts = dict.fromkeys(range(-1, 10), 0)
    for t, p, expected, actual in conflicts(f, v):
        counts[t] += 1
        out.write("\t".join(map(str, (key, t, *p, role(p), expected, actual)))+"\n")
    return dict(outsideReachBySlice=counts, offSource=counts[-1]+counts[0],
                releaseMatches=not (counts[-1] or counts[0]))


def snapshot(fs):
    return {k: [[[*p, m[p]] for p in sorted(m)] for _, m in sorted(f.items())]
            for k, f in fs.items()}


def load(root):
    data = json.loads((root/"history.json").read_bytes())
    cache = json.loads((root/"cache.json").read_bytes())
    fs = {k: {t: {tuple(p): w for *p, w in row} for t, row in enumerate(rows, -1)}
          for k, rows in cache.items()}
    assert data["controls"]["allPassed"]
    for k, f in fs.items():
        assert digest(f) == data["hashes"][k]
    return data, fs


def main(root):
    root.mkdir()
    _, fixed = window()  # Before any inversion, independent of observed values
    cal = calibration()
    hidden = check_partial_operator()
    # Test for a late start after erasing the bridges on the omitted-K fixture.
    late = {}
    vacancy = recover("vacancy", empty_slice(8), empty_slice(9))
    assert all(vacancy[t] == empty_slice(t) for t in vacancy)
    verify_prefix(vacancy, 0, vacancy)
    verify_use(vacancy, 0)
    assert all(not starts(vacancy, r) for r in "BA")
    for x in SIGNS:
        f = recover(f"omit{x}", *endpoint("omit", x))
        verify_prefix(f, x, vacancy)
        erased = edit(f"omitErase{x}", f, 10, "B", vacancy)
        local = {r: starts(erased, r, since=7) for r in "BA"}
        assert local == dict(B=[(12, x)], A=[(13, x)])
        late[str(x)] = dict(local=local, original={r: starts(f, r) for r in "BA"},
                            afterErase={r: starts(erased, r) for r in "BA"})

    fs = dict(vacancy=vacancy)
    details = dict(vacancy=report(vacancy, vacancy))
    for case in CASES:
        triplet = {0: vacancy}
        for x in SIGNS:
            key = f"{case}{x}"
            f = recover(key, *endpoint(case, x))
            verify_prefix(f, x, vacancy)
            rows = verify_use(f, x)
            fs[key] = triplet[x] = f
            details[key] = dict(report(f, vacancy), firingInputs=rows)
        assert prefix_code(triplet)

    # The two examples supply identical holder pairs. Reuse one transfer per sign.
    for x in SIGNS:
        key = f"transfer{x}"
        assert all(pair(fs[f"small{x}"], 9, a["H"]) == pair(fs[f"full{x}"], 9, a["H"])
                   for a in SITE.values())
        f = edit(key, vacancy, 9, "H", fs[f"small{x}"])
        rows = verify_use(f, x)
        details[key] = dict(report(f, vacancy), firingInputs=rows)

    assert len(BOOK) == 40 and all(BOOK.values())
    controls = dict(previousControlSHA256=cal, inverse=hidden, omittedKAfterErase=late,
                    vacancyCycle=True, signedPrefixAndUse=True, roundTrips=True, allPassed=True)
    with (root/"outside.tsv").open("x", encoding="ascii", newline="") as out:
        out.write("history\tslice\ti\tj\tk\troles\tvacancy\tactual\n")
        for key, f in fs.items():
            details[key].update(release(key, f, vacancy, out))
    eligible = {c: all(details[f"{c}{x}"]["releaseMatches"] for x in SIGNS) for c in CASES}
    data = dict(hashes=BOOK, controls=controls, cases=details, eligible=eligible,
                window=sorted(fixed), attempts=len(BOOK))
    save(root/"cache.json", snapshot(fs))
    save(root/"history.json", data)
    print(json.dumps(dict(eligible=eligible)))
    usage()


if __name__ == "__main__":
    main(Path(sys.argv[1]))
