"""Trace each conflict, then use only exact implications on the stated stencils."""
import hashlib
import json
from pathlib import Path
import sys
from replay import (CASES, SIGNS, SITE, changed, encoded, equation, faces, g, load,
                    operands, protected, save, usage, window, y)


def required(x, vacancy):
    """Necessary unedited observations only. Keep all unprescribed inputs free."""
    must = {}

    def put(t, r, w):
        p = a[r]
        assert must.setdefault((t, p), w) == w

    for j, a in SITE.items():
        h = x if j == x else 0
        for t in (-1, 0):
            put(t, "H", 0)
        for t, w in enumerate((0, -h, 0, h), 6):
            put(t, "H", w)
            for r in "IJZ":
                put(t, r, y(vacancy, t, a[r]))
        for t in range(-1, 10):
            for r in "RSTU":
                put(t, r, y(vacancy, t, a[r]))
            for r in "BA":
                put(t, r, 0)
        for t, rs in ((9, "RACEF"), (10, "SXVNM")):
            for r in rs:
                put(t, r, y(vacancy, t, a[r]))
        put(10, "A", 0)
        # These two currents already follow by rounding the prescribed parent rows.
        put(10, "B", h)
        put(11, "A", h)
        if not h:
            for t in range(10, 14):
                for r in "BA":
                    put(t, r, 0)
    return must


def domain(fs, must, observed):
    """Union the finite stencils across both signs and both examples."""
    obs = observed | set().union(*(m.keys() for m in must.values()))
    v = fs["vacancy"]
    earlier = set()
    for f in fs.values():
        earlier.update((t, p) for t in (-1, 0) for p in changed(f, v, t))
    for t in range(-1, 8):
        earlier.update((t, p) for s, p in obs if s == t)
        layer = [p for s, p in earlier if s == t]
        earlier.update(n for p in layer for n in operands(t, p, 1))
    past = set(obs)
    for t in range(13, 0, -1):
        layer = [p for s, p in past if s == t]
        past.update(n for p in layer for n in operands(t, p, -1))
    all_nodes = past | earlier
    return {t: sorted(p for s, p in all_nodes if s == t) for t in range(-1, 14)}


def offsets():
    """Exact inverse leaves relative to the queried site. No bounding cube."""
    leaves = {8: [(8, (0, 0, 0))], 9: [(9, (0, 0, 0))]}
    for t in range(7, -2, -1):
        leaves[t] = sorted({(u, (a+i, b+j, c+k))
                            for s, (a, b, c) in operands(t, (0, 0, 0), 1)
                            for u, (i, j, k) in leaves[s]})
    return leaves


def conflict_list(f, v, must):
    """Union the release/reach and earlier mandatory-value failures."""
    rows = []
    for t in range(-1, 14):
        for p in sorted(changed(f, v, t) | {p for s, p in must if s == t}):
            reasons = ""
            value = y(f, t, p)
            if protected(t, p) and y(v, t, p) != value:
                reasons += "R"
            if must.get((t, p), value) != value:
                reasons += "M"
            if reasons:
                assert t <= 9 and must.get((t, p), y(v, t, p)) == y(v, t, p)
                rows.append((t, p, reasons))
    return rows


def trace(key, f, v, rows, fixed, leaves, out):
    """Write all conflicts and the first free leaf before and after reach masking."""
    summary = dict(total=len(rows), byWindow=[], byWindowAndReach=[], byReason={})
    for t, p, why in rows:
        ni = nj = 0
        first = second = None
        a, b, c = p
        for s, (i, j, k) in leaves[t]:
            q = (a+i, b+j, c+k)
            if (s, q) in fixed:
                continue
            ni += 1
            if first is None:
                first = (s, *q)
            if not protected(s, q):
                nj += 1
                if second is None:
                    second = (s, *q)
        if not ni:
            summary["byWindow"].append((t, p))
        if not nj:
            summary["byWindowAndReach"].append((t, p))
        counter = summary["byReason"]
        counter[why] = counter.get(why, 0)+1
        row = [key, t, *p, why, y(v, t, p), y(f, t, p), ni, label(first), nj, label(second)]
        out.write("\t".join(map(str, row))+"\n")
    return summary


def label(n):
    return ",".join(map(str, n)) if n else "-"


def proof_row(t, p, step, known):
    old = known[t][p]
    inputs = [known[s][q] for s, q in operands(t, p, step)]
    applied = equation(inputs)
    assert old != applied
    # Whichever direction exposed the contradiction, check the ordinary forward row.
    if step == 1:
        forward = [*inputs[:6], old]
        observed = inputs[-1]
    else:
        forward, observed = inputs, old
    calculated = equation(forward)
    assert calculated != observed
    return dict(site=p, middle=t+step, facesAndLag=forward,
                predicted=calculated, required=observed)


def first_unresolved(known, root, f=None):
    """One dependency chain. At each open row follow the first unknown operand."""
    path = []
    t, p = root
    while t < 8:
        deps = operands(t, p, 1)
        values = [known[s].get(q) for s, q in deps]
        path.append((t, p, values))
        if None in values:
            t, p = deps[values.index(None)]
        else:
            # A required correction can already have propagated to an operand.
            assert f is not None and known[t][p] != y(f, t, p)
            t, p = next((s, q) for s, q in deps if y(f, s, q) != known[s][q])
    return dict(rows=path, leaf=(t, p), assigned=known[t].get(p))


