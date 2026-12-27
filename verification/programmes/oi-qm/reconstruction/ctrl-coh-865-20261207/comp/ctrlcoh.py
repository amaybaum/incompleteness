"""CTRL-COH (#865) computation: plan §3.1 (fixed-K enumeration), §3.2 (refining windows),
controls D1-D5 (§4). Primary implementation; comp/replay.py is the independent replay (C5).

Usage:  nice -n 10 python3 ctrlcoh.py OUTDIR
Writes OUTDIR/primary.json (summary) and OUTDIR/primary-s32.tsv, OUTDIR/primary-s31.tsv
(per-case tables, exact rationals as strings).
Verdict-bearing quantities are exact: integer counts and fractions.Fraction. Floating point is
used only to pre-screen the composition-defect maximum, whose candidates are then evaluated exactly.
"""
import hashlib
import itertools
import json
import sys
import time
from fractions import Fraction as Fr

import numpy as np

import exact

MAXLEN = 6  # word length bound (§3.1, §3.2)
PRIORS = {  # §3.1 Bernoulli weights; q=2: P(1)=w; q=3: P(0)=w, P(1)=P(2)=(1-w)/2
    "1/2": Fr(1, 2), "1/3": Fr(1, 3), "2/3": Fr(2, 3)}


# ---------------------------------------------------------------- rules (fixed in advance)

def rules():
    """The rule set: a list of spec dicts. q=2: all block permutations and all second-order
    rules. q=3: the fixed subsets recorded in RESULT.md (the full classes exceed the limits)."""
    out = []
    for q in (2, 3):
        if q == 2:
            bps = [tuple(p) for p in itertools.permutations(range(4))]
        else:
            seen = set()
            bps = []
            for a, b, c, d in itertools.product(range(3), repeat=4):
                if (a * d - b * c) % 3 == 0:
                    continue
                p = tuple(((a * x + b * y) % 3) * 3 + (c * x + d * y) % 3
                          for x in range(3) for y in range(3))
                if p not in seen:
                    seen.add(p); bps.append(p)
            for g in itertools.product(range(3), repeat=3):
                # (x, y) -> (y, x + g(y))
                p = tuple(y * 3 + (x + g[y]) % 3 for x in range(3) for y in range(3))
                if p not in seen:
                    seen.add(p); bps.append(p)
        for p in bps:
            out.append({"form": "bp", "q": q, "perm": list(p)})
        if q == 2:
            sos = [tuple(f) for f in itertools.product(range(2), repeat=8)]
        else:
            seen = set()
            sos = []
            for al, be, ga in itertools.product(range(3), repeat=3):
                f = tuple((al * l + be * c + ga * r) % 3
                          for l in range(3) for c in range(3) for r in range(3))
                if f not in seen:
                    seen.add(f); sos.append(f)
            for g in itertools.product(range(3), repeat=3):
                f = tuple((l + r + g[c]) % 3 for l in range(3) for c in range(3) for r in range(3))
                if f not in seen:
                    seen.add(f); sos.append(f)
        for f in sos:
            out.append({"form": "so", "q": q, "f": list(f)})
    for i, r in enumerate(out):
        r["id"] = f"{r['form']}{r['q']}-{i}"
    return out


def rule_name(r):
    if r["form"] == "bp" and r["perm"] == [y * r["q"] + x for x in range(r["q"]) for y in range(r["q"])]:
        return "BP-swap"
    return ""


# ---------------------------------------------------------------- state spaces and dynamics

