#!/usr/bin/env python3
"""QM-ACCREC diagnostic D3: the anti-phase register D3-AP (QM-ACCREC-DIAG-PLAN.md rev 1, section 4).

The verdict script accrec_partb_am1.py is loaded unchanged by path. The only override is its constant
BLOCK0, set to ((0, 1), (-1, 0)) (state 0 of D3-AP: the negative of the AM1 wire at x = 0, 1 at t0).
Its main() then runs the frozen grid, controls, readiness, scorer and labels on D3-AP's data and writes
the raw output. The module's "headline" and "verdict_text" fields are NOT D3's verdict: D3's verdict is
generated here, by the plan's D3 decision rule, and written to a sidecar.

Controls: C-HASH (module), C-OVR (the same wrapper with BLOCK0 left frozen reproduces the AM1 output
hash), the frozen K1, K2, C-PASS, C-TRANS, C-NULL (read from the raw output), the null-class
countercontrol (plan D2-a(4)), and D1's controls (C-ID, C-PAR, C-FIRE) on every READY placement.

Usage:  python3 -I accrec_diag_d3.py UNIT_DIR OUT_DIR
Writes OUT_DIR/accrec_diag_d3_raw.json and OUT_DIR/accrec_diag_d3_verdict.json (keys sorted, no timestamps).
Exit status 0 when the evaluation completed (whatever the verdict); 2 when C-HASH or C-OVR fails.
"""
import contextlib
import hashlib
import importlib.util
import io
import json
import os
import sys
import tempfile

SHA_AM1 = "abf1b00035ffa7f6b68401d36d32ab4807b000c55802b4e1c516aaaead1609bf"
SHA_AM1_OUT = "2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39"
BLOCK0_FROZEN = ((-1, 0), (1, 0))
BLOCK0_AP = ((0, 1), (-1, 0))
FIELDS = ["label", "contact_ticks", "t_f", "t_c", "t_w", "R", "R1", "R2", "Departure", "DS", "R4",
          "DESTRUCTIVE", "line_residue_after_t_c"]
HYP = ("H-RDY-AP: a designed anti-phase register (NSC-3/NSC-5 exception), posited, not adopted; "
       "provisional (owner, #914 c.7311649715); pin cost at least 64 bits; sourcing open (O-RDY, #866)")


