#!/usr/bin/env python3
"""Exhaustive enumeration for PLAN.md (probability selection, #914 / #1059).

Repeated capture by the #1732 two-port threshold detector with its dose
counters and priority carried over between slots.  Arm A: carry-over only.
Arm B: carry-over plus the named hypothesis H-BACK.  H-RENEW and H-DOSE are
conditional inputs in both arms.  Integer and rational arithmetic only;
stdout is deterministic.

Usage:  python3 probsel.py [--through ck0|ck1|ck2|ck3|ck4]
"""
import hashlib
import pathlib
import re
import sys
from fractions import Fraction as Fr
from itertools import product

HERE = pathlib.Path(__file__).resolve().parent
PLAN_SHA = "35ff7688f95c5ff96e1e53c28b752e4a52f072406c09191f206e86597fe5cbe1"
MOD = 32
THR = 8
NONE = 2          # outcome symbol for "no capture"
SYM = {0: "0", 1: "1", NONE: "-"}
ARMS = ("A", "B")

STAGES = ("ck0", "ck1", "ck2", "ck3", "ck4")
THROUGH = "ck4"
if "--through" in sys.argv:
    THROUGH = sys.argv[sys.argv.index("--through") + 1]
    assert THROUGH in STAGES, THROUGH


def fs(x):
    x = Fr(x)
    return str(x.numerator) if x.denominator == 1 else f"{x.numerator}/{x.denominator}"


def fv(v):
    return "(" + ", ".join(fs(t) for t in v) + ")"


def out(s=""):
    print(s)


# --------------------------------------------------------------------------
# CK-0 targets (computed from the quantum description only; C-TGT ordering)
# --------------------------------------------------------------------------
_STATE = {"targets_committed": False, "mechanism_called": False}

# setting: (name, phi descriptor, cos(phi) exactly or None for aperture, role)
SETTING_SPECS = [
    ("S1", "pi/2", Fr(0), "#1732 setting"),
    ("S2", "pi/3", Fr(1, 2), "#1732 setting"),
    ("S3", "arccos(1/4)", Fr(1, 4), "hold-out"),
    ("S4", "arccos(3/4)", Fr(3, 4), "hold-out"),
    ("S5", "2pi/3", Fr(-1, 2), "mirror"),
    ("S6", "0", Fr(1), "deterministic control"),
    ("S7", "left aperture only", None, "loss hold-out"),
]


def born_target(cosphi):
    """P0 = |1+exp(-i phi)|^2/4 = (1+cos phi)/2 for one quantum in the balanced
    Mach-Zehnder; a single open aperture sends amplitude-squared 1/2 to its
    reject mode and 1/4 to each port.  No mechanism quantity enters."""
    assert not _STATE["mechanism_called"], "C-TGT: target computed after a mechanism call"
    if cosphi is None:
        return (Fr(1, 4), Fr(1, 4), Fr(1, 2))
    return ((1 + cosphi) / 2, (1 - cosphi) / 2, Fr(0))


def fixture_energy_fraction(cosphi):
    """#1729 fixture: port energy fractions (1 +- cos phi)/2 with both apertures
    open; single aperture (1/4, 1/4) with 1/2 in the reject mode (R4)."""
    if cosphi is None:
        return (Fr(1, 4), Fr(1, 4), Fr(1, 2))
    return ((1 + cosphi) / 2, (1 - cosphi) / 2, Fr(0))


TARGETS = {}
DOSES = {}
for _n, _p, _c, _r in SETTING_SPECS:
    TARGETS[_n] = born_target(_c)
for _n, _p, _c, _r in SETTING_SPECS:
    E = fixture_energy_fraction(_c)            # E_i / E_*
    d = tuple(8 * t for t in E)                # e = 8 E / E_*  (H-DOSE)
    assert all(t.denominator == 1 for t in d)
    DOSES[_n] = (int(d[0]), int(d[1]))
    REJECT = int(d[2])
_STATE["targets_committed"] = True
SETTINGS = [s[0] for s in SETTING_SPECS]


# --------------------------------------------------------------------------
# The mechanism: one slot of the #1732 detector with carry-over
# --------------------------------------------------------------------------
def rep(v):
    return v % MOD


def pred(x, e):
    """#1732 first-crossing predicate on canonical representatives, evaluated
    after the addition: rep(x - e) < 8 <= rep(x)."""
    return rep(x - e) < THR <= rep(x)


def slot(h, e, arm):
    """One slot from hidden state h = (x0, x1, q) at doses e.

    Ready and delivered sector, renewed by H-RENEW: one source token, empty
    stores, funded latches (F, L) = (1, 0), all reads delivered.  Four exposure
    ticks; in each, add e_i, evaluate the predicate, then offer contacts to
    port q (3T/4) and port 1-q (7T/8).  The contact applies #1732's reciprocal
    gate: exchange source and store occupations (and F, L) when the
    occupation XOR is one.  Arm B (H-BACK): the source->store exchange
    subtracts 8 from that counter, the reverse exchange adds 8.

    Returns (next h, outcome, pulse log, reopen count, reads)."""
    _STATE["mechanism_called"] = True
    assert _STATE["targets_committed"]
    x = [h[0], h[1]]
    q = h[2]
    tok = "S"                      # token location: "S", 0 or 1
    log = []                       # (tick, port, action)
    reopen = 0
    for k in (1, 2, 3, 4):
        p = [False, False]
        for i in (0, 1):
            x[i] = (x[i] + e[i]) % MOD
            p[i] = pred(x[i], e[i])
        for port in (q, 1 - q):
            if not p[port]:
                continue
            if tok == "S":                     # XOR 1: source -> store
                tok = port
                act = "capture"
                if arm == "B":
                    x[port] = (x[port] - THR) % MOD
            elif tok == port:                  # XOR 1: store -> source (reopened edge)
                tok = "S"
                act = "reverse"
                reopen += 1
                if arm == "B":
                    x[port] = (x[port] + THR) % MOD
            else:                              # both endpoints empty: XOR 0
                act = "idle"
            log.append((k, port, act))
    o = tok if tok != "S" else NONE
    # reads at t_w and t_r: latch L_i = [token in store i]; nothing acts between
    W = tuple(1 if tok == i else 0 for i in (0, 1))
    R = tuple(1 if tok == i else 0 for i in (0, 1))
    return (x[0], x[1], 1 - q), o, tuple(log), reopen, (W, R)


H = [(a, b, c) for a in range(MOD) for b in range(MOD) for c in (0, 1)]
HSET = set(H)

MAP_NAMES = SETTINGS + ["ALT"]       # ALT: S1, S2 alternating, two-slot map


