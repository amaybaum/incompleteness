#!/usr/bin/env python3
"""QM-ACCREC diagnostic D1: re-observation of the two READY runs of the AM1 replay.

Observation only (QM-ACCREC-DIAG-PLAN.md rev 1, section 2). The verdict script accrec_partb_am1.py is
neither edited nor reimplemented: it is hash-checked (C-HASH), replayed unchanged as its own process
(C-REPLAY), and then loaded by path as a module whose own functions generate every trajectory.
No label, clause or headline is computed from the observations recorded here.

Usage:  python3 -I accrec_diag_d1.py UNIT_DIR OUT.json
  UNIT_DIR holds accrec_partb.py and accrec_partb_am1.py (the unit directory).
Output: JSON, schema "qm-accrec-diag-d1/1", keys sorted, no timestamps. Exit status 0 when every control
passes and the output is written; 2 when a control fails (the output then carries only the controls).
"""
import hashlib
import importlib.util
import json
import os
import subprocess
import sys
import tempfile

SHA_PARTB = "87c9569f1c37831c52b20fa600f9d2e36c2a738ca01278d6de13f4a6342ee8ab"
SHA_AM1 = "abf1b00035ffa7f6b68401d36d32ab4807b000c55802b4e1c516aaaead1609bf"
SHA_AM1_OUT = "2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39"
READY = [(2, 1), (2, 2)]
NEAR = 4            # full per-site lists within this lattice distance of the block
LINE_NEAR = 6       # full line lists for |x| <= LINE_NEAR
FIELDS = ["label", "contact_ticks", "t_f", "t_c", "t_w", "R", "R1", "R2", "Departure", "DS", "R4",
          "DESTRUCTIVE", "line_residue_after_t_c"]


