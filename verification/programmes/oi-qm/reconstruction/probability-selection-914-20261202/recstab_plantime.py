"""Plan-time values for 02-RECORD-STABILITY-PLAN.md (not a decisive check).
Standard library only; integer and Fraction arithmetic."""
import itertools, sys
from fractions import Fraction as Fr
from collections import Counter

def torus(L, d):
    sites = list(itertools.product(range(L), repeat=d))
    idx = {s: i for i, s in enumerate(sites)}
    nb = []
    for s in sites:
        l = []
        for j in range(d):
            for e in (1, -1):
                t = list(s); t[j] = (t[j] + e) % L; l.append(idx[tuple(t)])
        nb.append(l)
    return sites, idx, nb

def dist(a, b, L):
    return sum(min((x - y) % L, (y - x) % L) for x, y in zip(a, b))

def lin_step(p, c, nb):           # (x(t-1), x(t)) -> (x(t), A x(t) - x(t-1)) over Z/2
    return c, [(sum(c[k] for k in nb[i]) + p[i]) & 1 for i in range(len(c))]

def lin_order(L, d):
    sites, idx, nb = torus(L, d); N = len(sites); from math import gcd; res = 1
    for which in (0, 1):
        p = [0]*N; c = [0]*N; (p if which == 0 else c)[0] = 1; p0, c0 = p[:], c[:]
        n = 0
        while True:
            n += 1; p, c = lin_step(p, c, nb)
            if p == p0 and c == c0: break
        res = res*n//gcd(res, n)
    return res

def rank_gf2(rows):
    basis = []
    for r in rows:
        for b in basis:
            r = min(r, r ^ b)
        if r: basis.append(r)
    return basis

def in_span(v, basis):
    for b in basis:
        v = min(v, v ^ b)
    return v == 0

def lin_series(L, d, w, H, reg="sphere", allready=False):
    """p_t in {1/2,1} on the read region for t=0..H, N-LIN, source at origin."""
    sites, idx, nb = torus(L, d); N = len(sites); o = sites[0]
    M = [i for i, s in enumerate(sites) if (dist(s, o, L) == 1 if reg == "sphere" else dist(s, o, L) <= 1)]
    ready = set(i for i, s in enumerate(sites) if allready or dist(s, o, L) <= w)
    free = [(sl, i) for i in range(N) if i not in ready for sl in (0, 1)]
    # impulse responses: imp[sl][t] = (prev, cur) vectors after t steps from impulse at origin in slice sl
    imp = {}
    for sl in (0, 1):
        p = [0]*N; c = [0]*N; (p if sl == 0 else c)[0] = 1; seq = [(p, c)]
        for t in range(H):
            p, c = lin_step(p, c, nb); seq.append((p, c))
        imp[sl] = seq
    def resp(sl, z, t, m, ts):      # value at site m, slice ts, time t, impulse at site z slice sl
        diff = tuple((a - b) % L for a, b in zip(sites[m], sites[z]))
        return imp[sl][t][ts][idx[diff]]
    out = []
    for t in range(H + 1):
        def vec(sl, z):
            v = 0; k = 0
            for m in M:
                for ts in (0, 1):
                    v |= resp(sl, z, t, m, ts) << k; k += 1
            return v
        basis = rank_gf2([vec(sl, z) for sl, z in free])
        c = vec(1, 0)                       # branch difference: current-slice impulse at source
        out.append(Fr(1, 2) if (c == 0 or in_span(c, basis)) else Fr(1))
    return out

