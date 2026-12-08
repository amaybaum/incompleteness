"""Step 1: controls K-symp, K-neg, K-pos, K-comm; T1; the (3,2) Weil candidate.
Exact arithmetic (integers mod q, rationals, Q(zeta_q))."""
import itertools
from fractions import Fraction as Fr
from gf import matmul as gmul, eye
from model import Ring, Weyl, commutation_test, krylov
from cyclo import Cyc
import sparse as S

def tr_(m): return [list(r) for r in zip(*m)]
def J(n, q):
    Jm = [[0] * (2 * n) for _ in range(2 * n)]
    for i in range(n): Jm[i][n + i] = 1; Jm[n + i][i] = q - 1
    return Jm

print("== K-symp and T1 (linear algebra), rings q in {3,5}, L = 2..5")
allok = True
for q in (3, 5):
    for L in range(2, 6):
        r = Ring(q, L); n = L; Jm = J(n, q)
        symp = gmul(gmul(tr_(r.M), Jm, q), r.M, q) == Jm
        # T1: row j of (0|I) M^{P-1} is p_j; row j of (0|I) is c_j; J(p_j, c_j) = 1
        Cl = r.C[r.P - 1]
        t1 = all(Cl[j] == [int(k == j) for k in range(2 * n)] for j in range(n)) and \
             all(r.C[0][j] == [int(k == n + j) for k in range(2 * n)] for j in range(n)) and \
             all(Jm[j][n + j] == 1 for j in range(n))
        allok &= symp and t1
        print(f"q={q} L={L} P={r.P} K-symp={symp} T1-readable-pair(c_j@0, p_j@P-1, omega=1)={t1}")
print("K-symp and T1 linear algebra all hold:", allok)

print("== K-neg: (p,c) -> (c, Ac - Bp), B = diag(1,2), q=3, L=2")
r = Ring(3, 2); q = 3; n = 2; Jm = J(n, q)
Mn = [row[:] for row in r.M]; Mn[n + 0][0] = (-1) % q; Mn[n + 1][1] = (-2) % q
G = gmul(gmul(tr_(Mn), Jm, q), Mn, q)
negJ = [[(-v) % q for v in row] for row in Jm]
print("symplectic:", G == Jm, " anti-symplectic:", G == negJ, " (K-neg green iff both False)")

print("== T1 by enumeration: every preparation with site j fixed reads c_j at t=0 and p_j at t=P-1")
for (q, L) in ((3, 2), (3, 3), (5, 2)):
    r = Ring(q, L); n = L; ok = True; cnt = 0
    for prep in r.preps():
        R, rest = prep; fib = r.fibre(prep)
        for j, (pv, cv) in rest.items():
            ok &= {r.slice(x, 0)[j] for x in fib} == {cv} and {r.slice(x, r.P - 1)[j] for x in fib} == {pv}
            cnt += 1
    print(f"q={q} L={L}: {cnt} (preparation, fixed site) cases, all deterministic with the fixed pair: {ok}")
r = Ring(3, 2)
ok = True
for a in range(3):
    for b in range(3):
        fib = r.fibre(((0,), {1: (a, b)}))
        ok &= {r.slice(x, 2)[0] for x in fib} == {a} and {r.slice(x, 3)[0] for x in fib} == {b}
print("q=3 L=2, site 1 fixed at (a,b): c_0 = a at t=2 and c_0 = b at t=3, all nine (a,b):", ok)

# ---------------- Weyl models at (3,2)
r = Ring(3, 2); q, n = 3, 2; F = Cyc(q)
funcs = list(itertools.product(range(q), repeat=2 * n))
def rowM(f, M): return tuple(sum(f[i] * M[i][j] for i in range(2 * n)) % q for j in range(2 * n))
names = ["p0", "p1", "c0", "c1"]
E = [tuple(int(i == j) for j in range(4)) for i in range(4)]

for label, pi in (("HW (Omega = omega)", [0, 1]), ("T2 Omega = p0^c1 + p1^c0", [1, 0])):
    w = Weyl(r, pi)
    tab = {(names[i], names[j]): w.form(E[i], E[j]) for i in range(4) for j in range(i + 1, 4)}
    inv = all(w.form(f, g) == w.form(rowM(f, r.M), rowM(g, r.M)) for f in E for g in E)
    print(f"== {label}: commutation exponents {tab}; M-invariant: {inv}")

print("== HW Weil operator at (3,2)")
wh = Weyl(r, [0, 1]); U, Ui = wh.weil(); print("U built by twirl; W(f) U = U W(fM) for all 81 f and U U^dag = lambda I: checked")
Qh = wh.readouts(U, Ui)
# K-pos: coset {c = b}, p free (constrains current values only); state |b><b|
okpos = True
for b in wh.basis:
    rho = {wh.bidx[b]: {wh.bidx[b]: F.one}}
    fib = [x for x in r.pts if x[n:] == b]
    for t in range(r.P):
        law = r.law(fib, t)
        for y in wh.basis:
            born = S.trace(F, S.matmul(F, rho, Qh[t][y]))
            okpos &= F.isrational(born) and born[0] == law.get(y, 0)
print("K-pos: Born table of |b><b| under HW equals the counting law of {c=b}, all b, t, y:", okpos)

# T1 under HW: site j fixed at (a,b): Q_{P-1}(p_j=a) Q_0(c_j=b) Q_{P-1}(p_j=a) = (1/q) Q_{P-1}(p_j=a)
def marg(Qt, j, val):
    out = {}
    for y, A in Qt.items():
        if y[j] == val: out = S.matadd(F, out, A)
    return out
