# BORN-PHYS (#1059): C-P6 and the controls K-mono, K-hand, K-pos and K-prior.
#
#   python3 cp6.py first   the plan's first check: C-P6 on C5 and K_{1,3} at q = 3, K-mono, K-hand (iii)
#   python3 cp6.py full    C-P6 on C4, C5, C6, K_{1,3}, K_{3,3} and the cube at q = 3, 5, every control,
#                          per-instance labels and the D4 label
#
# Native class tested (fixed before the run): the classical permutation rule and the Weil-covariant
# stabilizer rule, U the Weil operator of an M-invariant alternating form Omega, readouts the
# eigenprojections of the Weyl operators of the slice functionals, states the stabilizer states of the
# preparations' deterministic coordinate functionals. A deterministic pair of functionals needs a
# common eigenvector, so Omega must vanish on the coordinate functionals fixed by each single-site
# preparation (BORN-W6-SYMP T1's argument), and on the time-0 readouts. Fitted class: BORN-HM's NS
# models (states Fourier-rotated on the lines z + Z w, w in the intersection of the N_i^{01}),
# completed to all times by a clock register: H = C^V (x) C^P, U|z, j> = |M z, j + 1 mod P>, the
# readout of sector j classical for j in {0, 1} and Fourier-rotated otherwise.
import itertools
import sys
from fractions import Fraction as Fr
from physalg import (Dyn, GRAPHS, ring2, rank, nullspace, inter, image, apply, Cyc, Mat, labels)
from classify import (classify_unitary, classify_action, route_label, route_fine_graining, route_bb1,
                      route_dq, d4_label)


# ---------- instance data ----------

def instance(A, q):
    d = Dyn(A, q)
    n = d.n
    N = [d.pinned((0, 1), i) for i in range(n)]
    K = d.refine(N)
    Dl = [d.D(i) for i in range(n)]
    Nint = inter(N, q, 2 * n)
    rows = []
    for t in range(d.P):
        rows.append((t, rank(d.common(Dl, t), q, n), rank(d.common(N, t), q, n),
                     rank(d.common(K, t), q, n), rank(image(Nint, d.Ct(t), q, n), q, n)))
    return d, N, K, Nint, rows


def omega_spaces(d):
    """Dimensions of (a) the M-invariant alternating forms on V and (b) those also vanishing on
    the coordinate functionals fixed by each single-site preparation and on the time-0 readouts."""
    q, n = d.q, d.n
    m = 2 * n
    pairs = [(a, b) for a in range(m) for b in range(a + 1, m)]
    idx = {pr: k for k, pr in enumerate(pairs)}
    M = d.M

    def coef(c, dd):
        if c == dd:
            return None
        return (idx[(c, dd)], 1) if c < dd else (idx[(dd, c)], -1)

    inv = []
    for a, b in pairs:
        row = [0] * len(pairs)
        for c in range(m):
            for dd in range(m):
                k = coef(c, dd)
                if k:
                    row[k[0]] = (row[k[0]] + k[1] * M[c][a] * M[dd][b]) % q
        row[idx[(a, b)]] = (row[idx[(a, b)]] - 1) % q
        inv.append(row)
    site = lambda a: a % n
    extra = []
    for (a, b) in pairs:
        off = any(site(a) != i and site(b) != i for i in range(n))
        both_c = a >= n and b >= n
        if off or both_c:
            row = [0] * len(pairs)
            row[idx[(a, b)]] = 1
            extra.append(row)
    d_inv = len(nullspace(inv, q, len(pairs)))
    adm = nullspace(inv + extra, q, len(pairs))
    return d_inv, adm, pairs


def member(v, B, q, m):
    return rank(B + [v], q, m) == rank(B, q, m)


# ---------- the fitted NS clock model ----------

