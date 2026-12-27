#!/usr/bin/env python3
"""R-SEL C1: gbit-square search at n=7, Sigma=4 (arm N, rounded rule, q=4, R={0,1}, t_R=2).

Executes C1 of 01-R-SEL-PLAN.md in this directory (frozen at commit 2c3699bc). Question: are
there four distinct atoms a, b, c, d of the record join J with s(a)+s(d) = s(b)+s(c), where s(j)
is the vector of all record-class indicators at j ("square")? Run for the class-B envelope and
for parent class A, the two procedure classes of CM/02's only non-subalgebra layout.

Inputs: the record generators and the join/row functions of CM/check_native_mechanism.py, read
from git blob 14e96f2dceb1a431b4340d780c87249442dd4e89 (commit 982cba20, PR #1755, not on main),
blob hash checked (K7), function sources executed unchanged; the module's top level is not run.

Method (K5): pair sums of atom signatures are bucketed by fingerprints modulo two primes (equal
integer vectors have equal fingerprints, so no square is missed); every candidate is verified in Z
against the full integer row matrix. Lemma D's two separating procedures are found and asserted
for every verified square. numpy int64 arrays only, dtype asserted; no floating point.

Controls first (K6): positive (four-point carrier, Z and X: exactly one square), negative
(six-point carrier {01|23|45}, {12|34|50}: |J|=6, dim V=5, no square), symmetry (reflection
s -> 1-s of the layout: records equal elementwise, same square count). A red control voids C1.

Writes results/r-sel-c1.json (schema "r-sel-c1/1"). Exit status: 0 = controls green, no square
in either class; 4 = controls green, a square found in some class (C2 required by the plan);
2 = a control red, or K7 mismatch (C1 void); 1 = an internal check failed.
"""
import ast
import hashlib
import itertools
import json
import os
import subprocess
import sys
from fractions import Fraction

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
INT = np.int64
FAIL = []
CM_COMMIT = "982cba202"
CM_PATH = ("verification/programmes/oi-qm/reconstruction/"
           "c-menu-and-native-mechanism-914-20261204/check_native_mechanism.py")
CM_BLOB = "14e96f2dceb1a431b4340d780c87249442dd4e89"
IMPORTED = ["ringd", "dist_to", "rnd_native", "stepN", "cone_sites", "init_N",
            "env_records_N", "classA_records_N", "canon", "join_and_rows", "rows_matrix",
            "rref_mod"]
P1, P2 = 2147483629, 2147483587          # fingerprint primes (< 2^31), fixed in advance
PRANK = 33554393                          # prime < 2^25 for the modular rank reproduction


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  INTERNAL CHECK FAILED:", msg)


# ---------------------------------------------------------------------------------------
# K7: load the frozen CM functions from their blob, hash checked, sources unchanged
# ---------------------------------------------------------------------------------------
def load_cm():
    raw = subprocess.run(["git", "-C", HERE, "cat-file", "blob", CM_BLOB],
                         check=True, capture_output=True).stdout
    path_blob = subprocess.run(["git", "-C", HERE, "rev-parse", f"{CM_COMMIT}:{CM_PATH}"],
                               check=True, capture_output=True, text=True).stdout.strip()
    h = hashlib.sha1(b"blob %d\0" % len(raw) + raw).hexdigest()
    src = raw.decode()
    tree = ast.parse(src)
    ns = {"np": np, "INT": INT}
    got = {}
    for node in tree.body:
        if isinstance(node, ast.FunctionDef) and node.name in IMPORTED:
            seg = ast.get_source_segment(src, node)
            got[node.name] = hashlib.sha256(seg.encode()).hexdigest()
            exec(compile(seg, f"{CM_BLOB}:{node.name}", "exec"), ns)
    k7 = {"blob_expected": CM_BLOB, "blob_computed": h, "blob_at_commit": path_blob,
          "commit": CM_COMMIT, "path": CM_PATH,
          "functions_sha256": dict(sorted(got.items())),
          "match": h == CM_BLOB == path_blob and sorted(got) == sorted(IMPORTED)}
    return ns, k7


# ---------------------------------------------------------------------------------------
# Square search (one code path for controls and layouts)
# ---------------------------------------------------------------------------------------
def weights(tag, k, p):
    return [int.from_bytes(hashlib.sha256(f"{tag}:{i}".encode()).digest()[:8], "big") % p
            for i in range(k)]


