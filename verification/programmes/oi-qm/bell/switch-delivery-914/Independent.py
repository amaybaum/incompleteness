"""Independent F4 reproduction from the registration and the stipulated rule.

Pass the directory containing the 31 author files as the sole argument.
Run with assertions enabled. Deterministic JSON on stdout, progress on stderr.
No code or cached state from the author implementation enters the calculation.
"""
import csv
import hashlib
import json
import os
import resource
import signal
import sys
from collections import Counter, defaultdict
from itertools import combinations, product
from pathlib import Path
from time import perf_counter

start = perf_counter()
signal.alarm(65)
if not __debug__:
    raise RuntimeError("assertions required")
assert len(os.sched_getaffinity(0)) == 1
assert 0 < resource.getrlimit(resource.RLIMIT_AS)[0] <= 524288 * 1024
root = Path(sys.argv[1])
output = {}
bits = (0, 1)
sites = range(80)
ticks = range(19)
layouts = (19, 20)
port = dict(A=16, B=0)
strip = dict(A=(16, 17, 18, 19, 20), B=(78, 79, 0))


def progress(stage):
    print(stage, "elapsed", perf_counter() - start, "peak_KiB",
          resource.getrusage(resource.RUSAGE_SELF).ru_maxrss, file=sys.stderr, flush=True)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_rows(name):
    with (root / (name + ".tsv")).open(encoding="utf8", newline="") as f:
        yield from csv.DictReader(f, delimiter="\t")


def word(numbers):
    return "".join(map(str, numbers))


def csvword(items):
    return ",".join(map(str, items)) or "-"


def check(row, **fields):
    for field, value in fields.items():
        expect = str(int(value) if isinstance(value, bool) else value)
        assert row[field] == expect, (field, expect, row)


def verify_manifest():
    names = """
    ACCESS.md ADMISSION.md CONTROLS.md REGISTER.md REPLAY.md RESULT.md SCOPE.md
    atoms.tsv clocks.tsv contacts.tsv control-traces.tsv controls.json controls.py
    counts.tsv cubes.tsv decisions.json evidence.py histories.py hits.tsv laws.tsv
    matched.tsv mechanism.py paths.tsv ring.py source.tsv toggles.tsv traces-A.tsv
    traces-C19.tsv traces-C20.tsv traces-I.tsv trial.py
    """.split()
    records = []
    for name in sorted(names):
        b = (root / name).read_bytes()
        s = hashlib.sha1(b"blob %d\0" % len(b) + b).hexdigest()
        records.append(f"{s}  verification/programmes/oi-qm/bell/switch-delivery-914/{name}\n")
    digest = sha("".join(records).encode())
    assert digest == "b9442348d4b52d7d3e8e1bace6b9aba575d3069aa435b14eb91a8b1b59264ad9"
    output["manifest"] = {"files": len(records), "sha256": digest}


# A history contains one (lag, current, address) triple for each absolute tick.
# Use the identity returned = near + [near == 0] * far before any intervention.
def vector(entries):
    return bytes(entries.get(i, 0) % 4 for i in sites)


runs = {}
digests = {}
steps = Counter()


def evolve(label, begin, end, lag, cur, override=255):
    assert label not in runs and len(runs) < 2572 and 0 <= begin < end <= 18
    assert len(lag) == len(cur) == 80
    assert override == 255 or (label.startswith("I") and override in (15, 16))
    h = {}
    data = bytearray([begin, end, override])
    for t in range(begin, end):
        right = cur[1:] + cur[:1]
        far = cur[2:] + cur[:2]
        at = bytearray((i + (2 if r == 0 else 1)) % 80 for i, r in enumerate(right))
        payload = bytearray(r + (r == 0) * f for r, f in zip(right, far))
        if t == 3 and override != 255:
            at[14] = override
            payload[14] = cur[override]
        nxt = bytes((cur[i - 1] + payload[i] - lag[i]) & 3 for i in sites)
        carry = cur
        # Independently resolve indices from the outgoing copy and invert.
        for i in sites:
            j = (i + 1) % 80
            if not carry[j]:
                j = (j + 1) % 80
            if i == 14 and t == 3 and override != 255:
                j = override
            assert at[i] == j and payload[i] == carry[j]
            assert (carry[i - 1] + carry[j] - nxt[i]) % 4 == lag[i]
        h[t] = lag, cur, bytes(at)
        data.extend(b"".join(h[t]))
        lag, cur = carry, nxt
    h[end] = lag, cur, b""
    data.extend(lag + cur)
    runs[label] = h
    digests[label] = (begin, end, override, sha(data))
    steps[label[0]] += end - begin
    return h


def verify_traces(names, labels):
    known = set()
    for name in names:
        for row in read_rows(name):
            label = row["id"]
            assert label in labels and label not in known
            known.add(label)
            first, last, override, code = digests[label]
            check(row, first=first, last=last, override=override, sha256=code)
            # Unpack each nibble into two residues independently of the hash.
            h = runs[label]
            fields = h[first][0] + b"".join(c for p, c, j in h.values())
            assert len(fields) == 2 * len(row["fields"])
            for i, digit in enumerate(row["fields"]):
                assert divmod(int(digit, 16), 4) == (fields[2*i], fields[2*i + 1])
    assert labels == known
    return sha("".join(f"{k} {digests[k][3]}\n" for k in sorted(known)).encode())


def pair(h, t, i):
    p, c, _ = h[t]
    return p[i], c[i]