def sha(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def load(unit):
    sys.dont_write_bytecode = True
    spec = importlib.util.spec_from_file_location("accrec_partb_am1", os.path.join(unit, "accrec_partb_am1.py"))
    M = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(M)
    return M


def run_main(M, path):
    with contextlib.redirect_stdout(io.StringIO()):
        M.main(path)


def l1(p, q):
    return abs(p[0] - q[0]) + abs(p[1] - q[1]) + abs(p[2] - q[2])


def parity(p):
    return (p[0] + p[1] + p[2]) % 2


def observe(M, delta, k, fr0, fr1, raw_entry):
    """D1's controls and the observations the D3 rule and D2-e need, for one READY placement."""
    c, H = M.c, M.HORIZON
    RR = M.N_SEG - M.HORIZON
    WIN = list(range(M.CAP + 1, M.CAP + 1 + M.T_H + 1))
    inreg = lambda p: abs(p[0]) <= RR
    y = lambda st, p: st.get(p, c) - c
    nsum = lambda cur, p: sum(cur.get(n, c) - c for n in M.nbrs(p))

    def firing(traj, t):
        cur = traj[t][1]
        cand = set()
        for p in cur:
            cand.update(M.nbrs(p))
        return {p: nsum(cur, p) for p in cand if inreg(p) and abs(nsum(cur, p)) >= 2}

    wbt = [M.run(M.initial(signal=bool(b), block=(delta, k)), H) for b in (0, 1)]
    blk = M.block_sites(delta)
    # C-ID: main's expressions verbatim (accrec_partb_am1.py lines 349-362)
    W = sorted((set(blk) | {n for p in blk for n in M.nbrs(p)}) - {p for p in set(blk) | {n for p in blk for n in M.nbrs(p)} if p[1:] == (0, 0)})
    dist = lambda p, W=W: min(abs(p[0] - w[0]) + abs(p[1] - w[1]) + abs(p[2] - w[2]) for w in W)
    entry = {"delta": delta, "k": k}
    entry.update(M.score([[s[1] for s in wbt[b]] for b in (0, 1)], [[s[1] for s in (fr0, fr1)[b]] for b in (0, 1)],
                         W, blk, dist, lambda s, p: s.get(p, c),
                         lambda u, v: [p for p in set(u) | set(v) if abs(p[0]) <= M.N_SEG - M.HORIZON]))
    orb = all(not M.diff_sites({p: v for p, v in wbt[1][t][1].items() if p in blk},
                               {p: v for p, v in M.reference(t, with_wire=False, block=(delta, k)).items()})
              for t in range(M.HORIZON + 1))
    entry["DESTRUCTIVE"] = not orb
    if entry.get("t_c") is not None:
        entry["line_residue_after_t_c"] = any(
            M.diff_sites({p: v for p, v in wbt[1][t][1].items() if p[1:] == (0, 0)},
                         {p: v for p, v in fr1[t][1].items() if p[1:] == (0, 0)}, M.exact_region(M.HORIZON))
            for t in range(entry["t_c"] + 1, M.HORIZON + 1))
    cid = {f: [entry.get(f), raw_entry.get(f)] for f in FIELDS if entry.get(f) != raw_entry.get(f)}

    def diffs(a, b, t, sl=1):
        u, v = a[t][sl], b[t][sl]
        return sorted(p for p in set(u) | set(v) if inreg(p) and u.get(p, c) != v.get(p, c))

    cpar = [[-1] + list(p) for p in diffs(wbt[0], wbt[1], 0, 0) if (parity(p) - 1) % 2]
    for t in range(H + 1):
        cpar += [[t] + list(p) for p in diffs(wbt[0], wbt[1], t) if (parity(p) + t) % 2]
    f0 = sum(len(firing(wbt[0], t)) for t in range(H + 1))

    Wset, Bset = set(W), set(blk)
    junction = sorted(p for p in Wset if p not in Bset and l1(p, (p[0], 0, 0)) == 1)
    spill_first, spill_ext2, spill_max = None, None, 0
    W_any_diff = []
    fire_WB_win = {"b0": [], "b1": []}
    block_fire_win = {"b0": [], "b1": []}
    block_nontern_win = []
    first_junction = None
    junction_amp2 = None
    block_differs_win = []
    r2_fail = []
    for t in range(H + 1):
        d = diffs(wbt[0], wbt[1], t)
        for p in d:
            if p[1:] != (0, 0) and p not in Wset | Bset:
                e = dist(p)
                spill_max = max(spill_max, e)
                if spill_first is None:
                    spill_first = t
                if e >= 2 and spill_ext2 is None:
                    spill_ext2 = t
        wd = [p for p in sorted(Wset) if wbt[0][t][1].get(p, c) != wbt[1][t][1].get(p, c)]
        if wd:
            W_any_diff.append(t)
        f1, ff = firing(wbt[1], t), firing(fr1, t)
        if first_junction is None:
            ev = [{"site": list(p), "s_b1": nsum(wbt[1][t][1], p), "s_free_b1": nsum(fr1[t][1], p),
                   "s_b0": nsum(wbt[0][t][1], p)}
                  for p in sorted(set(f1) | set(ff))
                  if (nsum(wbt[1][t][1], p) + 1) // 3 != (nsum(fr1[t][1], p) + 1) // 3]
            if ev:
                first_junction = {"t": t, "events": ev}
        if junction_amp2 is None:
            big = [[list(p), y(wbt[1][t][1], p)] for p in junction if abs(y(wbt[1][t][1], p)) >= 2]
            if big:
                junction_amp2 = {"t": t, "sites": big}
        if t in WIN:
            f0t = firing(wbt[0], t)
            for key, fd in (("b0", f0t), ("b1", f1)):
                for p, s in sorted(fd.items()):
                    if p in Wset | Bset:
                        fire_WB_win[key].append([t] + list(p) + [s])
                    if p in Bset:
                        block_fire_win[key].append([t] + list(p) + [s])
            for p in blk:
                if max(abs(y(wbt[1][t][0], p)), abs(y(wbt[1][t][1], p))) > 1:
                    block_nontern_win.append([t] + list(p))
            if any(wbt[0][t][1].get(p, c) != wbt[1][t][1].get(p, c) for p in blk):
                block_differs_win.append(t)
            if not any(p in Bset for p in wd):
                r2_fail.append(t)
    both_sites_win = all(any(wbt[0][t][1].get(p, c) != wbt[1][t][1].get(p, c) for t in WIN) for p in blk)
    # D2-e block status
    if not block_differs_win:
        status = "UNWRITTEN"
    elif block_fire_win["b0"] or block_fire_win["b1"] or block_nontern_win:
        status = "DISRUPTED"
    else:
        status = "REWRITTEN-QUIESCENT"
    # junction-sequence trace near the prediction (t0+29 .. t0+36)
    trace = []
    for t in range(29, 37):
        trace.append({"t": t, "y_b1": {str(list(p)): y(wbt[1][t][1], p) for p in junction},
                      "s_b1": {str(list(p)): nsum(wbt[1][t][1], p) for p in junction}})
    hz_line = sorted(p[0] for p in diffs(fr1, wbt[1], H) if p[1:] == (0, 0))
    line_pass = any(x > 6 for x in sorted(p[0] for p in diffs(wbt[0], wbt[1], H) if p[1:] == (0, 0)))
    line_stuck_only = bool(hz_line) and all(abs(x) <= 6 for x in hz_line)
    obs = {
        "controls": {"C-ID": {"pass": not cid, "mismatch": cid}, "C-PAR": {"pass": not cpar, "violations": cpar[:20]},
                     "C-FIRE_with_block_b0": {"pass": f0 == 0, "firings": f0}},
        "W_diff_any_tick": W_any_diff,
        "spill_first_tick": spill_first, "spill_extent_ge2_first_tick": spill_ext2, "spill_max_dist_from_W": spill_max,
        "first_junction_firing_wb1_vs_free_b1": first_junction,
        "junction_sites": [list(p) for p in junction], "junction_first_abs_y_ge_2": junction_amp2,
        "junction_trace_t29_t36": trace,
        "firing_in_W_or_block_window": fire_WB_win, "block_firing_window": block_fire_win,
        "block_nonternary_window": block_nontern_win, "block_differs_window_ticks": block_differs_win,
        "both_register_sites_differ_in_window": both_sites_win,
        "R2_block_clause_fails_at": r2_fail, "block_status_D2e": status,
        "line_residue_at_horizon_vs_free_b1_x": hz_line,
        "line_class": ("L-BOTH" if line_pass and line_stuck_only else "L-PASS" if line_pass and not hz_line
                       else "L-STUCK" if line_stuck_only else "undetermined"),
        "max_abs_y_with_block_b1": M.max_abs_y(wbt[1]), "P4_window_with_block_b1": M.window_ok(wbt[1]),
    }
    return obs


def main(unit, out_dir):
    side = {"schema": "qm-accrec-diag-d3/1", "plan": "QM-ACCREC-DIAG-PLAN.md rev 1, section 4",
            "hypothesis": HYP, "controls": {}}
    side_path = os.path.join(out_dir, "accrec_diag_d3_verdict.json")
    raw_path = os.path.join(out_dir, "accrec_diag_d3_raw.json")

    def write(code):
        with open(side_path, "w") as f:
            json.dump(side, f, sort_keys=True, indent=1)
            f.write("\n")
        print(side.get("headline", side.get("status")))
        sys.exit(code)

    h = sha(os.path.join(unit, "accrec_partb_am1.py"))
    side["controls"]["C-HASH"] = {"pass": h == SHA_AM1, "sha256": h}
    if h != SHA_AM1:
        side["status"] = "VOID: C-HASH failed; nothing run"
        write(2)

    # C-OVR: the wrapper with BLOCK0 left frozen reproduces the AM1 output.
    M0 = load(unit)
    assert tuple(M0.BLOCK0) == BLOCK0_FROZEN
    with tempfile.TemporaryDirectory() as tmp:
        p = os.path.join(tmp, "ovr.json")
        run_main(M0, p)
        ovr = sha(p)
    side["controls"]["C-OVR"] = {"pass": ovr == SHA_AM1_OUT, "sha256": ovr}
    if ovr != SHA_AM1_OUT:
        side["status"] = "VOID: C-OVR failed; D3 not run"
        write(2)

    # D3-AP: one override, then the module's own main.
    M = load(unit)
    M.BLOCK0 = BLOCK0_AP
    run_main(M, raw_path)
    raw_sha = sha(raw_path)
    with open(raw_path) as f:
        raw = json.load(f)
    side["override"] = {"constant": "BLOCK0", "before": [list(x) for x in BLOCK0_FROZEN],
                        "after": [list(x) for x in BLOCK0_AP]}
    side["module_sha256"] = h
    side["raw_output"] = {"file": "accrec_diag_d3_raw.json", "sha256": raw_sha,
                          "note": "the raw output's schema, 'amendment', 'plan', 'headline' and 'verdict_text' "
                                  "fields are those of the frozen script and are not D3's verdict; its "
                                  "DESTRUCTIVE tag is set by any block write (F6)"}
    frozen = ["K1", "K2", "C-PASS", "C-TRANS", "C-NULL"]
    side["controls"]["frozen"] = {k: raw[k]["pass"] for k in frozen}
    side["readiness"] = [{"delta": r["delta"], "k": r["k"], "ready": r["ready"],
                          "first_deviation": r["first_deviation"]} for r in raw["readiness"]]
    side["placements_raw_labels"] = [{x: p.get(x) for x in ("delta", "k", "label", "DESTRUCTIVE")} for p in raw["placements"]]

    # Observation and D1's controls on every READY placement; null-class countercontrol.
    H = M.HORIZON
    fr0 = M.run(M.initial(signal=False), H)
    fr1 = M.run(M.initial(signal=True), H)
    raw_place = {(p["delta"], p["k"]): p for p in raw["placements"]}
    obs, null_cc, d1_ok = {}, {}, True
    for r in raw["readiness"]:
        if not r["ready"]:
            continue
        dk = (r["delta"], r["k"])
        o = observe(M, dk[0], dk[1], fr0, fr1, raw_place[dk])
        obs[f"delta={dk[0]},k={dk[1]}"] = o
        d1_ok = d1_ok and all(v["pass"] for v in o["controls"].values())
        is_null = (dk[0] == 2 and dk[1] % 2 == 1) or (dk[0] == 1 and dk[1] % 2 == 0)
        if is_null:
            null_cc[f"delta={dk[0]},k={dk[1]}"] = {
                "pass": not o["W_diff_any_tick"] and raw_place[dk]["label"] == "NO-WRITE",
                "W_diff_ticks": o["W_diff_any_tick"], "label": raw_place[dk]["label"]}
    side["observations"] = obs
    side["controls"]["null_class"] = {"pass": all(v["pass"] for v in null_cc.values()), "placements": null_cc}
    side["controls"]["D1_controls_on_D3"] = {"pass": d1_ok}

    # D3 decision rule (plan section 4; first match).
    failed = [k for k in frozen if not raw[k]["pass"]]
    if not side["controls"]["null_class"]["pass"]:
        failed.append("null-class")
    if not d1_ok:
        failed.append("D1 controls on D3")
    scored = [p for p in raw["placements"] if p["label"] != "NOT-READY"]
    holds = [p for p in scored if p["label"] == "WRITE-HOLD"]
    pressure = {}
    for p in holds:
        o = obs[f"delta={p['delta']},k={p['k']}"]
        pressure[f"delta={p['delta']},k={p['k']}"] = {
            "a_both_sites": o["both_register_sites_differ_in_window"],
            "b_quiescent_window": not (o["firing_in_W_or_block_window"]["b0"] or o["firing_in_W_or_block_window"]["b1"]),
            "c_no_spill": o["spill_first_tick"] is None,
            "d_line_class": o["line_class"]}
    side["pressure_test"] = pressure
    passing = [p for p in holds if all(v for kk, v in pressure[f"delta={p['delta']},k={p['k']}"].items()
                                       if kk != "d_line_class") and
               pressure[f"delta={p['delta']},k={p['k']}"]["d_line_class"] != "undetermined"]
    if failed:
        side["headline"] = "VOID"
        side["verdict_text"] = "VOID: control(s) " + ", ".join(failed) + " did not return the known answer; no D3 placement is scored."
    elif passing:
        robust = any(sum(1 for p in passing if p["delta"] == d) >= 2 for d in (1, 2))
        lst = ", ".join(f"(delta={p['delta']}, k={p['k']})" for p in passing)
        side["headline"] = "NEARBY-HOLDS, " + ("ROBUST" if robust else "FRAGILE")
        side["verdict_text"] = (
            "Under H-R, H-BG and H-RDY-AP (a designed anti-phase register; pin cost at least 64 bits; provisional), "
            "UNIV-2's W2 signal arriving from distance 8 writes into the register a difference that meets DELIVER-1's "
            "(R) and the frozen R1, R2 (block site, every window tick) and Departure, at placements [" + lst + "]. "
            "This holds at RR-AVAILABLE[H-RDY-AP, H-BG] and cannot be promoted to SOURCED. It does not alter the "
            "NEGATIVE-SCOPED result for the frozen block.")
    elif holds:
        side["headline"] = "INCONCLUSIVE"
        side["verdict_text"] = ("INCONCLUSIVE: WRITE-HOLD at " + ", ".join(f"(delta={p['delta']}, k={p['k']})" for p in holds)
                                + " under the frozen labels, but the pressure test fails there.")
    elif not scored:
        side["headline"] = "NOT-READY-ALL"
        side["verdict_text"] = ("The anti-phase register D3-AP (H-RDY-AP, provisional) is not ready at any listed "
                                "placement; no write is tested.")
    elif all(p["label"] in ("WRITE-TRANSIENT", "CARRIER-RETAINED", "NO-WRITE") for p in scored):
        side["headline"] = "NEGATIVE-SCOPED"
        side["verdict_text"] = ("No ready listed placement of the anti-phase register D3-AP (under H-RDY-AP, "
                                "provisional) gives a persistent record in Q at c. This is a negative for the listed "
                                "data only; it is not an obstruction for R_q or for nonlinear rules.")
    else:
        side["headline"] = "INCONCLUSIVE"
        side["verdict_text"] = "INCONCLUSIVE: undecided D3-AP placements " + ", ".join(
            f"(delta={p['delta']}, k={p['k']}: {p['label']})" for p in scored if p["label"] == "NO-LABEL")
    side["status"] = "evaluation completed"
    write(0)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
