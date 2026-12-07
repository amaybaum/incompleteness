"""CTRL-COH-3 (#865) primary computation (plan §4, controls KB1-KB3).

Usage: python3 cc3.py OUTDIR
Writes OUTDIR/primary.json, rewritten after every case. Each case runs under a CPU-time limit of
CASE_CPU_SECONDS (plan §8: 10 minutes per case; owner decision, #914 comment 7491298943, option
(a)); a case that reaches it is recorded with status "undecided" and the stage it reached.

Exact values on finite light-cone segments. A case is (rule, q, Lambda, seed). The carrier is a
ring of W cells chosen so that every readout at Lambda within r_max native steps depends on a
set of cells that the ring identifies bijectively with cells of the line; cells that no such
readout depends on are fixed to 0 ("free" cells are enumerated). Probabilities are integer
counts (uniform seed) or integer weights (Bernoulli seeds), so every value is an exact fraction.

Words: canonical tuples (h_0, ..., h_k) of interventions, time-ordered: h_0, phi, h_1, ..., phi,
h_k; k is the phi-count. For every word u with phi-count <= r_max the table H[u][a0, a1, b]
holds the weight of seed states with readout a0 at time 0, readout a1 after h_0 phi (a1 = Q when
k = 0) and readout b after u.

Enumerated subclass (lower bounds on d):
  C0: preparations condition the time-0 readout on an event E0 (any nonempty subset of the
      Lambda outcomes; product subsets when q = 3 and |Lambda| = 2); tests are events on Lambda
      at the empty word (the finite test set T0). Realized words with phi-count <= N0.
  C1: preparations: either C0's, or h0, phi, condition on E0 (time 0) and E1 (time 1), then h1;
      tests: events on Lambda after w in {empty} or {h', phi}. Realized words with phi-count
      <= N1 (N1 + 2 <= r_max).
P_R: selection probability >= q^-R (H-SEL). P^seq: any positive selection probability (each
time's readout is a sequence of one-cell readouts, so the enumerated subclass does not depend on
R). d_pt: point masses on the enumerated states, the same tests. env0_R: exact supremum over the
envelope P_R^box at T0, min(1, q^R * max_S pi(g^-1 T_S minus T_S)), an upper bound on d_{R,T0}
by B0.
"""
import itertools
import json
import os
import signal
import sys
import time
from fractions import Fraction as Fr

import numpy as np

RS = (1, 2, 3)
CASE_CPU_SECONDS = 600


class CaseTimeout(Exception):
    pass


def _on_timer(signum, frame):
    raise CaseTimeout()


# ---------------------------------------------------------------- cases

def cases():
    out = []
    for rule in ("shift", "bpswap"):
        out.append(dict(rule=rule, q=2, lam=(0,), r=8, N0=6, N1=6, seed="uniform"))
        out.append(dict(rule=rule, q=2, lam=(0, 1), r=6, N0=6, N1=4, seed="uniform"))
        out.append(dict(rule=rule, q=3, lam=(0,), r=6, N0=6, N1=3, seed="uniform"))
        out.append(dict(rule=rule, q=3, lam=(0, 1), r=2, N0=2, N1=0, seed="uniform"))
    for rule in ("lr", "R1", "R2"):
        out.append(dict(rule=rule, q=2, lam=(0,), r=6, N0=6, N1=4, seed="uniform"))
        out.append(dict(rule=rule, q=2, lam=(0, 1), r=4, N0=4, N1=2, seed="uniform"))
    # seed challenge (plan §1): rules that preserve the Bernoulli seed
    for rule in ("shift", "bpswap"):
        for w in ("1/3", "2/3"):
            out.append(dict(rule=rule, q=2, lam=(0,), r=8, N0=6, N1=6, seed=w))
            out.append(dict(rule=rule, q=2, lam=(0, 1), r=6, N0=6, N1=4, seed=w))
        out.append(dict(rule=rule, q=3, lam=(0,), r=6, N0=6, N1=3, seed="2/3"))
    return out


def case_id(c):
    return f"{c['rule']}:q={c['q']}:L={''.join(map(str, c['lam']))}:seed={c['seed']}"