def operands(h, t, i, edit=None):
    p, c, indices = h[t]
    j = indices[i] if edit is None else edit
    l, n, r = c[i - 1], c[(i + 1) % 80], c[j]
    new = (l + r - p[i]) % 4
    if edit is None:
        assert new == h[t + 1][1][i]
    return p[i], l, n, j, r, new


def delta(u, v):
    return tuple((b - a) % 4 for a, b in zip(u, v))


def contrast(a, b, t, site):
    return delta(pair(a, t, site), pair(b, t, site))


def chain(a, b, due):
    flags = []
    for d in range(8):
        t, i = due + d, 14 - 2*d
        x, y = operands(a, t, i), operands(b, t, i)
        ok = (x[:2] == y[:2] and x[2:4] == y[2:4] == (0, i + 2)
              and delta(x[4:], y[4:]) == (1, 1))
        flags.append(int(ok))
    return word(flags)


def split(vals):
    # All four parallel edges in each of the three block directions.
    masks = [word(int(vals[j] != vals[j | axis]) for j in range(8) if not j & axis)
             for axis in (4, 2, 1)]
    active = "".join(k for k, m in zip("SNR", masks) if "1" in m) or "-"
    distinct = vals[0] != vals[7]
    matches = {j for j in range(1, 7) if distinct and vals[j] == vals[7]}
    return dict(edges=csvword(masks), active=active, moves=distinct,
                restored=distinct and vals[3] == vals[0], transfer=4 in matches,
                competitor=3 in matches, N=2 in matches, R=1 in matches,
                both_needed=3 in matches and not matches.intersection((1, 2)),
                redundant={3, 4} <= matches, switch_only=active == "S")


def classify(left, right):
    p, q = Counter(left), Counter(right)
    assert sum(p.values()) == sum(q.values()) > 0
    return "E" if p == q else ("S" if p.keys() & q.keys() else "D")


def controls():
    zero = bytes(80)
    for s, n in product(bits, repeat=2):
        base = vector({16: s, 15: n})
        evolve(f"T{s}{n}", 3, 11, zero, base)
        evolve(f"G{s}{n}", 4, 11, zero, vector({16: s, 0: n}))
    for s in bits:
        evolve(f"H{s}", 3, 11, vector({40: 1}), vector({16: s}))
        evolve(f"B{s}", 0, 18, vector({0: -s}), zero)
    record = json.loads((root / "controls.json").read_bytes())
    code = verify_traces(["control-traces"], set(runs))
    assert code == record["collection_sha256"]
    assert sum(steps.values()) * 80 == record["checked_reads"] == 8960
    table = {}
    for s, n in product(bits, repeat=2):
        k = f"T{s}{n}"
        h = runs[k]
        row = operands(h, 3, 14)
        j = 16 - n
        assert row == (0, 0, n, j, s | n, s | n)
        assert operands(h, 3, 14, j) == row
        flip = operands(h, 3, 14, 31 - j)[4:]
        assert flip == (s & n, s & n)
        assert list(flip) == record["contact"][k]["flip"]
        assert list(row) == record["contact"][k]["row"]
        assert list(row[4:]) == record["contact"][k]["sham"]
        table[k] = [j, *row[4:], *flip]
    for a, b in (("H0", "H1"), ("T00", "T10")):
        assert chain(runs[a], runs[b], 3) == "11111111"
        for t in range(3, 12):
            assert contrast(runs[a], runs[b], t, 0) == (0, int(t == 11))
    for s in bits:
        a, b = runs[f"H{s}"], runs[f"T{s}0"]
        for t in range(3, 11):
            i = 14 - 2*(t - 3)
            assert operands(a, t, i) == operands(b, t, i)
        assert all(pair(a, t, 0) == pair(b, t, 0) for t in range(3, 12))
        for j, ka, kb in [(0, f"G0{s}", f"G1{s}"), (16, f"G{s}0", f"G{s}1")]:
            assert all(pair(runs[ka], t, j) == pair(runs[kb], t, j) for t in range(4, 12))
            assert not any((16 - j + d) % 80 == j for d in range(-14, 8))
    a, b = runs["B0"], runs["B1"]
    for i in range(18):
        assert all(pair(a, t, i) == pair(b, t, i) for t in range(1, i + 1))
        assert contrast(a, b, i + 1, i) == (0, 1)
        if i:
            assert delta(operands(a, i, i)[:3], operands(b, i, i)[:3]) == (0, 1, 0)
    first_current = next(t for t in ticks if a[t][1][0] != b[t][1][0])
    arrival = next(t for t in ticks if pair(a, t, 16) != pair(b, t, 16))
    assert arrival == 17 and arrival - first_current == dist(0, 16)
    assert arrival - 1 - first_current == dist(0, 15)
    assert not arrival < first_current + dist(0, 16)
    for ka, kb, center in (("T00", "T10", 16), ("T00", "T01", 15),
                           ("T10", "T11", 15), ("T01", "T11", 16),
                           ("H0", "H1", 16), ("T00", "H0", 40), ("T10", "H1", 40),
                           ("G00", "G01", 0), ("G10", "G11", 0),
                           ("G00", "G10", 16), ("G01", "G11", 16), ("B0", "B1", 0)):
        h, g = runs[ka], runs[kb]
        for t in h:
            radius = t - min(h)
            for i in sites:
                if pair(h, t, i) != pair(g, t, i):
                    assert (center-i) % 80 <= 2*radius or (i-center) % 80 <= radius
    cls = []
    for rule in (lambda s, n: s, lambda s, n: n, lambda s, n: s | n, lambda s, n: 0):
        u = split([(0, rule(s, n)) for s, n, r in product(bits, repeat=3)])
        cls.append((u["active"], u["redundant"]))
    assert cls == [("S", False), ("N", False), ("SN", True), ("-", False)]
    l, r = [(i, i) for i in bits], [(i, 1-i) for i in bits]
    tests = [classify([a[i] for a in l], [b[i] for b in r]) for i in bits]
    tests.extend([classify(l, r), classify(l, l), classify([0, 1], [1, 2]),
                  classify([0, 1], [1, 0])])
    assert word(tests) == "EEDESE"
    assert len(runs) == 12
    output["controls"] = dict(sha256=code, site_checks=8960, contact=table, cubes=cls,
                              laws=word(tests), front_at_16=arrival, passed=True)
    progress("12 controls passed")


