"""DQ for n >= 3: the invisible readout directions l_t, the window-artefact model,
the clock models for the all-times variant, and the support bound.
Exact arithmetic: integers mod q, rationals, Q(zeta_q)."""
import itertools, sys
from fractions import Fraction as Fr
from gf import rref, intersect, matmul as gmul, eye
from model import Ring
from cyclo import Cyc

def ell(r, t):
    """l_t = intersection over sites i of the image of site i's pair under (0|I)M^t"""
    n, q = r.n, r.q; Ct = r.C[t % r.P]; I_ = None
    for i in range(n):
        Ui, _ = rref([[Ct[k][c] for k in range(n)] for c in (i, n + i)], q)
        I_ = Ui if I_ is None else intersect(I_, Ui, n, q)
    return I_

def vadd(F, u, v):
    w = dict(u)
    for k, a in v.items(): w[k] = F.add(w[k], a) if k in w else a
    return {k: a for k, a in w.items() if not F.iszero(a)}

class ClockModel:
    """H = C^V (x) C^N. U|z,j> = |Mz, j+1 mod N>. On sector j the PVM P_y is either
    the classical current readout 1[c(z)=y] or, for j in blur, the Fourier PVM on the
    groups {z0 + m w_j}, with outcome labels y = c(z0) + k d_j:
    P_y |z0 + m w> = (1/q) sum_m' z^{k(m'-m)} |z0 + m' w>."""
    def __init__(self, r, N, blur):
        self.r, self.N, self.blur = r, N, blur; self.F = Cyc(r.q)
        q, n = r.q, r.n
        self.Mpt = {x: r.step(x, 1) for x in r.pts}
        self.Minv = {y: x for x, y in self.Mpt.items()}
        self.grp = {}
        for j, (w, d) in blur.items():
            g = {}
            for z in r.pts:
                orbit = [tuple((z[i] + m * w[i]) % q for i in range(2 * n)) for m in range(q)]
                z0 = min(orbit); m0 = next(m for m in range(q) if tuple((z0[i] + m * w[i]) % q for i in range(2 * n)) == z)
                g[z] = (z0, m0)
            self.grp[j] = g
    def cur(self, z): return z[self.r.n:]
    def U(self, v, power=1):
        out = v
        for _ in range(abs(power)):
            if power > 0: out = {(self.Mpt[z], (j + 1) % self.N): a for (z, j), a in out.items()}
            else: out = {(self.Minv[z], (j - 1) % self.N): a for (z, j), a in out.items()}
        return out
    def label_k(self, j, z0, y):
        q, n = self.r.q, self.r.n; w, d = self.blur[j]; c0 = self.cur(z0)
        for k in range(q):
            if tuple((c0[i] + k * d[i]) % q for i in range(n)) == tuple(y): return k
        return None
    def Pvec(self, y, v):
        F, q, n = self.F, self.r.q, self.r.n; out = {}
        for (z, j), a in v.items():
            if j not in self.blur:
                if self.cur(z) == tuple(y): out = vadd(F, out, {(z, j): a})
                continue
            w, d = self.blur[j]; z0, m = self.grp[j][z]; k = self.label_k(j, z0, y)
            if k is None: continue
            for mp in range(q):
                zp = tuple((z0[i] + mp * w[i]) % q for i in range(2 * n))
                coef = F.scal(Fr(1, q), F.z(k * (mp - m)))
                out = vadd(F, out, {(zp, j): F.mul(coef, a)})
        return out
    def Q(self, t, y, v): return self.U(self.Pvec(y, self.U(v, t)), -t)
    def diag(self, t, y, x):
        """<x,0| U^{-t} P_y U^t |x,0>"""
        F = self.F; v = self.Q(t, y, {(x, 0): F.one}); a = v.get((x, 0), F.zero)
        assert F.isrational(a); return a[0]
    def check_pvm(self):
        """PVM on every block: for each blurred sector, the groups partition V, all members of a
        group carry the same label coset, and the q x q Fourier blocks are Hermitian, idempotent,
        mutually orthogonal and complete (exact)."""
        F, q, n = self.F, self.r.q, self.r.n
        B = [[[F.scal(Fr(1, q), F.z(k * (mp - m))) for mp in range(q)] for m in range(q)] for k in range(q)]
        from cyclo import mmul, madd, mdag, meq, mzeros, meye
        ok = all(meq(F, B[k], mdag(F, B[k])) for k in range(q))
        ok &= all(meq(F, mmul(F, B[k], B[kp]), B[k] if k == kp else mzeros(F, q, q)) for k in range(q) for kp in range(q))
        tot = mzeros(F, q, q)
        for k in range(q): tot = madd(F, tot, B[k])
        ok &= meq(F, tot, meye(F, q))
        for j, (w, d) in self.blur.items():
            groups = {}
            for z, (z0, m) in self.grp[j].items(): groups.setdefault(z0, set()).add(m)
            ok &= all(len(ms) == q for ms in groups.values()) and sum(len(ms) for ms in groups.values()) == len(self.r.pts)
            # and c(w) must lie in <d> so that every member's current value is among the labels
            cw = tuple(w[n + i] for i in range(n))
            ok &= any(all((cw[i] - s * d[i]) % q == 0 for i in range(n)) for s in range(q))
        return ok

