"""RET-RING (#1794, #1147): controls, countercontrols and computations of PLAN.md section 5.

Exact integer arithmetic reduced mod q. Holder: both slots of one site; target: both slots of one
site; medium: every other coordinate, the holder's own initial state included. Rule on the ring or
on a ring long enough to act as the line before wrap: cur' = a cur(k+1) + b cur(k-1) + c cur(k) - prev.
Output is deterministic. Verdict lines are printed only when every control is green, and read the
kernel status from ../lean/RetRing.out. Run: python3 -I retring.py > retring.out
"""
import itertools, math, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
RC = os.path.join(HERE, "..", "..", "ret-cost-1794-20261207", "comp")
sys.path.insert(0, RC)
from lin import rank, history, blocks, cost_window  # RET-COST's helpers (replayed, not modified)

ctrl = {}
def emit(s): print(s); sys.stdout.flush()
def status(name, ok, text):
    ctrl[name] = ok
    emit(f"CONTROL {name} ({text}) {'GREEN' if ok else 'RED'}")

# ---------------------------------------------------------------- dynamics (integer forms)
def forms(N, T, a=1, b=1, c=0, q=None):
    """Y[t][j]: integer linear form (over the 2N initial coordinates, 2k prev, 2k+1 cur) of the
    cur slot at site 0 after t steps, t = -1..T. Ring of N sites. Reduced mod q when q is given."""
    st = [[1 if i == j else 0 for j in range(2 * N)] for i in range(2 * N)]
    Y = {-1: st[0][:], 0: st[1][:]}
    for t in range(1, T + 1):
        new = [None] * (2 * N)
        for k in range(N):
            l, r = st[2 * ((k - 1) % N) + 1], st[2 * ((k + 1) % N) + 1]
            new[2 * k] = st[2 * k + 1][:]
            v = [a * y + b * x + c * w - p for x, y, w, p in zip(l, r, st[2 * k + 1], st[2 * k])]
            new[2 * k + 1] = [e % q for e in v] if q else v
        st = new
        Y[t] = st[1][:]
    return Y

def det2(Y, t, tg):
    """Determinant of the target block A_t (rows: y_{t-1}, y_t; columns: target prev, cur)."""
    return Y[t - 1][tg[0]] * Y[t][tg[1]] - Y[t - 1][tg[1]] * Y[t][tg[0]]

def image_size(rows, q):
    """|image| of z -> (row . z) over Z/q, by closure of the column subgroup."""
    cols = {tuple(r[i] % q for r in rows) for i in range(len(rows[0]))}
    cols.discard(tuple(0 for _ in rows))
    seen = {tuple(0 for _ in rows)}; frontier = list(seen)
    while frontier:
        nxt = []
        for v in frontier:
            for cvec in cols:
                w = tuple((x + y) % q for x, y in zip(v, cvec))
                if w not in seen: seen.add(w); nxt.append(w)
        frontier = nxt
    return len(seen)

def rr1_formula(L, q, W):
    Ts = q * L // 2; R = set(range(W[0] - 1, W[-1] + 1))
    return min(L, len(R) - len(R & {Ts - 1, Ts}))

def retcost_formula(L, q, W):
    Ts = q * L // 2; n = len(W)
    return min(L, n - 1) if Ts in W else min(L, n + 1, max(abs(t - Ts) for t in W))

def ring_rows(L, q):
    h = L // 2; Y = forms(L, q * L + 1, q=q); tg = [2 * h, 2 * h + 1]
    med = [i for i in range(2 * L) if i not in tg]
    return Y, tg, med