def label(L, z, x, y, u, v):
    return f"A{L}{z:x}{x}{y}{u}{v}"


def programs():
    return product(layouts, range(16), bits, bits, bits, bits)


def contexts():
    return product(layouts, range(16), bits, bits, bits)


def ends(L, z, x, y, v):
    return [label(L, z, x, y, u, v) for u in bits]


def programmed():
    prior = set(runs)
    for L, z, x, y, u, v in programs():
        k = label(L, z, x, y, u, v)
        p = vector({8: z // 4, 16: -x, 0: -y, L: -u, 78: -v})
        c = vector({8: z % 4})
        h = evolve(k, 0, 18, p, c)
        assert pair(h, 0, 8) == divmod(z, 4) and pair(h, 0, 39-L) == (0, 0)
        for i, t in product((16, 0), (9, 11)):
            assert h[t + 1][0][i] == h[t][1][i]
        if L == 20 and u == 0:
            assert h == runs[label(19, z, x, y, u, v)]
    for L, z, x, y, v in contexts():
        ids = ends(L, z, x, y, v)
        key = ids[0][1:6] + str(v)
        cut = [runs[k][3] for k in ids]
        for i, j, k in product(bits, repeat=3):
            p = cut[k][0]
            c = bytearray(cut[k][1])
            c[16] = cut[i][1][16]
            c[15] = cut[j][1][15]
            if i == j == k:
                assert (p, c) == cut[k][:2]
            else:
                evolve(f"C{key}{i}{j}{k}", 3, 13, p, bytes(c))
    for L, z, x, y, v in contexts():
        ids = ends(L, z, x, y, v)
        key = ids[0][1:6] + str(v)
        for u in bits:
            a = runs[ids[u]]
            change = runs[ids[1-u]][3][2][14]
            h = evolve(f"I{key}{u}", 3, 13, *a[3][:2], change)
            assert h[3][:2] == a[3][:2]
            assert operands(h, 3, 14) == operands(a, 3, 14, change)
            assert all(h[3][2][s] == a[3][2][s] for s in sites if s != 14)
    main = set(runs) - prior
    sizes = Counter(k[0] for k in main)
    assert sizes == {"A": 512, "C": 1536, "I": 512}
    code = verify_traces(["traces-A", "traces-C19", "traces-C20", "traces-I"], main)
    record = json.loads((root / "decisions.json").read_bytes())
    audit = record["audit"]
    assert code == audit["collection_sha256"]
    assert sum(steps[x] for x in sizes) == audit["steps"] == 29696
    for file, expected in audit["sha256"].items():
        assert sha((root / file).read_bytes()) == expected
    output["programmed"] = dict(sha256=code, sizes=sizes, site_checks=80*audit["steps"],
                                total_histories=len(runs), diagonal_matches=512,
                                copies=2048, layout_matches=128)
    progress("autonomous, crossed and index traces matched")
    return record


def edge_list(a, b, t, slot, i, changed):
    """Outgoing edges in a single endpoint graph. Return (role,slot,site)."""
    if slot == 0:
        yield "D", 1, i
    else:
        yield "P", 0, i
        yield "L", 1, (i + 1) % 80
        for distance in (1, 2):
            m = (i - distance) % 80
            _, x, ax = a[t]
            _, y, bx = b[t]
            if changed and x[ax[m]] == y[bx[m]]:
                continue
            if distance == 1 and (not changed or ax[m] != bx[m]):
                yield "S", 1, m
            if ax[m] == i:
                yield ("N" if distance == 1 else "F"), 1, m


def graph(a, b, launch, src, due, mode, changed):
    """All reachable slots and all path words ending at the opposite port.

    Retain every viable path in this endpoint graph. The remaining-time bound
    uses the full stencil, before testing the actual addresses. No cross-graph
    concatenation, including at selectors present on both sides.
    """
    target, horizon = 16-src, due + 8
    team = [(0, launch, "")]
    if mode == 2 and launch == src:
        team = []
    for t in range(horizon):
        other = []
        for old, pos, path in team:
            for role, field, i in edge_list(a, b, t, old, pos, changed):
                if mode == 2 and i == src:
                    continue
                if mode == 1 and (t+1, field, i) == (due, 1, src):
                    continue
                if changed and a[t+1][field][i] == b[t+1][field][i]:
                    continue
                dt = horizon-t-1
                if (target-i) % 80 > dt and (i-target) % 80 > 2*dt:
                    continue
                other.append((field, i, path + role))
        team = other
    return [{p for f, i, p in team if f == slot and i == target} for slot in bits]


def routes(a, b, launch, src, due, row):
    flags = {}
    paths = {}
    for changed, mode, u in product(bits, range(3), bits):
        h, g = (a, b) if u == 0 else (b, a)
        got = graph(h, g, launch, src, due, mode, changed)
        key = ("v" if changed else "g") + str(mode) + str(u)
        w = row[key].split("/")
        assert len(w) == 2
        for j in bits:
            assert w[j] in (got[j] or {"-"}), (row, key, j, got)
        flags[key] = any(got)
        if changed and mode == 2:
            paths[u] = sorted(got[1])
    return (flags["g10"] or flags["g11"], flags["g20"] or flags["g21"],
            flags["v10"] or flags["v11"], paths)


def offsets(h, due):
    return word(h[due+d][2][14-2*d] - (14-2*d) for d in range(8))


def hit_inputs(row, a, b, t, i, first, stop):
    check(row, repeat=t != first, after_commit=t > stop)
    x = operands(a, t-1, i)
    y = operands(b, t-1, i)
    for s, seq in enumerate([x, y]):
        assert tuple(int(row[k+str(s)]) for k in ("p", "l", "n", "j", "r", "out")) == seq
    d = delta(x, y)
    check(row, dl=d[1], dr=d[4], dp=d[0])
    assert (d[1] + d[4] - d[0]) % 4 == d[5] == 1


def changes(a, b, launch):
    fields, n, j, r = {}, 0, 0, 0
    for t in ticks:
        cells = set()
        for slot in bits:
            p, q = a[t][slot], b[t][slot]
            for i in sites:
                if p[i] != q[i]:
                    cells.add(i)
                    n += 1
                    # At 0 the sole difference is a lag. Each changed current
                    # has at most t-1 spatial steps. A copy costs another tick.
                    d = max(0, t - (2 - slot))
                    assert (launch-i) % 80 <= 2*d or (i-launch) % 80 <= d
                    if t == 0:
                        assert slot == 0 and i == launch
        fields[t] = cells
        if t < 18:
            x, y = a[t][2], b[t][2]
            for i in sites:
                if x[i] != y[i]:
                    j += 1
                    r += a[t][1][x[i]] != b[t][1][y[i]]
    assert fields[0] == {launch}
    return fields, n, j, r


def use(a, b, t, i):
    x, y = operands(a, t+1, i), operands(b, t+1, i)
    assert x[0] == a[t][1][i] and y[0] == b[t][1][i]
    dp, dl, _, _, dr, net = delta(x, y)
    assert net == (dl+dr-dp) % 4
    swapped = [(x[1] + x[4] - y[0]) % 4, (y[1] + y[4] - x[0]) % 4]
    sensitive = x[5] != swapped[0] and y[5] != swapped[1]
    assert sensitive == bool(dp)
    fields = dict(acquired=dp, left=dl, selected=dr, lag=dp, net=net, swapped=word(swapped),
                  sensitive=sensitive, cancelled=sensitive and net == 0,
                  consequential=sensitive and net != 0)
    return fields, [list(x), list(y)]


def table(name, *keys):
    data = {}
    for row in read_rows(name):
        k = tuple(row[x] for x in keys)
        assert k not in data
        data[k] = row
    return data


def contrasts(record):
    tab = table("toggles", "a", "bit")
    path = table("paths", "a", "bit")
    hit = table("hits", "a", "bit", "tick")
    result, actions = {}, {}
    counts = defaultdict(Counter)
    for L, z, x, y, u, v in programs():
        left = label(L, z, x, y, u, v)
        for n, bit in enumerate("xyuv"):
            if left[4+n] != "0":
                continue
            right = left[:4+n] + "1" + left[5+n:]
            a, b = runs[left], runs[right]
            launch, src = (16, 0, L, 78)[n], (16, 0, 16, 0)[n]
            due = (1, 1, 3, 3)[n]
            target, commit = 16-src, due+8
            arr, slots, addresses, sharp = changes(a, b, launch)
            before = all(not (arr[t] & set(range(17))) for t in range(1, due))
            inside = sorted((arr[due] & set(range(17))) - {src})
            outside = sorted(arr[due] - set(range(17)))
            ds = [contrast(a, b, t, src) for t in ticks]
            hits = [t for t in ticks if ds[t] == (0, 1)]
            assert hits and hits[0] >= due
            for t in hits:
                hit_inputs(hit.pop((left, bit, str(t))), a, b, t, src, hits[0], commit)
            timely = due in hits
            clean = timely and before and not inside
            first = lambda ids: next((t for t in ticks if arr[t].intersection(ids)), "-")
            answer = contrast(a, b, commit, target)
            prefix = all(target not in arr[t] for t in range(commit))
            hypothesis = src == 16 and timely and all(i % 80 not in arr[due] for i in range(-8, 16))
            links = chain(a, b, due) if src == 16 else "-"
            passed = links == "11111111" and prefix and answer == (0, 1) and timely
            bypass, skipping, active, paths = routes(a, b, launch, src, due, path.pop((left, bit)))
            act, inputs = use(a, b, commit, target)
            row = tab.pop((left, bit))
            check(row, b=right, source=launch, port=src, due=due,
                  dp=word(p for p, c in ds), dc=word(c for p, c in ds),
                  due_pair=word(ds[due]), hits=csvword(hits), timely=timely,
                  early=hits[0]<due, multiple=len(hits)>1, later="-" if timely else hits[0],
                  wrong=ds[due][1] in (2, 3), zero=ds[due][1]==0, lag_fault=ds[due][0]!=0,
                  clean=clean, before=before, clear=not inside, extra=csvword(inside),
                  outside=csvword(outside), slots=slots, addresses=addresses, sharp=sharp,
                  first_local=first([src]), first_remote=first([target]),
                  Astrip=first(strip["A"]), Bstrip=first(strip["B"]),
                  at9=word(ds[9]), remote9=word(contrast(a, b, 9, target)), prefix=prefix,
                  answer=word(answer), unit=answer==(0, 1), hypothesis=hypothesis,
                  chain=passed, bypass=bypass, skips_port=skipping, changed_bypass=active, **act)
            if src == 16:
                check(row, far=links)
            if bit == "u":
                assert (timely and L == 19 and inside == [15]) or (L == 20 and not inside)
                assert hits[0] == (5 if x == 1 and L == 20 else 3)
                assert first(strip["B"]) == "-" or first(strip["B"]) > 9
            if bit == "v":
                assert first(strip["A"]) == "-"
            result[left, bit] = dict(timely=timely, clean=clean, unit=answer==(0, 1),
                                     answer=word(answer), chain=passed, bypass=bypass,
                                     active=active, paths=paths, use=act["consequential"])
            totals = counts[f"{L}{bit}"]
            totals.update(dict(count=1, timely=timely, clean=clean, early=hits[0]<due,
                               recovered_late=not timely, multiple=len(hits)>1,
                               repeats=len(hits)-1, after=sum(t>commit for t in hits[1:]),
                               chain=passed, cut_hypotheses=hypothesis, unit=answer==(0, 1),
                               bypass=bypass, changed_bypass=active, skips_port=skipping,
                               distinct9=ds[9]!=(0, 0), cancelled=act["cancelled"],
                               net_changed=act["net"]!=0, consequential=act["consequential"]))
            if act["sensitive"]:
                actions[left+bit] = dict(operands=inputs, **act)
    assert not tab and not path and not hit and len(result) == 1024
    for name, got in counts.items():
        saved = record["contrast"][name[:2]][name[2]]
        for k, value in got.items():
            if k in saved:
                assert saved[k] == value, (name, k, got)
    output["single_toggles"] = counts
    output["uses"] = actions
    progress("all toggles, graph witnesses, hits and lag swaps checked")
    return result


def contact(h):
    return dict(contact=operands(h, 3, 14)[4], F=word(pair(h, 11, 0)),
                lag=h[12][0][0], net=h[13][1][0])


def cubes(result, record):
    cells = table("contacts", "key", "cell")
    tab = table("cubes", "key")
    summary, examples, statuses = {}, {}, {}
    counts = defaultdict(Counter)
    mask_counts = defaultdict(Counter)
    fixed_near = Counter()
    for L, z, x, y, v in contexts():
        s = str(L)
        ends_here = ends(L, z, x, y, v)
        a, b = ends_here
        key = a[1:6]+str(v)
        row = tab.pop((key,))
        paths = result[a, "u"]
        observed = []
        for cell in [f"{i:03b}" for i in range(8)] + ["I0", "I1"]:
            if cell in ("000", "111"):
                trace = ends_here[int(cell[0])]
            elif cell[0] == "I":
                trace = "I" + key + cell[1]
            else:
                trace = "C" + key + cell
            h = runs[trace]
            obs = contact(h)
            observed.append(obs)
            line = cells.pop((key, cell))
            p, l, n, j, r, out = operands(h, 3, 14)
            q, m, near, idx, ret, net = operands(h, 12, 0)
            check(line, trace=trace, switch=h[3][1][16], p=p, l=l, n=n, j=j, r=r, out=out,
                  lag11=obs["F"][0], current11=obs["F"][1], p12=q, l12=m, n12=near,
                  j12=idx, r12=ret, out13=net)
            assert obs["lag"] == int(obs["F"][1]) == q
        diagnostics = {}
        for column in ("contact", "F", "lag", "net"):
            values = [u[column] for u in observed[:8]]
            info = split(values)
            check(row, **{column: csvword(values)})
            check(row, **{column+"_"+k: v0 for k, v0 in info.items()})
            diagnostics[column] = info
            mask_counts[s+column][info["active"]] += 1
        ix = {}
        for field in ("contact", "F", "lag", "net"):
            ix[field] = word(int(observed[7*i][field] != observed[8+i][field]) for i in bits)
        g, h = runs[a], runs[b]
        addr = g[3][2][14] != h[3][2][14]
        returned = observed[0]["contact"] != observed[7]["contact"]
        if g[3][2][14] == h[3][2][14] == 15 and returned:
            fixed_near[s] += 1
            assert observed[0]["F"] == observed[7]["F"]
        for u, which in enumerate([g, h]):
            S = x+u if L == 19 else (x or u)
            N = 2*x+u if L == 19 else 2*x
            assert (which[3][1][16], which[3][1][15]) == (S, N)
            assert all(which[t][:2] == runs["I"+key+str(u)][t][:2] for t in range(3, 14))
        f = diagnostics["F"]
        eligible = paths["unit"] and paths["timely"]
        transferred = f["transfer"]
        tracer = any(paths["paths"].values())
        mimic = eligible and f["competitor"] and tracer
        address_effect = addr and returned and tracer and "1" in ix["F"]
        exclusive = (eligible and paths["clean"] and paths["chain"] and f["switch_only"]
                     and not paths["bypass"] and all(ix[q] == "00" for q in ("contact", "F")))
        if not eligible:
            status = "ineligible"
            assert f["active"] == "-"
        elif mimic:
            status = "imitated"
            # The winning changed graph must carry an actual payload along
            # 19,17,15,...,1,0. N via 13 uses a far edge, then a near edge at 0.
            assert "D"+"F"*9+"N" in paths["paths"][1]
            assert f["N"] and not f["R"] and transferred and not exclusive
            for d in range(9):
                assert operands(h, 1+d, 17-2*d) == (0, 0, 0, 19-2*d, 1, 1)
            assert operands(h, 10, 0)[3:] == (1, 1, 1)
        else:
            assert f["restored"] and not f["competitor"] and exclusive
            status = "restoration_refutes"
            for d in range(10):
                i = 18-2*d
                assert h[1+d][2][i] == g[1+d][2][i] == i+2
                assert delta(operands(g, 1+d, i), operands(h, 1+d, i)) == (0, 0, 0, 0, 1, 1)
        # Each companion check is its own toggle with all remaining bits fixed.
        others = {}
        for bit in "xyv":
            at = 4 + "xyuv".index(bit)
            ids = [k[:at] + "0" + k[at+1:] for k in ends_here]
            others[bit] = [result[k, bit] for k in ids]
        due = {k+"_due": word(int(w["timely"]) for w in val) for k, val in others.items()}
        companion = all(values == "11" for values in due.values())
        first = word(int(w["unit"]) for w in others["x"])
        uses = word(int(w["use"]) for w in others["x"])
        both = word(int(eligible and companion and w["unit"] and w["use"]) for w in others["x"])
        chains = word(int(both[i]=="1" and paths["chain"] and w["chain"])
                      for i, w in enumerate(others["x"]))
        flags = dict(address=addr, returned=returned, imitation=mimic, exclusive=exclusive,
                     traced=tracer, index_effect=address_effect, companion=companion,
                     both_all=both=="11", both_chain_all=chains=="11",
                     both_uses=both=="11" and paths["use"],
                     exclusive_reuse=exclusive and chains=="11")
        check(row, a=a, b=b, eligible=eligible, status=status, ix=ix["F"], ix_lag=ix["lag"],
              ix_net=ix["net"], first=first, first_use=uses, both=both, both_chains=chains,
              **flags, **due)
        counts[s].update(flags)
        result[a, "u"]["imitation"] = mimic
        statuses[a] = (status, exclusive)
        if eligible:
            assert diagnostics["net"]["R"] and paths["use"]
            examples[key] = dict(status=status, natural=ends_here, observations=observed,
                                 no_port_paths=paths["paths"], ix=ix, both=both,
                                 both_chains=chains, **flags)
    assert not cells and not tab
    for s, values in counts.items():
        ref = record["contrast"][s]["primary"]
        assert sum(1 for k in examples if k.startswith(s)) == ref["eligible"]
        assert all(ref["all"][k] == v for k, v in values.items())
        assert ref["decision"] == ("yes" if values["imitation"] else "no")
        for q in ("F", "lag", "net"):
            assert mask_counts[s+q] == ref[q+"_active"]
        summary[s] = dict(values, fixed_near_change=fixed_near[s])
    output["eligible"] = examples
    output["blocks"] = summary
    output["edge_activity"] = mask_counts
    return statuses


def match(result, statuses, record):
    pairings = table("matched", "key")
    changes_ab = Counter()
    for z, x, y, v in product(range(16), bits, bits, bits):
        key = f"19{z:x}{x}{y}{v}"
        row = pairings.pop((key,))
        data = {}
        for L in layouts:
            a, b = ends(L, z, x, y, v)
            h = runs[b]
            data[L] = dict(j=h[3][2][14], S=h[3][1][16], N=h[3][1][15],
                           path=offsets(h, 3), answer=word(pair(h, 11, 0)), net=h[13][1][0],
                           status=statuses[a][0], exclusive=statuses[a][1])
            check(row, **{q+str(L): w for q, w in data[L].items()})
        h, g = (runs[label(L, z, x, y, 1, v)] for L in layouts)
        front = csvword(i for i in sites if pair(h, 3, i) != pair(g, 3, i))
        assert h[0][0] != g[0][0]
        check(row, first=0, front=front)
        for q, k in zip(("j", "S", "path", "answer", "net"),
                        ("index", "switch", "path", "answer", "net")):
            changes_ab["changed_"+k] += data[19][q] != data[20][q]
    assert not pairings and changes_ab == record["contrast"]["paired"]
    source = table("source", "a", "bit")
    counts = defaultdict(Counter)
    for (a, bit), case in result.items():
        if bit not in "xu":
            continue
        zero = a[:3] + "0" + a[4:]
        base = result[zero, bit]
        i, due = (4, 1) if bit == "x" else (6, 3)
        def routes_of(k):
            b = k[:i] + "1" + k[i+1:]
            return offsets(runs[k], due)+"/"+offsets(runs[b], due)
        path, blank = routes_of(a), routes_of(zero)
        flags = dict(changed_route=path!=blank, changed_answer=case["answer"]!=base["answer"],
                     opened=case["chain"] and not base["chain"],
                     closed=base["chain"] and not case["chain"],
                     new_unit=case["unit"] and not base["unit"],
                     lost_unit=base["unit"] and not case["unit"],
                     preserved_unit=case["unit"] and base["unit"],
                     new_imitation=case.get("imitation", False) and not base.get("imitation", False),
                     lost_imitation=base.get("imitation", False) and not case.get("imitation", False))
        check(source.pop((a, bit)), zero=zero, here=path, blank=blank, answer=case["answer"],
              zero_answer=base["answer"], **flags)
        counts[a[1:3]+bit].update(flags)
    assert not source
    for k, val in counts.items():
        assert val == record["contrast"][k[:2]][k[2]]["source"]
    output["source"] = counts
    output["matched"] = changes_ab
    progress("256 cubes, all contacts, companion, source and layout comparisons checked")


def atoms(h, wing):
    """Use literal ordered tuples. Commands, schedule and strip are fixed per context."""
    p = tuple(pair(h, t, port[wing]) for t in ticks)
    par = tuple(c % 2 for _, c in p)
    w = tuple(tuple(pair(h, t, i) for i in strip[wing]) for t in ticks)
    reads = tuple(tuple(operands(h, t, i)[1:5] for i in strip[wing]) for t in range(18))
    res = {}
    for t in ticks:
        res["P", t], res["Y", t], res["W", t] = p[:t+1], par[:t+1], w[:t+1]
        res["Q", t] = w[:t+1], reads[:t]
        res["R", t] = w[:t+1], reads[:t+1]
    for projection, data in [("J", p), ("C", tuple(c for _, c in p)), ("Y", par)]:
        for t in (9, 11):
            res[projection+str(t), t] = data[t]
        res[projection+"both", 11] = (data[9], data[11])
    return res


def population():
    rows = table("atoms", "wing", "trace")
    parties = defaultdict(dict)
    ranked = {}
    for L, z, x, y, u, v in programs():
        a = label(L, z, x, y, u, v)
        alice, bob = f"{L}{x}{u}", f"{y}{v}"
        for wing, local, remote in [("A", alice, bob), ("B", bob, alice)]:
            parties[wing, local][remote, z] = a
    for (wing, local), group in parties.items():
        serials = defaultdict(dict)
        for (remote, z), a in sorted(group.items()):
            row = rows.pop((wing, a))
            check(row, local=local, remote=remote, z=f"{z:x}")
            codes = defaultdict(list)
            sequence = {}
            for key, atom in atoms(runs[a], wing).items():
                pool = serials[key]
                token = pool.setdefault(atom, len(pool))
                codes[key[0]].append(token)
                sequence[key] = token
            ranked[wing, a] = sequence
            for menu, line in codes.items():
                check(row, **{menu: bytes(line).hex()})
            assert len(sequence) == 104
    assert not rows and len(ranked) == 1024
    progress("all local atoms matched")
    return parties, ranked


def alternatives(wing, local, group):
    words = sorted({remote for remote, z in group})
    for l, r in combinations(words, 2):
        if wing == "A":
            family = local[:2]
        else:
            family = l[:2] if l[:2] == r[:2] else "cross"
        yield wing+family, [l], [r], "-"
    for layout in ([local[:2]] if wing == "A" else ("19", "20")):
        subset = [r for r in words if wing == "A" or r.startswith(layout)]
        for k, bit in enumerate("yv" if wing == "A" else "xu"):
            sides = [[r for r in subset if r[-2+k] == str(i)] for i in bits]
            yield wing+layout+bit, sides[0], sides[1], bit


def dist(i, j):
    return min((i-j) % 80, (j-i) % 80)


def source_events(a, b, sender):
    # Distinguish actual changes (including alternative addresses when the
    # resolved index changes) from nominal tasks scheduled at the port.
    h, g = runs[a], runs[b]
    events = set()
    launch = {i for i in sites if pair(h, 0, i) != pair(g, 0, i)}
    for i in launch:
        assert i in strip[sender] and h[1][1][i] != g[1][1][i]
        events.add((port[sender], 1 if i == port[sender] else 3))
    for t in ticks:
        for i in (sites if t in (1, 3) else strip[sender]):
            if pair(h, t, i) != pair(g, t, i):
                events.add((i, t))
        if t == 18:
            continue
        for i in strip[sender]:
            j, k = h[t][2][i], g[t][2][i]
            for q in ((i-1) % 80, (i+1) % 80):
                if h[t][1][q] != g[t][1][q]:
                    events.add((q, t))
            if j != k or h[t][1][j] != g[t][1][k]:
                events.update([(j, t), (k, t)])
    return launch, events


def clocks(wing, row, left, right):
    sender = "B" if wing == "A" else "A"
    minima, valid = {}, set()
    dst = port[wing]
    for a, b in zip(left, right):
        launch, events = source_events(a, b, sender)
        if not launch:
            assert runs[a] == runs[b]
            continue
        origin = min(dist(q, dst) for q in launch)
        due = 1 if port[sender] in launch else 3
        for k, t in [("launch", origin), ("first_current", origin+1), ("delivery", 16+due)]:
            minima[k] = min(minima.get(k, 99), t)
            valid.add((k, f"{t},{a},{b}"))
        destinations = set(strip[wing])
        incoming = []
        for t in range(18):
            positions = set()
            for i in strip[wing]:
                positions.update([(i-1) % 80, (i+1) % 80, runs[a][t][2][i], runs[b][t][2][i]])
            incoming.append(positions)
            destinations.update(positions)
        # Earliest ordinary opportunity for every relevant receiving location.
        # Equality is an opportunity. State geometry can extend beyond tick 18.
        first = {i: min(s+dist(q, i) for q, s in events) for i in destinations}
        state = min(first[i] for i in strip[wing])
        read = min((t for t, positions in enumerate(incoming)
                    if any(first[i] <= t for i in positions)), default=99)
        got = dict(P=first[dst], W=state, Q=min(state, read+1), R=min(state, read))
        for k, tick in got.items():
            minima[k] = min(minima.get(k, 99), tick)
            if row[k].endswith(f",{a},{b}"):
                pre, q, s, i, t = map(int, row[k].split(",")[:5])
                assert (q, s) in events and s+dist(q, i) <= t and pre == tick, (row, k, got)
                if not (i in strip[wing] and t == pre and (k != "P" or i == dst)):
                    assert k in "QR" and t < 18 and i in incoming[t]
                    assert pre == t + (k == "Q")
                valid.add((k, row[k]))
    for k in ["launch", "first_current", "delivery", "P", "W", "Q", "R"]:
        if k not in minima:
            assert row[k] == "-"
        else:
            assert (k, row[k]) in valid and int(row[k].split(",")[0]) == minima[k], (row, k, minima)
    return minima


def positions(values, token):
    return csvword(i for i, v in enumerate(values) if v == token)


def law(row, menu, wing, left, right, ranked, clock, counts):
    sequence = ticks if len(menu) == 1 else [9 if menu.endswith("9") else 11]
    assert len(row["overlap"]) == 2*len(sequence)
    codes = []
    onset = perfect = shared = gap = "-"
    for k, t in enumerate(sequence):
        p, q = [[ranked[wing, a][menu, t] for a in side] for side in (left, right)]
        code = classify(p, q)
        counts[row["group"], menu, t][code] += 1
        codes.append(code)
        common = int(row["overlap"][2*k:2*k+2], 16)
        if code == "S":
            assert common in p and common in q
            if shared == "-":
                time, name, li, ri = row["shared"].split("/")
                token = int(name, 16)
                assert token in p and token in q and int(time) == t
                assert (li, ri) == (positions(p, token), positions(q, token))
                shared = row["shared"]
        else:
            assert common == 255
        if code == "D" and perfect == "-":
            perfect = t
        if code != "E" and onset == "-":
            onset = t
            name, num, li, ri = row["gap"].split("/")
            token = int(name, 16)
            assert int(num) == p.count(token)-q.count(token) != 0
            assert (li, ri) == (positions(p, token), positions(q, token))
            gap = row["gap"]
    when = "equal"
    if onset != "-":
        field = menu if menu in ("P", "W", "Q", "R") else "P"
        when = "early" if onset < clock[field] else "open"
        assert when == ("early" if wing == "B" else "open")
    check(row, states=word(codes), onset=onset, perfect=perfect, timing=when, gap=gap, shared=shared)
    return when, onset


def laws(record):
    pop, ranked = population()
    cols = ("group", "local", "left", "right")
    timer = table("clocks", *cols)
    rows = table("laws", *cols, "menu")
    totals = table("counts", "group", "menu", "tick")
    counts, examples = defaultdict(Counter), {}
    group_sizes, onset_counts, bounds = Counter(), defaultdict(Counter), defaultdict(set)
    for (wing, local), group in pop.items():
        for name, l, r, bit in alternatives(wing, local, group):
            group_sizes[name] += 1
            key = name, local, csvword(l), csvword(r)
            left, right = [[group[k, z] for k in side for z in range(16)] for side in (l, r)]
            assert len(left) == len(right) == (16 if bit == "-" else 32)
            row = timer.pop(key)
            check(row, marginalized_test=bit, denominator=len(left))
            clock = clocks(wing, row, left, right)
            if bit != "-":
                bounds[name].add(tuple(clock[k] for k in ("launch", "first_current", "delivery",
                                                           "P", "W", "Q", "R")))
            for menu in ("P", "Y", "W", "Q", "R", "J9", "J11", "Jboth", "C9", "C11", "Cboth",
                         "Y9", "Y11", "Yboth"):
                line = rows.pop(key+(menu,))
                check(line, marginalized_test=bit, denominator=len(left))
                timing, onset = law(line, menu, wing, left, right, ranked, clock, counts)
                if menu in ("P", "R"):
                    onset_counts[wing+menu][str(onset)] += 1
            if wing == "B" and local == "00" and bit != "-":
                t = 9 if bit == "x" else 11
                zeros = [[a for a in side if runs[a][t][1][0] == 0] for side in (left, right)]
                examples[name] = dict(tick=t, preimages=zeros,
                                      numerator=len(zeros[0])-len(zeros[1]), denominator=32)
                assert examples[name]["numerator"] == (2 if bit == "x" else 1)
                if bit == "u":
                    d = [["A19f1000", "A19f1010"], ["A2060000", "A2060010"]][name=="B20u"]
                    assert d[0] in left and d[1] in right
                    assert ranked["B", d[0]]["R", 18] == ranked["B", d[1]]["R", 18]
    assert not rows and not timer and sum(group_sizes.values()) == 192
    checks, selected = 0, defaultdict(dict)
    for (name, menu, t), count in counts.items():
        line = totals.pop((name, menu, str(t)))
        check(line, equal=count["E"], statistical=count["S"], perfect=count["D"])
        checks += sum(count.values())
        assert sum(count.values()) == group_sizes[name] == record["laws"][name]["comparisons"]
        if len(menu) > 1 or (menu in ("P", "R") and t in (9, 11, 13, 18)):
            key = menu+str(t) if len(menu) == 1 else menu
            values = [count[c] for c in "ESD"]
            assert record["laws"][name][key] == values
            if menu in ("P", "R"):
                selected[name][key] = values
    assert not totals and checks == 19968
    output["laws"] = dict(comparisons=dict(group_sizes), checks=checks, zero_current=examples,
                          opportunities={k: sorted(v) for k, v in bounds.items()},
                          onset=onset_counts, samples=selected)
    progress("clocks, atoms, preimages, statistical decisions and overlap witnesses checked")


def main():
    verify_manifest()
    controls()
    record = programmed()
    results = contrasts(record)
    statuses = cubes(results, record)
    match(results, statuses, record)
    laws(record)
    assert len(runs) == 2572
    output["verdict"] = "MATCH"
    print(json.dumps(output, sort_keys=True, indent=2), flush=True)
    progress("complete")


if __name__ == "__main__":
    main()