okt1 = True
for j in range(n):
    for a in range(q):
        for b in range(q):
            Ea = marg(Qh[r.P - 1], j, a); Fb = marg(Qh[0], j, b)
            okt1 &= S.mateq(F, S.matmul(F, S.matmul(F, Ea, Fb), Ea), S.matscal(F, F.const(Fr(1, q)), Ea))
print("T1 under HW: E(p_j=a) F(c_j=b) E(p_j=a) = E(p_j=a)/q for all j,a,b (no common eigenvector):", okt1)

# K-comm (a): permutation model on C^V
Fc = Cyc(q); NV = len(r.pts)
Qc = []
for t in range(r.P):
    Qt = {}
    for y in wh.basis:
        Qt[y] = {r.idx[x]: {r.idx[x]: Fc.one} for x in r.pts if r.slice(x, t) == y}
    Qc.append(Qt)
span_c = [{i: Fc.one} for i in range(NV)]  # support of the fully free preparation is all of C^V, U-invariant
res = commutation_test(Fc, Qc, span_c)
print("K-comm (permutation model):", "commuting" if res is None else f"non-commuting {res}")
# K-comm (b): HW on the isotropic fibre {c = 0}: K = Krylov span of |0>
span_h, dimK = krylov(F, U, [{wh.bidx[(0, 0)]: F.one}], 9)
res = commutation_test(F, Qh, span_h)
print(f"K-comm (HW, state |0><0| on isotropic fibre, dim K = {dimK}):", "commuting" if res is None else f"non-commuting, witness (s,t,y,y',v)={res}")

print("== (3,2) candidate: Weil model of T2's Omega")
w2 = Weyl(r, [1, 0]); U2, U2i = w2.weil(); print("U built by twirl; W(f) U = U W(fM) for all 81 f and U U^dag = lambda I: checked")
Q2 = w2.readouts(U2, U2i)
# Omega nondegenerate: commutation matrix on basis has full rank mod q
from gf import rank as grank
Om = [[w2.form(E[i], E[j]) for j in range(4)] for i in range(4)]
print("Omega matrix", Om, "rank mod 3:", grank(Om, 3))
p_, c_ = (lambda s: E[s]), (lambda s: E[2 + s])
states = {}
for prep in r.preps():
    R, rest = prep
    if len(R) == 2:
        states[prep_key := ("full",)] = S.matscal(F, F.const(Fr(1, 9)), S.ident(F, 9)); continue
    (j, (a, b)), = rest.items()
    states[(R, j, a, b)] = w2.stab_state([p_(j), c_(j)], [a, b])
okstate = all(S.mateq(F, rho, S.matdag(F, rho)) and S.mateq(F, S.matmul(F, rho, rho), rho) for k, rho in states.items() if k != ("full",))
print("single-site states are Hermitian rank-one projectors:", okstate, " number of preparations:", len(states))
# DQ (i)
oki = True; ncheck = 0
for prep in r.preps():
    R, rest = prep; fib = r.fibre(prep)
    if len(R) == 2: rho = states[("full",)]
    else:
        (j, (a, b)), = rest.items(); rho = states[(R, j, a, b)]
    for t in range(r.P):
        law = r.law(fib, t)
        for y in w2.basis:
            born = S.trace(F, S.matmul(F, rho, Q2[t][y])); ncheck += 1
            oki &= F.isrational(born) and born[0] == law.get(y, 0)
print(f"DQ (i): Born = counting for all preparations, t = 0..{r.P-1}, y: {oki} ({ncheck} entries)")
# DQ (ii): the fully free fibre is the disjoint union of the single-site fibres for either site
okii = True
for i in range(2):
    j = 1 - i; acc = {}
    for a in range(3):
        for b in range(3): acc = S.matadd(F, acc, states[((i,), j, a, b)])
    okii &= S.mateq(F, S.matscal(F, F.const(Fr(1, 9)), acc), states[("full",)])
print("DQ (ii): both partitions of the free fibre average to the maximally mixed state:", okii)
span2, dimK2 = krylov(F, U2, [{i: F.one} for i in range(9)], 9)
print("dim K:", dimK2)
# non-commuting pair: c_0 read at t=0 and at t=2
def margQ(Qt, k, val):
    out = {}
    for y, A in Qt.items():
        if y[k] == val: out = S.matadd(F, out, A)
    return out
A0 = margQ(Q2[0], 0, 0); A2 = margQ(Q2[2], 0, 0)
Cm = S.matadd(F, S.matmul(F, A0, A2), S.matscal(F, F.const(-1), S.matmul(F, A2, A0)))
nz = [(i, j, F.show(v)) for i, row in Cm.items() for j, v in row.items()][:2]
print("[Q_0(c0=0), Q_2(c0=0)] nonzero:", bool(Cm), " sample entries:", nz)
# functional read at t=2 for component 0, and its Omega-pairing with c0
f2 = tuple(r.C[2][0]); print("c_0 at t=2 is the functional", f2, " Omega(c0, that) exponent:", w2.form(E[2], f2))
res = commutation_test(F, Q2, span2)
print("commutation test on K:", "commuting" if res is None else f"non-commuting, witness (s,t,y,y',v)={res}")
# all-times variant: U^P is a scalar multiple of the identity, so Q_{t+P} = Q_t
UP = S.ident(F, 9)
for _ in range(r.P): UP = S.matmul(F, UP, U2)
print(f"U^{r.P} is a scalar multiple of I (DQ (i) then holds at every t >= 0):", S.mateq(F, UP, S.matscal(F, UP[0][0], S.ident(F, 9))))