# ---------------------------------------------------------------- C-REPLAY
ref = open(os.path.join(RC, "retcost.out")).read().splitlines()
tot = 0; mism = []; outside_ok = True
for q in [3, 5, 7]:
    for L in [4, 6, 8, 10, 12, 14]:
        if q == 7 and L > 12: continue
        H = history(L, q, q * L)
        hold = [0, 1]; j = L // 2; targ = [2 * j, 2 * j + 1]
        med = [cc for cc in range(2 * L) if cc not in targ]; Ts = q * L // 2
        inv = [rank(blocks(H, t, hold, targ, [])[0], q) == 2 for t in range(q * L)]
        rs = []; s = None
        for t, v in enumerate(inv + [False]):
            if v and s is None: s = t
            if not v and s is not None: rs.append((s, t - 1)); s = None
        outside_ok &= rs == [(L // 2 + 1, q * L - L // 2 - 1)]
        a0, b0 = rs[0]
        for s0 in range(a0, b0 + 1):
            rows = []
            for e0 in range(s0, b0 + 1):
                rows += blocks(H, e0, hold, targ, med)[1]
                n = e0 - s0 + 1; cst = rank(rows, q); W = range(s0, e0 + 1)
                pred = min(L, n - 1) if Ts in W else min(L, n + 1, max(abs(t - Ts) for t in W))
                tot += 1
                if cst != pred: mism.append((q, L, s0, n, cst, pred))
line_ring = (f"RC4 ring formula: {tot} windows (q in 3,5,7; L in 4..14, q = 7 to L = 12), mismatches "
             f"{len(mism)}; feasible run exactly [L/2+1, qL-L/2-1] per period: {outside_ok}")
okline = True; cnt = 0
for q in [3, 5]:
    for d in [1, 2, 3, -1, -2, -3]:
        L = 48; nT = L // 2 - abs(d) - 2
        H = history(L, q, nT)
        hold = [0, 1]; targ = [2 * (d % L), 2 * (d % L) + 1]
        med = [cc for cc in range(2 * L) if cc not in targ]
        for s0 in range(abs(d) + 1, nT):
            for e0 in range(s0, nT):
                cnt += 1
                okline &= cost_window(H, list(range(s0, e0 + 1)), hold, targ, med, q) == (e0 - s0 + 2)
        okline &= all(rank(blocks(H, t, hold, targ, med)[0], q) < 2 for t in range(0, abs(d) + 1))
line_line = (f"RC4 line (proxy ring L = 48 before wrap, q in 3,5, target distance 1..3 both sides): cost = "
             f"(|W|+1) log q on {cnt} windows from t = |d|+1, target block singular for t <= |d|: {okline}")
status("C-REPLAY", line_ring in ref and line_line in ref,
       "RET-COST comp/retcost.out ring and line lines regenerated byte for byte")

# ---------------------------------------------------------------- C-BRUTE
L, q = 4, 3; h = L // 2; Ts = q * h
def sim(x, T):
    out = []; y = list(x)
    for t in range(T + 1):
        out.append((y[0], y[1]))
        z = [0] * (2 * L)
        for k in range(L):
            z[2 * k] = y[2 * k + 1]
            z[2 * k + 1] = (y[2 * ((k + 1) % L) + 1] + y[2 * ((k - 1) % L) + 1] - y[2 * k]) % q
        y = z
    return out
tg = [2 * h, 2 * h + 1]; medc = [i for i in range(2 * L) if i not in tg]
traj = {}
for z in itertools.product(range(q), repeat=len(medc)):
    for a in itertools.product(range(q), repeat=2):
        x = [0] * (2 * L)
        for cc, v in zip(medc, z): x[cc] = v
        for cc, v in zip(tg, a): x[cc] = v
        traj[(z, a)] = sim(x, q * L)
okb = True; nb = 0
for s0 in range(h + 1, q * L - h):
    for e0 in range(s0, q * L - h):
        W = list(range(s0, e0 + 1)); groups = {}
        inj = True
        for z in itertools.product(range(q), repeat=len(medc)):
            key = tuple(traj[(z, a)][t] for t in W for a in itertools.product(range(q), repeat=2))
            groups[key] = groups.get(key, 0) + 1
            for t in W:
                inj &= len({traj[(z, a)][t] for a in itertools.product(range(q), repeat=2)}) == q * q
        alpha = max(groups.values())
        okb &= inj and alpha * q ** rr1_formula(L, q, W) == q ** len(medc)
        nb += 1
status("C-BRUTE", okb and nb == 28,
       f"L = 4, q = 3: alpha_W by grouping all {q ** len(medc)} media equals q^(6 - RR1) on {nb} windows")

# ---------------------------------------------------------------- RR1 computation, K-HT, CC-MUT
rr1_tot = rr1_bad = rc_bad = 0; run_ok = True; mut_bad = 0; mut_all_meet = True; ht_ok = True
rr1_sizes = {}
for q, Ls in [(3, [2, 4, 6, 8, 10, 12]), (5, [2, 4, 6, 8, 10]), (7, [2, 4, 6, 8])]:
    for L in Ls:
        Y, tg, med = ring_rows(L, q); h = L // 2; Ts = q * h
        feas = [t for t in range(q * L) if math.gcd(det2(Y, t, tg) % q, q) == 1]
        run_ok &= feas == list(range(h + 1, q * L - h))
        ht_ok &= rank([[Y[t][i] for i in med] for t in (Ts - 1, Ts)], q) == 0
        rr1_sizes[q] = L
        for s0 in range(h + 1, q * L - h):
            rows = [[Y[s0 - 1][i] for i in med]]
            for e0 in range(s0, q * L - h):
                rows.append([Y[e0][i] for i in med])
                W = list(range(s0, e0 + 1)); cst = rank(rows, q); f = rr1_formula(L, q, W)
                rr1_tot += 1; rr1_bad += cst != f
                if L >= 4: rc_bad += f != retcost_formula(L, q, W)
                R = set(range(s0 - 1, e0 + 1)); fm = min(L, len(R))
                if fm != cst:
                    mut_bad += 1; mut_all_meet &= bool(R & {Ts - 1, Ts})
status("K-HT", ht_ok, "RR1 at W = {T*}: the rows y_(T*-1), y_T* vanish on the medium, cost 0, q in 3,5,7, L <= 12")
status("CC-MUT", mut_bad > 0 and mut_all_meet,
       f"RR1 without the R(W) and {{T*-1, T*}} term fails on {mut_bad} windows, every one meeting T*-1 or T*")

# ---------------------------------------------------------------- CC-COMP: q = 9, L = 4
q, L = 9, 4; Y = forms(L, q * L + 1); h = L // 2; Ts = q * h; tg = [2 * h, 2 * h + 1]
med = [i for i in range(2 * L) if i not in tg]
feas9 = [t for t in range(q * L) if math.gcd(det2(Y, t, tg) % q, q) == 1]
is_interval = feas9 == list(range(feas9[0], feas9[-1] + 1))
fs = set(feas9); cc_n = cc_bad = 0; first_bad = None
for s0 in feas9:
    e0 = s0
    while e0 in fs and e0 - s0 <= 3:
        W = list(range(s0, e0 + 1)); rows = [[Y[t][i] for i in med] for t in range(s0 - 1, e0 + 1)]
        sz = image_size(rows, q); f = rr1_formula(L, q, W); cc_n += 1
        if sz != q ** f:
            cc_bad += 1
            if first_bad is None: first_bad = (s0, e0, round(math.log(sz, q), 3), f)
        e0 += 1
status("CC-COMP", (not is_interval) and cc_bad > 0,
       f"q = 9, L = 4: feasible set in a period {feas9} is not an interval; RR1 fails on {cc_bad} of "
       f"{cc_n} feasible windows of length <= 4, first W = [{first_bad[0]}, {first_bad[1]}]: "
       f"cost {first_bad[2]} log 9 against {first_bad[3]}")

# ---------------------------------------------------------------- line rules (proxy ring before wrap)
def line_case(q, a, b, c, d, Tmax):
    N = 2 * Tmax + 2 * abs(d) + 6
    Y = forms(N, Tmax + 1, a, b, c, q)
    p = d % N; tg = [2 * p, 2 * p + 1]; med = [i for i in range(2 * N) if i not in tg]
    feas = [t for t in range(0, Tmax + 1) if math.gcd(det2(Y, t, tg) % q, q) == 1]
    return Y, tg, med, feas

# CC-FRONT
front = []
for (aa, bb, d, lab) in [(1, 3, 1, "far"), (3, 1, -1, "far"), (3, 1, 1, "target"), (1, 3, -1, "target")]:
    Y, tg, med, feas = line_case(9, aa, bb, 0, d, 8)
    costs = []
    for s0 in feas:
        for e0 in range(s0, min(s0 + 2, 8) + 1):
            if all(t in feas for t in range(s0, e0 + 1)):
                rows = [[Y[t][i] for i in med] for t in range(s0 - 1, e0 + 1)]
                costs.append((s0, e0, image_size(rows, 9) == 9 ** (e0 - s0 + 2)))
    front.append((lab, aa, bb, d, feas, len(costs), all(x[2] for x in costs)))
okfront = all((lab == "far") == bool(fe) for lab, _, _, _, fe, _, _ in front) and \
    all(ok for lab, *_, ok in front if lab == "far")
desc = "; ".join(f"{lab} side 3 (a={aa}, b={bb}, d={d}): feasible t {fe}, windows {n}, cost (|W|+1) log 9 on all: {ok}"
                 for lab, aa, bb, d, fe, n, ok in front)
status("CC-FRONT", okfront, "Z/9, d = +-1: " + desc)

# CC-PARITY and RL3 (one-slot holder: cur slot of site 0; one-slot target)
def onecoef(q, a, b, c, d, slot, ring_n, T):
    N = ring_n if ring_n else 2 * T + 2 * abs(d) + 4
    Y = forms(N, T + 1, a, b, c, q)
    tgt = 2 * (d % N) + slot
    return [Y[t][tgt] % q != 0 for t in range(0, T + 1)]
par = {}
for c in [0, 1]:
    hits = tot1 = 0
    for q in [3, 5]:
        for a, b, d, slot, rn in itertools.product(range(1, q), range(1, q), [1, 2, 3, -1], [0, 1], [None, 12]):
            nz = onecoef(q, a, b, c, d, slot, rn, 14)
            tot1 += 1; hits += any(nz[t] and nz[t + 1] for t in range(len(nz) - 1))
    par[c] = (hits, tot1)
status("CC-PARITY", par[0][0] == 0 and par[1][0] > 0,
       f"one-slot holder and target, q in 3,5, unit a, b: two consecutive feasible times in "
       f"{par[0][0]} of {par[0][1]} cases with c = 0 and {par[1][0]} of {par[1][1]} with c = 1")

# RL1 computation (all a, b, c over GF(3), GF(5); Z/9 with c in 0,1,3)
rl1_win = rl1_bad = rl1_early = rl1_rules = rl1_feasrules = 0
for q, cs in [(3, range(3)), (5, range(5)), (9, [0, 1, 3])]:
    Tm = 8 if q < 9 else 7
    for aa, bb, c, d in itertools.product(range(q), range(q), cs, [1, 2, -1, -2]):
        Y, tg, med, feas = line_case(q, aa, bb, c, d, Tm)
        rl1_rules += 1; rl1_feasrules += bool(feas); rl1_early += any(t <= abs(d) for t in feas)
        fs = set(feas)
        for s0 in feas:
            e0 = s0
            while e0 in fs and e0 - s0 <= (3 if q < 9 else 2):
                rows = [[Y[t][i] for i in med] for t in range(s0 - 1, e0 + 1)]
                ok = (rank(rows, q) == e0 - s0 + 2) if q < 9 else (image_size(rows, q) == q ** (e0 - s0 + 2))
                rl1_win += 1; rl1_bad += not ok; e0 += 1

# RR2 computation
def ucount(n, L):
    return sum(1 for k in range(n + 1) if (n - 2 * k - L // 2) % L == 0) if n >= 0 else 0
rr2_ok = True; rr2_gap = []; rr2_even_none = True
for q in [3, 5, 7, 9, 15, 21, 25, 27, 4, 6]:
    for L in [2, 4, 6, 8]:
        Y = forms(L, 2 * q * L + 2); h = L // 2; tg = [2 * h, 2 * h + 1]
        fe = []
        for t in range(0, 2 * q * L + 1):
            rr2_ok &= Y[t][tg[1]] == ucount(t, L) and Y[t][tg[0]] == -ucount(t - 1, L) and ucount(t, L) % 2 == 0
            dt = det2(Y, t, tg)
            rr2_ok &= dt == ucount(t - 1, L) ** 2 - ucount(t, L) * ucount(t - 2, L)
            if math.gcd(dt % q, q) == 1: fe.append(t)
        f1 = [t for t in fe if t < q * L]
        rr2_ok &= [t - q * L for t in fe if q * L <= t < 2 * q * L] == f1
        prime = q > 1 and all(q % p for p in range(2, q))
        if q % 2 == 0: rr2_even_none &= f1 == []
        elif prime: rr2_ok &= f1 == list(range(h + 1, q * L - h))
        else: rr2_gap.append(f1 != list(range(f1[0], f1[-1] + 1)) if f1 else False)

green = all(ctrl.values())
emit("ALL CONTROLS " + ("GREEN" if green else "RED: " + ",".join(k for k, v in ctrl.items() if not v)))
if not green: sys.exit(0)

emit(f"COMPUTED RR1: {rr1_tot} windows of the feasible run ({', '.join(f'q = {k}: L <= {v}' for k, v in rr1_sizes.items())}), rank = min(L, |R(W)| - "
     f"|R(W) and {{T*-1, T*}}|) on all: {rr1_bad == 0}; RET-COST's form agrees (L >= 4): {rc_bad == 0}; "
     f"feasible set in a period exactly [L/2+1, qL-L/2-1]: {run_ok}")
emit(f"COMPUTED RR2: q in 3,5,7,9,15,21,25,27,4,6, L in 2..8, t < 2qL: A_t's entries are the counts u_t, -u_(t-1) "
     f"(even), det = u_(t-1)^2 - u_t u_(t-2), feasible set periodic in qL, = [L/2+1, qL-L/2-1] for prime q: "
     f"{rr2_ok}; empty for even q: {rr2_even_none}; gaps for every odd composite q tested: {all(rr2_gap)}")
emit(f"COMPUTED RL1: {rl1_rules} rules (all a, b, c over GF(3), GF(5); Z/9 with c in 0,1,3; d in 1,2,-1,-2), "
     f"{rl1_feasrules} with a feasible time; {rl1_win} feasible windows, cost (|W|+1) log|Q| on all: {rl1_bad == 0}; "
     f"rules with a feasible t <= |d|: {rl1_early}")

# ---------------------------------------------------------------- verdicts from the kernel status
outp = os.path.join(HERE, "..", "lean", "RetRing.out")
ax_ok = {}
if os.path.exists(outp):
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    klines = open(outp).read().splitlines()
    for ln in klines:
        if ln.startswith("'RetRing.") and "depends on axioms" in ln:
            nm = ln.split("'")[1].split(".", 1)[1]
            axs = set(x.strip() for x in ln.split("[", 1)[1].rstrip("]").split(",")) if "[" in ln else set()
            ax_ok[nm] = axs <= allowed
        elif ln.startswith("'RetRing.") and "does not depend on any axioms" in ln:
            ax_ok[ln.split("'")[1].split(".", 1)[1]] = True
    if not all(ln.startswith("'RetRing.") and ("depends on axioms" in ln or "does not depend on any axioms" in ln)
               for ln in klines):
        ax_ok = {k: False for k in ax_ok}  # a kernel log with any other line is refused
def K(*names): return all(ax_ok.get(n, False) for n in names)
emit(f"KERNEL: {sum(ax_ok.values())} theorems with axioms among propext, Classical.choice, Quot.sound; "
     f"other axioms: {sorted(n for n, v in ax_ok.items() if not v)}")
lab = lambda b: "proved (K)" if b else "open"
def V(tag, names, stmt, hyps, weak=None):
    ok = K(*names)
    st = stmt if ok else f"strongest proved weakening: {weak}"
    nm = ", ".join(names) if ok else ", ".join(names) + " (targets; " + ", ".join(n for n in names if not K(n)) + " not proved)"
    emit(f"{tag} {lab(ok)}: {st}; {'hypotheses' if ok else 'target hypotheses'} {hyps}; names {nm}.")
    return ok
rl1 = V("RL1", ["line_cost_le", "line_cost_ge", "line_feasible_ge"],
        "for F = a s + b s^-1 + c, holder k, target k + d (d != 0), every window on which every A_t is injective, "
        "c*(W) = (|W| + 1) log|Q|; feasibility forces W in [|d| + 1, oo)",
        "finite commutative ring Q, no unit hypothesis; <= for every medium; >= for every medium containing "
        "[k - M, k + M] less the target; injectivity of A_t forces |d| + 1 <= t for nontrivial Q")
rl2 = V("RL2", ["line_feasible_of_ge", "line_ge_of_feasible"],
        "for the selected rule A_t is bijective iff t >= |d| + 1",
        "any commutative ring Q (=>: Q nontrivial), d of either sign")
rl3 = V("RL3", ["one_slot_infeasible", "one_slot_line", "one_slot_ring"],
        "with c = 0 and one-coordinate holder and target, alpha_W = 0 (c* = oo) on every window containing two "
        "consecutive times", "commutative ring Q, nontrivial; a site group with a parity map onto ZMod 2 sending the step to 1 "
        "(the line; rings of even length)")
rr2g = V("RR2", ["feasible_of_units", "units_of_feasible", "counts_even", "ring_small"],
         "on the ring of length L = 2h, A_(t+2) is bijective iff u_(t+1), or u_t and u_(t+2), by parity, are units; "
         "u_n = 2 m_n with m_n a natural number; A_0, A_1 are not bijective",
         "any commutative ring Q (ring_small: Q nontrivial), h > 0")
rr2p = V("RR2", ["run_of_mem", "mem_of_run", "run_iff"],
         "A_T is bijective iff T mod qL lies in [L/2 + 1, qL - L/2 - 1]", "odd prime q, h > 0")
rr2i = V("RR2", ["run_interval_of_prime", "run_gap_of_composite"],
         "for odd q the feasible set in one period is an interval when q is prime, and is not an interval "
         "when q is composite", "odd q > 1, h > 0")
rr3 = V("RR3", ["sym_cap"],
        "for an additive update commuting with an action of a group G on the coordinates and a G-invariant "
        "additive holder reading, c*(W) <= (number of G-orbits meeting the medium) log|Q| on every feasible W",
        "finite additive group Q, finite coordinate set, any group G; no condition on q")
rr1 = V("RR1", ["ring_cost_le", "ring_cost_ge"],
        "c*(W) = min(L, |R(W)| - |R(W) and {T*-1, T*}|) log q on every window of the feasible run",
        "even L >= 2, odd prime q",
        weak="c*(W) <= min(L, |R(W)| - |R(W) and {T*-1, T*}|) log q for every even L >= 2, odd q, every window [m, M], "
             "m >= 1, on which every A_t is injective (ring_cost_le_gen), in particular every window of the feasible run "
             "for odd prime q (ring_cost_le); equality for L in {4, 6}, q in {3, 5}, every window of the run "
             "(ring_cost_4_3, ring_cost_4_5, ring_cost_6_3, ring_cost_6_5); c*({T*}) = 0 (control_K_HT); "
             "cost (|W| + 1) log q forces |W| + 1 <= L and R(W) disjoint from {T*-1, T*} (of_ring_full); "
             "the edge identity y_t - y_(t-2) = x1(t) + x1(-t) - x0(t-1) - x0(1-t) for t >= 3 (edge_identity); "
             "the formula equals RET-COST's form (formula_equiv)")
inst = K("ring_cost_le_gen", "ring_cost_4_3", "ring_cost_4_5", "ring_cost_6_3", "ring_cost_6_5", "ring_cost_le", "control_K_HT",
         "of_ring_full", "edge_identity", "formula_equiv")
emit(f"KERNEL WEAKENING RR1 {'proved (K)' if inst else 'open'}")
emit(f"Line: {'RUN' if rl1 and rl2 and rl3 else 'open'}; kernel for every finite commutative ring and every rule "
     f"a s + b s^-1 + c (RL1), the selected rule (RL2); computed rules over GF(3), GF(5), Z/9.")
Lmax = max(rr1_sizes.values())
emit(f"Ring: {'proved' if rr1 and rr2p else 'open'}; kernel for "
     f"{'every even L, odd prime q' if rr1 else 'the upper bound at every even L, odd q; equality at L in {4, 6}, q in {3, 5}'}; "
     f"computed L <= {Lmax}.")
