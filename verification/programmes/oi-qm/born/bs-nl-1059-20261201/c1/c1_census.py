#!/usr/bin/env python3
"""BS-NL C1 cycle census (BS-PLAN.md section 9, question Q4c), with controls K-LIN-C1 and K-DEG (section 8).

Plan: verification/programmes/oi-qm/born/bs-nl-1059-20261201/BS-PLAN.md, blob
5e9f0723edf98c37f086bec6bcb811d9f7fd0cc4.

Carrier S-tor: torus (Z/L)^d, each site a (current, previous) pair in Z/q. The step is the (xiii) form
    phi(u, v) = (F(u) - v, u),   u = x(t), v = x(t-1),
with F local and translation-commuting. Neighbours of a site are the 2d sites i +/- e_j, read as a multiset
(on L = 2 a neighbour is read twice, SM:294). [[v]] is the representative of v in {0, ..., q-1}.

Integer state encoding: N = L^d sites, sites in lexicographic coordinate order; base-q digits 0..N-1 hold
the current slice u, digits N..2N-1 the previous slice v; index = sum_k digit_k q^k.

Modes
  --controls OUTDIR   run K-LIN-C1 and K-DEG (section 8) and write OUTDIR/controls.json.
  --census OUTDIR     run the C1 census cells and write OUTDIR/census.json. The census refuses to run while
                      OPEN_POINTS is non-empty: those are points on which the plan does not fix the
                      computation, and they are reported, not chosen.
  --worker TASK       internal: run one instance (JSON task) and print its JSON record.

Resource enforcement: every instance runs in its own subprocess under RLIMIT_AS = 4 GiB and RLIMIT_CPU =
the remaining total budget (7200 CPU seconds over all runs, kept in OUTDIR/cpu_ledger.json). An instance that
hits either limit stops the run; there is no fallback.

Output schema (controls.json; census.json has the same envelope)
  {"schema": "bs-nl-c1/1", "plan_blob": str, "mode": "controls"|"census", "status": str,
   "records": [record, ...], "controls": {id: {"pass": bool, "detail": ...}},
   "open_points": [{"id": str, "plan_text": [exact plan lines], "readings": [str, ...]}],
   "resources": {"cpu_seconds_total": float, "cpu_budget_seconds": 7200, "rlimit_as_bytes": int,
                 "peak_rss_kib_max": int}}
  record = {"instance": {"d","L","q","states"}, "member": str, "role": str,
            "bijective": bool,
            "cycle_lengths": {length(str): count},            # compact length -> count map
            "cycles": int, "longest_length": int, "longest_count": int,
            "largest_cycle_fraction": "num/den",              # exact rational
            "longest_invariance": {"translations": {axis(str): n_invariant}, "all_translations": n,
                                   "R": n_invariant},       # number of longest cycles mapped to themselves
            "q4b_instance_label": "UNIQUE"|"NON-UNIQUE",
            "marginal_summary": null | {...}, "q4c_label": null | "TYPICAL"|"NOT-TYPICAL",
            "q4c_note": str, "cpu_seconds": float, "peak_rss_kib": int, ...control-specific fields}
"""
import json
import math
import os
import resource
import signal
import subprocess
import sys
from fractions import Fraction

PLAN_BLOB = "5e9f0723edf98c37f086bec6bcb811d9f7fd0cc4"
CPU_BUDGET_SECONDS = 7200
AS_LIMIT_BYTES = 4 * 1024 ** 3
SCHEMA = "bs-nl-c1/1"