def propagate(domain, v, must, x, fixed=None, f=None):
    known = {t: {p: y(v, t, p) for p in domain[t] if protected(t, p)}
             for t in domain}
    for (t, p), w in must.items():
        assert known[t].setdefault(p, w) == w
    if fixed is not None:
        for t, p in fixed:
            w = y(f, t, p)
            assert known[t].setdefault(p, w) == w

    log = []
    info = dict(seedCount=sum(map(len, known.values())), implications=log)
    # Inspect the shared upper site in the two observed full tables first.
    shared = (2, 2, 5)
    if fixed is not None:
        row = [known[s].get(q) for s, q in operands(7, shared, 1)]
        got = equation(row)
        if got is not None and got != known[7][shared]:
            info.update(status="conflict", forward=proof_row(7, shared, 1, known))
            return info

    while True:
        before = len(log)
        for step, ticks in ((1, range(11, -2, -1)), (-1, range(1, 14))):
            for t in ticks:
                mid, sub = known[t+step], known[t+2*step]
                for p in domain[t]:
                    if p not in sub:
                        continue
                    value = equation([*(mid.get(q) for q in faces(p)), sub[p]])
                    if value is None:
                        continue
                    if p not in known[t]:
                        known[t][p] = value
                        log.append((t, p, step, value))
                    elif known[t][p] != value:
                        info.update(status="conflict", forward=proof_row(t, p, step, known))
                        return info
        for t in (7, 8):
            for a in SITE.values():
                row = [known[t].get(q) for q in faces(a["H"])]
                if None not in row and g(sum(row)) != 0:
                    info.update(status="conflict", drive=[t, a["H"], row, g(sum(row))])
                    return info
        if len(log) == before:
            break

    a = SITE[x]
    sides = {r: known[7].get(a[r]) for r in "CEF"}
    info.update(status="stalled", sidesAt7=sides,
                openBySlice={t: len(domain[t])-len(known[t]) for t in known})
    if f is None:
        info.update(openSides={r: first_unresolved(known, (7, a[r]))
                              for r, value in sides.items() if value is None})
    else:
        t, p, _ = max(conflict_list(f, v, must))
        info["lastConflictPath"] = first_unresolved(known, (t, p), f)
        info["holderPath"] = first_unresolved(known, (-1, a["H"]), f)
        # A completion correcting the initial holder must differ on the inverse leaves.
        # Specify which leaves remain unknown even after all exact implications.
        root = a["H"]
        free, altered = [], []
        for s, d in LEAVES[-1]:
            q = tuple(i+j for i, j in zip(root, d))
            if q not in known[s]:
                free.append((s, q))
            elif y(f, s, q) != known[s][q]:
                altered.append((s, q, y(f, s, q), known[s][q]))
        info.update(openLeavesForInitialH=len(free), firstOpenLeaf=next(iter(free), None),
                    changedKnownLeaves=altered)
    return info


def main(root):
    data, fs = load(root)
    assert len(fs) == 5 and not any(data["eligible"].values())
    v = fs["vacancy"]
    observed, fixed = window()
    assert encoded(sorted(fixed)) == encoded(data["window"])
    must = {x: required(x, v) for x in SIGNS}
    nodes = domain(fs, must, observed)
    node_sets = {t: set(ps) for t, ps in nodes.items()}
    # All known cut-9 slots beyond reach have the actual vacancy values.
    assert all(y(f, t, p) == y(v, t, p) for f in fs.values() for t in (8, 9)
               for p in nodes[t] if protected(t, p))
    info = dict(nodeCounts={t: len(ps) for t, ps in nodes.items()},
                domainSHA256=hashlib.sha256(encoded(nodes)).hexdigest(),
                inverseLeafCounts={t: len(leaves) for t, leaves in LEAVES.items()},
                exactWindows={}, necessaryOnly={})
    with (root/"leaves.tsv").open("x", encoding="ascii", newline="") as out:
        out.write("history\tslice\ti\tj\tk\treason\tvacancy\tactual"
                  "\toutsideW\tfirst\talsoUnprotected\tfirstUnprotected\n")
        for case in CASES:
            for x in SIGNS:
                key = f"{case}{x}"
                f = fs[key]
                rows = conflict_list(f, v, must[x])
                count = data["cases"][key]["outsideReachBySlice"]
                assert sum("R" in r for _, _, r in rows) == sum(count.values())
                assert all(p in node_sets[t] for t, p, _ in rows)
                record = trace(key, f, v, rows, fixed, LEAVES, out)
                record["propagation"] = propagate(nodes, v, must[x], x, fixed, f)
                info["exactWindows"][key] = record

    for x in SIGNS:
        info["necessaryOnly"][str(x)] = propagate(nodes, v, must[x], x)
    save(root/"projection.json", info)
    print(json.dumps({k: r["propagation"]["status"] for k, r in info["exactWindows"].items()}))
    print(json.dumps({k: r["status"] for k, r in info["necessaryOnly"].items()}))
    usage()


if __name__ == "__main__":
    LEAVES = offsets()
    main(Path(sys.argv[1]))