def ns_model(d, w, t):
    """Checks for the NS clock model with direction w and a rotated readout at t. Returns a dict."""
    q, n = d.q, d.n
    F = Cyc(q)
    out = {}
    out['w'] = w
    out['w_in_all_N01'] = all(member(w, d.pinned((0, 1), i), q, 2 * n) for i in range(n))
    out['Cs_w'] = {s: apply(d.Ct(s), w, q) for s in (0, 1, t)}
    out['Cs_w_in_Im'] = {s: all(member(apply(d.Ct(s), w, q), d.img(s, i), q, n) for i in range(n))
                         for s in (0, 1)}
    # the DFT on a line is unitary up to the factor q: sum_m zeta^{(j - j') m} = q [j = j']
    gram = all(sum_z(F, [(j - jp) * mm for mm in range(q)]) == (F.const(q) if j == jp else F.zero)
               for j in range(q) for jp in range(q))
    out['line_gram_qI'] = gram
    # on the line {m w}: v_j = sum_m zeta^{j m} |m w>; Q_t(y) restricted to the line is
    # (1/q) sum_{j: C_t(j w) = y} v_j v_j^dagger; Q_s classical. Vectors as lists over m.
    Ct_w = apply(d.Ct(t), w, q)
    lab_t = [tuple(j * c % q for c in Ct_w) for j in range(q)]

    def Qt(y, vec):
        res = [F.zero] * q
        for j in range(q):
            if lab_t[j] != y:
                continue
            ip = F.zero                                     # <v_j, vec>
            for mm in range(q):
                ip = F.add(ip, F.mul(F.conj(F.z(j * mm)), vec[mm]))
            for mm in range(q):
                res[mm] = F.add(res[mm], F.scal(Fr(1, q), F.mul(F.z(j * mm), ip)))
        return res

    wit = None
    for s in (0, 1):
        Cs_w = apply(d.Ct(s), w, q)
        lab_s = [tuple(mm * c % q for c in Cs_w) for mm in range(q)]

        def Qs(y, vec):
            return [vec[mm] if lab_s[mm] == y else F.zero for mm in range(q)]
        e0 = [F.one] + [F.zero] * (q - 1)
        zero = tuple([0] * n)
        a = Qs(zero, Qt(zero, e0))
        b = Qt(zero, Qs(zero, e0))
        if a != b:
            wit = s
            break
    out['commutator_witness_time'] = wit
    dg = Qt(tuple([0] * n), [F.one] + [F.zero] * (q - 1))[0]
    out['diag_entry'] = dg[0] if F.isrational(dg) else None
    return out


def sum_z(F, exps):
    s = F.zero
    for e in exps:
        s = F.add(s, F.z(e))
    return s


def enum_classical(d, w):
    """Exact enumeration at the classical times 0 and 1: for every single-site preparation, the
    readout law of the rotated state (the counting law of the fibre smeared along w) equals the
    counting law. Returns the number of failing fibres."""
    q, n = d.q, d.n
    bad = 0
    for s in (0, 1):
        C = d.Ct(s)
        for i in range(n):
            for rest in itertools.product(range(q), repeat=2 * (n - 1)):
                cnt, smear = {}, {}
                for a, b in itertools.product(range(q), repeat=2):
                    x = [0] * (2 * n)
                    it = iter(rest)
                    for k in range(n):
                        if k == i:
                            x[k], x[n + k] = a, b
                        else:
                            x[k], x[n + k] = next(it), next(it)
                    y = tuple(apply(C, x, q))
                    cnt[y] = cnt.get(y, 0) + q
                    for mm in range(q):
                        y2 = tuple(apply(C, [(x[k] + mm * w[k]) % q for k in range(2 * n)], q))
                        smear[y2] = smear.get(y2, 0) + 1
                if cnt != smear:
                    bad += 1
    return bad


# ---------- controls ----------

def k_mono():
    """Small explicit models on the one-site dynamics M(p, c) = (c, -p) over Z/3 (V = 9 points,
    period 4) and record actions on three records."""
    q = 3
    F = Cyc(q)
    Mx = Mat(F)
    d = Dyn([[0]], q)
    pts = labels(2, q)
    ix = {x: k for k, x in enumerate(pts)}
    N = len(pts)
    Pi = Mx.zeros(N, N)
    for x in pts:
        Pi[ix[tuple(apply(d.M, list(x), q))]][ix[x]] = F.one
    Piinv = Mx.dag(Pi)
    P = {y: Mx.diagproj(N, [ix[x] for x in pts if x[1] == y]) for y in range(q)}
    times = list(range(d.P))
    res = {}
    res['permutation model'] = classify_unitary(Mx, Pi, Piinv, P, times)
    Fo = Mx.zeros(N, N)                                     # DFT over c on each line {p fixed}
    for x in pts:
        for xp in pts:
            if x[0] == xp[0]:
                Fo[ix[x]][ix[xp]] = F.z(x[1] * xp[1])
    U = Mx.mul(Pi, Fo)
    Uinv = Mx.scal(F.const(Fr(1, 3)), Mx.mul(Mx.dag(Fo), Piinv))
    assert Mx.mul(U, Uinv) == Mx.ident(N)
    res['Fourier-block model'] = classify_unitary(Mx, U, Uinv, P, times)
    h = Fr(1, 2)
    res['column-stochastic record action'] = (classify_action([[h, h, 0], [h, h, 0], [0, 0, 1]]), '')
    res['permutation record action'] = (classify_action([[0, 1, 0], [0, 0, 1], [1, 0, 0]]), '')
    want = {'permutation model': 'monomial', 'Fourier-block model': 'nonmonomial',
            'column-stochastic record action': 'nonmonomial-stochastic',
            'permutation record action': 'monomial'}
    green = all(res[k][0] == v for k, v in want.items())
    return res, green


