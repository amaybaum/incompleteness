"""Exact finite check for the detection-erasure unification plan (01-DETECTION-ERASURE-UNIFICATION.md).

Run from the repository root:
    python3 verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/deu_check.py

Standard library only. All arithmetic is exact (fractions.Fraction; polynomials in the
selector weight p with Fraction coefficients). Verdict lines are printed only when every
control holds; otherwise the script prints VOID and exits with status 1.
"""
from fractions import Fraction as Fr
from itertools import product
import sys

# ---------------------------------------------------------------- polynomials in p
class P:
    __slots__ = ("c",)
    def __init__(self, c=None):
        if c is None: c = {}
        elif not isinstance(c, dict): c = {0: Fr(c)}
        self.c = {k: Fr(v) for k, v in c.items() if v != 0}
    def __add__(s, o):
        o = o if isinstance(o, P) else P(o); r = dict(s.c)
        for k, v in o.c.items(): r[k] = r.get(k, 0) + v
        return P(r)
    __radd__ = __add__
    def __neg__(s): return P({k: -v for k, v in s.c.items()})
    def __sub__(s, o): return s + (-(o if isinstance(o, P) else P(o)))
    def __mul__(s, o):
        o = o if isinstance(o, P) else P(o); r = {}
        for a, x in s.c.items():
            for b, y in o.c.items(): r[a + b] = r.get(a + b, 0) + x * y
        return P(r)
    __rmul__ = __mul__
    def __eq__(s, o): return (s - (o if isinstance(o, P) else P(o))).c == {}
    def __hash__(s): return hash(tuple(sorted(s.c.items())))
    def at(s, x): return sum((v * Fr(x) ** k for k, v in s.c.items()), Fr(0))
    def deg(s): return max(s.c) if s.c else -1
    def __repr__(s):
        if not s.c: return "0"
        t = []
        for k in sorted(s.c):
            v = s.c[k]; t.append(f"{v}" if k == 0 else (f"{v}*p" if k == 1 else f"{v}*p^{k}"))
        return " + ".join(t)

def pdiv(n, d):
    """Exact polynomial division; asserts zero remainder."""
    n = P(dict(n.c)); q = {}
    while n.deg() >= d.deg() and n.c:
        k = n.deg() - d.deg(); f = n.c[n.deg()] / d.c[d.deg()]
        q[k] = f; n = n - P({k: f}) * d
    assert not n.c, "non-exact division"
    return P(q)

pv = P({1: 1}); ONE = P(1)
H = Fr(1, 2)

# ---------------------------------------------------------------- fixture inputs
COS = {"pi/2": Fr(0), "pi/3": Fr(1, 2)}          # exact cosines (decision rule, Exactness)
STOCKS = {"blank": (0, 0), "precharge": (0, 4)}
J = Fr(1)                                        # action unit J = E*/omega
IM = {"a": J, "b": Fr(3, 2) * J}                 # marker references (R6)
OFF = {True: Fr(3, 4), False: Fr(7, 8)}          # contact offsets in units of T_c, i==q -> 3/4

def energy_pair(phi, s):
    c = COS[phi]; cx = c if s == "a" else -c      # cos(phi + xi), xi_a = 0, xi_b = pi
    return ((1 + cx) / 2, (1 - cx) / 2)

def increments(phi, s):
    U = energy_pair(phi, s); e = tuple(8 * u for u in U)
    return e

def rep32(x): return x % 32

def bin_label(X):
    if Fr(3, 4) <= X < Fr(5, 4): return "a"
    if Fr(5, 4) <= X < Fr(7, 4): return "b"
    return "out"

OLAB = ["blank", "a", "b", "out", "fail"]
Z_KEYS = ("src", "st0", "st1", "F0", "L0", "F1", "L1", "wp0", "wp1", "ident", "status",
          "clog", "x0", "x1", "q")

