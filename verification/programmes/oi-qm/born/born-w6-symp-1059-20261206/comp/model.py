"""Shared setup: the additive wave rule on the ring, Weyl operators, Weil
operators and the commutation test. Exact arithmetic throughout."""
import itertools
from fractions import Fraction as Fr
from gf import ringA, Mmat, period, matmul as gmul, eye
from cyclo import Cyc
import sparse as S

class Ring:
    def __init__(self, q, L):
        self.q, self.n = q, L
        self.A = ringA(L, q); self.M = Mmat(self.A, q); self.P = period(self.M, q)
        n = L
        self.pts = list(itertools.product(range(q), repeat=2 * n))
        self.idx = {x: i for i, x in enumerate(self.pts)}
        self.Mt = [eye(2 * n)]
        for t in range(1, self.P + 1): self.Mt.append(gmul(self.Mt[-1], self.M, q))
        assert self.Mt[self.P] == eye(2 * n)
        # readable rows (0|I) M^t
        self.C = [[self.Mt[t][n + k] for k in range(n)] for t in range(self.P + 1)]
    def step(self, x, t=1):
        q = self.q; R = self.Mt[t % self.P]
        return tuple(sum(R[i][j] * x[j] for j in range(len(x))) % q for i in range(len(x)))
    def slice(self, x, t):
        q, n = self.q, self.n; R = self.C[t % self.P]
        return tuple(sum(R[k][j] * x[j] for j in range(2 * n)) % q for k in range(n))
    def preps(self):
        """fixed-rest preparations: (R, rest) with R a nonempty set of free sites,
        rest a dict site -> (p, c)."""
        n, q = self.n, self.q; out = []
        for r in range(1, n + 1):
            for R in itertools.combinations(range(n), r):
                rest_sites = [s for s in range(n) if s not in R]
                for vals in itertools.product(itertools.product(range(q), repeat=2), repeat=len(rest_sites)):
                    out.append((R, dict(zip(rest_sites, vals))))
        return out
    def fibre(self, prep):
        R, rest = prep; n = self.n
        return [x for x in self.pts if all((x[s], x[n + s]) == v for s, v in rest.items())]
    def law(self, fib, t):
        d = {}
        for x in fib:
            y = self.slice(x, t); d[y] = d.get(y, 0) + 1
        return {y: Fr(c, len(fib)) for y, c in d.items()}

