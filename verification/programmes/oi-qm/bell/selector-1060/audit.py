"""F4 review of stored evidence only. Arguments are the trace stream and finite.txt."""

from ast import literal_eval
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from pathlib import Path
import resource
import sys

if not __debug__ or len(sys.argv) != 3:
    raise SystemExit("run with assertions enabled and two paths")
resource.setrlimit(resource.RLIMIT_AS, (2**30, 2**30))
resource.setrlimit(resource.RLIMIT_CPU, (16, 17))

# Parse the independent replay. Index all evidence by the inputs to each comparison.
arity = dict(trace=1, lift=1, path_control=1, mask_control=1, toggle=4, source=4,
             return_=5, carry=6, bypass=5, cone=5, joint=5, vs_direct=4, first=4,
             next=3, blocker=3, read=3, scores=2, residues=2, prefix=3, bare=3,
             snapshot=3)
arity["return"] = arity.pop("return_")
events = defaultdict(dict)
deletions = []
with open(sys.argv[1], encoding="ascii") as stream:
    for line in stream:
        typ, *data = literal_eval(line)
        if typ == "delete":
            deletions.append(data)
            continue
        k = arity[typ]
        key = tuple(data[:k])
        assert key not in events[typ]
        events[typ][key] = tuple(data[k:])
original = {name: len(items) for name, items in events.items()}


def check(name, *args):
    n = arity[name]
    expect = events[name].pop(args[:n])
    assert expect == args[n:], (name, args[:n], expect, args[n:])


sections = defaultdict(set)
headings = "DEL SOURCE CARRY REACH CUT MATCH PATH REMOVE SCORE M LAWS COUNT SUPPORT PROOFS"
compact = Path(sys.argv[2]).read_text(encoding="ascii").splitlines()
assert compact[0] == "validated 774 ring 28 abstract 6284 steps 402176 cell checks"
assert compact[1].split()[0] == "pass"
for line in compact[2:]:
    fields = tuple(line.split())
    if fields[0] in headings.split():
        section = fields[0]
    else:
        assert fields not in sections[section]
        sections[section].add(fields)


def table(section, *fields):
    sections[section].remove(tuple(" ".join(map(str, fields)).split()))


def ids(values):
    return "".join(f"{x:x}" for x in sorted(values)) or "-"


def decode(label):
    return {int(char, 16) for char in label if char != "-"}


def counts(values):
    return ",".join(f"{a}:{b}" for a, b in sorted(Counter(values).items())) or "-"


def sums(rows):
    return list(map(sum, zip(*rows)))


Z = range(16)
T = (4, 5)
P = range(0, 16, 4)
B = (0, 1)
ports = {"A": 4, "B": 0}
bits = (8, 4, 2, 1)
traces = {}
for (key,), (values, masks) in events.pop("trace").items():
    assert all(len(s) == 64 and set(s) <= set("0123") for s in values)
    samples = tuple(bytes(map(int, s)) for s in values)
    assert [int(m, 16) for m in masks] == [
        sum(2**j for j in range(64) if s[j] == 0) for s in samples[1:]]
    traces[key] = samples
assert len(traces) == 774
assert sum(len(r)-2 for k, r in traces.items() if k[0] not in ("D", "S")) + 3*128 == 6284


def val(h, t, j):
    return h[t+1][j % 64]


def pair(h, t, j):
    return (val(h, t-1, j), val(h, t, j))


def remote(h, t, j):
    return j + 1 + (val(h, t, j+1) == 0)


def launches(t):
    return {8: t+4, 4: -t, 2: t+7, 1: -t-3}


def arrival(h, g, s):
    # All terms that may compete with the far value at either contact.
    a, b = val(h, s, 3), val(h, s+1, 1)
    hold = [(s, 1), (s-1, 2), (s, 3), (s+1, -1), (s, 0), (s+1, 1)]
    stable = all(val(h, *v) == val(g, *v) for v in hold)
    inc = (val(g, s, 4) - val(h, s, 4)) % 4 == 1
    cut = inc and all(pair(h, s, j) == pair(g, s, j) for j in range(-2, 4))
    drive = inc and stable
    step = (val(g, s+1, 2) - val(h, s+1, 2)) % 4
    diff = (val(g, s+2, 0) - val(h, s+2, 0)) % 4
    if cut:
        assert drive and pair(h, s+1, 0) == pair(g, s+1, 0)
    if drive:
        assert step == (not a) and diff == (not (a or b))
    return cut, (a, b, drive, not (a or b), step, diff)


