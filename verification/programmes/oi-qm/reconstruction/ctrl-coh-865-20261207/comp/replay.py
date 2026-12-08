"""CTRL-COH (#865) control C5: independent replay of the §3.1 counts and the §3.2 values.

Written separately from ctrlcoh.py and importing nothing from it or from exact.py. It
regenerates the rule tables, the dynamics (by integer index arithmetic instead of digit
matrices), the words, the coarse operations and the classification, with its own exact
arithmetic (fraction-free integer elimination for ranks; integer-scaled comparison for the
composition defect after a floating-point pre-screen). Rows are keyed by the rule table.

Usage:  nice -n 10 python3 replay.py OUTDIR      (writes OUTDIR/replay-s31.tsv, replay-s32.tsv)
"""
import itertools
import sys
import time
from fractions import Fraction
from math import gcd

import numpy as np

WORDMAX = 6


def rule_tables():
    """(form, q, table) in the fixed order of the plan record (RESULT.md, rule set)."""
    tabs = []
    for q in (2, 3):
        if q == 2:
            bp = [tuple(p) for p in itertools.permutations(range(4))]
        else:
            bp, seen = [], set()
            for a, b, c, d in itertools.product(range(3), repeat=4):
                if (a * d - b * c) % 3:
                    t = tuple(3 * ((a * x + b * y) % 3) + (c * x + d * y) % 3
                              for x in range(3) for y in range(3))
                    if t not in seen:
                        seen.add(t); bp.append(t)
            for g in itertools.product(range(3), repeat=3):
                t = tuple(3 * y + (x + g[y]) % 3 for x in range(3) for y in range(3))
                if t not in seen:
                    seen.add(t); bp.append(t)
        tabs += [("bp", q, t) for t in bp]
        if q == 2:
            so = list(itertools.product(range(2), repeat=8))
        else:
            so, seen = [], set()
            for al, be, ga in itertools.product(range(3), repeat=3):
                t = tuple((al * l + be * c + ga * r) % 3
                          for l in range(3) for c in range(3) for r in range(3))
                if t not in seen:
                    seen.add(t); so.append(t)
            for g in itertools.product(range(3), repeat=3):
                t = tuple((l + r + g[c]) % 3 for l in range(3) for c in range(3) for r in range(3))
                if t not in seen:
                    seen.add(t); so.append(t)
        tabs += [("so", q, tuple(t)) for t in so]
    return tabs