def site_weights(q, seed):
    """Integer weights of one site, P(0)..P(q-1) up to a common factor."""
    if seed == "uniform":
        return [1] * q
    w = Fr(seed)
    p = [1 - w, w] if q == 2 else [w, (1 - w) / 2, (1 - w) / 2]
    den = 1
    for x in p:
        den = den * x.denominator // np.gcd(den, x.denominator)
    return [int(x * den) for x in p]


# ---------------------------------------------------------------- geometry

class Geometry:
    def __init__(self, c):
        self.rule, self.q, self.lam, self.r = c["rule"], c["q"], c["lam"], c["r"]
        r, lam = self.r, self.lam
        if self.rule == "shift":
            self.layers, self.W = 1, r + max(lam) + 1
            self.free = [(0, i) for i in range(self.W)]
        elif self.rule == "bpswap":
            self.layers, self.W = 1, 2 * r + 2
            if lam == (0,):
                self.free = [(0, i) for i in range(0, self.W, 2)]
            else:
                self.free = [(0, i) for i in range(self.W)]
            # one step: even-pair swap then odd-pair swap; new[j] = old[src[j]]
            W = self.W
            se = [j ^ 1 for j in range(W)]
            so = [0] * W
            for j in range(W):
                so[j] = (j + 1) % W if j % 2 == 1 else (j - 1) % W
            self.src = np.array([se[so[j]] for j in range(W)])
        else:
            self.layers, self.W = 2, 2 * r + len(lam)
            W = self.W
            drop = {(max(lam) + r) % W, (max(lam) + r + 1) % W}
            self.free = [(1, i) for i in range(W)] + [(0, i) for i in range(W) if i not in drop]
        self.nfree = len(self.free)

    def step(self, S):
        if self.rule == "shift":
            return np.roll(S, -1, axis=1)
        if self.rule == "bpswap":
            return S[:, self.src, :]
        prev, cur = S[0], S[1]
        lft, rgt = np.roll(cur, 1, axis=0), np.roll(cur, -1, axis=0)
        if self.rule == "lr":
            f = lft ^ rgt
        elif self.rule == "R1":
            f = lft | rgt
        else:
            f = lft & rgt
        return np.stack([cur, f ^ prev])

    def readout(self, S):
        lay = self.layers - 1
        code = np.zeros(S.shape[2], dtype=np.int64)
        for j, cell in enumerate(self.lam):
            code += S[lay, cell, :].astype(np.int64) * self.q ** j
        return code

    def intervene(self, S, h):
        """h: tuple of permutations (one per Lambda cell) of range(q)."""
        lay = self.layers - 1
        S = S.copy()
        for j, cell in enumerate(self.lam):
            S[lay, cell, :] = np.asarray(h[j], dtype=np.uint8)[S[lay, cell, :]]
        return S


def group(q, nl):
    perms = list(itertools.permutations(range(q)))
    G = list(itertools.product(perms, repeat=nl))
    G.sort(key=lambda h: h != tuple(tuple(range(q)) for _ in range(nl)))  # identity first
    idx = {h: i for i, h in enumerate(G)}
    # gm[a][b] = index of "apply a, then b"
    gm = [[idx[tuple(tuple(b[j][a[j][v]] for v in range(q)) for j in range(nl))] for b in G]
          for a in G]
    return G, gm


def comp(u, v, gm):
    """time order: u then v"""
    return u[:-1] + (gm[u[-1]][v[0]],) + v[1:]


def seed_states(geo, lo, hi):
    """states with free-cell digits of indices lo..hi-1; shape (layers, W, n)"""
    n = hi - lo
    S = np.zeros((geo.layers, geo.W, n), dtype=np.uint8)
    idx = np.arange(lo, hi, dtype=np.int64)
    for (lay, cell) in geo.free:
        S[lay, cell, :] = idx % geo.q
        idx //= geo.q
    return S


def state_weights(geo, S, sw):
    w = np.ones(S.shape[2], dtype=np.int64)
    swa = np.asarray(sw, dtype=np.int64)
    for (lay, cell) in geo.free:
        w *= swa[S[lay, cell, :]]
    return w


# ---------------------------------------------------------------- tables