def k_hand_iii():
    fg = route_label(route_fine_graining)
    bb = route_label(route_bb1)
    detail = {'fine-graining embedding': {r: sorted(route_fine_graining(r, 2)) for r in (1, 2, 3, 4)},
              'B-b1 under (ii)': {r: sorted(route_bb1(2, r)) for r in (1, 2, 3, 4)},
              'B-b1 under (i)': {r: sorted(route_bb1(r, 2)) for r in (1, 2, 3, 4)}}
    return fg, bb, detail, (fg == 'represents' and bb == 'kinematic-2')


def weyl32():
    """K-pos: the (3,2) Weil model, Omega = p0 ^ c1 + p1 ^ c0 on C^9 (basis |c0, c1>); W(p_k) shifts
    the register 1 - k, W(c_k) is the phase on register k."""
    q = 3
    F = Cyc(q)
    Mx = Mat(F)
    d = Dyn(ring2(), q)
    n = 2
    basis = labels(2, q)
    bi = {c: k for k, c in enumerate(basis)}
    h = pow(2, q - 2, q)

    def W(f):
        a = [0, 0]
        a[1], a[0] = f[0] % q, f[1] % q
        g = [f[2] % q, f[3] % q]
        A = Mx.zeros(9, 9)
        ph0 = h * (a[0] * g[0] + a[1] * g[1])
        for c in basis:
            c2 = ((c[0] + a[0]) % q, (c[1] + a[1]) % q)
            A[bi[c2]][bi[c]] = F.z(ph0 + g[0] * c[0] + g[1] * c[1])
        return A
    funcs = labels(4, q)
    rowM = lambda f: tuple(sum(f[i] * d.M[i][j] for i in range(4)) % q for j in range(4))
    T = None
    for e in range(9):
        E = Mx.zeros(9, 9)
        E[e][e] = F.one
        acc = Mx.zeros(9, 9)
        for f in funcs:
            acc = Mx.add(acc, Mx.mul(Mx.mul(W(f), E), Mx.dag(W(rowM(f)))))
        if not Mx.iszero(acc):
            T = acc
            break
    TT = Mx.mul(T, Mx.dag(T))
    lam = TT[0][0]
    unitary = F.isrational(lam) and TT == Mx.scal(lam, Mx.ident(9))
    Tinv = Mx.scal(F.const(1 / lam[0]), Mx.dag(T))
    inter_ok = all(Mx.mul(W(f), T) == Mx.mul(T, W(rowM(f))) for f in funcs)
    P = {y: Mx.diagproj(9, [bi[y]]) for y in basis}
    # Omega admissible: the form lies in the admissible space computed for ring2
    _, adm, pairs = omega_spaces(d)
    om = {(0, 3): 1, (1, 2): 1}                          # p0 ^ c1 + p1 ^ c0 (coordinates p0 p1 c0 c1)
    vec = [om.get(pr, 0) for pr in pairs]
    om_adm = member(vec, adm, q, len(pairs))
    # DQ (i): states from the stabilizer rule, every preparation free at a nonempty site set
    from classify import readouts
    Q = readouts(Mx, T, Tinv, P, list(range(d.P)))
    pts = labels(4, q)
    nprep, bad = 0, 0
    coord = lambda k, s: s if k == 'p' else n + s
    for r in (1, 2):
        for R in itertools.combinations(range(n), r):
            fixed = [s for s in range(n) if s not in R]
            for vals in itertools.product(range(q), repeat=2 * len(fixed)):
                nprep += 1
                rho = Mx.ident(9)
                for k, s in enumerate(fixed):
                    for kind, val in (('p', vals[2 * k]), ('c', vals[2 * k + 1])):
                        f = [0] * 4
                        f[coord(kind, s)] = 1
                        proj = Mx.zeros(9, 9)
                        for u in range(q):
                            fu = [u * x % q for x in f]
                            proj = Mx.add(proj, Mx.scal(F.z(-u * val), W(fu)))
                        rho = Mx.mul(rho, Mx.scal(F.const(Fr(1, q)), proj))
                tr = F.zero
                for i in range(9):
                    tr = F.add(tr, rho[i][i])
                fib = [x for x in pts if all((x[s], x[n + s]) == (vals[2 * k], vals[2 * k + 1])
                                             for k, s in enumerate(fixed))]
                for t in range(d.P):
                    cnt = {}
                    for x in fib:
                        y = tuple(apply(d.Ct(t), list(x), q))
                        cnt[y] = cnt.get(y, 0) + 1
                    for y in basis:
                        B = Mx.mul(rho, Q[t][y])
                        b = F.zero
                        for i in range(9):
                            b = F.add(b, B[i][i])
                        want = F.const(Fr(cnt.get(y, 0), len(fib)))
                        if F.mul(want, tr) != b:
                            bad += 1
    rec = classify_unitary(Mx, T, Tinv, P, list(range(d.P)))
    return {'P': d.P, 'unitary_up_to_scalar': unitary, 'intertwining_81': inter_ok,
            'omega_admissible': om_adm, 'dq_preparations': nprep, 'dq_failures': bad,
            'record': rec, 'origin': 'native', 'khand': route_label(route_dq(q))}


