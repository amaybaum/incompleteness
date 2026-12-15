"""Exact booked histories, recording and causal comparisons."""
import hashlib
import itertools
import json
from pathlib import Path

from domain import (
    A, B, C, D, H, R, RU, RV, RW, SIGNS, INPUTS, HOLD, READ, INLET,
    SQUARE, ZONE, X, Y, Z, EMPTY, O, add, sub, rho, g, faces, parents,
    output, kicks, evolve, rewind, pair, project, digest, starts, replace,
    first_mix, access, check_window, check_use, check_acts, commitment,
    record_collisions, report, save,
)


def control_gate():
    buf = Path("controls.json").read_bytes()
    assert hashlib.sha256(buf).hexdigest() == "ab8d92af8083cd3281cfdc9837b0c872f11c0967eeb2cc92bb08d3d984ee5061"
    data = json.loads(buf)
    assert len(data["histories"]) == 29
    for k in ("signedSpread", "K2", "boundary", "reversedAll22Q", "scorer"):
        assert data[k] is True


def patch(n):
    return [p for p in itertools.product(range(-n, n+1), repeat=3) if sum(p) == 0]


def release(params, x, variant="paired"):
    n, d, q, r = params
    assert variant in ("paired", "front", "delay")
    assert n in (1, 2) and d in INPUTS and x in INPUTS
    assert (q in (0, 2, 4) and r in SIGNS) or (q == -1 and r == 0)
    a, b = {}, {}
    if x:
        src = a if variant == "delay" else b
        for p in patch(n):
            src[p] = -x if variant == "delay" else x
            if variant != "front":
                src[sub(p, (1, 1, 0))] = -src[p]
    for j in SIGNS:
        if d:
            b[D[j]] = j*d
        if q == 0:
            a[R[j]] = a[RW[j]] = j*r
        if q == 2:
            a[R[j]] = a[RW[j]] = b[RU[j]] = b[RV[j]] = -j*r
        if q == 4:
            b[RU[j]] = b[RV[j]] = j*r
    assert set(a).isdisjoint(b) and all(v in SIGNS for v in (*a.values(), *b.values()))
    assert not (set(HOLD + READ) & (a.keys() | b.keys()))
    return a, b


def family(params):
    n, d, q, r = params
    return (params, (n, 0, q, r), (n, d, -1, 0), (n, 0, -1, 0))


def line(params):
    return ",".join(map(str, params))


def cardinality(state):
    a, b = state
    return len(a)+len(b), len(a.keys() | b.keys())


def changed(u, v):
    """Number of lag and current coordinates that differ, respectively."""
    return [sum(a.get(p, 0) != b.get(p, 0) for p in a.keys() | b.keys())
            for a, b in zip(u, v)]


def magnitude(state):
    sizes = [abs(v) for s in state for v in s.values()]
    return sum(sizes), max(sizes, default=0)


def support(state):
    return state[0].keys() | state[1].keys()


def cost(tr):
    # Charges both slots. An edit's displaced pairs are also recorded separately.
    sites = set()
    shifts = []
    for t, cut in enumerate(tr):
        occupied = support(cut)
        layers = list(map(sum, occupied)) or [None]
        extent = (min(layers), max(layers))
        shifts.append((*cardinality(cut), *magnitude(cut), *extent,
                       *([0, 0] if t == 0 else changed(tr[t-1], cut)),
                       len(sites - occupied)))
        sites.update(occupied)
    initial = support(tr[0])
    box = [[min(p[i] for p in sites), max(p[i] for p in sites)] for i in range(3)] if sites else []
    return dict(cuts=shifts, box=box, visited=len(sites), new=len(sites - initial))


def key(params, x, variant="paired", relay=False, edit=""):
    return line((*params, x, "relay" if relay else variant, edit or "base"))


def store_trace(book, label, tr, relay=False, edit=None):
    assert label not in book and len(tr) == 14
    rewind(tr, relay, edit)
    book[label] = dict(sha256=digest(tr), act=starts(tr, A), bridge=starts(tr, B),
                       price=cost(tr))


