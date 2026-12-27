"""MEAS-MOVE (#914): computed checks, controls, MeasT lines at w = 1 and w = 0, the MM6 table,
and the plan section 5 labels.

Exhaustive exact evaluation of the definitions of PLAN.md section 2 on the finite systems of the
controls, independent of the kernel proofs in ../lean/MeasMove.lean. The labels of plan section 5
read which named theorems ../lean/MeasMove.out reports with admissible axioms; every label line is
printed only over "controls: all pass".

Writer readings, fixed before the first run:
  W1  "D2 passes exactly at tap-phase times" (delay line, reader = tap) is read as: the completion
      times a + k of the tap's access events are exactly the tap's read phases at which it receives
      the record, t = 0 (mod 4), t >= 4.
  W2  Stated times: s = 1 for the wire systems (the first time the moving holder can meet (M1)),
      s = 0 for the D2-only rows (plate, clockAdd, screening system), s = 1 for wireLatch.
  W3  Declared groups (D1): the wire's cyclic translations for the bare wire and both delay lines;
      the trivial group otherwise. Declared regions: single cells.
  W4  Isolated latch, "all regions disjoint from it": the empty region and {c}, as masked readers.
  W5  wireLatch holder trajectory: wire cell 0 at t = 0, wire cell 1 at t = 1, the latch from t = 2.
  W6  "bareWire, all cells disjoint from the holder": the reader family is every single cell; the
      access event found must use a cell other than the holder at a.
"""
import itertools
import os
import re
import sys

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


class System:
    def __init__(self, name, states, step, P):
        self.name, self.states, self.step = name, list(states), step
        self.P = [x for x in self.states if P(x)]
        # iterate maps on P until the vector of images repeats
        seq, seen, cur = [], {}, tuple(self.P)
        while cur not in seen:
            seen[cur] = len(seq)
            seq.append(cur)
            cur = tuple(step(y) for y in cur)
        self.seq, self.n0 = seq, seen[cur]
        self.per = len(seq) - self.n0

    def at(self, n):
        if n >= len(self.seq):
            n = self.n0 + (n - self.n0) % self.per
        return self.seq[n]

    def kmax(self):
        return len(self.seq) + self.per


def holds(sy, o, n, f):
    m = {}
    for x, y in zip(sy.P, sy.at(n)):
        if m.setdefault(o(y), f(x)) != f(x):
            return False
    return True


def m3(sy, f):
    return len({f(x) for x in sy.P}) >= 2


def m1(sy, o, piT, piC, s, f):
    det = {}
    fac = all(det.setdefault(piT(x), f(x)) == f(x) for x in sy.P)
    return fac and not holds(sy, o, 0, f) and not holds(sy, piC, 0, f) and holds(sy, o, s, f)


def m2t(sy, o, s, w, f):
    return all(holds(sy, o(t), t, f) for t in range(s, s + w + 1))


def screened(sy, rho, oa, a, k):
    m = {}
    for ya, yk in zip(sy.at(a), sy.at(a + k)):
        key = (rho(ya), oa(ya))
        if m.setdefault(key, rho(yk)) != rho(yk):
            return False
    return True


def access_events(sy, rho, o, f, a):
    """All k in [1, kmax] with (A1)-(A3) at a; periodic beyond, so this is exhaustive."""
    if holds(sy, rho, a, f):
        return []
    return [k for k in range(1, sy.kmax() + 1)
            if holds(sy, rho, a + k, f) and screened(sy, rho, o(a), a, k)]


def d2(sy, readers, o, s, w, f):
    if not m2t(sy, o, s, w, f):
        return False, None
    for name, rho in readers:
        for a in range(s, s + w + 1):
            ks = access_events(sy, rho, o, f, a)
            if ks:
                return True, (name, a, ks[0])
    return False, None


def d1(sy, group, regions, os_, s, w, f):
    for tau, tinv in group:
        if any(tau(sy.step(x)) != sy.step(tau(x)) for x in sy.states):
            continue

        def orb(t, tinv=tinv):
            def o(y):
                for _ in range(max(t - s, 0)):
                    y = tinv(y)
                return os_(y)
            return o
        ok_reg = True
        for t in range(0, s + w + 1):
            vec = [orb(t)(y) for y in sy.states]
            if not any(vec == [r(y) for y in sy.states] for r in regions):
                ok_reg = False
        if ok_reg and m2t(sy, orb, s, w, f):
            return True
    return False


