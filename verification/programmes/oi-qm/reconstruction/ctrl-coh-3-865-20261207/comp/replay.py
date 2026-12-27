"""CTRL-COH-3 (#865) independent replay (control KB6). Imports nothing from cc3.py.

Usage: python3 replay.py OUTDIR
Writes OUTDIR/replay.json: per case and word, every d value of the primary (d0_R*, d0_seq,
env0_R*, dpt0, d1_R*, d1_seq, dpt1). The file is rewritten after every case. Each case runs under
the plan's CPU-time limit of 10 minutes (plan §8); a case that reaches it is listed under
"undecided". Cases the primary recorded as undecided (OUTDIR/primary.json) are not replayed.
An existing OUTDIR/replay.json is resumed: cases it records as replayed or undecided are kept and
not run again (owner decision, #914 comment 7494279551).

Differences from the primary, by construction: the carrier is a zero-padded segment of the line
(not a ring) whose free cells are derived from the light cone of Lambda; readouts are evaluated
per word from the seed (words enumerated by itertools.product, no shared prefixes); conditioning
events, tests and envelope are evaluated by separate code.
"""
import itertools
import json
import os
import signal
import sys
import time
from fractions import Fraction

import numpy as np

RVALS = [1, 2, 3]
CASE_CPU_SECONDS = 600


class CaseTimeout(Exception):
    pass


def _on_timer(signum, frame):
    raise CaseTimeout()


def all_cases():
    cs = []
    for rule in ("shift", "bpswap"):
        cs += [(rule, 2, (0,), 8, 6, 6, "uniform"), (rule, 2, (0, 1), 6, 6, 4, "uniform"),
               (rule, 3, (0,), 6, 6, 3, "uniform"), (rule, 3, (0, 1), 2, 2, 0, "uniform")]
    for rule in ("lr", "R1", "R2"):
        cs += [(rule, 2, (0,), 6, 6, 4, "uniform"), (rule, 2, (0, 1), 4, 4, 2, "uniform")]
    for rule in ("shift", "bpswap"):
        for w in ("1/3", "2/3"):
            cs += [(rule, 2, (0,), 8, 6, 6, w), (rule, 2, (0, 1), 6, 6, 4, w)]
        cs += [(rule, 3, (0,), 6, 6, 3, "2/3")]
    return cs


class Line:
    """zero-padded line segment [lo, hi); layer 0 = previous, layer 1 = current (second order),
    a single layer otherwise"""

    def __init__(self, rule, q, lam, r):
        self.rule, self.q, self.lam, self.r = rule, q, lam, r
        a, b = min(lam), max(lam)
        if rule == "shift":
            self.nl = 1
            self.lo, self.hi = a, b + r + 1
            self.free = [(0, x) for x in range(a, b + r + 1)]
        elif rule == "bpswap":
            self.nl = 1
            self.lo, self.hi = -2 * r - 4, 2 * r + 6
            fr = []
            for c in lam:
                # contents that reach cell c within r steps: even cells move +2, odd cells -2
                fr += [(0, c - 2 * t) if c % 2 == 0 else (0, c + 2 * t) for t in range(r + 1)]
            self.free = sorted(set(fr))
        else:
            self.nl = 2
            self.lo, self.hi = a - r - 1, b + r + 2
            self.free = [(1, x) for x in range(a - r, b + r + 1)] + \
                        [(0, x) for x in range(a - r + 1, b + r)]
        self.n = self.hi - self.lo

    def idx(self, x):
        return x - self.lo

    def seeds(self, start, stop):
        m = stop - start
        S = np.zeros((self.nl, self.n, m), dtype=np.int16)
        k = np.arange(start, stop, dtype=np.int64)
        for (layer, x) in self.free:
            S[layer, self.idx(x)] = k % self.q
            k = k // self.q
        return S

    def step(self, S):
        T = S.copy()
        if self.rule == "shift":
            T[0, :-1] = S[0, 1:]
            T[0, -1] = 0
            return T
        if self.rule == "bpswap":
            U = S.copy()
            for x in range(self.lo, self.hi - 1):
                if x % 2 == 0:
                    U[0, self.idx(x)], U[0, self.idx(x + 1)] = S[0, self.idx(x + 1)], S[0, self.idx(x)]
            V = U.copy()
            for x in range(self.lo, self.hi - 1):
                if x % 2 != 0:
                    V[0, self.idx(x)], V[0, self.idx(x + 1)] = U[0, self.idx(x + 1)], U[0, self.idx(x)]
            return V
        cur = S[1]
        left = np.zeros_like(cur)
        right = np.zeros_like(cur)
        left[1:] = cur[:-1]
        right[:-1] = cur[1:]
        if self.rule == "lr":
            f = (left + right) % 2
        elif self.rule == "R1":
            f = np.maximum(left, right)
        else:
            f = left * right
        return np.stack([cur, (f + S[0]) % 2]).astype(np.int16)

    def read(self, S):
        out = np.zeros(S.shape[2], dtype=np.int64)
        for j, c in enumerate(self.lam):
            out = out + S[self.nl - 1, self.idx(c)].astype(np.int64) * (self.q ** j)
        return out

    def act(self, S, h):
        T = S.copy()
        for j, c in enumerate(self.lam):
            T[self.nl - 1, self.idx(c)] = np.array(h[j])[S[self.nl - 1, self.idx(c)]]
        return T