def single_site_preps(r):
    n, q = r.n, r.q
    for i in range(n):
        rest_sites = [s for s in range(n) if s != i]
        for vals in itertools.product(itertools.product(range(q), repeat=2), repeat=n - 1):
            yield ((i,), dict(zip(rest_sites, vals)))

def check_i(model, times, all_preps=False):
    """DQ (i) for the classical states rho_c = |F_c|^{-1} sum_{x in F_c} |x,0><x,0|.
    Returns (ok, number of (preparation, t) pairs). By linearity, single-site preparations
    imply every preparation (each fibre is a disjoint union of single-site fibres)."""
    r = model.r; q, n = r.q, r.n
    # diagonals: U^t|x,0> = |M^t x, t mod N>, and P_y's diagonal from the block formula
    def diag_all(x, t):
        z = r.step(x, t); j = t % model.N; F = model.F; out = {}
        if j not in model.blur:
            out[model.cur(z)] = Fr(1); return out
        w, d = model.blur[j]; z0, m = model.grp[j][z]; c0 = model.cur(z0)
        for k in range(q):
            y = tuple((c0[i] + k * d[i]) % q for i in range(n))
            out[y] = Fr(1, q)  # (1/q) z^{k(m-m)}
        return out
    # spot-check the shortcut against the explicit operator on a sample
    import random
    rnd = random.Random(1)
    for _ in range(40):
        x = rnd.choice(r.pts); t = rnd.choice(list(times)); y = tuple(rnd.randrange(q) for _ in range(n))
        da = diag_all(x, t)
        assert model.diag(t, y, x) == da.get(y, 0)
    preps = r.preps() if all_preps else list(single_site_preps(r))
    ok = True; cnt = 0
    for prep in preps:
        fib = r.fibre(prep) if all_preps else _fib_fast(r, prep)
        for t in times:
            law = r.law(fib, t)
            acc = {}
            for x in fib:
                for y, v in diag_all(x, t).items(): acc[y] = acc.get(y, 0) + v
            born = {y: v / len(fib) for y, v in acc.items() if v != 0}
            ok &= born == law; cnt += 1
    return ok, cnt

def _fib_fast(r, prep):
    (i,), rest = prep; n, q = r.n, r.q; out = []
    for a in range(q):
        for b in range(q):
            x = [0] * (2 * n)
            for s, (pv, cv) in rest.items(): x[s] = pv; x[n + s] = cv
            x[i] = a; x[n + i] = b; out.append(tuple(x))
    return out

def commutator_vec(model, s, t, y, yp, v):
    F = model.F
    ab = model.Q(s, y, model.Q(t, yp, v)); ba = model.Q(t, yp, model.Q(s, y, v))
    return vadd(F, ab, {k: F.neg(a) for k, a in ba.items()})

def _orth(r, pa, pb):
    """orthogonality forced by deterministic readouts: some readable functional at t=0 or
    t=P-1 (c_k or p_k) is fixed on both fibres with different values"""
    n = r.n; (ia,), ra = pa; (ib,), rb = pb
    for k in range(n):
        if k in ra and k in rb and ra[k] != rb[k]: return True
    return False