def squares(recs, cm):
    """Return (|J|, rows, list of verified squares, Lemma D separations) for a record dict."""
    for r in recs.values():
        check(np.asarray(r).dtype.kind == "i", "record dtype integer")
    lab, rep, m, parts = cm["join_and_rows"](recs)
    M = cm["rows_matrix"](parts, m)
    check(M.dtype.kind == "i", "row matrix dtype integer")
    L = np.array([p for _, p in parts], dtype=INT)         # partitions x atoms, class labels
    f = []
    for pr in (P1, P2):
        acc = np.zeros(m, dtype=INT)
        for i, (_, p) in enumerate(parts):
            w = np.array(weights(f"{pr}:{i}", int(p.max()) + 1, pr), dtype=INT)
            acc = (acc + w[p]) % pr
        f.append(acc)
    a_idx, b_idx = np.triu_indices(m, k=1)
    key = ((f[0][a_idx] + f[0][b_idx]) % P1) * P2 + (f[1][a_idx] + f[1][b_idx]) % P2
    check(key.dtype.kind == "i", "fingerprint dtype integer")
    order = np.argsort(key, kind="stable")
    ks = key[order]
    cut = np.nonzero(np.diff(ks))[0] + 1
    groups = [g for g in np.split(order, cut) if len(g) > 1]
    found, candidates = [], 0
    for g in groups:
        for u, v in itertools.combinations(g.tolist(), 2):
            candidates += 1
            a, d, b, c = int(a_idx[u]), int(b_idx[u]), int(a_idx[v]), int(b_idx[v])
            if np.array_equal(M[:, a] + M[:, d], M[:, b] + M[:, c]):     # exact, in Z
                check(len({a, b, c, d}) == 4, "square atoms distinct")
                found.append((a, d, b, c))
    seps = []
    for (j00, j11, j01, j10) in found:
        # Lemma D: one procedure with j00~j10, j01~j11 and j00 !~ j01; one with j00~j01,
        # j10~j11 and j00 !~ j10 (a binary test on classes then reads x1, resp. x0).
        s1 = [k for k in range(L.shape[0]) if L[k, j00] == L[k, j10] and L[k, j01] == L[k, j11]
              and L[k, j00] != L[k, j01]]
        s0 = [k for k in range(L.shape[0]) if L[k, j00] == L[k, j01] and L[k, j10] == L[k, j11]
              and L[k, j00] != L[k, j10]]
        check(bool(s0) and bool(s1), "Lemma D separating procedures exist")
        seps.append({"reads_x0": [[x if isinstance(x, str) else int(x) for x in parts[k][0]] for k in s0[:1]],
                     "reads_x1": [[x if isinstance(x, str) else int(x) for x in parts[k][0]] for k in s1[:1]]})
    return {"J_atoms": m, "partitions": len(parts), "rows": int(M.shape[0]),
            "pairs": int(len(key)), "fingerprint_candidates": candidates,
            "squares": len(found)}, found, seps, (lab, rep, M, parts)


def rank_q(M):
    """Exact rank over Q (Fraction elimination); small matrices only."""
    R = [[Fraction(int(x)) for x in row] for row in M.tolist()]
    r, cols = 0, len(R[0]) if R else 0
    for c in range(cols):
        piv = next((i for i in range(r, len(R)) if R[i][c]), None)
        if piv is None:
            continue
        R[r], R[piv] = R[piv], R[r]
        for i in range(len(R)):
            if i != r and R[i][c]:
                f = R[i][c] / R[r][c]
                R[i] = [x - f * y for x, y in zip(R[i], R[r])]
        r += 1
    return r


