"""BLOCK-TYP control checks (standard library only, deterministic).

Run: python3 checks.py > checks_output.txt
Exact checks use fractions.Fraction; lines marked [num] use floating point
and are illustrative consistency checks only.
"""
import itertools
import math
import random
from fractions import Fraction as Fr

random.seed(20261206)


# ---------- lattice helpers (d = 3 torus) ----------
def sites(L):
    return list(itertools.product(range(L), repeat=3))


def nbrs(p, L):
    x, y, z = p
    return [((x + 1) % L, y, z), ((x - 1) % L, y, z), (x, (y + 1) % L, z),
            (x, (y - 1) % L, z), (x, y, (z + 1) % L), (x, y, (z - 1) % L)]


def G(s):  # R_q / RZ deviation rule
    return (s + 1) // 3


def Gp(s):  # biased rounding of control (b)
    return s // 3


def r(s):
    return Fr(G(s)) - Fr(s, 3)


def blocksum(y, L, b):
    M = L // b
    n = {I: 0 for I in sites(M)}
    for p, v in y.items():
        n[(p[0] // b, p[1] // b, p[2] // b)] += v
    return n


def lapB(n, M):
    return {I: sum(n[J] for J in nbrs(I, M)) - 6 * n[I] for I in n}


def step(y0, y1, L, g=G):
    return {p: g(sum(y1[q] for q in nbrs(p, L))) - y0[p] for p in y1}


def out(*a):
    print(*a)


# ---------- C1: corollary (Q), every rule ----------
def check_Q():
    ok = True
    hits = 0
    for b, M in ((3, 2), (3, 3), (4, 2)):
        L = b * M
        for trial in range(6):
            y0 = {p: random.randint(-3, 3) for p in sites(L)}
            y1 = {p: random.randint(-3, 3) for p in sites(L)}
            # an arbitrary integer rule: random table on the neighbour sum
            table = {s: random.randint(-9, 9) for s in range(-18, 19)}
            y2 = {p: table[sum(y1[q] for q in nbrs(p, L))] - y0[p] for p in y1}
            n0, n1, n2 = (blocksum(v, L, b) for v in (y0, y1, y2))
            lb = lapB(n1, M)
            for I in n1:
                sI = Fr(lb[I], 3 * b ** 5)
                D = Fr(n2[I] - 2 * n1[I] + n0[I], b ** 3) - sI
                # D + s_I in b^-3 Z
                if ((D + sI) * b ** 3).denominator != 1:
                    ok = False
                if abs(lb[I]) * 2 < 3 * b * b:
                    hits += 1
                    if abs(D) < abs(sI):
                        ok = False
    out("C1 (Q) lattice membership and |D_I| >= |s_I| on", hits, "qualifying blocks:", "PASS" if ok else "FAIL")
    return ok


# ---------- C1b: (Q) quantitative bound on a profile instance [num] ----------
def check_Q_bound():
    # block field n_I = round(N g(eps I)), g(x) = sin(x1) + 0.5 sin(x2) on a block torus of side M,
    # eps = 2 pi / M. Bound: RMS(Delta_B n)/(3 N eps^2) >= (a - c/(2N)) / (3 RMS(g)).
    ok = True
    rows = []
    for M, N in ((24, 40), (24, 400), (48, 400), (48, 4000)):
        eps = 2 * math.pi / M
        g = {I: math.sin(eps * I[0]) + 0.5 * math.sin(eps * I[1]) for I in sites(M)}
        n = {I: math.floor(N * g[I] + 0.5) for I in g}
        ln = lapB(n, M)
        lg = {I: sum(g[J] for J in nbrs(I, M)) - 6 * g[I] for I in g}
        nb = len(g)
        rms = lambda f: math.sqrt(sum(v * v for v in f.values()) / nb)
        a = sum(sum((g[J] - g[I]) ** 2 for J in nbrs(I, M)[0::2]) for I in g) / nb / eps ** 2
        c = sum(abs(v) for v in lg.values()) / nb / eps ** 2
        lhs = rms(ln) / (3 * N * eps ** 2)
        rhs = (a - c / (2 * N)) / (3 * rms(g))
        rows.append((M, N, round(lhs, 4), round(rhs, 4)))
        ok &= lhs >= rhs
    out("C1b [num] (Q) summation-by-parts bound eta_RMS >= (a - c/2N)/(3 RMS g):", rows, "PASS" if ok else "FAIL")
    return ok


# ---------- C2: witness (W) ----------
def check_W():
    ok = True
    vals = []
    for b in (2, 3, 4, 5):
        M = 3  # torus side L = 3b, a multiple of 3
        L = b * M
        k = {p: random.randint(-4, 4) for p in sites(L)}
        y1 = {p: 3 * k[p] + (2 if p[0] % 3 == 0 else 0) for p in k}
        y0 = {p: random.randint(-6, 6) for p in k}
        if any(sum(y1[q] for q in nbrs(p, L)) % 3 != 2 for p in y1):
            ok = False
        y2 = step(y0, y1, L)
        n0, n1, n2 = (blocksum(v, L, b) for v in (y0, y1, y2))
        lb = lapB(n1, M)
        D = [Fr(n2[I] - 2 * n1[I] + n0[I], b ** 3) - Fr(lb[I], 3 * b ** 5) for I in n1]
        mean = sum(D) / len(D)
        vals.append((b, str(mean)))
        ok &= mean == Fr(1, 3)
    out("C2 (W) block mean of D equals 1/3 exactly:", vals, "PASS" if ok else "FAIL")
    return ok


# ---------- C3: first-step bias beta_1 ----------
def rnum(j):
    return [Fr(0), Fr(-1, 3), Fr(1, 3)][j % 3]


def beta1(f):
    return sum(math.comb(6, j) * f ** j * (1 - f) ** (6 - j) * rnum(j) for j in range(7))


def zpow6(f):
    # (1 - f + f w)^6 in Z[w] as a + b w, w^2 = -1 - w; Im = b*sqrt(3)/2
    a, bb = Fr(1), Fr(0)
    za, zb = 1 - f, f
    for _ in range(6):
        a, bb = a * za - bb * zb, a * zb + bb * za - bb * zb
    return a, bb


def hyp_bias(B3, k):
    # interior site: six neighbours in a block of B3 sites with exactly k ones (w = 1)
    tot = math.comb(B3, k)
    return sum(Fr(math.comb(6, j) * math.comb(B3 - 6, k - j), tot) * rnum(j)
               for j in range(0, 7) if 0 <= k - j <= B3 - 6)


def check_beta():
    ok = True
    for f in (Fr(1, 8), Fr(1, 4), Fr(1, 3), Fr(3, 8), Fr(1, 2), Fr(5, 8), Fr(3, 4)):
        a, bb = zpow6(f)
        alt = -Fr(2, 3) * bb / 2 * 1  # -(2/(3 sqrt3)) * (bb sqrt3/2) = -bb/3
        alt = -bb / 3
        ok &= beta1(f) == alt
        ok &= beta1(1 - f) == -beta1(f)
    rows = [(str(f), str(beta1(f)), round(float(beta1(f)), 5)) for f in (Fr(1, 8), Fr(1, 4), Fr(3, 8), Fr(1, 2))]
    out("C3a beta_1(f) = -(2/(3 sqrt 3)) Im (1-f+f w)^6 and odd about f = 1/2, exact:", "PASS" if ok else "FAIL")
    out("C3a values (f, beta_1, float):", rows)
    # finite-b convergence at f = 1/4 (k = round(b^3/4))
    conv = []
    for b in (3, 4, 6, 8, 12, 16):
        B3 = b ** 3
        k = (B3 + 2) // 4
        hb = hyp_bias(B3, k)
        conv.append((b, round(float(hb), 6), round(float(beta1(Fr(k, B3))), 6)))
    out("C3b interior-site exact hypergeometric bias vs beta_1(k/b^3):", conv)
    # zeros of beta_1 on (0,1): sign changes on a fine rational grid
    grid = [Fr(i, 960) for i in range(1, 960)]
    vals = [beta1(f) for f in grid]
    zeros = [str(f) for f, v in zip(grid, vals) if v == 0]
    out("C3c beta_1 exact zeros on the grid i/960, 0 < i < 960:", zeros)
    fac = all(beta1(f) == f * (1 - f) * (2 * f - 1) * (3 * f - 1) * (3 * f - 2) for f in [Fr(i, 97) for i in range(98)])
    ok &= fac
    out("C3e beta_1(f) = f(1-f)(2f-1)(3f-1)(3f-2) at f = i/97 (degree-5 identity, 98 points):", "PASS" if fac else "FAIL")
    return ok


# ---------- C3d: E D_I(1) identity, Monte Carlo [num] ----------
def check_ED1():
    # w = 1, b = 3, block torus M = 3, fractional block values; compare the empirical mean of D_I(1)
    # with (b-1) Delta_B n /(3 b^5) + avg_i E r(S_i), the latter computed exactly.
    b, M = 3, 3
    L = b * M
    B3 = b ** 3
    blocks = sites(M)
    mI = {I: random.randint(-2, 2) for I in blocks}
    kI = {I: random.randint(5, 22) for I in blocks}
    n1 = {I: B3 * mI[I] + kI[I] for I in blocks}
    lb = lapB(n1, M)
    members = {I: [p for p in sites(L) if (p[0] // b, p[1] // b, p[2] // b) == I] for I in blocks}
    blk = lambda p: (p[0] // b, p[1] // b, p[2] // b)

    # exact E r(S_i): distribution of S_i = sum over neighbours, grouped by block (hypergeometric each)
    def site_Er(p):
        cnt = {}
        for q in nbrs(p, L):
            cnt[blk(q)] = cnt.get(blk(q), 0) + 1
        dist = {0: Fr(1)}
        base = 0
        for J, c in cnt.items():
            base += c * mI[J]
            tot = math.comb(B3, kI[J])
            h = {j: Fr(math.comb(c, j) * math.comb(B3 - c, kI[J] - j), tot) for j in range(c + 1)
                 if 0 <= kI[J] - j <= B3 - c}
            nd = {}
            for s, ps in dist.items():
                for j, pj in h.items():
                    nd[s + j] = nd.get(s + j, 0) + ps * pj
            dist = nd
        return sum(ps * r(base + s) for s, ps in dist.items())

    pred = {I: Fr((b - 1) * lb[I], 3 * b ** 5) + sum(site_Er(p) for p in members[I]) / B3 for I in blocks}
    acc = {I: 0.0 for I in blocks}
    R = 3000
    n0 = {I: 0 for I in blocks}
    for _ in range(R):
        y1 = {}
        for I in blocks:
            ones = set(random.sample(range(B3), kI[I]))
            for t, p in enumerate(members[I]):
                y1[p] = mI[I] + (1 if t in ones else 0)
        y0 = {p: 0 for p in y1}
        y2 = step(y0, y1, L)
        n2 = blocksum(y2, L, b)
        for I in blocks:
            acc[I] += float(Fr(n2[I] - 2 * n1[I] + n0[I], B3) - Fr(lb[I], 3 * b ** 5))
    err = max(abs(acc[I] / R - float(pred[I])) for I in blocks)
    out("C3d [num] E D_I(1) identity, 3000 samples, max |empirical - exact prediction| =", round(err, 4),
        "(sampling s.e. about", round(0.25 / math.sqrt(R), 4), ")", "PASS" if err < 0.03 else "FAIL")
    return err < 0.03


# ---------- C4: beta_w for w >= 2 [num] ----------
def beta_w(w, f):
    vs = list(range(-w + 1, w + 1))
    lo, hi = -60.0, 60.0
    for _ in range(200):
        lam = (lo + hi) / 2
        wt = [math.exp(lam * v) for v in vs]
        mu = sum(v * x for v, x in zip(vs, wt)) / sum(wt)
        if mu < f:
            lo = lam
        else:
            hi = lam
    wt = [math.exp(lam * v) for v in vs]
    Z = sum(wt)
    om = complex(-0.5, math.sqrt(3) / 2)
    h = sum(x * om ** v for v, x in zip(vs, wt)) / Z
    return -(2 / (3 * math.sqrt(3))) * (h ** 6).imag


def beta_lam(w, lam):
    vs = list(range(-w + 1, w + 1))
    wt = [math.exp(lam * v) for v in vs]
    om = complex(-0.5, math.sqrt(3) / 2)
    h = sum(x * om ** v for v, x in zip(vs, wt)) / sum(wt)
    return -(2 / (3 * math.sqrt(3))) * (h ** 6).imag


def check_betaw():
    rows = []
    for w in (1, 2, 3, 4, 5, 6):
        rows.append((w, ["%.3e" % beta_w(w, f) for f in (0.1, 0.25, 0.4, 0.6, 0.75, 0.9)]))
    out("C4 [num] beta_w(f) at f = 0.1, 0.25, 0.4, 0.6, 0.75, 0.9:", rows)
    tail = [(w, "%.4e" % beta_lam(w, -8.0), "%.4e" % (-2 * math.exp(-8.0))) for w in (1, 2, 3, 4, 5, 6)]
    out("C4 [num] beta as a function of the tilt at lambda = -8 (expansion -2 e^lambda):", tail)
    ok = abs(beta_w(1, 0.25) - float(beta1(Fr(1, 4)))) < 1e-9
    out("C4 [num] tilt solver reproduces exact beta_1(1/4):", "PASS" if ok else "FAIL")
    return ok


# ---------- C5: control (b), G' bias ----------
def check_Gp():
    ok = True
    rows = []
    for f in (Fr(1, 8), Fr(1, 4), Fr(1, 2), Fr(3, 4)):
        e = sum(math.comb(6, j) * f ** j * (1 - f) ** (6 - j) * Fr(-(j % 3), 3) for j in range(7))
        rows.append((str(f), round(float(e), 5)))
        ok &= e < 0
    out("C5 control (b): G' first-step residual mean under the w = 1 limit law, all < 0:", rows, "PASS" if ok else "FAIL")
    return ok


# ---------- C6: Duhamel identities (site and block), exact ----------
def check_duhamel():
    b, M = 2, 3
    L = b * M
    S = sites(L)
    y = [{p: random.randint(-5, 5) for p in S}, {p: random.randint(-5, 5) for p in S}]
    Tn = 7
    for t in range(1, Tn):
        y.append(step(y[t - 1], y[t], L))
    Lop = lambda u: {p: sum(u[q] for q in nbrs(p, L)) * Fr(1, 3) for p in u}
    # site: y(t) = ylin(t) + sum_s U_{t-1-s} r(s)
    ylin = [{p: Fr(v) for p, v in y[0].items()}, {p: Fr(v) for p, v in y[1].items()}]
    e = [{p: Fr(0) for p in S}, {p: Fr(0) for p in S}]
    ok = True
    for t in range(1, Tn):
        lu = Lop(ylin[t])
        ylin.append({p: lu[p] - ylin[t - 1][p] for p in S})
        rr = {p: r(sum(y[t][q] for q in nbrs(p, L))) for p in S}
        le = Lop(e[t])
        e.append({p: le[p] - e[t - 1][p] + rr[p] for p in S})
        ok &= all(y[t + 1][p] == ylin[t + 1][p] + e[t + 1][p] for p in S)
    # block: e_B(t+1) = L_B e_B(t) - e_B(t-1) + D(t), e_B = phi - phi_lin
    phi = [{I: Fr(v, b ** 3) for I, v in blocksum(yy, L, b).items()} for yy in y]
    LB = lambda u: {I: 2 * u[I] + Fr(1, 3 * b * b) * (sum(u[J] for J in nbrs(I, M)) - 6 * u[I]) for I in u}
    pl = [phi[0], phi[1]]
    for t in range(1, Tn):
        lu = LB(pl[t])
        pl.append({I: lu[I] - pl[t - 1][I] for I in lu})
    eb = [{I: phi[t][I] - pl[t][I] for I in phi[0]} for t in range(Tn + 1)]
    for t in range(1, Tn):
        lu = LB(phi[t])
        D = {I: phi[t + 1][I] - lu[I] + phi[t - 1][I] for I in lu}
        le = LB(eb[t])
        ok &= all(eb[t + 1][I] == le[I] - eb[t - 1][I] + D[I] for I in D)
    out("C6 exact site and block Duhamel identities over", Tn, "RZ steps:", "PASS" if ok else "FAIL")
    return ok


# ---------- C7: control (a), surrogate accumulation, exact second moment ----------
def check_surrogate():
    # independent residuals, variance v = 2/27; E|block-0 average of e(t)|^2
    #   = v * sum_{n=0}^{t-2} || U_n(L/2) (b^-3 1_{B_0}) ||^2   (exact rationals)
    v = Fr(2, 27)
    rows = []
    for b, L in ((2, 12), (3, 12), (4, 12)):
        S = sites(L)
        Lop = lambda u: {p: sum(u[q] for q in nbrs(p, L)) * Fr(1, 3) for p in u}
        u0 = {p: (Fr(1, b ** 3) if max(p) < b else Fr(0)) for p in S}
        um, uc = {p: Fr(0) for p in S}, u0
        acc = Fr(0)
        series = []
        for n in range(0, 18):
            acc += sum(x * x for x in uc.values())
            if n + 2 in (6, 10, 14, 18, 19):
                series.append((n + 2, round(float(v * acc), 6)))
            lu = Lop(uc)
            um, uc = uc, {p: lu[p] - um[p] for p in S}
        rows.append((b, series))
    out("C7 control (a) exact E RMS^2 of the block-averaged surrogate error, (b, [(t, value)]):")
    for row in rows:
        out("   ", row)
    # Fourier cross-check [num]: same quantity from v * (1/V) sum_k |K(k)|^2 sum_n U_n(cos w)^2
    b, L, t = 2, 12, 14
    tot = 0.0
    for m in sites(L):
        k = [2 * math.pi * mm / L for mm in m]
        K = 1.0
        for kj in k:
            K *= (sum(math.cos(kj * a) for a in range(b)) ** 2 + sum(math.sin(kj * a) for a in range(b)) ** 2) / b ** 2
        c = sum(math.cos(kj) for kj in k) / 3
        u_m, u_c = 0.0, 1.0
        s2 = 0.0
        for n in range(0, t - 1):
            s2 += u_c * u_c
            u_m, u_c = u_c, 2 * c * u_c - u_m
        tot += K * s2
    four = float(v) * tot / L ** 3
    out("C7 [num] Fourier formula at b = 2, L = 12, t = 14:", round(four, 6))
    return True


if __name__ == "__main__":
    res = [check_Q(), check_Q_bound(), check_W(), check_beta(), check_ED1(), check_betaw(), check_Gp(),
           check_duhamel(), check_surrogate()]
    out("ALL CONTROLS", "GREEN" if all(res) else "NOT GREEN")
