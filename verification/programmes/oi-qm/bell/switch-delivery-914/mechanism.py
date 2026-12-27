"""Program construction, actual reads, paired toggles and crossed comparisons."""
from collections import Counter
from itertools import product
from ring import (BITS, CUBE, SITES, SIZE, STRIPS, chain, diff, digits, factors,
                  fingerprint, lift, paths, run, save_rows, trace_table, vector)

LAYOUTS = (19, 20)
SOURCES = range(16)
PROGRAMS = tuple(product(BITS, repeat=4))
TICKS = range(19)
LETTERS = "xyuv"
NIL = "-"
DOT = (0, 0)


def seq(entries):
    return ",".join(map(str, entries)) or NIL


def total(rows, fields):
    rows = list(rows)
    return {f: sum(bool(row[f]) for row in rows) for f in fields.split()}


def save_dicts(path, rows):
    assert rows and all(row.keys() == rows[0].keys() for row in rows)
    return save_rows(path, " ".join(rows[0]), ([row[k] for k in rows[0]] for row in rows))


def on(key, m, bit):
    data = list(key)
    data[2 + m] = bit
    return tuple(data)


def site(L, m):
    return (16, 0, L, 78)[m]


def stem(key):
    L, z, x, y, u, v = key
    return f"{L}{z:x}{x}{y}{v}"


def coherent(a, b, first, last):
    return (all(a.c[t] == b.c[t] and a.p[t] == b.p[t] for t in range(first, last + 1))
            and all(a.idx[t] == b.idx[t] for t in range(first, last)))