def weights_of(line, S, seed):
    if seed == "uniform":
        return np.ones(S.shape[2], dtype=np.int64)
    w = Fraction(seed)
    if line.q == 2:
        site = [1 - w, w]
    else:
        site = [w, (1 - w) / 2, (1 - w) / 2]
    den = np.lcm.reduce([x.denominator for x in site])
    iw = np.array([int(x * den) for x in site], dtype=np.int64)
    out = np.ones(S.shape[2], dtype=np.int64)
    for (layer, x) in line.free:
        out = out * iw[S[layer, line.idx(x)]]
    return out


def perm_group(q, m):
    ps = list(itertools.permutations(range(q)))
    els = list(itertools.product(ps, repeat=m))
    e = tuple(tuple(range(q)) for _ in range(m))
    els.remove(e)
    return [e] + els


def then(G, a, b):
    """element 'apply G[a], then G[b]'"""
    h = tuple(tuple(G[b][j][G[a][j][v]] for v in range(len(G[a][j]))) for j in range(len(G[a])))
    return G.index(h)


def join(G, u, v):
    return tuple(u[:-1]) + (then(G, u[-1], v[0]),) + tuple(v[1:])


def run(line, G, S, word):
    """returns (readout after h_0 phi or None, readout at the end)"""
    first = None
    for i, h in enumerate(word):
        if h:
            S = line.act(S, G[h])
        if i < len(word) - 1:
            S = line.step(S)
            if i == 0:
                first = line.read(S)
    return first, line.read(S)


def event_list(q, m):
    Q = q ** m
    if q == 3 and m == 2:
        parts = [c for k in (1, 2, 3) for c in itertools.combinations(range(3), k)]
        return [sorted({x + 3 * y for x in p0 for y in p1}) for p0 in parts for p1 in parts]
    return [list(c) for k in range(1, Q + 1) for c in itertools.combinations(range(Q), k)]


def best(vals):
    """vals: list of (num, den); exact maximum of num/den, None if empty"""
    if not vals:
        return None
    return max(Fraction(int(n), int(d)) for n, d in vals)


def top_of(nums, dens, mask):
    """(num, den) of the largest ratio over mask, exactly; None if mask is empty"""
    if not mask.any():
        return None
    nn, dd = nums[mask], dens[mask]
    ratio = nn / dd
    pick = np.flatnonzero(ratio >= ratio.max() - 1e-12)
    k = max(pick, key=lambda i: Fraction(int(nn[i]), int(dd[i])))
    return (int(nn[k]), int(dd[k]))


