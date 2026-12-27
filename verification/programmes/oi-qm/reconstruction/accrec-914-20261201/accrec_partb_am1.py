#!/usr/bin/env python3
"""QM-ACCREC Part B, amendment AM1 data: exact evaluation of the plan's runs and controls.

AM1 (QM-ACCREC-AM1.md) replaces only the wire background and the signal of data table D by
UNIV-2's (wire_value, SIGNAL_FLIPS, signal_window). Everything else is the execution script of
commit 37f20899 unchanged.

For the O-ACC / O-REC successor unit under #914 only. The plan is
verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-PLAN.md at commit
6149ddd155260ecd5bd43c91a400319854969c14 (frozen). Method: owner ruling OQ-3 option (ii), a small
exact integer check with replay. No definition, placement, control, budget or decision-rule clause
is changed here; where the plan leaves a datum to a source record, that record is cited inline.

Rule Q (plan H-R; papers/SM.md:294): x(t+1) = floor((sum_nn x(t) + 1)/3) - x(t-1) mod q on the
representatives 0..q-1, q = 2^16, on Z^3, background c = 2^15 (plan H-BG). Exact Python integers.

Order (plan section 9, stop rule): controls K1, K2, C-PASS, C-TRANS, C-NULL first. If any fails,
the headline is VOID and no placement is scored. The readiness precondition is evaluated on the
b = 0 with-block runs, which carry no probe (plan section 4); it is reported, never scored.

Usage:  python3 -I accrec_partb_am1.py OUT.json
Output: JSON, schema "qm-accrec-partb-am1/1", keys sorted, no timestamps; a second run reproduces it
byte for byte. Exit status 0 when the evaluation completed (whatever the verdict).
"""
import json
import sys

q = 2 ** 16
c = 2 ** 15
HORIZON = 97          # t0 + 97 (plan section 4)
CAP = 72              # contact cap t_c <= t0 + 72
T_H = 24              # window length (D4)
N_SEG = 200           # wire segment [-N_SEG, N_SEG] on Z e1; exact region |x1| <= N_SEG - t (P3)
P_UNIV2 = [-1, -1, 1, 1]   # UNIV-2 checks/univ2_checks.py: P, the W2 pattern; site x carries P[(x + 1) % 4]
SIGNAL_FLIPS = (-11, -10)  # UNIV-2 SIG1: flip the background pair at x = -11, -10 (window [-15, -8])


# ----------------------------------------------------------------------------- the rule Q
def nbrs(p):
    x, y, z = p
    return ((x + 1, y, z), (x - 1, y, z), (x, y + 1, z), (x, y - 1, z), (x, y, z + 1), (x, y, z - 1))