B = (False, True)

# ---- systems ----
def bw(x):
    return (x[3], x[0], x[1], x[2])


def bwinv(x):
    return (x[1], x[2], x[3], x[0])


def cell(j):
    return lambda x: x[j]


S4 = list(itertools.product(B, repeat=4))
bare = System("bareWire", S4, bw, lambda x: True)

S5 = [(w, tp) for w in S4 for tp in B]
dl0 = System("delay line, tap decoupled", S5, lambda y: (bw(y[0]), y[1]), lambda y: True)
dlT = System("delay line, tap copies cell 3", S5, lambda y: (bw(y[0]), y[0][3]), lambda y: True)
iso = System("isolated latch", list(itertools.product(B, B)), lambda x: (x[0], not x[1]),
             lambda x: True)


def wl_step(x):
    c, (x0, x1, x2), l = x
    w = (x2, x0, x1)
    if c == 1:
        return ((c + 1) % 3, (w[0], w[1], l), w[2])
    return ((c + 1) % 3, w, l)


WLS = [(c, w, l) for c in range(3) for w in itertools.product(B, repeat=3) for l in B]
wl = System("wireLatch", WLS, wl_step, lambda x: x[0] == 0 and x[2] is False)


def plate_step(x):
    c, h, tg = x
    return ((c + 1) % 4, tg, h) if c == 0 else ((c + 1) % 4, h, tg)


plate = System("plate", [(c, h, tg) for c in range(4) for h in B for tg in B], plate_step,
               lambda x: x[0] == 0 and x[1] is False)


def ca_step(x):
    c, h, tg, e = x
    return ((c + 1) % 3, (h + tg) % 2, tg, e) if c == 0 else ((c + 1) % 3, h, tg, e)


clockadd = System("clockAdd", [(c, h, tg, e) for c in range(3) for h in (0, 1) for tg in (0, 1)
                               for e in (0, 1)], ca_step, lambda x: x[0] == 0 and x[1] == 0)
precorr = System("preCorr", list(itertools.product(B, repeat=3)), lambda x: (x[2], x[1], x[0]),
                 lambda x: x[0] is False and x[2] == x[1])
CPS = [(b, c, h, r, r1) for b in B for c in B for h in B for r in itertools.product(B, B) for r1 in B]
cp = System("screening system", CPS, lambda x: (x[0], x[1], x[0], (x[0], x[1]), x[2]),
            lambda x: x[2] is False and x[3] == (False, False) and x[4] is False)

# trajectories, targets, declared groups and regions
bw_hold = lambda t: (lambda x: x[t % 4])
dl_hold = lambda t: (lambda y: y[0][t % 4])
f_bw = lambda x: x[0]
f_dl = lambda y: y[0][0]


def power(fn, k):
    def g(x):
        for _ in range(k):
            x = fn(x)
        return x
    return g


BW_G = [(power(bw, k), power(bwinv, k)) for k in range(4)]
DL_G = [(power(lambda y: (bw(y[0]), y[1]), k), power(lambda y: (bwinv(y[0]), y[1]), k))
        for k in range(4)]
BW_REG = [cell(j) for j in range(4)]
DL_REG = [(lambda j: (lambda y: y[0][j]))(j) for j in range(4)]
wl_hold = lambda t: ((lambda x: x[1][0]) if t == 0 else (lambda x: x[1][1]) if t == 1
                     else (lambda x: x[2]))
cp_hold = lambda t: (lambda x: x[0]) if t == 0 else (lambda x: x[2])

lines, ctl = [], []


def out(s=""):
    lines.append(s)


def control(name, got, want):
    ctl.append((name, got == want))
    out(f"  {'PASS' if got == want else 'FAIL'}  {name}: {got} (required {want})")


out("MEAS-MOVE computed checks (comp/meas_move.py)")
out()
out("## Controls (plan section 4)")
W_RANGE = range(0, 4)
S_RANGE = range(0, 9)