# ---------------------------------------------------------------- one attempt
def attempt(phi, stock, s, q, f, policy, variant="declared", j=1, init=None, mutant=None):
    """f: dict of supplied fields u0,u1,F0,F1,dw0,dw1,dr0,dr1,FM,seed.
    policy: 'read' | 'withhold' | 'seed' | 'ii' (d=read iff W0=1, CC5 instance).
    init: optional initial values of the added and read registers (d0, o0, wp, rp) for the
    full-state injectivity check; the admitted preparation is d0=o0='blank', wp=rp=(0,0).
    mutant: 'drop-dr0' (final state omits the retained control dr0) or 'overwrite-o'
    (output gate overwrites o instead of advancing it) -- used only to show CC6 can fail.
    Returns dict with tw-record views, steps, m, readback and the full final state."""
    ini = {"d0": "blank", "o0": "blank", "wp": (0, 0), "rp": (0, 0)}
    if init: ini.update(init)
    e = increments(phi, s)
    for v in e: assert v.denominator == 1
    e = tuple(int(v) for v in e)
    x = list(STOCKS[stock]); pulses = {}; ncross = [0, 0]
    for k in range(1, 5):
        for i in (0, 1):
            x[i] = (x[i] + e[i]) % 32
            raw = STOCKS[stock][i] + k * e[i]; assert raw < 32, "wrap"
            if rep32(x[i] - e[i]) < 8 <= rep32(x[i]):
                ncross[i] += 1; pulses[i] = k
    assert max(ncross) <= 1
    st = {"src": 1, "st0": 0, "st1": 0, "F0": f["F0"], "L0": 0, "F1": f["F1"], "L1": 0}
    u = (f["u0"], f["u1"])
    offers = sorted(((pulses[i] - 1) + OFF[i == q], i) for i in pulses)
    clog = []
    for tau, i in offers:
        Fi, Li, sti = f"F{i}", f"L{i}", f"st{i}"
        enabled = u[i] == 1 and st[Fi] + st[Li] == 1
        if enabled and (st["src"] ^ st[sti]) == 1:
            st["src"], st[sti] = st[sti], st["src"]; st[Fi], st[Li] = st[Li], st[Fi]
            clog.append((i, tau, "write"))
        elif enabled:
            clog.append((i, tau, "empty"))
        else:
            clog.append((i, tau, "refused"))
    c = (st["L0"], st["L1"])
    # t_w read: latch-controlled swap of read pair w (charge starts at position 0)
    wp = list(ini["wp"])
    for i in (0, 1):
        if f[f"dw{i}"] and st[f"L{i}"]: wp[i] ^= 1
    W = tuple(wp[i] if f[f"dw{i}"] else None for i in (0, 1))
    status = "valid" if all(w is not None for w in W) else "partial"
    state = dict(st); state.update({"wp0": wp[0], "wp1": wp[1], "ident": (j,), "status": status,
                                    "clog": tuple(clog), "x0": x[0], "x1": x[1], "q": q})
    # added registers (tick-5 reader, choice, ancillae)
    state.update({"seed": f["seed"], "d": ini["d0"], "IM": IM[s], "X": Fr(0), "PX": Fr(0),
                  "o": ini["o0"], "FM": f["FM"], "anc0": 0, "anc1": 0, "rc": 0,
                  "rp0": ini["rp"][0], "rp1": ini["rp"][1]})
    Z0 = tuple(state[k] for k in Z_KEYS)
    steps = []   # (name, support set, Z snapshot after)
    def snap(name, support):
        steps.append((name, frozenset(support), tuple(state[k] for k in Z_KEYS)))
    # start of tick 5: choice gate
    if policy == "read": dval, sup = "read", {"seed", "d"}
    elif policy == "withhold": dval, sup = "withhold", {"seed", "d"}
    elif policy == "seed": dval, sup = ("read" if f["seed"] else "withhold"), {"seed", "d"}
    elif policy == "ii": dval, sup = ("read" if state["wp0"] == 1 and f["dw0"] else "withhold"), {"seed", "d", "wp0"}
    D3 = ("blank", "read", "withhold")     # choice gate: cyclic advance of d by the choice
    state["d"] = D3[(D3.index(state["d"]) + D3.index(dval)) % 3]; snap("choice", sup)
    if variant == "CC2":
        state["rc"] ^= state["L0"]; snap("cc2-copy", {"L0", "rc"})
    if variant == "CC1":
        for i in (0, 1):
            state[f"L{i}"], state[f"anc{i}"] = state[f"anc{i}"], state[f"L{i}"]
        snap("cc1-swap-out", {"L0", "anc0", "L1", "anc1"})
    if variant == "CC3":
        state["L0"] ^= 1; snap("cc3-flip", {"L0"})
    active = state["d"] == "read" and (variant != "CC2" or state["rc"] == 1)
    ctl = {"d"} | ({"rc"} if variant == "CC2" else set())
    lam = 2 / (J * 1)       # lambda = 2/(J T_c), T_c = 1
    for t in (Fr(0), Fr(1, 8), Fr(1, 4), Fr(3, 8), Fr(1, 2)):   # first half of tick 5
        if active: state["X"] = lam * state["IM"] * t           # X(t) = lambda I_M t, P_X = 0
        snap(f"flow t={t}", ctl | {"IM", "X", "PX"})
    if variant == "CC1":
        for i in (0, 1):
            state[f"L{i}"], state[f"anc{i}"] = state[f"anc{i}"], state[f"L{i}"]
        snap("cc1-swap-back", {"L0", "anc0", "L1", "anc1"})
    if active:
        lab = bin_label(state["X"]) if state["FM"] == 1 else "fail"
        if mutant == "overwrite-o": state["o"] = lab
        else: state["o"] = OLAB[(OLAB.index(state["o"]) + OLAB.index(lab)) % 5]
    snap("output-gate", ctl | {"X", "FM", "o"})
    if variant == "CC2":
        state["rc"] ^= state["L0"]; snap("cc2-uncopy", {"L0", "rc"})
    snap("tick6-idle", set())
    # t_r read: latch-controlled swap of read pair r
    for i in (0, 1):
        if f[f"dr{i}"] and state[f"L{i}"]: state[f"rp{i}"] ^= 1
    snap("t_r-read", {"L0", "L1", "rp0", "rp1"})
    R = tuple(state[f"rp{i}"] if f[f"dr{i}"] else None for i in (0, 1))
    m = state["o"] if state["d"] == "read" else "unread"
    # persistent event: (W_i,R_i)=(1,1), identity matched; otherwise the status pair
    ev = [i for i in (0, 1) if W[i] == 1 and R[i] == 1]
    if len(ev) == 1 and all(W[k] is not None and R[k] is not None and W[k] == R[k] for k in (0, 1)):
        O = ev[0]
    else:
        O = ("status", W, R)
    drive = (IM[s] / J, -IM[s] / J)        # switch-on / switch-off work, units of E*
    rec = {
        "alpha": (W, (j,)),
        "beta": (W, (j,), tuple(clog), tuple(sorted(pulses.items())), (x[0], x[1])),
    }
    rec["gamma"] = rec["beta"] + (("incident", "common"), ("setting", phi), drive)
    rec["gamma_masked"] = rec["beta"] + (("incident", "common"), ("setting", phi))
    rec["gamma_masked_trace"] = rec["gamma_masked"] + (("trace", s),)
    regs = ["IM", "q", "src", "st0", "st1", "F0", "L0", "F1", "L1", "x0", "x1", "clog", "wp0",
            "wp1", "rp0", "rp1", "d", "o", "X", "PX", "FM", "seed", "anc0", "anc1", "rc", "ident"]
    ctrls = {"u0": f["u0"], "u1": f["u1"], "dw0": f["dw0"], "dw1": f["dw1"], "dr0": f["dr0"], "dr1": f["dr1"]}
    if mutant == "drop-dr0": del ctrls["dr0"]
    full = tuple(state[k] for k in regs) + tuple(sorted(ctrls.items()))
    return {"full": full, "O": O, "m": m, "d": state["d"], "W": W, "R": R, "c": c, "rec": rec, "Z0": Z0,
            "steps": steps, "pulses": pulses, "e": e, "x": tuple(x), "q": q,
            "U": energy_pair(phi, s), "kernel_o": state["o"]}