def build_tables(geo, G, sw, chunk=1 << 20):
    Q = geo.q ** len(geo.lam)
    total_states = geo.q ** geo.nfree
    H = {}
    total_weight = 0
    nG = len(G)

    def acc(word, a0, a1, b, w):
        key = (a0 * (Q + 1) + a1) * Q + b
        cnt = np.bincount(key, weights=w, minlength=Q * (Q + 1) * Q)
        cnt = np.rint(cnt).astype(np.int64) if w is not None else cnt.astype(np.int64)
        H[word] = H.get(word, 0) + cnt

    for lo in range(0, total_states, chunk):
        hi = min(total_states, lo + chunk)
        S0 = seed_states(geo, lo, hi)
        w = None if all(x == 1 for x in sw) else state_weights(geo, S0, sw).astype(np.float64)
        total_weight += (hi - lo) if w is None else int(round(w.sum()))
        a0 = geo.readout(S0)
        none = np.full_like(a0, Q)

        def dfs(S, word, k, a1):
            # S: state after h_0 phi ... phi (k phi's), last intervention pending
            for hi_ in range(nG):
                Sh = S if hi_ == 0 else geo.intervene(S, G[hi_])
                wd = word + (hi_,)
                acc(wd, a0, a1 if k > 0 else none, geo.readout(Sh), w)
                if k < geo.r:
                    Sn = geo.step(Sh)
                    dfs(Sn, wd, k + 1, geo.readout(Sn) if k == 0 else a1)
        dfs(S0, (), 0, None)
    return {u: v.reshape(Q, Q + 1, Q) for u, v in H.items()}, total_weight


# ---------------------------------------------------------------- evaluation

def subsets(q, nl):
    Q = q ** nl
    if q == 3 and nl == 2:
        singles = [s for k in range(1, 4) for s in itertools.combinations(range(3), k)]
        out = []
        for s0 in singles:
            for s1 in singles:
                out.append(sorted(a + 3 * b for a in s0 for b in s1))
        return out
    return [list(s) for k in range(1, Q + 1) for s in itertools.combinations(range(Q), k)]


def exact_max(num, den, mask):
    """max of num/den over mask, exact; None if mask empty"""
    if not mask.any():
        return None
    v = np.where(mask, num / np.where(den > 0, den, 1), -1.0)
    m = v.max()
    cand = np.argwhere(v >= m - 1e-12)
    return max(Fr(int(num[tuple(i)]), int(den[tuple(i)])) for i in cand)


def fmax(*xs):
    xs = [x for x in xs if x is not None]
    return max(xs) if xs else None


def evaluate(c, geo, G, gm, H, total):
    q = geo.q
    Q = q ** len(geo.lam)
    subs = subsets(q, len(geo.lam))
    I = np.zeros((len(subs), Q), dtype=np.int64)
    for i, s in enumerate(subs):
        I[i, s] = 1
    MS = np.array([[1 if (m >> b) & 1 else 0 for b in range(Q)] for m in range(1, 2 ** Q - 1)],
                  dtype=np.int64)
    nG = len(G)
    ident = (0,)
    tests1 = [ident] + [(h, 0) for h in range(nG)]
    rows = []
    prep_marginals = {R: set() for R in RS}
    induced = {R: [0, 0] for R in RS}
    words = sorted((u for u in H if len(u) - 1 <= c["N0"]), key=lambda u: (len(u), u))
    for g in words:
        n = len(g) - 1
        row = {"word": ".".join(map(str, g)), "n": n}
        # ---- C0
        Hg = H[g][:, :, :].sum(axis=1)            # (a0, b)
        A = I @ Hg                                # (E0, b) after g
        A0 = I @ np.diag(Hg.sum(axis=1))          # (E0, b) identity: b = a0
        T = A.sum(axis=1)
        num = np.clip(A - A0, 0, None).sum(axis=1)
        for R in RS:
            row[f"d0_R{R}"] = exact_max(num, T, T * q ** R >= total)
        row["d0_seq"] = exact_max(num, T, T > 0)
        # envelope at T0 (uniform seed only: B0 is a statement about the uniform seed)
        if c["seed"] == "uniform":
            cut = (((1 - MS) @ Hg) * MS).sum(axis=1)
            best = int(cut.max())
            for R in RS:
                row[f"env0_R{R}"] = min(Fr(1), Fr(best * q ** R, total))
        # point masses at T0
        row["dpt0"] = int(any(Hg[a, b] > 0 for a in range(Q) for b in range(Q) if a != b))
        # ---- C1
        if n <= c["N1"]:
            dR = {R: None for R in RS}
            dseq = None
            for w in tests1:
                u, u0 = comp(g, w, gm), w
                # m_p = 0
                Hu = H[u].sum(axis=1)
                Hu0 = H[u0].sum(axis=1)
                A, A0 = I @ Hu, I @ Hu0
                T = A.sum(axis=1)
                assert (T == A0.sum(axis=1)).all()
                num = np.clip(A - A0, 0, None).sum(axis=1)
                for R in RS:
                    dR[R] = fmax(dR[R], exact_max(num, T, T * q ** R >= total))
                dseq = fmax(dseq, exact_max(num, T, T > 0))
                # m_p = 1
                for h0 in range(nG):
                    for h1 in range(nG):
                        v = (h0, h1)
                        uu, uu0 = comp(comp(v, g, gm), w, gm), comp(v, w, gm)
                        Hu = H[uu][:, :Q, :]
                        Hu0 = H[uu0][:, :Q, :]
                        A = np.einsum("ia,jb,abc->ijc", I, I, Hu)
                        A0 = np.einsum("ia,jb,abc->ijc", I, I, Hu0)
                        T = A.sum(axis=2)
                        assert (T == A0.sum(axis=2)).all()
                        num = np.clip(A - A0, 0, None).sum(axis=2)
                        for R in RS:
                            dR[R] = fmax(dR[R], exact_max(num, T, T * q ** R >= total))
                        dseq = fmax(dseq, exact_max(num, T, T > 0))
            for R in RS:
                row[f"d1_R{R}"] = dR[R]
            row["d1_seq"] = dseq
        rows.append(row)
    return rows