# 1. decoupled tap
r = all(m2t(dl0, dl_hold, s, w, f_dl) for s in S_RANGE for w in W_RANGE)
control("delay line, tap decoupled: D0 for s = 0..8, w = 0..3", r, True)
r = all(d1(dl0, DL_G, DL_REG, dl_hold(s), s, w, f_dl) for s in S_RANGE for w in W_RANGE)
control("delay line, tap decoupled: D1 for s = 0..8, w = 0..3", r, True)
r = any(d2(dl0, [("tap", lambda y: y[1])], dl_hold, s, w, f_dl)[0] for s in S_RANGE for w in W_RANGE)
control("delay line, tap decoupled: D2 with {tap} for some s = 0..8, w = 0..3", r, False)

# 2. tapped delay line: completion times (W1)
tap = lambda y: y[1]
comp_times = sorted({a + k for a in range(0, 13) for k in access_events(dlT, tap, dl_hold, f_dl, a)
                     if a + k <= 16})
want = [t for t in range(0, 17) if t % 4 == 0 and t >= 4]
control("delay line, {tap}: completion times a + k <= 16 of access events (W1)", comp_times, want)
starts = [a for a in range(0, 13) if access_events(dlT, tap, dl_hold, f_dl, a)]
out(f"        access start times a <= 12 (any k >= 1): {starts}")
out(f"        access start times a <= 12 with k = 1: "
    f"{[a for a in range(0, 13) if 1 in access_events(dlT, tap, dl_hold, f_dl, a)]}")

# 3. wireLatch
lat = lambda x: x[2]
f_wl = lambda x: x[1][0]
ok, ev = d2(wl, [("latch", lat)], wl_hold, 1, 1, f_wl)
control("wireLatch, {latch}, s = 1, w = 1: D2", ok, True)
control("wireLatch: access at the latch time a = 1 with k = 1, (A3) holds",
        1 in access_events(wl, lat, wl_hold, f_wl, 1), True)
out(f"        access start times a <= 8: "
    f"{[a for a in range(0, 9) if access_events(wl, lat, wl_hold, f_wl, a)]}")

# 4. isolated latch
iso_readers = [("empty", lambda x: (False, False)), ("{c}", lambda x: (False, x[1]))]
r = all(m2t(iso, lambda t: (lambda x: x[0]), s, w, lambda x: x[0]) for s in S_RANGE for w in W_RANGE)
control("isolated latch: D0 for s = 0..8, w = 0..3", r, True)
r = any(d2(iso, iso_readers, lambda t: (lambda x: x[0]), s, w, lambda x: x[0])[0]
        for s in S_RANGE for w in W_RANGE)
control("isolated latch, regions disjoint from it: D2 for some s, w", r, False)

# 5. plate and clockAdd
ok_p, ev_p = d2(plate, [("holder", lambda x: x[1])], lambda t: (lambda x: x[2]), 0, 0, lambda x: x[2])
control("plate, {holder}, holder trajectory the target cell, s = 0, w = 0: D2", ok_p, True)
control("plate: the access event is at the trigger time a = 0", ev_p is not None and ev_p[1] == 0,
        True)
ok_c, ev_c = d2(clockadd, [("holder", lambda x: x[1])], lambda t: (lambda x: x[2]), 0, 0,
                lambda x: x[2])
control("clockAdd, {holder}, holder trajectory the target cell, s = 0, w = 0: D2", ok_c, True)
control("clockAdd: the access event is at the trigger time a = 0", ev_c is not None and ev_c[1] == 0,
        True)

# 6. preCorr
pc_piC = lambda x: (x[0], x[2])
r = any(m1(precorr, lambda x: x[0], lambda x: x[1], pc_piC, s, lambda x: x[1]) for s in range(0, 9))
control("preCorr, {holder cell}: M1 for some s = 0..8 (so MeasT_2 for some s)", r, False)

# 7. screening
rp, r1 = (lambda x: x[3]), (lambda x: x[4])
a0 = [k for k in range(1, cp.kmax() + 1) if holds(cp, rp, k, f_bw) and not holds(cp, rp, 0, f_bw)]
a3 = [k for k in a0 if screened(cp, rp, cp_hold(0), 0, k)]
control("screening, reader copies (b, c): (A1), (A2) at a = 0 for every k <= kmax",
        a0 == list(range(1, cp.kmax() + 1)), True)