# ---------- C-P6 ----------

def cp6(name, q, pr):
    A = GRAPHS[name]
    d, N, K, Nint, rows = instance(A, q)
    n = d.n
    pr('## %s, q=%d: n=%d sites, period P=%d' % (name, q, n, d.P))
    times = [r[0] for r in rows if r[3]]
    pr('  t with ell^K_t != 0: %s' % times)
    pr('  per time (t, dim ell_t, dim ell^01_t, dim ell^K_t, dim C_t(cap_i N_i^01)) at those t: %s'
       % [r for r in rows if r[3]])
    pr('  dim cap_i N_i^01 = %d' % len(Nint))
    d_inv, adm, _ = omega_spaces(d)
    pr('  native Weil class: dim of M-invariant alternating forms = %d; admissible (vanishing on each'
       ' single-site preparation\'s fixed coordinates and on the time-0 readouts) = %d' % (d_inv, len(adm)))
    models = []
    if len(adm) == 0:
        pr('    -> Omega = 0: every Weyl operator commutes, every readout is diagonal on K; record:'
           ' monomial (L4); record action a permutation of V (non-negative)')
        models.append({'origin': 'native', 'record': 'monomial', 'khand': 'kinematic-2', 'inst': name})
    else:
        pr('    -> admissible Omega != 0: native class not decided here')
        models.append({'origin': 'native', 'record': 'undecided', 'khand': None, 'inst': name})
    pr('  native classical permutation rule: record monomial (M invertible: x -> M x permutes V)')
    open_times, fitted_times = [], []
    for (t, dl, d01, dK, dns) in rows:
        if not dK:
            continue
        if t in (0, 1):
            pr('    t=%d: in the window T = {0, 1}; diagonal by the decomposition hypothesis' % t)
            continue
        if not dns:
            open_times.append(t)
            pr('    t=%d: C_t(cap_i N_i^01) = 0; NS does not apply; open' % t)
            continue
        w = next(v for v in Nint if any(apply(d.Ct(t), v, q)))
        m = ns_model(d, w, t)
        ok = (m['w_in_all_N01'] and all(m['Cs_w_in_Im'].values()) and m['line_gram_qI']
              and m['commutator_witness_time'] is not None)
        if q == 3 and n <= 4:
            m['enum_failures'] = enum_classical(d, w)
            ok = ok and m['enum_failures'] == 0
        rec = 'nonmonomial' if m['commutator_witness_time'] is not None else 'undecided'
        pr('    t=%d: fitted NS clock model, w=%s; w in every N_i^01: %s; C_s w in Im_i^(s) for s=0,1:'
           ' %s; line Gram q I: %s; [Q_%s, Q_%d] != 0 on |0, sector 0>: %s; <0|Q_%d(C_%d 0)|0> = %s;%s'
           ' record: %s, no record basis (not non-negative); DQ (i)+HM exact: %s'
           % (t, w, m['w_in_all_N01'], m['Cs_w_in_Im'], m['line_gram_qI'],
              m['commutator_witness_time'], t, m['commutator_witness_time'] is not None, t, t,
              m['diag_entry'], (' enumeration of single-site fibres at s=0,1 fails on %d;'
                                % m['enum_failures']) if 'enum_failures' in m else '', rec, ok))
        if ok:
            fitted_times.append(t)
            models.append({'origin': 'fitted', 'record': rec, 'khand': route_label(route_dq(q)),
                           'inst': name})
        else:
            open_times.append(t)
    if not times:
        lab = 'monomial-forced'
    elif fitted_times:
        lab = 'nonmonomial-fitted'
    else:
        lab = 'open'
    pr('  instance label: %s; fitted times %s; open times %s' % (lab, fitted_times, open_times))
    pr()
    return lab, models


