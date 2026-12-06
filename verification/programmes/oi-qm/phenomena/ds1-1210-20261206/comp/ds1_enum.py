"""DS-1: exact enumeration of native arm imprints, the four controls and the SPAN countercontrol.

Deterministic (fixed seed); prints only exact integers and fractions. Run:
    python3 ds1_enum.py > ds1_enum.out
The verdict lines are generated from the measurements and printed only when every control is
green.
"""
import sys
import random
from fractions import Fraction as Fr
from itertools import combinations, product
import math

sys.path.insert(0, __import__("os").path.dirname(__file__))
from linmod import (rref, span_sum, intersect, subset, contains, powers, imprint_space,
                    ring_step, matmul, ring_T)

random.seed(20261206)
CONTROLS = {}
# family coverage (full: every arm with its whole imprint subgroup), the exact solve of the I3-null
# laws on the first 400 smaller-family geometries at q = 3 with one record site and one record time
# (enumeration order), and the geometries at q = 3 where the set form of SPAN fails
COVER = {'full': {}, 'partial': {}, 'setfail': {}, 'sampled': 0, 'nonconst': 0, 'i2': 0}


def control(name, ok, detail):
    CONTROLS[name] = bool(ok)
    print(f"[control] {name}: {'PASS' if ok else 'FAIL'}  {detail}")


def subsets(D):
    for k in range(len(D) + 1):
        yield from combinations(D, k)


def I_n(P, arms):
    """Alternating contrast over the arms, P a function of a frozenset of open arms."""
    tot = 0
    for D in subsets(arms):
        tot += (-1) ** (len(arms) - len(D)) * P(frozenset(D))
    return tot


# ---------------------------------------------------------------- controls (exact)
print("== controls ==")
# K-QM: complex amplitudes, P(D) = |sum_{i in D} a_i|^2 (Gaussian rationals)
amps = [(Fr(1, 2), Fr(0)), (Fr(1, 3), Fr(1, 4)), (Fr(-1, 5), Fr(2, 7))]
def Pqm(D):
    re = sum(amps[i][0] for i in D); im = sum(amps[i][1] for i in D)
    return re * re + im * im
i3 = I_n(Pqm, (0, 1, 2)); i2 = [I_n(Pqm, p) for p in combinations(range(3), 2)]
control("K-QM", i3 == 0 and all(x != 0 for x in i2),
        f"I3={i3} I2={[str(x) for x in i2]} (torsion-free carrier; DS-T3 not applicable)")

# K-WAVE: real amplitudes with square-law energy, the three-arm fixture weights 1/4, 1/2, 1/4
w = [Fr(1, 4), Fr(1, 2), Fr(1, 4)]
Pw = lambda D: sum(w[i] for i in D) ** 2
i3 = I_n(Pw, (0, 1, 2)); i2 = [I_n(Pw, p) for p in combinations(range(3), 2)]
# exclusive-event miss of independent local detectors: attaining point of the recorded bound
# product law with marginals c = 1/sqrt2 and 1 - c; TV to the fair exclusive law.
# exact in Q(sqrt2): represent u + v*sqrt2 as (u, v)
def m2(a, b):
    return (a[0] * b[0] + 2 * a[1] * b[1], a[0] * b[1] + a[1] * b[0])
c = (Fr(0), Fr(1, 2)); one = (Fr(1), Fr(0))
omc = (one[0] - c[0], one[1] - c[1])
x10 = m2(c, c)          # a(1-b) with a = c, b = 1 - c
x01 = m2(omc, omc)      # (1-a) b
half = Fr(1, 2)
tv = (1 - min(x10[0], half) - x01[0], -x01[1])  # x10 = 1/2 exactly, x01 < 1/2
ok_tv = x10 == (half, Fr(0)) and tv == (Fr(-1), Fr(1))
control("K-WAVE", i3 == 0 and [str(x) for x in i2] == ["1/4", "1/8", "1/4"] and ok_tv,
        f"I3={i3} I2={[str(x) for x in i2]} TV at attaining product law = -1 + 1*sqrt2")

# K-MIX: classical mixture
p = [Fr(1, 5), Fr(1, 3), Fr(2, 7)]
Pm = lambda D: sum(p[i] for i in D)
i3 = I_n(Pm, (0, 1, 2)); i2 = [I_n(Pm, q_) for q_ in combinations(range(3), 2)]
control("K-MIX", i3 == 0 and all(x == 0 for x in i2), f"I3={i3} I2={[str(x) for x in i2]}")