control("screening, reader copies (b, c): (A3) at a = 0 for some k", bool(a3), False)
control("screening, reader copies (b, c): D2 at s = 0, w = 1",
        d2(cp, [("r", rp)], cp_hold, 0, 1, f_bw)[0], False)
control("screening, reader copies the holder: D2 at s = 0, w = 1",
        d2(cp, [("r'", r1)], cp_hold, 0, 1, f_bw)[0], True)

# 8. bare wire, all cells
allc = [(f"cell {j}", cell(j)) for j in range(4)]
res = [d2(bare, allc, bw_hold, s, w, f_bw) for s in S_RANGE for w in W_RANGE]
okb = all(ok for ok, _ in res)
disj = all(ev is not None and ev[0] != f"cell {ev[1] % 4}" for ok, ev in res)
control("bareWire, all cells: D2 for s = 0..8, w = 0..3", okb, True)
control("bareWire: each access uses a cell other than the holder at a (W6)", disj, True)

controls_ok = all(c for _, c in ctl)
out()
out(f"controls: {'all pass' if controls_ok else 'FAIL'} ({sum(c for _, c in ctl)}/{len(ctl)})")

# ---- MeasT lines ----
out()
out("## MeasT_0, MeasT_1, MeasT_2 at w = 1 and w = 0 (stated s per W2)")
rows = [
    ("bareWire, moving cell", bare, bw_hold, lambda x: x[0], lambda x: x[1:], f_bw, 1, BW_G, BW_REG,
     allc),
    ("delay line, tap decoupled", dl0, dl_hold, lambda y: y[0][0], lambda y: (y[0][1:], y[1]), f_dl,
     1, DL_G, DL_REG, [("tap", tap)]),
    ("delay line, tap copies cell 3", dlT, dl_hold, lambda y: y[0][0], lambda y: (y[0][1:], y[1]),
     f_dl, 1, DL_G, DL_REG, [("tap", tap)]),
    ("wireLatch, wire then latch", wl, wl_hold, lambda x: x[1][0], lambda x: (x[0], x[1][1:], x[2]),
     f_wl, 1, [(lambda x: x, lambda x: x)], [lambda x: x[1][0], lambda x: x[1][1],
                                              lambda x: x[1][2], lat], [("latch", lat)]),
]
meas = {}
for name, sy, o, piT, piC, f, s, G, REG, rd in rows:
    for w in (1, 0):
        t0 = m1(sy, o(s), piT, piC, s, f) and m2t(sy, o, s, w, f) and m3(sy, f)
        t1 = m1(sy, o(s), piT, piC, s, f) and d1(sy, G, REG, o(s), s, w, f) and m3(sy, f)
        t2 = m1(sy, o(s), piT, piC, s, f) and d2(sy, rd, o, s, w, f)[0] and m3(sy, f)
        meas[(name, w)] = (t0, t1, t2)
        out(f"  w = {w}  {name} (s = {s}): MeasT_0 {'passes' if t0 else 'fails'}; "
            f"MeasT_1 {'passes' if t1 else 'fails'}; MeasT_2 {'passes' if t2 else 'fails'}")

# ---- MM6 table ----
out()
out("## MM6: least region holding site 0's initial pair, ring leap(waveHom 1 L q 1)")


def rank(rows, q):
    M = [r[:] for r in rows]
    rk = 0
    n = len(M[0]) if M else 0
    for c in range(n):
        p = next((i for i in range(rk, len(M)) if M[i][c] % q), None)
        if p is None:
            continue
        M[rk], M[p] = M[p], M[rk]
        inv = pow(M[rk][c], q - 2, q)
        M[rk] = [x * inv % q for x in M[rk]]
        for i in range(len(M)):
            if i != rk and M[i][c] % q:
                fct = M[i][c]
                M[i] = [(a - fct * b) % q for a, b in zip(M[i], M[rk])]
        rk += 1
    return rk


