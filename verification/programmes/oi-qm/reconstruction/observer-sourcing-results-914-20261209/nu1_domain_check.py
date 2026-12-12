"""NU-1 domain, threshold and verdict check (#1860). Deterministic; mpmath and sympy only.
Run from the repository root:
  python3 verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/nu1_domain_check.py"""
import json, math, sympy as sp
from mpmath import mp, iv, mpf, matrix, expm, sqrt, pi, acos, sin, cos
mp.dps = 50; iv.dps = 40
def tbm(c): return [[c.sqrt(2)/c.sqrt(3), 1/c.sqrt(3), 0*c.sqrt(1)], [-1/c.sqrt(6), 1/c.sqrt(3), -1/c.sqrt(2)],
                    [-1/c.sqrt(6), 1/c.sqrt(3), 1/c.sqrt(2)]]
def gen(c, lam, b12, b13, b23, E=(0, 0, 0)):  # lam*A1 + lam^2*A2 + E, (E_ij)_kl = d_ik d_jl - d_il d_jk
    a = {(0, 1): lam*c.sqrt(2)/3 + lam**2*b12 + E[0], (0, 2): -lam*c.sqrt(2)/3 + lam**2*b13 + E[1], (1, 2): lam**2*b23 + E[2]}
    G = [[0*lam]*3 for _ in range(3)]
    for (i, j), v in a.items(): G[i][j] = v; G[j][i] = -v
    return G
def mul(A, B): return [[sum((A[i][k]*B[k][j] for k in range(3)), 0*A[0][0]) for j in range(3)] for i in range(3)]
def iexp(G, N=24):  # rigorous interval exponential: Taylor sum plus entrywise tail bound via Frobenius norm
    S = [[iv.mpf(int(i == j)) for j in range(3)] for i in range(3)]; T = [r[:] for r in S]
    for k in range(1, N+1): T = [[x/k for x in r] for r in mul(T, G)]; S = [[S[i][j]+T[i][j] for j in range(3)] for i in range(3)]
    mu = iv.sqrt(sum(x**2 for r in G for x in r)).b; assert mu < N/2
    tail = (iv.mpf(mu)**(N+1)/math.factorial(N+1)*2).b; e = iv.mpf([-tail, tail])
    return [[x+e for x in r] for r in S]