if __name__ == "__main__":
    print("== l_t = intersection of site images under (0|I)M^t, dimension per t = 0..P-1")
    for q in (3, 5):
        for L in (2, 3, 4, 5):
            r = Ring(q, L)
            dims = [len(ell(r, t)) for t in range(r.P)]
            print(f"q={q} L={L} P={r.P} dim l_t: {dims}  all zero: {all(d == 0 for d in dims)}")

    print("== literal DQ: window-artefact model, N = P+1, sector P blurred along p_0")
    for (q, L) in ((3, 3), (3, 4)):
        r = Ring(q, L); n = L
        w = tuple(int(i == 0) for i in range(2 * n)); d = tuple(int(i == 0) for i in range(n))
        mdl = ClockModel(r, r.P + 1, {r.P: (w, d)})
        okp = mdl.check_pvm()
        oki, cnt = check_i(mdl, range(r.P), all_preps=(L == 3))
        x = tuple([0] * (2 * n)); F = mdl.F
        v = mdl.U({(x, 0): F.one}, r.P - 1)  # a vector of K: U^{P-1} |x,0>
        found = None
        for y in itertools.product(range(q), repeat=n):
            for yp in itertools.product(range(q), repeat=n):
                c = commutator_vec(mdl, 0, 1, y, yp, v)
                if c: found = (y, yp, len(c)); break
            if found: break
        print(f"q={q} L={L}: PVM blocks exact: {okp}; DQ (i) for t=0..P-1: {oki} ({cnt} (preparation,t) pairs, "
              f"{'all preparations' if L == 3 else 'single-site preparations; the rest by linearity'}); "
              f"DQ (ii) by construction; [Q_0(y),Q_1(y')] U^(P-1)|0,0> != 0 at (y,y')={found[:2]}")

    print("== all-times variant: clock model N = P, Fourier PVM on sectors with l_t != 0")
    for (q, L) in ((3, 3), (5, 3), (3, 5)):
        r = Ring(q, L); n = L; blur = {}
        for t in range(r.P):
            lt = ell(r, t)
            if not lt: continue
            dvec = tuple(lt[0])
            # z-space direction w with c(w) in l_t, and x-space direction M^{-t} w with nonzero c-part
            Mi = r.Mt[r.P - t]
            for w in itertools.product(range(q), repeat=2 * n):
                if not any(w): continue
                cw = w[n:]
                if not any(all((cw[i] - s * dvec[i]) % q == 0 for i in range(n)) for s in range(q)): continue
                u = tuple(sum(Mi[i][k] * w[k] for k in range(2 * n)) % q for i in range(2 * n))
                if any(u[n:]): break
            blur[t] = (w, dvec)
        mdl = ClockModel(r, r.P, blur)
        okp = mdl.check_pvm()
        oki, cnt = check_i(mdl, range(2 * r.P), all_preps=(q, L) == (3, 3))
        tb = min(blur); x = tuple([0] * (2 * n)); F = mdl.F; v = {(x, 0): F.one}
        found = None
        for y in itertools.product(range(q), repeat=n):
            for yp in itertools.product(range(q), repeat=n):
                c = commutator_vec(mdl, 0, tb, y, yp, v)
                if c: found = (y, yp); break
            if found: break
        print(f"q={q} L={L}: blurred times {sorted(blur)}; PVM blocks exact: {okp}; DQ (i) for t=0..2P-1: {oki} "
              f"({cnt} pairs, {'all preparations' if (q, L) == (3, 3) else 'single-site preparations; the rest by linearity'}); "
              f"U^P = I; [Q_0(y), Q_{tb}(y')] |0,0> != 0 at (y,y')={found}; |0,0> lies in S")

    print("== support bound at q=3, L=3")
    r = Ring(3, 3); n = 3
    ss = list(single_site_preps(r)); fibs = [frozenset(_fib_fast(r, p)) for p in ss]
    # forced orthogonality <=> disjoint fibres (n >= 3); a partition by one free site gives a clique
    part = [f for p, f in zip(ss, fibs) if p[0] == (0,)]
    disjoint = all(not (a & b) for a, b in itertools.combinations(part, 2))
    forced = all((not (fa & fb)) == _orth(r, pa, pb) for (pa, fa), (pb, fb) in itertools.combinations(list(zip(ss, fibs))[:120], 2))
    print(f"single-site preparations: {len(ss)}; the {len(part)} fibres free at site 0 are pairwise disjoint: {disjoint}; "
          f"clique bound dim K >= {len(part)} = |V|/q^2 (maximal: disjoint q^2-sets in |V| = {len(r.pts)} points); "
          f"on the first 120 preparations, forced orthogonality coincides with disjoint fibres: {forced}")