# Points on which BS-PLAN.md does not fix the computation. Quoted exactly. Each must be resolved by the owner
# before the census runs; none is chosen here.
OPEN_POINTS = [
    {
        "id": "OP-1 Q4c marginals",
        "plan_text": ["- *Q4c (computation C1, only if approved).* Per instance: the Q4b label, the fraction of phase space in the largest cycle, and TYPICAL or NOT-TYPICAL.", "- TYPICAL: cycles whose one-site and adjacent-pair empirical marginals lie within total variation 0.05 of uniform hold at least 0.99 of phase space."],
        "readings": [
            "site variable: the (current, previous) pair in (Z/q)^2 (section 2, S-tor) or the current value in Z/q",
            "per cycle: the marginal at every site and every adjacent pair (each within 0.05), or the marginal "
            "averaged over sites and over adjacent pairs",
            "adjacent pairs at d >= 2: along every axis, or along one axis",
        ],
    },
    {
        "id": "OP-2 d = 2 analogs, R_q",
        "plan_text": ["All the rules are test objects, not premises (\u00a7A.50 item 6). The definitions are those on `main`. The d = 1 analogs, which only the computations of \u00a79 use, are fixed here.", "| `R_q` | `\u230a(\u03a3_{j\u223ci}\u27e6x_j\u27e7 + 1)/3\u230b`; d = 1: `\u230a(\u03a3 + 1)/2\u230b` | SM:294 | member, flag MS3 | way out (i) of SM:294, motivated by the target; credited only with the flag |", "- The d = 1 analogs replace the six neighbours by two and keep each formula; S3's count lies in `{0, 1, 2}`.", "- d = 2, L = 3, `q = 2`: 2\u00b9\u2078 states."],
        "readings": [
            "the plan fixes the d = 3 and d = 1 forms only; for members written over the neighbours the "
            "four-neighbour reading at d = 2 is literal, but R_q's divisor at d = 2 is not fixed (3 as at d = 3, "
            "2 as at d = 1, or no R_q cell at d = 2)",
        ],
    },
]


# ----------------------------------------------------------------------------------------------- the model

def torus_sites(d, L):
    import itertools
    coords = list(itertools.product(range(L), repeat=d))
    index = {c: i for i, c in enumerate(coords)}
    return coords, index


def neighbour_lists(d, L):
    """For each site, the 2d neighbours i + e_j, i - e_j (multiset), and the distinct neighbours."""
    coords, index = torus_sites(d, L)
    multi, distinct = [], []
    for c in coords:
        m = []
        for j in range(d):
            for s in (1, -1):
                c2 = list(c)
                c2[j] = (c2[j] + s) % L
                m.append(index[tuple(c2)])
        multi.append(m)
        seen = []
        for k in m:
            if k not in seen:
                seen.append(k)
        distinct.append(seen)
    return multi, distinct


def translation_perm(d, L, axis):
    """site permutation of the unit translation along axis: (T u)_i = u_{i - e_axis}."""
    coords, index = torus_sites(d, L)
    src = []
    for c in coords:
        c2 = list(c)
        c2[axis] = (c2[axis] - 1) % L
        src.append(index[tuple(c2)])
    return src


def all_digits(q, n_digits):
    import numpy as np
    S = q ** n_digits
    idx = np.arange(S, dtype=np.int64)
    D = np.empty((n_digits, S), dtype=np.uint8)
    t = idx.copy()
    for k in range(n_digits):
        D[k] = (t % q).astype(np.uint8)
        t //= q
    return D


def index_of_rows(rows, q):
    import numpy as np
    out = np.zeros(rows[0].shape[0], dtype=np.int64)
    w = 1
    for r in rows:
        out += r.astype(np.int64) * w
        w *= q
    return out


def is_power_of_two(q):
    return q >= 2 and q & (q - 1) == 0