class Space:
    """Configurations of a ring (wrap=True, positions 0..L-1) or a line segment
    (wrap=False, absolute positions lo..lo+L-1). Block-permutation rules carry one layer;
    second-order rules carry (previous, current) layers. Digits little-endian."""

    def __init__(self, rule, L, wrap=True, lo=0):
        self.rule, self.q, self.L, self.wrap, self.lo = rule, rule["q"], L, wrap, lo
        self.layers = 1 if rule["form"] == "bp" else 2
        self.ncell = self.layers * L
        self.N = self.q ** self.ncell
        if self.N > 70000:
            raise ValueError("state space exceeds the fixed limit")
        idx = np.arange(self.N, dtype=np.int64)
        self.D = ((idx[:, None] // (self.q ** np.arange(self.ncell, dtype=np.int64))) % self.q).astype(np.int64)
        self.pw = self.q ** np.arange(self.ncell, dtype=np.int64)

    def cur(self, pos):
        """Column of the current-layer cell at absolute position pos."""
        i = pos - self.lo
        if self.wrap:
            i %= self.L
        assert 0 <= i < self.L
        return (self.layers - 1) * self.L + i

    def encode(self, D):
        return (D * self.pw).sum(1)

    def step(self, D):
        q, L = self.q, self.L
        D = D.copy()
        if self.rule["form"] == "bp":
            perm = np.array(self.rule["perm"], dtype=np.int64)
            for par in (0, 1):
                for a in range(L):
                    pa = self.lo + a
                    if pa % 2 != par:
                        continue
                    b = a + 1
                    if b >= L:
                        if not self.wrap:
                            continue
                        b -= L
                    if self.wrap and L == 1:
                        continue
                    k = perm[D[:, a] * q + D[:, b]]
                    D[:, a], D[:, b] = k // q, k % q
            return D
        f = np.array(self.rule["f"], dtype=np.int64)
        prev, cur = D[:, :L], D[:, L:]
        if self.wrap:
            left, right = np.roll(cur, 1, axis=1), np.roll(cur, -1, axis=1)
        else:
            z = np.zeros((D.shape[0], 1), dtype=np.int64)
            left = np.concatenate([z, cur[:, :-1]], axis=1)
            right = np.concatenate([cur[:, 1:], z], axis=1)
        new = (f[left * q * q + cur * q + right] - prev) % q
        return np.concatenate([cur, new], axis=1)

    def phi(self):
        return self.encode(self.step(self.D))

    def iota(self):
        D = self.D.copy()
        c = self.cur(0)
        D[:, c] = (D[:, c] + 1) % self.q
        return self.encode(D)

    def affine(self, perm):
        """Is the permutation affine over F_q on the state space (q prime)?"""
        q = self.q
        zero = perm[0]
        Dz = self.D[zero]
        img = [self.D[perm[self.pw[i]]] for i in range(self.ncell)]
        lin = np.stack([(v - Dz) % q for v in img])  # ncell x ncell
        pred = (self.D @ lin + Dz) % q
        return bool((pred == self.D[perm]).all())


def word_perms(gens, maxlen=MAXLEN, admit=None):
    """All words over the generator dict up to maxlen, as permutations of the state space.
    A word is applied left to right. Returns list of (word, perm)."""
    out = [("", None)]
    frontier = [("", None)]
    for _ in range(maxlen):
        nf = []
        for w, p in frontier:
            for g, gp in gens.items():
                w2 = w + g
                if admit is not None and not admit(w2):
                    continue
                p2 = gp.copy() if p is None else gp[p]
                nf.append((w2, p2))
        out += nf
        frontier = nf
    return out


# ---------------------------------------------------------------- §3.2 coarse operations

def coarse_labels(sp, cg, L0, m):
    q = sp.q
    cols = [sp.cur(j) for j in range(sp.L)]
    C = sp.D[:, cols]
    y = np.zeros(sp.N, dtype=np.int64)
    if cg == "occ":
        for j in range(L0):
            y += (C[:, j * m:(j + 1) * m].sum(1) > 0).astype(np.int64) * (2 ** j)
        return y, 2 ** L0
    for j in range(L0):
        y += (C[:, j * m:(j + 1) * m].sum(1) % q) * (q ** j)
    return y, q ** L0


def state_weights(sp, prior):
    """Integer weights proportional to the product prior (None: uniform)."""
    if prior is None:
        return np.ones(sp.N, dtype=np.int64)
    w = PRIORS[prior]
    a, b = w.numerator, w.denominator
    if sp.q == 2:
        site = np.array([b - a, a], dtype=np.int64)
    else:
        site = np.array([2 * a, b - a, b - a], dtype=np.int64)
    W = np.ones(sp.N, dtype=np.int64)
    for c in range(sp.ncell):
        W = W * site[sp.D[:, c]]
    return W


def coarse_counts(ylab, nY, W, perm):
    """C[y, y'] = sum of weights of x in fibre y with c(perm x) = y' (row = source fibre)."""
    v = np.bincount(ylab * nY + ylab[perm], weights=W.astype(np.float64), minlength=nY * nY)
    C = np.rint(v).astype(np.int64)
    assert np.abs(v - C).max() == 0 and v.max() < 2 ** 52
    return C.reshape(nY, nY)


def d0_exact(Ca, fa, Cb, fb):
    """d0 between two row-stochastic coarse operations given as count matrices over fibre
    weights: max over source fibres y of half the l1 distance of rows."""
    best = Fr(0)
    for y in range(Ca.shape[0]):
        s = sum(abs(Fr(int(Ca[y, j]), int(fa[y])) - Fr(int(Cb[y, j]), int(fb[y])))
                for j in range(Ca.shape[1])) / 2
        best = max(best, s)
    return best


def displacement(C, f):
    """d0(M, id) = max_y (1 - M[y, y])."""
    return max(Fr(int(f[y] - C[y, y]), int(f[y])) for y in range(C.shape[0]))


def analyse_coarse(words, ylab, nY, W):
    """§3.2 quantities for one (rule, coarse-graining, window, preparation class)."""
    f = np.bincount(ylab, weights=W.astype(np.float64), minlength=nY)
    f = np.rint(f).astype(np.int64)
    assert (f > 0).all()
    mats, key2id, wid = [], {}, {}
    for w, p in words:
        if w == "":
            continue
        C = coarse_counts(ylab, nY, W, p)
        k = C.tobytes()
        if k not in key2id:
            key2id[k] = len(mats)
            mats.append(C)
        wid[w] = key2id[k]
    I = np.diag(f)
    ident = [bool((C == I).all()) for C in mats]
    inv = [bool(((C > 0).sum(1) == 1).all() and ((C > 0).sum(0) == 1).all()) for C in mats]
    disp = [None if ident[i] else displacement(C, f) for i, C in enumerate(mats)]
    nonid = [d for d in disp if d is not None]
    delta = min(nonid) if nonid else None
    # composition defect: max over w1, w2 nonempty, |w1| + |w2| <= MAXLEN of d0(M(w1 w2), M(w1)M(w2))
    R = np.stack([C / f[:, None] for C in mats])
    triples = set()
    for w1 in wid:
        for w2 in wid:
            if len(w1) + len(w2) <= MAXLEN:
                triples.add((wid[w1], wid[w2], wid[w1 + w2]))
    triples = sorted(triples)
    if triples:
        T = np.array(triples)
        P = np.einsum("nij,njk->nik", R[T[:, 0]], R[T[:, 1]])
        val = 0.5 * np.abs(P - R[T[:, 2]]).sum(-1).max(-1)
        fmax = val.max()
        cand = np.nonzero(val >= fmax - 1e-9)[0]
        best = Fr(0)
        for n in cand:
            i, j, k = triples[n]
            # exact product of the two coarse operations, compared with the composed word's
            Pi = [[sum(Fr(int(mats[i][y, z]), int(f[y])) * Fr(int(mats[j][z, yy]), int(f[z]))
                       for z in range(nY)) for yy in range(nY)] for y in range(nY)]
            d = max(sum(abs(Pi[y][yy] - Fr(int(mats[k][y, yy]), int(f[y]))) for yy in range(nY)) / 2
                    for y in range(nY))
            best = max(best, d)
        assert abs(float(best) - fmax) < 1e-9
        defect = best
    else:
        defect = Fr(0)
    return {
        "n_coarse_distinct": len(mats),
        "n_words_coarse_identity": sum(1 for w in wid if ident[wid[w]]),
        "n_words_coarse_invertible": sum(1 for w in wid if inv[wid[w]]),
        "delta": None if delta is None else str(delta),
        "defect": str(defect),
    }


S32_WINDOWS = {2: [(L0, m) for L0 in (2, 3) for m in (1, 2, 3, 4) if L0 * m <= 12],
               3: [(L0, m) for L0 in (2, 3) for m in (1, 2, 3, 4) if L0 * m <= 8]}
S32_STATE_CAP = {2: 4096, 3: 6561}


def s32(rs, log):
    rows = []
    for r in rs:
        q = r["q"]
        for (L0, m) in S32_WINDOWS[q]:
            L = L0 * m
            if r["form"] == "bp" and L % 2:
                continue
            layers = 1 if r["form"] == "bp" else 2
            if q ** (layers * L) > S32_STATE_CAP[q]:
                continue
            sp = Space(r, L)
            ph, io = sp.phi(), sp.iota()
            words = word_perms({"p": ph, "i": io})
            aff = sp.affine(ph) and sp.affine(io)
            nfine_id = sum(1 for w, p in words if w and (p == np.arange(sp.N)).all())
            for cg in ("occ", "sum"):
                ylab, nY = coarse_labels(sp, cg, L0, m)
                for cls in ("hres", "1/2", "1/3", "2/3"):
                    W = state_weights(sp, None if cls == "hres" else cls)
                    res = analyse_coarse(words, ylab, nY, W)
                    rows.append(dict(rule=r["id"], name=rule_name(r), form=r["form"], q=q,
                                     affine=aff, cg=cg, L0=L0, m=m, cls=cls,
                                     n_words=len(words) - 1, n_words_fine_identity=nfine_id,
                                     dfine_nonidentity=("1" if nfine_id < len(words) - 1 else "None"),
                                     **res))
        log(f"s32 {r['id']}")
    return rows


# ---------------------------------------------------------------- §3.1 fixed-K enumeration

def analyse_K(PK, Pws):
    """Classify the induced maps of the distinct outcome matrices Pws (list of int arrays)
    on K = conv of the columns of PK. Returns counts and the control tallies."""
    PKl = PK.astype(object)
    Nb = exact.nullspace_int(PK.tolist())
    Nb = np.array(Nb, dtype=object).T if Nb else None
    gens = sorted(set(map(tuple, PK.T.tolist())))
    rK = exact.rank(PK.tolist())
    # an affinely independent basis of generator points (the ones row is in the row space)
    basis = []
    for g in gens:
        if exact.rank([list(b) for b in basis + [g]]) == len(basis) + 1:
            basis.append(g)
    assert len(basis) == rK
    simplex = len(gens) == rK
    Bm = [[basis[j][i] for j in range(rK)] for i in range(len(basis[0]))] + [[1] * rK]

    def bary(pt):
        # barycentric coordinates in the basis; None when pt lies outside aff K
        try:
            return exact.solve(Bm, list(pt) + [1])
        except ValueError:
            return None

    out = dict(n=0, welldef=0, ident=0, coherent=0, recperm=0, invertible=0, noninvertible=0,
               coherent_nonrecperm=0, d3_tested=0, d3_fail=0, d4_tested=0, d4_fail=0)
    coh_perms = []
    for P in Pws:
        out["n"] += 1
        if Nb is not None and (P.astype(object).dot(Nb) != 0).any():
            continue
        out["welldef"] += 1
        if (P == PK).all():
            out["ident"] += 1
            continue
        cols = P.T.tolist()
        img = {}
        for a, g in enumerate(PK.T.tolist()):
            img[tuple(g)] = tuple(cols[a])
        coh = set(img.values()) == set(gens)
        rec = sorted(map(tuple, P.tolist())) == sorted(map(tuple, PK.tolist()))
        inv = exact.rank(P.tolist()) == rK
        out["coherent"] += coh
        out["recperm"] += rec
        out["invertible"] += inv
        out["noninvertible"] += (not inv)
        if coh:
            out["coherent_nonrecperm"] += (not rec)
            coh_perms.append(tuple(gens.index(img[g]) for g in gens))
            M = [bary(img[b]) for b in basis]
            M = [[M[j][i] for j in range(rK)] for i in range(rK)]
            if rK <= 12:
                fin, _ = exact.finite_order(M)
                out["d3_tested"] += 1
                out["d3_fail"] += (not fin)
        if simplex and inv:
            M = [bary(img[b]) for b in basis]
            out["d4_tested"] += 1
            if any(v is None for v in M):
                # the image leaves aff K: not a self-map of K; a coherent map never does this
                out["d4_fail"] += coh
                continue
            M = [[M[j][i] for j in range(rK)] for i in range(rK)]
            Mi = exact.inverse(M)
            stoch = all(v >= 0 for r in M for v in r) and Mi is not None and all(v >= 0 for r in Mi for v in r)
            isperm = all(sorted(r) == [0] * (rK - 1) + [1] for r in M) and \
                all(sorted(c) == [0] * (rK - 1) + [1] for c in zip(*M))
            if stoch != isperm or (coh and not isperm):
                out["d4_fail"] += 1
    # the group generated by the coherent maps, as a permutation group of the generator points
    n = len(gens)
    G = {tuple(range(n))}
    frontier = list(G)
    for g in coh_perms:
        if g not in G:
            G.add(g); frontier.append(g)
    while frontier:
        nf = []
        for a in frontier:
            for b in coh_perms:
                c = tuple(b[a[i]] for i in range(n))
                if c not in G:
                    G.add(c); nf.append(c)
                    if len(G) > 10 ** 6:
                        raise RuntimeError("group closure cap")
        frontier = nf
    out["group_order"] = len(G)
    out["group_type"] = ("trivial" if len(G) == 1 else
                         "non-permutation" if out["coherent_nonrecperm"] else "permutation")
    out["dimK"] = rK - 1
    out["simplex"] = simplex
    return out


S31_RING = {("bp", 2): [2, 4, 6, 8], ("so", 2): [2, 3, 4, 5, 6],
            ("bp", 3): [2, 4, 6, 8], ("so", 3): [2, 3, 4]}
# light-cone margin (cells) of the line segment [-R, 4 + R); None: line not computed (state space)
LINE_R = {("bp", 2): 6, ("so", 2): 2, ("bp", 3): 2, ("so", 3): None}
RADIUS = {"bp": 2, "so": 1}


def cases_for(sp, line):
    for wp in (1, 2, 3):
        for wt in (1, 2, 3):
            for kind in ("det", "app"):
                need = max(wp, wt + (1 if kind == "app" else 0))
                if not line and need > sp.L:
                    continue
                yield wp, wt, kind


def s31_space(r, sp, line, prior, log):
    rows = []
    ph, io = sp.phi(), sp.iota()
    if line:
        R = -sp.lo
        rad = RADIUS[r["form"]]

        def admit(w, app=False):
            return rad * (w.count("p") + (1 if app else 0)) <= R
    else:
        admit = None
    words = {}
    for app in (False, True):
        ad = None if admit is None else (lambda w, a=app: admit(w, a))
        words[app] = [(w, p) for w, p in word_perms({"p": ph, "i": io}, admit=ad) if w]
    for wp, wt, kind in cases_for(sp, line):
        app = kind == "app"
        aw = np.ones(sp.N, dtype=np.int64)
        alab = np.zeros(sp.N, dtype=np.int64)
        for j in range(wp):
            alab += sp.D[:, sp.cur(j)] * sp.q ** j
        if line:
            # the prior on the prepared window is replaced by the prepared pattern
            Wp = np.ones(sp.N, dtype=np.int64)
            a_, b_ = PRIORS[prior].numerator, PRIORS[prior].denominator
            sw = np.array([b_ - a_, a_] if sp.q == 2 else [2 * a_, b_ - a_, b_ - a_], dtype=np.int64)
            wcols = {sp.cur(j) for j in range(wp)}
            for c in range(sp.ncell):
                if c not in wcols:
                    Wp = Wp * sw[sp.D[:, c]]
            aw = Wp
        if app:
            tl = sp.D[ph][:, sp.cur(wt)]
            nt = sp.q
        else:
            tl = np.zeros(sp.N, dtype=np.int64)
            for j in range(wt):
                tl += sp.D[:, sp.cur(j)] * sp.q ** j
            nt = sp.q ** wt
        na = sp.q ** wp

        def outmat(perm):
            lab = tl if perm is None else tl[perm]
            v = np.bincount(alab * nt + lab, weights=aw.astype(np.float64), minlength=na * nt)
            M = np.rint(v).astype(np.int64)
            assert np.abs(v - M).max() == 0 and v.max() < 2 ** 52
            return M.reshape(na, nt).T  # rows: outcomes, columns: preparations

        PK = outmat(None)
        seen = {}
        for w, p in words[app]:
            P = outmat(p)
            seen.setdefault(P.tobytes(), P)
        res = analyse_K(PK, list(seen.values()))
        rows.append(dict(rule=r["id"], form=r["form"], q=r["q"],
                         geometry=("line" if line else "ring"), L=sp.L, prior=prior or "",
                         wp=wp, wt=wt, kind=kind, n_words=len(words[app]), **res))
    return rows


def s31(rs, log):
    rows = []
    for r in rs:
        key = (r["form"], r["q"])
        for L in S31_RING[key]:
            if r["form"] == "bp" and L % 2:
                continue
            rows += s31_space(r, Space(r, L), False, None, log)
        Rm = LINE_R[key]
        if Rm is not None:
            sp = Space(r, 4 + 2 * Rm, wrap=False, lo=-Rm)
            for prior in PRIORS:
                rows += s31_space(r, sp, True, prior, log)
        log(f"s31 {r['id']}")
    return rows


# ---------------------------------------------------------------- controls D1, D2, D5

IMPORT_TOKENS = ("sin", "cos", "tan", "exp", "pi", "sqrt", "orthogonal", "unitary", "rotation",
                 "complex", "real", "irrational")


def d1_scan(spec):
    """Specification scan: a real (float) or complex parameter, a trigonometric function, or an
    orthogonal or unitary matrix classes the candidate as imported."""
    hits = []

    def walk(v, path):
        if isinstance(v, bool):
            return
        if isinstance(v, (float, complex)):
            hits.append(path + ":" + type(v).__name__)
        elif isinstance(v, str):
            low = v.lower()
            for t in IMPORT_TOKENS:
                if t in low:
                    hits.append(path + ":" + t)
        elif isinstance(v, dict):
            for k, x in v.items():
                walk(k, path + "/key")
                walk(x, path + "/" + str(k))
        elif isinstance(v, (list, tuple)):
            for i, x in enumerate(v):
                walk(x, path + f"[{i}]")
        elif isinstance(v, (int, Fr)):
            return
        else:
            hits.append(path + ":" + type(v).__name__)
    walk(spec, "")
    return hits


S1_SPEC = {"carrier": "S1 (angle theta)", "update": {"type": "rotation", "angle": 2.0,
           "angle_over_pi": "irrational"},
           "preparations": "density (1 + a cos(theta) + b sin(theta)) / (2 pi), a^2 + b^2 <= 1",
           "tests": ["cos(theta) > 0", "sin(theta) > 0"]}


def d2(rs):
    bp = next(r for r in rs if rule_name(r) == "BP-swap" and r["q"] == 2)
    planted_neg = {"rule": {k: v for k, v in bp.items() if k != "id"},
                   "preparations": {"type": "cylinder", "window": 2,
                                    "weights": [str(Fr(1, 2)), str(Fr(1, 3))]},
                   "tests": {"type": "cylinder", "window": 2}}
    pos = d1_scan(S1_SPEC)
    neg = d1_scan(planted_neg)
    allrules = [h for r in rs for h in d1_scan({k: v for k, v in r.items() if k != "id"})]
    # order-test self-check (implementation test, not a plan control): a rational rotation of
    # infinite order and a permutation of finite order
    rot = exact.finite_order([[Fr(3, 5), Fr(-4, 5)], [Fr(4, 5), Fr(3, 5)]])[0]
    perm = exact.finite_order([[0, 1, 0], [0, 0, 1], [1, 0, 0]])[0]
    jordan = exact.finite_order([[1, 1], [0, 1]])[0]
    return {"D1_S1_flagged": bool(pos), "D1_S1_hits": pos,
            "D1_planted_negative_passes": not neg, "D1_rule_set_hits": len(allrules),
            "ordertest_345_infinite": not rot, "ordertest_perm_finite": perm,
            "ordertest_jordan_infinite": not jordan}


def bitrev(n_bits, x):
    return int(format(x, f"0{n_bits}b")[::-1], 2)


def d5():
    """d0 implementation control (one-excitation sector, fine rings 4 and 8; configuration
    level, block sum mod q, L0 = 2)."""
    res = {"one_excitation": [], "configuration": []}
    ok = True
    for N in (4, 8):
        nb = N.bit_length() - 1
        for L0 in (2, 4):
            m = N // L0
            if m < 2 or L0 * m != N:
                continue
            ylab = np.arange(N) // m
            W = np.ones(N, dtype=np.int64)
            for k in range(1, m + 1):
                perm = (np.arange(N) + k) % N
                C = coarse_counts(ylab, L0, W, perm)
                f = np.bincount(ylab, minlength=L0)
                d = displacement(C, f)
                good = d == Fr(k, m)
                ok &= good
                res["one_excitation"].append(dict(N=N, L0=L0, m=m, word=f"shift^{k}", d0=str(d),
                                                  expected=str(Fr(k, m)), pass_=good))
            br = np.array([bitrev(nb, x) for x in range(N)])
            brinv = np.argsort(br)
            sig = br[(brinv + 1) % N]  # sigma = b o shift o b^-1
            C = coarse_counts(ylab, L0, W, sig)
            d = displacement(C, np.bincount(ylab, minlength=L0))
            good = d == 1
            ok &= good
            res["one_excitation"].append(dict(N=N, L0=L0, m=m, word="b.shift.b^-1", d0=str(d),
                                              expected="1", pass_=good))
    for q in (2, 3):
        for m in (2, 4):
            L = 2 * m
            fake = {"form": "bp", "q": q, "perm": list(range(q * q))}
            sp = Space(fake, L)
            sh = sp.encode(np.roll(sp.D, 1, axis=1))  # plain shift by one cell
            ylab, nY = coarse_labels(sp, "sum", 2, m)
            W = np.ones(sp.N, dtype=np.int64)
            C = coarse_counts(ylab, nY, W, sh)
            d = displacement(C, np.bincount(ylab, minlength=nY))
            good = d == Fr(q - 1, q)
            ok &= good
            res["configuration"].append(dict(q=q, L0=2, m=m, d0=str(d), expected=str(Fr(q - 1, q)),
                                             pass_=good))
    # recorded beside the control (not part of it): L0 = 3 values of the same quantity
    extra = []
    for q, m in ((2, 2), (2, 4), (3, 2)):
        L = 3 * m
        fake = {"form": "bp", "q": q, "perm": list(range(q * q))}
        sp = Space(fake, L)
        sh = sp.encode(np.roll(sp.D, 1, axis=1))
        ylab, nY = coarse_labels(sp, "sum", 3, m)
        C = coarse_counts(ylab, nY, np.ones(sp.N, dtype=np.int64), sh)
        extra.append(dict(q=q, L0=3, m=m, d0=str(displacement(C, np.bincount(ylab, minlength=nY)))))
    res["configuration_L0_3"] = extra
    res["pass"] = bool(ok)
    return res


# ---------------------------------------------------------------- driver

def table_digest(rows, cols):
    h = hashlib.sha256()
    for r in rows:
        h.update(("\t".join(str(r[c]) for c in cols) + "\n").encode())
    return h.hexdigest()


S32_COLS = ["rule", "name", "form", "q", "affine", "cg", "L0", "m", "cls", "n_words",
            "n_words_fine_identity", "n_coarse_distinct", "n_words_coarse_identity",
            "n_words_coarse_invertible", "delta", "defect", "dfine_nonidentity"]
S31_COLS = ["rule", "form", "q", "geometry", "L", "prior", "wp", "wt", "kind", "n_words", "n",
            "welldef", "ident", "coherent", "recperm", "invertible", "noninvertible",
            "coherent_nonrecperm", "group_order", "group_type", "dimK", "simplex",
            "d3_tested", "d3_fail", "d4_tested", "d4_fail"]


def write_tsv(path, rows, cols):
    with open(path, "w") as fh:
        fh.write("\t".join(cols) + "\n")
        for r in rows:
            fh.write("\t".join(str(r[c]) for c in cols) + "\n")


def main():
    outdir = sys.argv[1]
    only = sys.argv[2] if len(sys.argv) > 2 else "all"
    t0 = time.time()

    def log(msg):
        sys.stderr.write(f"[{time.time() - t0:8.1f}s] {msg}\n")
    rs = rules()
    summary = {"n_rules": {f"{f}{q}": sum(1 for r in rs if r["form"] == f and r["q"] == q)
                           for f in ("bp", "so") for q in (2, 3)}}
    summary["D1_D2"] = d2(rs)
    summary["D5"] = d5()
    log("controls D1, D2, D5 done")
    if only in ("all", "s32"):
        rows = s32(rs, log)
        write_tsv(f"{outdir}/primary-s32.tsv", rows, S32_COLS)
        summary["s32_rows"] = len(rows)
        summary["s32_digest"] = table_digest(rows, S32_COLS)
    if only in ("all", "s31"):
        rows = s31(rs, log)
        write_tsv(f"{outdir}/primary-s31.tsv", rows, S31_COLS)
        summary["s31_rows"] = len(rows)
        summary["s31_digest"] = table_digest(rows, S31_COLS)
    summary["seconds"] = round(time.time() - t0, 1)
    with open(f"{outdir}/primary.json", "w") as fh:
        json.dump(summary, fh, indent=1, sort_keys=True, default=str)


if __name__ == "__main__":
    main()