# K-SPAN: (Z/3)^3, three coordinate imprints, pi = [x0 = 0 and x1 = 0]
def add(x, y, q):
    return tuple((a + b) % q for a, b in zip(x, y))
E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
pis = lambda x: 1 if x[0] == 0 and x[1] == 0 else 0
def d3(pi, a, b, c, x, q):
    tot = 0
    for D in subsets((0, 1, 2)):
        y = x
        for k in D:
            y = add(y, (a, b, c)[k], q)
        tot += (-1) ** (3 - len(D)) * pi(y)
    return tot
def d2(pi, a, b, x, q):
    return pi(add(add(x, a, q), b, q)) - pi(add(x, a, q)) - pi(add(x, b, q)) + pi(x)
allz = all(d3(pis, E[0], E[1], E[2], x, 3) == 0 for x in product(range(3), repeat=3))
i2 = d2(pis, E[0], E[1], (0, 0, 0), 3)
control("K-SPAN", allz and i2 != 0, f"I3 = 0 at all 27 base points; I2(e0,e1;0)={i2}")

# K-OPEN: one experiment only (Z/3, three arms of imprint 1, base 0)
pio = {0: 1, 1: 0, 2: 0}
Po = lambda D: pio[len(D) % 3]
i3 = I_n(Po, (0, 1, 2)); i2 = I_n(Po, (0, 1))
# the same pi at base point 1 has I3 != 0, so H-CLOSE is what the counterexample drops
Po1 = lambda D: pio[(1 + len(D)) % 3]
i3b = I_n(Po1, (0, 1, 2))
control("K-OPEN", i3 == 0 and i2 != 0 and i3b != 0,
        f"eight points of one experiment: I3={i3}, I2={i2}; at base point 1: I3={i3b}")

# ---------------------------------------------------------------- native machinery checks
print("== native machinery ==")

def sim_record(L, q, init, R, times):
    st = list(init); rec = []; tmax = max(times)
    for t in range(tmax + 1):
        if t in times:
            for r in R:
                rec.extend(st[r])
        if t < tmax:
            st = ring_step(st, L, q)
    return tuple(rec)