FULL = {"u0": 1, "u1": 1, "F0": 1, "F1": 1, "dw0": 1, "dw1": 1, "dr0": 1, "dr1": 1, "FM": 1, "seed": 1}
FIELDS = list(FULL)

def mu0_single(phi, stock, policy, q=None, seed=1):
    """Single attempt under mu0, attempt-1 priority uniform. Returns list of (weight Poly, result)."""
    out = []
    for s in "ab":
        ws = pv if s == "a" else ONE - pv
        for qq in ((0, 1) if q is None else (q,)):
            wq = H if q is None else Fr(1)
            f = dict(FULL); f["seed"] = seed
            out.append((ws * wq, attempt(phi, stock, s, qq, f, policy)))
    return out

def dist(pairs, key):
    d = {}
    for w, r in pairs:
        k = key(r); d[k] = d.get(k, P(0)) + w
    return {k: v for k, v in d.items() if v.c}

# ---------------------------------------------------------------- benchmark B
def B_single(phi, route):
    c = COS[phi]; d = {}
    if route == "read":
        d[(0, "read", "a")] = H * (1 + c) / 2; d[(1, "read", "a")] = H * (1 - c) / 2
        d[(0, "read", "b")] = H * (1 - c) / 2; d[(1, "read", "b")] = H * (1 + c) / 2
    elif route == "withhold":
        d[(0, "withhold", "unread")] = H; d[(1, "withhold", "unread")] = H
    elif route == "ii":   # read exactly when port 0
        d[(0, "read", "a")] = H * (1 + c) / 2; d[(0, "read", "b")] = H * (1 - c) / 2
        d[(1, "withhold", "unread")] = H
    return {k: P(v) for k, v in d.items() if v != 0}

def prod2(d1, d2):
    return {(k1, k2): v1 * v2 for k1, v1 in d1.items() for k2, v2 in d2.items()}

def tv_terms(dm, db):
    keys = set(dm) | set(db)
    return [dm.get(k, P(0)) - db.get(k, P(0)) for k in keys]

def _isqrt_fr(x):
    from math import isqrt
    if x < 0: return None
    n, d = x.numerator, x.denominator
    rn, rd = isqrt(n), isqrt(d)
    return Fr(rn, rd) if rn * rn == n and rd * rd == d else None

def roots01(t):
    """Rational roots in (0,1) of a polynomial of degree <= 2; None if a root is irrational."""
    a, b, c = t.c.get(2, Fr(0)), t.c.get(1, Fr(0)), t.c.get(0, Fr(0))
    assert t.deg() <= 2
    if a == 0:
        return [] if b == 0 else [r for r in [-c / b] if 0 < r < 1]
    disc = b * b - 4 * a * c
    if disc < 0: return []
    sq = _isqrt_fr(disc)
    if sq is None:
        # irrational roots: report only if one may lie in (0,1)
        return None
    return sorted({r for r in ((-b - sq) / (2 * a), (-b + sq) / (2 * a)) if 0 < r < 1})

def tv_piecewise(terms):
    """Exact piecewise-polynomial TV on [0,1]; returns list of (lo, hi, Poly) or None."""
    bps = {Fr(0), Fr(1)}
    for t in terms:
        r = roots01(t)
        if r is None: return None
        bps |= set(r)
    bps = sorted(bps); out = []
    for lo, hi in zip(bps, bps[1:]):
        mid = (lo + hi) / 2
        poly = P(0)
        for t in terms:
            v = t.at(mid)
            poly = poly + (t if v > 0 else (-t if v < 0 else P(0)))
        out.append((lo, hi, poly * H))
    return out

def tv_at(terms, x): return sum((abs(t.at(x)) for t in terms), Fr(0)) / 2