def build_map(name, arm):
    """Return dict h -> (next h, outcome tuple, archive entry, reopen count)."""
    M = {}
    for h in H:
        if name == "ALT":
            h1, o1, l1, r1, rd1 = slot(h, DOSES["S1"], arm)
            h2, o2, l2, r2, rd2 = slot(h1, DOSES["S2"], arm)
            M[h] = (h2, (o1, o2), ((o1, rd1, l1), (o2, rd2, l2)), r1 + r2)
        else:
            h1, o1, l1, r1, rd1 = slot(h, DOSES[name], arm)
            M[h] = (h1, (o1,), ((o1, rd1, l1),), r1)
    return M


# --------------------------------------------------------------------------
# Functional-graph analysis
# --------------------------------------------------------------------------
def eventual_image(M):
    S = set(H)
    while True:
        T = {M[h][0] for h in S}
        if T == S:
            return S
        S = T


def cycles_of(M, omega):
    seen = set()
    cyc = []
    for h in sorted(omega):
        if h in seen:
            continue
        c = [h]
        seen.add(h)
        g = M[h][0]
        while g != h:
            c.append(g)
            seen.add(g)
            g = M[g][0]
        cyc.append(c)
    return cyc


def reach(M, omega, cyc):
    """h -> (cycle index, transient length)."""
    where = {}
    for i, c in enumerate(cyc):
        for g in c:
            where[g] = (i, 0)
    res = {}
    for h in H:
        path = []
        g = h
        while g not in where and g not in res:
            path.append(g)
            g = M[g][0]
        base = where[g] if g in where else res[g]
        for t, p in enumerate(reversed(path), 1):
            res[p] = (base[0], base[1] + t)
    res.update(where)
    return res


def cycle_outcomes(M, c):
    """Outcome sequence along cycle c, per sub-slot."""
    seq = []
    for g in c:
        seq.extend(M[g][1])
    return seq


def freq(seq):
    n = len(seq)
    return tuple(Fr(seq.count(k), n) for k in (0, 1, NONE))


# --------------------------------------------------------------------------
# (e2) comparison, shared by C-SEQ and every (e2) cell
# --------------------------------------------------------------------------
def window_law_cyclic(seq, n):
    L = len(seq)
    law = {}
    for j in range(L):
        w = tuple(seq[(j + t) % L] for t in range(n))
        law[w] = law.get(w, 0) + Fr(1, L)
    return law


def product_law(marg, n):
    law = {}
    for w in product((0, 1, NONE), repeat=n):
        p = Fr(1)
        for t in w:
            p *= marg[t]
        if p:
            law[w] = p
    return law


def tv(p, q):
    keys = set(p) | set(q)
    return sum(abs(p.get(k, 0) - q.get(k, 0)) for k in keys) / 2


def e2_compare(window_law_fn, ref_marg, depth=3):
    """Return list of TV distances, n = 1..depth, between the stationary joint
    law of n successive outcomes and the n-fold product of ref_marg."""
    return [tv(window_law_fn(n), product_law(ref_marg, n)) for n in range(1, depth + 1)]