def drive(member, rows, q, d, alpha=None):
    """F at one site from its neighbour rows (list of uint8 arrays, the multiset). Returns int64 array in [0, q)."""
    import numpy as np
    r = [x.astype(np.int64) for x in rows]
    if member == "LIN":
        s = r[0].copy()
        for x in r[1:]:
            s += x
        return (alpha * s) % q
    if member == "LIN-ONCE":                       # rows here are the distinct neighbours
        s = r[0].copy()
        for x in r[1:]:
            s += x
        return s % q
    if member == "S4":
        s = np.zeros_like(r[0])
        for a in range(len(r)):
            for b in range(a + 1, len(r)):
                s += r[a] * r[b]
        return s % q
    if member == "R_q":
        s = r[0].copy()
        for x in r[1:]:
            s += x
        if d == 3:
            return ((s + 1) // 3) % q
        if d == 1:
            return ((s + 1) // 2) % q
        raise ValueError("R_q has no fixed form at d = %d (open point OP-2)" % d)
    if member == "S1":
        m = r[0].copy()
        for x in r[1:]:
            m = np.maximum(m, x)
        return m % q
    if member == "S2":
        mx = r[0].copy()
        mn = r[0].copy()
        for x in r[1:]:
            mx = np.maximum(mx, x)
            mn = np.minimum(mn, x)
        return (mx + mn) % q
    if member == "S3":
        c = np.zeros_like(r[0])
        for x in r:
            c += (2 * x >= q).astype(np.int64)     # [[x]] >= q/2, exact in integers
        return c % q
    if member == "X-NL":
        if not is_power_of_two(q):
            raise ValueError("X-NL needs q = 2^n")
        n = q.bit_length() - 1
        y = r[0].copy()
        for x in r[1:]:
            y ^= x
        return ((y >> 1) | ((y & 1) << (n - 1))) % q   # digit k of rho(y) is digit k+1 of y
    raise ValueError("unknown member " + member)


def step_permutation(member, d, L, q, alpha=None, D=None):
    """The step phi as a permutation of state indices: P[s] = index of phi(s)."""
    import numpy as np
    N = L ** d
    if D is None:
        D = all_digits(q, 2 * N)
    multi, distinct = neighbour_lists(d, L)
    nbrs = distinct if member == "LIN-ONCE" else multi
    new_u = []
    for i in range(N):
        F = drive(member, [D[k] for k in nbrs[i]], q, d, alpha)
        new_u.append(((F - D[N + i].astype(np.int64)) % q).astype(np.uint8))
    rows = new_u + [D[i] for i in range(N)]       # new previous slice = old current slice
    return index_of_rows(rows, q), D


def cycle_labels(P):
    """lab[s] = least index on the cycle of s, by pointer doubling (exact for a permutation)."""
    import numpy as np
    n = P.size
    lab = np.arange(n, dtype=np.int64)
    Q = P.copy()
    for _ in range(max(1, math.ceil(math.log2(max(n, 2)))) + 1):
        lab = np.minimum(lab, lab[Q])
        Q = Q[Q]
    return lab


def traversal_lengths(P):
    """Independent cycle census by plain traversal (used as a cross-check on the control instances)."""
    import numpy as np
    n = P.size
    seen = np.zeros(n, dtype=bool)
    Pl = P.tolist()
    out = {}
    for s in range(n):
        if seen[s]:
            continue
        x, c = s, 0
        while not seen[x]:
            seen[x] = True
            c += 1
            x = Pl[x]
        out[c] = out.get(c, 0) + 1
    return out


def census_record(P, D, d, L, q):
    """Unambiguous C1 outputs for one map: cycle multiset, longest cycles, their invariance under the unit
    translations and under R(u, v) = (v, u)."""
    import numpy as np
    N = L ** d
    S = P.size
    bij = bool(np.bincount(P, minlength=S).max() == 1) if S > 0 else True
    lab = cycle_labels(P)
    sizes = np.bincount(lab, minlength=S)
    reps = np.nonzero(sizes)[0]
    lens = sizes[reps]
    ul, uc = np.unique(lens, return_counts=True)
    multiset = {str(int(a)): int(b) for a, b in zip(ul, uc)}
    longest = int(ul[-1])
    longest_reps = reps[lens == longest]
    longest_mask = np.zeros(S, dtype=bool)
    longest_mask[longest_reps] = True                      # indexed by label
    rows = [D[k] for k in range(2 * N)]

    def invariant_count(img):
        lab_img = lab[img]
        bad = lab_img != lab
        bad_labels = np.unique(lab[bad])
        is_bad = np.zeros(S, dtype=bool)
        is_bad[bad_labels] = True
        return int(np.count_nonzero(longest_mask & ~is_bad)), is_bad

    trans = {}
    any_bad = np.zeros(S, dtype=bool)
    for j in range(d):
        src = translation_perm(d, L, j)
        img = index_of_rows([rows[src[i]] for i in range(N)] + [rows[N + src[i]] for i in range(N)], q)
        n_inv, is_bad = invariant_count(img)
        trans[str(j)] = n_inv
        any_bad |= is_bad
    all_trans = int(np.count_nonzero(longest_mask & ~any_bad))
    imgR = index_of_rows([rows[N + i] for i in range(N)] + [rows[i] for i in range(N)], q)
    n_R, _ = invariant_count(imgR)
    return {
        "instance": {"d": d, "L": L, "q": q, "states": int(S)},
        "bijective": bij,
        "cycle_lengths": multiset,
        "cycles": int(reps.size),
        "longest_length": longest,
        "longest_count": int(longest_reps.size),
        "largest_cycle_fraction": str(Fraction(longest, int(S))),
        "longest_invariance": {"translations": trans, "all_translations": all_trans, "R": n_R},
        "q4b_instance_label": "UNIQUE" if longest_reps.size == 1 else "NON-UNIQUE",
        "marginal_summary": None,
        "q4c_label": None,
        "q4c_note": "not computed: the Q4c marginal rule is an open point (OP-1)",
    }, lab


# ------------------------------------------------------------------------------------------- worker tasks

def lin_energy(D, d, L, q, alpha):
    """E(u, v) = u.u + v.v - u.A v mod q, A = alpha * sum_j (T_j + T_j^-1) (SM:296; symmetric in u, v)."""
    import numpy as np
    N = L ** d
    multi, _ = neighbour_lists(d, L)
    E = np.zeros(D.shape[1], dtype=np.int64)
    for i in range(N):
        u = D[i].astype(np.int64)
        v = D[N + i].astype(np.int64)
        Av = np.zeros_like(v)
        for k in multi[i]:
            Av += D[N + k].astype(np.int64)
        E += u * u + v * v - alpha * u * Av
    return E % q


def task_klin_c1(t):
    import numpy as np
    d, L, q, alpha = 1, 5, 3, 1
    P, D = step_permutation("LIN", d, L, q, alpha)
    rec, lab = census_record(P, D, d, L, q)
    E = lin_energy(D, d, L, q, alpha)
    conserved = bool(np.array_equal(E[P], E))
    shell = E == 1
    shell_states = int(np.count_nonzero(shell))
    shell_cycles = int(np.unique(lab[shell]).size)
    expect = {"shell_E1_states": 19440, "shell_E1_cycles": 2160}
    trav = traversal_lengths(P)
    rec.update({
        "member": "LIN (alpha = 1)", "role": "control K-LIN-C1",
        "energy_conserved_mod_q": conserved,
        "shell_E1_states": shell_states, "shell_E1_cycles": shell_cycles,
        "expected": expect,
        "traversal_crosscheck": trav == {int(k): v for k, v in rec["cycle_lengths"].items()},
    })
    rec["pass"] = bool(rec["bijective"] and conserved and shell_states == 19440 and shell_cycles == 2160
                       and rec["traversal_crosscheck"])
    return rec


def task_kdeg(t):
    import numpy as np
    d, L, q = t["d"], t["L"], t["q"]
    mem, mem_alpha = t["member"], t.get("member_alpha")
    ref, ref_alpha = t["reference"], t.get("reference_alpha")
    P, D = step_permutation(mem, d, L, q, mem_alpha)
    Pr, _ = step_permutation(ref, d, L, q, ref_alpha, D=D)
    equal = bool(np.array_equal(P, Pr))
    rec, _ = census_record(P, D, d, L, q)
    rref, _ = census_record(Pr, D, d, L, q)
    same_outputs = all(rec[k] == rref[k] for k in
                       ("cycle_lengths", "longest_length", "longest_count", "longest_invariance",
                        "largest_cycle_fraction"))
    trav = traversal_lengths(P)
    tr_ok = trav == {int(k): v for k, v in rec["cycle_lengths"].items()}
    rec.update({"member": mem + ("" if mem_alpha is None else " (alpha = %d)" % mem_alpha),
                "role": "control K-DEG", "reference": ref + ("" if ref_alpha is None else
                                                             " (alpha = %d)" % ref_alpha),
                "reference_cycle_lengths": rref["cycle_lengths"],
                "map_equal_on_every_state": equal, "outputs_equal": bool(same_outputs),
                "traversal_crosscheck": bool(tr_ok)})
    ok = equal and same_outputs and tr_ok and rec["bijective"]
    if t.get("check_involution"):
        inv = bool(np.array_equal(P[P], np.arange(P.size, dtype=np.int64)))
        rec["phi_squared_is_identity"] = inv
        ok = ok and inv
    rec["pass"] = bool(ok)
    return rec


def run_worker(task_json):
    t = json.loads(task_json)
    os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
    if t["kind"] == "klin_c1":
        out = task_klin_c1(t)
    elif t["kind"] == "kdeg":
        out = task_kdeg(t)
    else:
        raise ValueError(t["kind"])
    sys.stdout.write(json.dumps(out))
    sys.stdout.flush()


# --------------------------------------------------------------------------------------------- the driver

def control_tasks():
    tasks = [{"kind": "klin_c1", "id": "K-LIN-C1"}]
    q2 = [(1, 5), (1, 6), (1, 7), (1, 8), (2, 3), (3, 2)]
    for d, L in q2:
        tasks.append({"kind": "kdeg", "d": d, "L": L, "q": 2, "member": "X-NL", "reference": "LIN",
                      "reference_alpha": 1, "note": "X-NL at n = 1 is the exclusive-or of bits"})
        tasks.append({"kind": "kdeg", "d": d, "L": L, "q": 2, "member": "S3", "reference": "LIN",
                      "reference_alpha": 1, "note": "S3 at q = 2: count of ones mod 2 is the neighbour sum",
                      "check_involution": (d, L) == (3, 2)})
    for L in (5, 6, 7, 8):
        tasks.append({"kind": "kdeg", "d": 1, "L": L, "q": 2, "member": "S2", "reference": "LIN",
                      "reference_alpha": 1, "note": "S2 at d = 1: max + min of two values is their sum"})
        tasks.append({"kind": "kdeg", "d": 1, "L": L, "q": 2, "member": "R_q", "reference": "S1",
                      "note": "R_q at d = 1, q = 2 is OR, the duplicate of S1"})
    for L in (5, 6):
        tasks.append({"kind": "kdeg", "d": 1, "L": L, "q": 4, "member": "S2", "reference": "LIN",
                      "reference_alpha": 1, "note": "S2 at d = 1: max + min of two values is their sum"})
    tasks.append({"kind": "kdeg", "d": 3, "L": 2, "q": 2, "member": "LIN", "member_alpha": 1,
                  "reference": "LIN", "reference_alpha": 1, "check_involution": True,
                  "note": "d = 3, L = 2, q = 2: F = 2(a + b + c) = 0, phi^2 = id"})
    tasks.append({"kind": "kdeg", "d": 3, "L": 2, "q": 2, "member": "S4", "reference": "LIN-ONCE",
                  "note": "d = 3, L = 2, q = 2: e2 of {a,a,b,b,c,c} = a + b + c, the once-read neighbour sum"})
    for t in tasks:
        if t["kind"] == "kdeg":
            t["id"] = "K-DEG %s d=%d L=%d q=%d" % (t["member"], t["d"], t["L"], t["q"])
    return tasks


def load_ledger(path):
    try:
        with open(path) as f:
            return json.load(f)
    except FileNotFoundError:
        return {"cpu_seconds_total": 0.0, "runs": []}


def save_ledger(path, led):
    with open(path, "w") as f:
        json.dump(led, f, indent=1)
        f.write("\n")


def run_task(task, remaining_cpu):
    """Run one task in a subprocess under RLIMIT_AS and RLIMIT_CPU; return (record, cpu_s, rss_kib, status)."""
    soft = max(1, int(math.floor(remaining_cpu)))

    def limits():
        resource.setrlimit(resource.RLIMIT_AS, (AS_LIMIT_BYTES, AS_LIMIT_BYTES))
        resource.setrlimit(resource.RLIMIT_CPU, (soft, soft + 5))

    env = dict(os.environ, OPENBLAS_NUM_THREADS="1", OMP_NUM_THREADS="1", MKL_NUM_THREADS="1")
    proc = subprocess.Popen([sys.executable, "-I", os.path.abspath(__file__), "--worker", json.dumps(task)],
                            stdout=subprocess.PIPE, stderr=subprocess.PIPE, preexec_fn=limits, env=env)
    out, err = proc.stdout.read(), proc.stderr.read()
    _, status, ru = os.wait4(proc.pid, 0)
    proc.returncode = os.waitstatus_to_exitcode(status)
    cpu = ru.ru_utime + ru.ru_stime
    rss = ru.ru_maxrss
    if proc.returncode != 0:
        sig = -proc.returncode if proc.returncode < 0 else None
        reason = ("cpu limit" if sig in (signal.SIGXCPU, signal.SIGKILL) and cpu >= soft - 1 else
                  "memory limit" if b"MemoryError" in err else "error")
        return None, cpu, rss, {"failed": reason, "returncode": proc.returncode,
                                "stderr_tail": err.decode(errors="replace")[-400:]}
    return json.loads(out), cpu, rss, None


def drive_mode(mode, outdir):
    os.makedirs(outdir, exist_ok=True)
    ledger_path = os.path.join(outdir, "cpu_ledger.json")
    led = load_ledger(ledger_path)
    envelope = {"schema": SCHEMA, "plan_blob": PLAN_BLOB, "mode": mode, "records": [], "controls": {},
                "open_points": OPEN_POINTS, "resources": {}}
    peak = 0
    if mode == "census":
        if OPEN_POINTS:
            envelope["status"] = "NOT-RUN: open plan points (OP-*) must be resolved by the owner first"
            write_json(os.path.join(outdir, "census.json"), envelope, led, peak)
            print(envelope["status"])
            return 3
        raise SystemExit("census execution requires the resolved Q4c rule; not implemented before resolution")
    tasks = control_tasks()
    stopped = None
    for t in tasks:
        remaining = CPU_BUDGET_SECONDS - led["cpu_seconds_total"]
        if remaining <= 1:
            stopped = "cpu budget exhausted before " + t["id"]
            break
        rec, cpu, rss, fail = run_task(t, remaining)
        led["cpu_seconds_total"] += cpu
        led["runs"].append({"mode": mode, "id": t["id"], "cpu_seconds": round(cpu, 3), "peak_rss_kib": rss})
        save_ledger(ledger_path, led)
        peak = max(peak, rss)
        if fail is not None:
            stopped = "%s: %s" % (t["id"], fail)
            envelope["controls"][t["id"]] = {"pass": False, "detail": fail}
            break
        rec["cpu_seconds"] = round(cpu, 3)
        rec["peak_rss_kib"] = rss
        if "note" in t:
            rec["degenerate_form"] = t["note"]
        envelope["records"].append(rec)
        envelope["controls"][t["id"]] = {"pass": rec["pass"]}
    all_pass = stopped is None and all(v["pass"] for v in envelope["controls"].values())
    kl = [r for r in envelope["records"] if r["role"] == "control K-LIN-C1"]
    kd = [r for r in envelope["records"] if r["role"] == "control K-DEG"]
    klin_ok = bool(kl) and kl[0]["pass"]
    kdeg_ok = stopped is None and bool(kd) and all(r["pass"] for r in kd)
    envelope["summary"] = {
        "K-LIN-C1": "PASS" if klin_ok else "FAIL",
        "K-DEG": "PASS" if kdeg_ok else "FAIL",
        "K-DEG_instances": len(kd),
        "verdict_rule": ("K-LIN-C1 and K-DEG are in the VOID set (BS-PLAN section 8): if either fails, every "
                         "computed cell is void"),
        "verdict": ("controls green: census cells may be computed" if all_pass and klin_ok and kdeg_ok else
                    "VOID: a control failed or the run stopped; no census cell is computed"),
    }
    envelope["status"] = "stopped: " + stopped if stopped else "complete"
    write_json(os.path.join(outdir, "controls.json"), envelope, led, peak)
    print(json.dumps(envelope["summary"], indent=1))
    return 0 if envelope["status"] == "complete" else 4


def write_json(path, envelope, led, peak):
    envelope["resources"] = {"cpu_seconds_total": round(led["cpu_seconds_total"], 3),
                             "cpu_budget_seconds": CPU_BUDGET_SECONDS, "rlimit_as_bytes": AS_LIMIT_BYTES,
                             "peak_rss_kib_max": peak}
    with open(path, "w") as f:
        json.dump(envelope, f, indent=1, sort_keys=False)
        f.write("\n")


def main(argv):
    if len(argv) >= 3 and argv[1] == "--worker":
        run_worker(argv[2])
        return 0
    if len(argv) >= 3 and argv[1] in ("--controls", "--census"):
        return drive_mode(argv[1][2:], argv[2])
    sys.stderr.write("usage: c1_census.py --controls OUTDIR | --census OUTDIR\n")
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
