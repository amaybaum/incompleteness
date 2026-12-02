#!/usr/bin/env python3
"""H-Bell #1060, accepted plan PLAN.md (SHA-256 413a7d46...; commit 741597bf): exact execution checks.

Rule Q (UNIV-2): x_{t+1}(i) = floor((sum_{j~i} x_t(j) + 1)/3) - x_{t-1}(i) mod 2**16, run in Q itself on
the representatives 0..q-1 of a finite periodic box. Every equality, zero and rank below is decided in
integers mod 2**16, in Fractions, or in exact arithmetic on Q(sqrt 2). No floating-point value decides
any statement.

Run from the repository root:
  python3 verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/hbell_pair_checks.py
Exit status 0 iff every control and checkpoint holds; verdict lines print only over green controls.
"""
import hashlib
import importlib.util
import os
import subprocess
import sys
from collections import defaultdict
from fractions import Fraction as Fr

import numpy as np

# ============================================================ fixed parameters (C7: recorded before
# any joint-record computation below; nothing here is read back from a joint record)
q, c = 2 ** 16, 2 ** 15
P = [-1, -1, 1, 1]          # W2 line pattern (UNIV-2 R12)
LX, M = 128, 16             # periodic box LX x M x M; line along x at y = z = 0
CX = 40                     # reflection centre of the pair (CX = 0 mod 4)
O_FAMILY = [1, 5, 9, 13]    # launch offsets tried in order; the first passing every Q0 clause is used
TQ0 = 30                    # Q0 horizon (ticks) for localization, speed and non-interaction
K = 6                       # response window: one glider period of the W2 defect (UNIV-2 K0b)
TP = 0                      # preparation cut t_p
PAD = 1                     # wing windows: union of both species' defect supports, padded by PAD sites
MU = {+1: Fr(1, 2), -1: Fr(1, 2)}            # preloaded bit sigma, fair (R5)
PXY = {(x, y): Fr(1, 4) for x in (0, 1) for y in (0, 1)}   # settings supplied independently of sigma
# candidate division cuts (plan §5 step 2): t_p and t_s
# species: sigma = +1 flips the (+1,+1) pair at offsets (o, o+1) from CX; sigma = -1 flips the (-1,-1)
# pair at (o+2, o+3). Wing A is the left (mirror) packet, wing B the right packet.
# setting operation, both wings: setting 0 = identity; setting 1 = exchange of the two species'
# window contents at t_s (identity on every other content). Scoring (R5 map): window equal to the
# sigma=+1 reference pattern -> port 0 -> +1; equal to the sigma=-1 pattern -> port 1 -> -1; anything
# else -> invalid, scored +1 with the invalid flag kept.
# observer cut: each wing's setting record and scored window; all else hidden.

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, *[".."] * 5))
PIN = "0907679d79ab0dea95e8c17fb87e4632b206ce94"
U2 = "verification/programmes/oi-qm/reconstruction/univ-2-20261120"
RESULTS = []


def check(name, ok, info=""):
    RESULTS.append((name, bool(ok)))
    print(f"CHECK {name}: {'PASS' if ok else 'FAIL'}{('  ' + info) if info else ''}", flush=True)
    return bool(ok)


# ============================================================ rule Q on the box
def nbsum(a):
    return sum(np.roll(a, sh, ax) for ax in (0, 1, 2) for sh in (1, -1))


def step(s):
    p, cu = s
    return cu, (np.floor_divide(nbsum(cu) + 1, 3) - p) % q


def back(s):
    p, cu = s
    return (np.floor_divide(nbsum(p) + 1, 3) - cu) % q, p


def offset(x, lx):
    u = (x - CX) % lx
    return u - lx if u > lx // 2 else u


def design(sl, sr, o, lx=LX, m=M):
    """Pair state at t_p: right half W2 background, left half its mirror image about CX; species
    sl (left) and sr (right) in {+1,-1,0} (0: no packet)."""
    v = {}
    for x in range(lx):
        u = offset(x, lx)
        v[x] = P[(u + 1) % 4] if u >= 0 else P[(-u + 1) % 4]
    fl = []
    fl += {1: [CX + o, CX + o + 1], -1: [CX + o + 2, CX + o + 3], 0: []}[sr]
    fl += {1: [CX - o, CX - o - 1], -1: [CX - o - 2, CX - o - 3], 0: []}[sl]
    for x in fl:
        v[x % lx] = -v[x % lx]
    prev = np.full((lx, m, m), c, np.int64)
    cur = prev.copy()
    for x in range(lx):
        (cur if x % 2 == 0 else prev)[x, 0, 0] = (c + v[x]) % q
    return prev, cur


def orbit(s, T):
    out = [s]
    for _ in range(T):
        s = step(s)
        out.append(s)
    return out


def diffsites(a, b):
    d = np.argwhere((a[0] != b[0]) | (a[1] != b[1]))
    return [tuple(int(t) for t in r) for r in d]


def ringdist(x1, x2, lx=LX):
    d = abs(x1 - x2) % lx
    return min(d, lx - d)


def setdist(A, B, lx=LX):
    return min(ringdist(a, b, lx) for a in A for b in B)


# ============================================================ exact Q(sqrt 2) and matrices
class S2:
    __slots__ = ("a", "b")

    def __init__(self, a=0, b=0):
        self.a, self.b = Fr(a), Fr(b)

    def __add__(s, o):
        o = o if isinstance(o, S2) else S2(o)
        return S2(s.a + o.a, s.b + o.b)

    __radd__ = __add__

    def __sub__(s, o):
        o = o if isinstance(o, S2) else S2(o)
        return S2(s.a - o.a, s.b - o.b)

    def __neg__(s):
        return S2(-s.a, -s.b)

    def __mul__(s, o):
        o = o if isinstance(o, S2) else S2(o)
        return S2(s.a * o.a + 2 * s.b * o.b, s.a * o.b + s.b * o.a)

    __rmul__ = __mul__

    def inv(s):
        n = s.a * s.a - 2 * s.b * s.b
        return S2(s.a / n, -s.b / n)

    def iszero(s):
        return s.a == 0 and s.b == 0

    def __eq__(s, o):
        o = o if isinstance(o, S2) else S2(o)
        return s.a == o.a and s.b == o.b