def rnd_series(L, w, H, reg="sphere", q=3, k=2, r=0, a=1):
    """Exhaustive N-RND d=1: Bayes success p_t on the read region over the counting law outside R0(w)."""
    sites, idx, nb = torus(L, 1); o = sites[0]
    M = [i for i, s in enumerate(sites) if (dist(s, o, L) == 1 if reg == "sphere" else dist(s, o, L) <= 1)]
    ready = [i for i, s in enumerate(sites) if dist(s, o, L) <= w]
    free = [(sl, i) for i in range(L) if i not in ready for sl in (0, 1)]
    tallies = [[Counter(), Counter()] for _ in range(H + 1)]
    for vals in itertools.product(range(q), repeat=len(free)):
        for s in (0, 1):
            p = [r]*L; c = [r]*L
            for (sl, i), v in zip(free, vals):
                (p if sl == 0 else c)[i] = v
            c[0] = (r + a*s) % q
            for t in range(H + 1):
                tallies[t][s][tuple((p[m], c[m]) for m in M)] += 1
                p, c = c, [((sum(c[j] for j in nb[i]) + 1)//k - p[i]) % q for i in range(L)]
    tot = q**len(free); out = []
    for t in range(H + 1):
        A, B = tallies[t]
        tv = Fr(sum(abs(A[x] - B[x]) for x in set(A) | set(B)), 2*tot)
        out.append((1 + tv)/2)
    return out

def tau(series, eps):
    t = 0
    while t + 1 < len(series) and series[t + 1] >= 1 - eps:
        t += 1
    return t

def first_zero_noisefree(L, d, H, reg="sphere"):
    s = lin_series(L, d, 0, H, reg=reg, allready=True)
    return next((t for t in range(1, H + 1) if s[t] == Fr(1, 2)), None)

# ---- r3 additions: bit-parallel GF(2) engine for mutants, O1 and read regions ----
# Every site value is an int: bit 0 is the branch difference (s), bit j>=1 is free coordinate j.
def lin_engine(L, d, w, H, reads, F=None, src_both=False, o1_at=None, reset_src=False):
    """Return {name: [p_t for t=0..H]} for read regions `reads` (name -> list of site indices)."""
    sites, idx, nb = torus(L, d); N = len(sites); o = sites[0]
    Fn = F if F is not None else nb
    ready = set(i for i, s in enumerate(sites) if dist(s, o, L) <= w)
    P = [0]*N; C = [0]*N; j = 1
    for i in range(N):
        if i not in ready:
            P[i] = 1 << j; C[i] = 1 << (j + 1); j += 2
    nfree = j - 1
    C[0] |= 1
    if src_both: P[0] |= 1
    if reset_src: C[0] &= ~1; P[0] &= ~1
    reg = [i for i, s in enumerate(sites) if dist(s, o, L) == 1]
    out = {k: [] for k in reads}
    for t in range(H + 1):
        if t > 0:
            P, C = C, [P[i] ^ _xor(C, Fn[i]) for i in range(N)]
            if o1_at == t:
                C = C[:]
                for r in reg: C[r] ^= C[0]
        for k, M in reads.items():
            coords = [P[m] for m in M] + [C[m] for m in M]
            rows = []
            for jj in range(1, nfree + 1):
                v = 0
                for kk, cv in enumerate(coords):
                    v |= ((cv >> jj) & 1) << kk
                rows.append(v)
            dv = 0
            for kk, cv in enumerate(coords):
                dv |= (cv & 1) << kk
            out[k].append(Fr(1, 2) if (dv == 0 or in_span(dv, rank_gf2(rows))) else Fr(1))
    return out, sum(1 for i in range(N) if (P[i] | C[i]) & 1)

def _xor(C, l):
    v = 0
    for k in l: v ^= C[k]
    return v

def regions(L, d):
    sites, idx, nb = torus(L, d); o = sites[0]
    reg = [i for i, s in enumerate(sites) if dist(s, o, L) == 1]
    b2 = [i for i, s in enumerate(sites) if 1 <= dist(s, o, L) <= 2]
    return sites, idx, nb, reg, b2

def directed_F(L, d):
    sites, idx, nb, reg, b2 = regions(L, d)
    F = [l[:] for l in nb]
    F[0] = []
    for r in reg: F[r] = [0]
    return F

def rev_set(base, pert, tp, upto):
    return [t for t in range(tp + 1, upto + 1) if base[t] == 1 and pert[t] < 1]

def rev_set_r(base, pert, tp, tb):
    """Restricted reversal set; applicable only when tau(O4) >= t'+1."""
    return rev_set(base, pert, tp, tb) if tb >= tp + 1 else "n/a"

def r3_checks():
    print("-- r3: N-RND two-site mover (previous slice 1 at site 3, current slice 1 at site 4), all-ready ring L=12")
    L = 12; sites, idx, nb = torus(L, 1); P = [0]*L; C = [0]*L; P[3] = 1; C[4] = 1; pos = []
    for t in range(1, 7):
        P, C = C, [((sum(C[j] for j in nb[i]) + 1)//2 - P[i]) % 3 for i in range(L)]
        pos.append([i for i in range(L) if C[i]])
    print("  current-slice support at t=1..6:", pos)
    print("-- r3: C-DIST merging mutant (source reset before the first step), full-state difference support")
    for d, L in ((2, 4), (2, 8)):
        _, sup = lin_engine(L, d, 2, 0, {}, reset_src=True)
        _, sup0 = lin_engine(L, d, 2, 0, {})
        print("  d=%d L=%d: native %d site(s) carry the difference, mutant %d (full-state TV %s)" % (d, L, sup0, sup, "0" if sup == 0 else "1"))
    print("-- r3: C-K5 countercontrol, directed register (source in both slices, F_xs = {}, register reads only x_s)")
    for d, L in ((2, 8), (2, 11), (2, 12)):
        sites, idx, nb, reg, b2 = regions(L, d)
        s_, _ = lin_engine(L, d, L, 4*L, {"reg": reg}, F=directed_F(L, d), src_both=True)
        t0 = next((t for t in range(1, 4*L + 1) if s_["reg"][t] < 1), None)
        print("  d=%d L=%d: register t0 = %s (closed form %d)" % (d, L, t0, L - 1 if L % 2 == 0 else 2*L - 1))
    print("-- r3: K4 on native N-LIN, O1 reversal sets, w=2 (unrestricted / restricted to t <= tau(O4), n/a unless tau(O4) >= t'+1)")
    for d, L in ((2, 8), (3, 5)):
        sites, idx, nb, reg, b2 = regions(L, d)
        base = lin_engine(L, d, 2, 4*L, {"reg": reg})[0]["reg"]; tb = tau(base, 0)
        row = []
        for tp in range(1, 9):
            pert = lin_engine(L, d, 2, 4*L, {"reg": reg}, o1_at=tp)[0]["reg"]
            row.append((tp, rev_set(base, pert, tp, 4*L), rev_set_r(base, pert, tp, tb)))
        print("  d=%d L=%d tau(O4)=%d:" % (d, L, tb), row)
    print("-- r3: K4 countercontrol, directed register, O1 reversal sets restricted to t <= tau(O4), n/a unless tau(O4) >= t'+1")
    for d, L in ((2, 8),):
        sites, idx, nb, reg, b2 = regions(L, d)
        base = lin_engine(L, d, 2, 4*L, {"reg": reg}, F=directed_F(L, d), src_both=True)[0]["reg"]; tb = tau(base, 0)
        row = []
        for tp in range(1, 9):
            pert = lin_engine(L, d, 2, 4*L, {"reg": reg}, F=directed_F(L, d), src_both=True, o1_at=tp)[0]["reg"]
            row.append((tp, rev_set_r(base, pert, tp, tb)))
        print("  d=%d L=%d tau(O4)=%d:" % (d, L, tb), row)
    print("-- r3: K2 measured, register vs radius-2 read (source excluded): tau and ticks where p_t differs")
    for w in (2, 3, 4):
        row = []
        for d, L in GRID:
            sites, idx, nb, reg, b2 = regions(L, d)
            r_ = lin_engine(L, d, w, 4*L, {"reg": reg, "b2": b2})[0]
            row.append((d, L, tau(r_["reg"], 0), tau(r_["b2"], 0), [t for t in range(4*L + 1) if r_["reg"][t] != r_["b2"][t]][:4]))
        print("  w=%d (d,L,tau_reg,tau_b2,first differing ticks):" % w, row)

EPS = [Fr(0), Fr(1, 16), Fr(1, 8), Fr(1, 4)]
GRID = [(2, 8), (2, 11), (2, 12), (2, 16), (3, 4), (3, 5), (3, 6), (3, 8)]
if __name__ == "__main__":
    sys.stdout.reconfigure(line_buffering=True)
    print("T_rec N-LIN:", [(d, L, lin_order(L, d)) for d, L in GRID])
    print("-- reviewer cross-check, old read region B(x_s,1) incl. source, w=1:")
    for d, L in GRID:
        s = lin_series(L, d, 1, 4*L, reg="ball")
        print("  N-LIN d=%d L=%d tau=%s" % (d, L, tau(s, 0) if s[-1] != 1 or tau(s, 0) < 4*L else ">=4L"))
    for L in (5, 6, 7):
        s = rnd_series(L, 1, 4*L, reg="ball")
        print("  N-RND L=%d tau(eps=0,1/16,1/8,1/4)=" % L, [tau(s, e) for e in EPS])
    print("-- register = sphere of radius 1 (source excluded)")
    print("  first vanishing time, noise-free:", [(d, L, first_zero_noisefree(L, d, 4*L)) for d, L in GRID])
    for w in (0, 1, 2, 3, 4):
        row = []
        for d, L in GRID:
            s = lin_series(L, d, w, 4*L)
            row.append((d, L, tau(s, 0), [t for t in range(tau(s, 0) + 2, 4*L + 1) if s[t] == 1][:1]))
        print("  N-LIN w=%d (d,L,tau,first revival):" % w, row)
    Trec = {(d, L): lin_order(L, d) for d, L in GRID}
    print("  p at t=T_rec on register (w=2):", [(d, L, lin_series(L, d, 2, Trec[(d, L)])[-1]) for d, L in GRID if Trec[(d, L)] <= 200])
    for L, w in ((7, 1), (7, 2), (8, 2), (9, 2), (10, 2), (7, 3), (8, 3), (9, 3), (10, 3)):
        if True:
            s = rnd_series(L, w, 4*L)
            print("  N-RND L=%d w=%d tau(eps=0,1/16,1/8,1/4)=" % (L, w), [tau(s, e) for e in EPS])
    r3_checks()