def step_matrix(L, q):
    n = 2 * L
    A = [[0] * n for _ in range(n)]
    for i in range(L):
        A[2 * i][2 * i + 1] = 1
        A[2 * i + 1][2 * ((i - 1) % L) + 1] += 1
        A[2 * i + 1][2 * ((i + 1) % L) + 1] += 1
        A[2 * i + 1][2 * i] = (A[2 * i + 1][2 * i] - 1) % q
    return A


def mul(A, Bm, q):
    return [[sum(a * b for a, b in zip(r, c)) % q for c in zip(*Bm)] for r in A]


def formula(L, q, t):
    P = q * L // 2
    tau = t % P
    return min(2 * tau + 1, 2 * (P - tau) + 1, L)


mm6_ok = True
first_fail = None
for L in (2, 4, 6, 8, 10):
    for q in (3, 5):
        n = 2 * L
        A = step_matrix(L, q)
        M = [[int(i == j) for j in range(n)] for i in range(n)]
        P = q * L // 2
        ks, uniq, suppok = [], True, True
        tgt = [[int(j == 0) for j in range(n)], [int(j == 1) for j in range(n)]]
        for t in range(0, 2 * P):
            holding = []
            for k in range(0, L + 1):
                for R in itertools.combinations(range(L), k):
                    rows_ = [M[2 * j] for j in R] + [M[2 * j + 1] for j in R]
                    if not rows_:
                        ok = False
                    else:
                        ok = rank(rows_ + tgt, q) == rank(rows_, q)
                    if ok:
                        holding.append(set(R))
                if holding:
                    break
            kmin = min(len(R) for R in holding)
            ks.append(kmin)
            uniq &= len(holding) == 1
            # propagator support: impulses at m reaching site 0's pair after t steps
            supp = {m for m in range(L) if any(M[r][c] % q for r in (0, 1) for c in (2 * m, 2 * m + 1))}
            suppok &= holding == [supp]
            if kmin != formula(L, q, t) and first_fail is None:
                first_fail = (L, q, t)
            M = mul(A, M, q)
        okf = all(ks[t] == formula(L, q, t) for t in range(len(ks)))
        mm6_ok &= okf and uniq and suppok
        out(f"  L = {L:2d} q = {q}: k(t), t = 0..{2 * P - 1}: {' '.join(map(str, ks))}")
        out(f"         formula {'matches' if okf else 'FAILS'}; least region unique: {uniq}; "
            f"equals propagator support: {suppok}")

# brute-force control at L = 4, q = 3 and L = 2, q = 3 (fibres over all states)
bf_ok = True
for L, q in ((2, 3), (4, 3)):
    def ring_step(x):
        return tuple((x[i][1], (x[(i - 1) % L][1] + x[(i + 1) % L][1] - x[i][0]) % q) for i in range(L))
    states = [tuple(zip(v[0::2], v[1::2])) for v in itertools.product(range(q), repeat=2 * L)]
    cur = {s: s for s in states}
    for t in range(0, q * L):
        kmin = None
        for k in range(0, L + 1):
            for R in itertools.combinations(range(L), k):
                m, ok = {}, True
                for s0, s in cur.items():
                    if m.setdefault(tuple(s[j] for j in R), s0[0]) != s0[0]:
                        ok = False
                        break
                if ok:
                    kmin = k
                    break
            if kmin is not None:
                break
        bf_ok &= kmin == formula(L, q, t)
        cur = {s0: ring_step(s) for s0, s in cur.items()}
    out(f"  brute-force fibre control L = {L}, q = {q}, t = 0..{q * L - 1}: "
        f"{'matches formula' if bf_ok else 'FAILS'}")
mm6_ok &= bf_ok

# ---- labels ----
out()
out("## Labels (plan section 5)")
here = os.path.dirname(os.path.abspath(__file__))
leanout = open(os.path.join(here, "..", "lean", "MeasMove.out"), encoding="utf-8").read()
proved = set()
for line in leanout.splitlines():
    mt = re.match(r"'MeasMove\.(\S+)' (depends on axioms: \[(.*)\]|does not depend on any axioms)",
                  line)
    if mt:
        ax = set(a.strip() for a in mt.group(3).split(",")) if mt.group(3) else set()
        if ax <= ALLOWED:
            proved.add(mt.group(1))