def mu0_two(phi, stock, routes):
    """Two booked attempts under mu0: q2 = 1-q1, independent selector draws, full readiness."""
    out = []
    for s1, s2, q1 in product("ab", "ab", (0, 1)):
        w = (pv if s1 == "a" else ONE - pv) * (pv if s2 == "a" else ONE - pv) * H
        r1 = attempt(phi, stock, s1, q1, FULL, routes[0], j=1)
        r2 = attempt(phi, stock, s2, 1 - q1, FULL, routes[1], j=2)
        out.append((w, (r1, r2)))
    return out

def proj(r): return (r["O"], r["d"], r["m"])

# ---------------------------------------------------------------- checks
CTRL = {}
def ctrl(name, ok, note=""):
    CTRL[name] = (bool(ok), note)

PHIS = ("pi/2", "pi/3"); STK = ("blank", "precharge")

# K2: integer increments and no wrap
k2 = True; k2rows = []
for phi in PHIS:
    for s in "ab":
        e = increments(phi, s)
        k2 &= all(v.denominator == 1 for v in e)
        for stock in STK:
            xs = [STOCKS[stock][i] + k * e[i] for i in (0, 1) for k in range(5)]
            k2 &= max(xs) < 32
            k2rows.append((phi, s, stock, tuple(int(v) for v in e), int(max(xs))))
ctrl("K2", k2)

# Q1 and admitted-sector enumeration (all supplied fields, both references, all policies)
q1_ok = True; mass_ok = True; nrec = 0
for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1)):
    for bits in product((0, 1), repeat=len(FIELDS)):
        f = dict(zip(FIELDS, bits))
        for pol in ("read", "withhold", "seed", "ii"):
            r = attempt(phi, stock, s, q, f, pol); nrec += 1
            W, R, c = r["W"], r["R"], r["c"]
            if sum(c) > 1: q1_ok = False
            if sum(1 for i in (0, 1) if W[i] == 1 and R[i] == 1) > 1: q1_ok = False
            for i in (0, 1):
                if W[i] is not None and R[i] is not None and W[i] != R[i]: q1_ok = False
ctrl("Q1-enumeration", q1_ok)

# K4 / C3 / CC1-CC3: stepwise (P), (I), (E)
def eval_PIE(variant, policy):
    P_ok = I_ok = E_ok = True; P_wit = I_wit = E_wit = None
    for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1)):
        for bits in product((0, 1), repeat=len(FIELDS)):
            f = dict(zip(FIELDS, bits))
            r = attempt(phi, stock, s, q, f, policy, variant)
            Zk = set(Z_KEYS)
            for name, sup, z in r["steps"]:
                if z != r["Z0"] and P_ok:
                    P_ok = False; P_wit = (phi, stock, s, q, f, name)
            coupled = set()
            for name, sup, z in r["steps"]:
                if name == "t_r-read": continue
                if sup & Zk: coupled |= sup - Zk
            for name, sup, z in r["steps"]:
                if name == "t_r-read": continue
                if (sup & Zk) or (sup & coupled):
                    if I_ok: I_ok = False; I_wit = (name, sorted(sup))
            for i in (0, 1):
                if f[f"dw{i}"] and f[f"dr{i}"] and r["W"][i] != r["R"][i] and E_ok:
                    E_ok = False; E_wit = (phi, stock, s, q, f, i, r["W"], r["R"])
    return (P_ok, P_wit), (I_ok, I_wit), (E_ok, E_wit)

PIE = {}
for pol in ("read", "withhold", "seed", "ii"):
    PIE[("declared", pol)] = eval_PIE("declared", pol)
for v in ("CC1", "CC2", "CC3"):
    PIE[(v, "read")] = eval_PIE(v, "read")
c3 = all(PIE[("declared", pol)][k][0] for pol in ("read", "withhold", "seed") for k in range(3))
ctrl("C3", c3, "declared reader under policy (i)")
cc1 = PIE[("CC1", "read")]; ctrl("CC1", cc1[2][0] and not cc1[0][0])
cc2 = PIE[("CC2", "read")]
# CC2 kernel dependence on L0: reader output law by L0 value under full fields
dep = {}
for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1)):
    r = attempt(phi, stock, s, q, FULL, "read", "CC2")
    dep.setdefault(r["c"][0], set()).add(r["kernel_o"] == "blank")
cc2_dep_reported = dep.get(0) == {True} and dep.get(1) == {False}
ctrl("CC2", cc2[0][0] and not cc2[1][0] and cc2_dep_reported)
cc3 = PIE[("CC3", "read")]; ctrl("CC3", not cc3[2][0])

# K6: mass accounting
for phi, stock in product(PHIS, STK):
    for pol in ("read", "withhold", "seed", "ii"):
        tot = sum((w for w, _ in mu0_single(phi, stock, pol)), P(0))
        mass_ok &= tot == ONE
    for routes in product(("read", "withhold"), repeat=2):
        mass_ok &= sum((w for w, _ in mu0_two(phi, stock, routes)), P(0)) == ONE
ctrl("K6", mass_ok)

# C1: p = 1 (reference a), reader withheld; reproduces the capture table and its distances
CAP = {("blank", "pi/2"): ((2, 2), 0, 1), ("blank", "pi/3"): ((2, 4), 0, 0),
       ("precharge", "pi/2"): ((2, 1), 1, 1), ("precharge", "pi/3"): ((2, 2), 0, 1)}
