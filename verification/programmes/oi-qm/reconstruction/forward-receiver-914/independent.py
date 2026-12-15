"""Independent unsigned F1 verifier. Standard library, no imports from the submission."""
import collections
import hashlib
import itertools
import json
import re
import sys
from pathlib import Path

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

base = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
base = base.resolve()
quiet = Path(sys.argv[2]) if len(sys.argv) > 2 else base.parent / "quiet-receiver-914"
prior = Path(sys.argv[3]) if len(sys.argv) > 3 else base.parent / "passing-signal-914"
signs = (1, -1)
ticks = range(-1, 14)
M = 32768
O = (0, 0, 0)
axes = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
moves = [(a*s, b*s, c*s) for a, b, c in axes for s in signs]
bills = {}
summary = {}


def canonical(data):
    return (json.dumps(data, sort_keys=True, separators=(",", ":")) + "\n").encode()


def check(actual, expected):
    assert actual == expected, (str(actual)[:250], str(expected)[:250])


def add(p, d):
    return (p[0]+d[0], p[1]+d[1], p[2]+d[2])


def faces(p):
    return [add(p, d) for d in moves]


def frame(j, p):
    return p if j == 1 else (p[1], p[0], p[2])


# Geometry from the two channel frames, with shared sites as single triples.
sites = {}
for j in signs:
    h = frame(j, (2, 0, 1))
    sites[j] = {name: add(h, frame(j, d)) for name, d in zip(
        "HDIJZBARSTUCEFXVNMLK",
        [O, (1,0,0), (-1,0,0), (0,-1,0), (0,0,-1), (0,0,1), (0,1,1),
         (0,0,2), (0,1,2), (0,0,3), (0,1,3), (1,0,1), (-1,0,1), (0,-1,1),
         (0,1,0), (1,1,1), (-1,1,1), (0,2,1), (0,-2,1), (0,-3,1)], strict=True)}
apparatus = {f"{r}{j:+d}": sites[j][r] for j in signs for r in "HDIJZBARSTU"}
assert len(set(apparatus.values())) == 22