def k_prior(pr):
    q = 3
    d = Dyn(GRAPHS['K1,3'], q)
    w = [1, 0, 0, 0, 0, 0, 0, 0]                          # (e_centre, 0)
    m = ns_model(d, w, 5)
    m['enum_failures'] = enum_classical(d, w)
    nonmono = m['commutator_witness_time'] is not None
    green = nonmono and m['w_in_all_N01'] and m['enum_failures'] == 0 and m['diag_entry'] == Fr(1, 3)
    pr('# K-prior: BORN-HM K_{1,3} model (q=3, t=5, w=(e_centre,0)): w in every N_i^01: %s; '
       'enumeration failures at s=0,1: %d; <0|Q_5(C_5 0)|0> = %s; record: %s; origin: fitted '
       '(w taken from the pinned modules); green: %s'
       % (m['w_in_all_N01'], m['enum_failures'], m['diag_entry'],
          'nonmonomial' if nonmono else 'monomial', green))
    return green


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else 'first'
    pr = print
    pr('# BORN-PHYS C-P6 and controls (%s). Exact arithmetic over Z/q and Q(zeta_q).' % mode)
    pr()
    res, g_mono = k_mono()
    pr('# K-mono')
    for k, v in res.items():
        pr('  %s: %s %s' % (k, v[0], ('(' + v[1] + ')') if v[1] else ''))
    pr('  K-mono green: %s' % g_mono)
    fg, bb, det, g_hand = k_hand_iii()
    pr('# K-hand (iii)')
    for k, v in det.items():
        pr('  %s, p consistent per r: %s' % (k, v))
    pr('  fine-graining embedding: %s; B-b1: %s; K-hand (iii) green: %s' % (fg, bb, g_hand))
    pr()
    inst = [('C5', 3), ('K1,3', 3)] if mode == 'first' else \
        [(g, q) for q in (3, 5) for g in ('C4', 'C5', 'C6', 'K1,3', 'K3,3', 'cube')]
    labs, models = [], []
    for g, q in inst:
        lab, ms = cp6(g, q, pr)
        labs.append(lab)
        models += ms
    controls = g_mono and g_hand
    if mode == 'full':
        kp = weyl32()
        g_pos = (kp['unitary_up_to_scalar'] and kp['intertwining_81'] and kp['omega_admissible']
                 and kp['dq_failures'] == 0 and kp['record'][0] == 'nonmonomial'
                 and kp['origin'] == 'native' and kp['khand'] == 'kinematic-2')
        pr('# K-pos: (3,2) Weil model: period %d; T T^dagger = lambda I: %s; W(f) T = T W(f M) for 81 f:'
           ' %s; Omega admissible: %s; DQ (i) over %d preparations x %d times x 9 outcomes, failures: %d;'
           ' record: %s (%s); origin: %s; K-hand: %s; green: %s'
           % (kp['P'], kp['unitary_up_to_scalar'], kp['intertwining_81'], kp['omega_admissible'],
              kp['dq_preparations'], kp['P'], kp['dq_failures'], kp['record'][0], kp['record'][1],
              kp['origin'], kp['khand'], g_pos))
        g_prior = k_prior(pr)
        controls = controls and g_pos and g_prior
        pr()
    pr('# controls green: %s' % controls)
    if controls:
        pr('# instance labels: %s' % dict(zip(['%s q=%d' % gq for gq in inst], labs)))
        if mode == 'full':
            pr('# D4: %s' % d4_label(models, labs))
    else:
        pr('# a control failed: no verdict')


if __name__ == '__main__':
    main()