def stepQ(state):
    """One exact tick of Q on Z^3. state = (prev, cur): dicts site -> value, absent = c.
    A site outside prev, cur and the neighbourhood of cur has prev = c and six neighbours at c,
    so its next value is (6c+1)//3 - c = c (6c = 3q): the sparse step is exact on Z^3."""
    prev, cur = state
    cand = set(prev) | set(cur)
    for p in cur:
        cand.update(nbrs(p))
    new = {}
    for p in cand:
        s = 0
        for n in nbrs(p):
            s += cur.get(n, c)
        v = ((s + 1) // 3 - prev.get(p, c)) % q
        if v != c:
            new[p] = v
    return cur, new


def run(state, T):
    out = [state]
    for _ in range(T):
        state = stepQ(state)
        out.append(state)
    return out


# ----------------------------------------------------------------------------- data table D
def wire_value(x):
    """AM1: UNIV-2's W2 background on line A at t0 (Junction.background / put): value
    P[(x + 1) % 4] in the current slice on even x and in the previous slice on odd x.
    Returns (prev, cur) as offsets from c."""
    v = P_UNIV2[(x + 1) % 4]
    return (v, 0) if x % 2 else (0, v)


def orbit(a, b, k):
    """k-th iterate of a site (prev, cur) = (a, b) under (a,b) -> (b,-a)."""
    for _ in range(k % 4):
        a, b = b, -a
    return a, b


BLOCK0 = ((-1, 0), (1, 0))   # state k = 0: previous slice (-1, +1), current slice (0, 0)


def block_sites(delta):
    return [(0, delta, 0), (1, delta, 0)]


def block_state(k):
    return [orbit(a, b, k) for (a, b) in BLOCK0]


def signal_window():
    """AM1: UNIV-2's signal (with_signal(SIG1)): the background value at x = -11 and x = -10 is
    negated, each in the slice that carries it; the window [-15, -8] is 8 sites from the block side.
    Returns {x: (prev, cur)} on the window [-15, -8]."""
    w = {}
    for x in range(-15, -7):
        a, b = wire_value(x)
        w[x] = (-a, -b) if x in SIGNAL_FLIPS else (a, b)
    return w


def initial(with_wire=True, signal=False, block=None):
    """block = (delta, k) or None. Values stored as absolute representatives (absent = c)."""
    prev, cur = {}, {}

    def put(p, a, b):
        if a:
            prev[p] = (c + a) % q
        if b:
            cur[p] = (c + b) % q

    if with_wire:
        win = signal_window() if signal else {}
        for x in range(-N_SEG, N_SEG + 1):
            a, b = win.get(x, wire_value(x))
            put((x, 0, 0), a, b)
    if block is not None:
        delta, k = block
        for p, (a, b) in zip(block_sites(delta), block_state(k)):
            put(p, a, b)
    return prev, cur


def reference(t, with_wire=True, block=None):
    """Analytic undisturbed evolution N(t) (+ isolated block orbit): current slice at tick t."""
    ref = {}
    if with_wire:
        for x in range(-N_SEG, N_SEG + 1):
            a, b = orbit(*wire_value(x), t)
            if b:
                ref[(x, 0, 0)] = (c + b) % q
    if block is not None:
        delta, k = block
        for p, (a, b) in zip(block_sites(delta), block_state(k + t)):
            if b:
                ref[p] = (c + b) % q
    return ref


def diff_sites(u, v, region=None):
    keys = set(u) | set(v)
    return sorted(p for p in keys if u.get(p, c) != v.get(p, c) and (region is None or region(p)))


def exact_region(t):
    return lambda p: abs(p[0]) <= N_SEG - t


def max_abs_y(traj):
    m = 0
    for prev, cur in traj:
        for d in (prev, cur):
            for v in d.values():
                m = max(m, abs(v - c))
    return m


def window_ok(traj):
    """P4: Lemma 2.1's window |y| < 2^15 at every evaluated tick (representative 0 excluded)."""
    return all(v != 0 for prev, cur in traj for d in (prev, cur) for v in d.values())


# ----------------------------------------------------------------------------- scorer (D4)
def score(wb, fr, W, block, dist, get, keys):
    """Per-placement labels of plan section 4 from with-block runs wb[b][t] and free runs fr[b][t]
    (current-slice dicts or toy states). Current-slice reads only (P1); no decoder sees b (P2)."""
    Wb = set(W) | set(block)

    def D(t):
        return [p for p in keys(wb[0][t], wb[1][t]) if p not in Wb and get(wb[0][t], p) != get(wb[1][t], p)]

    def Wdiff(runs, t):
        return [p for p in sorted(W) if get(runs[0][t], p) != get(runs[1][t], p)]

    contact = [t for t in range(0, CAP + 1) if any(dist(p) < 3 for p in D(t))]
    res = {"contact_ticks": contact}
    if not contact:
        agree = all(not Wdiff(wb, t) for t in range(HORIZON + 1))
        res.update(label="NO-WRITE" if agree else "NO-LABEL", t_f=None, t_c=None)
        return res
    t_f, t_c = contact[0], contact[-1]
    win = list(range(t_c + 1, t_c + 1 + T_H + 1))
    R = all(get(wb[0][t], p) == get(wb[1][t], p) for t in range(t_f) for p in block)
    wd = {t: Wdiff(wb, t) for t in win}
    R1 = any(wd[t] for t in win)
    R2 = all(wd[t] and any(p in block for p in wd[t]) for t in win)
    dep = all(all(dist(p) >= 3 for p in D(t)) for t in win)
    DS = all(not Wdiff(fr, t) for t in win)
    R4 = len(set.intersection(*[set(wd[t]) for t in win])) if win else 0
    retained = any(dist(p) < 3 for p in D(CAP)) or not dep
    if retained:
        label = "CARRIER-RETAINED"
    elif R and R1 and R2 and dep and DS:
        label = "WRITE-HOLD"
    elif R and dep and DS and R1 and not R2:
        label = "WRITE-TRANSIENT"
    elif not any(wd[t] for t in win):
        label = "NO-WRITE"
    else:
        label = "NO-LABEL"
    res.update(t_f=t_f, t_c=t_c, t_w=t_c + 1, R=R, R1=R1, R2=R2, Departure=dep, DS=DS, R4=R4, label=label)
    return res


# ----------------------------------------------------------------------------- toys (section 5)
def toy_run(kind, b, block):
    """Lane Z -> {0,1} shifting right, probe lane(-3) = b at t0; register cells 'r' (and 'u').
    block=True: with-block run (r = 0, u = 0); block=False: free run (r = u = 2)."""
    lane = {-3: b} if b else {}
    reg = {"r": 0, "u": 0} if block else {"r": 2, "u": 2}
    traj = []
    for _ in range(HORIZON + 1):
        st = {("lane", k): v for k, v in lane.items()}
        st["r"] = reg["r"]
        if kind == "C-TRANS":
            st["u"] = reg["u"]
        traj.append(st)
        l0 = lane.get(0, 0)
        r, u = reg["r"], reg["u"]
        if kind == "C-PASS":
            reg = {"r": r ^ l0 if r <= 1 else r, "u": u}
        elif kind == "C-TRANS":
            reg = {"r": u, "u": r ^ l0} if (r <= 1 and u <= 1) else {"r": r, "u": u}
        else:  # C-NULL
            reg = {"r": r, "u": u}
        lane = {k + 1: v for k, v in lane.items()}
    return traj


def toy_control(kind):
    wb = [toy_run(kind, b, True) for b in (0, 1)]
    fr = [toy_run(kind, b, False) for b in (0, 1)]
    block = ["r", "u"] if kind == "C-TRANS" else ["r"]

    def dist(p):
        return abs(p[1]) + 1 if isinstance(p, tuple) and p[0] == "lane" else 0

    return score(wb, fr, ["r"], block, dist, lambda s, p: s.get(p, 0), lambda u, v: set(u) | set(v))


# ----------------------------------------------------------------------------- main
def main(out_path):
    res = {"schema": "qm-accrec-partb-am1/1",
           "plan": {"commit": "6149ddd155260ecd5bd43c91a400319854969c14",
                    "path": "verification/programmes/oi-qm/reconstruction/accrec-914-20261201/QM-ACCREC-PLAN.md"},
           "parameters": {"q": q, "c": c, "horizon": HORIZON, "cap": CAP, "T_h": T_H, "wire_segment": [-N_SEG, N_SEG],
                          "signal_window_t0": {str(x): list(v) for x, v in sorted(signal_window().items())},
                          "amendment": "AM1"}}
    runs = []

    # K1 calibration: free run b = 1 against free run b = 0 (N(t)) through the horizon.
    fr0 = run(initial(signal=False), HORIZON)
    fr1 = run(initial(signal=True), HORIZON)
    runs += ["free b=0", "free b=1 (K1)"]
    ref_ok = all(not diff_sites(fr0[t][1], reference(t), exact_region(t)) for t in range(HORIZON + 1))
    k1_fail, k1_trace = None, []
    def dev(t):   # configuration defect: sites where either slice differs (as UNIV-2 K0)
        return sorted(set(diff_sites(fr1[t][0], fr0[t][0], exact_region(t)))
                      | set(diff_sites(fr1[t][1], fr0[t][1], exact_region(t))))

    for t in range(HORIZON + 1):
        d = dev(t)
        k1_trace.append({"t": t, "dev_sites_x1": [p[0] for p in d] if all(p[1:] == (0, 0) for p in d) else [list(p) for p in d],
                         "max_abs_y": max([abs(fr1[t][i].get(p, c) - c) for p in d for i in (0, 1)] or [0])})
        if k1_fail is None:
            if len(d) > 3:
                k1_fail = {"t": t, "reason": "defect on more than 3 sites", "n": len(d)}
            elif any(p[1:] != (0, 0) for p in d):
                k1_fail = {"t": t, "reason": "defect off the line"}
            elif t + 6 <= HORIZON:
                d6 = dev(t + 6)
                if sorted((p[0] + 2, 0, 0) for p in d) != d6:
                    k1_fail = {"t": t, "reason": "not translated by +2 sites in 6 ticks"}
    off = [e["t"] for e in k1_trace if e["dev_sites_x1"] and isinstance(e["dev_sites_x1"][0], list)]
    big = [e["t"] for e in k1_trace if e["max_abs_y"] > 1]
    res["K1"] = {"pass": k1_fail is None, "first_failure": k1_fail, "trace_t0_to_t30": k1_trace[:31],
                 "first_tick_defect_off_line": off[0] if off else None,
                 "first_tick_defect_outside_ternary": big[0] if big else None,
                 "n_defect_sites_at_horizon": len(dev(HORIZON)),
                 "max_abs_y_free_b1": max_abs_y(fr1)}
    res["evaluator_free_b0_equals_N(t)"] = ref_ok

    # K2 calibration: the block alone on background c, 4 ticks.
    k2 = run(initial(with_wire=False, block=(1, 0)), 4)
    runs.append("block alone (K2)")
    k2_ok = all(not diff_sites(k2[t][1], reference(t, with_wire=False, block=(1, 0))) for t in range(5)) \
        and all(not diff_sites(k2[t][0], reference(t - 1, with_wire=False, block=(1, 0))) for t in range(1, 5)) \
        and k2[4] == k2[0]
    res["K2"] = {"pass": k2_ok}

    # Toy controls.
    known = {"C-PASS": ("WRITE-HOLD", 5), "C-TRANS": ("WRITE-TRANSIENT", 5), "C-NULL": ("NO-WRITE", None)}
    for kind, (lab, tw) in known.items():
        r = toy_control(kind)
        r["pass"] = r["label"] == lab and (tw is None or r.get("t_w") == tw)
        r["known_answer"] = lab
        res[kind] = r
    controls = ["K1", "K2", "C-PASS", "C-TRANS", "C-NULL"]
    void = not all(res[k]["pass"] for k in controls)

    # Readiness precondition: b = 0 with-block runs (no probe), through the horizon.
    ready = []
    for delta in (1, 2):
        for k in range(4):
            tr = run(initial(signal=False, block=(delta, k)), HORIZON)
            runs.append(f"with-block b=0 delta={delta} k={k}")
            first = None
            for t in range(HORIZON + 1):
                d = diff_sites(tr[t][1], reference(t, block=(delta, k)), exact_region(t))
                if d:
                    p = d[0]
                    where = "block" if p in block_sites(delta) else ("line" if p[1:] == (0, 0) else "other")
                    s_prev = sum(tr[t - 1][1].get(n, c) - c for n in nbrs(p)) if t >= 1 else None
                    first = {"t": t, "site": list(p), "clause": where, "y": tr[t][1].get(p, c) - c,
                             "nbr_sum_prev_tick": s_prev, "n_dev": len(d)}
                    break
            ready.append({"delta": delta, "k": k, "ready": first is None, "first_deviation": first,
                          "decided_in_4_ticks": (tr[4] == tr[0]) if first is None else (first["t"] <= 4),
                          "window_ok": window_ok(tr), "max_abs_y": max_abs_y(tr)})
    res["readiness"] = ready
    res["procedural"] = {
        "P1_current_slice_reads_only": True,
        "P2_no_decoder_receives_b": True,
        "P3_exact_region": f"wire segment |x1| <= {N_SEG}; sites with |x1| <= {N_SEG} - t are exact at tick t; "
                           f"all reads at |x1| <= {N_SEG - HORIZON}",
        "P4_lemma21_window_all_runs": window_ok(fr0) and window_ok(fr1) and window_ok(k2) and all(r["window_ok"] for r in ready),
    }

    # Placements (only when every control is green; plan section 9 stop rule).
    placements = []
    if not void:
        for r in ready:
            delta, k = r["delta"], r["k"]
            entry = {"delta": delta, "k": k}
            if not r["ready"]:
                entry["label"] = "NOT-READY"
                placements.append(entry)
                continue
            wbt = [run(initial(signal=bool(b), block=(delta, k)), HORIZON) for b in (0, 1)]
            runs.append(f"with-block b=1 delta={delta} k={k}")
            blk = block_sites(delta)
            W = sorted((set(blk) | {n for p in blk for n in nbrs(p)}) - {p for p in set(blk) | {n for p in blk for n in nbrs(p)} if p[1:] == (0, 0)})
            dist = lambda p, W=W: min(abs(p[0] - w[0]) + abs(p[1] - w[1]) + abs(p[2] - w[2]) for w in W)
            entry.update(score([[s[1] for s in wbt[b]] for b in (0, 1)], [[s[1] for s in (fr0, fr1)[b]] for b in (0, 1)],
                               W, blk, dist, lambda s, p: s.get(p, c),
                               lambda u, v: [p for p in set(u) | set(v) if abs(p[0]) <= N_SEG - HORIZON]))
            orb = all(not diff_sites({p: v for p, v in wbt[1][t][1].items() if p in blk},
                                     {p: v for p, v in reference(t, with_wire=False, block=(delta, k)).items()})
                      for t in range(HORIZON + 1))
            entry["DESTRUCTIVE"] = not orb
            if entry.get("t_c") is not None:
                entry["line_residue_after_t_c"] = any(
                    diff_sites({p: v for p, v in wbt[1][t][1].items() if p[1:] == (0, 0)},
                               {p: v for p, v in fr1[t][1].items() if p[1:] == (0, 0)}, exact_region(HORIZON))
                    for t in range(entry["t_c"] + 1, HORIZON + 1))
            placements.append(entry)
    res["placements"] = placements

    # Decision rule (plan section 6, Part B headline; first match).
    scored = [p for p in placements if p["label"] != "NOT-READY"]
    holds = [p for p in scored if p["label"] == "WRITE-HOLD"]
    if void:
        failed = [k for k in controls if not res[k]["pass"]]
        res["headline"] = "VOID"
        res["verdict_text"] = ("VOID: control(s) " + ", ".join(failed)
                               + " did not return the known answer; no placement is scored.")
    elif holds:
        robust = any(sum(1 for p in holds if p["delta"] == d) >= 2 for d in (1, 2))
        lst = ", ".join(f"(delta={p['delta']}, k={p['k']}, {'DESTRUCTIVE' if p['DESTRUCTIVE'] else 'STATE-CHANGE'})" for p in holds)
        res["headline"] = "RECORD at RR-AVAILABLE[H-RDY, H-BG], " + ("ROBUST" if robust else "FRAGILE")
        res["verdict_text"] = (
            "Under H-R, H-BG (c = 2^15; chosen knowing UNIV-1's outcome) and H-RDY (a designed junction pattern not "
            "verified by UNIV-1; pin cost 16 bits per site-slice), a W2 signal arriving from distance 8 writes into the "
            "ready block a difference that meets DELIVER-1's (R) and is exactly readable from W's current slice, at a "
            "block site, at every tick for 24 ticks after the signal has left W, at placements [" + lst + "]. This holds "
            "at RR-AVAILABLE[H-RDY, H-BG] and cannot be promoted to SOURCED. A5-PHYS's MS3 flag applies to R_q's wave "
            "form. Readiness sourcing, an executing read, repetition and any quantum structure are not supplied.")
    elif not scored:
        res["headline"] = "NOT-READY-ALL"
        res["verdict_text"] = "The designed junction pattern is not ready at any listed placement; no write is tested."
    elif all(p["label"] in ("WRITE-TRANSIENT", "CARRIER-RETAINED", "NO-WRITE") for p in scored):
        res["headline"] = "NEGATIVE-SCOPED"
        res["verdict_text"] = ("No ready listed placement gives a persistent record in Q at c. This is a negative for "
                               "the listed data only; it is not an obstruction for R_q or for nonlinear rules.")
    else:
        res["headline"] = "INCONCLUSIVE"
        res["verdict_text"] = "INCONCLUSIVE: undecided placements " + ", ".join(
            f"(delta={p['delta']}, k={p['k']}: {p['label']})" for p in scored if p["label"] == "NO-LABEL")
    res["runs_executed"] = runs
    res["runs_not_executed"] = ["with-block b=1, all 8 placements (stop rule: VOID)"] if void else []
    with open(out_path, "w") as f:
        json.dump(res, f, sort_keys=True, indent=1)
        f.write("\n")
    print(res["headline"], "|", res["verdict_text"])
    for k in controls:
        print(k, "PASS" if res[k]["pass"] else "FAIL")
    print("READY:", [(r["delta"], r["k"]) for r in ready if r["ready"]])


if __name__ == "__main__":
    main(sys.argv[1])