def pm_differs(geo, G, gm, rows, N1, tests1, chunk=1 << 20):
    """d_pt over the C1 tests. A word with dpt0 = 1 has dpt1 = 1. For the others, simulate:
    1 if some enumerated state gives different readouts under w g and w."""
    out = {}
    total = geo.q ** geo.nfree

    def run(S, word):
        for i, h in enumerate(word):
            if h != 0:
                S = geo.intervene(S, G[h])
            if i < len(word) - 1:
                S = geo.step(S)
        return geo.readout(S)
    for r in rows:
        g = tuple(int(x) for x in r["word"].split("."))
        if len(g) - 1 > N1:
            continue
        if r["dpt0"]:
            out[g] = 1
            continue
        d = 0
        for lo in range(0, total, chunk):
            S0 = seed_states(geo, lo, min(total, lo + chunk))
            for w in tests1:
                if (run(S0, comp(g, w, gm)) != run(S0, w)).any():
                    d = 1
                    break
            if d:
                break
        out[g] = d
    return out


# ---------------------------------------------------------------- planted maps (KB1, KB2)

def planted(k_max=6):
    """g_k on the shift observer, q = 2, Lambda = {0}: flip current cell 0 when current cells
    1..k are 0. Evaluated over the C1 preparations and tests (no H table: direct
    simulation)."""
    c = dict(rule="shift", q=2, lam=(0,), r=8)
    geo = Geometry(c)
    G, gm = group(2, 1)
    total = 2 ** geo.nfree
    S0 = seed_states(geo, 0, total)
    res = []
    for k in range(1, k_max + 1):
        def gk(S):
            S = S.copy()
            z = np.all(S[0, 1:k + 1, :] == 0, axis=0)
            S[0, 0, z] ^= 1
            return S
        dR = {R: Fr(0) for R in RS}
        dpt = 0
        for h0 in range(2):
            for h1 in range(2):
                for mp in (0, 1):
                    if mp == 0:
                        if h0 or h1:
                            continue
                        Sp = S0
                        a1 = np.zeros(total, dtype=np.int64)
                    else:
                        Sp = geo.step(geo.intervene(S0, G[h0]) if h0 else S0)
                        a1 = geo.readout(Sp)
                        if h1:
                            Sp = geo.intervene(Sp, G[h1])
                    a0 = geo.readout(S0)
                    for w in ("e", 0, 1):
                        def test(S):
                            if w == "e":
                                return geo.readout(S)
                            S2 = geo.intervene(S, G[w]) if w else S
                            return geo.readout(geo.step(S2))
                        b1, b0 = test(gk(Sp)), test(Sp)
                        if (b1 != b0).any():
                            dpt = 1
                        for E0 in ([0], [1], [0, 1]):
                            for E1 in (([0], [1], [0, 1]) if mp else ([0, 1],)):
                                sel = np.isin(a0, E0) & np.isin(a1, E1)
                                T = int(sel.sum())
                                if T == 0:
                                    continue
                                diff = abs(int((b1[sel] == 1).sum()) - int((b0[sel] == 1).sum()))
                                for R in RS:
                                    if T * 2 ** R >= total:
                                        dR[R] = max(dR[R], Fr(diff, T))
        res.append({"k": k, **{f"d_R{R}": str(dR[R]) for R in RS}, "dpt": dpt,
                    "bound_ok": all(dR[R] > 0 and dR[R] <= Fr(2) ** (R - k) for R in RS)})
    return res