def seed(L, z, x, y, u, v):
    name = f"A{L}{z:x}{x}{y}{u}{v}"
    return run(name, 0, 18, vector({8: z // 4, 16: -x, 0: -y, L: -u, 78: -v}),
               vector({8: z % 4}))


def build(outputs):
    auto, extra, cubes, overrides = {}, {}, {}, {}
    for L, z, program in product(LAYOUTS, SOURCES, PROGRAMS):
        key = (L, z) + program
        a = auto[key] = seed(*key)
        assert 4 * a.p[0][8] + a.c[0][8] == z
        assert a.p[0][39 - L] == 0
        for m in range(4):
            assert (-a.p[0][site(L, m)]) % 4 == program[m]
        for port in (0, 16):
            for t in (9, 11):
                assert a.c[t][port] == a.p[t + 1][port] == a.read(t + 1, port)[0]
    for z, (x, y, u, v) in product(SOURCES, PROGRAMS):
        a, b = (auto[L, z, x, y, u, v] for L in LAYOUTS)
        assert a.c[0] == b.c[0]
        assert [i for i in SITES if a.p[0][i] != b.p[0][i]] == ([19, 20] if u else [])
        if not u:
            assert coherent(a, b, 0, 18)

    for key in auto:
        if key[4]:
            continue
        pair = [auto[on(key, 2, u)] for u in BITS]
        cube = []
        for i, j, k in CUBE:
            p = pair[k].p[3]
            c = bytearray(pair[k].c[3])
            c[16], c[15] = pair[i].c[3][16], pair[j].c[3][15]
            c = bytes(c)
            if i == j == k:
                a = pair[i]
                assert (p, c) == (a.p[3], a.c[3])
            else:
                name = "C" + stem(key) + digits((i, j, k))
                a = extra[name] = run(name, 3, 13, p, c)
            cube.append(a)
        assert cube[0] is pair[0] and cube[7] is pair[1]
        # Equal mixed cuts must match in all fields and indices through 13.
        seen = {}
        for a in cube:
            cut = (a.p[3], a.c[3])
            if cut in seen:
                assert coherent(a, seen[cut], 3, 13)
            seen[cut] = a
        cubes[key] = cube
        edited = []
        for u, a in enumerate(pair):
            index = pair[1 - u].idx[3][14]
            name = "I" + stem(key) + str(u)
            b = extra[name] = run(name, 3, 13, a.p[3], a.c[3], index)
            assert all(a.idx[3][i] == b.idx[3][i] and a.pair(4, i) == b.pair(4, i)
                       for i in SITES if i != 14)
            assert b.idx[3][14] == index
            assert b.read(3, 14)[4] == a.c[3][index]
            if a.idx[3][14] == index:
                assert coherent(a, b, 3, 13)
            edited.append(b)
        overrides[key] = edited
    all_runs = {a.name: a for a in auto.values()}
    all_runs.update(extra)
    assert len(cubes) == len(overrides) == 256
    assert Counter(k[0] for k in all_runs) == {"A": 512, "C": 1536, "I": 512}
    steps = sum(a.last - a.first for a in all_runs.values())
    assert steps == 512 * 18 + 2048 * 10
    for prefix in ("A", "C19", "C20", "I"):
        group = {k: v for k, v in all_runs.items() if k.startswith(prefix)}
        outputs.append(trace_table("traces-" + prefix + ".tsv", group))
    checks = dict(histories=len(all_runs), steps=steps, reads=80 * steps,
                  overrides=512, diagonals=512, copies=512 * 4, layout_matches=128,
                  collection_sha256=fingerprint(all_runs))
    return auto, cubes, overrides, checks


def compute_use(a, b, target, t):
    """A received current at t, copied into the lag used on t+1."""
    lag, left, _, _, chosen, out = a.read(t + 1, target)
    lag2, left2, _, _, chosen2, out2 = b.read(t + 1, target)
    assert (lag, lag2) == (a.c[t][target], b.c[t][target])
    dp, dl, dr = (lag2 - lag) % 4, (left2 - left) % 4, (chosen2 - chosen) % 4
    net = (out2 - out) % 4
    assert net == (dl + dr - dp) % 4
    swapped = ((left + chosen - lag2) % 4, (left2 + chosen2 - lag) % 4)
    sensitive = swapped[0] != out and swapped[1] != out2
    assert sensitive == (dp != 0)
    return dict(acquired=dp, left=dl, selected=dr, lag=dp, net=net,
                swapped=digits(swapped), sensitive=sensitive,
                cancelled=sensitive and net == 0, consequential=sensitive and net != 0)


def paired_graphs(a, b, source, port, s, target):
    graph = {}
    for changed in BITS:
        for avoid in range(3):
            code = ("v" if changed else "g") + str(avoid)
            for u, (p, q) in enumerate(((a, b), (b, a))):
                route = paths(p, q, source, 0, port, s, target, s + 8, avoid, changed)
                graph[code + str(u)] = "/".join(route)
    return graph


def first_difference(a, b, cells):
    return next((t for t in TICKS if any(a.pair(t, i) != b.pair(t, i) for i in cells)), NIL)


def scan(a, b, source, port, s):
    """Check every changed slot and address against the lift. Keep the cut fields."""
    same_before, clear, changed_slots = True, True, 0
    index_shifts, payload_shifts, at_cut, outside = 0, 0, [], []
    for t in TICKS:
        cp, cq, pp, pq = a.c[t], b.c[t], a.p[t], b.p[t]
        for i in SITES:
            if t < 18:
                j, k = a.idx[t][i], b.idx[t][i]
                if j != k:
                    index_shifts += 1
                    assert cp[(i + 1) % SIZE] != cq[(i + 1) % SIZE]
                    if cp[j] != cq[k]:
                        payload_shifts += 1
            if cp[i] == cq[i] and pp[i] == pq[i]:
                continue
            changed_slots += (cp[i] != cq[i]) + (pp[i] != pq[i])
            if t == 0:
                assert i == source and cp[i] == cq[i] and pp[i] == 0 and pq[i] == 3
            else:
                assert lift(source, i, t - 1)
                if pp[i] != pq[i]:
                    assert t >= 2 and lift(source, i, t - 2)
            if t <= s:
                if i > 16:
                    if t == s:
                        outside.append(i)
                elif t < s:
                    if not (t == 0 and s == 1 and i == source):
                        same_before = False
                elif i != port:
                    clear = False
                    at_cut.append(i)
    return dict(before=same_before, clear=clear, extra=seq(at_cut), outside=seq(outside),
                slots=changed_slots, addresses=index_shifts, sharp=payload_shifts)


def toggle(key, m, auto):
    L = key[0]
    a, b = auto[key], auto[on(key, m, 1)]
    source, port, target = site(L, m), (16 if m % 2 == 0 else 0), (0 if m % 2 == 0 else 16)
    s = 1 if m < 2 else 3
    t = s + 8
    assert key[m + 2] == 0
    assert a.p[0][source] == 0 and b.p[0][source] == 3 and diff(a, b, 1, source) == (0, 1)
    ledger = scan(a, b, source, port, s)
    own = [diff(a, b, r, port) for r in TICKS]
    hits = [r for r in TICKS if own[r] == (0, 1)]
    timely = s in hits
    use = compute_use(a, b, target, t)
    g = paired_graphs(a, b, source, port, s, target)
    # Target lag/current separated by a slash. All routes are single-history witnesses.
    bypass = any(g["g1" + str(u)] != "-/-" for u in BITS)
    no_port = any(g["g2" + str(u)] != "-/-" for u in BITS)
    avoiding_change = any(g["v1" + str(u)].split("/")[1] != NIL for u in BITS)
    prefix = all(a.pair(r, target) == b.pair(r, target) for r in range(t))
    response = diff(a, b, t, target) == (0, 1)
    mask, transmitted, hypothesis = NIL, False, False
    if port == 16:
        mask, prior, arrival, transmitted = chain(a, b, s)
        assert prior == prefix and arrival == response
        hypothesis = timely and all(a.pair(s, i) == b.pair(s, i) for i in range(-8, 16))
        if hypothesis:
            zero = True
            for k in range(8):
                near = 15 - 2 * k
                assert a.c[s + k][near] == b.c[s + k][near]
                zero &= a.c[s + k][near] == 0
            assert prefix and diff(a, b, t, 0) == (0, int(zero))
            assert transmitted == response
    clean = timely and ledger["before"] and ledger["clear"]
    result = dict(a=a.name, b=b.name, bit=LETTERS[m], source=source, port=port, due=s,
                  dp=digits(d for d, _ in own), dc=digits(d for _, d in own),
                  due_pair=digits(own[s]), hits=seq(hits), timely=timely,
                  early=any(r < s for r in hits), multiple=len(hits) > 1,
                  later=NIL if timely else next((r for r in hits if r > s), NIL),
                  wrong=own[s][1] in (2, 3), zero=own[s][1] == 0, lag_fault=own[s][0] != 0,
                  clean=clean, **ledger, first_local=first_difference(a, b, (port,)),
                  first_remote=first_difference(a, b, (target,)),
                  Astrip=first_difference(a, b, STRIPS["A"]),
                  Bstrip=first_difference(a, b, STRIPS["B"]),
                  at9=digits(diff(a, b, 9, port)), remote9=digits(diff(a, b, 9, target)),
                  prefix=prefix, answer=digits(diff(a, b, t, target)), unit=response,
                  hypothesis=hypothesis, far=mask, chain=transmitted,
                  bypass=bypass, skips_port=no_port, changed_bypass=avoiding_change, **use)
    effects = []
    for r in hits:
        old = a.read(r - 1, port)
        new = b.read(r - 1, port)
        effects.append((a.name, LETTERS[m], r, r > hits[0], r > t,
                        *old, *new, (new[1] - old[1]) % 4,
                        (new[4] - old[4]) % 4, (new[0] - old[0]) % 4))
    return result, g, effects


def readouts(a):
    return a.pair(11, 0), a.p[12][0], a.c[13][0]


def contact(a):
    return (a.name, a.c[3][16], *a.read(3, 14), *a.pair(11, 0), *a.read(12, 0))


def compact_factors(values, letter):
    f = factors(values)
    out = {letter: seq(digits(x) if isinstance(x, tuple) else x for x in values)}
    for k, v in f.items():
        out[letter + "_" + k] = seq(v) if k == "edges" else v
    return out


def decide(key, cube, override, toggles):
    a, b = cube[0], cube[7]
    L = key[0]
    urow = toggles[key, 2]
    cn = compact_factors([q.read(3, 14)[4] for q in cube], "contact")
    full, lag, net = zip(*(readouts(q) for q in cube))
    assert lag == tuple(q[1] for q in full)
    fs = compact_factors(full, "F")
    ls, ys = compact_factors(lag, "lag"), compact_factors(net, "net")
    eli = urow["timely"] and urow["unit"]
    ordinary = (a, b)
    ix = digits(int(readouts(q)[0] != readouts(r)[0]) for q, r in zip(ordinary, override))
    ix_lag = digits(int(readouts(q)[1] != readouts(r)[1]) for q, r in zip(ordinary, override))
    ix_net = digits(int(readouts(q)[2] != readouts(r)[2]) for q, r in zip(ordinary, override))
    r0, r1 = a.read(3, 14), b.read(3, 14)
    address = r0[3] != r1[3]
    selected = r0[4] != r1[4]
    routes = {}
    for label, i, role in (("selector", 14, "S"), ("near", 14, "N"), ("far13", 13, "F")):
        for u in BITS:
            p, q = ordinary[u], ordinary[1 - u]
            routes[label + str(u)] = paths(p, q, L, 0, 16, 3, 0, 11, 1, True, (3, i, role))[1]
    via_index = any(routes["selector" + str(u)] != NIL for u in BITS)
    via_near = any(routes["near" + str(u)] != NIL for u in BITS)
    via_13 = any(routes["far13" + str(u)] != NIL for u in BITS)
    # All residual differences other than the two candidates are outside Bob's cone at 11.
    residual = [i for i in SITES if a.p[3][i] != b.p[3][i]
                or (i not in (16, 15) and a.c[3][i] != b.c[3][i])]
    assert all(not lift(i, 0, 8) for i in residual)
    assert "R" not in fs["F_active"]
    # A changed c15 can also reach c16 by a left read, but not reach 0 from there by 11.
    traced = urow["changed_bypass"] and (via_index or via_near or via_13)
    imitation = eli and fs["F_competitor"] and traced
    index_effect = address and selected and via_index and ix != "00"
    payload_effect = r0[3] == r1[3] == 15 and selected and via_near
    pure = (eli and urow["clean"] and urow["chain"] and fs["F_switch_only"]
            and not urow["bypass"] and ix == "00")
    mixed = (fs["F_moves"] and not fs["F_competitor"] and
             ("N" in fs["F_active"] or "R" in fs["F_active"] or index_effect))
    status = ("ineligible" if not eli else "imitated" if imitation else
              "unresolved" if fs["F_competitor"] else "restoration_refutes")
    data = dict(key=stem(key), a=a.name, b=b.name, eligible=eli, status=status,
                imitation=imitation, exclusive=pure, mixed=mixed, address=address,
                returned=selected, ix=ix, ix_lag=ix_lag, ix_net=ix_net,
                index_effect=index_effect, near_payload=payload_effect,
                traced=traced, residual=seq(residual), **routes, **cn, **fs, **ls, **ys)
    tx, ty, tv = ([toggles[on(on(key, 2, u), m, 0), m] for u in BITS] for m in (0, 1, 3))
    companions = all(r["timely"] for r in tx + ty + tv)
    first = [r["timely"] and r["unit"] for r in tx]
    used = [f and r["consequential"] for f, r in zip(first, tx)]
    coordinated = [companions and eli and f for f in used]
    chains = [v and tx[u]["chain"] and urow["chain"] for u, v in enumerate(coordinated)]
    data.update(x_due=digits(map(int, [r["timely"] for r in tx])),
                y_due=digits(map(int, [r["timely"] for r in ty])),
                v_due=digits(map(int, [r["timely"] for r in tv])),
                companion=companions, first=digits(map(int, first)), first_use=digits(map(int, used)),
                both=digits(map(int, coordinated)), both_chains=digits(map(int, chains)),
                both_all=all(coordinated), both_chain_all=all(chains),
                both_uses=all(coordinated) and urow["consequential"],
                exclusive_reuse=pure and all(chains))
    return data


def link_signature(a, s):
    return digits(a.idx[s + k][14 - 2 * k] - (14 - 2 * k) for k in range(8))


def contrast(key, m, auto, toggles, choices):
    a, b = auto[key], auto[on(key, m, 1)]
    other = (key[0], 0, *key[2:])
    p, q = auto[other], auto[on(other, m, 1)]
    here, blank = toggles[key, m], toggles[other, m]
    s = here["due"]
    d = link_signature(a, s) + "/" + link_signature(b, s)
    z = link_signature(p, s) + "/" + link_signature(q, s)
    return dict(a=a.name, bit=LETTERS[m], zero=p.name, here=d, blank=z, changed_route=d != z,
                answer=here["answer"], zero_answer=blank["answer"],
                changed_answer=here["answer"] != blank["answer"],
                opened=here["chain"] and not blank["chain"],
                closed=blank["chain"] and not here["chain"],
                new_unit=here["unit"] and not blank["unit"],
                lost_unit=blank["unit"] and not here["unit"],
                preserved_unit=blank["unit"] and here["unit"],
                new_imitation=m == 2 and choices[key]["imitation"] and not choices[other]["imitation"],
                lost_imitation=m == 2 and choices[other]["imitation"] and not choices[key]["imitation"])


def cases(rows, field):
    return dict(sorted(Counter(str(row[field]) for row in rows).items()))


def contrasts(auto, cubes, overrides, outputs):
    toggles, graphs, effects, contacts, choices = {}, [], [], [], {}
    for key in auto:
        for m in range(4):
            if key[2 + m]:
                continue
            r, g, e = toggle(key, m, auto)
            toggles[key, m] = r
            graphs.append(dict(a=r["a"], bit=r["bit"], **g))
            effects.extend(e)
    assert len(toggles) == len(graphs) == 1024
    for key, cube in cubes.items():
        choices[key] = decide(key, cube, overrides[key], toggles)
        for j, a in enumerate(cube + overrides[key]):
            contacts.append((stem(key), (f"{j:03b}" if j < 8 else f"I{j - 8}"), *contact(a)))
    assert len(contacts) == 2560 and len(choices) == 256
    source = [contrast(k, m, auto, toggles, choices) for k, m in toggles if m in (0, 2)]
    assert len(source) == 512
    outputs.extend((
        save_dicts("toggles.tsv", list(toggles.values())), save_dicts("paths.tsv", graphs),
        save_rows("hits.tsv", "a bit tick repeat after_commit p0 l0 n0 j0 r0 out0 p1 l1 n1 j1 r1 out1 dl dr dp", effects),
        save_rows("contacts.tsv", "key cell trace switch p l n j r out lag11 current11 p12 l12 n12 j12 r12 out13", contacts),
        save_dicts("cubes.tsv", list(choices.values())), save_dicts("source.tsv", source)))
    summary = {}
    for L in LAYOUTS:
        part = {}
        for m in range(4):
            rows = [r for (k, i), r in toggles.items() if k[0] == L and i == m]
            assert len(rows) == 128
            report = total(rows, "timely clean early multiple wrong zero lag_fault prefix unit "
                           "chain bypass skips_port changed_bypass sensitive cancelled consequential")
            report.update(count=len(rows), lost_timing=sum(not r["timely"] and r["later"] == NIL for r in rows),
                          recovered_late=sum(r["later"] != NIL for r in rows),
                          distinct9=sum(r["at9"] != "00" for r in rows),
                          remote_distinct9=sum(r["remote9"] != "00" for r in rows))
            for f in ("due_pair", "answer", "first_local", "first_remote", "Astrip", "Bstrip"):
                report[f] = cases(rows, f)
            if m % 2 == 0:
                zrows = [r for r in source if r["bit"] == LETTERS[m] and r["a"].startswith("A" + str(L))]
                report["cut_hypotheses"] = sum(r["hypothesis"] for r in rows)
                report["clean_transmission"] = sum(r["chain"] and r["clean"] for r in rows)
                report["source"] = total(zrows, "changed_route changed_answer opened closed new_unit lost_unit "
                                         "preserved_unit new_imitation lost_imitation")
                report["new_chain_witness"] = next((r["a"] for r in zrows if r["opened"]), NIL)
            part[LETTERS[m]] = report

        rows = [r for k, r in choices.items() if k[0] == L]
        eligible = [r for r in rows if r["eligible"]]
        unresolved = [r for r in rows if r["status"] == "unresolved"]
        positive = [r for r in eligible if r["imitation"]]
        primary = "untested" if not eligible else ("yes" if positive else
                  ("open" if unresolved else "no"))
        fields = ("imitation exclusive mixed address returned index_effect near_payload traced "
                  "F_switch_only F_restored F_transfer F_competitor F_N F_R F_both_needed F_redundant "
                  "net_moves net_switch_only net_redundant companion both_all both_chain_all "
                  "both_uses exclusive_reuse")
        part["primary"] = dict(count=len(rows), decision=primary, eligible=len(eligible),
                               unresolved=len(unresolved), all=total(rows, fields),
                               qualifying=total(eligible, fields),
                               imitations=total(positive, fields),
                               coordinated_programs=sum(r["both"].count("1") for r in rows),
                               dual_chain_programs=sum(r["both_chains"].count("1") for r in rows))
        for f in ("ix", "F_active", "lag_active", "net_active", "first", "first_use",
                  "both", "both_chains", "status"):
            part["primary"][f] = cases(rows, f)
        for f in ("imitation", "index_effect", "exclusive", "exclusive_reuse", "both_all",
                  "both_uses", "F_redundant"):
            part["primary"][f + "_example"] = next((r["key"] for r in eligible if r[f]), NIL)
        part["blank"] = [dict(key=r["key"], status=r["status"], exclusive=r["exclusive"],
                              both=r["both"], first_use=r["first_use"])
                         for k, r in choices.items() if k[:2] == (L, 0)]
        summary[str(L)] = part

    paired = []
    for key, r in choices.items():
        if key[0] != 19:
            continue
        other = (20, *key[1:])
        v = choices[other]
        a, b = auto[on(key, 2, 1)], auto[on(other, 2, 1)]
        paired.append(dict(key=stem(key), first=first_difference(a, b, SITES),
                           front=seq(i for i in SITES if a.pair(3, i) != b.pair(3, i)),
                           j19=a.idx[3][14], j20=b.idx[3][14],
                           S19=a.c[3][16], S20=b.c[3][16], N19=a.c[3][15], N20=b.c[3][15],
                           path19=link_signature(a, 3), path20=link_signature(b, 3),
                           status19=r["status"], status20=v["status"],
                           exclusive19=r["exclusive"], exclusive20=v["exclusive"],
                           answer19=digits(a.pair(11, 0)), answer20=digits(b.pair(11, 0)),
                           net19=a.c[13][0], net20=b.c[13][0]))
    assert len(paired) == 128
    outputs.append(save_dicts("matched.tsv", paired))
    summary["paired"] = dict(changed_answer=sum(r["answer19"] != r["answer20"] for r in paired),
                             changed_index=sum(r["j19"] != r["j20"] for r in paired),
                             changed_path=sum(r["path19"] != r["path20"] for r in paired),
                             changed_switch=sum(r["S19"] != r["S20"] for r in paired),
                             changed_net=sum(r["net19"] != r["net20"] for r in paired))
    return summary