R2 = S2(0, Fr(1, 2))        # 1/sqrt 2


def mat(rows):
    return [[x if isinstance(x, S2) else S2(x) for x in r] for r in rows]


def eye(n):
    return mat([[1 if i == j else 0 for j in range(n)] for i in range(n)])


def mm(A, B):
    return [[sum((A[i][k] * B[k][j] for k in range(len(B))), S2()) for j in range(len(B[0]))]
            for i in range(len(A))]


def mv(A, v):
    return [sum((A[i][k] * v[k] for k in range(len(v))), S2()) for i in range(len(A))]


def tr(A):
    return [list(r) for r in zip(*A)]


def kron(A, B):
    return [[A[i][j] * B[k][l] for j in range(len(A[0])) for l in range(len(B[0]))]
            for i in range(len(A)) for k in range(len(B))]


def is_orth(A):
    return all(x == y for r1, r2 in zip(mm(A, tr(A)), eye(len(A))) for x, y in zip(r1, r2))


def rank(A):
    A = [list(r) for r in A]
    rk, rows, cols = 0, len(A), len(A[0])
    for col in range(cols):
        piv = next((r for r in range(rk, rows) if not A[r][col].iszero()), None)
        if piv is None:
            continue
        A[rk], A[piv] = A[piv], A[rk]
        iv = A[rk][col].inv()
        for r in range(rows):
            if r != rk and not A[r][col].iszero():
                f = A[r][col] * iv
                A[r] = [x - f * y for x, y in zip(A[r], A[rk])]
        rk += 1
    return rk


def schmidt_rank(Mx, dA, dB):
    """Operator Schmidt rank of Mx on C^dA (x) C^dB across the split (realignment rank)."""
    return rank([[Mx[iA * dB + iB][jA * dB + jB] for iB in range(dB) for jB in range(dB)]
                 for iA in range(dA) for jA in range(dA)])


X2 = mat([[0, 1], [1, 0]])
I2 = eye(2)
H2 = mat([[R2, R2], [R2, -R2]])


# ============================================================ generic law-level analysis
def ns_check(ledger):
    """Complete local record law of each wing, per local setting, compared across the remote setting."""
    ok = {"A": True, "B": True}
    for wing, loc, rem, rec in (("A", "x", "y", "recA"), ("B", "y", "x", "recB")):
        for lv in (0, 1):
            laws = []
            for rv in (0, 1):
                law, tot = defaultdict(Fr), Fr(0)
                for e in ledger:
                    if e[loc] == lv and e[rem] == rv:
                        law[e[rec]] += e["w"]
                        tot += e["w"]
                laws.append({k: v / tot for k, v in law.items()})
            ok[wing] &= laws[0] == laws[1]
    return ok


def d_check(ledger):
    """Pointwise remote dependence at fixed lambda and local setting: True where some raw record differs."""
    dep = {"B_on_x": False, "A_on_y": False}
    for key, loc, rem, rec in (("B_on_x", "y", "x", "recB"), ("A_on_y", "x", "y", "recA")):
        groups = defaultdict(lambda: defaultdict(set))
        for e in ledger:
            groups[(e["lam"], e[loc])][e[rem]].add(e[rec])
        for g in groups.values():
            if g[0] != g[1]:
                dep[key] = True
    return dep


def matched_law(ledger):
    laws = []
    for xy in PXY:
        law, tot = defaultdict(Fr), Fr(0)
        for e in ledger:
            if (e["x"], e["y"]) == xy:
                law[e["lam"]] += e["w"]
                tot += e["w"]
        laws.append({k: v / tot for k, v in law.items()})
    return all(L == laws[0] for L in laws)


def balanced(ledger):
    tot = defaultdict(Fr)
    for e in ledger:
        tot[(e["x"], e["y"])] += e["w"]
    return all(tot[xy] == Fr(1, 4) for xy in PXY)


def chsh_of(fam, cfg):
    E = {}
    for x, y in PXY:
        E[(x, y)] = sum((p * qq * rr for (qq, rr), p in fam[(cfg, x, y)].items()), Fr(0))
    return E[(0, 0)] + E[(0, 1)] + E[(1, 0)] - E[(1, 1)], E


def family_from(ledger, cfgkey):
    fam, tot = defaultdict(lambda: defaultdict(Fr)), defaultdict(Fr)
    for e in ledger:
        k = (e[cfgkey], e["x"], e["y"])
        fam[k][(e["a"], e["b"])] += e["w"]
        tot[k] += e["w"]
    return {k: {o: v / tot[k] for o, v in d.items()} for k, d in fam.items()}


def marg(dist, i):
    out = defaultdict(Fr)
    for o, p in dist.items():
        out[o[i]] += p
    return dict(out)


def h3_round(fam, cfgs):
    """BHK Eqs. 26-27 form at each conditioning value: wing marginal independent of the remote setting."""
    res = {}
    for cfg in cfgs:
        okA = all(marg(fam[(cfg, x, 0)], 0) == marg(fam[(cfg, x, 1)], 0) for x in (0, 1))
        okB = all(marg(fam[(cfg, 0, y)], 1) == marg(fam[(cfg, 1, y)], 1) for y in (0, 1))
        res[cfg] = okA and okB
    return res