class Weyl:
    """Weyl operators on C^{q^n} (basis: current values c), for the alternating
    form in which the p-functional of site k shifts the c-register pi[k]."""
    def __init__(self, ring, pi):
        self.r = ring; q, n = ring.q, ring.n; self.F = Cyc(q); self.pi = pi
        self.basis = list(itertools.product(range(q), repeat=n))
        self.bidx = {c: i for i, c in enumerate(self.basis)}
        self.h = pow(2, -1, q)
    def W(self, f):
        """f = (a_0..a_{n-1}, g_0..g_{n-1}); W(f)|c> = z^{h a'.g + g.c} |c + a'>
        with a'_{pi[k]} = a_k."""
        q, n, F = self.r.q, self.r.n, self.F
        a = [0] * n
        for k in range(n): a[self.pi[k]] = f[k] % q
        g = [f[n + k] % q for k in range(n)]
        ph0 = self.h * sum(a[k] * g[k] for k in range(n))
        Wm = {}
        for c in self.basis:
            c2 = tuple((c[k] + a[k]) % q for k in range(n))
            e = (ph0 + sum(g[k] * c[k] for k in range(n))) % q
            Wm.setdefault(self.bidx[c2], {})[self.bidx[c]] = F.z(e)
        return Wm
    def form(self, f, fp):
        """exponent w with W(f)W(fp) = z^w W(fp)W(f), computed from the matrices"""
        F = self.F; A = S.matmul(F, self.W(f), self.W(fp)); B = S.matmul(F, self.W(fp), self.W(f))
        for w in range(self.r.q):
            if S.mateq(F, A, S.matscal(F, F.z(w), B)): return w
        raise ValueError
    def weil(self):
        """U with W(f) U = U W(fM) for every functional f (so U^{-t} W(f) U^t = W(f M^t)),
        built as the twirl T = sum_h W(h) E W(hM)^dagger for a matrix unit E,
        then checked. Returns (U, Uinv)."""
        q, n, F = self.r.q, self.r.n, self.F; M = self.r.M; N = q ** n
        funcs = list(itertools.product(range(q), repeat=2 * n))
        def rowM(f): return tuple(sum(f[i] * M[i][j] for i in range(2 * n)) % q for j in range(2 * n))
        for e in range(N):
            E = {e: {e: F.one}}
            T = {}
            for h in funcs:
                T = S.matadd(F, T, S.matmul(F, S.matmul(F, self.W(h), E), S.matdag(F, self.W(rowM(h)))))
            if T: break
        TT = S.matmul(F, T, S.matdag(F, T))
        lam = TT[0][0]
        assert S.mateq(F, TT, S.matscal(F, lam, S.ident(F, N))) and F.isrational(lam) and lam[0] > 0
        Tinv = S.matscal(F, F.const(1 / lam[0]), S.matdag(F, T))
        for f in funcs:
            assert S.mateq(F, S.matmul(F, self.W(f), T), S.matmul(F, T, self.W(rowM(f))))
        return T, Tinv
    def readouts(self, U, Uinv):
        """Q[t][y] = U^{-t} P_y U^t, P_y = |y><y|, t = 0..P-1"""
        F = self.F; Q = []; Ut = S.ident(F, len(self.basis)); Uit = S.ident(F, len(self.basis))
        for t in range(self.r.P):
            Q.append({y: S.matmul(F, S.matmul(F, Uit, {self.bidx[y]: {self.bidx[y]: F.one}}), Ut) for y in self.basis})
            Ut = S.matmul(F, Ut, U); Uit = S.matmul(F, Uinv, Uit)
        return Q
    def stab_state(self, gens, vals):
        """projector onto the joint eigenspace W(g_i) = z^{v_i}, gens isotropic,
        normalised to trace 1"""
        q, F = self.r.q, self.F; rho = {}
        k = len(gens)
        for us in itertools.product(range(q), repeat=k):
            f = [sum(u * g[j] for u, g in zip(us, gens)) % q for j in range(2 * self.r.n)]
            ph = F.z(-sum(u * v for u, v in zip(us, vals)))
            rho = S.matadd(F, rho, S.matscal(F, ph, self.W(f)))
        rho = S.matscal(F, F.const(Fr(1, q ** k)), rho)
        tr = S.trace(F, rho)
        return S.matscal(F, F.inv(tr), rho)

def decompose(F, Qs, v, QT=None):
    out = {}
    for y, A in Qs.items():
        w = S.matvec(F, A, v, None if QT is None else QT[y])
        if w: out[y] = w
    return out

def commutation_test(F, Q, span, times=None):
    """returns None if [Q_s(y), Q_t(y')] v = 0 for all listed v, s, t, y, y';
    otherwise a witness (s, t, y, y', v index)."""
    times = range(len(Q)) if times is None else times
    QT = [{y: S.matT(F, A) for y, A in Qt.items()} for Qt in Q]
    for vi, v in enumerate(span):
        dec = {t: decompose(F, Q[t], v, QT[t]) for t in times}
        for s in times:
            for t in times:
                if t <= s: continue
                AB = {}  # A_y B_y' v
                for yp, w in dec[t].items():
                    for y, u in decompose(F, Q[s], w, QT[s]).items(): AB[(y, yp)] = u
                BA = {}
                for y, w in dec[s].items():
                    for yp, u in decompose(F, Q[t], w, QT[t]).items(): BA[(y, yp)] = u
                for key in set(AB) | set(BA):
                    if not S.veq(F, AB.get(key, {}), BA.get(key, {})):
                        return (s, t, key[0], key[1], vi)
    return None

def krylov(F, U, vecs, N):
    """spanning set of the smallest U-invariant subspace containing vecs, with its dimension"""
    from cyclo import rank
    UT = S.matT(F, U)
    basis = []
    def dense(v): return [v.get(i, F.zero) for i in range(N)]
    frontier = list(vecs); span = []
    r = 0
    while frontier:
        v = frontier.pop()
        if not v: continue
        r2 = rank(F, [dense(w) for w in span + [v]])
        if r2 > r:
            span.append(v); r = r2
            frontier.append(S.matvec(F, U, v, UT))
    return span, r