# Verify launch and edit constraints against stored samples, with no new evolution.
for t in T:
    check("lift", t, -2*t-10, 3*t+21)
    assert len(set(i % 64 for i in range(-2*t-10, 3*t+22))) == 5*t+32
    for z, p in product(Z, Z):
        h = traces["A", t, z, p]
        assert len(h) == t+9
        diffs = {i: pair(h, 0, i) for i in range(64) if pair(h, 0, i) != (1, 1)}
        expected = {j % 64: (1, 2) for b, j in launches(t).items() if p & b}
        if z != 5:
            expected[2] = divmod(z, 4)
        assert diffs == expected
        if p in P:
            src = traces["A", t, z, 0]
            assert traces["A", 4, z, 0] == traces["A", 5, z, 0][:-1]
            for mode, s in (("D", t), ("S", t+1)):
                d = traces[mode, t, z, p]
                assert len(d) == t+4 and d[:s+1] == src[:s+1]
                assert all((d[s+1][i]-src[s+1][i]) % 4 ==
                           {4: p//8, 0: (p//4) % 2}.get(i, 0) for i in range(64))
                if not p:
                    assert d == src[:t+4]
                for wing, i in ports.items():
                    if mode == "S" or i == 4:
                        g = traces[mode, t, z, p ^ (4 if i else 8)]
                        assert all(pair(d, u, i) == pair(g, u, i) for u in range(t+3))
for name, site in (("open", None), ("block", 3), ("sham", 12)):
    h, g = (traces[name, x] for x in B)
    for x, r in enumerate((h, g)):
        assert len(r) == 4 and not any(r[0])
        assert all(r[1][i] == (x if i == 4 else i == site) for i in range(64))
    con = arrival(h, g, 0)[1]
    check("path_control", name, con)
    assert con[2] and con[5] == (site != 3) and pair(h, 1, 0) == pair(g, 1, 0)
for flag in B:
    law, score = events["mask_control"].pop((bool(flag),))
    for p in P:
        assert law[p] == ([(0, 0)]*2 if flag else [(r, r ^ (p == 12)) for r in B])
        assert sorted(v[1] for v in law[p]) == sorted(v[1] for v in law[p ^ 8])
        assert [v[0] for v in law[p]] == [v[0] for v in law[p ^ 4]]
        assert (law[p] != law[p ^ 8]) == bool(not flag and p & 4)
    observed = sum((-1)**(a+b+(p == 12)) for p in P for a, b in law[p])
    assert observed == 2*int(score) == (4 if flag else 8)


# Independently evaluate port histories, timing and structural reach on the trace.
def cone(h, i, s, cut, forbidden=lambda u, j: False):
    nodes = {(s+1, i), (s+2, i)}
    for t in range(s+2, cut, -1):
        for u, j in tuple(nodes):
            if t == u and not forbidden(t, j):
                nodes.update(((t-2, j), (t-1, j-1), (t-1, j+1),
                              (t-1, remote(h, t-1, j))))
    assert all(-20 <= j <= 36 for u, j in nodes)
    return nodes


def at_cut(h, i, s, cut):
    return {v for v in cone(h, i, s, cut) if v[0] <= cut}


def prefix(h, t, sites):
    # One initial lag and each current once determine all pairs.
    return tuple(bytes(row[i % 64] for i in sites) for row in h[:t+2])


shared = {}
due = {}
for t in T:
    for z in Z:
        shared[t, z] = all(pair(traces["A", t, z, 0], t, j) !=
                           pair(traces["A", t, 5, 0], t, j) for j in (0, 4))
    ticks = range(t+8)
    for wing, i in ports.items():
        details, times, losses, stored = [], [], [], []
        for z, p in product(Z, Z):
            h, base = (traces["A", t, q, p] for q in (z, 5))
            live = [u for u in ticks if pair(h, u, i) != pair(base, u, i)]
            lost = [u for u in ticks if u-1 in live and u not in live]
            check("source", t, wing, z, p, live, lost)
            times.append(min(live, default=99))
            losses.extend(lost)
            if p == 0:
                details.append(f"{z:x}>{ids(live[:1])}/{ids(lost)}")
            for s in (t, t+3):
                u = s+3
                j = remote(h, u, i)
                a, b = pair(h, u, i)
                l, sel, r = (val(h, u, k) for k in (i-1, i+1, j))
                check("return", t, wing, z, p, s, a, b, l, sel, j % 64, r, (l+r-a) % 4)
                assert val(h, u+1, i) == (l+r-a) % 4
                stored.append(a)
        table("SOURCE", t, wing, *details, counts(times), counts(losses),
              "stored/nonzero", len(stored), sum(map(bool, stored)))
    for bit, j in launches(t).items():
        port = 4 if j > 0 else 0
        s = abs(j-port)
        effects, own, opp = [], [], []
        paths = defaultdict(list)
        carry = defaultdict(list)
        for z, p in product(Z, Z):
            h = traces["A", t, z, p]
            for u in (t, t+3):
                reaches = tuple((0, j) in cone(h, 4-port, u, 0,
                                             lambda r, i: i == port and (all_t or r == s))
                                for all_t in B)
                check("bypass", t, z, p, bit, u, reaches)
                paths[u].append(reaches)
            if p & bit:
                continue
            g = traces["A", t, z, p+bit]
            delta = ["".join(str((b-a) % 4) for a, b in zip(c, d)) for c, d in zip(h, g)]
            switches = [sum(1 << i for i in range(64) if bool(a[i]) != bool(b[i]))
                        for a, b in zip(h[1:], g[1:])]
            affect = [r for r in ticks if delta[r][:5]+delta[r+1][:5] != "0"*10]
            hits, other = [[r for r in ticks if delta[r+1][i] != "0"] for i in (port, 4-port)]
            pulse = "0"*(port+5)+"1"+"0"*(4-port)
            isolated = [r for r in ticks if delta[r][:5]+delta[r+1][:5] == pulse]
            raw = int(delta[s+1][port])
            extra = any(delta[u][i] != "0" for u, i in product((s, s+1), range(5))
                        if (u, i) != (s+1, port))
            first = min(affect, default=99)
            good = first == s and s in isolated
            due[t, z, p, bit] = good
            check("toggle", t, z, p, bit, good, affect, hits, other, isolated,
                  raw, extra, delta, switches)
            own.append(min(hits, default=99))
            opp.append(min(other, default=99))
            speed = 2 if port else 1
            assert own[-1]*speed >= s and opp[-1]*speed >= s+4
            effects.append((good, first < s, raw == 0, raw > 1, extra, not isolated,
                            len(isolated) > 1, bool(isolated and min(isolated) > s),
                            first < t, t+2 in affect, t+3 in affect))
            for w, i in ports.items():
                for use, u in enumerate((t+3, t+6), 1):
                    old, left, net = [int(delta[r+1][k]) for r, k in
                                      ((u-1, i), (u, i-1), (u+1, i))]
                    right = (val(g, u, remote(g, u, i))-val(h, u, remote(h, u, i))) % 4
                    assert net == (left+right-old) % 4
                    check("carry", t, w, bit, use, z, p, old, left, right, net)
                    carry[w, use].append((bool(old), bool(net), bool(old and not net)))
        table("DEL", t, bit, len(effects), *sums(effects), counts(own), counts(opp))
        for (wing, use), rows in carry.items():
            table("CARRY", t, wing, bit, use, len(rows), *sums(rows))
        for u, rows in paths.items():
            table("REACH", t, bit, u+2, *sums(rows))

    for use, s in enumerate((t, t+3), 1):
        for fixed in (P if use == 2 else range(4)):
            fields = {u: set() for u in (0, s-1, s)}
            family = {}
            for z, q in product(Z, P):
                p = fixed + (q if use == 1 else q//4)
                h = family[z, q] = traces["A", t, z, p]
                for i in (0, 4):
                    check("cone", t, s, fixed, (z, q), i, sorted(cone(h, i, s, 0)))
                    for u in fields:
                        fields[u].update(at_cut(h, i, s, u))
            report = []
            for u, coords in fields.items():
                labels = sorted(coords)
                law = {}
                for q in P:
                    r = s if u == 0 else 0
                    edits = {} if u == s-1 else {(u, 4+r): q//8, (u, -r): (q//4) % 2}
                    law[q] = [tuple((val(family[z, q], *v)-edits.get(v, 0)) % 4
                                    for v in labels) for z in Z]
                    check("joint", t, s, fixed, u, q, labels, law[q])
                moves = sum(len({law[q][z] for q in P}) > 1 for z in Z)
                diff = sum(Counter(law[q]) != Counter(law[0]) for q in P)
                residual = sum(any(law[q][z][k] != law[q ^ bit][z][k] for q in P
                                   for k, (_, i) in enumerate(labels) for bit in (4, 8)
                                   if (i < 4 if bit == 8 else i > 0)) for z in Z)
                assert (moves, diff) == ((0, 0) if not u else (16, 3))
                report.append(f"{len(labels)}:{moves}/{diff}/{residual}")
            table("CUT", t, use, fixed, *report)


def delivery(t, z, p, bit):
    return due[t, z, p & ~bit, bit]


def filtered(columns):
    return [ids(z for z in Z if col[z]) for col in zip(*columns)]


def mismatch(h, g, nodes):
    return sorted(a for a in nodes if val(h, *a) != val(g, *a))


def match(t, z, p):
    h, d, a, b = (traces[k, t, n, p] for n in (z, 5) for k in ("A", "D"))
    interval = prefix(h, t, range(5)) == prefix(d, t, range(5))
    envelope = all(pair(h, t, i) == pair(d, t, i) for i in range(-2, 4))
    envelope &= val(h, t, 4) == val(d, t, 4)
    tests = []
    same = True
    for i in (0, 4):
        delta = mismatch(h, d, at_cut(h, i, t, t) | at_cut(d, i, t, t))
        reach = {n for r in (h, d, a, b) for n in cone(r, i, t, 0) if n[0] <= t}
        sensitive = set(mismatch(h, a, reach) + mismatch(d, b, reach))
        changed = sorted(set(mismatch(h, d, sensitive) + mismatch(a, b, sensitive)))
        check("vs_direct", t, z, p, i, delta, changed)
        same &= not changed
        tests.extend([not delta, pair(h, t+2, i) == pair(d, t+2, i)])
    return (interval, same, envelope, *tests)


contrasts = {}
for t, y in product(T, B):
    p = 4*y
    rows = [list(map(all, zip(match(t, z, p), match(t, z, p+8)))) for z in Z]
    table("MATCH", t, y, *filtered(rows))
    for k in ("D", "A"):
        rows = []
        for z in Z:
            h, g = [traces[k, t, z, q] for q in (p, p+8)]
            cut, con = arrival(h, g, t)
            delivered = k == "D" or (delivery(t, z, p, 8) and
                                     all(delivery(t, z, q, 4) for q in (0, 8)))
            row = (shared[t, z], delivered, cut, con[3], all(con[2:4]), con[5], con[5] % 2)
            check("first", k, t, y, z, row, con)
            rows.append(row)
        assert rows[5][1] and not rows[5][5]
        winners = {z for z, r in enumerate(rows) if r[0] and r[1] and r[4] and r[5]}
        assert winners == ({8} if (k, t, y) == ("D", 4, 1) else set())
        table("PATH", k, t, y, *filtered(rows), ids(winners))
        contrasts[k, t, y] = winners
for y in B:
    assert all(not (contrasts[k, 4, y] & contrasts[k, 5, y]) for k in ("D", "A"))
    table("PATH", "PERSIST y direct bothAuto sameHistoryAuto", y, "-", "-", "-")

# Verify the reported fast relay at a fixed z,y. Compare direct and programmed
# exposure of the selector separately, including competing parts of the lag read.
for k in ("A", "D"):
    h, g = [traces[k, 4, 8, p] for p in (4, 12)]
    assert all(val(r, 3, 4) == 0 for r in (h, g))
    assert [pair(r, 6, 0) for r in (h, g)] == [(1, 1), (1, 2)]
    assert [val(r, 5, 2) for r in (h, g)] == [1, 2]
    assert [val(r, 5, 1) for r in (h, g)] == [0, 0]
    assert [pair(r, 4, 3)[1] for r in (h, g)] == [0, int(k == "A")]
    assert [pair(r, 4, 4)[1] for r in (h, g)] == [0, int(k == "D")]
    if k == "A":
        relay = [8, 7, 6, 5, 3, 2, 0]
        for u, i in enumerate(relay):
            assert (val(g, u, i)-val(h, u, i)) % 4 == 1
            if u:
                assert relay[u-1] in (i+1, remote(h, u-1, i))
        assert [val(r, 7, -1) for r in (h, g)] == [1, 2]
        assert (val(g, 8, 0)-val(h, 8, 0)) % 4 == 3
        for z, expected in ((8, (1, 3, 1)), (11, (1, 0, 1))):
            terms = []
            for p in (4, 12):
                r = traces["A", 4, z, p]
                terms.append((val(r, 7, -1), val(r, 7, remote(r, 7, 0)), val(r, 6, 0)))
            assert tuple((b-a) % 4 for a, b in zip(*terms)) == expected
    else:
        assert arrival(h, g, 4) == (True, (0, 0, True, True, 1, 1))

raw_blocks = []
for t, x, v in product(T, B, B):
    s = t+3
    q = x*8+v
    rows = []
    for z in Z:
        contacts, changes, cuts, pre, inputs = [], [], [], [], []
        for y in B:
            p = q+y*4
            h, g = [traces["A", t, z, i] for i in (p, p+2)]
            cut, con = arrival(h, g, s)
            equal = prefix(h, s+1, [0]) == prefix(g, s+1, [0])
            check("next", t, z, p, con, cut, equal, delivery(t, z, p, 2))
            contacts.append(con)
            changes.append(bool(con[5]))
            cuts.append(cut)
            pre.append(equal)
            inputs.append((val(g, s, 4)-val(h, s, 4)) % 4)
        switch = changes[0] != changes[1]
        closed = switch and all(c[2] for c in contacts)
        if switch:
            raw_blocks.append((t, x, z))
            assert v == 1 and changes == [False, True] and not closed
            assert [c[:2] for c in contacts] == [(3, 0), (0, 0)]
            assert inputs == [3 if z == 3 else 2]*2
        d = {bit: all(delivery(t, z, q+2*u+4*y, bit) for y, u in product(B, B))
             for bit in bits}
        for p in (q, q+2):
            h, g = [traces["A", t, z, i] for i in (p, p+4)]
            nodes = at_cut(h, 0, s, s) | at_cut(g, 0, s, s)
            check("blocker", t, z, p, mismatch(h, g, nodes), switch, closed,
                  all(cuts), all(pre), d[2], d[1], d[4], d[8])
        stages = (switch, closed, all(pre), d[2], d[1], d[4], d[8], all(cuts), shared[t, z])
        rows.append([all(stages[:n+1]) for n in range(len(stages))])
    table("REMOVE", t, x, v, *filtered(rows))
assert raw_blocks == [(4, 0, 11), (4, 1, 10), (5, 0, 15), (5, 1, 0), (5, 1, 3)]

for k, t in product(("D", "A", "S"), T):
    labels, terms = [], []
    for p in P:
        reads = [tuple(pair(traces[k, t, z, p], t+2, i) for i in (4, 0)) for z in Z]
        values = [(a[1] & 1, b[1] & 1) for a, b in reads]
        check("read", k, t, p, reads, values)
        joint = Counter(2*a+b for a, b in values)
        E = Fraction(joint[0]+joint[3]-joint[1]-joint[2], 16)
        terms.append([(-1)**(a+b+(p == 12)) for a, b in values])
        labels.append(f"{p}=" + ",".join(str(joint[j]) for j in range(4)) + f"@{E}")
    local = sums(terms)
    check("scores", k, t, local)
    S = Fraction(sum(local), 16)
    assert all(S*S < v for v in (4, 8, 16)) and set(local) <= {-2, 0, 2}
    if k == "S":
        assert 0 not in local
    table("SCORE", k, t, *labels, S, "<<<", counts(local), "-")

# All paired laws, including signed preimages of every atom at every tick.
laws, cells = {}, {}
atoms_checked = 0


def audit_atoms(tag, key, menu, t, columns):
    global atoms_checked
    left, right = columns
    domain = set(left) | set(right)
    rows = set()
    for a in domain:
        x, y = (tuple(z for z in Z if values[z] == a) for values in columns)
        rows.add((len(x)-len(y), x, y))
    atoms_checked += len(rows)
    recorded, = events[tag].pop((key, menu, t))
    assert sorted(rows) == sorted(recorded)
    assert sum(r[0] for r in rows) == 0
    assert sum(len(r[1]) for r in rows) == sum(len(r[2]) for r in rows) == 16
    return rows


def unequal(rows):
    return any(d != 0 for d, a, b in rows)


def witness(token, t, rows):
    assert token in {f"{t},{d:+d},{ids(a)},{ids(b)}" for d, a, b in rows if d}


def residue(key, menu, cases, columns):
    modulus = 2 if menu == "P" else 4
    invalid, groups = set(), {}
    for z in Z:
        h, g = (runs[z] for runs in cases)
        cut, con = arrival(h, g, key[1])
        if key[0] == "D":
            assert cut
        a, b = (c[z] for c in columns)
        if menu in "IO":
            ha, hb = a[:-1]+(a[-1][:-1],), b[:-1]+(b[-1][:-1],)
            a, b = a[-1][-1], b[-1][-1]
        elif menu == "Q":
            (ha, a), (hb, b) = a, b
        else:
            ha = hb = None
        if ha != hb or not con[2]:
            invalid.add(z)
            continue
        assert (b-a) % modulus == con[3]
        group = groups.setdefault(ha, [[] for _ in range(modulus)])
        if con[3]:
            group[a].append(z)
    check("residues", key, menu, sorted(invalid), list(groups.values()))
    label = "".join(map(str, key))
    cells[label, menu] = invalid, list(groups.values())
    if invalid:
        table("M", label, menu, "skip", ids(invalid))
    else:
        flat = all(len(set(map(len, r))) == 1 for r in groups.values())
        assert flat != unequal(laws[label, menu])
        shown = ["/".join(map(ids, r)) for r in groups.values() if any(r)]
        table("M", label, menu, "=", int(flat), *(shown or ["empty"]))


reported = {r[0]: r[1:] for r in sections.pop("LAWS")}
assert len(reported) == 112
for k, t, w in product(("A", "D", "S"), T, ports):
    programs = range(4) if k == "A" else (0, 2)
    port = ports[w]
    for a, (b, c) in product(programs, combinations(programs, 2)):
        key = k, t, w, a, b, c
        label = "".join(map(str, key))
        tokens = list(reported.pop(label))
        cases = []
        for remote_program in (b, c):
            alice, bob = (a, remote_program) if w == "A" else (remote_program, a)
            p = int(f"{alice//2}{bob//2}{alice%2}{bob%2}", 2)
            cases.append([traces[k, t, z, p] for z in Z])
        shift = k != "S" and w == "B" and c-b == 2
        for m in (["I", "O", "current", "pair"] if k == "A" else ["I", "O"]):
            sites = ([port] if m == "I" else
                     range(4, t+8) if port else range(-3-t, 1))
            token = tokens.pop(0)
            found = False
            for u in range(t + (8 if k == "A" else 3)):
                columns = [[val(h, u, port) if m == "current" else
                            pair(h, u, port) if m == "pair" else prefix(h, u, sites)
                            for h in side] for side in cases]
                log = m in ("I", "O")
                rows = audit_atoms("prefix" if log else "bare", key, m, u, columns)
                if unequal(rows) and not found:
                    witness(token, u, rows)
                    found = True
                if log:
                    assert found == unequal(rows)
                    if u == t+2:
                        laws[label, m] = rows
                        if shift:
                            residue(key, m, cases, columns)
                    if u == t+7:
                        laws[label, m.lower()] = rows
            assert found == (token != "-")
        for m in "QCP":
            token = tokens.pop(0)
            for u in ((t+2, t+5) if k == "A" else (t+2,)):
                columns = [[pair(h, u, port) if m == "Q" else
                            val(h, u, port) % (4 if m == "C" else 2)
                            for h in side] for side in cases]
                rows = audit_atoms("snapshot", key, m, u, columns)
                if u == t+2:
                    laws[label, m] = rows
                    if shift:
                        residue(key, m, cases, columns)
                    if unequal(rows):
                        witness(token, u, rows)
                    else:
                        assert token == "-"
        assert not tokens
assert not reported


def keys(mode, clocks, wings):
    k = "A" if mode == "U" else mode
    return [label for label, m in laws if m == "I" and label[0] == k and
            label[1] in clocks and label[2] in wings and
            (mode != "U" or label[3:] in ("002", "202"))]


def menus(mode):
    return "IOQCPio" if mode in "UA" else "IOQCP"


for k, t, w in product("DAUS", T, ports):
    labels = keys(k, str(t), w)
    table("COUNT", k, t, w, len(labels),
          *(sum(unequal(laws[label, m]) for label in labels) for m in menus(k)))

# Check every certificate against its own menu and scope. Also require the final
# surviving set to admit no further reductions by the specified two rules.
proofs = {n: ([] if r == ["-"] else r) for n, *r in sections.pop("PROOFS")}
survival = {scope: items for scope, *items in sections.pop("SUPPORT")}
assert len(proofs) == 15 and len(survival) == 36
remaining = Counter((s, n, tuple(a), tuple(z), cause) for s, n, a, z, cause in deletions)


def reasons(labels, m, alive):
    possible = defaultdict(set)
    for label in labels:
        code = label[1:]
        for _, left, right in laws[label, m]:
            for a, b, suffix in [(left, right, "L"), (right, left, "R")]:
                if alive.isdisjoint(b):
                    possible[code+suffix].update(alive.intersection(a))
        bad, groups = cells.get((label, m.upper()), (set(), []))
        if alive.isdisjoint(bad):
            for group in groups:
                for i, cell in enumerate(group):
                    if alive.isdisjoint(cell):
                        possible[code+f"M{i}"].update(alive.intersection(sum(group, [])))
    return possible


for k, clocks, wings in product("DAUS", ("4", "5", "45"), ("A", "B", "AB")):
    scope = k+clocks+wings
    labels = keys(k, clocks, wings)
    entries = survival.pop(scope)
    assert "".join(row[0] for row in entries) == menus(k)
    for entry in entries:
        m, survivors, num = entry.split(":")
        alive = set(Z)
        for n, wave in enumerate(proofs[num], 1):
            possible = reasons(labels, m, alive)
            removed = set()
            for token in wave.split(","):
                dropped, cause = token.split("@")
                deleted = decode(dropped)
                assert deleted and deleted.isdisjoint(removed) and deleted <= possible[cause]
                remaining[scope+m, n, tuple(sorted(alive)), tuple(sorted(deleted)), cause] -= 1
                removed.update(deleted)
            assert n <= 16 and removed == set().union(*possible.values())
            alive -= removed
        assert ids(alive) == survivors and not any(reasons(labels, m, alive).values())
        if k == "A" and m in "io":
            assert not alive
assert not survival and not any(remaining.values())

# Check the additional cancellations used in the written conclusions.
for t, y, changes in [(4, 1, {8: (1, 2), 11: (2, 3)}), (5, 0, {8: None}),
                      (5, 1, {8: None, 12: None})]:
    samples = [tuple(val(traces["A", t, z, y*4+x*8], t+2, 0) for x in B) for z in Z]
    assert {z for z, (a, b) in enumerate(samples) if a != b} == set(changes)
    if t == 4:
        assert all(samples[z] == v for z, v in changes.items())
        for r, left, right in ((1, "48f", "4f"), (3, "267ace", "267abce")):
            assert [ids(z for z in Z if samples[z][x] == r) for x in B] == [left, right]
    else:
        assert (samples[8][0]-samples[8][1]) % 2 == 1
        if y:
            assert (samples[12][1]-samples[12][0]) % 4 == 2
            assert [ids(z for z in Z if samples[z][x] == 0) for x in B] == ["c", "-"]
assert not any(events.values()) and not any(sections.values())
print("PASS", len(traces), "stored ring traces,", sum(original.values())+len(deletions),
      "evidence entries,", atoms_checked, "signed atoms,", len(laws), "menu laws,",
      len(deletions), "deletion entries")
r = resource.getrusage(resource.RUSAGE_SELF)
print(f"user_s={r.ru_utime:.6f} system_s={r.ru_stime:.6f} peak_KiB={r.ru_maxrss}")