def factorizes(fam, cfgs):
    """Rooted family is a product of wing kernels, each blind to the remote setting (BHK Eqs. 11, 21 on
    the admitted configurations)."""
    for cfg in cfgs:
        for x, y in PXY:
            d = fam[(cfg, x, y)]
            mA, mB = marg(d, 0), marg(d, 1)
            if any(d.get((a, b), Fr(0)) != mA.get(a, Fr(0)) * mB.get(b, Fr(0))
                   for a in (1, -1) for b in (1, -1)):
                return False
    return all(h3_round(fam, cfgs).values())


def rep54(fam, cfgs, witness=None):
    """Plan §5 step 4. EXCLUDED only by remote-setting dependence of a wing marginal or |S| > 2 sqrt 2
    at an admitted configuration; VERIFIED only by an explicit factorized representation reproducing the
    whole family exactly; otherwise OPEN. A non-factorized lift is not a witness and excludes nothing."""
    if not all(h3_round(fam, cfgs).values()):
        return "EXCLUDED", "remote-setting dependence of a wing marginal"
    for cfg in cfgs:
        S, _ = chsh_of(fam, cfg)
        if S * S > 8:
            return "EXCLUDED", f"|S| = {abs(S)} > 2 sqrt 2 at configuration {cfg}"
    if witness is None:
        return "OPEN", "no witness supplied"
    dA, dB, anc = witness["dA"], witness["dB"], witness["anc"]
    for C in witness["C"].values():
        if not is_orth(C):
            return "OPEN", "witness preparation not unitary"
    ops = {}
    for x, y in PXY:
        if witness["kind"] == "product":
            Ux, Vy = witness["U"][x], witness["V"][y]
            if not (is_orth(Ux) and is_orth(Vy)):
                return "OPEN", "witness setting factor not unitary"
            ops[(x, y)] = kron(Ux, Vy)
        else:
            Mxy = witness["M"][(x, y)]
            if not is_orth(Mxy) or schmidt_rank(Mxy, dA, dB) != 1:
                return "OPEN", "exhibited lift is not factorized across the wings; it decides nothing"
            ops[(x, y)] = Mxy
    for cfg in cfgs:
        psi = mv(witness["C"][cfg], witness["init"][cfg])
        for x, y in PXY:
            phi = mv(ops[(x, y)], psi)
            for qa, a in ((0, 1), (1, -1)):
                for rb, b in ((0, 1), (1, -1)):
                    pr = sum((phi[(al * 2 + qa) * 2 + rb] * phi[(al * 2 + qa) * 2 + rb]
                              for al in range(anc)), S2())
                    if not (pr.b == 0 and pr.a == fam[(cfg, x, y)].get((a, b), Fr(0))):
                        return "OPEN", "witness does not reproduce the family"
    return "VERIFIED", "explicit factorized representation reproduces the family exactly"


def basis(i, n):
    return [S2(1) if j == i else S2(0) for j in range(n)]


IDX = {1: 0, -1: 1}


# ============================================================ C1: rule text, pinned blobs, reading set
def c1():
    ok = True
    for pth in (f"{U2}/PREREG.md", f"{U2}/RESULT.md", f"{U2}/checks/univ2_checks.py", "papers/Main.md"):
        b1 = subprocess.run(["git", "-C", ROOT, "rev-parse", f"{PIN}:{pth}"], capture_output=True, text=True)
        b2 = subprocess.run(["git", "-C", ROOT, "rev-parse", f"HEAD:{pth}"], capture_output=True, text=True)
        ok &= b1.returncode == 0 and b1.stdout == b2.stdout
    check("C1a R12 sources and Main identical at the pin and at HEAD", ok)
    # scalar lemma, exhaustive: changing one neighbour representative by 3 changes floor((S+1)/3) by 1,
    # hence changes the output mod q, for every sum S of six representatives and every value v
    Smax = 6 * (q - 1)
    Sarr = np.arange(0, Smax + 1, dtype=np.int64)
    base = np.floor_divide(Sarr + 1, 3)
    up = np.floor_divide(Sarr + 4, 3)          # v -> v+3 (v <= q-4)
    dn = np.floor_divide(Sarr - 2, 3)          # v -> v-3 (v >= 3)
    lem = bool(np.all((up - base) % q == 1) and np.all((base[3:] - dn[3:]) % q == 1))
    check("C1b every nearest-neighbour dependence of Q occurs at every state (exhaustive over S)", lem)
    # independent implementation: UNIV-2's RZRule on the same box, background c
    spec = importlib.util.spec_from_file_location("u2", os.path.join(ROOT, U2, "checks", "univ2_checks.py"))
    u2 = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(u2)
    s = design(1, -1, 5)
    y = (s[0] - c, s[1] - c)
    rz = u2.RZRule()
    agree = True
    for _ in range(12):
        s, y = step(s), rz.step(y)
        agree &= np.array_equal((s[0] - c), y[0]) and np.array_equal((s[1] - c), y[1])
    check("C1c this Q agrees with UNIV-2's RZRule (pinned blob) on the pair state, 12 ticks", agree)
    return ok and lem and agree


def reading_set_on(states):
    """For each state: every site's output changes when any one of its six neighbours' current
    component changes by +-3 (G_phi^K contains the nearest-neighbour graph); the rule text reads
    nothing else (G_phi^K is contained in it)."""
    for p, cu in states:
        Ssum = nbsum(cu)
        for ax in (0, 1, 2):
            for sh in (1, -1):
                nb = np.roll(cu, sh, ax)
                d = np.where(nb + 3 < q, 3, -3)
                if not np.all((np.floor_divide(Ssum + d + 1, 3) - np.floor_divide(Ssum + 1, 3)) % q != 0):
                    return False
    return True