c1 = True; c1rows = []
for (stock, phi), (kk, w0, w1) in CAP.items():
    r0 = attempt(phi, stock, "a", 0, FULL, "withhold"); r1 = attempt(phi, stock, "a", 1, FULL, "withhold")
    kt = (r0["pulses"][0], r0["pulses"][1])
    c1 &= kt == kk and r0["O"] == w0 and r1["O"] == w1
    c1rows.append((stock, phi, kt, r0["O"], r1["O"]))
def port0_weight_a(phi, stock):  # mu0 fully ready, q uniform, reference a
    return sum((H for q in (0, 1) if attempt(phi, stock, "a", q, FULL, "withhold")["O"] == 0), Fr(0))
miss_blank = abs(port0_weight_a("pi/3", "blank") - Fr(3, 4))
miss_pre_bal = abs(port0_weight_a("pi/2", "precharge") - H)
c1 &= miss_blank == Fr(1, 4) and miss_pre_bal == H
# tied unequal precharge: port-0 weight equals Pr(q=0); match 3:1 needs Pr(q=0)=3/4
c1 &= [attempt("pi/3", "precharge", "a", q, FULL, "withhold")["O"] for q in (0, 1)] == [0, 1]
# N=2 alternating vs independent balanced control (tied fully ready cases)
for phi, stock in (("pi/2", "blank"), ("pi/3", "precharge")):
    alt = {}
    for q1 in (0, 1):
        k = (attempt(phi, stock, "a", q1, FULL, "withhold")["O"],
             attempt(phi, stock, "a", 1 - q1, FULL, "withhold")["O"])
        alt[k] = alt.get(k, 0) + H
    ind = {k: Fr(1, 4) for k in product((0, 1), repeat=2)}
    tvN = sum(abs(alt.get(k, 0) - ind[k]) for k in ind) / 2
    c1 &= tvN == 1 - Fr(2) ** (1 - 2)
ctrl("C1", c1)

# C2: detector fields summed out; marker weights and contrasts vs the erasure table
c2 = True; c2rows = []
for phi, stock in product(PHIS, STK):
    c = COS[phi]
    for route in ("read", "withhold"):
        pairs = mu0_single(phi, stock, route)
        wts = dist(pairs, lambda r: r["m"])
        contr = {}
        for w, r in pairs:
            contr[r["m"]] = contr.get(r["m"], P(0)) + w * (r["U"][0] - r["U"][1])
        if route == "read":
            ok = wts == {"a": pv, "b": ONE - pv} and contr["a"] == pv * c and contr["b"] == (ONE - pv) * (-c)
        else:
            ok = wts == {"unread": ONE} and contr["unread"] == (2 * pv - 1) * c
        c2 &= ok; c2rows.append((phi, stock, route, wts, contr))
ctrl("C2", c2)

# K8 audit
def classify(phi, stock, level, pairs_fn=None):
    """Classes for p in (0,1) under mu0 (q uniform)."""
    la, lb = {}, {}
    for q in (0, 1):
        for s, L in (("a", la), ("b", lb)):
            k = attempt(phi, stock, s, q, FULL, "withhold")["rec"][level]
            L[k] = L.get(k, 0) + H
    keys = set(la) | set(lb)
    if all(la.get(k, 0) == lb.get(k, 0) for k in keys): return "none"
    if all(la.get(k, 0) == 0 or lb.get(k, 0) == 0 for k in keys): return "complete"
    return "partial"
AUD = {(phi, stock, lv): classify(phi, stock, lv) for phi in PHIS for stock in STK
       for lv in ("alpha", "beta", "gamma")}
# general mu: is the level-record a function of the supplied fields alone (no s-dependence),
# or does it separate s for every supplied-field value?
def general(phi, stock, level):
    same_all = True; sep_all = True
    for q in (0, 1):
        for bits in product((0, 1), repeat=len(FIELDS)):
            f = dict(zip(FIELDS, bits))
            ka = attempt(phi, stock, "a", q, f, "withhold")["rec"][level]
            kb = attempt(phi, stock, "b", q, f, "withhold")["rec"][level]
            same_all &= ka == kb
    # separation for every pair of supplied-field values (record sets disjoint across s)
    Sa, Sb = set(), set()
    for q in (0, 1):
        for bits in product((0, 1), repeat=len(FIELDS)):
            f = dict(zip(FIELDS, bits))
            Sa.add(attempt(phi, stock, "a", q, f, "withhold")["rec"][level])
            Sb.add(attempt(phi, stock, "b", q, f, "withhold")["rec"][level])
    sep_all = not (Sa & Sb)
    return same_all, sep_all
GEN = {(phi, stock, lv): general(phi, stock, lv) for phi in PHIS for stock in STK
       for lv in ("alpha", "beta", "gamma")}
cc4 = classify("pi/2", "blank", "gamma_masked_trace") == "complete" and \
      classify("pi/2", "blank", "gamma_masked") == "none" and \
      classify("pi/2", "precharge", "gamma_masked_trace") == "complete" and \
      classify("pi/2", "precharge", "gamma_masked") == "none"
ctrl("CC4", cc4)