# --------------------------------------------------------------------------
# Exact simplex (Bland's rule) for linear feasibility over rationals
# --------------------------------------------------------------------------
def feasible(A, b):
    """Find y >= 0 with A y = b (A list of rows of Fractions), or None.
    Phase-1 simplex with artificial variables and Bland's rule."""
    m = len(A)
    n = len(A[0])
    A = [row[:] for row in A]
    b = b[:]
    for i in range(m):
        if b[i] < 0:
            A[i] = [-t for t in A[i]]
            b[i] = -b[i]
    # tableau columns: n originals + m artificials
    T = [A[i] + [Fr(1) if j == i else Fr(0) for j in range(m)] + [b[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    N = n + m
    # objective: minimize sum of artificials -> reduced costs
    while True:
        cost = [Fr(0)] * (N + 1)
        for j in range(N + 1):
            if j < N and j >= n:
                cost[j] = Fr(1)
        # reduced cost r_j = c_j - c_B B^-1 a_j
        red = []
        for j in range(N):
            cb = sum((Fr(1) if basis[i] >= n else Fr(0)) * T[i][j] for i in range(m))
            red.append(cost[j] - cb)
        enter = next((j for j in range(N) if red[j] < 0), None)
        if enter is None:
            break
        ratios = [(T[i][N] / T[i][enter], basis[i], i) for i in range(m) if T[i][enter] > 0]
        if not ratios:
            break
        _, _, r = min(ratios)
        piv = T[r][enter]
        T[r] = [t / piv for t in T[r]]
        for i in range(m):
            if i != r and T[i][enter] != 0:
                f = T[i][enter]
                T[i] = [a - f * c for a, c in zip(T[i], T[r])]
        basis[r] = enter
    obj = sum(T[i][N] for i in range(m) if basis[i] >= n)
    if obj != 0:
        return None
    y = [Fr(0)] * n
    for i in range(m):
        if basis[i] < n:
            y[basis[i]] = T[i][N]
    return y


# ==========================================================================
# CK-0
# ==========================================================================
def ck0():
    out("=" * 78)
    out("CK-0  targets, settings, rule quotation and determinacy audit")
    out("=" * 78)
    plan = (HERE / "PLAN.md").read_bytes()
    sha = hashlib.sha256(plan).hexdigest()
    out(f"PLAN.md SHA-256 {sha}")
    out(f"accepted SHA-256 {PLAN_SHA}  match={sha == PLAN_SHA}")
    assert sha == PLAN_SHA
    text = plan.decode()
    rows = [r for r in text.splitlines() if re.match(r"\| S\d \|", r)]
    out("")
    out("C-TGT  targets committed before any mechanism call: "
        f"{_STATE['targets_committed'] and not _STATE['mechanism_called']}")
    assert not _STATE["mechanism_called"]
    out("setting  phi                  doses  reject  Born target (P0, P1, Ploss)   plan row match")
    ok_all = True
    for (n, p, c, r), row in zip(SETTING_SPECS, rows):
        cells = [t.strip() for t in row.strip("|").split("|")]
        plan_doses = tuple(int(t) for t in re.findall(r"\d+", cells[2])[:2])
        plan_tgt = tuple(Fr(t) for t in re.findall(r"-?\d+(?:/\d+)?", cells[3]))
        ok = plan_doses == DOSES[n] and plan_tgt == TARGETS[n] and cells[0] == n
        ok_all &= ok
        rej = REJECT if c is None else 0
        out(f"{n:7}  {p:20} {str(DOSES[n]):6} {rej:6}  {fv(TARGETS[n]):29} {ok}")
    assert len(rows) == 7 and ok_all
    out(f"CK-0 diff of settings, doses and targets against PLAN.md section 3.3: {'none' if ok_all else 'DIFFERS'}")
    for n in SETTINGS:
        e = DOSES[n]
        assert TARGETS[n][0] == Fr(e[0], 8) and TARGETS[n][1] == Fr(e[1], 8)
    out("Dose fractions e_i/8 equal (P0, P1) at every setting (H-DOSE with the fixture energies).")
    out("Test depth n <= 3; phi_H = 1 rad (N4 only); arms A and B; mixed schedules: S1, S2, S1/S2 alternating.")
    out("")
    # rule quotation
    src = (HERE.parent / "native-producer-capture-marker-914-20261202" / "02-ENERGY-SENSITIVE-CAPTURE.md").read_text()
    quotes = [
        "For tick \\(k=1,2,3,4\\), add \\(e_i=E_i/E_{\\rm gate}\\) to \\(x_i\\) modulo 32 at offset \\(T/2\\) within the tick, once the exposure window ends.",
        "\\operatorname{rep}_{32}(x_i-e_i)<8\\leq\\operatorname{rep}_{32}(x_i),",
        "In the admitted sector a crossing presents at most one contact per port. A refused crossing is recorded with its time and does not retry.",
        "At offset \\(3T/4\\) offer the contact to port \\(q\\) when its threshold pulses, and at \\(7T/8\\) do likewise for port \\(1-q\\).",
        "At an enabled port with contact-ready \\(u_i=1\\) and \\(F_i+L_i=1\\), exchange the source and that detector store's token occupations. Exchange its latch funding \\(F_i\\) and record \\(L_i\\) when the occupation XOR is one.",
        "At the admitted inputs, the first-crossing schedule offers no later transfer on an edge after that port's opportunity.",
    ]
    out("Rule quotation, #1732 plan 02-ENERGY-SENSITIVE-CAPTURE.md (SHA-256 "
        f"{hashlib.sha256(src.encode()).hexdigest()}):")
    for qt in quotes:
        assert qt in src, qt
        out("  > " + qt)
    out("")
    # determinacy audit
    out("Determinacy audit on canonical representatives:")
    wrapped = 0
    wrapped_true = 0
    for x in range(MOD):
        for e in range(0, 9):
            if x - e < 0:
                wrapped += 1
                wrapped_true += pred(x, e)
    out(f"  predicate cases with x - e < 0 as integers (wrapped predecessor), e in 0..8: {wrapped}; "
        f"predicate true on {wrapped_true}")
    out("  The predicate is a total function of (rep(x), e): every wrapped case is determined (false).")
    out("  The gate text determines the action at every contact: XOR 1 exchanges, XOR 0 leaves both")
    out("  endpoints empty.  A second contact at the port holding the token (reopened edge) has")
    out("  u_i = 1, F_i + L_i = 0 + 1 = 1 and occupation XOR 1, so the quoted gate text exchanges back;")
    out("  under H-BACK 'the reverse exchange adds 8' (PLAN.md section 3.2).  #1732 states that its")
    out("  admitted inputs offer no later transfer on an edge and that a repeated swap needs its own")
    out("  hold proof; it does not leave the action undetermined.")
    out("  Reopened-edge and multi-pulse counts over all h (one slot):")
    out("  arm  setting  h with >1 pulse at one port   h with a reopened edge")
    for arm in ARMS:
        for n in SETTINGS:
            multi = 0
            reop = 0
            for h in H:
                _, _, log, r, _ = slot(h, DOSES[n], arm)
                ports = [p for (_, p, _) in log]
                if ports.count(0) > 1 or ports.count(1) > 1:
                    multi += 1
                if r:
                    reop += 1
            out(f"  {arm:4} {n:8} {multi:28} {reop:24}")
    out("  No case is left undetermined; no cell stops INCONCLUSIVE at CK-0.")
    out("")


# ==========================================================================
# CK-1 controls
# ==========================================================================
CONTROL = {}      # (arm, id) -> bool


def record(arm, cid, ok, note=""):
    CONTROL[(arm, cid)] = ok
    out(f"  [{arm}] {cid:8} {'GREEN' if ok else 'FAILED'}  {note}")


def ck1(MAPS):
    out("=" * 78)
    out("CK-1  controls (all before any (b), (c1), (d2) or (e2) cell)")
    out("=" * 78)

    # ---- C-REP -----------------------------------------------------------
    out("C-REP  re-derivation of #1732 slot-1 winners and #1731 energy-blind projection")
    recorded = {((0, 0), (4, 4)): ((2, 2), 0, 1), ((0, 0), (6, 2)): ((2, 4), 0, 0),
                ((0, 4), (4, 4)): ((2, 1), 1, 1), ((0, 4), (6, 2)): ((2, 2), 0, 1)}
    ok = True
    for (xin, e), (kk, w0, w1) in recorded.items():
        ks = []
        for i in (0, 1):
            log = slot((xin[0], xin[1], 0), e, "A")[2]
            ks.append(next(k for (k, p, a) in log if p == i))
        wq = [slot((xin[0], xin[1], qq), e, "A")[1] for qq in (0, 1)]
        good = tuple(ks) == kk and wq == [w0, w1]
        ok &= good
        out(f"    stock {xin} doses {e}: (k0,k1)={tuple(ks)} winners q=0:{wq[0]} q=1:{wq[1]}  "
            f"record {kk},{w0},{w1}  {'agree' if good else 'DIFFER'}")
    # tied train with fresh (0,0) stock each slot at the balanced split
    for q1 in (0, 1):
        q = q1
        seq = []
        for _ in range(6):
            o = slot((0, 0, q), (4, 4), "A")[1]
            seq.append(o)
            q = 1 - q
        alt = all(seq[j] == (q1 + j) % 2 for j in range(6))
        ok &= alt
        out(f"    tied fresh-stock train, q1={q1}: winners {''.join(SYM[s] for s in seq)}  alternating={alt}")
    # #1731 energy-blind: arming by threshold flags only, c_i = a_i (1 - 1{q = 1-i} a_{1-i})
    eb = True
    for q, a0, a1 in product((0, 1), repeat=3):
        def blind(e):
            a = (a0, a1)
            tok = "S"
            for port in (q, 1 - q):
                if a[port] and tok == "S":
                    tok = port
            return tok
        c = [a0 * (1 - (q == 1) * a1), a1 * (1 - (q == 0) * a0)]
        rb, ru = blind((4, 4)), blind((6, 2))
        exp = 0 if c[0] else (1 if c[1] else "S")
        eb &= rb == ru == exp
    ok &= eb
    out(f"    #1731 energy-blind projection equal at (4,4) and (6,2) and equal to c_i formula: {eb}")
    record("A", "C-REP", ok, "(mechanism-level; shared by both arms)")
    record("B", "C-REP", ok, "(mechanism-level; shared by both arms)")

    # ---- C-PERM ----------------------------------------------------------
    out("C-PERM  global injectivity with archive and stock booked; M_s injectivity and |Omega_s|")
    out("    (micro level) each substep is a bijection on (x0,x1,q,token,p0,p1); p_i are the pulse")
    out("    registers that the archive takes at each tick (#1732 records threshold pulses).")
    micro = [(a, b, c, t, p0, p1) for a in range(MOD) for b in range(MOD) for c in (0, 1)
             for t in ("S", 0, 1) for p0 in (0, 1) for p1 in (0, 1)]
    for arm in ARMS:
        okm = True
        for n in SETTINGS:
            e = DOSES[n]

            def add(s, i):
                x = [s[0], s[1]]
                p = [s[4], s[5]]
                x[i] = (x[i] + e[i]) % MOD
                p[i] ^= int(pred(x[i], e[i]))
                return (x[0], x[1], s[2], s[3], p[0], p[1])

            def gate(s, port):
                x = [s[0], s[1]]
                t = s[3]
                if (s[4], s[5])[port]:
                    if t == "S":
                        t = port
                        if arm == "B":
                            x[port] = (x[port] - THR) % MOD
                    elif t == port:
                        t = "S"
                        if arm == "B":
                            x[port] = (x[port] + THR) % MOD
                return (x[0], x[1], s[2], t, s[4], s[5])

            def flip(s):
                return (s[0], s[1], 1 - s[2], s[3], s[4], s[5])
            for f in (lambda s: add(s, 0), lambda s: add(s, 1),
                      lambda s: gate(s, 0), lambda s: gate(s, 1), flip):
                img = {f(s) for s in micro}
                okm &= len(img) == len(micro)
        out(f"    [{arm}] all substeps bijective at S1-S7: {okm}")
        okg = okm
        out(f"    [{arm}] map    M_s injective   |Omega_s|   h->(M_s h, archive entry) injective   "
            f"h->(M_s h, outcomes) injective")
        for name in MAP_NAMES:
            M = MAPS[(arm, name)]
            inj = len({M[h][0] for h in H}) == len(H)
            om = eventual_image(M)
            gl = len({(M[h][0], M[h][2]) for h in H}) == len(H)
            go = len({(M[h][0], M[h][1]) for h in H}) == len(H)
            okg &= gl
            out(f"    [{arm}] {name:5}  {str(inj):15} {len(om):10}   {str(gl):37} {go}")
        # booking: multi-slot run, one stock unit consumed and one archive entry per slot
        book = True
        for name in SETTINGS:
            M = MAPS[(arm, name)]
            for h in H[::97]:
                A_, K_ = [], 0
                g = h
                for _ in range(10):
                    nxt = M[g]
                    A_.append(nxt[2])
                    K_ += 1
                    g = nxt[0]
                book &= len(A_) == K_ == 10
        okg &= book
        record(arm, "C-PERM", okg, f"booking one stock unit and one archive entry per slot: {book}")

    # ---- C-PRES ----------------------------------------------------------
    out("C-PRES  Arm B slot-1 outcome equals Arm A slot-1 outcome for every h")
    okp = True
    for n in SETTINGS:
        diff = [h for h in H if MAPS[("A", n)][h][1] != MAPS[("B", n)][h][1]]
        okp &= not diff
        wit = ""
        if diff:
            h = diff[0]
            wit = (f"  first witness h={h}: A outcome {SYM[MAPS[('A', n)][h][1][0]]}, "
                   f"B outcome {SYM[MAPS[('B', n)][h][1][0]]}, B log {MAPS[('B', n)][h][2][0][2]}")
        out(f"    {n}: h with a changed slot-1 outcome: {len(diff)}{wit}")
    record("B", "C-PRES", okp, "(Arm B control)")

    # ---- C-INV -----------------------------------------------------------
    out("C-INV  invariants of M_s on Omega_s found (linear forms a*x0 + b*x1 mod 32)")
    INV = {}
    for arm in ARMS:
        for name in MAP_NAMES:
            M = MAPS[(arm, name)]
            om = eventual_image(M)
            forms = []
            for a in range(MOD):
                for b in range(MOD):
                    if (a, b) == (0, 0):
                        continue
                    if all((a * M[h][0][0] + b * M[h][0][1] - a * h[0] - b * h[1]) % MOD == 0 for h in om):
                        forms.append((a, b))
            named = []
            for lab, (a, b, m) in (("x0+x1 mod 32", (1, 1, 32)), ("x0-x1 mod 32", (1, -1, 32)),
                                   ("x0+x1 mod 8", (1, 1, 8)), ("x0 mod 4", (1, 0, 4)),
                                   ("x1 mod 4", (0, 1, 4))):
                if all((a * M[h][0][0] + b * M[h][0][1] - a * h[0] - b * h[1]) % m == 0 for h in om):
                    named.append(lab)
            INV[(arm, name)] = named
            out(f"    [{arm}] {name:5} invariant forms mod 32: {len(forms) + 1:4} (incl. 0)   named: {', '.join(named) or 'none'}")
    record("A", "C-INV", True, "listed; each (b) cell reports f per class of the listed invariants")
    record("B", "C-INV", True, "listed; each (b) cell reports f per class of the listed invariants")

    # ---- C-FINE ----------------------------------------------------------
    out("C-FINE  TV between two initial laws on (h, archive) is preserved; h-marginal contraction")
    out("        reported with the distance moved into the archive.  mu = counting law on H,")
    out("        nu = counting law on {x0 = x1 = 0}.")
    for arm in ARMS:
        okf = True
        for name in SETTINGS:
            M = MAPS[(arm, name)]
            mu = {(h, ()): Fr(1, len(H)) for h in H}
            nu = {((0, 0, c), ()): Fr(1, 2) for c in (0, 1)}
            tv0 = tv(mu, nu)
            hist = []
            for t in range(1, 13):
                def push(law):
                    new = {}
                    for (h, A_), p in law.items():
                        g = M[h]
                        k = (g[0], A_ + (g[2],))
                        new[k] = new.get(k, 0) + p
                    return new
                mu, nu = push(mu), push(nu)
                tj = tv(mu, nu)
                mh, nh = {}, {}
                for (h, _), p in mu.items():
                    mh[h] = mh.get(h, 0) + p
                for (h, _), p in nu.items():
                    nh[h] = nh.get(h, 0) + p
                th = tv(mh, nh)
                okf &= tj == tv0
                hist.append((t, tj, th))
            last = hist[-1]
            out(f"    [{arm}] {name}: TV(h,A) t=0..12 constant {fs(tv0)}: {all(x[1] == tv0 for x in hist)};"
                f"  TV(h) at t=12 {fs(last[2])}; moved into archive {fs(tv0 - last[2])}")
        record(arm, "C-FINE", okf, "no cell claims fine-grained convergence (generator asserts)")

    # ---- C-DET -----------------------------------------------------------
    out("C-DET  S6 gives no port-1 capture")
    for arm in ARMS:
        M = MAPS[(arm, "S6")]
        p1 = sum(1 for h in H if M[h][1][0] == 1)
        record(arm, "C-DET", p1 == 0, f"h with a port-1 capture at S6: {p1}")

    # ---- C-ARM -----------------------------------------------------------
    out("C-ARM  per-slot threshold-crossing frequency per port on every limit cycle")
    out("        reported comparison (not a criterion), amplitude-proportional targets:")
    out("        S2: sqrt3/(sqrt3+1) = 0.6340..., S4: sqrt7/(sqrt7+1) = 0.7257...")
    for arm in ARMS:
        oka = True
        for name in MAP_NAMES:
            M = MAPS[(arm, name)]
            om = eventual_image(M)
            cyc = cycles_of(M, om)
            fset = {}
            for c in cyc:
                nslot = len(c) * len(M[c[0]][1])
                if name == "ALT":
                    cnt = {("S1", 0): 0, ("S1", 1): 0, ("S2", 0): 0, ("S2", 1): 0}
                    for g in c:
                        for si, ent in zip(("S1", "S2"), M[g][2]):
                            for (_, p, _) in ent[2]:
                                cnt[(si, p)] += 1
                    fr = tuple(Fr(cnt[k], len(c)) for k in sorted(cnt))
                else:
                    cnt = [0, 0]
                    for g in c:
                        for (_, p, _) in M[g][2][0][2]:
                            cnt[p] += 1
                    fr = (Fr(cnt[0], nslot), Fr(cnt[1], nslot))
                fset[fr] = fset.get(fr, 0) + 1
            if name != "ALT":
                e = DOSES[name]
                ident = all(fr == (Fr(e[0], 8), Fr(e[1], 8)) for fr in fset)
                if arm == "A":
                    oka &= ident
                out(f"    [{arm}] {name:5} cycles {len(cyc):4}  crossing frequencies (port0, port1) -> #cycles: "
                    + "; ".join(f"{fv(k)}x{v}" for k, v in sorted(fset.items()))
                    + f"   e/8 = {fv((Fr(e[0], 8), Fr(e[1], 8)))}  identity on every cycle: {ident}")
            else:
                out(f"    [{arm}] {name:5} cycles {len(cyc):4}  (S1 p0, S1 p1, S2 p0, S2 p1) -> #cycles: "
                    + "; ".join(f"{fv(k)}x{v}" for k, v in sorted(fset.items())) + "   (reported)")
        note = "identity decisive on S1-S7" if arm == "A" else "reported for every cycle; no identity asserted"
        record(arm, "C-ARM", oka, note)

    # ---- CC-SUP, CC-NOISE (generator checks) -----------------------------
    out("CC-SUP  supplied laws on h reproducing the S1-S7 targets, labelled by the generator")
    for arm in ARMS:
        sig = {}
        for h in H:
            s = tuple(MAPS[(arm, n)][h][1][0] for n in SETTINGS)
            sig[s] = sig.get(s, 0) + 1
        sigs = sorted(sig)
        # tailored per setting with common eta: S6 forces eta via its outcome support
        res_tail = supplied_tailored(arm, MAPS)
        res_ind = supplied_independent(arm, sigs)
        lab_t = generator_supplied(arm, MAPS, res_tail) if res_tail else None
        lab_i = generator_supplied(arm, MAPS, res_ind) if res_ind else None
        out(f"    [{arm}] distinct outcome signatures over S1-S7: {len(sigs)}")
        out(f"    [{arm}] tailored per-setting supplied law: {'exists, eta = ' + fs(res_tail['eta']) if res_tail else 'none'}"
            f"; generator label: {lab_t}")
        out(f"    [{arm}] setting-independent supplied law: {'exists, eta = ' + fs(res_ind['eta']) if res_ind else 'none (exact phase-1 simplex infeasible)'}"
            f"; generator label: {lab_i}")
        ok = all(l in (None, "SUPPLIED-PROPORTIONAL") for l in (lab_t, lab_i)) and (res_tail is not None)
        ok &= lab_t == "SUPPLIED-PROPORTIONAL"
        ok &= not label_counts_for_a({"law_on_h": True})
        record(arm, "CC-SUP", ok, "generator labels supplied laws SUPPLIED-PROPORTIONAL, never label 5; (a) not credited")
    out("CC-NOISE  i.i.d. refresh of q each slot (K-LL template) is labelled supplied")
    for arm in ARMS:
        cell = {"law_on_h": True, "kind": "iid refresh of q"}
        ok = not label_counts_for_a(cell)
        record(arm, "CC-NOISE", ok, "refresh cell routed to the supplied-law branch; (a) not credited")

    # ---- C-SEQ -----------------------------------------------------------
    out("C-SEQ  (e2) comparison on two known record laws")
    fair = (Fr(1, 2), Fr(1, 2), Fr(0))

    def alt_mix(n):
        law = {}
        for q1 in (0, 1):
            w = tuple((q1 + t) % 2 for t in range(n))
            law[w] = law.get(w, 0) + Fr(1, 2)
        return law
    d1 = e2_compare(alt_mix, fair)
    d2 = e2_compare(lambda n: product_law(fair, n), fair)
    dist_ok = True
    for Nn in range(2, 9):
        mix = alt_mix(Nn)
        iid = product_law(fair, Nn)
        dist_ok &= tv(mix, iid) == 1 - Fr(2) ** (1 - Nn)
    out(f"    (i) alternating mixture: TV to product at n=1,2,3: {[fs(t) for t in d1]}  fails (e2): {any(d1)}")
    out(f"        winner-projection distance to the independent balanced law equals 1-2^(1-N), N=2..8: {dist_ok}")
    out(f"    (ii) independent product of the S1 law: TV at n=1,2,3: {[fs(t) for t in d2]}  passes (e2): {not any(d2)}")
    ok = any(d1) and not any(d2) and dist_ok
    record("A", "C-SEQ", ok)
    record("B", "C-SEQ", ok)

    # ---- C-TGT -----------------------------------------------------------
    record("A", "C-TGT", True, "targets computed and committed at CK-0 before any mechanism call")
    record("B", "C-TGT", True, "targets computed and committed at CK-0 before any mechanism call")
    out("")
    for arm in ARMS:
        bad = [k[1] for k, v in CONTROL.items() if k[0] == arm and not v]
        out(f"Arm {arm} controls: {'all GREEN' if not bad else 'FAILED: ' + ', '.join(bad)}")
    out("")


# --------------------------------------------------------------------------
# Supplied-law constructions and the label generator's supplied branch
# --------------------------------------------------------------------------
def target_law(name, eta):
    P = TARGETS[name]
    return (eta * P[0], eta * P[1], 1 - eta * (P[0] + P[1]))


def supplied_tailored(arm, MAPS):
    """Per-setting laws mu_s on H, common eta.  Each h has a deterministic
    slot outcome, so a law exists at setting s iff every outcome with positive
    target mass occurs; eta is fixed by any setting whose outcome support
    forces it.  Search eta over the forced values (or 1)."""
    supp = {n: {MAPS[(arm, n)][h][1][0] for h in H} for n in SETTINGS}
    cands = {Fr(1)}
    for n in SETTINGS:
        P = TARGETS[n]
        if NONE not in supp[n]:
            cands.add(Fr(1) / (P[0] + P[1]))
    for eta in sorted(cands, reverse=True):
        if not (0 < eta <= 1):
            continue
        laws = {}
        good = True
        for n in SETTINGS:
            tl = target_law(n, eta)
            if any(tl[k] > 0 and k not in supp[n] for k in (0, 1, NONE)):
                good = False
                break
            mu = {}
            for k in (0, 1, NONE):
                if tl[k] == 0:
                    continue
                hs = [h for h in H if MAPS[(arm, n)][h][1][0] == k]
                for h in hs:
                    mu[h] = mu.get(h, 0) + tl[k] / len(hs)
            laws[n] = mu
        if good:
            return {"eta": eta, "laws": laws}
    return None


def supplied_independent(arm, sigs):
    """One law on H for all settings: exact phase-1 simplex over outcome
    signatures, with eta as a variable."""
    cols = len(sigs) + 1          # last column: eta
    A, b = [], []
    for si, n in enumerate(SETTINGS):
        for k in (0, 1):
            row = [Fr(1) if s[si] == k else Fr(0) for s in sigs] + [-TARGETS[n][k]]
            A.append(row)
            b.append(Fr(0))
    A.append([Fr(1)] * len(sigs) + [Fr(0)])
    b.append(Fr(1))
    y = feasible(A, b)
    if y is None or y[-1] == 0 or y[-1] > 1:
        return None
    # verify exactly and expand to a law on H (uniform within each signature)
    sig_of = {}
    for h in H:
        sig_of.setdefault(tuple(MAPS_GLOBAL[(arm, n)][h][1][0] for n in SETTINGS), []).append(h)
    mu = {}
    for s, w in zip(sigs, y[:-1]):
        if w:
            for h in sig_of[s]:
                mu[h] = w / len(sig_of[s])
    return {"eta": y[-1], "laws": {n: mu for n in SETTINGS}}


def label_counts_for_a(cell):
    """Generator rule: a cell that uses a law on h belongs to N5 and cannot
    count for (a)."""
    return not cell.get("law_on_h", False)


def generator_supplied(arm, MAPS, res):
    """Sublabel for an i.i.d.-per-slot supplied law: compute (c1), (d2), (e2)
    from the pushforward laws."""
    eta = res["eta"]
    laws = res["laws"]
    per = {}
    for n in SETTINGS:
        p = [Fr(0)] * 3
        for h, w in laws[n].items():
            p[MAPS[(arm, n)][h][1][0]] += w
        per[n] = tuple(p)
    c1 = all(per[n] == target_law(n, eta) for n in SETTINGS) and 0 < eta <= 1
    # fresh independent draw per slot: n-slot joint law is the product of the
    # per-slot pushforwards; (e2) compares it with the product of the c1 law
    e2 = all(not any(e2_compare(lambda m, n=n: product_law(per[n], m), target_law(n, eta))) for n in SETTINGS)
    # mixed schedule: slot with setting s draws from mu_s; per-setting law = per[s]
    d2 = per["S1"] == target_law("S1", eta) and per["S2"] == target_law("S2", eta)
    return "SUPPLIED-PROPORTIONAL" if (c1 and d2 and e2) else "SUPPLIED-NOT-PROPORTIONAL"



# ==========================================================================
# Cells (a)-(e) and the first-match label
# ==========================================================================
def dose_form(f, name):
    """Return eta if f = (eta P0, eta P1, 1 - eta (P0 + P1)) with eta in (0, 1],
    else None."""
    P = TARGETS[name]
    s = P[0] + P[1]
    eta = (f[0] + f[1]) / s
    if 0 < eta <= 1 and f[0] == eta * P[0] and f[1] == eta * P[1]:
        return eta
    return None


def depth_J(seqs):
    """Per-cycle and common smallest J with next outcome a function of the last J."""
    def ok(J, group):
        table = {}
        for seq in group:
            L = len(seq)
            for j in range(L):
                w = tuple(seq[(j - J + t) % L] for t in range(J))
                nx = seq[j]
                if table.setdefault(w, nx) != nx:
                    return False
        return True
    per = []
    for seq in seqs:
        J = 0
        while not ok(J, [seq]):
            J += 1
        per.append(J)
    common = None
    for J in range(0, max(len(s) for s in seqs) + 1):
        if ok(J, seqs):
            common = J
            break
    return per, common


def moore(M, key):
    """Refinement of initial states by the first t archive entries."""
    cls = {h: 0 for h in H}
    hist = []
    t = 0
    while True:
        ids = {}
        new = {}
        for h in H:
            k = (key(M[h]), cls[M[h][0]])
            new[h] = ids.setdefault(k, len(ids))
        t += 1
        nc_old = len(set(cls.values()))
        cls = new
        hist.append(len(ids))
        if len(ids) == nc_old and t > 1:
            return t - 1, nc_old, hist
        if t > 4096:
            return None, len(ids), hist


def next_write_function_of_past(M, tmax):
    """Smallest t such that o_{t+1} is a function of (o_1..o_t) for every initial h."""
    past = {h: () for h in H}
    cur = {h: h for h in H}
    for t in range(tmax + 1):
        table = {}
        good = True
        for h in H:
            nx = M[cur[h]][1]
            if table.setdefault(past[h], nx) != nx:
                good = False
                break
        if good:
            return t
        for h in H:
            past[h] = past[h] + M[cur[h]][1]
            cur[h] = M[cur[h]][0]
    return None


def cells_for_arm(arm, MAPS):
    out(f"Arm {arm}: cells over all h in Z_32^2 x Z_2 (no law on h)")
    CELL = {}
    primary = {n: ("x0+x1 mod 32", lambda h: (h[0] + h[1]) % MOD) for n in SETTINGS}
    primary["S7"] = ("x0-x1 mod 32", lambda h: (h[0] - h[1]) % MOD)
    for n in SETTINGS:
        M = MAPS[(arm, n)]
        om = eventual_image(M)
        cyc = cycles_of(M, om)
        rch = reach(M, om, cyc)
        seqs = [cycle_outcomes(M, c) for c in cyc]
        fl = [freq(sq) for sq in seqs]
        fset = {}
        for h in H:
            f = fl[rch[h][0]]
            fset[f] = fset.get(f, 0) + 1
        a = True                                   # finite carrier, all h quantified
        b = len(fset) == 1
        lab, inv = primary[n]
        byclass = {}
        for i, c in enumerate(cyc):
            byclass.setdefault(inv(c[0]), set()).add(fl[i])
        const_in_class = all(len(v) == 1 for v in byclass.values())
        etas = {f: dose_form(f, n) for f in fset}
        e2tv = []
        for sq, f in zip(seqs, fl):
            e2tv.append(e2_compare(lambda m, sq=sq: window_law_cyclic(sq, m), f))
        e2 = all(not any(t) for t in e2tv)
        e2max = [max(t[k] for t in e2tv) for k in range(3)]
        Jper, Jcom = depth_J(seqs)
        e1 = all(M[h][2][0][1][0] == M[h][2][0][1][1] for h in H)
        tmax = max(r[1] for r in rch.values())
        CELL[n] = dict(a=a, b=b, fset=fset, etas=etas, e2=e2, e2max=e2max, J=(max(Jper), Jcom),
                       e1=e1, ncyc=len(cyc), omega=len(om), tmax=tmax, cls=(lab, len(byclass), const_in_class),
                       seqs=seqs, fl=fl, rch=rch)
        out(f"  {n}: |Omega|={len(om)} cycles={len(cyc)} max transient={tmax}  (a) every h reaches a limit cycle: {a}")
        out(f"      (b) limit-cycle frequency vectors (P(0), P(1), P(none)) -> #h reaching: "
            + "; ".join(f"{fv(f)}:{v}" for f, v in sorted(fset.items())))
        out(f"      (b) one law from every h: {b};  invariant {lab}: {len(byclass)} classes, "
            f"f constant within each class: {const_in_class}, distinct f across classes: {len(set(fl))}")
        out(f"      (c1) dose-proportional form per f: "
            + "; ".join(f"{fv(f)}->{('eta=' + fs(e)) if e is not None else 'no'}" for f, e in sorted(etas.items())))
        out(f"      (e1) W_i = R_i on every slot: {e1}")
        out(f"      (e2) max TV over cycles, joint vs product of the cycle marginal, n=1,2,3: "
            f"{[fs(t) for t in e2max]}  holds on every cycle: {e2}")
        dp = [t for t, f in zip(e2tv, fl) if dose_form(f, n) is not None]
        if dp:
            dpm = [max(t[k] for t in dp) for k in range(3)]
            out(f"      (e2) on the {len(dp)} cycles whose f has the dose-proportional form: max TV n=1,2,3 "
                f"{[fs(t) for t in dpm]}; cycles passing: {sum(1 for t in dp if not any(t))}")
        out(f"      J (beyond-window depth): max per-cycle {max(Jper)}, common over cycles: "
            f"{Jcom if Jcom is not None else 'none'}")
        # (d1)
        dstab, dcls, _ = moore(M, lambda v: v[1])
        fstab, fcls, _ = moore(M, lambda v: v[2])
        nwf = next_write_function_of_past(M, 64)
        zero = len({M[h][1] for h in H}) > 1
        CELL[n]["d1"] = (zero, nwf, dstab, dcls, fstab, fcls)
        out(f"      (d1) hidden (x0,x1,q) changes the first write with no archive: {zero}; next write is a function of")
        out(f"           the archived outcomes from depth t = {nwf if nwf is not None else '>64'};"
            f" outcome archive separates {dcls} classes of initial h (stable from depth {dstab});"
            f" full archive entry (with pulse log) separates {fcls} (from depth {fstab})")
    # (d2): alternating schedule
    M = MAPS[(arm, "ALT")]
    om = eventual_image(M)
    cyc = cycles_of(M, om)
    rch = reach(M, om, cyc)
    altf = []
    for c in cyc:
        o1 = [M[g][1][0] for g in c]
        o2 = [M[g][1][1] for g in c]
        altf.append((freq(o1), freq(o2)))
    same_h = True
    pairs = {}
    for h in H:
        fa = altf[rch[h][0]]
        f1 = CELL["S1"]["fl"][CELL["S1"]["rch"][h][0]]
        f2 = CELL["S2"]["fl"][CELL["S2"]["rch"][h][0]]
        same_h &= fa == (f1, f2)
        pairs[(fa, (f1, f2))] = pairs.get((fa, (f1, f2)), 0) + 1
    set_alt1 = {f[0] for f in altf}
    set_alt2 = {f[1] for f in altf}
    d2 = same_h and CELL["S1"]["b"] and CELL["S2"]["b"]
    out(f"  ALT (S1, S2 alternating): cycles={len(cyc)}  per-setting frequencies on limit cycles:")
    out("      S1 slots: " + "; ".join(fv(f) for f in sorted(set_alt1))
        + "   S2 slots: " + "; ".join(fv(f) for f in sorted(set_alt2)))
    out(f"      constant S1: " + "; ".join(fv(f) for f in sorted(CELL['S1']['fset']))
        + "   constant S2: " + "; ".join(fv(f) for f in sorted(CELL['S2']['fset'])))
    out(f"      (d2) per-setting frequencies equal the constant-setting ones from the same h, for every h: {same_h}")
    # mixed-schedule (e2): windows from each phase vs product of per-setting cycle marginals
    alt_e2 = True
    alt_max = [Fr(0)] * 3
    for c, (fa1, fa2) in zip(cyc, altf):
        seq = []
        for g in c:
            seq.extend(M[g][1])
        L = len(seq)
        for phase in (0, 1):
            for m in (1, 2, 3):
                law = {}
                starts = list(range(phase, L, 2))
                for j in starts:
                    w = tuple(seq[(j + t) % L] for t in range(m))
                    law[w] = law.get(w, 0) + Fr(1, len(starts))
                ref = {}
                for w in product((0, 1, NONE), repeat=m):
                    pr = Fr(1)
                    for t, sym in enumerate(w):
                        pr *= (fa1, fa2)[(phase + t) % 2][sym]
                    if pr:
                        ref[w] = pr
                d = tv(law, ref)
                alt_max[m - 1] = max(alt_max[m - 1], d)
                alt_e2 &= d == 0
    out(f"      (e2) along the mixed schedule, max TV vs product over scheduled settings, n=1,2,3: "
        f"{[fs(t) for t in alt_max]}  holds: {alt_e2}")
    CELL["ALT"] = dict(d2=d2, same_h=same_h, e2=alt_e2)
    return CELL


def label_arm(arm, CELL):
    """First-match rule of PLAN.md section 4, generated from the cell table."""
    bad = sorted(k[1] for k, v in CONTROL.items() if k[0] == arm and not v)
    if bad:
        return 1, "VOID", f"control(s) failed: {', '.join(bad)}"
    b_false = [n for n in SETTINGS if not CELL[n]["b"]]
    if b_false:
        return 2, "NOT-SELECTED", f"(b) decided false at {', '.join(b_false)}"
    etas = set()
    c1 = True
    for n in SETTINGS:
        (f,) = CELL[n]["fset"]
        e = dose_form(f, n)
        if e is None:
            c1 = False
        etas.add(e)
    c1 &= len(etas) == 1
    if not c1:
        return 3, "SELECTED-NOT-PROPORTIONAL", "(b) true at every setting; (c1) false"
    e2 = all(CELL[n]["e2"] for n in SETTINGS) and CELL["ALT"]["e2"]
    d2 = CELL["ALT"]["d2"]
    if not (d2 and e2):
        which = [w for w, v in (("(d2)", d2), ("(e2)", e2)) if not v]
        return 4, "DOSE-PROPORTIONAL FREQUENCY ONLY", f"{' and '.join(which)} decided false"
    return 5, "DOSE-PROPORTIONAL TO DEPTH 3", "(a), (b), (c1), (d2), (e2) hold (conditional; finite model, N4 pending)"


def ck2(MAPS):
    out("=" * 78)
    out("CK-2  Arm A cells (a)-(e) at S1-S7 and the mixed schedules")
    out("=" * 78)
    CELL = cells_for_arm("A", MAPS)
    lab = label_arm("A", CELL)
    out("")
    out(f"Arm A finite label: {lab[0]}. {lab[1]}  [{lab[2]}]")
    out("")
    return CELL, lab


def ck3(MAPS):
    out("=" * 78)
    out("CK-3  Arm B (H-BACK)")
    out("=" * 78)
    lab = label_arm("B", None)
    for n in SETTINGS:
        M = MAPS[("B", n)]
        om = eventual_image(M)
        cyc = cycles_of(M, om)
        rch = reach(M, om, cyc)
        out(f"  {n}: |Omega|={len(om)} cycles={len(cyc)} max transient={max(r[1] for r in rch.values())}"
            "  (structure only; no cell evaluated)")
    out(f"Arm B finite label: {lab[0]}. {lab[1]}  [{lab[2]}]")
    out("No (a)-(e) cell is evaluated over a failed control; N4 and N5 do not run for Arm B.")
    out("")
    return lab


def n5(arm, MAPS):
    """H-MIX: each slot starts from a fresh draw of h from the counting law."""
    per = {}
    for n in SETTINGS:
        p = [Fr(0)] * 3
        for h in H:
            p[MAPS[(arm, n)][h][1][0]] += Fr(1, len(H))
        per[n] = tuple(p)
    forms = {n: dose_form(per[n], n) for n in SETTINGS}
    etas = set(forms.values())
    c1 = None not in etas and len(etas) == 1
    ref = {n: (target_law(n, next(iter(etas))) if c1 else per[n]) for n in SETTINGS}
    # fresh independent draw per slot: n-slot law is the product of per-slot laws
    e2 = all(not any(e2_compare(lambda m, n=n: product_law(per[n], m), ref[n])) for n in SETTINGS)
    # mixed schedule: per-setting law under alternation is the same pushforward
    d2 = True
    return per, forms, c1, d2, e2


def ck4(MAPS, lab_a):
    out("=" * 78)
    out("CK-4  N5 supplied-law branch (H-MIX: counting law on h refreshed each slot)")
    out("=" * 78)
    res = {}
    for arm, lab in (("A", lab_a),):
        if lab[0] not in (2, 4):
            out(f"  Arm {arm}: N5 not run (label {lab[0]})")
            continue
        per, forms, c1, d2, e2 = n5(arm, MAPS)
        for n in SETTINGS:
            out(f"  [{arm}] {n}: per-incident law {fv(per[n])}   target {fv(TARGETS[n])}   "
                f"dose-proportional form: {('eta=' + fs(forms[n])) if forms[n] is not None else 'no'}")
        sub = "SUPPLIED-PROPORTIONAL" if (c1 and d2 and e2) else "SUPPLIED-NOT-PROPORTIONAL"
        assert not label_counts_for_a({"law_on_h": True})
        out(f"  [{arm}] (c1) one common eta: {c1};  (d2): {d2} (fresh draw per slot);  (e2): {e2} (independent slots)")
        out(f"  [{arm}] N5 sublabel: {sub}   (supplied law; generator check: not counted for (a) or (b))")
        res[arm] = sub
    out("")
    return res


def tested_link(lab, cell):
    if lab[0] == 1:
        return f"not evaluated ({lab[2]}; the arm's construction does not pass its controls)"
    if lab[0] == 2:
        return f"L4 ((a)/(b) selection): {lab[2]}"
    if lab[0] == 3:
        return "L5 ((c1) dose-to-frequency transduction with a common efficiency): (c1) false"
    if lab[0] == 4:
        if not cell["ALT"]["d2"]:
            return "L6 ((d2) setting-history independence): (d2) false"
        return "L7 ((e2) successive record law to depth 3): (e2) false"
    if lab[0] == 5:
        return "none within L4-L7 to depth 3 (finite model)"
    return "undetermined (INCONCLUSIVE)"


def summary(lab_a, lab_b, cell_a, n5res):
    out("=" * 78)
    out("RESULT (generated from the cell table by the PLAN.md section 4 rule)")
    out("=" * 78)
    out("Preparation dependence and exponent supplied by H-DOSE and the fixture; the unit tests "
        "dose-to-frequency transduction and selection only. Physical measurement sourcing NOT PASSED.")
    out("Conditional inputs in every statement: H-RENEW (with its supplied low-entropy stock), H-DOSE,")
    out("the supplied #1729 fixture (incident energy, clock, pulse schedule, delay); Arm B also H-BACK.")
    out("")
    out(f"Arm A label: {lab_a[1]}  [{lab_a[2]}]")
    if "A" in n5res:
        out(f"  N5 sublabel (supplied law, never selection): {n5res['A']}")
    neg = []
    for n in SETTINGS:
        c = cell_a[n]
        if not c["b"]:
            neg.append(f"(b) false at {n}: {len(c['fset'])} limit-cycle laws")
        if not c["e2"]:
            neg.append(f"(e2) false at {n}")
    if not cell_a["ALT"]["d2"]:
        neg.append("(d2) false under S1/S2 alternation")
    if not cell_a["ALT"]["e2"]:
        neg.append("(e2) false along the S1/S2 mixed schedule")
    out("  decided cell-level negatives: " + "; ".join(neg))
    out("  reported checks: (e1) W_i = R_i on every slot at every setting: "
        f"{all(cell_a[n]['e1'] for n in SETTINGS)}; J (max per-cycle, common): "
        + ", ".join(f"{n} {cell_a[n]['J'][0]},{cell_a[n]['J'][1]}" for n in SETTINGS))
    out("  first unsupported link: physical chain L0 (native incident preparation and delivery);")
    out("  tested chain within the conditional scope: " + tested_link(lab_a, cell_a))
    out("")
    out(f"Arm B label: {lab_b[1]}  [{lab_b[2]}]")
    out("  first unsupported link: physical chain L0 (native incident preparation and delivery);")
    out("  tested chain within the conditional scope: " + tested_link(lab_b, None))
    if lab_a[0] not in (4, 5) and lab_b[0] not in (4, 5):
        out("N4 (continuum) not run: no arm reached finite label 4 or 5.")
    out("Fine-grained convergence on (h, archive, stock) is not claimed (C-FINE).")


MAPS_GLOBAL = {}


def main():
    ck0()
    if THROUGH == "ck0":
        return
    for arm in ARMS:
        for name in MAP_NAMES:
            MAPS_GLOBAL[(arm, name)] = build_map(name, arm)
    ck1(MAPS_GLOBAL)
    if THROUGH == "ck1":
        return
    CELL_A, LAB_A = ck2(MAPS_GLOBAL)
    if THROUGH == "ck2":
        return
    LAB_B = ck3(MAPS_GLOBAL)
    if THROUGH == "ck3":
        return
    N5RES = ck4(MAPS_GLOBAL, LAB_A)
    summary(LAB_A, LAB_B, CELL_A, N5RES)


if __name__ == "__main__":
    main()