class Lattice:
    """States are integers; cell k (0 <= k < ncell) is digit k in base q. For second-order rules
    cells 0..n-1 are the previous layer and n..2n-1 the current one. pos0 is the absolute position
    of local cell 0; ring=True wraps."""

    def __init__(self, form, q, table, n, ring=True, pos0=0):
        self.form, self.q, self.tab, self.n, self.ring, self.pos0 = form, q, np.array(table), n, ring, pos0
        self.two = form == "so"
        self.ncell = 2 * n if self.two else n
        self.size = q ** self.ncell
        self.states = np.arange(self.size, dtype=np.int64)

    def dig(self, s, k):
        return (s // self.q ** k) % self.q

    def setd(self, s, k, v):
        return s + (v - self.dig(s, k)) * self.q ** k

    def curcell(self, p):
        k = p - self.pos0
        if self.ring:
            k %= self.n
        return (self.n if self.two else 0) + k

    def native(self):
        s, q, n = self.states.copy(), self.q, self.n
        if not self.two:
            for parity in (0, 1):
                for k in range(n):
                    if (self.pos0 + k) % 2 != parity:
                        continue
                    k2 = k + 1
                    if k2 == n:
                        if not self.ring:
                            continue
                        k2 = 0
                    if k2 == k:
                        continue
                    v = self.tab[self.dig(s, k) * q + self.dig(s, k2)]
                    s = self.setd(self.setd(s, k, v // q), k2, v % q)
            return s
        out = np.zeros_like(s)
        for k in range(n):
            c = self.dig(s, n + k)
            if self.ring:
                lft, rgt = self.dig(s, n + (k - 1) % n), self.dig(s, n + (k + 1) % n)
            else:
                lft = self.dig(s, n + k - 1) if k > 0 else 0
                rgt = self.dig(s, n + k + 1) if k < n - 1 else 0
            new = (self.tab[lft * q * q + c * q + rgt] - self.dig(s, k)) % q
            out += c * q ** k + new * q ** (n + k)
        return out

    def kick(self):
        k = self.curcell(0)
        return self.setd(self.states, k, (self.dig(self.states, k) + 1) % self.q)


def all_words(gen, maxlen, ok=None):
    res = {}
    for L in range(1, maxlen + 1):
        for w in itertools.product(sorted(gen), repeat=L):
            w = "".join(w)
            if ok is not None and not ok(w):
                continue
            p = res[w[:-1]] if L > 1 and w[:-1] in res else None
            if p is None:
                p = np.arange(len(gen["p"]))
                for ch in w[:-1]:
                    p = gen[ch][p]
            res[w] = gen[w[-1]][p]
    return res


def site_w(q, prior):
    a, b = prior
    return np.array([b - a, a]) if q == 2 else np.array([2 * a, b - a, b - a])


PRI = {"1/2": (1, 2), "1/3": (1, 3), "2/3": (2, 3)}


def weights(lat, prior, skip=()):
    W = np.ones(lat.size, dtype=np.int64)
    if prior is None:
        return W
    sw = site_w(lat.q, PRI[prior])
    for k in range(lat.ncell):
        if k not in skip:
            W *= sw[lat.dig(lat.states, k)]
    return W


# ------------------------------------------------------------------ exact helpers

def int_rank(rows):
    """Rank by fraction-free (Bareiss) elimination over the integers."""
    M = [list(map(int, r)) for r in rows]
    if not M:
        return 0
    nr, nc = len(M), len(M[0])
    r, prev = 0, 1
    for c in range(nc):
        piv = next((i for i in range(r, nr) if M[i][c]), None)
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        for i in range(r + 1, nr):
            for j in range(c + 1, nc):
                num = M[i][j] * M[r][c] - M[i][c] * M[r][j]
                assert num % prev == 0
                M[i][j] = num // prev
            M[i][c] = 0
        prev = M[r][c]
        r += 1
        if r == nr:
            break
    return r


# ------------------------------------------------------------------ §3.2

def blocks(lat, cg, L0, m):
    cur = [lat.dig(lat.states, lat.curcell(k)) for k in range(lat.n)]
    lab = np.zeros(lat.size, dtype=np.int64)
    for j in range(L0):
        part = sum(cur[j * m:(j + 1) * m])
        if cg == "occ":
            lab = lab * 2 + (part > 0)
        else:
            lab = lab * lat.q + part % lat.q
    # recode with block 0 as the lowest digit, matching the plan's index convention
    base = 2 if cg == "occ" else lat.q
    rev = np.zeros_like(lab)
    t = lab.copy()
    for j in range(L0):
        rev = rev * base + t % base
        t //= base
    return rev, base ** L0


def coarse(lab, nY, W, p):
    C = np.zeros((nY, nY), dtype=np.int64)
    np.add.at(C, (lab, lab[p]), W)
    return C


def frac_disp(C, f):
    return max(Fraction(int(f[y] - C[y, y]), int(f[y])) for y in range(len(f)))


def exact_defect(Ci, Cj, Ck, f):
    lam = 1
    for v in f:
        lam = lam * int(v) // gcd(lam, int(v))
    nY = len(f)
    best = Fraction(0)
    for y in range(nY):
        tot = 0
        for yy in range(nY):
            s = sum(int(Ci[y, z]) * int(Cj[z, yy]) * (lam // int(f[z])) for z in range(nY))
            tot += abs(s - lam * int(Ck[y, yy]))
        best = max(best, Fraction(tot, 2 * lam * int(f[y])))
    return best


def s32_case(words, lab, nY, W):
    f = np.zeros(nY, dtype=np.int64)
    np.add.at(f, lab, W)
    reps, idx = [], {}
    for w, p in words.items():
        C = coarse(lab, nY, W, p)
        key = C.tobytes()
        if key not in idx:
            idx[key] = len(reps)
            reps.append(C)
        words[w] = (p, idx[key])
    D = np.diag(f)
    isid = [bool(np.array_equal(C, D)) for C in reps]
    perm = [bool(np.all(np.count_nonzero(C, axis=0) == 1) and np.all(np.count_nonzero(C, axis=1) == 1))
            for C in reps]
    disps = [frac_disp(C, f) for C, e in zip(reps, isid) if not e]
    F = np.stack([C / f[:, None] for C in reps])
    trip = sorted({(words[a][1], words[b][1], words[a + b][1]) for a in words for b in words
                   if len(a) + len(b) <= WORDMAX})
    defect = Fraction(0)
    if trip:
        T = np.array(trip)
        v = 0.5 * np.abs(np.matmul(F[T[:, 0]], F[T[:, 1]]) - F[T[:, 2]]).sum(axis=2).max(axis=1)
        top = v.max()
        for n in np.flatnonzero(v > top - 1e-8):
            i, j, k = trip[n]
            defect = max(defect, exact_defect(reps[i], reps[j], reps[k], f))
    return dict(n_coarse_distinct=len(reps),
                n_words_coarse_identity=sum(isid[words[w][1]] for w in words),
                n_words_coarse_invertible=sum(perm[words[w][1]] for w in words),
                delta=str(min(disps)) if disps else "None", defect=str(defect))


WIN32 = {2: (12, 4096), 3: (8, 6561)}


def run_s32(tabs, log):
    out = []
    for form, q, tab in tabs:
        maxL, cap = WIN32[q]
        for L0 in (2, 3):
            for m in (1, 2, 3, 4):
                n = L0 * m
                if n > maxL or (form == "bp" and n % 2) or q ** (n * (2 if form == "so" else 1)) > cap:
                    continue
                lat = Lattice(form, q, tab, n)
                gen = {"p": lat.native(), "i": lat.kick()}
                words = all_words(gen, WORDMAX)
                for cg in ("occ", "sum"):
                    lab, nY = blocks(lat, cg, L0, m)
                    for cls in ("hres", "1/2", "1/3", "2/3"):
                        W = weights(lat, None if cls == "hres" else cls)
                        res = s32_case({w: p for w, p in words.items()}, lab, nY, W)
                        out.append(dict(key=f"{form}{q}:{''.join(map(str, tab))}", cg=cg, L0=L0, m=m,
                                        cls=cls, **res))
        log(f"s32 {form}{q} {''.join(map(str, tab))}")
    return out


# ------------------------------------------------------------------ §3.1

def classify(PK, mats):
    rK = int_rank(PK.tolist())
    gens = sorted(set(map(tuple, PK.T.tolist())))
    simplex = len(gens) == rK
    cnt = dict(n=0, welldef=0, ident=0, coherent=0, recperm=0, invertible=0, noninvertible=0,
               coherent_nonrecperm=0)
    actions = []
    for P in mats:
        cnt["n"] += 1
        if int_rank(PK.tolist() + P.tolist()) != rK:
            continue
        cnt["welldef"] += 1
        if np.array_equal(P, PK):
            cnt["ident"] += 1
            continue
        img = dict(zip(map(tuple, PK.T.tolist()), map(tuple, P.T.tolist())))
        coh = sorted(set(img.values())) == gens
        rec = sorted(map(tuple, P.tolist())) == sorted(map(tuple, PK.tolist()))
        inv = int_rank(P.tolist()) == rK
        cnt["coherent"] += coh
        cnt["recperm"] += rec
        cnt["invertible"] += inv
        cnt["noninvertible"] += not inv
        if coh:
            cnt["coherent_nonrecperm"] += not rec
            actions.append([gens.index(img[g]) for g in gens])
    # closure by repeated composition until stable
    group = {tuple(range(len(gens)))}
    while True:
        new = {tuple(a[x] for x in g) for g in group for a in actions} - group
        if not new:
            break
        group |= new
    cnt["group_order"] = len(group)
    cnt["group_type"] = ("trivial" if len(group) == 1 else
                         "non-permutation" if cnt["coherent_nonrecperm"] else "permutation")
    cnt["dimK"] = rK - 1
    cnt["simplex"] = simplex
    return cnt


RING31 = {("bp", 2): (2, 4, 6, 8), ("so", 2): (2, 3, 4, 5, 6), ("bp", 3): (2, 4, 6, 8), ("so", 3): (2, 3, 4)}
LINEM = {("bp", 2): 6, ("so", 2): 2, ("bp", 3): 2}
RAD = {"bp": 2, "so": 1}


def s31_lattice(form, q, tab, lat, line, prior):
    rows = []
    gen = {"p": lat.native(), "i": lat.kick()}
    phi = gen["p"]
    margin = -lat.pos0
    wsets = {}
    for app in (0, 1):
        ok = None
        if line:
            ok = (lambda w, a=app: RAD[form] * (w.count("p") + a) <= margin)
        wsets[app] = all_words(gen, WORDMAX, ok)
    for wp in (1, 2, 3):
        for wt in (1, 2, 3):
            for kind in ("det", "app"):
                app = int(kind == "app")
                if not line and max(wp, wt + app) > lat.n:
                    continue
                prep = sum(lat.dig(lat.states, lat.curcell(j)) * q ** j for j in range(wp))
                W = weights(lat, prior, skip={lat.curcell(j) for j in range(wp)}) if line \
                    else np.ones(lat.size, dtype=np.int64)
                if app:
                    lab, nt = lat.dig(phi, lat.curcell(wt)), q
                else:
                    lab, nt = sum(lat.dig(lat.states, lat.curcell(j)) * q ** j for j in range(wt)), q ** wt
                na = q ** wp

                def mat(p):
                    M = np.zeros((nt, na), dtype=np.int64)
                    np.add.at(M, ((lab if p is None else lab[p]), prep), W)
                    return M
                PK = mat(None)
                mats = {}
                for w, p in wsets[app].items():
                    M = mat(p)
                    mats.setdefault(M.tobytes(), M)
                c = classify(PK, list(mats.values()))
                rows.append(dict(key=f"{form}{q}:{''.join(map(str, tab))}",
                                 geometry="line" if line else "ring", L=lat.n, prior=prior or "",
                                 wp=wp, wt=wt, kind=kind, n_words=len(wsets[app]), **c))
    return rows


def run_s31(tabs, log):
    out = []
    for form, q, tab in tabs:
        for n in RING31[(form, q)]:
            if form == "bp" and n % 2:
                continue
            out += s31_lattice(form, q, tab, Lattice(form, q, tab, n), False, None)
        if (form, q) in LINEM:
            M = LINEM[(form, q)]
            lat = Lattice(form, q, tab, 4 + 2 * M, ring=False, pos0=-M)
            for prior in ("1/2", "1/3", "2/3"):
                out += s31_lattice(form, q, tab, lat, True, prior)
        log(f"s31 {form}{q} {''.join(map(str, tab))}")
    return out


COLS32 = ["key", "cg", "L0", "m", "cls", "n_coarse_distinct", "n_words_coarse_identity",
          "n_words_coarse_invertible", "delta", "defect"]
COLS31 = ["key", "geometry", "L", "prior", "wp", "wt", "kind", "n_words", "n", "welldef", "ident",
          "coherent", "recperm", "invertible", "noninvertible", "coherent_nonrecperm",
          "group_order", "group_type", "dimK", "simplex"]


def dump(path, rows, cols):
    with open(path, "w") as fh:
        fh.write("\t".join(cols) + "\n")
        for r in rows:
            fh.write("\t".join(str(r[c]) for c in cols) + "\n")


if __name__ == "__main__":
    outdir = sys.argv[1]
    which = sys.argv[2] if len(sys.argv) > 2 else "all"
    t0 = time.time()
    lg = lambda s: sys.stderr.write(f"[{time.time() - t0:8.1f}s] {s}\n")
    tabs = rule_tables()
    if which in ("all", "s32"):
        dump(f"{outdir}/replay-s32.tsv", run_s32(tabs, lg), COLS32)
    if which in ("all", "s31"):
        dump(f"{outdir}/replay-s31.tsv", run_s31(tabs, lg), COLS31)
    lg("done")