def obs(c, V):  # U = V^T U_TBM; returns Q=(1-z)r, w=1-z, z, x, y
    Ut = tbm(c); U = [[sum(V[k][i]*Ut[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
    e2, e3, m3 = U[0][1]**2, U[0][2]**2, U[1][2]**2; w = 1 - e3
    return 2*e2 + m3 + (e3 - 1)*7/6, w, e3, e2/w, m3/w
def mobs(lam, b12, b13, b23, E=(0, 0, 0)):
    V = expm(matrix(gen(mp, lam, b12, b13, b23, E))); o = obs(mp, [[V[i, j] for j in range(3)] for i in range(3)])
    return o[0]/o[1], o[2], o[3]
L0 = 1/(pi*sqrt(2)); out = {}; ctl = {}
R = lambda x: mp.make_mpf(x._mpi_[0]) if hasattr(x, '_mpi_') else mpf(x); N = lambda x, n=8: mp.nstr(R(x), n)
D = lambda x, k, up: mp.nstr((mp.ceil if up else mp.floor)(R(x)*10**k)/10**k, k + 2)  # directed rounding at k decimals
# N0: symbolic second-order coefficient of r
l, p, q, t = sp.symbols('l b12 b13 b23'); M = sp.Matrix(gen(sp, l, p, q, t)); V = sp.eye(3) + M + M*M/2
Q_, w_, *_ = obs(sp, V.tolist()); ser = sp.series(Q_/w_, l, 0, 3).removeO()
out['N0_r_coeffs'] = [str(sp.simplify(ser.coeff(l, k))) for k in range(3)]
ctl['N0'] = sp.simplify(ser.coeff(l, 2) - (t - sp.Rational(4, 3)*(p + q))) == 0 and ser.coeff(l, 0) == 0 and ser.coeff(l, 1) == 0
# C1: A1-only exponential
r1, z1, x1 = mobs(L0, 0, 0, 0); al = 2*L0/3
ctl['C1'] = abs(r1) < mpf(10)**-45 and abs((1 - z1) - cos(al)**2) < mpf(10)**-45 and abs(x1*(1 - z1) - cos(al)**2/3) < mpf(10)**-45
out['C1_abs_r'] = mp.nstr(abs(r1), 3)
# C2: b23=1, b12+b13=0 -> r/lam^2 -> 1
c2 = [mobs(mpf(10)**-k, 0, 0, 1)[0]/mpf(10)**(-2*k) - 1 for k in (2, 3, 4)]
ctl['C2'] = abs(c2[0]) > abs(c2[1]) > abs(c2[2]) and abs(c2[2]) < mpf(10)**-3; out['C2_dev'] = [mp.nstr(v, 4) for v in c2]
# C6: Juno 3.5 shift of sin^2 theta12 over -0.5<=d<=1 under Conditions 1 and 2
dom = lambda d: ((mpf(3)/4 + d)/2, (mpf(3)/4 - d)/2, 1)
pts = [mobs(L0, *dom(mpf(k)/200 - mpf(1)/2)) for k in range(301)]; sh = [o[2] - (mpf(1)/3 - 1/(4*pi**2)) for o in pts]
out['grid_inner'] = {'r': [N(min(o[0] for o in pts)), N(max(o[0] for o in pts))], 'z': [N(min(o[1] for o in pts)), N(max(o[1] for o in pts))]}
out['C6_shift'] = [mp.nstr(min(sh), 6), mp.nstr(max(sh), 6)]
ctl['C6'] = mp.nstr(min(sh), 2) == '0.0032' and mp.nstr(max(sh), 2) == '0.0044'
# C5: TM1 from the column parametrization U_TBM.R23(th,delta), independent of the beta/S formulas
beta = lambda z: 4*z/(3*(1 - z)); S = lambda z: sqrt(2*z*(1 - 3*z))/(1 - z); c5 = []
for z in (mpf('0.02'), mpf('0.1'), mpf(9)/35):
    s_ = sqrt(3*z); c_ = sqrt(1 - 3*z); ys = []
    for k in range(721):
        dl = 2*pi*k/720; ue3 = s_/sqrt(3); um3 = -c_/sqrt(2) + sqrt(mpf(1)/3)*s_*mp.exp(-1j*dl)  # (mu,3) of TBM.R23
        ys.append(abs(um3)**2/(1 - abs(ue3)**2)); xt = (c_**2/3)/(1 - s_**2/3)
    c5 += [abs(xt - (1 - 3*z)/(3*(1 - z))) < 1e-40, abs(max(ys) - mpf(1)/2 - S(z)) < 1e-40, abs(min(ys) - mpf(1)/2 + S(z)) < 1e-40]
zz = sp.Rational(9, 35); ctl['C5'] = all(c5) and sp.simplify(4*zz/(3*(1-zz)) - sp.sqrt(2*zz*(1-3*zz))/(1-zz)) == 0
# N3(i) exact witnesses of the lemma endpoints; C4 interpolation witness
Ut = sp.Matrix(tbm(sp)); wit = {}
for name, P in (('r=-7/6', sp.eye(3)), ('r=11/6', sp.Matrix([[0, 1, 0], [0, 0, 1], [1, 0, 0]]))):
    Vs = sp.simplify(Ut*P.T); Q_, w_, z_, *_ = obs(sp, Vs.tolist()); wit[name] = [str(sp.simplify(Q_/w_)), str(sp.simplify(Vs.det()))]
out['N3i_exact_witness_r_det'] = wit
Vs = matrix([[mpf(sp.N(x, 60)) for x in rw_] for rw_ in (Ut*sp.Matrix([[0, 1, 0], [0, 0, 1], [1, 0, 0]]).T).tolist()]); th = acos(((Vs[0, 0] + Vs[1, 1] + Vs[2, 2]) - 1)/2)
Ls = (Vs - Vs.T)*th/(2*sin(th)); A2h = dom(0); Ls = [[Ls[i, j] for j in range(3)] for i in range(3)]
G0 = gen(mp, L0, *A2h); Cm = [[(Ls[i][j] - G0[i][j])/L0**3 for j in range(3)] for i in range(3)]
def rC(lam):
    V = expm(matrix(gen(mp, lam, *A2h)) + matrix(Cm)*lam**3); o = obs(mp, [[V[i, j] for j in range(3)] for i in range(3)]); return o[0]/o[1]
c4 = [abs(rC(mpf(10)**-k))/mpf(10)**(-2*k) for k in (4, 5, 6)]
ctl['C4'] = abs(rC(L0) - mpf(11)/6) < mpf(10)**-40 and c4[0] > c4[1] > c4[2] and c4[2] < mpf(10)**-3
out['C4'] = {'rotation_angle': mp.nstr(th, 12), 'r_at_lam0': mp.nstr(rC(L0), 12), 'abs_r_over_lam2': [mp.nstr(v, 4) for v in c4]}
# N1(iii): H2 scale freedom, A2 = s*(3/8,3/8,1) (Condition 2 for every s)
rs = {str(s): mobs(L0, *(s*v for v in A2h))[0] for s in (-20, -10, -5, -2, -1, 0, 1, 2, 5, 10, 20)}
out['N1iii_r_of_s'] = {k: mp.nstr(v, 6) for k, v in rs.items()}
# N3(iii): rigorous finite-part enclosure on D12 = {lam0, b23=1, b12+b13=3/4, -1/2<=d<=1}, K subintervals
K = 1000; lamI = 1/(iv.pi*iv.sqrt(2)); enc = []
for k in range(K):
    d = iv.mpf([(iv.mpf(-1)/2 + iv.mpf(3*k)/(2*K)).a, (iv.mpf(-1)/2 + iv.mpf(3*(k+1))/(2*K)).b])
    Qk, wk, zk, *_ = obs(iv, iexp(gen(iv, lamI, (iv.mpf(3)/4 + d)/2, (iv.mpf(3)/4 - d)/2, iv.mpf(1)))); enc.append((Qk, wk, zk))
rlo = min((Q/w).a for Q, w, z in enc); rhi = max((Q/w).b for Q, w, z in enc)
zlo = min(z.a for *_, z in enc); zhi = max(z.b for *_, z in enc)
rlo, rhi, zlo, zhi = R(rlo), R(rhi), R(zlo), R(zhi)
out['finite_part'] = {'r': [D(rlo, 10, 0), D(rhi, 10, 1)], 'z': [D(zlo, 9, 0), D(zhi, 9, 1)], 'method': 'interval Taylor exponential, K=1000, rounded outward'}
B = iv.sqrt(iv.mpf(57)/32); rho = iv.mpf(2)/3*lamI + B*lamI**2
m_ = lambda eta: 1 - (rho + eta)**2
tpred = 25/(6*m_(0))*(4*iv.mpf(2)/3*B*lamI**3 + 2*B**2*lamI**4)
ctl['C3'] = -tpred.a < rlo and rhi < tpred.a; out['C3_band'] = N(tpred.b, 6)
Fm = lambda u: -2*u/3 - iv.sqrt(u*(1 - u)); Fp = lambda u: -2*u/3 + iv.sqrt(u*(1 - u)); tau = lambda z: 2*z/(1 - z)
def T_and_I(eta):
    eta = iv.mpf(eta); Lo, Hi = [], []
    for Q, w, z in enc:
        wb = iv.mpf(w.b) + 2*eta; qs = (iv.mpf(Q.a) - 25*eta/3, iv.mpf(Q.b) + 25*eta/3); ws = (iv.mpf(w.a) - 2*eta, wb if wb.b < 1 else iv.mpf(1))
        assert ws[0].a > 0; vals = [a/b for a in qs for b in ws]; Lo.append(min(v.a for v in vals)); Hi.append(max(v.b for v in vals))
    za = iv.mpf(zlo) - 2*eta; za = za if za.a > 0 else iv.mpf(0); zb = iv.mpf(zhi) + 2*eta; ta, tb = tau(za), tau(zb)
    c1 = iv.mpf(1)/2 + 1/iv.sqrt(13); c2 = iv.mpf(1)/2 - 1/iv.sqrt(13)
    cl = lambda c: ta if c.b < ta.a else (tb if c.a > tb.b else c)
    return min(Lo), max(Hi), (Fm(cl(c1)), -2*ta/3), (-2*tb/3, Fp(cl(c2)))
def dpos(eta):  # rigorous positivity of d- and d+
    L, U, Im, Ip = T_and_I(eta)
    return [L > I[1].b or I[0].a > U for I in (Im, Ip)]
def last_true(f, hi):
    lo = mpf(0)
    if not f(lo): return None
    for _ in range(40):
        mid = (lo + hi)/2; lo, hi = (mid, hi) if f(mid) else (lo, mid)
    return lo, hi
d0 = dpos(0); out['eta0'] = {'d_minus_pos': d0[0], 'd_plus_pos': d0[1], 'm': N(m_(0).a, 6)}
sm = last_true(lambda e: dpos(e)[0], mpf('0.05')); su = last_true(lambda e: all(dpos(e)), mpf('0.05'))
sl = last_true(lambda e: (iv.mpf(rlo) - 25*iv.mpf(e)/(3*m_(iv.mpf(e)))).a > T_and_I(e)[2][1].b, mpf('0.05'))  # plan form: r-range minus 25eta/(3m)
out['eta_suff'] = {'union': None if su is None else N(su[0]), 'lower_plan_form': D(sl[0], 12, 0), 'lower_quotient_form': D(sm[0], 12, 0), 'upper': None}
# eta_nec (lower branch): witness E along -grad r at the domain point minimizing r, refined over a direction grid
dlo = -mpf(1)/2; h = mpf(10)**-20; r0 = mobs(L0, *dom(dlo))[0]
gr = [(mobs(L0, *dom(dlo), E=tuple(h*(i == j) for j in range(3)))[0] - r0)/h for i in range(3)]
ng = sqrt(sum(g**2 for g in gr)); n0 = [-g/ng for g in gr]
um = lambda e: -2*tau(max(zlo - 2*e, mpf(0)))/3  # upper end of I- on the design range z(D)-2eta
def tmin(n):
    f = lambda e: mobs(L0, *dom(dlo), E=tuple(e*c for c in n))[0] > um(e); r = last_true(f, mpf('0.2')); return r[1]
best = (tmin(n0), n0)
for a in range(-2, 3):
    for b in range(-2, 3):
        v = [n0[0] + a*mpf('0.05'), n0[1] + b*mpf('0.05'), n0[2]]; nv = sqrt(sum(c**2 for c in v)); v = [c/nv for c in v]
        tv = tmin(v); best = min(best, (tv, v))
tw = mp.ceil(best[0]*10**6)/10**6; rw = mobs(L0, *dom(dlo), E=tuple(tw*c for c in best[1]))[0]
ctl['nec_witness'] = rw <= um(tw) and rw > T_and_I(tw)[2][0].b
out['eta_nec'] = {'union': 0, 'upper': 0, 'lower': [D(sm[0], 10, 0), N(tw)], 'witness_r': N(rw, 10), 'I_minus_upper': N(um(tw), 10), 'direction': [N(c, 10) for c in best[1]]}
# N5: sourcing booleans (from the N1/N2/N3(ii) records) and verdicts per hypothesis
src = {'H2': {'a_scale': False, 'b_difference': False, 'c_eta': False, 'd_lambda': 'condition (correction neglected)'},
       'H12': {'a_scale': False, 'b_difference': False, 'c_eta': False, 'd_lambda': 'condition (correction neglected)'}}
green = all(ctl.values()); out['controls'] = ctl
unresolved = []  # provenance items or lemma/certificate steps left open (N1, N2, N3 records): none
def verdict(s):
    if not green: return 'VOID (control failure)'
    if unresolved: return 'UNDECIDED'
    if not (s['a_scale'] and s['b_difference'] and s['c_eta'] and s['d_lambda']): return 'NEGATIVE (missing input)'
    if m_(0).a <= 0: return 'NEGATIVE (denominator)'
    return 'POSITIVE' if all(d0) else 'NEGATIVE (sourced but non-informative)'
out['verdict'] = {h: verdict(s) for h, s in src.items()}
out['verdict_if_condition1_passed'] = verdict(dict(src['H12'], a_scale=True))
print(json.dumps(out, indent=1, default=str))
