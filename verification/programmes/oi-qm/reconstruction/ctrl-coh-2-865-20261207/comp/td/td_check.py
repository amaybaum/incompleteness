"""T-D check: builds the words of the controlled flips c_0 += prod_{a in M_k} p_a,
M_k = {-5, -9, ..., -1-4k}, for rules R1 ('or') and R2 ('and'), and verifies them exactly as
ANF maps on rings of N cells; also every buildable set M of size <= 3 with offsets <= 13.
Usage: python3 td_check.py [KMAX]"""
import itertools, json, sys
from anf import Ring
from build2 import TD, family, length, phis, positions
from evaltree import eval_anf, target
kmax = int(sys.argv[1]) if len(sys.argv) > 1 else 8
out = {"family": [], "small_sets": {}}
for rule in ("and", "or"):
    td = TD(rule)
    for k in range(1, kmax + 1):
        M = family(k); n = td.Q(0, M)
        pos = positions(n); span = max(pos) - min(pos)
        res = {}
        for N in sorted({4 * k + 12, span + 6, span + 7}):
            R = Ring(N, rule); R.ph = R.phi(); R.pi = R.phiinv()
            res[N] = eval_anf(n, R) == target(R, 0, M)
        out["family"].append({"rule": rule, "k": k, "length": length(n), "phi_letters": phis(n),
                              "rings": res})
    cnt = bad = 0
    for k in (1, 2, 3):
        for M in itertools.combinations(range(-13, 0, 2), k):
            if td.ok(0, M) is None: continue
            n = td.Q(0, M); pos = positions(n); span = max(pos) - min(pos)
            for N in (span + 6, span + 7):
                R = Ring(N, rule); R.ph = R.phi(); R.pi = R.phiinv()
                cnt += 1; bad += eval_anf(n, R) != target(R, 0, M)
    out["small_sets"][rule] = {"checked": cnt, "failures": bad}
from build3 import TD3, family3
td3 = TD3()
for k in range(1, kmax + 1):
    M = family3(k); n = td3.Q(0, M)
    pos = positions(n); span = max(pos) - min(pos)
    res = {}
    for N in sorted({k + 12, span + 6, span + 7}):
        R = Ring(N, "r3"); R.ph = R.phi(); R.pi = R.phiinv()
        res[N] = eval_anf(n, R) == target(R, 0, M)
    out["family"].append({"rule": "r3", "k": k, "length": length(n), "phi_letters": phis(n),
                          "rings": res})
out["green"] = all(all(v for v in f["rings"].values()) for f in out["family"]) and \
    all(v["failures"] == 0 for v in out["small_sets"].values())
print(json.dumps(out, indent=1, default=str))
