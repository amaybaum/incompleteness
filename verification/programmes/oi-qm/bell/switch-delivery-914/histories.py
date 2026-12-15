"""Joint prefix laws, projected commitments, support witnesses and timing."""
from collections import Counter, defaultdict
from itertools import combinations, product
from mechanism import LAYOUTS, SOURCES, TICKS, NIL, save_dicts, seq
from ring import BITS, PORTS, STRIPS, SIZE, SITES, compare, digits, dist, save_rows

PREFIX = ("P", "Y", "W", "Q", "R")
SNAP = tuple(f + which for f in ("J", "C", "Y") for which in ("9", "11", "both"))
OFF = "ff"


def values(a, wing):
    """Exact, chronological records. The local commands are fixed by the context."""
    port, cells = PORTS[wing], STRIPS[wing]
    port_history = parity = strip = record = b""
    for t in TICKS:
        pair = a.pair(t, port)
        port_history += bytes(pair)
        parity += bytes([pair[1] % 2])
        state = bytes(v for i in cells for v in a.pair(t, i))
        strip += state
        record += state
        yield "P", t, port_history
        yield "Y", t, parity
        yield "W", t, strip
        yield "Q", t, record
        if t < 18:
            # Lag is in state. Exclude the future output.
            record += bytes(v for i in cells for v in a.read(t, i)[1:5])
        yield "R", t, record
    for label, proj in (("J", lambda pair: pair),
                        ("C", lambda pair: (pair[1],)),
                        ("Y", lambda pair: (pair[1] % 2,))):
        a9, a11 = proj(a.pair(9, port)), proj(a.pair(11, port))
        yield label + "9", 9, bytes(a9)
        yield label + "11", 11, bytes(a11)
        yield label + "both", 11, bytes(a9 + a11)


def contexts(auto):
    groups = defaultdict(lambda: defaultdict(dict))
    for (L, z, x, y, u, v), trace in auto.items():
        alice, bob = f"{L}{x}{u}", f"{y}{v}"
        groups["A", alice][bob][z] = trace
        groups["B", bob][alice][z] = trace
    assert len(groups) == 12
    for (wing, local), mapping in sorted(groups.items()):
        assert len(mapping) == (4 if wing == "A" else 8)
        assert all(set(table) == set(SOURCES) for table in mapping.values())
        yield wing, local, mapping


def policies(wing, local, mapping):
    """Remote alternatives ordered by program, then by z inside each program."""
    for x, y in combinations(sorted(mapping), 2):
        label = local[:2] if wing == "A" else (x[:2] if x[:2] == y[:2] else "cross")
        yield wing + label, (x,), (y,), NIL
    for L in LAYOUTS:
        if wing == "A" and str(L) != local[:2]:
            continue
        group = sorted(m for m in mapping if wing == "A" or m.startswith(str(L)))
        for i, bit in enumerate("yv" if wing == "A" else "xu"):
            a, b = (tuple(m for m in group if int(m[-2 + i]) == value) for value in BITS)
            assert len(a) == len(b) == 2 and all(
                x[-1 - i] == y[-1 - i] for x, y in zip(a, b))
            yield f"{wing}{L}{bit}", a, b, bit


def read_locations(a, b, t, i):
    # Include each tested selector, left and actual payload of either run.
    return {(i - 1) % SIZE, (i + 1) % SIZE, a.idx[t][i], b.idx[t][i]}


def changed_inputs(a, b, remote, start_sites):
    """Earliest time at each candidate source suffices for all strict exclusions."""
    varied = {i: 0 for i in start_sites}
    for t in TICKS:
        for i in STRIPS[remote]:
            if a.pair(t, i) != b.pair(t, i):
                varied.setdefault(i, t)
            if t == 18:
                continue
            for j in read_locations(a, b, t, i):
                if a.c[t][j] != b.c[t][j]:
                    varied.setdefault(j, t)
            if a.idx[t][i] != b.idx[t][i]:
                varied.setdefault(a.idx[t][i], t)
                varied.setdefault(b.idx[t][i], t)
                varied.setdefault(i, t)
        if t in (1, 3):
            for j in SITES:
                if a.pair(t, j) != b.pair(t, j):
                    varied.setdefault(j, t)
    return varied


def timing(wing, a, b):
    """Compare at fixed z and fixed nuisance choice, even for marginalized laws."""
    dst, remote = PORTS[wing], "B" if wing == "A" else "A"
    initial = tuple(i for i in SITES if a.p[0][i] != b.p[0][i])
    assert a.c[0] == b.c[0] and set(initial) <= set(STRIPS[remote])
    if not initial:
        # Layout can differ as a label while all programmed fields coincide.
        assert all(a.p[t] == b.p[t] and a.c[t] == b.c[t] for t in TICKS)
        return {}
    senders = changed_inputs(a, b, remote, initial)
    due = min(1 if i == PORTS[remote] else 3 for i in initial)
    d0 = min(dist(i, dst) for i in initial)
    candidates = sorted(senders.items())
    boundary = sorted({j for i in STRIPS[wing]
                       for j in ((i - 1) % SIZE, (i + 1) % SIZE, (i + 2) % SIZE)})
    limits = {}
    for j in set(STRIPS[wing]) | set(boundary):
        limits[j] = min((s + dist(i, j), i, s) for i, s in candidates)
    ptime, i0, s0 = limits[dst]
    stime, i1, s1, j1 = min((*limits[j], j) for j in STRIPS[wing])
    info = dict(launch=(d0,), first_current=(d0 + 1,), delivery=(due + 16,),
                P=(ptime, i0, s0, dst, ptime), W=(stime, i1, s1, j1, stime))
    info["Q"] = info["R"] = info["W"]
    # R includes reads at t. Q acquires their contents at the following cut.
    for t in range(18):
        for i in STRIPS[wing]:
            for j in read_locations(a, b, t, i):
                bound, src, start = limits[j]
                if t >= bound:
                    info["R"] = min(info["R"], (t, src, start, j, t))
                    info["Q"] = min(info["Q"], (t + 1, src, start, j, t))
    return info