def replay_case(rule, q, lam, r, N0, N1, seed, chunk=1 << 20):
    line = Line(rule, q, lam, r)
    G = perm_group(q, len(lam))
    Q = q ** len(lam)
    nstates = q ** len(line.free)
    words = []
    for k in range(0, r + 1):
        words += [tuple(t) for t in itertools.product(range(len(G)), repeat=k + 1)]
    # joint tables J[u][a0, a1, b], a1 = Q when the word has no native step
    J = {u: np.zeros((Q, Q + 1, Q), dtype=np.int64) for u in words}
    tot = 0
    for s in range(0, nstates, chunk):
        S0 = line.seeds(s, min(nstates, s + chunk))
        wts = weights_of(line, S0, seed)
        tot += int(wts.sum())
        a0 = line.read(S0)
        for u in words:
            a1, b = run(line, G, S0, u)
            if a1 is None:
                a1 = np.full_like(a0, Q)
            key = (a0 * (Q + 1) + a1) * Q + b
            J[u] += np.rint(np.bincount(key, weights=wts.astype(np.float64),
                                        minlength=Q * (Q + 1) * Q)).astype(np.int64).reshape(
                Q, Q + 1, Q)
    E = event_list(q, len(lam))
    rows = {}
    Ind = np.zeros((len(E), Q), dtype=np.int64)
    for i, ev in enumerate(E):
        Ind[i, ev] = 1
    ident = (0,)
    tests = [ident] + [(h, 0) for h in range(len(G))]
    for g in words:
        n = len(g) - 1
        if n > N0:
            continue
        rec = {}
        M = J[g].sum(axis=1)  # (a0, b)
        c0 = {R: [] for R in RVALS}
        cseq = []
        for ev in E:
            row_after = M[ev].sum(axis=0)
            row_before = np.zeros(Q, dtype=np.int64)
            for a in ev:
                row_before[a] += M[a].sum()
            den = int(row_before.sum())
            if den == 0:
                continue
            numer = int(np.maximum(row_after - row_before, 0).sum())
            cseq.append((numer, den))
            for R in RVALS:
                if den * q ** R >= tot:
                    c0[R].append((numer, den))
        for R in RVALS:
            rec[f"d0_R{R}"] = best(c0[R])
        rec["d0_seq"] = best(cseq)
        if seed == "uniform":
            moved = 0
            for k in range(1, Q):
                for S_ in itertools.combinations(range(Q), k):
                    out_ = [a for a in range(Q) if a not in S_]
                    moved = max(moved, int(M[np.ix_(out_, list(S_))].sum()))
            for R in RVALS:
                rec[f"env0_R{R}"] = min(Fraction(1), Fraction(moved * q ** R, tot))
        offdiag = M.copy()
        np.fill_diagonal(offdiag, 0)
        rec["dpt0"] = int(offdiag.sum() > 0)
        if n <= N1:
            c1 = {R: [] for R in RVALS}
            c1s = []
            for w in tests:
                for pre in [None] + [(h0, h1) for h0 in range(len(G)) for h1 in range(len(G))]:
                    if pre is None:
                        A = J[join(G, g, w)].sum(axis=1)
                        B = J[w].sum(axis=1)
                        for ev in E:
                            ra, rb = A[ev].sum(axis=0), B[ev].sum(axis=0)
                            den = int(rb.sum())
                            if den == 0:
                                continue
                            numer = int(np.maximum(ra - rb, 0).sum())
                            c1s.append((numer, den))
                            for R in RVALS:
                                if den * q ** R >= tot:
                                    c1[R].append((numer, den))
                    else:
                        A = J[join(G, join(G, pre, g), w)][:, :Q, :]
                        B = J[join(G, pre, w)][:, :Q, :]
                        rr = np.einsum("ia,jc,acb->ijb", Ind, Ind, A)
                        rs = np.einsum("ia,jc,acb->ijb", Ind, Ind, B)
                        dens = rs.sum(axis=2)
                        nums = np.maximum(rr - rs, 0).sum(axis=2)
                        top = top_of(nums, dens, dens > 0)
                        if top is not None:
                            c1s.append(top)
                        for R in RVALS:
                            top = top_of(nums, dens, dens * q ** R >= tot)
                            if top is not None:
                                c1[R].append(top)
            for R in RVALS:
                rec[f"d1_R{R}"] = best(c1[R])
            rec["d1_seq"] = best(c1s)
            if seed == "uniform":
                if rec["dpt0"]:
                    rec["dpt1"] = 1
                else:
                    d = 0
                    for s in range(0, nstates, chunk):
                        S0 = line.seeds(s, min(nstates, s + chunk))
                        for w in tests:
                            if (run(line, G, S0, join(G, g, w))[1] != run(line, G, S0, w)[1]).any():
                                d = 1
                                break
                        if d:
                            break
                    rec["dpt1"] = d
        rows[".".join(map(str, g))] = {k: (str(v) if isinstance(v, Fraction) else v)
                                       for k, v in rec.items()}
    return rows


def write(out, obj):
    with open(f"{out}/replay.json.tmp", "w") as fh:
        json.dump(obj, fh, indent=0, sort_keys=True)
    os.replace(f"{out}/replay.json.tmp", f"{out}/replay.json")


def main():
    out = sys.argv[1]
    t0 = time.time()
    with open(f"{out}/primary.json") as fh:
        skip = {c["id"] for c in json.load(fh)["cases"] if c.get("status") == "undecided"}
    obj = {"cases": {}, "undecided": {}, "not_replayed": sorted(skip), "complete": False}
    if os.path.exists(f"{out}/replay.json"):
        with open(f"{out}/replay.json") as fh:
            prev = json.load(fh)
        obj["cases"], obj["undecided"] = prev["cases"], prev["undecided"]
        obj["resumed_from"] = sorted(prev["cases"]) + sorted(prev["undecided"])
    signal.signal(signal.SIGPROF, _on_timer)
    for (rule, q, lam, r, N0, N1, seed) in all_cases():
        t = time.time()
        cid = f"{rule}:q={q}:L={''.join(map(str, lam))}:seed={seed}"
        if cid in skip or cid in obj["cases"] or cid in obj["undecided"]:
            continue
        signal.setitimer(signal.ITIMER_PROF, CASE_CPU_SECONDS)
        try:
            obj["cases"][cid] = replay_case(rule, q, lam, r, N0, N1, seed)
            signal.setitimer(signal.ITIMER_PROF, 0)
            print(cid, len(obj["cases"][cid]), round(time.time() - t, 1), "s", flush=True)
        except CaseTimeout:
            signal.setitimer(signal.ITIMER_PROF, 0)
            obj["undecided"][cid] = round(time.time() - t, 1)
            print(cid, "undecided", round(time.time() - t, 1), "s", flush=True)
        obj["seconds"] = round(time.time() - t0, 1)
        write(out, obj)
    obj["complete"] = True
    obj["seconds"] = round(time.time() - t0, 1)
    write(out, obj)
    print("done", obj["seconds"])


if __name__ == "__main__":
    main()