need = {
    "MM1": ["MM1_joint", "MM1_const", "MM1_joint_not_M1"],
    "MM2": ["MM2_relabel", "relabel_self_not_M1", "MM2_bw_not_M1"],
    "MM3": ["MM3_orbit", "bw_D0", "bw_D1"],
    "MM4": ["hop_access", "D2_of_hop", "bw_D2", "control_iso_latch"],
    "MM5": ["MM5_D2_D0", "control_dl0"],
    "MM6": ["region_holds_iff", "least_region", "MM6_ring", "MM6_least"],
    "MM7": ["M2T_relabelInvariant", "MM7_no_go", "D2_not_relabelInvariant",
            "M1_not_relabelInvariant"],
}
mm = {k: all(n in proved for n in v) for k, v in need.items()}
for k in sorted(mm):
    out(f"  {k} kernel-proved: {mm[k]}")
sep1 = meas[("delay line, tap copies cell 3", 1)][2] and not meas[("delay line, tap decoupled", 1)][2]
sep0 = meas[("delay line, tap copies cell 3", 0)][2] and not meas[("delay line, tap decoupled", 0)][2]
out(f"  D2 with the designated tap separates delay line from decoupled carrier: w = 1 {sep1}; "
    f"w = 0 {sep0}")
out()
if not controls_ok:
    out("No verdict: a control failed.")
else:
    out("controls: all pass")
    if mm["MM1"] and mm["MM2"]:
        out("MOVE-REDUCES: A moving record satisfies M2 for the joint holder over its window, and an "
            "orbit of a declared symmetry is same-holder retention for the relabelled dynamics.")
    if mm["MM4"] and mm["MM5"]:
        out("ACCESS-NEEDS-INTERFACE: D2 separates the delay line from the decoupled carrier for a "
            "reader family fixed before evaluation, and does not with unrestricted region readers "
            "on the bare wire.")
    if not sep1:
        out("NO-SEPARATION (w = 1): D0-D2 do not capture the owner's distinction.")
    if not sep0:
        out("NO-SEPARATION (w = 0): D0-D2 do not capture the owner's distinction.")
    if mm["MM6"] and mm6_ok:
        out("RING-CONE: the formula k(t) = min(2 tau + 1, 2(qL/2 - tau) + 1, L) is kernel-proved for "
            "all even L and odd q > 1; the computed table (L <= 10, q in {3, 5}) agrees.")
    elif first_fail is not None:
        out(f"RING-CONE-FAILS: first failing (L, q, t) = {first_fail}.")
    if mm["MM7"]:
        out("FRAME-NEEDED: No criterion in MM7's class separates the bare wire from same-holder "
            "retention under the identity dynamics.")

# ---- appended output (result review F1, F2); the lines above are unchanged ----
out()
out("## D2 separation by (s, w): delay line, {tap} vs decoupled carrier, {tap}")
out("  Y: D2 holds on the tapped delay line and fails on the decoupled carrier; n: otherwise")
out("  s:     " + " ".join(f"{s:2d}" for s in range(0, 13)))
nosep = []
for w in range(0, 4):
    row = []
    for s in range(0, 13):
        t_ok = d2(dlT, [("tap", tap)], dl_hold, s, w, f_dl)[0]
        c_ok = d2(dl0, [("tap", tap)], dl_hold, s, w, f_dl)[0]
        sep = t_ok and not c_ok
        row.append(" Y" if sep else " n")
        if not sep:
            nosep.append((s, w, t_ok, c_ok))
    out(f"  w = {w}: " + " ".join(row))
out("  no separation at (s, w; D2 tapped, D2 decoupled): "
    + (", ".join(f"({s}, {w}; {t}, {c})" for s, w, t, c in nosep) if nosep else "none"))

out()
out("## Joint holder over [1, 1 + w] on the bare wire: (M1) at s = 1")
for w in range(0, 4):
    cells = [(1 + i) % 4 for i in range(w + 1)]
    oj = (lambda cs: (lambda x: tuple(x[j] for j in cs)))(cells)
    r = m1(bare, oj, lambda x: x[0], lambda x: x[1:], 1, f_bw)
    out(f"  w = {w}: cells {cells}: M1 {'holds' if r else 'fails'}")

print("\n".join(lines))