def triplet(book, params, variant="paired", relay=False):
    runs = {}
    for x in INPUTS:
        tr = evolve(release(params, x, variant), relay=relay)
        store_trace(book, key(params, x, variant, relay), tr, relay)
        runs[x] = tr
    # Initial sign comes from the two loaded patches. The whole complement is fixed.
    for x in SIGNS:
        for s, t in zip(runs[x][0], runs[0][0]):
            assert {p: v for p, v in s.items() if sum(p) > 0} == t
        assert project(runs[x][0], HOLD) == project(runs[0][0], HOLD)
        slot = 0 if variant == "delay" else 1
        assert runs[x][0][slot][O] == (-x if slot == 0 else x)
    return runs


def reader_match(runs, disabled, values=INPUTS):
    for t, x, p in itertools.product(range(10), values, HOLD+READ):
        v, w = pair(runs[x][t], p), pair(disabled[x][t], p)
        if v != w:
            return [t, x, p, v, w]
    return []


def dist(p, q):
    return sum(map(abs, sub(p, q)))


def wide_match(runs, disabled):
    changes = []
    for x in INPUTS:
        a, b = runs[x][9], disabled[x][9]
        for p in sorted((support(a) | support(b)) - set(SQUARE)):
            if min(dist(p, q) for q in A.values()) <= 4 and pair(a, p) != pair(b, p):
                changes.append([x, p, pair(a, p), pair(b, p)])
    return changes


def current(tr, t, p):
    return tr[t][1].get(p, 0)


def transit(free, x):
    """Actual new nonzero face chain on each successive leading layer."""
    tr = free[x]
    links = {p: [p] for p in tr[0][1] if sum(p) == 0}
    counts = [len(links)]
    chains = []
    for t in (1, 2, 3):
        next_links = {}
        for p in sorted(tr[t][1]):
            if sum(p) == t:
                assert all(pair(cut, p) == EMPTY for cut in tr[:t])
                assert not current(free[0], t, p)
                incoming = [q for q in faces(p) if q in links]
                assert incoming
                next_links[p] = links[incoming[0]] + [p]
        links = next_links
        counts.append(len(links))
    chains.extend(links[h] for h in HOLD if h in links)
    return dict(layerCounts=counts, chains=chains)


def paths_at_launch(free, live, x):
    details = transit(free, x)
    details["inputContrasts"] = [
        [t, p, parents(free[x][t-1], p), parents(live[x][t-1], p)]
        for path in details["chains"] for t, p in enumerate(path) if t and
        parents(free[x][t-1], p) != parents(live[x][t-1], p)]
    return details