# ---------------------------------------------------------------- KB3 membership checker

def membership_ok(selected_count, total_states, R, q):
    """maximal point mass of the prepared law (selected states uniform, pushed forward by a
    bijection) is 1 / selected_count; member iff <= q^(R - N) = q^R / total_states"""
    return Fr(1, selected_count) <= Fr(q ** R, total_states)


def kb3(H_by_case):
    """every enumerated P_R preparation (C0 and C1 selection events) has maximal point mass
    <= q^(R-N); a planted point-mass law (one selected state) is rejected"""
    checked = 0
    bad = 0
    for cid, (geo, H, total) in H_by_case.items():
        if geo.seed != "uniform":
            continue
        q = geo.q
        Q = q ** len(geo.lam)
        subs = subsets(q, len(geo.lam))
        I = np.zeros((len(subs), Q), dtype=np.int64)
        for i, s in enumerate(subs):
            I[i, s] = 1
        for u in [x for x in H if len(x) == 2][: len(H)]:
            T = np.einsum("ia,jb,ab->ij", I, I, H[u][:, :Q, :].sum(axis=2))
            for R in RS:
                for t in T[T * q ** R >= total]:
                    checked += 1
                    bad += not membership_ok(int(t), total, R, q)
        T0 = I @ H[(0,)].sum(axis=(1, 2))
        for R in RS:
            for t in T0[T0 * q ** R >= total]:
                checked += 1
                bad += not membership_ok(int(t), total, R, q)
    planted_rejected = not membership_ok(1, 2 ** 9, 3, 2)
    return {"checked": checked, "violations": bad, "planted_point_mass_rejected": planted_rejected}


# ---------------------------------------------------------------- K_T0 and induced maps (B1)