# CC5 / K9: policy (ii) selection and earlier-marginal invariance
cc5 = True
for phi, stock in product(PHIS, STK):
    pi_ = mu0_single(phi, stock, "ii"); fr = mu0_single(phi, stock, "read")
    full_tw = lambda r: (r["rec"]["gamma"], r["Z0"])
    cc5 &= dist(pi_, full_tw) == dist(fr, full_tw) == dist(mu0_single(phi, stock, "withhold"), full_tw)
    cc5 &= all(r["W"][0] == 1 for w, r in pi_ if r["d"] == "read")
    cc5 &= all(r["W"][0] != 1 for w, r in pi_ if r["d"] == "withhold")
ctrl("CC5", cc5)

# CC6 / K5: full-state injectivity of the update attempt() runs, t_o -> end of t_r read.
# State: all registers written by the schedule plus every retained control (s via I_M, q, u_i,
# F_i (recovered from F_i+L_i), delivery bits, F_M, seed, d including its blank value, o).
# Exhaustive over the admitted sector, extended to every initial value of d (3) and o (5).
def injective(policy, mutant=None, d0s=("blank", "read", "withhold"), o0s=tuple(OLAB), stop_early=False):
    n = 0; ok = True
    for phi, stock in product(PHIS, STK):
        seen = set(); cnt = 0
        for s_, q, bits, d0, o0 in product("ab", (0, 1), product((0, 1), repeat=len(FIELDS)), d0s, o0s):
            f = dict(zip(FIELDS, bits))
            seen.add(attempt(phi, stock, s_, q, f, policy, init={"d0": d0, "o0": o0}, mutant=mutant)["full"])
            cnt += 1
        n += cnt; ok &= len(seen) == cnt
        if stop_early and not ok: break
    return ok, n
CC6N = {}
cc6 = True
for pol in ("read", "withhold", "seed", "ii"):
    CC6N[pol] = injective(pol); cc6 &= CC6N[pol][0]
# mutants must fail (otherwise the check is vacuous)
MUT = {"drop-dr0": injective("read", "drop-dr0", ("blank",), ("blank",), True)[0],
       "overwrite-o": injective("read", "overwrite-o", ("blank",), tuple(OLAB), True)[0]}
cc6 &= not any(MUT.values())
lam = Fr(2)   # continuous registers: admitted values X in {1, 3/2} at mid-tick, distinct
cc6 &= {lam * IM[s] * H for s in "ab"} == {Fr(1), Fr(3, 2)}
cc6 &= mass_ok
ctrl("CC6", cc6)

# K1 / K3 schedule and contact-graph checks (from the model's own schedule)
k1 = True
for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1)):
    r = attempt(phi, stock, s, q, FULL, "read")
    k1 &= all(1 <= k <= 4 for k in r["pulses"].values())        # no detector contact in ticks 5-6
    k1 &= r["steps"][0][0] == "choice"                           # choice first after t_w
    k1 &= "q" not in set().union(*(sup for n, sup, z in r["steps"]))   # q untouched
ctrl("K1-schedule", k1, "t_S = t_o identification assessed in the result note")
k3 = all(not ({"src", "st0", "st1", "F0", "L0", "F1", "L1", "wp0", "wp1", "x0", "x1", "q", "clog",
               "ident", "status"} & sup)
         for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1))
         for n, sup, z in attempt(phi, stock, s, q, FULL, "read")["steps"]
         if n not in ("t_r-read",))
k3 &= all(attempt(phi, stock, s, q, FULL, "read")["kernel_o"] == s for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1)))
ctrl("K3", k3)

# ---------------------------------------------------------------- quantities
def q2_table(phi, stock, policy):
    rows = {}
    for j in (1, 2):
        pairs = []
        for w, (r1, r2) in mu0_two(phi, stock, (policy, policy)):
            pairs.append((w, r1 if j == 1 else r2))
        mass_m = dist([(w, r) for w, r in pairs if r["d"] == "read"], lambda r: r["m"])
        for m, wm in mass_m.items():
            num = dist([(w, r) for w, r in pairs if r["d"] == "read" and r["m"] == m], lambda r: r["O"])
            rows[(j, m)] = {o: pdiv(v, wm) for o, v in num.items()}
    return rows

def B_cond(phi, m):
    c = COS[phi]
    return {0: (1 + c) / 2, 1: (1 - c) / 2} if m == "a" else {0: (1 - c) / 2, 1: (1 + c) / 2}

def q4(phi, stock, policy):
    return dist(mu0_single(phi, stock, policy), lambda r: r["O"])

def q5_tv(phi, stock, routes):
    dm = dist(mu0_two(phi, stock, routes), lambda rr: (proj(rr[0]), proj(rr[1])))
    db = prod2(B_single(phi, routes[0]), B_single(phi, routes[1]))
    return tv_terms(dm, db)

# supplied-law witnesses (checked exactly)
def check_q2_supplied(stock):
    rho = {(1, 0): Fr(1, 4), (0, 1): Fr(1, 4), (1, 1): Fr(1, 2)}
    ok = True
    for phi in PHIS:
        for s in "ab":
            law = {}
            for (a0, a1), w in rho.items():
                for q in (0, 1):
                    f = dict(FULL); f["u0"], f["u1"] = a0, a1
                    o = attempt(phi, stock, s, q, f, "read")["O"]; law[o] = law.get(o, 0) + w * H
            ok &= law == {k: v for k, v in B_cond(phi, s).items() if v != 0}
    return ok