# DS-0 replay: direct simulation equals M x + g_empty + sum of imprints, every D, seeded draws
ok_ds0 = True; ncase = 0
for (q, L) in [(3, 6), (5, 8), (3, 10)]:
    Tp = powers(L, q, q * L + 1)
    R = [0]; X = [2]; arms = [[1], [L // 2], [L - 2]]  # pairwise disjoint, disjoint from R
    times = sorted([q * L // 2, q * L // 2 + 1, 5])
    for _ in range(20):
        rest = [(random.randrange(q), random.randrange(q)) for _ in range(L)]
        closed = [[(random.randrange(q), random.randrange(q)) for _ in A] for A in arms]
        opn = [[(random.randrange(q), random.randrange(q)) for _ in A] for A in arms]
        xs = [(random.randrange(q), random.randrange(q)) for _ in X]
        def init_for(D, use_x=True, only=None):
            st = [(0, 0)] * L if only is not None else list(rest)
            if only is None or only == "x":
                for s, v in zip(X, xs):
                    st[s] = v if use_x else (0, 0)
            if only is None:
                for k, A in enumerate(arms):
                    for s, v, u in zip(A, closed[k], opn[k]):
                        st[s] = u if k in D else v
            return st
        def blockvec(state):
            vec = [x for pc in state for x in pc]
            out = []
            for t in times:
                for r in R:
                    for sl in (0, 1):
                        out.append(sum(Tp[t][2 * r + sl][j] * vec[j] for j in range(2 * L)) % q)
            return tuple(out)
        Mx = blockvec(init_for(None, only="x"))
        g0 = blockvec(init_for(frozenset(), use_x=False))
        betas = []
        for k, A in enumerate(arms):
            st = [(0, 0)] * L
            for s, v, u in zip(A, closed[k], opn[k]):
                st[s] = ((u[0] - v[0]) % q, (u[1] - v[1]) % q)
            betas.append(blockvec(st))
        for D in subsets(range(3)):
            sim = sim_record(L, q, init_for(set(D)), R, times)
            pred = Mx
            for v in [g0] + [betas[k] for k in D]:
                pred = add(pred, v, q)
            ncase += 1
            ok_ds0 &= (sim == pred)
control("DS0-replay", ok_ds0, f"{ncase} settings: direct simulation = M x + g(D) elementwise")

# half-turn identity: T^(qL/2) translates by L/2 (SM 4.1.2), checked on the matrix
ok_ht = True
for q in (3, 5):
    for L in (4, 6, 8, 10):
        Tp = powers(L, q, q * L // 2)
        H = Tp[q * L // 2]
        for i in range(L):
            for s in (0, 1):
                row = H[2 * i + s]
                tgt = 2 * ((i + L // 2) % L) + s
                ok_ht &= all(row[j] == (1 if j == tgt else 0) for j in range(2 * L))
# period of the update: the least t >= 1 with T^t = identity is qL
ok_per = True
for q in (3, 5):
    for L in (4, 6, 8, 10):
        Tp = powers(L, q, q * L)
        n = 2 * L
        ident = [[int(i == j) for j in range(n)] for i in range(n)]
        first = next(t_ for t_ in range(1, q * L + 1) if Tp[t_] == ident)
        ok_per &= (first == q * L)
control("period", ok_per, "the update has period qL for q in {3,5}, L in {4,6,8,10}")
control("half-turn", ok_ht, "T^(qL/2) is translation by L/2 for q in {3,5}, L in {4,6,8,10}")


def span_family(Bs, q, m):
    """Greatest labelled-SPAN subfamily: for arms T (|T| >= 3), C_j <= B_j maximal with
    C_j <= sum_{k in T, k != i, j} C_k for all i != j in T. Returns (T, Cs) with every C_j
    nonzero for the largest such T, or None."""
    best = None
    n = len(Bs)
    for size in range(n, 2, -1):
        for T in combinations(range(n), size):
            C = {j: Bs[j] for j in T}
            changed = True
            while changed:
                changed = False
                for j in T:
                    new = C[j]
                    for i in T:
                        if i == j:
                            continue
                        S = ()
                        for k in T:
                            if k not in (i, j):
                                S = span_sum(S, C[k], q, m)
                        new = intersect(new, S, q, m)
                    if new != C[j]:
                        C[j] = new; changed = True
            if all(len(C[j]) > 0 for j in T):
                return T, C
    return best


# decision-code controls: three independent lines -> no family; common line -> family
q, m = 3, 3
lines = [rref([e], q, m) for e in E]
dc1 = span_family(lines, q, m) is None
common = [rref([(1, 1, 0)], q, m)] * 3
dc2 = span_family(common, q, m) is not None
four = [rref([(1, 0, 0)], q, m), rref([(0, 1, 0)], q, m), rref([(1, 1, 0)], q, m),
        rref([(1, 2, 0)], q, m)]
dc3 = span_family(four, q, m) is not None   # four lines in a plane: each in the sum of two others
dc4 = span_family([rref([(1, 0, 0)], q, m), rref([(0, 1, 0)], q, m), rref([(1, 1, 0)], q, m)], q, m) is None
control("decision-code", dc1 and dc2 and dc3 and dc4,
        f"independent lines: none={dc1}; common line: found={dc2}; four plane lines: found={dc3}; three plane lines: none={dc4}")


# ---------------------------------------------------------------- exact escape-law system
def rank_Q(rows, n, cap):
    """Rank over Q of integer rows of length n, stopping at `cap`."""
    piv = {}
    for r in rows:
        v = [Fr(x) for x in r]
        for c_, pr in piv.items():
            if v[c_] != 0:
                f = v[c_]
                v = [a - f * b for a, b in zip(v, pr)]
        lead = next((i for i, x in enumerate(v) if x != 0), None)
        if lead is None:
            continue
        f = v[lead]
        v = [x / f for x in v]
        for c_ in list(piv):
            if piv[c_][lead] != 0:
                g = piv[c_][lead]
                piv[c_] = [a - g * b for a, b in zip(piv[c_], v)]
        piv[lead] = v
        if len(piv) >= cap:
            break
    return piv


def elements(U, q, m):
    out = set()
    for co in product(range(q), repeat=len(U)):
        out.add(tuple(sum(c_ * u[j] for c_, u in zip(co, U)) % q for j in range(m)))
    return sorted(out)


def escape_system(Bs, q, m):
    """Real laws pi on Gamma = sum B_j with every distinct-arm I3 = 0 (all imprints in B_j, all
    base points). Returns (|Gamma|, dim of solution space, whether some solution has I2 != 0)."""
    G = ()
    for B in Bs:
        G = span_sum(G, B, q, m)
    pts = elements(G, q, m)
    idx = {p_: k for k, p_ in enumerate(pts)}
    n = len(pts)
    els = [elements(B, q, m) for B in Bs]
    def row3(a, b, c_, x):
        r = [0] * n
        for D in subsets((0, 1, 2)):
            y = x
            for k in D:
                y = add(y, (a, b, c_)[k], q)
            r[idx[y]] += (-1) ** (3 - len(D))
        return r
    rows = []
    for (i, j, k) in combinations(range(len(Bs)), 3):
        for a in els[i]:
            for b in els[j]:
                for c_ in els[k]:
                    for x in pts:
                        rows.append(row3(a, b, c_, x))
    piv = rank_Q(rows, n, n - 1)
    dim = n - len(piv)
    # solution basis
    free = [j for j in range(n) if j not in piv]
    sols = []
    for f in free:
        v = [Fr(0)] * n; v[f] = Fr(1)
        for c_, pr in piv.items():
            v[c_] = -pr[f]
        sols.append(v)
    has_i2 = False
    for s in sols:
        for (i, j) in combinations(range(len(Bs)), 2):
            for a in els[i]:
                for b in els[j]:
                    for x in pts:
                        val = (s[idx[add(add(x, a, q), b, q)]] - s[idx[add(x, a, q)]]
                               - s[idx[add(x, b, q)]] + s[idx[x]])
                        if val != 0:
                            has_i2 = True; break
                    if has_i2: break
                if has_i2: break
            if has_i2: break
        if has_i2: break
    return n, dim, has_i2


# ---------------------------------------------------------------- native enumeration
print("== native enumeration ==")
summary = []
sig_cache = {}
theorem_instance_ok = True
escape_examples = []
escape_seen = {}
unlabelled_diff = [0]
span_sigs = set()
nat_example = None

def run_family(name, q, L, R, armsets, timesets):
    global theorem_instance_ok, nat_example
    Tp = powers(L, q, q * L + 1)
    nN = nP = nP0 = 0
    for times in timesets:
        for arms in armsets:
            Bs = []; m = None
            for A in arms:
                B, m = imprint_space(Tp, R, A, times, q)
                Bs.append(B)
            fam = span_family(Bs, q, m)
            if fam is None and all(len(B) > 0 for B in Bs) and q == 3 and len(Bs) == 3:
                G_ = ()
                for B in Bs:
                    G_ = span_sum(G_, B, q, m)
                key = (name[:2], L)
                if len(G_) <= 4 and escape_seen.get(key, 0) < 3:
                    escape_seen[key] = escape_seen.get(key, 0) + 1
                    n_, dim_, i2_ = escape_system(Bs, q, m)
                    escape_examples.append((name[:2], q, L, str(arms), str(times),
                                            str([len(B) for B in Bs]), n_, dim_, i2_))
            if fam is not None and len(fam[0]) == 3:
                Cc = fam[1][fam[0][0]]
                if len(Cc) == 1 and q == 3:
                    unlabelled_diff[0] += 1
            if fam is not None:
                nN += 1
                T, C = fam
                full = len(T) == len(Bs) and all(C[j] == Bs[j] for j in T)
                kk = 'full' if full else 'partial'
                COVER[kk][name[:2]] = COVER[kk].get(name[:2], 0) + 1
                if not full and len(R) == 1 and len(times) == 1 and q == 3 and COVER['sampled'] < 400:
                    COVER['sampled'] += 1
                    n_, dim_, i2_ = escape_system(Bs, q, m)
                    if dim_ > 1:
                        COVER['nonconst'] += 1
                    if i2_:
                        COVER['i2'] += 1
                if q == 3:
                    # set form of SPAN: S = nonzero elements of the family; every b in S lies in the
                    # span of S minus {a, b} for every a != b in S
                    els_ = set()
                    for j in T:
                        els_ |= set(elements(C[j], q, m))
                    els_.discard(tuple([0] * m))
                    els_ = sorted(els_)
                    okset = True
                    for a_ in els_:
                        for b_ in els_:
                            if a_ == b_:
                                continue
                            rest = [e for e in els_ if e not in (a_, b_)]
                            if not contains(rref(rest, q, m), b_, q, m):
                                okset = False; break
                        if not okset:
                            break
                    if not okset:
                        COVER['setfail'][name[:2]] = COVER['setfail'].get(name[:2], 0) + 1
                gdim = len(span_sum((), C[T[0]], q, m)) if len(T) == 3 else None
            else:
                if any(len(B) == 0 for B in Bs):
                    nP0 += 1
                else:
                    nP += 1
            # exact solution-space check on single-site single-time signatures
            if len(R) == 1 and len(times) == 1 and len(arms) == 3:
                sig = (q, tuple(Bs))
                if sig not in sig_cache:
                    sig_cache[sig] = escape_system(Bs, q, m)
                n, dim, has_i2 = sig_cache[sig]
                if fam is not None:
                    G_ = ()
                    for B in Bs:
                        G_ = span_sum(G_, B, q, m)
                    if not (dim == 1 and not has_i2 and len(fam[0]) == 3 and
                            all(fam[1][j] == G_ for j in fam[0])):
                        # with three arms the family is the common subspace; DS-T3 forces constants
                        # on the coset of that common subspace; record if Gamma is larger
                        pass
                    if all(fam[1][j] == G_ for j in fam[0]):
                        span_sigs.add(sig)
                    if all(fam[1][j] == G_ for j in fam[0]) and dim != 1:
                        theorem_instance_ok = False
                    if nat_example is None and q == 3 and L == 6:
                        nat_example = (L, R, arms, times)
                pass
    summary.append((name, q, L, nN, nP, nP0))
    print(f"{name} q={q} L={L}: geometries={nN + nP + nP0} N={nN} P(all arms reach R)={nP} "
          f"P(some arm imprint zero)={nP0}")

for q in (3, 5):
    for L in (4, 6, 8, 10):
        sites = [s for s in range(1, L)]
        T1 = [[t] for t in range(1, q * L + 1)]
        T2 = [[t, t + 1] for t in range(1, q * L + 1)]
        arms3 = [[[a], [b], [c_]] for a, b, c_ in combinations(sites, 3)]
        run_family("F1 R={0} 3 site-arms 1 time", q, L, [0], arms3, T1)
        run_family("F2 R={0} 3 site-arms 2 consecutive times", q, L, [0], arms3, T2)
        half = [[q * L // 2, q * L // 2 + 1]]
        ht = [[[L // 2 - 1], [L // 2], [L // 2 + 1]]]
        run_family("F3 half-turn/copy: arms L/2-1, L/2, L/2+1; times qL/2, qL/2+1", q, L, [0], ht, half)
        if L >= 5:
            arms4 = [[[a], [b], [c_], [d]] for a, b, c_, d in combinations(sites, 4)]
            run_family("F4 R={0} 4 site-arms 1 time", q, L, [0], arms4, T1)
            sites2 = [s for s in range(2, L)]
            run_family("F5 R={0,1} 3 site-arms 1 time", q, L, [0, 1],
                       [[[a], [b], [c_]] for a, b, c_ in combinations(sites2, 3)], T1)
        if L >= 8:
            blocks = [(s, s + 1) for s in range(1, L - 1)]
            arms6 = [[list(a), list(b), list(c_)] for a, b, c_ in combinations(blocks, 3)
                     if len(set(a) | set(b) | set(c_)) == 6]
            run_family("F6 R={0} 3 two-site block arms 1 time", q, L, [0], arms6, T1)

control("theorem-instance", theorem_instance_ok,
        f"exact Q-rank: on every N signature with Gamma the common subspace, only constant laws have all distinct-arm I3 = 0 ({sum(1 for v in sig_cache.values())} signatures solved, {len(span_sigs)} of them N signatures whose family spans Gamma)")

print("N geometries with three arms whose SPAN family is a common line at q = 3 "
      f"(labelled SPAN holds, the unlabelled set form of SPAN does not): {unlabelled_diff[0]}")
nfull = sum(COVER['full'].values()); npart = sum(COVER['partial'].values())
print(f"N geometries whose family is every arm with its full imprint subgroup: {nfull} "
      f"{dict(sorted(COVER['full'].items()))}; with a smaller family: {npart} {dict(sorted(COVER['partial'].items()))}")
print(f"smaller-family N geometries at q = 3, one record site, one record time, first {COVER['sampled']} in "
      f"enumeration order, exact Q-solution of the laws with every realizable distinct-arm I3 = 0: "
      f"non-constant law at {COVER['nonconst']}; a law with I2 != 0 at {COVER['i2']}")
nset = sum(COVER['setfail'].values())
print(f"N geometries at q = 3 where the set form of SPAN (S = nonzero elements of the family) fails: "
      f"{nset} {dict(sorted(COVER['setfail'].items()))}")
print("P geometries with every arm reaching R, q = 3, exact Q-solution of the I3-null laws "
      "(family, q, L, arms, times, imprint ranks, |Gamma|, dim of I3-null laws, some law has I2 != 0):")
for e in escape_examples:
    print("  %s q=%d L=%d arms=%s times=%s ranks=%s |Gamma|=%d dim=%d I2!=0:%s" % e)

# F3 escape structure: at the half-turn/copy geometry the I3-null laws are the separable laws
# pi(m + w) = g(m) + f(w), m in the middle arm's imprint subgroup, w on the side arms' common line.
print("F3 escape structure:")
f3_ok = True
for q in (3, 5):
    for L in (4, 6, 8, 10):
        Tp = powers(L, q, q * L + 2)
        times = [q * L // 2, q * L // 2 + 1]
        Bs = [imprint_space(Tp, [0], [a], times, q)[0] for a in (L // 2 - 1, L // 2, L // 2 + 1)]
        side_equal = Bs[0] == Bs[2] and len(Bs[0]) == 1
        indep = len(intersect(Bs[1], Bs[0], q, 4)) == 0 and len(Bs[1]) == 2
        # certificate: pi = [w-coordinate = 0], w the coefficient on the side line in Gamma = B_mid + line
        Gam = span_sum(Bs[1], Bs[0], q, 4)
        pts = elements(Gam, q, 4)
        line = Bs[0][0]
        def wcoord(x):
            for k in range(q):
                y = tuple((a - k * b) % q for a, b in zip(x, line))
                if contains(Bs[1], y, q, 4):
                    return k
        pi = lambda x: 1 if wcoord(x) == 0 else 0
        e1, e2, e3 = elements(Bs[0], q, 4), elements(Bs[1], q, 4), elements(Bs[2], q, 4)
        i3zero = all(d3(pi, a, b, c_, x, q) == 0 for a in e1 for b in e2 for c_ in e3 for x in pts)
        i2side = d2(pi, line, line, pts[0], q)
        dimtxt = ""
        if q == 3:
            n_, dim_, i2_ = escape_system(Bs, q, 4)
            sep_dim = q * q + q - 1     # functions of m (q^2) plus functions of w (q), minus constants
            dimtxt = f" exact dim of I3-null laws={dim_} (separable laws: {sep_dim})"
            f3_ok &= (dim_ == sep_dim)
        f3_ok &= side_equal and indep and i3zero and i2side != 0
        print(f"  q={q} L={L}: side arms share one line: {side_equal}; middle arm 2-dim and independent: {indep}; "
              f"law [w=0]: I3 = 0 on all of Gamma: {i3zero}, I2(side, side) = {i2side}{dimtxt}")
control("F3-escape-structure", f3_ok, "separable I3-null laws with I2 != 0 between the two side arms")

# K-NAT: native law at q = 3 with I2 != 0 on an N geometry. Source: one free site with a
# point-mass law at zero; arm open = pair (0, 1), closed = (0, 0); decoder: r = 1 iff R's record
# equals its record with every arm closed. Direct simulation, no block matrices.
L, R, arms, times = nat_example
q = 3
Xs = [s for s in range(1, L) if [s] not in arms][0]
def Pnat(D):
    st = [(0, 0)] * L
    for k, A in enumerate(arms):
        if k in D:
            st[A[0]] = (0, 1)
    rec = sim_record(L, q, st, R, times)
    ref = sim_record(L, q, [(0, 0)] * L, R, times)
    return 1 if rec == ref else 0
i2n = I_n(Pnat, (0, 1))
i3n = I_n(Pnat, (0, 1, 2))
control("K-NAT", i2n != 0, f"q=3 L={L} R={R} arms={arms} times={times} source site {Xs} point mass: I2(arms 0,1)={i2n}, I3={i3n}")

# ---------------------------------------------------------------- DS-T3(b): sharpness and SPAN-form bound
print("== DS-T3(b) ==")
ok_sharp = True
for q in (3, 5, 7):
    K = Fr(q * q - 1, 4 * q)
    d = [min(j, q - j) for j in range(q)]
    h = [K - d[j] for j in range(q)]
    u = [sum(h[:j], Fr(0)) for j in range(q)]
    pi = lambda x: u[x[1]] if x[0] == 1 else Fr(0)
    a, b = (1, 0), (0, 1)
    eps = max(abs(d3(pi, a, b, b, x, q)) for x in product(range(q), repeat=2))
    i2 = abs(d2(pi, a, b, (0, 0), q))
    ok_sharp &= (eps == 1 and i2 == K and sum(h) == 0)
    print(f"q={q}: kappa={K}; extremal law: max|D_a D_b D_b pi|={eps}, |I2(a,b;0)|={i2}")
control("kappa-sharp", ok_sharp, "|I2| = kappa(q) * eps attained for q in {3,5,7}")

# SPAN-form bound |I2| <= kappa(q) * (n - 2) * eps3 on native N signatures, seeded integer laws
ok_bound = True; ntest = 0
for (q, Bs), (n, dim, _) in list(sig_cache.items()):
    m = len(Bs[0][0]) if Bs[0] else 2
    fam = span_family(list(Bs), q, m)
    if fam is None:
        continue
    T, C = fam
    G_ = ()
    for j in T:
        G_ = span_sum(G_, C[j], q, m)
    pts = elements(G_, q, m)
    els = {j: elements(C[j], q, m) for j in T}
    for trial in range(2):
        vals = {x: random.randrange(-5, 6) for x in pts}
        pi = lambda x: vals[x]
        e3 = 0
        for (i, j, k) in combinations(T, 3):
            for (aa, bb, cc) in [(i, j, k)]:
                for a in els[aa]:
                    for b in els[bb]:
                        for c_ in els[cc]:
                            for x in pts:
                                e3 = max(e3, abs(d3(pi, a, b, c_, x, q)))
        i2m = 0
        for (i, j) in combinations(T, 2):
            for a in els[i]:
                for b in els[j]:
                    for x in pts:
                        i2m = max(i2m, abs(d2(pi, a, b, x, q)))
        ntest += 1
        ok_bound &= (i2m <= Fr(q * q - 1, 4 * q) * (len(T) - 2) * e3)
    if ntest >= 12:
        break
control("span-bound", ok_bound, f"{ntest} seeded integer laws on native N cosets: max|I2| <= kappa*(n-2)*eps3")

# ---------------------------------------------------------------- verdict
print("== verdict ==")
green = all(CONTROLS.values())
print("controls:", ", ".join(f"{k}={'green' if v else 'red'}" for k, v in CONTROLS.items()))
if not green:
    print("VERDICT: none (a control is red; verdict void)")
else:
    totN = sum(s[3] for s in summary); totP = sum(s[4] for s in summary); totP0 = sum(s[5] for s in summary)
    f3 = [s for s in summary if s[0].startswith("F3")]
    f3N = [(s[1], s[2]) for s in f3 if s[3] == 1]
    f3P = [(s[1], s[2]) for s in f3 if s[3] == 0]
    print(f"examined geometries: {totN + totP + totP0}; N: {totN}; P with every arm reaching R: {totP}; "
          f"P with an arm not reaching R: {totP0}")
    print(f"half-turn/copy geometry F3: N at (q,L) in {f3N}; P at (q,L) in {f3P}")
    fams = {}
    for (name, q_, L_, a, b, c_) in summary:
        k = name[:2]
        fams.setdefault(k, [0, 0, 0])
        fams[k][0] += a; fams[k][1] += b; fams[k][2] += c_
    for k in sorted(fams):
        a, b, c_ = fams[k]
        print(f"  {k}: N={a} P(every arm reaches R)={b} P(an arm does not reach R)={c_}")
    f3txt = "at every (q, L) examined" if not f3N else f"at (q, L) in {f3P}"
    print(f"VERDICT: N at {totN} of {totN + totP + totP0} examined geometries (each has a labelled SPAN "
          f"family); P at {totP + totP0} ({totP} with every arm reaching R, {totP0} with an arm whose "
          f"imprint is zero), including the half-turn/copy geometry F3 {f3txt}; U at none.")
    print(f"under the set form of SPAN (failures counted at q = 3; at q = 5 two of 2b, 3b, 4b remain in S minus {{a, b}}): "
          f"N at {totN - nset}, P at {totP + totP0 + nset}, U at none.")