def clocks(wing, programs, left, right, cache):
    earliest = {}
    for l, r in zip(left, right):
        for z in SOURCES:
            a, b = programs[l][z], programs[r][z]
            if (l, r, z) not in cache:
                cache[l, r, z] = timing(wing, a, b)
            for k, witness in cache[l, r, z].items():
                item = (*witness, a.name, b.name)
                earliest[k] = min(earliest.get(k, item), item)
    return earliest


def law(menu, table, left, right, times):
    history = []
    overlap = []
    first = shared = NIL
    onset = perfect = NIL
    for t in sorted(table):
        code = table[t]
        a, b = ([code[m, z] for m in q for z in SOURCES] for q in (left, right))
        kind, la, lb, gaps, common = compare(a, b)
        history.append(kind)
        overlap.append(f"{common[0]:02x}" if kind == "S" else OFF)
        if kind != "E" and onset == NIL:
            onset = t
            k = next(k for k in gaps if gaps[k])
            first = f"{k:02x}/{gaps[k]}/{seq(la.get(k, ()))}/{seq(lb.get(k, ()))}"
        if kind == "D" and perfect == NIL:
            perfect = t
        if kind == "S" and shared == NIL:
            k = common[0]
            shared = f"{t}/{k:02x}/{seq(la[k])}/{seq(lb[k])}"
    if menu in PREFIX:
        assert len(history) == 19
        assert history == sorted(history, key="ESD".index)
    else:
        assert len(history) == 1
    clock = menu if menu in ("W", "Q", "R") else "P"
    when = "equal"
    if onset != NIL:
        assert clock in times
        when = "early" if onset < times[clock][0] else "open"
    return history, (menu, "".join(history), onset, perfect, when, first, shared, "".join(overlap))


def report(auto, outputs):
    atoms, laws, times = [], [], []
    totals = defaultdict(lambda: defaultdict(lambda: defaultdict(Counter)))
    count = Counter()
    for wing, local, mapping in contexts(auto):
        classes, tables = {}, {}
        cache = {}
        for m in sorted(mapping):
            for z in SOURCES:
                a = mapping[m][z]
                ids = defaultdict(list)
                for menu, t, word in values(a, wing):
                    alphabet = classes.setdefault((menu, t), {})
                    k = alphabet.setdefault(word, len(alphabet))
                    assert k < 128
                    tables.setdefault(menu, {}).setdefault(t, {})[m, z] = k
                    ids[menu].append(f"{k:02x}")
                atoms.append((wing, local, m, f"{z:x}", a.name,
                              *("".join(ids[menu]) for menu in PREFIX + SNAP)))
        assert set(tables) == set(PREFIX + SNAP)
        for group, l, r, bit in policies(wing, local, mapping):
            which = (group, local, seq(l), seq(r), bit, 16 * len(l))
            count[group] += 1
            bounds = clocks(wing, mapping, l, r, cache)
            times.append((*which, *(seq(bounds.get(k, ())) for k in
                                     ("launch", "first_current", "delivery", "P", "W", "Q", "R"))))
            for menu in PREFIX + SNAP:
                h, row = law(menu, tables[menu], l, r, bounds)
                laws.append((*which, *row))
                for t, state in zip(sorted(tables[menu]), h):
                    totals[group][menu][t][state] += 1
    n = sum(count.values())
    assert len(atoms) == 1024 and n == len(times) == 192 and len(laws) == n * 14
    assert sum(count[k] for k in ("A19", "A20", "B19", "B20")) == 96
    assert count["Bcross"] == 64
    head = "group local left right marginalized_test denominator "
    outputs.append(save_rows("atoms.tsv", "wing local remote z trace " + " ".join(PREFIX + SNAP), atoms))
    outputs.append(save_rows("laws.tsv", head + "menu states onset perfect timing gap shared overlap", laws))
    outputs.append(save_rows("clocks.tsv", head + "launch first_current delivery P W Q R", times))
    summary_rows, selected = [], {}
    for g in sorted(totals):
        selected[g] = {"comparisons": count[g]}
        for menu in PREFIX + SNAP:
            for t, tally in sorted(totals[g][menu].items()):
                assert sum(tally.values()) == count[g]
                summary_rows.append((g, menu, t, tally["E"], tally["S"], tally["D"]))
                if (menu in ("P", "R") and t in (9, 11, 13, 18)) or menu in SNAP:
                    key = menu + (str(t) if menu in PREFIX else "")
                    selected[g][key] = [tally[k] for k in "ESD"]
    outputs.append(save_rows("counts.tsv", "group menu tick equal statistical perfect", summary_rows))
    return selected