def sha(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def l1(p, q):
    return abs(p[0] - q[0]) + abs(p[1] - q[1]) + abs(p[2] - q[2])


def parity(p):
    return (p[0] + p[1] + p[2]) % 2


def fail(out_path, res, name, detail):
    res["controls"][name] = {"pass": False, "detail": detail}
    res["status"] = "VOID: control " + name + " failed; no observation is reported"
    with open(out_path, "w") as f:
        json.dump(res, f, sort_keys=True, indent=1)
        f.write("\n")
    print(res["status"])
    sys.exit(2)


def main(unit, out_path):
    res = {"schema": "qm-accrec-diag-d1/1", "plan": "QM-ACCREC-DIAG-PLAN.md rev 1, section 2", "controls": {}}

    # 1. C-HASH
    h = {"accrec_partb.py": sha(os.path.join(unit, "accrec_partb.py")),
         "accrec_partb_am1.py": sha(os.path.join(unit, "accrec_partb_am1.py"))}
    if h != {"accrec_partb.py": SHA_PARTB, "accrec_partb_am1.py": SHA_AM1}:
        fail(out_path, res, "C-HASH", h)
    res["controls"]["C-HASH"] = {"pass": True, "sha256": h}

    # 2. C-REPLAY (the AM1 script, unchanged, its own process, recorded command, fresh path)
    with tempfile.TemporaryDirectory() as tmp:
        rep = os.path.join(tmp, "accrec_partb_am1_output.json")
        proc = subprocess.run([sys.executable, "-I", "accrec_partb_am1.py", rep], cwd=unit,
                              stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        rsha = sha(rep) if os.path.exists(rep) else None
        if proc.returncode != 0 or rsha != SHA_AM1_OUT:
            fail(out_path, res, "C-REPLAY", {"exit": proc.returncode, "sha256": rsha})
        with open(rep) as f:
            replayed = json.load(f)
    res["controls"]["C-REPLAY"] = {"pass": True, "exit": 0, "sha256": rsha}

    # 3. Load the module by path (main is guarded by __name__)
    sys.dont_write_bytecode = True                 # leave no __pycache__ in the unit directory
    spec = importlib.util.spec_from_file_location("accrec_partb_am1", os.path.join(unit, "accrec_partb_am1.py"))
    M = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(M)
    c, H = M.c, M.HORIZON
    RR = M.N_SEG - M.HORIZON                       # read region |x1| <= 103
    WIN = list(range(M.CAP + 1, M.CAP + 1 + M.T_H + 1))

    def inreg(p):
        return abs(p[0]) <= RR

    def y(state, p):
        return state.get(p, c) - c

    # 4. Regenerate, as main does
    fr0 = M.run(M.initial(signal=False), H)
    fr1 = M.run(M.initial(signal=True), H)
    rep_place = {(p["delta"], p["k"]): p for p in replayed["placements"]}

    def nsum(cur, p):
        return sum(cur.get(n, c) - c for n in M.nbrs(p))

    def firing(traj, t):
        """Sites in the read region with |s| >= 2 at tick t (s from the current slice of state t)."""
        cur = traj[t][1]
        cand = set()
        for p in cur:
            cand.update(M.nbrs(p))
        out = {}
        for p in cand:
            if not inreg(p):
                continue
            s = nsum(cur, p)
            if abs(s) >= 2:
                out[p] = s
        return out

    def G(s):
        return (s + 1) // 3

    # C-FIRE (free b = 1 part; the with-block b = 0 part is checked per placement below)
    fr1_fire_total, fr1_fire_off = 0, []
    for t in range(H + 1):
        f = firing(fr1, t)
        fr1_fire_total += len(f)
        fr1_fire_off += [[t] + list(p) for p in f if p[1:] != (0, 0)]
    if fr1_fire_total == 0 or fr1_fire_off:
        fail(out_path, res, "C-FIRE", {"free_b1_firings": fr1_fire_total, "free_b1_off_line": fr1_fire_off[:20]})
    cfire = {"free_b1_firings": fr1_fire_total, "free_b1_off_line": 0}

    placements = []
    cid, cpar = {}, {}
    for (delta, k) in READY:
        wbt = [M.run(M.initial(signal=bool(b), block=(delta, k)), H) for b in (0, 1)]
        blk = M.block_sites(delta)

        # 5. C-ID: main's expressions, copied verbatim (accrec_partb_am1.py lines 349-362)
        fr1_ = fr1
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
                             {p: v for p, v in fr1_[t][1].items() if p[1:] == (0, 0)}, M.exact_region(M.HORIZON))
                for t in range(entry["t_c"] + 1, M.HORIZON + 1))
        mism = {f: [entry.get(f), rep_place[(delta, k)].get(f)] for f in FIELDS
                if entry.get(f) != rep_place[(delta, k)].get(f)}
        if mism:
            fail(out_path, res, "C-ID", {"placement": [delta, k], "mismatch": mism})
        cid[f"delta={delta},k={k}"] = {f: entry[f] for f in FIELDS if f != "contact_ticks"}

        Wset, Bset = set(W), set(blk)

        def cls(p):
            if p in Bset:
                return "block"
            if p in Wset:
                return "W-block"
            if p[1:] == (0, 0):
                return "line"
            return "off-line"

        def dWB(p):
            return min(l1(p, q) for q in Wset | Bset)

        def dB(p):
            return min(l1(p, q) for q in Bset)

        # differences between the with-block runs, by tick tau (current slice of state tau; tau = -1 from prev of state 0)
        def diffs(a, b, t, sl=1):
            u, v = a[t][sl], b[t][sl]
            return sorted(p for p in set(u) | set(v) if inreg(p) and u.get(p, c) != v.get(p, c))

        # C-PAR
        bad = []
        for p in diffs(wbt[0], wbt[1], 0, 0):
            if (parity(p) - 1) % 2:
                bad.append([-1] + list(p))
        for t in range(H + 1):
            for p in diffs(wbt[0], wbt[1], t):
                if (parity(p) + t) % 2:
                    bad.append([t] + list(p))
        if bad:
            fail(out_path, res, "C-PAR", {"placement": [delta, k], "violations": bad[:20]})
        cpar[f"delta={delta},k={k}"] = {"pass": True}

        # C-FIRE, with-block b = 0 part
        f0 = sum(len(firing(wbt[0], t)) for t in range(H + 1))
        if f0:
            fail(out_path, res, "C-FIRE", {"placement": [delta, k], "with_block_b0_firings": f0})
        cfire[f"with_block_b0_firings_delta={delta},k={k}"] = 0

        # ---------------- observations
        ref_pair = lambda t: [M.orbit(a, b, k + t) for (a, b) in M.BLOCK0]  # (prev, cur) at tick t

        def orbit4(pair):
            a, b = pair
            return [M.orbit(a, b, j) for j in range(4)]

        ticks = []
        spill_max, spill_max_t, spill_first, spill_n = 0, None, None, []
        first_diff_fire_wb, first_junction_fire = None, None
        fire_W_window = {"b0": [], "b1": []}
        block_fire_window = {"b0": [], "b1": []}
        block_nonternary = []
        max_y_b1 = 0
        for t in range(H + 1):
            d = diffs(wbt[0], wbt[1], t)
            near, far = [], []
            for p in d:
                rec = {"site": list(p), "class": cls(p), "y_b0": y(wbt[0][t][1], p), "y_b1": y(wbt[1][t][1], p),
                       "dist_W": dist(p), "dist_block": dB(p), "in_scorer_D": p not in Wset | Bset}
                (near if dB(p) <= NEAR else far).append(rec)
                if p[1:] != (0, 0) and p not in Wset | Bset:
                    e = dWB(p)
                    if e > spill_max:
                        spill_max, spill_max_t = e, t
                    if spill_first is None:
                        spill_first = t
            spill_n.append(sum(1 for p in d if p[1:] != (0, 0) and p not in Wset | Bset))
            fext = None
            if far:
                xs = [r["site"] for r in far]
                fext = {"n": len(far), "min": [min(s[i] for s in xs) for i in range(3)],
                        "max": [max(s[i] for s in xs) for i in range(3)],
                        "max_dist_block": max(r["dist_block"] for r in far),
                        "max_dist_line": max(abs(s[1]) + abs(s[2]) for s in xs)}
            # O2 block state
            bst = []
            for i, p in enumerate(blk):
                pair = (y(wbt[1][t][0], p), y(wbt[1][t][1], p))
                rp = tuple(ref_pair(t)[i])
                if pair == rp:
                    kind = "reference"
                elif pair in orbit4(rp):
                    kind = "reference-orbit-other-phase"
                elif max(abs(pair[0]), abs(pair[1])) <= 1:
                    kind = "ternary-other"
                else:
                    kind = "non-ternary"
                    block_nonternary.append([t] + list(p))
                bst.append({"site": list(p), "pair_b1": list(pair), "pair_ref": list(rp), "kind": kind,
                            "s_b1": nsum(wbt[1][t][1], p), "s_b0": nsum(wbt[0][t][1], p)})
            # O3 firing
            fires = {name: firing(tr, t) for name, tr in (("wb0", wbt[0]), ("wb1", wbt[1]), ("fr0", fr0), ("fr1", fr1))}

            def fl(fd):
                full = []
                cnt = 0
                for p, s in sorted(fd.items()):
                    if dB(p) <= NEAR or (p[1:] == (0, 0) and abs(p[0]) <= LINE_NEAR):
                        full.append({"site": list(p), "s": s})
                    else:
                        cnt += 1
                return {"near": full, "n_elsewhere": cnt}
            fire_rec = {nm: fl(fd) for nm, fd in fires.items()}

            def gdiff(fa, fb, ta, tb):
                out = []
                for p in sorted(set(fa) | set(fb)):
                    sa, sb = nsum(ta[t][1], p), nsum(tb[t][1], p)
                    if G(sa) != G(sb):
                        nz = [[list(n), y(tb[t][1], n)] for n in M.nbrs(p) if y(tb[t][1], n) != 0]
                        out.append({"site": list(p), "s_ref": sa, "s_b1": sb, "nonzero_nbrs_b1": nz,
                                    "nonzero_nbrs_ref": [[list(n), y(ta[t][1], n)] for n in M.nbrs(p) if y(ta[t][1], n) != 0]})
                return out
            if first_diff_fire_wb is None:
                g = gdiff(fires["wb0"], fires["wb1"], wbt[0], wbt[1])
                if g:
                    first_diff_fire_wb = {"t": t, "events": g}
            if first_junction_fire is None:
                g = gdiff(fires["fr1"], fires["wb1"], fr1, wbt[1])
                for ev in g:
                    q = tuple(ev["site"])
                    ev["s_wb0"] = nsum(wbt[0][t][1], q)
                    ev["nonzero_nbrs_wb0"] = [[list(n), y(wbt[0][t][1], n)] for n in M.nbrs(q) if y(wbt[0][t][1], n) != 0]
                if g:
                    first_junction_fire = {"t": t, "events": g}
            if t in WIN:
                for nm, key in (("wb0", "b0"), ("wb1", "b1")):
                    for p, s in fires[nm].items():
                        if p in Wset | Bset:
                            fire_W_window[key].append([t] + list(p) + [s])
                        if p in Bset:
                            block_fire_window[key].append([t] + list(p) + [s])
            # O4 line
            line_wb = [p[0] for p in d if p[1:] == (0, 0)]
            line_res = sorted(p[0] for p in diffs(fr1, wbt[1], t) if p[1:] == (0, 0))
            line_free = sorted(p[0] for p in diffs(fr0, fr1, t) if p[1:] == (0, 0))
            # O5
            wd = [list(p) for p in sorted(Wset) if wbt[0][t][1].get(p, c) != wbt[1][t][1].get(p, c)]
            # O6
            for dd in wbt[1][t]:
                for v in dd.values():
                    max_y_b1 = max(max_y_b1, abs(v - c))
            ticks.append({"t": t, "diff_near_block": near, "diff_far_extent": fext, "n_diff": len(d),
                          "block": bst, "firing": fire_rec,
                          "line_wb1_vs_wb0_x": line_wb,
                          "line_wb1_vs_wb0_n": len(line_wb),
                          "line_wb1_vs_free_b1_x": line_res, "line_free_b1_vs_b0_x": line_free,
                          "W_diff_current": wd, "W_diff_block_sites": [s for s in wd if tuple(s) in Bset]})
        r2_fail = [t for t in WIN if not ticks[t]["W_diff_block_sites"]]
        hz = ticks[H]
        res_h = hz["line_wb1_vs_free_b1_x"]
        wbline_h = sorted(p[0] for p in diffs(wbt[0], wbt[1], H) if p[1:] == (0, 0))
        free_lead = max(hz["line_free_b1_vs_b0_x"]) if hz["line_free_b1_vs_b0_x"] else None
        # settling tick for D2-e: first tick from which no block site fires (either run) and block pairs are ternary
        def quiet(t):
            if any(p in Bset for p in firing(wbt[0], t)) or any(p in Bset for p in firing(wbt[1], t)):
                return False
            return all(b["kind"] != "non-ternary" for b in ticks[t]["block"])
        settle = None
        for t in range(H, -1, -1):
            if quiet(t):
                settle = t
            else:
                break
        placements.append({
            "delta": delta, "k": k, "W": [list(p) for p in W], "block": [list(p) for p in blk],
            "ticks": ticks,
            "summary": {
                "spill_off_line_outside_W_block": spill_first is not None,
                "spill_first_tick": spill_first, "spill_max_dist_from_W_block": spill_max,
                "spill_max_dist_tick": spill_max_t, "spill_n_off_line_outside_W_block_per_tick": spill_n,
                "first_firing_differing_between_with_block_runs": first_diff_fire_wb,
                "first_junction_firing_wb1_vs_free_b1": first_junction_fire,
                "firing_in_W_or_block_window": fire_W_window,
                "block_firing_window": block_fire_window,
                "block_nonternary_ticks": block_nonternary,
                "block_differs_window_ticks": [t for t in WIN if any(
                    wbt[0][t][1].get(p, c) != wbt[1][t][1].get(p, c) for p in blk)],
                "block_quiet_from_tick": settle,
                "block_state_at_horizon": hz["block"],
                "R2_block_clause_fails_at": r2_fail,
                "line_wb1_vs_wb0_at_horizon_x": wbline_h,
                "line_wb1_vs_free_b1_at_horizon_x": res_h,
                "free_defect_at_horizon_x": hz["line_free_b1_vs_b0_x"], "free_defect_leading_x": free_lead,
                "max_abs_y_with_block_b1": max_y_b1, "P4_window_with_block_b1": M.window_ok(wbt[1]),
            }})

    res["controls"]["C-ID"] = {"pass": True, "fields": cid}
    res["controls"]["C-PAR"] = {"pass": True, "per_placement": cpar}
    res["controls"]["C-FIRE"] = dict(cfire, **{"pass": True})
    res["status"] = "all controls pass"
    res["placements"] = placements
    res["parameters"] = {"near_block": NEAR, "line_near": LINE_NEAR, "read_region_abs_x1_max": RR,
                         "window": [WIN[0], WIN[-1]], "horizon": H}
    with open(out_path, "w") as f:
        json.dump(res, f, sort_keys=True, indent=1)
        f.write("\n")
    print(res["status"])


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