def next_slice(sub, mid):
    """Unsigned fields with unlisted value 32768. Visit the whole expanded box."""
    box = [range(min(a)-1, max(a)+2) for a in zip(*sub, *mid, O)]
    result = {}
    for p in itertools.product(*box):
        s = sum(mid.get(add(p, d), M) for d in moves)
        val = ((s+1)//3 - sub.get(p, M)) % 65536
        if val != M:
            result[p] = val
    return result


def row(v):
    assert len(v) == 7
    if None not in v:
        return ((sum(a+M for a in v[:6])+1)//3 - (v[6]+M)) % 65536 - M


def at(f, t, p):
    return f[t].get(p, M) - M


def pair(f, t, p):
    return [at(f, u, p) for u in (t-1, t)]


def observe(f, t, r="H"):
    return [pair(f, t, sites[j][r]) for j in signs]


def parent(f, t, p):
    return [at(f, t-1, q) for q in faces(p)] + [at(f, t-2, p)]


def start(key):
    assert key not in bills and len(bills) < 96
    bills[key] = None
    print(len(bills), key, file=sys.stderr, flush=True)


def keep(key, f):
    sha = hashlib.sha256()
    for t in range(max(f)+1):
        sha.update(f"@{t}\n".encode())
        for p in sorted(set(f[t]).union(f[t-1])):
            sha.update((",".join(map(str, (*p, *pair(f, t, p)))) + "\n").encode())
    bills[key] = sha.hexdigest()
    return f


def run(key, lo, hi, release=0, finish=13):
    start(key)
    supplied = {u: {p: M+w for p, w in fields.items() if w}
                for u, fields in ((release-1, lo), (release, hi))}
    for u in reversed(range(-1, release-1)):
        supplied[u] = next_slice(supplied[u+2], supplied[u+1])
    f = {-1: supplied[-1], 0: supplied[0]}
    for t in range(1, finish+1):
        f[t] = next_slice(f[t-2], f[t-1])
        if t in supplied:
            check(f[t], supplied[t])
        check(next_slice(f[t], f[t-1]), f[t-2])
    return keep(key, f)


def edit(key, f, donor, t, role):
    start(key)
    out = {u: f[u].copy() for u in range(-1, t+1)}
    for j in signs:
        p = sites[j][role]
        for u in (t-1, t):
            out[u].pop(p, None)
            if p in donor[u]:
                out[u][p] = donor[u][p]
    check(out[t-1], f[t-1])
    for u in range(t+1, 14):
        out[u] = next_slice(out[u-2], out[u-1])
        check(next_slice(out[u], out[u-1]), out[u-2])
    undo = out[t].copy()
    for j in signs:
        p = sites[j][role]
        undo.pop(p, None)
        if p in f[t]:
            undo[p] = f[t][p]
    check(undo, f[t])  # The earlier trajectory was already reversed.
    return keep(key, out)


def events(f, since=0):
    # Overlapping pairs imply that a start has current nonzero and two earlier zeros.
    return {r: [[t, j] for t in range(since+1, 14) for j in signs
                if (p := sites[j][r]) in f[t] and p not in f[t-1] and p not in f[t-2]]
            for r in "AB"}


def pattern(x, delay=0):
    return {r: [[t+delay, x]] if x else [] for r, t in (("A", 11), ("B", 10))}


def readable(group, region, cuts):
    seen = {}
    for x, f in group.items():
        for t in cuts:
            y = tuple(map(tuple, observe(f, t, region)))
            if seen.setdefault(y, x) != x:
                return False
    return True


def controls():
    ref = (prior / "controls.json").read_bytes()
    expected = json.loads(ref)
    u, v, _ = axes
    uv = add(u, v)
    for x in signs:
        f = run(f"double{x}", {}, {O: 2*x}, finish=1)
        check(f[1], dict.fromkeys(moves, M+x))
    k = run("K2", {O: 1, uv: 1}, {}, finish=6)
    op = run("opposite", {O: 1, uv: -1}, {}, finish=4)
    for t, (a, b) in enumerate([(1,0), (0,0), (-1,0), (0,-1),
                                 (0,0), (0,1), (1,0), (0,0)], -1):
        check(k[t], {p: M+w for p, w in ((O,a), (uv,a), (u,b), (v,b)) if w})
    for t, a in enumerate([1, 0, -1, 0, 1, 0], -1):
        check(op[t], {O: M+a, uv: M-a} if a else {})
    assert O not in run("lowSix", {}, dict.fromkeys(moves, -M), finish=1)[1]
    check(run("lowLag", {O: -M}, {}, finish=1)[1], {O: 0})
    for tag, p, q, n in (("edge",32767,0,6), ("sum",0,3,9),
                          ("bypass",0,-1,3), ("loss",0,1,3)):
        runs = [run(tag+str(i), {u: -l}, {add(u, u): w}, finish=4 if tag == "loss" else 2)
                for i, (w, l) in enumerate(itertools.product((0, n), (p, q)))]

        def values(t, site):
            return [at(f, t, site) for f in runs]

        def dif(a, b, c, d):
            return a-b-c+d

        for t in (-1, 0, 1):
            for z in set().union(*(f[t] for f in runs)):
                assert dif(*values(t, z)) % 65536 == 0
        sums = [sum(parent(f, 2, O)[:6]) for f in runs]
        defect = (dif(*values(2, O))+M) % 65536 - M
        e = dif(*[(s+1) % 3 - 1 for s in sums])
        assert (defect-21845*e) % 65536 == 0
        law = dict(sums=sums, E=e, crossings=-dif(*sums)//65536, defect=defect)
        check(dict(law=law, centre=values(2, O)), expected["L4"][tag])
        if tag == "edge":
            assert defect == 21845 and values(2, O) == [10922, 0, -10922, 1]
        if tag == "bypass":
            assert values(1, u) == [0,-1,1,0] and values(2, uv) == [0,0,1,0]
        if tag == "loss":
            assert values(3, v) == [0,0,0,1] and values(2, uv) == [0,0,1,1]
            assert values(3, (-1,0,0)) == values(4, O) == [0]*4

    def fixture(tag, x):
        key = tag+str(x)
        start(key)
        f = {t: {} for t in ticks}
        if tag == "residual":
            f[6][sites[1]["H"]] = M+1
        elif tag != "blank":
            for j in signs:
                f[9][sites[j]["R"]] = f[10][sites[j]["S"]] = M+j
            if x:
                for t, r, w in [(7,"H",-x), (9,"H",x), (10,"B",x),
                                (11,"A",x if tag != "early" else 0),
                                (6,"A",x if tag != "clean" else 0)]:
                    if w:
                        f[t][sites[x][r]] = M+w
                f[0][O] = M+x
        return keep(key, f)

    clean = {x: fixture("clean", x) for x in (*signs, 0)}
    constant = dict.fromkeys(clean, clean[0])
    for r, times in [("H",(7,8,9)), ("B",(10,)), ("A",(11,))]:
        assert readable(clean, r, times) and not readable(constant, r, times)
    for x in clean:
        check(events(clean[x]), pattern(x))
        assert (events(constant[x]) == pattern(x)) == (x == 0)
    check(observe(fixture("blank", 0), 7)[0], [0, 0])
    check(observe(fixture("residual", 1), 7)[0], [1, 0])
    check(events(fixture("early", 1))["A"], [[6,1]])
    check(events(fixture("duplicate", 1))["A"], [[6,1],[11,1]])
    assert len(bills) == 29
    check(bills, expected["histories"])
    vals = [1,1,0,0,0,0]
    assert row(vals+[None]) is None and row(vals+[3]) == -2 and row(vals+[0]) == 1
    return hashlib.sha256(ref).hexdigest()


def vacant(m):
    return {p: M+w for j, a in sites.items()
            for names, cycle in (("RU", (0,-1,0,1,0,0)), ("ST", (-1,0,0,0,1,0)),
                                 ("D", (1,0,-1,0)))
            if (w := j*cycle[m % len(cycle)]) for r in names for p in [a[r]]}


def reconstruct(case, x):
    lag, now = [{p: w-M for p, w in vacant(t).items()} for t in (8,9)]
    now[sites[x]["H"]] = x
    if case == "full":
        source = (quiet / "CURRENTS.md").read_text(encoding="utf-8").replace("−", "-")
        fields = re.findall(r"^\| \(([-,\d]+)\) \| (-?\d+) \| (-?\d+) \|$", source, re.M)
        lag = {frame(x, tuple(map(int, point.split(",")))): int(pos if x == 1 else neg)
               for point, pos, neg in fields}
        assert len(lag) == len(fields) == 23
    else:
        lag[sites[x]["L"]] = 2*x
        if case == "small":
            now[sites[x]["K"]] = 2*x
    return run(case+str(x), lag, now, release=9)


def check_local(f, x):
    for j, a in sites.items():
        for t in (7, 8):
            assert sum(parent(f, t+1, a["H"])[:6]) in (-1,0,1)
        for r in "HIJZBARSTU":
            expected = ([0,-x,0,x] if r == "H" and j == x else
                        [at(vac, t, a[r]) for t in range(6,10)])
            check([at(f, t, a[r]) for t in range(6,10)], expected)


def route(f, x, erased=False):
    check(events(f, 7), pattern(0 if erased else x))
    data = {}
    for j, a in sites.items():
        h = x if j == x else 0
        b = h if not erased else 0
        check([at(f, t, a["A"]) for t in range(10,14)], [0,b,0,-2*b])
        check([at(f, t, a["B"]) for t in range(10,14)], [b,0,-b,0])
        check(parent(f, 10, a["X"]),
              [h if q == a["H"] else 0 for q in faces(a["X"])] + [0])
        assert row(parent(f, 10, a["X"])) == at(f, 10, a["X"]) == 0
        for t, r, order, main, clk, lag in [(10,"B","HRACEF",h,j,0),
                                           (11,"A","BSXVNM",b,j,0),
                                           (13,"A","BSXVNM",-b,-j,b)]:
            assert {a[s] for s in order} == set(faces(a[r]))
            v = [at(f, t-1, a[s]) for s in order] + [at(f, t-2, a[r])]
            check(v, [main,clk,0,0,0,0,lag])
            check(row(v), main if t != 13 else -2*b)
            data[f"{r}{t}/{j}"] = v
            if t < 13:
                assert row(v[:1]+[0]+v[2:]) == 0
                if t == 11:
                    for mask, result in (("X", b), ("B", 0), ("BX", 0)):
                        patched = [at(vac if s in mask else f, 10, a[s]) for s in order]
                        check(row(patched+[lag]), result)
    return data


def changes(f, t):
    return {p for p in set(f[t]).union(vac[t]) if f[t].get(p) != vac[t].get(p)}


def costs(f):
    log = collections.defaultdict(list)
    for t in range(14):
        diff = list(changes(f, t-1)) + list(changes(f, t))
        log["changedSlots"].append(len(diff))
        log["occupiedSlots"].append(len(f[t-1])+len(f[t]))
        log["occupiedSites"].append(len(set(f[t]).union(f[t-1])))
        log["onReceiver"].append(sum(p in apparatus.values() for p in diff))
        log["onSourceSide"].append(sum(sum(p) <= 0 for p in diff))
    return dict(log)


def protected(t, p):
    return sum(p) > max(t, 0)


def tsv(name, rows):
    body = (base / name).read_text().splitlines()[1:]
    check(len(rows), len(body))
    for got, saved in zip(rows, body):
        check("\t".join(map(str, got)), saved)


def histories():
    global vac
    ref = controls()
    initial = {a[r]: j if r == "D" else -j for j, a in sites.items() for r in "DST"}
    vac = run("vacancy", {}, initial)
    check(vac, {t: vacant(t) for t in ticks})
    check_local(vac, 0)
    route(vac, 0)
    late = {}
    for x in signs:
        f = reconstruct("omit", x)
        check_local(f, x)
        k = edit("omitErase"+str(x), f, vac, 10, "B")
        a = sites[x]
        check([at(k, t, a[r]) for t, r in zip((10,11,11,12,13), "LFHBA")],
              [-2*x,-x,-x,-x,-x])
        check(events(k, 7), pattern(x, 2))
        late[str(x)] = dict(original=events(f), afterErase=events(k), local=events(k, 7))
    check(hist["controls"], dict(allPassed=True, roundTrips=True, signedPrefixAndUse=True,
                                 vacancyCycle=True, previousControlSHA256=ref,
                                 inverse=dict(hidden=None, restored=-2, operands=[1,1,0,0,0,0,3]),
                                 omittedKAfterErase=late))
    pairs = {c+str(x): reconstruct(c, x) for c in ("small","full") for x in signs}
    signed = {**pairs, **{"transfer"+str(x): edit("transfer"+str(x), vac,
              pairs["small"+str(x)], 9, "H") for x in signs}}
    check(hist["hashes"], bills)
    assert hist["attempts"] == len(bills) == 40
    outside = []
    summary["release"] = {}
    for key, f in {**signed, "vacancy": vac}.items():
        x = 0 if f is vac else (1 if key[-2] != "-" else -1)
        saved = hist["cases"][key]
        check(saved["initialOccupied"], {r: pair(f, 0, p) for r, p in apparatus.items()
                                         if p in f[-1] or p in f[0]})
        check(saved["cost"], costs(f))
        check(saved["starts"], events(f))
        check(events(f), pattern(x))
        if x:
            check(route(f, x), saved["firingInputs"])
        if key.startswith("transfer"):
            continue
        check_local(f, x)
        counts = []
        for t in ticks:
            conflicts = [p for p in sorted(changes(f, t)) if protected(t, p)]
            if t > 9:
                assert not conflicts
                continue
            counts.append(len(conflicts))
            for p in conflicts:
                labels = [r+format(j, "+d") for j in signs for r in sites[j] if sites[j][r] == p]
                outside.append([key, t, *p, ",".join(labels) or "exterior",
                                at(vac,t,p), at(f,t,p)])
        check(saved["outsideReachBySlice"], dict(zip(map(str, range(-1,10)), counts)))
        check(saved["offSource"], sum(counts[:2]))
        check(saved["releaseMatches"], not sum(counts[:2]))
        summary["release"][key] = dict(protected=counts[:2], holder=observe(f,0))
        if x:
            assert counts[0] and counts[1]
            for r in "HBA":
                assert any(pair(f,0,sites[x][r]))
    for c in ("small","full"):
        group = {x:pairs[c+str(x)] for x in signs} | {0:vac}
        assert readable(group, "H", (0,)) and readable(group, "H", (7,8,9))
        assert not hist["eligible"][c]
        for r, t in (("B",10), ("A",11)):
            assert not readable(group, r, (9,)) and readable(group, r, (t,))
            for f in group.values():
                check(observe(f, t, r), observe(f, 9))
    tsv("outside.tsv", outside)
    summary.update(calibrations=29, outsideRows=len(outside), omittedK=late)
    return pairs


def continuity(pairs):
    ref = json.loads((base / "holder.json").read_bytes())
    failures = []
    for c in ("small","full"):
        group = {x:pairs[c+str(x)] for x in signs} | {0:vac}
        for test in ("original","sham","erased"):
            arms = {0:vac}
            for x in signs:
                src = group[x]
                if test == "original":
                    arms[x] = src
                    continue
                t, r, donor = (9,"H",src) if test == "sham" else (10,"B",vac)
                key = f"{c}{x}/{test}"
                f = arms[x] = edit(key, src, donor, t, r)
                route(f, x, test == "erased")
                if test == "sham":
                    check(src, f)
                else:
                    assert {p for p in src[10].keys() | f[10].keys()
                            if src[10].get(p) != f[10].get(p)} == {sites[x]["B"]}
                rows = [parent(f,11,sites[j]["H"]) for j in signs]
                check([row(v) for v in rows], [obs[1] for obs in observe(f,11)])
                check(ref["edits"][key], dict(cost=costs(f), displaced=observe(src,t,r),
                                              starts=events(f), holder11Inputs=rows))
            for t in (10,11):
                states = {str(x): observe(f,t) for x, f in arms.items()}
                equal = [[x,y] for x,y in itertools.combinations((1,-1,0),2)
                         if states[str(x)] == states[str(y)]]
                check(ref["triples"][c][test][str(t)],
                      dict(states=states, equal=equal, decodes=not equal))
                failures.extend([c, test, t, *pair] for pair in equal)
    check(failures, [["full", tag, 11, 1, 0] for tag in ("original", "sham")])
    assert ref["totalAttempts"] == len(bills) == 48
    check(bills, hist["hashes"] | ref["hashes"])
    summary.update(collisions=failures, histories=len(bills),
                   digestMapSHA256=hashlib.sha256(canonical(bills)).hexdigest())


# A path of n steps can reach every L1 distance <= n of matching parity.
# The last transition to the other slot consumes a same-site step.
shells = {n: sorted(p for p in itertools.product(range(-n,n+1), repeat=3)
                    if sum(map(abs,p)) <= n and (n-sum(p)) % 2 == 0)
          for n in range(-1,14)}


def leaves(t, p):
    end = 8 if t < 9 else 9
    for u, n in ((end, abs(t-end)), (17-end, abs(t-end)-1)):
        for d in shells[n]:
            yield u, add(p, d)


def cones(roots, end, direction):
    result = collections.defaultdict(set)
    for t, p in roots:
        result[t].add(p)
        for i in range(1, direction*(end-t)+1):
            result[t+i*direction].update(add(p,d) for d in shells[i])
        if direction*(end-t) >= 1:
            result[end+direction].update(add(p,d) for d in shells[abs(t-end)-1])
    return {(t,p) for t in result for p in result[t]}


def define_window():
    roots = set()
    for a in sites.values():
        roots.update(itertools.product(range(6,10), map(a.get,"HIJZBARSTU")))
        roots.update(itertools.product([7,8], faces(a["H"])))
        roots.update(itertools.product(range(9,14), map(a.get,"BA")))
        roots.add((10, a["X"]))
    w = {z for t,p in roots for z in leaves(t,p)}
    obs = cones([(t,p) for t,p in roots if t < 9], 8, 1)
    obs |= cones([(t,p) for t,p in roots if t >= 9], 9, -1)
    check(w, {z for z in obs if z[0] in (8,9)})
    check([[t,list(p)] for t,p in sorted(w)], hist["window"])
    summary["window"] = [sum(t == u for t,p in w) for u in (8,9)]
    return w, obs


def necessary(x):
    must = {}
    for j, a in sites.items():
        for ts, roles in ((range(-1,10), "RSTUBA"), ((-1,0,6,8), "H"),
                          (range(6,10), "IJZ"), ((9,), "CEF"), ((10,), "ASXVNM")):
            for t,r in itertools.product(ts, roles):
                must[t,a[r]] = at(vac,t,a[r])
        if x != j:
            for t, r in itertools.product(range(10,14), "BA"):
                must[t,a[r]] = 0
        must[7,a["H"]] = -x if j == x else 0
        must[9,a["H"]] = x if j == x else 0
        for t,r in ((10,"B"), (11,"A")):
            v = [must[t-1,q] for q in faces(a[r])] + [must[t-2,a[r]]]
            must[t,a[r]] = row(v)
            check(row(v), x if j == x else 0)
    return must


def union_domain(pairs, req):
    roots = observed | set(req[1]) | set(req[-1])
    early = {(t,p) for t,p in roots if t < 8}
    early |= {(t,p) for f in pairs.values() for t in (-1,0) for p in changes(f,t)}
    d = cones(early, 8, 1) | cones(roots, 0, -1)
    parts = {t: sorted(p for u,p in d if u == t) for t in ticks}
    check(hashlib.sha256(canonical(parts)).hexdigest(), projection["domainSHA256"])
    check({str(t):len(parts[t]) for t in parts}, projection["nodeCounts"])
    summary["domain"] = len(d)
    return d


def conflict_rows(key, f, must, lines):
    result = projection["exactWindows"][key]
    reasons = collections.Counter()
    forced = [[], []]
    for t in ticks:
        for p in sorted(changes(f,t) | {q for u,q in must if t == u}):
            a, b = at(vac,t,p), at(f,t,p)
            code = ("R" if a != b and protected(t,p) else "") + ("M" if must.get((t,p),b) != b else "")
            if not code:
                continue
            assert t <= 9 and must.get((t,p),a) == a
            reasons[code] += 1
            record = [key, t, *p, code, a, b]
            outside = sorted(z for z in leaves(t,p) if z not in window)
            for i, free in enumerate((outside, [z for z in outside if not protected(*z)])):
                first = "-"
                if free:
                    u,q = free[0]
                    first = ",".join(map(str,(u,*q)))
                else:
                    forced[i].append([t,list(p)])
                record.extend((len(free), first))
            lines.append(record)
    check(reasons, result["byReason"])
    check(reasons.total(), result["total"])
    check(forced, [result["byWindow"], result["byWindowAndReach"]])
    return [len(block) for block in forced]


def partial(known, t, p, s):
    return [known.get((t+s,q)) for q in faces(p)] + [known.get((t+2*s,p))]


def path(info, known, root, f=None):
    t,p = root
    for u,q,v in info["rows"]:
        check((u,tuple(q)), (t,p))
        check(partial(known,t,p,1), v)
        operands = [(t+1,b) for b in faces(p)] + [(t+2,p)]
        if None in v:
            t,p = operands[v.index(None)]
        else:
            assert f and at(f,t,p) != known[t,p] == row(v)
            t,p = next(z for z in operands if at(f,*z) != known[z])
    assert t in (8,9) and (t,p) not in known
    check(info["leaf"], [t, list(p)])
    assert info["assigned"] is None


def validate_closure(known, info, domain, x, f=None):
    # First check the certificate in its own order. Then prove closure on every
    # complete equation of the domain, independently of the author's pass order.
    check(len(known), info["seedCount"])
    for t,q,s,w in info["implications"]:
        p = tuple(q)
        assert s in signs and (t,p) in domain and (t,p) not in known
        check(row(partial(known,t,p,s)), w)
        known[t,p] = w
    for t,p in domain:
        for s in signs:
            if (t+2*s,p) in known:
                w = row(partial(known,t,p,s))
                if w is not None:
                    assert known[t,p] == w
    for t,a in itertools.product((7,8), sites.values()):
        v = [known.get((t,p)) for p in faces(a["H"])]
        assert None in v or sum(v) in (-1,0,1)
    check({str(t): sum(u == t for u,p in domain-known.keys()) for t in ticks},
          info["openBySlice"])
    check(info["status"], "stalled")
    a = sites[x]
    check({r:known.get((7,a[r])) for r in "CEF"}, info["sidesAt7"])
    if f:
        path(info["holderPath"], known, (-1,a["H"]), f)
        p = frame(x, (3,-1,3))
        assert at(f,3,p) == -2*x and known[3,p] == 0
        path(info["lastConflictPath"], known, (3,p), f)
        inputs = set(leaves(-1,a["H"]))
        free = inputs-known.keys()
        check([len(inputs), len(free)], [1159, info["openLeavesForInitialH"]])
        u,q = min(free)
        check(info["firstOpenLeaf"], [u,list(q)])
        assert not info["changedKnownLeaves"]
        assert all(known[z] == at(f,*z) for z in inputs-free)
        assert at(f,-1,a["H"]) == x
        return len(free)
    for r in "CEF":
        path(info["openSides"][r], known, (7,a[r]))
    assert (8, frame(x, (4,0,2))) not in known
    assert not info["implications"]


def full(f, x, seed, info):
    p = (2,2,5)
    assert (9,p) in window and seed[9,p] == 0
    assert all(((8,q) in window) == (sum(q)==8) for q in faces(p))
    assert all(protected(8,q) for q in faces(p) if sum(q) != 8)
    assert protected(7,p) and seed[7,p] == 0
    values = partial(seed,9,p,-1)
    check(values, [0,32767,0,32767,0,0,0])
    check(row(values), 21845)
    check(len(seed), info["seedCount"])
    check(info["forward"], dict(site=list(p), middle=8, facesAndLag=values,
                                predicted=row(values), required=seed[9,p]))
    assert info["status"] == "conflict" and not info["implications"]
    a = sites[x]
    deps = set(leaves(5,a["A"]))
    assert len(deps) == 63 and deps <= window
    # Invert using only W. Missing an input here raises KeyError.
    values = {z: at(f,*z) for z in window}

    def recover(t, q):
        if t >= 8:
            return values[t,q]
        return row([recover(t+1,b) for b in faces(q)] + [recover(t+2,q)])

    inputs = [a[r] for r in "BSXVNM"]
    check([sum(recover(7,b) for b in faces(q)) for q in inputs],
          [-x,-2*x,-x,-21845-int(x == -1),0,0])
    check([recover(8,q) for q in inputs], [0]*6)
    check([recover(6,q) for q in inputs], [0,-x,0,-7282,0,0])
    bad = recover(5,a["A"])
    assert row([recover(6,q) for q in inputs]+[0]) == bad != 0 == recover(7,a["A"])
    return bad


def projections(pairs):
    req = {x:necessary(x) for x in signs}
    domain = union_domain(pairs, req)
    check({str(t):len(list(leaves(t,O))) for t in range(-1,10)},
          projection["inverseLeafCounts"])
    fixed = {z:at(vac,*z) for z in domain if protected(*z)}
    lines = []
    results = {}
    for key, f in pairs.items():
        x = -1 if "-" in key else 1
        counts = conflict_rows(key, f, req[x], lines)
        info = projection["exactWindows"][key]["propagation"]
        assert all(at(vac,t,p) == at(f,t,p) for t in (8,9) for p in changes(f,t) if protected(t,p))
        seed = fixed | req[x]
        for z in window:
            check(seed.setdefault(z,at(f,*z)), at(f,*z))
        result = results[key] = dict(forced=counts, implications=len(info["implications"]))
        if key.startswith("full"):
            result["actuatorAt5"] = full(f, x, seed, info)
            result["forwardDiscrepancy"] = info["forward"]["predicted"] - info["forward"]["required"]
        else:
            result["free"] = validate_closure(seed, info, domain, x, f)
    tsv("leaves.tsv", lines)
    for x in signs:
        assert all(req[x][z] == fixed[z] for z in fixed.keys() & req[x].keys())
        validate_closure(fixed | req[x], projection["necessaryOnly"][str(x)], domain, x)
    summary.update(leafRows=len(lines), projection=results, necessaryOnly="both stalled")


hist = json.loads((base / "history.json").read_bytes())
projection = json.loads((base / "projection.json").read_bytes())
window, observed = define_window()
examples = histories()
projections(examples)
continuity(examples)
print(json.dumps(summary, sort_keys=True, indent=2))