def check_q5_supplied():
    # (A0,A1) patterns X=(1,0), Y=(0,1), Z=(1,1); product marginal rho x rho, q1 correlated
    rho = {"X": Fr(1, 4), "Y": Fr(1, 4), "Z": Fr(1, 2)}
    th = {(r1, r2): H for r1 in rho for r2 in rho}            # Pr(q1 = 1 | r1, r2)
    th.update({("X", "Z"): Fr(3, 4), ("Z", "X"): Fr(1, 4), ("Z", "Y"): Fr(3, 4),
               ("Y", "Z"): Fr(1, 4), ("Z", "Z"): H})
    pat = {"X": (1, 0), "Y": (0, 1), "Z": (1, 1)}
    ok = True
    for phi in PHIS:
        for routes in product(("read", "withhold"), repeat=2):
            dm = {}
            for s1, s2 in product("ab", "ab"):
                for r1, r2 in product(rho, rho):
                    for q1 in (0, 1):
                        w = H * H * rho[r1] * rho[r2] * (th[(r1, r2)] if q1 else 1 - th[(r1, r2)])
                        f1 = dict(FULL); f1["u0"], f1["u1"] = pat[r1]
                        f2 = dict(FULL); f2["u0"], f2["u1"] = pat[r2]
                        a = attempt(phi, "blank", s1, q1, f1, routes[0], j=1)
                        b = attempt(phi, "blank", s2, 1 - q1, f2, routes[1], j=2)
                        k = (proj(a), proj(b)); dm[k] = dm.get(k, 0) + w
            db = {k: v.at(0) for k, v in prod2(B_single(phi, routes[0]), B_single(phi, routes[1])).items()}
            ok &= {k: v for k, v in dm.items() if v} == db
    return ok, th

def check_q4_supplied():
    ok = True
    for phi in PHIS:
        law = {}
        for (a0, a1) in ((1, 0), (0, 1)):
            for q in (0, 1):
                for s in "ab":
                    f = dict(FULL); f["u0"], f["u1"] = a0, a1
                    o = attempt(phi, "precharge", s, q, f, "read")["O"]
                    law[o] = law.get(o, 0) + H * H * H
        ok &= law == {0: H, 1: H}
    return ok

def check_q5_precharge_withhold():
    """Withhold-only route, precharge arm: readiness (1,0) or (0,1), each 1/2, independent across
    attempts and of q and s, p = 1/2."""
    ok = True
    for phi in PHIS:
        dm = {}
        for s1, s2, q1 in product("ab", "ab", (0, 1)):
            for r1, r2 in product(((1, 0), (0, 1)), repeat=2):
                f1 = dict(FULL); f1["u0"], f1["u1"] = r1
                f2 = dict(FULL); f2["u0"], f2["u1"] = r2
                a = attempt(phi, "precharge", s1, q1, f1, "withhold", j=1)
                b = attempt(phi, "precharge", s2, 1 - q1, f2, "withhold", j=2)
                k = (proj(a), proj(b)); dm[k] = dm.get(k, 0) + Fr(1, 32)
        db = {k: v.at(0) for k, v in prod2(B_single(phi, "withhold"), B_single(phi, "withhold")).items()}
        ok &= dm == db
    return ok

def check_precharge_row_b():
    """For reference b in the precharge arm the event outcome is the same function of every
    supplied field at both settings (so a common mu gives the same branch-b conditional)."""
    for q in (0, 1):
        for bits in product((0, 1), repeat=len(FIELDS)):
            f = dict(zip(FIELDS, bits))
            if attempt("pi/2", "precharge", "b", q, f, "read")["O"] != \
               attempt("pi/3", "precharge", "b", q, f, "read")["O"]:
                return False
    return True

def q3_detector_independent():
    """Under policy (i) the reader output is a function of (s, F_M, d) only."""
    seen = {}
    for phi, stock, s, q in product(PHIS, STK, "ab", (0, 1)):
        for bits in product((0, 1), repeat=len(FIELDS)):
            f = dict(zip(FIELDS, bits))
            for pol in ("read", "withhold", "seed"):
                r = attempt(phi, stock, s, q, f, pol)
                key = (s, f["FM"], r["d"])
                seen.setdefault(key, set()).add(r["m"])
    return all(len(v) == 1 for v in seen.values())

# ---------------------------------------------------------------- output
def fmt(d): return "{" + ", ".join(f"{k}: {v}" for k, v in sorted(d.items(), key=lambda kv: str(kv[0]))) + "}"

print("== K2 increments (phi, s, stock, e, max count over k<=4)")
for r in k2rows: print("  ", r)
print("== admitted-sector records enumerated:", nrec)
print("== C1 capture table (stock, phi, (k0,k1), winner q=0, winner q=1)")
for r in c1rows: print("  ", r)
print("== controls")
for k, (ok, note) in CTRL.items(): print(f"   {k:16s} {'pass' if ok else 'FAIL'} {note}")
print("== (P),(I),(E) witnesses")
for k, v in PIE.items():
    print("  ", k, "P:", "holds" if v[0][0] else f"fails at step {v[0][1][-1]}",
          "| I:", "holds" if v[1][0] else f"fails {v[1][1]}",
          "| E:", "holds" if v[2][0] else "fails (readback differs from t_w record)")
