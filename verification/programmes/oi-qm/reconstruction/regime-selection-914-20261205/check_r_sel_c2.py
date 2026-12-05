#!/usr/bin/env python3
"""R-SEL C2: POM under the native selection preparations P2 at n=7, Sigma=4, one class per run.

Runs only because C1 (check_r_sel_c1.py) found a square. Plan 01-R-SEL-PLAN.md (frozen at
2c3699bc): the POM optimum is recomputed under P2 with the exact LP of CM/ (lp_max of
CM/check_native_mechanism.py, blob 14e96f2d, imported unchanged); a run over ten minutes is not
completed locally, and the layout is then Incomplete for native preparations.

The optimum over all test pairs needs about 9.7e24 test masks (CM/02-NATIVE-MECHANISM-RESULT.md)
and is not attempted. One test pair, fixed here before any LP is run, is solved: T0 = 1 exactly
on the class of j10 of the first Lemma D procedure reading x0, T1 = 1 exactly on the class of j01
of the first Lemma D procedure reading x1, for C1's first certificate. A value of 1 equals the
trivial upper bound and certifies the optimum; a value below 1 is a lower bound only.

P2 (plan 01-C-MENU, blob 1d7e6577): every record value of every procedure of the class with
horizon <= 2 (horizon-1 records are the tick-1 read, the high base-16 digit of the horizon-2
record), and the unconditioned law; X uniform (posit (iv) on the cone sites). Preparations are
convex weights over the list per POM input (C-MIX); E is judged on V through 361 integer rows of
the record matrix, independent modulo a prime, hence over Q, and dim V = 361 (CM/02).

Usage: check_r_sel_c2.py {envelope|classA}. Writes results/r-sel-c2-<class>.json (schema
"r-sel-c2/1"). Exit: 0 = optimum 1 certified; 5 = LP value below 1 (lower bound; Incomplete);
6 = ten-minute limit reached (Incomplete); 1 = internal check failed.
"""
import json
import os
import signal
import sys
import time
from fractions import Fraction

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import check_r_sel_c1 as C1  # noqa: E402

LIMIT_S = 600
CLASSES = {"envelope": ("env_records_N", "envelope (class B)"),
           "classA": ("classA_records_N", "parent class A")}


def write(out, code):
    out["exit_status"] = code
    out["internal_failures"] = C1.FAIL
    with open(os.path.join(HERE, "results", f"r-sel-c2-{out['class_key']}.json"), "w") as fh:
        json.dump(out, fh, indent=1, sort_keys=True, default=str)
        fh.write("\n")
    print(out.get("verdict"), "| exit", code)
    sys.exit(1 if C1.FAIL else code)


def main(key):
    t0 = time.monotonic()
    gen_name, label = CLASSES[key]
    out = {"schema": "r-sel-c2/1", "class_key": key, "class": label, "limit_s": LIMIT_S}
    cm, k7 = C1.load_cm()
    ns = {"Fraction": Fraction, "check": C1.check}
    import ast
    import subprocess
    src = subprocess.run(["git", "-C", HERE, "cat-file", "blob", C1.CM_BLOB], check=True,
                         capture_output=True).stdout.decode()
    for node in ast.parse(src).body:
        if isinstance(node, ast.FunctionDef) and node.name == "lp_max":
            exec(compile(ast.get_source_segment(src, node), f"{C1.CM_BLOB}:lp_max", "exec"), ns)
    out["K7_match"] = k7["match"] and "lp_max" in ns
    if not out["K7_match"]:
        out["verdict"] = "void: imported blob mismatch"
        write(out, 1)
    _, size, recs = cm[gen_name](7, [0, 1], 2)
    res, found, seps, (lab, rep, M, parts) = C1.squares(recs, cm)
    j00, j11, j01, j10 = found[0]
    L = {tuple(w): p for w, p in parts}
    p0 = L[tuple(seps[0]["reads_x0"][0])]
    p1 = L[tuple(seps[0]["reads_x1"][0])]
    T0 = (p0 == p0[j10]).astype(np.int64)
    T1 = (p1 == p1[j01]).astype(np.int64)
    out["test_pair"] = {"T0_procedure": seps[0]["reads_x0"][0], "T1_procedure": seps[0]["reads_x1"][0],
                        "square_atoms_j00_j01_j10_j11": [j00, j01, j10, j11]}
    m = res["J_atoms"]
    asz = np.bincount(lab, minlength=m)
    # P2 list as atom sets (every atom is contained in or disjoint from a record class)
    classes = set()
    for w in sorted(recs):
        for rr in (recs[w], recs[w] // 16):
            rj = rr[rep]
            for v in np.unique(rj):
                classes.add(tuple(np.nonzero(rj == v)[0].tolist()))
    classes = sorted(classes) + [tuple(range(m))]          # last: unconditioned law
    out["P2_list_size"] = len(classes)
    # independent rows of M (over Q): pivot columns of M^T modulo a prime
    _, piv = cm["rref_mod"](np.ascontiguousarray(M.T), C1.PRANK)
    C1.check(len(piv) == 361, "361 independent rows of M")
    E = M[sorted(piv)]
    mu = []
    for cl in classes:
        wsum = int(asz[list(cl)].sum())
        mu.append({j: Fraction(int(asz[j]), wsum) for j in cl})
    K = len(classes)
    labels = [(0, 0), (0, 1), (1, 0), (1, 1)]
    c, A, b = [], [], []
    for (a0, a1) in labels:
        for k in range(K):
            c.append(sum(q * (int(T0[j] == a0) + int(T1[j] == a1)) for j, q in mu[k].items()) / 8)
    for xi in range(4):
        A.append([int(v // K == xi) for v in range(4 * K)])
        b.append(1)
    proj = [[sum(q * int(row[j]) for j, q in mu[k].items()) for k in range(K)] for row in E.tolist()]
    for i in range(len(proj)):
        A.append([(1 if labels[v // K][0] == labels[v // K][1] else -1) * proj[i][v % K]
                  for v in range(4 * K)])
        b.append(0)
    out["LP_size"] = {"rows": len(A), "variables": 4 * K}
    out["setup_s"] = int(time.monotonic() - t0)

    def alarm(*_):
        out["verdict"] = ("Incomplete for native preparations: the exact LP did not complete "
                          "within the ten-minute local limit")
        write(out, 6)
    signal.signal(signal.SIGALRM, alarm)
    signal.alarm(max(1, LIMIT_S - int(time.monotonic() - t0)))
    r = ns["lp_max"](A, b, c)
    signal.alarm(0)
    C1.check(r[0] == "optimal", "LP feasible")
    out["LP_value"] = str(r[2])
    if r[2] == 1:
        out["verdict"] = "POM optimum 1 under P2, certified (value equals the upper bound 1)"
        write(out, 0)
    out["verdict"] = ("Incomplete for native preparations: value below 1 for the fixed test pair "
                      "(lower bound only)")
    write(out, 5)


if __name__ == "__main__":
    main(sys.argv[1])