# ============================================================ main computation
def main():
    print("== C1 rule and reading set")
    c1ok = c1()

    # ---------------- Q0: launch offset, localization, speed, non-interaction (reference orbits only)
    print("== Q0 well-posedness")
    chosen = None
    for o in O_FAMILY:
        N = orbit(design(0, 0, o), TQ0)
        ok_o = True
        info = []
        for wing, sgn in (("A", -1), ("B", +1)):
            for sp in (1, -1):
                st = orbit(design(sp if wing == "A" else 0, sp if wing == "B" else 0, o), TQ0)
                x0 = None
                for t in range(TQ0 + 1):
                    d = diffsites(st[t], N[t])
                    why = []
                    if not 0 < len(d) <= 3:
                        why.append(f"defect support {len(d)} sites (> 3)")
                    if not all(r[1] == 0 and r[2] == 0 for r in d):
                        why.append("defect leaves the line")
                    near = [x for x in range(LX) if abs(offset(x, LX)) <= 32]
                    vals = np.concatenate([st[t][0][near, 0, 0], st[t][1][near, 0, 0]])
                    if not bool(np.all(((vals - c) % q <= 1) | ((vals - c) % q == q - 1))):
                        why.append("line value outside {-1,0,1}")
                    if not why and t % 3 == 0:
                        xs = [offset(r[0], LX) for r in d]
                        trail = min(xs) if sgn > 0 else max(xs)
                        x0 = trail if t == 0 else x0
                        if trail != x0 + sgn * (t // 3):
                            why.append("speed differs from 1/3")
                    if why:
                        ok_o = False
                        info.append(f"wing {wing} species {sp:+d} at t={t}: {', '.join(why)}")
                        break
        for sl in (1, -1):
            for sr in (1, -1):
                J = orbit(design(sl, sr, o), TQ0)
                A = orbit(design(sl, 0, o), TQ0)
                B = orbit(design(0, sr, o), TQ0)
                for t in range(TQ0 + 1):
                    if not all(np.array_equal((J[t][i] - N[t][i]) % q,
                                              ((A[t][i] - N[t][i]) + (B[t][i] - N[t][i])) % q) for i in (0, 1)):
                        ok_o = False
                        info.append(f"species pair ({sl:+d},{sr:+d}) not superposable at t={t}")
                        break
        print(f"  launch offset {o}: {'all Q0 clauses hold' if ok_o else 'fails: ' + '; '.join(info)}")
        if ok_o:
            chosen = o
            break
    check("Q0a a launch offset in the fixed family gives localized defects (<=3 sites, on the line, "
          "line values in {-1,0,1} within offset 32), speed 1/3, restored background, no interaction (all four species pairs)",
          chosen is not None,
          f"offset {chosen}; launch region [CX-{chosen + 3}, CX+{chosen + 3}]" if chosen else "no offset passes")
    if chosen is None:
        return finish(None)
    o = chosen

    # ---------------- windows and t_s (reference single-wing orbits only)
    TS_MAX = 20                 # t_s searched in [t_p + 1, TS_MAX)
    T_ref = TS_MAX + K
    N = orbit(design(0, 0, o), T_ref)
    ref = {(w, sp): orbit(design(sp if w == "A" else 0, sp if w == "B" else 0, o), T_ref)
           for w in "AB" for sp in (1, -1)}

    def window(w, t):
        xs = set()
        for sp in (1, -1):
            xs |= {r[0] for r in diffsites(ref[(w, sp)][t], N[t])}
        lo, hi = min(offset(x, LX) for x in xs) - PAD, max(offset(x, LX) for x in xs) + PAD
        return sorted((CX + u) % LX for u in range(lo, hi + 1))

    ts = None
    for t in range(TP + 1, TS_MAX):
        if setdist(window("A", t), window("B", t + K)) > K and setdist(window("B", t), window("A", t + K)) > K:
            ts = t
            break
    check("Q0b t_s exists under the plan §3 rule (first tick after t_p with both distances > k)",
          ts is not None, f"t_s = {ts}, k = {K}")
    if ts is None:
        return finish(None)
    TH = ts + K
    WS = {w: window(w, ts) for w in "AB"}
    WR = {w: window(w, TH) for w in "AB"}
    dAB, dBA = setdist(WS["A"], WR["B"]), setdist(WS["B"], WR["A"])
    print(f"  setting windows (offsets): A {[offset(x, LX) for x in WS['A']]}, B {[offset(x, LX) for x in WS['B']]}")
    print(f"  readout windows (offsets): A {[offset(x, LX) for x in WR['A']]}, B {[offset(x, LX) for x in WR['B']]}")
    # faithful-representative condition: the radius-TH ball of every window lifts injectively to Z^3 and
    # meets only initial data equal to the infinite designed line (no antipodal junction, no wrap)
    far = max(abs(offset(x, LX)) for w in "AB" for x in WS[w] + WR[w])
    check("Q0c box is faithful for the windows through t_s+k (M > 2(t_s+k), window offsets + t_s+k < LX/2 - 1)",
          M > 2 * TH and far + TH < LX // 2 - 1, f"M = {M}, t_s+k = {TH}, max |offset| = {far}")

    def content(s, xs):
        return tuple(int(s[i][x, 0, 0]) for x in xs for i in (0, 1))

    def write(s, xs, vals):
        s = (s[0].copy(), s[1].copy())
        it = iter(vals)
        for x in xs:
            for i in (0, 1):
                s[i][x, 0, 0] = next(it)
        return s

    # setting operations (defined from reference orbits at t_s; read and write only the wing window)
    SWAP = {}
    for w in "AB":
        cp, cm = content(ref[(w, 1)][ts], WS[w]), content(ref[(w, -1)][ts], WS[w])
        SWAP[w] = {cp: cm, cm: cp}

    def u_op(w, setting, window_content):
        return window_content if setting == 0 else SWAP[w].get(window_content, window_content)

    def apply(s, w, setting):
        return write(s, WS[w], u_op(w, setting, content(s, WS[w])))

    PAT = {(w, t): {content(ref[(w, 1)][t], WR[w] if t == TH else WS[w]): (0, 1),
                    content(ref[(w, -1)][t], WR[w] if t == TH else WS[w]): (1, -1)}
           for w in "AB" for t in (ts, TH)}
    PAT0 = {w: {content(ref[(w, 1)][TP], window(w, TP)): (0, 1), content(ref[(w, -1)][TP], window(w, TP)): (1, -1)}
            for w in "AB"}
    check("Q0d scoring patterns of the two species are distinct in every window used",
          all(len(PAT[k]) == 2 for k in PAT) and all(len(PAT0[w]) == 2 for w in "AB"))

    def score(pat, cont):
        port, val = pat.get(cont, (None, 1))     # R5 invalid-detection map: invalid scored +1
        return val, port is not None

    # C3 on definitions and on every pre-setting state
    c3 = True
    for sig in (1, -1):
        pre = orbit(design(sig, sig, o), ts)[ts]
        for w in "AB":
            for st_ in (0, 1):
                post = apply(pre, w, st_)
                c3 &= all(r[1] == 0 and r[2] == 0 and r[0] in WS[w] for r in diffsites(pre, post))
    c3 &= not (set(WS["A"]) & set(WS["B"]))
    check("C3 each setting operation reads its own window only (by construction) and writes only it; "
          "wing windows disjoint (R2 (ii))", c3)
    check("Q0e setting operations satisfy R2 (ii) on their definitions", c3)

    # C4 screening distance on G_phi (= nearest-neighbour graph of the box, C1/E(b))
    c4 = dAB > K and dBA > K
    check("C4 d_G(setting window A, readout window B) > k and d_G(setting window B, readout window A) > k",
          c4, f"{dAB} > {K}, {dBA} > {K}")

    # ---------------- joint records (first joint-record computation)
    def joint(b_active):
        """Joint records; b_active False gives wing B the identity for both settings (R5's law, K1)."""
        ledger, post_ok, states_K, lam_hidden = [], True, [], {}
        for sig in (1, -1):
            orb = orbit(design(sig, sig, o), ts)
            pre = orb[ts]
            states_K += orb
            lam = hashlib.sha256(pre[0].tobytes() + pre[1].tobytes()).hexdigest()[:16]
            hidden = np.ones((LX, M, M), bool)
            for x in WS["A"] + WS["B"]:
                hidden[x, 0, 0] = False
            lam_hidden[sig] = (pre[0][hidden].tobytes(), pre[1][hidden].tobytes())
            a0, _ = score(PAT[("A", ts)], content(pre, WS["A"]))
            b0, _ = score(PAT[("B", ts)], content(pre, WS["B"]))
            a00, _ = score(PAT0["A"], content(orb[TP], window("A", TP)))
            b00, _ = score(PAT0["B"], content(orb[TP], window("B", TP)))
            for x, y in PXY:
                pre_fields = {"prep_status": "prepared", "mismatch": False}
                elig = eligibility(pre_fields)
                s = apply(apply(pre, "A", x), "B", y if b_active else 0)
                sa, sb = sig * (-1) ** x, sig * (-1) ** (y if b_active else 0)
                refpost = orbit(design(sa, sb, o), ts)[ts]
                post_ok &= all(np.array_equal(s[i], refpost[i]) for i in (0, 1))
                for _ in range(K):
                    s = step(s)
                states_K.append(s)
                rawA, rawB = content(s, WR["A"]), content(s, WR["B"])
                a, va = score(PAT[("A", TH)], rawA)
                b, vb = score(PAT[("B", TH)], rawB)
                ledger.append(dict(id=f"s{sig:+d}x{x}y{y}", w=MU[sig] * PXY[(x, y)], eligible=elig, lam=lam,
                                   sigma=sig, prep=sig, x=x, y=y, a0=(a0, b0), a00=(a00, b00),
                                   recA=("A", x, ts, TH, rawA, va), recB=("B", y, ts, TH, rawB, vb),
                                   a=a, b=b, valid=(va, vb), losses=0))
        return ledger, post_ok, states_K, lam_hidden

    print("== joint records")
    ledger, post_ok, states_K, lam_hidden = joint(True)
    check("joint: each post-setting state equals the designed state of the delivered species pair at t_s",
          post_ok)
    check("joint: every scored record is valid (no invalid or multiple detection)",
          all(e["valid"] == (True, True) for e in ledger))
    # C2, C5, C6
    c2 = matched_law(ledger)
    check("C2 law of the response-complete pre-setting state equal across the four setting pairs", c2)
    c5 = all(sum(1 for e in ledger if (e["x"], e["y"]) == xy and e["eligible"]) == len(MU) for xy in PXY) \
        and all(all(k in e for k in ("recA", "recB", "valid", "losses", "prep")) for e in ledger)
    check("C5 ledger count equals the eligible cohort per setting pair; every record kept with raw fields", c5)
    c6 = eligibility.__code__.co_varnames[:1] == ("pre_fields",) and all(e["eligible"] for e in ledger)
    check("C6 eligibility reads only pre-t_s fields (its only argument)", c6)

    # E(b): G_phi^K on every state of the prepared class and along every orbit used
    eb = reading_set_on(states_K)
    check("E(b)/C1d G_phi^K equals the nearest-neighbour graph on every state used (both directions: "
          "dependence present on each edge, computed; rule text reads no other site, by inspection)", eb)

    # robustness: a larger box gives the same raw records
    rob = robust(o, ts, WS, WR, ledger)
    check("Q0f larger box (LX=160, M=18) gives identical raw records", rob)

    # D, NS on comparison (1)
    dep = d_check(ledger)
    ns = ns_check(ledger)
    fam_s = family_from(ledger, "a0")
    cfg_s = sorted({e["a0"] for e in ledger})
    fam_p = family_from(ledger, "a00")
    cfg_p = sorted({e["a00"] for e in ledger})
    fam_psi = family_from(ledger, "prep")
    fam_avg = family_from([dict(e, none=0) for e in ledger], "none")

    # supplementary extension: all four species pairs at t_s (not the support of mu)
    ext = []
    for sl in (1, -1):
        for sr in (1, -1):
            pre = orbit(design(sl, sr, o), ts)[ts]
            a0, _ = score(PAT[("A", ts)], content(pre, WS["A"]))
            b0, _ = score(PAT[("B", ts)], content(pre, WS["B"]))
            for x, y in PXY:
                s = apply(apply(pre, "A", x), "B", y)
                for _ in range(K):
                    s = step(s)
                a, _ = score(PAT[("A", TH)], content(s, WR["A"]))
                b, _ = score(PAT[("B", TH)], content(s, WR["B"]))
                ext.append(dict(w=Fr(1, 16), x=x, y=y, a0=(a0, b0), a=a, b=b))
    fam_ext = family_from(ext, "a0")
    gen_ext = all(marg(fam_ext[((q0, r0), x, y)], 0) == marg(fam_ext[((q0, -r0), x, y)], 0)
                  for q0 in (1, -1) for r0 in (1, -1) for x, y in PXY)

    # ---------------- controls K1-K5 (same functions)
    print("== controls")
    L1, post1, _, _ = joint(False)
    ctl = controls(L1, post1)
    check("C10 D, step 5.3 and NS are separate functions and result fields (K4 measures it)", ctl["K4"])
    check("C11 exact arithmetic: integer state arrays, Fraction weights and laws",
          all(a.dtype == np.int64 for e in states_K for a in e)
          and all(isinstance(e["w"], Fr) for e in ledger + L1)
          and all(isinstance(p, Fr) for d in fam_s.values() for p in d.values()))

    measured = dict(o=o, ts=ts, TH=TH, dAB=dAB, dBA=dBA, dep=dep, ns=ns, fam_s=fam_s, cfg_s=cfg_s,
                    fam_p=fam_p, cfg_p=cfg_p, fam_psi=fam_psi, fam_avg=fam_avg, gen_ext=gen_ext,
                    lam_hidden=lam_hidden, ledger=ledger, c1ok=c1ok, c3=c3, c4=c4, c2=c2, c5=c5,
                    c6=c6, eb=eb, ctl=ctl, WS=WS, WR=WR)
    return finish(measured)


def eligibility(pre_fields):
    return pre_fields["prep_status"] == "prepared" and not pre_fields["mismatch"]


def robust(o, ts, WS, WR, ledger):
    lx, m = 160, 18

    def content(s, xs):
        return tuple(int(s[i][x, 0, 0]) for x in xs for i in (0, 1))
    # windows map by offset (same CX), so the same site indices for offsets < LX/2
    wsA = [(CX + offset(x, LX)) % lx for x in WS["A"]]
    wsB = [(CX + offset(x, LX)) % lx for x in WS["B"]]
    wrA = [(CX + offset(x, LX)) % lx for x in WR["A"]]
    wrB = [(CX + offset(x, LX)) % lx for x in WR["B"]]
    ok = True
    for e in ledger:
        s = design(e["sigma"], e["sigma"], o, lx, m)
        for _ in range(ts):
            s = step(s)
        nA = e["recA"]  # raw record of the main box
        # rebuild the exchange from this box's own reference orbits
        for w, xs, setting in (("A", wsA, e["x"]), ("B", wsB, e["y"])):
            if setting == 1:
                rp = design(1 if w == "A" else 0, 1 if w == "B" else 0, o, lx, m)
                rm = design(-1 if w == "A" else 0, -1 if w == "B" else 0, o, lx, m)
                for _ in range(ts):
                    rp, rm = step(rp), step(rm)
                cp, cm = content(rp, xs), content(rm, xs)
                cur = content(s, xs)
                new = {cp: cm, cm: cp}.get(cur, cur)
                s = (s[0].copy(), s[1].copy())
                it = iter(new)
                for x in xs:
                    for i in (0, 1):
                        s[i][x, 0, 0] = next(it)
        for _ in range(K):
            s = step(s)
        ok &= content(s, wrA) == nA[4] and content(s, wrB) == e["recB"][4]
    return ok


def controls(L1, post1):
    res = {}
    # K1: R5's preloaded-reference law run natively in Q (wing B's setting operation the identity for
    # both settings), through the same windows, score() and analysis functions
    f1 = family_from([dict(e, none=0) for e in L1], "none")
    S1, _ = chsh_of(f1, 0)
    d1, n1 = d_check(L1), ns_check(L1)
    valid1 = all(e["valid"] == (True, True) for e in L1)
    res["K1"] = check("K1 screened CHSH control (R5 law in Q, scored Q records): S = 2, NS holds, D equality, "
                      "matched law, every record valid",
                      S1 == 2 and n1["A"] and n1["B"] and not any(d1.values()) and matched_law(L1)
                      and valid1 and post1, f"S = {S1}")
    # K2: PR law; NS passes; step 5.4 EXCLUDED
    L2 = []
    for x, y in PXY:
        for a in (0, 1):
            b = a ^ (x * y)
            L2.append(dict(w=PXY[(x, y)] * Fr(1, 2), lam=0, x=x, y=y, a=(-1) ** a, b=(-1) ** b, cfg=0,
                           recA=("A", x, a), recB=("B", y, b)))
    f2 = family_from(L2, "cfg")
    n2 = ns_check(L2)
    v2, why2 = rep54(f2, [0])
    res["K2"] = check("K2 PR countercontrol: NS passes and step 5.4 gives EXCLUDED",
                      n2["A"] and n2["B"] and v2 == "EXCLUDED", why2)
    # K3: identity table; product lift accepted, diag(1,1,1,-1) alone decides nothing
    f3 = {((q0, r0), x, y): {(q0, r0): Fr(1)} for q0 in (1, -1) for r0 in (1, -1) for x, y in PXY}
    cf3 = [(q0, r0) for q0 in (1, -1) for r0 in (1, -1)]
    init3 = {cf: basis(IDX[cf[0]] * 2 + IDX[cf[1]], 4) for cf in cf3}
    wP = dict(dA=2, dB=2, anc=1, kind="product", C={cf: eye(4) for cf in cf3}, init=init3,
              U={0: I2, 1: I2}, V={0: I2, 1: I2})
    D4 = mat([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, -1]])
    wJ = dict(dA=2, dB=2, anc=1, kind="joint", C={cf: eye(4) for cf in cf3}, init=init3,
              M={xy: D4 for xy in PXY})
    v3a, _ = rep54(f3, cf3, wP)
    v3b, why3b = rep54(f3, cf3, wJ)
    res["K3"] = check("K3 lift countercontrol: product lift VERIFIED; diag(1,1,1,-1) alone gives OPEN",
                      v3a == "VERIFIED" and v3b == "OPEN" and schmidt_rank(D4, 2, 2) == 2,
                      f"{v3a}; {v3b} ({why3b})")
    # K4: R6 model a = h xor xy, b = h with h in the conditioning
    L4 = []
    for h in (0, 1):
        for x, y in PXY:
            a, b = h ^ (x * y), h
            L4.append(dict(w=Fr(1, 2) * PXY[(x, y)], lam=h, x=x, y=y, a=(-1) ** a, b=(-1) ** b, cfg=h,
                           recA=("A", x, a), recB=("B", y, b)))
    f4 = family_from(L4, "cfg")
    h4 = h3_round(f4, [0, 1])
    d4, n4 = d_check(L4), ns_check(L4)
    res["K4"] = check("K4 pointwise-dependence countercontrol: step 5.3 fails at each h; NS passes; D detects",
                      not any(h4.values()) and n4["A"] and n4["B"] and d4["A_on_y"],
                      f"5.3 per h {h4}; D {d4}")
    # K5: pre-setting law correlated with settings at balanced setting frequencies
    L5 = [dict(w=Fr(1, 4), lam=x ^ y, x=x, y=y, a=1, b=1, recA=("A", x), recB=("B", y)) for x, y in PXY]
    res["K5"] = check("K5 matched-law countercontrol: balanced frequencies, mismatch detected",
                      balanced(L5) and not matched_law(L5))
    return res


def finish(m):
    print("== summary")
    if m is None:
        print("VERDICT unit INCONCLUSIVE at Q0")
        return 1
    ctl = m["ctl"]
    green = all(ctl.values())
    print(f"CONTROLS K1-K5: {'all green' if green else 'FAILED: ' + ', '.join(k for k, v in ctl.items() if not v)}")
    allchecks = all(ok for _, ok in RESULTS)
    if not green:
        print("VERDICTS VOID (failed control)")
        return 1
    q0 = [(n, ok) for n, ok in RESULTS if n.startswith("Q0")]
    if not all(ok for _, ok in q0):
        print("VERDICT unit INCONCLUSIVE at Q0 (" + ", ".join(n.split()[0] for n, ok in q0 if not ok) + ")")
        return 1
    cks = [(n, ok) for n, ok in RESULTS if n.startswith("C") or n.startswith("E(b)/C1d") or n.startswith("joint")]
    if not all(ok for _, ok in cks):
        print("VERDICTS VOID (failed checkpoint: " + ", ".join(n.split()[0] for n, ok in cks if not ok) + ")")
        return 1
    led = m["ledger"]
    # ---- comparison (2): formation decided from the reading set (C1b, E(b))
    F = "FAIL" if (m["c1ok"] and m["eb"]) else "INCONCLUSIVE"
    print(f"VERDICT Q0: PASS ({', '.join(n.split()[0] for n, _ in q0)} all pass; offset {m['o']}, "
          f"t_s = {m['ts']}, k = {K})")
    print(f"VERDICT F (comparison 2): {F} -- every G_phi^K of Q is the nearest-neighbour graph; "
          "no preparation-indexed edge exists")
    print("VERDICT comparison (2): " + ("REFUTED-AT-formation (no physical link reached); P, N, G, K6 NOT EVALUATED"
                                        if F == "FAIL" else "INCONCLUSIVE"))
    # ---- comparison (1)
    dep, ns = m["dep"], m["ns"]
    print(f"VERDICT E(a): graph distances {m['dAB']}, {m['dBA']} vs k = {K}; wave-cone reach k/sqrt3: "
          f"{'screened' if 3 * min(m['dAB'], m['dBA']) ** 2 > K * K else 'not screened'}; packet-cone reach k/3: "
          f"{'screened' if 3 * min(m['dAB'], m['dBA']) > K else 'not screened'} (candidate metrics)")
    print(f"VERDICT E(b): G_phi^K = G_phi^ref (nearest-neighbour) on K = supp mu: {m['eb']}")
    print(f"VERDICT E(c): NS wing A {ns['A']}, wing B {ns['B']}")
    hyp = m["c1ok"] and m["c3"] and m["c4"] and m["c2"]
    Dres = "PASS" if any(dep.values()) else "FAIL"
    print(f"VERDICT D: {Dres} (B on x: {dep['B_on_x']}; A on y: {dep['A_on_y']})")
    if Dres == "FAIL" and hyp:
        cls = "SCREENED"
    elif Dres == "PASS" and not (ns["A"] and ns["B"]):
        cls = "DEPENDENCE-SIGNALLING"
    elif Dres == "PASS":
        cls = "DEPENDENCE-NO-SIGNALLING"
    else:
        cls = "INCONCLUSIVE"
    print(f"VERDICT comparison (1): {cls}" + ("; NS, B, QB NOT EVALUATED as gates" if cls == "SCREENED" else ""))
    # response table per lambda
    for sg in (1, -1):
        lam = next(e["lam"] for e in led if e["sigma"] == sg)
        t = {(e["x"], e["y"]): (e["a"], e["b"]) for e in led if e["lam"] == lam}
        print(f"  response table sigma={sg:+d} (lambda {lam}): q0={t[(0, 0)][0]:+d} q1={t[(1, 0)][0]:+d} "
              f"r0={t[(0, 0)][1]:+d} r1={t[(0, 1)][1]:+d}")
    # ---- §5
    fs, cs, fp, cp = m["fam_s"], m["cfg_s"], m["fam_p"], m["cfg_p"]
    for name, fam, cfgs in (("t_s", fs, cs), ("t_p", fp, cp)):
        print(f"VERDICT 5.2 cut {name}: admitted configurations {cfgs}; factorization (Eqs. 11, 21): "
              f"{factorizes(fam, cfgs)}")
    # H2: correlations of the wing configurations with the preparation record and the hidden line
    p_joint = defaultdict(Fr)
    for e in led:
        if (e["x"], e["y"]) == (0, 0):
            p_joint[(e["a0"], e["prep"])] += e["w"] * 4
    pc, pr = defaultdict(Fr), defaultdict(Fr)
    for (cf, rr), v in p_joint.items():
        pc[cf] += v
        pr[rr] += v
    prod = all(p_joint.get((cf, rr), Fr(0)) == pc[cf] * pr[rr] for cf in pc for rr in pr)
    hid_const = len(set(m["lam_hidden"].values())) == 1
    print(f"VERDICT 5.2 H2 at t_s, unconditioned: composite independent of preparation record: {prod}; "
          f"hidden line state outside the windows constant across sigma: {hid_const}")
    print(f"VERDICT 5.2 H2 at t_s, conditioned on c_1(Psi): composite configuration a point mass: "
          f"{all(len(fs[(cf, 0, 0)]) == 1 for cf in cs)}")
    h3 = h3_round(fs, cs)
    print(f"VERDICT 5.3 CHSH-round H3 (Eqs. 26-27) at each admitted (a0,b0) at t_s: {h3}")
    print(f"VERDICT 5.3 general form (Eqs. 22-24) on admitted configurations: vacuous (each a0 admits one b0: "
          f"{sorted(cs)}); supplementary four-species extension: b0-independence {m['gen_ext']}")
    print(f"VERDICT 5.3 NS (averaged): wing A {ns['A']}, wing B {ns['B']}")
    # 5.4 witnesses
    w1 = dict(dA=2, dB=2, anc=1, kind="product", C={cf: eye(4) for cf in cs},
              init={cf: basis(IDX[cf[0]] * 2 + IDX[cf[1]], 4) for cf in cs}, U={0: I2, 1: X2}, V={0: I2, 1: X2})
    v1, why1 = rep54(fs, cs, w1)
    cpsi = sorted({e["prep"] for e in led})
    w2 = dict(dA=2, dB=2, anc=1, kind="product", C={1: eye(4), -1: kron(X2, X2)},
              init={sg: basis(0, 4) for sg in cpsi}, U={0: I2, 1: X2}, V={0: I2, 1: X2})
    v2, why2 = rep54(m["fam_psi"], cpsi, w2)
    # supplementary: averaged law, one preparation unitary, ancilla in wing A
    I4 = eye(4)
    Hanc = kron(kron(H2, I2), I2)

    def perm(f):
        Pm = [[S2(0)] * 8 for _ in range(8)]
        for i in range(8):
            Pm[f(i)][i] = S2(1)
        return Pm

    cnotA = perm(lambda i: i ^ (2 if i & 4 else 0))   # ancilla bit 4 controls wing-A bit 2
    cnotB = perm(lambda i: i ^ (1 if i & 4 else 0))   # ancilla controls wing-B bit 1
    Cav = mm(cnotB, mm(cnotA, Hanc))
    w3 = dict(dA=4, dB=2, anc=2, kind="product", C={0: Cav}, init={0: basis(0, 8)},
              U={0: kron(I2, I2), 1: kron(I2, X2)}, V={0: I2, 1: X2})
    v3, why3 = rep54(m["fam_avg"], [0], w3)
    print(f"VERDICT 5.4 family rooted at admitted (a0,b0) at t_s: {v1} ({why1})")
    print(f"VERDICT 5.4 family conditioned on c_1(Psi), fixed initial configuration: {v2} ({why2})")
    print(f"VERDICT 5.4 supplementary, averaged law with one ancilla in wing A: {v3} ({why3})")
    for cf in cs:
        S, E = chsh_of(fs, cf)
        print(f"  5.4 measurement at {cf}: correlators {[str(E[k]) for k in sorted(E)]}, S = {S}")
    print(f"CHECKS: {'all hold' if allchecks else 'SOME FAILED'}")
    return 0 if allchecks else 1


if __name__ == "__main__":
    sys.exit(main())