print("   CC2 kernel: reader output blank when L0=0, labelled when L0=1:", cc2_dep_reported)
print("== CC6 full-state injectivity (policy: injective, states):", CC6N)
print("   CC6 mutants injective (must be False):", MUT)

if not all(ok for ok, _ in CTRL.values()):
    print("VOID: a control failed; no verdict printed"); sys.exit(1)

print("== VERDICTS (all controls pass)")
print("-- Q1 exclusive persistent events on the admitted sector:", "holds" if q1_ok else "fails")
for pol in ("read", "withhold", "seed", "ii"):
    v = PIE[("declared", pol)]
    print(f"-- declared reader, policy {pol}: (P) {'holds' if v[0][0] else 'fails'}, "
          f"(I) {'holds' if v[1][0] else 'fails ' + str(v[1][1])}, (E) {'holds' if v[2][0] else 'fails'}")
print("-- Q2 conditional Pr(event | m, d=read) under mu0 (attempt j, m): model vs B")
for phi, stock in product(PHIS, STK):
    for pol in ("read", "ii"):
        t = q2_table(phi, stock, pol)
        for (j, m), law in sorted(t.items(), key=lambda kv: str(kv[0])):
            bl = "B" if pol == "read" else "B read-route conditional (unselected)"
            print(f"   {phi} {stock} {pol} j={j} m={m}: model {fmt(law)}  {bl} {fmt(B_cond(phi, m))}")
print("-- Q2 supplied readiness law (1,0):1/4,(0,1):1/4,(1,1):1/2, independent of s,q:",
      "blank exact" if check_q2_supplied("blank") else "blank not exact",
      "| precharge", "exact" if check_q2_supplied("precharge") else "not exact")
print("-- precharge branch-b outcome identical across settings for every supplied field:", check_precharge_row_b())
print("-- Q3 marker output depends only on (s, F_M, d) under policy (i):", q3_detector_independent())
for phi, stock in product(PHIS, STK):
    pairs = mu0_single(phi, stock, "ii")
    rd = dist([(w, r) for w, r in pairs if r["d"] == "read"], lambda r: r["m"])
    print(f"   Q3 policy ii {phi} {stock}: read-route marker masses {fmt(rd)}")
print("-- Q4 complete earlier port marginal under mu0 (equal across read/withhold/seed/ii):")
for phi, stock in product(PHIS, STK):
    laws = [q4(phi, stock, pol) for pol in ("read", "withhold", "seed", "ii")]
    print(f"   {phi} {stock}: {fmt(laws[0])} equal-across-policies={all(l == laws[0] for l in laws)}")
print("-- Q4 supplied precharge law (A0,A1) in {(1,0),(0,1)} each 1/2:", check_q4_supplied())
print("-- Q5 TV to B product on (event, d, m) per attempt, under mu0, at p = 0, 1/2, 1")
for phi, stock in product(PHIS, STK):
    for routes in (("read", "read"), ("read", "withhold"), ("withhold", "read"), ("withhold", "withhold"), ("ii", "ii")):
        terms = q5_tv(phi, stock, routes)
        pw = tv_piecewise(terms)
        pws = "irrational breakpoint" if pw is None else "; ".join(f"[{lo},{hi}]: {pl}" for lo, hi, pl in pw)
        print(f"   {phi} {stock} {routes}: " + ", ".join(f"p={x}: {tv_at(terms, x)}" for x in (0, H, 1)) + " | " + pws)
ok5, th = check_q5_supplied()
print("-- Q5 supplied correlated law (blank arm) reproduces B product exactly at both settings:", ok5)
print("-- Q5 supplied law (precharge arm, withhold-only route) reproduces B product exactly:", check_q5_precharge_withhold())
print("-- Q5 attempt-2 dependence and temporal frequency under mu0")
for phi, stock in product(PHIS, STK):
    pairs = mu0_two(phi, stock, ("read", "read"))
    joint = dist(pairs, lambda rr: (rr[0]["O"], rr[1]["O"]))
    m1 = dist(pairs, lambda rr: rr[0]["O"]); m2 = dist(pairs, lambda rr: rr[1]["O"])
    indep = all(joint.get((a, b), P(0)) == m1.get(a, P(0)) * m2.get(b, P(0)) for a in m1 for b in m2)
    cj = dist(pairs, lambda rr: (rr[0]["rec"]["beta"], rr[1]["rec"]["beta"]))
    c1m = dist(pairs, lambda rr: rr[0]["rec"]["beta"]); c2m = dist(pairs, lambda rr: rr[1]["rec"]["beta"])
    cindep = all(cj.get((a, b), P(0)) == c1m[a] * c2m[b] for a in c1m for b in c2m)
    freq = dist(pairs, lambda rr: Fr(sum(1 for r in rr if r["O"] == 0), 2))
    print(f"   {phi} {stock}: events independent={indep}; beta-records independent={cindep}; "
          f"port-0 frequency law {fmt(freq)}; one-attempt port-0 marginal {m1.get(0, P(0))}")
print("-- K8 audit under mu0 (p in (0,1))")
for k, v in AUD.items(): print("  ", k, v)
print("-- K8 general mu: (record independent of s at every supplied-field value, record sets disjoint across s)")
for k, v in GEN.items(): print("  ", k, v)