def k_t0(c, geo, H, total):
    """Lambda-marginals of the C0 and C1 (m_p = 1) P_R preparations: all inside the box
    {nu <= q^(R - |Lambda|)}, and the box vertices (uniform laws on sets of size
    max(1, q^(|Lambda| - R))) all reached."""
    q = geo.q
    Q = q ** len(geo.lam)
    subs = subsets(q, len(geo.lam))
    out = {}
    for R in RS:
        margs = set()
        for u, Hu in H.items():
            if len(u) == 1:
                for s in subs:
                    cnt = Hu[s, :, :].sum()
                    if cnt * q ** R >= total:
                        nu = Hu[s, Q, :].sum(axis=0)
                        margs.add(tuple(Fr(int(x), int(cnt)) for x in nu))
            elif len(u) == 2:
                for s0 in subs:
                    for s1 in subs:
                        blk = Hu[np.ix_(s0, s1, range(Q))]
                        cnt = blk.sum()
                        if cnt > 0 and cnt * q ** R >= total:
                            nu = blk.sum(axis=(0, 1))
                            margs.add(tuple(Fr(int(x), int(cnt)) for x in nu))
        cap = Fr(q ** R, Q)
        inside = all(max(m) <= cap for m in margs)
        size = max(1, Q // q ** R) if q ** R <= Q else 1
        verts = set()
        for s in itertools.combinations(range(Q), size):
            verts.add(tuple(Fr(1, size) if b in s else Fr(0) for b in range(Q)))
        out[R] = {"marginals": len(margs), "inside_box": inside,
                  "vertices_expected": len(verts), "vertices_found": len(verts & margs)}
    return out


# ---------------------------------------------------------------- D1 specification for KB4

PR_SPEC = {"carrier": "F_q^Z, q in {2, 3}", "seed": "uniform product law",
           "update": "named reversible cellular automata: shift, block-pair swap, second-order "
                     "rules F = l + r, l or r, l and r",
           "interventions": "one-cell symbol permutations at the cells of Lambda",
           "preparations": {"class": "P_R", "budget": 2, "operations":
                            ["pushforward by available words", "conditioning on a record "
                             "outcome in Lambda", "finite mixtures", "weak closure"]},
           "tests": "cylinder events on Lambda read after an available word"}


# ---------------------------------------------------------------- main

def write_result(out, result):
    tmp = f"{out}/primary.json.tmp"
    with open(tmp, "w") as fh:
        json.dump(result, fh, indent=0, sort_keys=True)
    os.replace(tmp, f"{out}/primary.json")


def main():
    out = sys.argv[1]
    t0 = time.time()
    result = {"cases": [], "plan": "CTRL-COH-3 #865", "case_cpu_seconds": CASE_CPU_SECONDS,
              "complete": False}
    H_by_case = {}
    signal.signal(signal.SIGPROF, _on_timer)
    for c in cases():
        tc = time.time()
        cpu0 = time.process_time()
        stage = "setup"
        signal.setitimer(signal.ITIMER_PROF, CASE_CPU_SECONDS)
        try:
            geo = Geometry(c)
            geo.seed = c["seed"]
            G, gm = group(c["q"], len(c["lam"]))
            sw = site_weights(c["q"], c["seed"])
            stage = "build_tables"
            H, total = build_tables(geo, G, sw)
            stage = "evaluate"
            rows = evaluate(c, geo, G, gm, H, total)
            tests1 = [(0,)] + [(h, 0) for h in range(len(G))]
            stage = "pm_differs"
            pm = pm_differs(geo, G, gm, rows, c["N1"], tests1) if c["seed"] == "uniform" else {}
            for r in rows:
                g = tuple(int(x) for x in r["word"].split("."))
                if g in pm:
                    r["dpt1"] = pm[g]
            stage = "k_t0"
            kt = k_t0(c, geo, H, total) if c["seed"] == "uniform" else None
            signal.setitimer(signal.ITIMER_PROF, 0)
        except CaseTimeout:
            signal.setitimer(signal.ITIMER_PROF, 0)
            H = None
            result["cases"].append({"id": case_id(c), **{k: (list(v) if isinstance(v, tuple)
                                                             else v) for k, v in c.items()},
                                    "status": "undecided", "stage": stage,
                                    "cpu_seconds": round(time.process_time() - cpu0, 1),
                                    "seconds": round(time.time() - tc, 1)})
            write_result(out, result)
            print(case_id(c), "undecided at", stage, round(time.time() - tc, 1), "s", flush=True)
            continue
        if c["seed"] == "uniform":
            H_by_case[case_id(c)] = (geo, H, total)
        ser = [{k: (str(v) if isinstance(v, Fr) else v) for k, v in r.items()} for r in rows]
        result["cases"].append({"id": case_id(c), **{k: (list(v) if isinstance(v, tuple) else v)
                                                      for k, v in c.items()},
                                "status": "decided",
                                "W": geo.W, "free_cells": geo.nfree, "states": total
                                if c["seed"] == "uniform" else geo.q ** geo.nfree,
                                "total_weight": total, "group_order": len(G),
                                "rows": ser, "K_T0": kt,
                                "cpu_seconds": round(time.process_time() - cpu0, 1),
                                "seconds": round(time.time() - tc, 1)})
        write_result(out, result)
        print(case_id(c), len(rows), "words", round(time.time() - tc, 1), "s", flush=True)
    result["KB1_planted"] = planted()
    result["KB3"] = kb3(H_by_case)
    result["PR_SPEC"] = PR_SPEC
    result["seconds"] = round(time.time() - t0, 1)
    result["complete"] = True
    write_result(out, result)
    print("done", result["seconds"], "s")


if __name__ == "__main__":
    main()