def main():
    out = {"schema": "r-sel-c1/1",
           "plan": {"file": "01-R-SEL-PLAN.md", "frozen_commit": "2c3699bc"},
           "layout": {"arm": "N", "rule": "rounded, q=4", "n": 7, "Sigma": 4, "R": [0, 1],
                      "t_R": 2},
           "fingerprint_primes": [P1, P2], "controls": {}, "classes": {}}
    cm, k7 = load_cm()
    out["K7"] = k7
    ctrl = out["controls"]
    red = []

    def control(name, ok, **info):
        ctrl[name] = dict(status="green" if ok else "red", **info)
        print(f"  {name}: {'green' if ok else 'RED'} {info}")
        if not ok:
            red.append(name)

    control("K7 imported blob unchanged", k7["match"], blob=k7["blob_computed"])
    if not k7["match"]:
        return finish(out, red, 2)

    # Positive control: four-point carrier a,b,c,d; Z = ab|cd, X = bc|da.
    pos = {("Z",): np.array([0, 0, 1, 1], dtype=INT), ("X",): np.array([0, 1, 1, 0], dtype=INT)}
    rp, fp, sp, _ = squares(pos, cm)
    control("K6 positive control (four-point carrier: exactly one square)",
            rp["squares"] == 1 and len(sp) == 1, **rp)

    # Negative control: six-point carrier, {01|23|45} and {12|34|50}.
    neg = {("A",): np.array([0, 0, 1, 1, 2, 2], dtype=INT),
           ("B",): np.array([0, 1, 1, 2, 2, 0], dtype=INT)}
    rn, fn, _, (_, _, Mn, _) = squares(neg, cm)
    dimn = rank_q(Mn)
    control("K6 negative control (six-point carrier: |J|=6, dim V=5, no square)",
            rn["J_atoms"] == 6 and dimn == 5 and rn["squares"] == 0, dimV=dimn, **rn)

    # Layouts and symmetry control.
    n, t = 7, 2
    sites = cm["cone_sites"](n, [0, 1], t)
    refl = {s: (1 - s) % n for s in range(n)}
    check(sorted(refl[s] for s in sites) == sorted(sites), "cone sites reflection-invariant")
    idx = np.arange(16 ** len(sites), dtype=INT)
    perm = np.zeros_like(idx)                       # perm[x] = index of the reflected config
    for j, s in enumerate(sites):
        perm += ((idx >> (4 * j)) & 15) << (4 * sites.index(refl[s]))
    gens = {"envelope (class B)": cm["env_records_N"], "parent class A": cm["classA_records_N"]}
    sym_ok = True
    results = {}
    for name, gen in gens.items():
        _, size, recs = gen(n, [0, 1], t)
        _, _, recsR = gen(n, [1, 0], t)             # R listed reflected: site 0 <-> site 1
        eq = sorted(recs) == sorted(recsR) and all(
            np.array_equal(recsR[w][perm], recs[w]) for w in recs)
        res, found, seps, (lab, rep, M, parts) = squares(recs, cm)
        resR, _, _, _ = squares({w: recsR[w][perm] for w in recsR}, cm)
        B, piv = cm["rref_mod"](M, PRANK)
        res.update(X_size=int(size), procedures=len(recs), dimV_mod_p_rank=len(piv),
                   reflected_squares=resR["squares"], reflection_records_equal=bool(eq))
        sym_ok &= eq and resR["squares"] == res["squares"]
        results[name] = (res, found, seps, lab, rep, recs)
    control("K6 symmetry (reflection s -> 1-s: records equal, same square count)", sym_ok,
            **{k: [v[0]["squares"], v[0]["reflected_squares"]] for k, v in results.items()})
    for name, (res, found, seps, lab, rep, recs) in results.items():
        check(res["J_atoms"] == 1024, f"{name}: |J| reproduces CM/02 (1024)")
        check(res["dimV_mod_p_rank"] == 361, f"{name}: modular rank equals CM/02 dim V (361)")
        if found:
            j00, j11, j01, j10 = found[0]
            xs = [int(np.nonzero(lab == j)[0][0]) for j in (j00, j01, j10, j11)]
            res["certificate"] = {"atoms_j00_j01_j10_j11": [j00, j01, j10, j11],
                                  "X_representatives": xs, "lemma_D": seps[0]}
        out["classes"][name] = res
    if red:
        return finish(out, red, 2)
    any_sq = any(r["squares"] for r in out["classes"].values())
    out["verdict"] = ("square found: R-B certificate under point-mass preparations; C2 required"
                      if any_sq else "no square in either class: this witness is excluded only")
    return finish(out, red, 4 if any_sq else 0)


def finish(out, red, code):
    if FAIL:
        code = 1
    out["internal_failures"] = FAIL
    out["red_controls"] = red
    out["exit_status"] = code
    if red:
        out["verdict"] = "void: red control (" + ", ".join(red) + ")"
    os.makedirs(os.path.join(HERE, "results"), exist_ok=True)
    with open(os.path.join(HERE, "results", "r-sel-c1.json"), "w") as fh:
        json.dump(out, fh, indent=1, sort_keys=True, default=int)
        fh.write("\n")
    print("VERDICT:", out.get("verdict"), "| exit", code)
    return code


if __name__ == "__main__":
    sys.exit(main())