def probe(n, tr):
    """A central and a displaced moving sample, and the two fixed H sites."""
    rows = []
    for t, state in enumerate(tr):
        point = ((t+2)//3, (t+1)//3, t//3)
        row = []
        for p in (point, add(point, (n, -n, 0)), *HOLD):
            v = pair(state, p)
            parents_here = parents(state, p)
            s = sum(parents_here[:6])
            row.append((*v, s, s-3*g(s)))
        rows.append(row)
    return rows


def emission(n, free):
    rows = {}
    for x in INPUTS:
        tr = free[x]
        rows[x] = dict(samples=probe(n, tr), span=[], tails=[])
        for t, state in enumerate(tr):
            layers = {}
            for p in support(state):
                both = pair(state, p)
                cell = layers.setdefault(sum(p), [0, 0, 0])
                cell[0] += 1
                cell[1] += int(bool(both[1]))
                cell[2] += int(bool(both[0]) and not both[1])
            rows[x]["span"].append(layers)
            # Back-propagating emission and lag-only returns in the original patch.
            rows[x]["tails"].append([
                sum(sum(p) < -2 for p in state[1]),
                sum(bool(state[0].get(p)) and not state[1].get(p) for p in support(tr[0])),
                sum(p not in state[1] for p in state[0])])
    return rows


def causal_edge(n, p, t):
    """Count accessible initial boundary and omitted plane sites, by patch."""
    counts = []
    for off in (O, (-1, -1, 0)):
        centre = sub(p, off)
        within = missing = 0
        for i in range(centre[0]-t, centre[0]+t+1):
            for j in range(centre[1]-t, centre[1]+t+1):
                q = (i, j, -i-j)
                delta = t - dist(centre, q)
                if delta >= 0 and delta % 2 == 0:
                    height = max(map(abs, q))
                    within += int(height == n)
                    missing += int(height > n)
        counts.append([within, missing])
    return counts


def changed_points(a, b):
    return [p for p in sorted(support(a) | support(b)) if pair(a, p) != pair(b, p)]


def input_nodes(t, p):
    """Input current nodes of the update producing current (t,p)."""
    return [(t-1, q) for q in faces(p)] + [(t-2, p)]


def mixed(n, free, runs, x):
    """Global earliest defect and continuous mixed-difference paths to marks."""
    tr, ap, src, blank = runs[x], runs[0], free[x], free[0]
    assert not support(blank[0])
    departures = {}
    first = []
    count = []
    for k in (0, 1):
        for p in support(tr[0]) | support(ap[0]) | support(src[0]):
            assert tr[0][k].get(p, 0) == rho(ap[0][k].get(p, 0)+src[0][k].get(p, 0))
    for t in range(1, 14):
        mismatch = []
        for p in sorted(tr[t][1].keys() | ap[t][1].keys() | src[t][1].keys()):
            delta = rho(current(tr, t, p)-current(ap, t, p)-current(src, t, p))
            if not delta:
                continue
            prior = [a for a in input_nodes(t, p) if a in departures]
            if prior:
                departures[t, p] = prior[0]
            else:
                raw = [parents(a[t-1], p) for a in (blank, src, ap, tr)]
                law = first_mix(*raw)
                assert law["defect"] == delta
                departures[t, p] = None
                if not first:
                    mismatch.append([t, p, law, causal_edge(n, p, t)])
        count.append(sum(k == t for k, _ in departures))
        if not first:
            first = mismatch
    marked = []
    for p in HOLD:
        for t in (6, 7):
            node = (t, p)
            if node not in departures:
                continue
            chain = []
            while node is not None:
                chain.append(node)
                node = departures[node]
            tick, site = chain[-1]
            law = first_mix(*(parents(a[tick-1], site) for a in (blank, src, ap, tr)))
            marked.append([chain[::-1], law])
    return dict(first=first, counts=count, markRoutes=marked)


def trace_arm(live, other, node):
    """A continuous changed-input chain to a changed launch slot."""
    path = [node]
    while path[-1][0] > 0:
        t, p = path[-1]
        l, r = (parents(tr[t-1], p) for tr in (live, other))
        assert current(live, t, p) != current(other, t, p)
        i = next(i for i in range(7) if l[i] != r[i])
        path.append(input_nodes(t, p)[i])
    return path[::-1]


def joint(runs, absent, x):
    """Trace all changed routes backwards from H, witness the first joint update.

    The endpoint may be a transient H. Report held endpoints independently.
    For each first disjoint joint node the incident and detector substitutions
    use all their respective differing inputs, other inputs frozen.
    """
    live, vacancy, no_d = runs[x], runs[0], absent[x]
    cache = {}

    def routes(t, p):
        if (t, p) in cache:
            return cache[t, p]
        results = {}
        cache[t, p] = results
        if t <= 0 or current(live, t, p) == current(vacancy, t, p):
            return results
        raw, empty, removed = (parents(tr[t-1], p) for tr in (live, vacancy, no_d))
        ix = [i for i in range(7) if raw[i] != empty[i]]
        det = [i for i in range(7) if raw[i] != removed[i]]
        if set(ix).isdisjoint(det) and current(live, t, p) != current(no_d, t, p):
            assert ix and det
            results[(t, p)] = [(t, p)]
        for i in ix:
            for origin, path in routes(*input_nodes(t, p)[i]).items():
                results.setdefault(origin, path+[(t, p)])
        return results

    def describe(path):
        t, p = path[0]
        raw, empty, removed = (parents(tr[t-1], p) for tr in (live, vacancy, no_d))
        ix = [i for i in range(7) if raw[i] != empty[i]]
        det = [i for i in range(7) if raw[i] != removed[i]]
        y = output(p, raw)
        assert y == current(live, t, p)
        arms = []
        for which, vector, other in ((ix, empty, vacancy), (det, removed, no_d)):
            changed_input = list(raw)
            for i in which:
                changed_input[i] = vector[i]
            response = output(p, changed_input)
            assert response != y and response == current(other, t, p)
            incoming = input_nodes(t, p)[which[0]]
            chain = trace_arm(live, other, incoming)
            if other is no_d:
                assert chain[0][1] in D.values()
            else:
                assert sum(chain[0][1]) in (0, -2)
            arms.append(dict(index=which, replacement=vector, output=response, chain=chain))
        return dict(site=p, tick=t, live=raw, output=y, incident=arms[0],
                    detector=arms[1], route=path,
                    bothToEnd=all(current(live, u, s) != current(no_d, u, s)
                                  for u, s in path))

    transient, held = [], []
    for t in range(1, 8):
        for p in HOLD:
            solutions = routes(t, p)
            if solutions:
                chain = solutions[min(solutions)]
                transient.append(chain)
                if t in (6, 7):
                    held.append(chain)
    first = describe(min(transient)) if transient else None
    return dict(first=first, held=[describe(path) for path in held])


def disturbance(params, tr):
    _, d, q, r = params
    a = (0, -1, 0, 0, 0, 1)
    b = (0, 0, -1, 0, 1, 0)

    def expected(p, t):
        for j in SIGNS:
            if p == D[j]:
                return j*d*(1, 0, -1, 0)[t % 4]
            if p in (R[j], RW[j]):
                return j*r*a[(q+t) % 6]
            if p in (RU[j], RV[j]):
                return j*r*b[(q+t) % 6]
        return 0

    events = {}
    for name, sites in (("D", D.values()), ("K2", SQUARE), ("C", C.values())):
        changes = []
        for t in range(14):
            for p in sites:
                u = (expected(p, t-1), expected(p, t))
                v = pair(tr[t], p)
                if u != v:
                    changes.append([t, p, u, v])
        events[name] = [len(changes), changes[:1]]
    return events


def margins(tr):
    hold, bridge, action = [], [], []
    for j in SIGNS:
        for t in (7, 8):
            s = sum(parents(tr[t], H[j])[:6])
            hold.append(1-abs(s))
        for t, p, group in ((9, B[j], bridge), (10, A[j], action)):
            inp = parents(tr[t], p)
            s = sum(inp[:6])
            group.append((s, s-3*g(s), 1-abs(s-3*g(s))))
    return [hold, bridge, action]


def inlet_returns(runs, x):
    """All inward pairs differing from the live vacancy from 7 through horizon."""
    return [[t, p, pair(runs[x][t], p), pair(runs[0][t], p)]
            for t in range(7, 14) for p in INLET
            if pair(runs[x][t], p) != pair(runs[0][t], p)]


def distances(free):
    scores = {}
    for x in INPUTS:
        spans = []
        for t in range(7, 12):
            sites = support(free[x][t])
            common = sites & set(ZONE)
            gap = min((dist(u, v) for u in ZONE for v in sites), default=None)
            spans.append([len(common), gap, sorted(common)])
        scores[x] = spans
    return scores


def reader_statistics(params, runs, free, relay=False):
    return dict(
        window=check_window(runs, free) if free is not None else None,
        read=check_use(runs, relay), acts=check_acts(runs),
        separated=[not record_collisions(runs, HOLD, [t]) for t in (7, 8, 9)],
        clockFree=not record_collisions(runs, HOLD, [7, 8, 9]),
        access=[access(runs, tuple(B.values()), 10),
                access(runs, tuple(A.values()), 11), access(runs, READ, 11)],
        equipment={x: disturbance(params, runs[x]) for x in INPUTS},
        margins={x: margins(runs[x]) for x in INPUTS} if not relay else None,
        ingress={x: inlet_returns(runs, x) for x in SIGNS},
        origins={x: projected_changes(runs[x], runs[0]) for x in SIGNS})


def act_cones(runs, x, t, j):
    """Trace distinction in the exact ancestors of the output current.

    Each current node can reach this current iff its distance fits the time
    remaining with equal parity. Lag at the initial cut enters only at tick 1.
    Keep actual value partitions and direct differences against vacancy.
    """
    target = A[j]
    rows = []
    for u in range(-1, t+1):
        states = [runs[z][max(u, 0)][int(u >= 0)] for z in INPUTS]
        budget = t-u if u >= 0 else t-1
        sites = set().union(*states)
        # singleton labels separated against the other two
        partitions = [0, 0, 0, 0]
        contrasts = []
        for p in sorted(sites):
            diff = budget - dist(target, p)
            if diff < 0 or diff % 2:
                continue
            v = tuple(s.get(p, 0) for s in states)
            if len(set(v)) == 1:
                continue
            if len(set(v)) == 3:
                partitions[3] += 1
            else:
                k = next(i for i in range(3) if v.count(v[i]) == 1)
                partitions[k] += 1
            if v[INPUTS.index(x)] != v[2]:
                contrasts.append(p)
        rows.append([partitions, len(contrasts)])
    return rows


def registry(triplet_runs):
    indices = {}
    rows = []

    def intern(row):
        if row not in indices:
            indices[row] = len(rows)
            rows.append(row)
        return indices[row]

    words = {}
    for label, tr, vacancy, relay in triplet_runs:
        history = []
        for t in range(13):
            for p in (*ZONE, *C.values()):
                raw = parents(tr[t], p)
                comparison = parents(vacancy[t], p)
                delta = tuple(v-w for v, w in zip(raw, comparison))
                drive = kicks(p, raw, relay)
                y = rho(drive-raw[6])
                observed = current(tr, t+1, p)
                history.append(intern((*raw, current(tr, t, p), sum(raw[:6]),
                                       drive, y, observed, *delta)))
        words[label] = history
    return dict(sites=(*ZONE, *C.values()), rows=rows, words=words)


def other_records(runs):
    """Residual partitions at cut 9 off H, before B and A respond."""
    indices = {}
    for p in sorted(set().union(*(support(tr[9]) for tr in runs.values())) - set(HOLD)):
        v = tuple(pair(runs[x][9], p) for x in INPUTS)
        if len(set(v)) == 1:
            continue
        group = "three" if len(set(v)) == 3 else str(
            next(x for x, a in zip(INPUTS, v) if v.count(a) == 1))
        indices.setdefault(group, []).append((min(dist(p, q) for q in A.values()), p, v))
    result = {}
    for k, sites in indices.items():
        result[k] = dict(count=len(sites), nearest=min(sites),
                         near=sum(d <= 4 for d, _, _ in sites))
    return result


def add_registry(records, params, runs, variant="paired", relay=False):
    for x in INPUTS:
        records.append((key(params, x, variant, relay), runs[x], runs[0], relay))


def counterfactuals(params, runs, ledger, records, relay=False):
    """The ten allowed tests on otherwise successful designs."""
    comparisons = {}
    for x in SIGNS:
        for name, t, sites, source, y, wanted in (
                ("sham", 9, HOLD, x, x, x), ("eraseH", 9, HOLD, x, 0, 0),
                ("swap", 9, HOLD, x, -x, -x), ("transfer", 9, HOLD, 0, x, x),
                ("eraseB", 10, tuple(B.values()), x, 0, 0)):
            parent = runs[source]
            original = parent[t]
            modified = replace(original, runs[y][t], sites)
            edited = parent[:t]+evolve(modified, 13-t, relay)
            label = key(params, x, relay=relay, edit=name)
            store_trace(ledger, label, edited, relay, (t, original, sites))
            records.append((label, edited, runs[0], relay))
            events = starts(edited, A)
            passed = commitment(edited, wanted) and (name != "sham" or edited == parent)
            comparisons[label] = dict(before=project(original, sites),
                                      after=project(modified, sites),
                                      changed=changed(original, modified),
                                      events=events, ok=passed,
                                      origins=projected_changes(edited, runs[0], t),
                                      residual=[len(changed_points(edited[u], runs[wanted][u]))
                                                for u in range(t, 14)])
    return comparisons


def opportunities(runs):
    """All booked output regions and all actually started actuators."""
    summary = {}
    for x in INPUTS:
        tr = runs[x]
        seen = sorted(set(starts(tr, A)) | {(11, j) for j in SIGNS})
        for t, j in seen:
            summary[line((x, t, j))] = act_cones(runs, x, t, j)
    return summary


def current_path_report(params, runs, free, removed):
    n, *_ = params
    out = {}
    for x in SIGNS:
        event = paths_at_launch(free, runs, x)
        mixed_delta = mixed(n, free, runs, x)
        # Mixed defects are an independent additivity diagnostic.
        # The two matched sensitivity tests apply only after free arrival.
        contact = joint(runs, removed, x) if event["chains"] else None
        out[x] = dict(front=event, L4=mixed_delta, joint=contact)
    return out


def acquisition(routes):
    for x in SIGNS:
        result = routes[x]
        if not result["front"]["chains"]:
            return [1, "noHFront", x, result["front"]["layerCounts"]]
    for x in SIGNS:
        result = routes[x]
        if result["joint"]["first"] is None:
            return [2, "jointMissing", x]
        if not result["L4"]["first"]:
            return [2, "noMixedDeparture", x]
    return []


def require_mark_paths(runs, routes):
    """After free clearance every differing H component has a mixed departure."""
    for x in SIGNS:
        affected = {(t, h) for h in HOLD for t in (6, 7)
                    if current(runs[x], t, h) != current(runs[0], t, h)}
        verified = {chain[-1] for chain, _ in routes[x]["L4"]["markRoutes"]}
        assert affected and affected == verified


def price_order(params):
    return (*cardinality(release(params, 1)), *params)


def removal_evidence(rem):
    recorded = [not record_collisions(rem, HOLD, [t]) for t in (7, 8, 9)]
    return dict(marked=recorded, clockFree=not record_collisions(rem, HOLD, (7, 8, 9)),
                read=check_use(rem), acts=check_acts(rem),
                commitment=[commitment(rem[x], x) for x in INPUTS])


def primary_decision(params, all_runs, observations, routes, ledger, records):
    live, minus_d, off, alone = family(params)
    runs, disabled = all_runs[live], all_runs[off]
    failure = acquisition(routes[live])
    removal = removal_evidence(all_runs[minus_d])
    if not failure and (removal["clockFree"] and not removal["acts"] and not removal["read"]):
        failure = [2, "removalPreserves"]
    direct = observations[live]
    if not failure and direct["window"]:
        failure = [3, *direct["window"]]
    if not failure:
        require_mark_paths(runs, routes[live])
        if direct["read"]:
            failure = [4, *direct["read"]]
    if not failure and direct["acts"]:
        failure = [5, *direct["acts"]]
    projection = reader_match(runs, disabled)
    wide = wide_match(runs, disabled)
    if not failure:
        gone = acquisition(routes[off])
        if projection:
            failure = [6, "disabledMismatch", *projection]
        elif gone:
            failure = [6, "disabledAcquisition", *gone]
        elif observations[off]["window"]:
            failure = [6, "disabledWindow", *observations[off]["window"]]
        else:
            require_mark_paths(disabled, routes[off])
            for x in INPUTS:
                events = starts(disabled[x], A)
                if events:
                    failure = [6, "disabledActs", x, events]
                    break
    interventions = {}
    if not failure:
        interventions = counterfactuals(params, runs, ledger, records)
        rejected = [k for k, v in interventions.items() if not v["ok"]]
        if rejected:
            failure = [7, "edits", rejected]
    return dict(
        completed=failure[0]-1 if failure else 7, failure=failure,
        removal=removal, disabledMismatch=projection, wideChanges=wide,
        byInput={x: reader_match(runs, disabled, (x,)) for x in INPUTS},
        edits=interventions, initial=cardinality(runs[1][0]))


def phase_pairs(params, all_runs, decisions):
    out = []
    for p, q in itertools.combinations(params, 2):
        if p[:2] != q[:2]:
            continue
        runs, alt = all_runs[p], all_runs[q]
        narrow = reader_match(runs, alt)
        wide = wide_match(runs, alt)
        common = not narrow and min(decisions[z]["completed"] for z in (p, q)) >= 3
        out.append(dict(first=p, second=q, mismatch=narrow, wide=wide,
                        matched=common, isolated=common and not wide,
                        byInput={x: reader_match(runs, alt, (x,)) for x in INPUTS},
                        acts=[[starts(f[x], A) for x in INPUTS] for f in (runs, alt)]))
    assert len(out) == 60
    return out


def difference_origins(tr, reference, t, p, cut):
    """Continuous current-difference paths back to the two slots at cut.

    Return one row per reachable changed slot, stopping at the cut even
    when that cut has edits. This establishes dependence candidates only.
    """
    if t <= cut or current(tr, t, p) == current(reference, t, p):
        return []
    pending = [(t, p)]
    seen = set()
    sources = {}
    while pending:
        u, site = pending.pop()
        if (u, site) in seen:
            continue
        seen.add((u, site))
        a, b = (parents(r[u-1], site) for r in (tr, reference))
        for v, w, node in zip(a, b, input_nodes(u, site)):
            if v == w:
                continue
            if node[0] <= cut:
                sources[node] = (v, w)
            else:
                pending.append(node)
    return [(k, site, *v) for (k, site), v in sorted(sources.items())]


def projected_changes(tr, vacancy, cut=9):
    targets = {(t, k[j]) for j in SIGNS for t, k in ((10, B), (11, A))}
    targets.update((t, A[j]) for t, j in starts(tr, A)+starts(vacancy, A))
    return [(t, p, difference_origins(tr, vacancy, t, p, cut))
            for t, p in sorted(targets) if t > cut]
