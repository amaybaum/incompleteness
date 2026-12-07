"""BORN-NAT (#1059), resumed run under PLAN.md as amended by amendments/AMEND-1.md.

Usage:
  python3 run.py controls            the controls, in the amended order; prints 'controls green'
  python3 run.py grid OUT.jsonl      the A6 grid (only after green controls); per-instance records
  python3 run.py summary OUT.jsonl   labels, K-G, K-exhaust, K-exact, K-reach records and the verdict

K-generic seed (AMEND-1 A2.5 requires a fixed seed; the amendment names none): 1059, fixed before
any draw. Each fragment's draws use random.Random('1059:<fragment name>').
"""

import json
import os
import signal
import sys
import time
from fractions import Fraction as Fr
from itertools import product

import natcore as NC
import frag as FG
import rules as RU
import check2 as CK
from natalg import lp_feasible

SEED = 1059
LIMIT = 60
COUNT_STOP = 20000
HERE = os.path.dirname(os.path.abspath(__file__))
PHYS = os.path.join(HERE, '..', '..', 'born-phys-1059-20261207', 'comp')


class Timeout(Exception):
    pass


def _alarm(signum, frame):
    raise Timeout()


def fstr(x):
    return str(x)


def jsonable(o):
    if isinstance(o, Fr):
        return str(o)
    if isinstance(o, dict):
        return {(k if isinstance(k, str) else str(k)): jsonable(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [jsonable(v) for v in o]
    return o


# ---------------------------------------------------------------- Sym2 fragments (controls)

def sym2_ray(a):
    return [a[0] * a[0], a[0] * a[1], a[1] * a[1]]


def sym2_effect(E):
    """S -> tr(E S) in the coordinates (s11, s12, s22)."""
    return [E[0][0], 2 * E[0][1], E[1][1]]


def proj_effect(w):
    return sym2_effect([[w[0] * w[0], w[0] * w[1]], [w[0] * w[1], w[1] * w[1]]])


def sym2_map(B):
    """S -> B S B^T in the coordinates (s11, s12, s22), as a matrix acting on columns."""
    cols = []
    for S in ([[1, 0], [0, 0]], [[0, 1], [1, 0]], [[0, 0], [0, 1]]):
        BS = [[sum(B[i][k] * S[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
        BSB = [[sum(BS[i][k] * B[j][k] for k in range(2)) for j in range(2)] for i in range(2)]
        cols.append([BSB[0][0], BSB[0][1], BSB[1][1]])
    # the basis vector for s12 = 1 is the matrix with off-diagonal 1 (coordinates (0, 1, 0))
    return [[Fr(cols[j][i]) for j in range(3)] for i in range(3)]


def change_coords(frag, T):
    """Present a fragment in new coordinates y = T s."""
    Ti = FG.inverse(T)
    rays = [FG.matvec(T, r) for r in frag['rays']]
    A = FG.matmul(FG.matmul(T, frag['A']), Ti)
    unit = FG.covec_compose(frag['unit'], Ti)
    meas = [[FG.covec_compose(e, Ti) for e in m] for m in frag['meas']]
    return FG.make_fragment(rays, A, unit, meas)


F = Fr
U_ = (F(3, 5), F(4, 5))
V_ = (F(5, 13), F(12, 13))
REBIT_AMPS = [(F(1), F(0)), (F(0), F(1)), U_, (-U_[1], U_[0]), V_, (-V_[1], V_[0])]
ROT = [[F(0), F(-1)], [F(1), F(0)]]
SWAP = [[F(0), F(1)], [F(1), F(0)]]
SCRAMBLE = [[F(1), F(1), F(0)], [F(0), F(1), F(1)], [F(1), F(0), F(1)]]


def rebit():
    rays = [sym2_ray(a) for a in REBIT_AMPS]
    meas = [[proj_effect(REBIT_AMPS[2 * k]), proj_effect(REBIT_AMPS[2 * k + 1])] for k in range(3)]
    return FG.make_fragment(rays, sym2_map(ROT), [F(1), F(0), F(1)], meas)


def rebit_closed(frag, phi):
    """Closed-form p = 2 certificate (A2.2): amplitudes, B, (beta_j, b_j), the isomorphism phi."""
    pairs = {}
    for a in REBIT_AMPS:
        pairs[tuple(FG.covec_compose(proj_effect(a), phi))] = [(F(1), list(a))]
    pairs[tuple(FG.covec_compose([F(1), F(0), F(1)], phi))] = [(F(1), [F(1), F(0)]),
                                                                          (F(1), [F(0), F(1)])]
    return {'amps': [list(a) for a in REBIT_AMPS], 'B': ROT, 'phi': phi,
            'eff': [pairs[tuple(e)] for e in frag['effects']]}


SQ2 = (F(1, 2), F(1, 2), F(1, 2))         # (1,1)/sqrt2 (1,1)/sqrt2 ^T in (s11, s12, s22)
K5_RAYS = [sym2_ray((F(1), F(0))), sym2_ray((F(0), F(1))), sym2_ray((F(3, 5), F(4, 5))),
           sym2_ray((F(4, 5), F(3, 5))), list(SQ2)]


def k5_int():
    meas = [[sym2_effect([[F(2, 3), 0], [0, F(1, 3)]]), sym2_effect([[F(1, 3), 0], [0, F(2, 3)]])]]
    return FG.make_fragment(K5_RAYS, sym2_map(SWAP), [F(1), F(0), F(1)], meas)


def k5():
    meas = [[[F(1, 2), F(1), F(1, 2)], [F(1, 2), F(-1), F(1, 2)]]]
    return FG.make_fragment(K5_RAYS, sym2_map(SWAP), [F(1), F(0), F(1)], meas)


def k5_single(effect):
    fr = FG.make_fragment(K5_RAYS, sym2_map(SWAP), [F(1), F(0), F(1)], [])
    fr['effects'] = [effect]
    return fr


CAL_AMPS = [(F(1), F(0)), (F(0), F(1)), (F(3, 5), F(4, 5)), (F(4, 5), F(3, 5)),
            (F(5, 13), F(12, 13)), (F(12, 13), F(5, 13))]


def calibration(r):
    """K-hand (iv): states sym a^(x)r, effects |<b, .>|^r, map induced by the swap; the unit used
    for normalization is the sum of the six effects (itself a nonnegative sum of them)."""
    rays = [FG.sym_coords(a, r) for a in CAL_AMPS]
    effs = [FG.power_functional(b, r) for b in CAL_AMPS]
    A = [[F(int(j == r - i)) for j in range(r + 1)] for i in range(r + 1)]
    unit = [sum(e[k] for e in effs) for k in range(r + 1)]
    fr = FG.make_fragment(rays, A, unit, [effs])
    pairs = {tuple(map(F, e)): [(F(1), list(b))] for e, b in zip(effs, CAL_AMPS)}
    pairs[tuple(map(F, unit))] = [(F(1), list(b)) for b in CAL_AMPS]
    cert = {'amps': [list(a) for a in CAL_AMPS], 'B': SWAP, 'phi': FG.ident(r + 1),
            'eff': [pairs[tuple(e)] for e in fr['effects']]}
    return fr, cert


# ---------------------------------------------------------------- instance helpers

def four_cycle():
    f = [(x + 1) % 4 for x in range(4)]
    r = list(range(4))
    preps = [[1 if y in (x, (x + 1) % 4) else 0 for y in range(4)] for x in range(4)]
    return f, r, preps


def classify_full(f, r, preps, base=None, name=''):
    """Classification, exponent analysis and independent check of one instance."""
    inst = NC.Inst(f, r, preps, base)
    res = NC.classify(inst, cert=True, seed=SEED)
    exp = None
    if res['label'] == 'mixing':
        dec = FG.decide(res['fragment'])
        exp = dec
        res['exponent'] = {k[0] + str(k[1]): jsonable([v[0], v[1]]) for k, v in dec.items()}
    rj = jsonable({k: v for k, v in res.items() if k != 'fragment'})
    rj['effects'] = None if res.get('effects', 0) is None else rj.get('effects')
    return res, rj, exp


def checked(f, r, preps, rj):
    try:
        CK.check(f, r, preps, rj)
        return True, ''
    except AssertionError as e:
        return False, repr(e)


def fmt_dec(dec):
    out = []
    for (Fd, p) in FG.FP:
        st, why = dec[(Fd, p)]
        if st == 'no':
            w = why['rule'] + ((' step ' + why['step']) if why['rule'] == 'routine' else '')
        elif st == 'yes':
            w = 'closed-form' if 'closed-form' in why else 'routine'
        else:
            w = ''
        out.append('%s p=%d: %s%s' % (Fd, p, st, (' (' + w + ')') if w else ''))
    return '; '.join(out)


def verify_yes_independent(frag, dec):
    """Re-verify every routine 'yes' certificate with the independent checker."""
    for k, (st, why) in dec.items():
        if st == 'yes' and 'routine' in why:
            c = why['routine']
            CK.verify_routine_yes(c['q'], c['lam'], c['f'], frag['rays'], frag['A'], frag['effects'])
    return True


def closed_independent(frag, p, cert):
    return CK.check_closed_form(frag['rays'], frag['A'], frag['effects'], p, cert)


# ---------------------------------------------------------------- controls

def controls():
    lines = []
    green = {}
    signal.signal(signal.SIGALRM, _alarm)

    def say(s):
        lines.append(s)
        print(s, flush=True)

    # --- K-reach ---
    f, r, preps = four_cycle()
    res, rj, dec = classify_full(f, r, preps, name='square')
    ok_chk, why = checked(f, r, preps, rj)
    sq_frag = res['fragment']
    sets = FG.exp_sets(dec)
    hd = FG.head(dec, {})
    say('K-reach square (fitted 4-cycle; A2.1 negative control): dimQ=%d rank_mod=%s dimM=%d rays=%d '
        'label=%s embed=%s (%s) check=%s' % (res['dimQ'], res['rank_mod'], res['dimM'], res['n_rays'],
                                              res['label'], res['embed'], res['embed_by'], ok_chk))
    say('  ' + fmt_dec(dec))
    say('  exponent sets R=%s C=%s head=%s' % (sets['R'], sets['C'], hd))
    g = (res['label'] == 'mixing' and res['embed'] == 'simplex-embeddable' and sets == {'R': [], 'C': []}
         and hd == 'non-Born rule' and ok_chk and all(x == res['dimQ'] for x in res['rank_mod']))
    say('  expected: mixing, simplex-embeddable, sets {} over R and C, head non-Born rule -> %s'
        % ('green' if g else 'FAILED'))
    green['K-reach square'] = g
    n = 4
    f, r = RU.r3([0, 1, 2, 3], 'C4')
    N = 2 ** n
    preps = []
    for ph in (0, 1):
        for c in range(N):
            v = [0] * (2 * N)
            v[ph * N + c] = 1
            preps.append(v)
    res, rj, _ = classify_full(f, r, preps)
    ok_chk, _ = checked(f, r, preps, rj)
    g = res['label'] == 'monomial' and ok_chk and all(x == res['dimQ'] for x in res['rank_mod'])
    say('K-reach native monomial (R3, C4, beta=id, cylinders on all sites, both phases): dimQ=%d '
        'label=%s G1cond=%s check=%s -> %s' % (res['dimQ'], res['label'], res['G1cond'], ok_chk,
                                              'green' if g else 'FAILED'))
    green['K-reach native monomial'] = g

    # --- K-red ---
    sys.path.insert(0, PHYS)
    from physalg import GRAPHS
    for gname in ('C4', 'K1,3'):
        A = GRAPHS[gname]
        q = 3
        n = len(A)
        Nn = q ** n
        f, r = [], []
        for x in range(Nn * Nn):
            pv, cv = x % Nn, x // Nn
            p = [(pv // q ** i) % q for i in range(n)]
            c = [(cv // q ** i) % q for i in range(n)]
            new = [(sum(A[i][j] * c[j] for j in range(n)) - p[i]) % q for i in range(n)]
            f.append(sum(c[i] * q ** i for i in range(n)) + Nn * sum(new[i] * q ** i for i in range(n)))
            r.append(c[0])
        base = NC.Base(f, r)
        points = [{x: 1} for x in range(Nn * Nn)]
        res, rj, _ = classify_full(f, r, points, base)
        ok_chk, _ = checked(f, r, points, rj)
        g = res['label'] == 'monomial' and ok_chk
        say('K-red N1 (%s, q=3, site-0 readout, all point laws): dimQ=%d label=%s G1cond=%s check=%s -> %s'
            % (gname, res['dimQ'], res['label'], res['G1cond'], ok_chk, 'green' if g else 'FAILED'))
        green['K-red N1 ' + gname] = g
        for i in range(n):
            # single-site fixed-rest preparations free at i: uniform on the fibre of the other sites
            fib = {}
            for x in range(Nn * Nn):
                pv, cv = x % Nn, x // Nn
                key = tuple(((pv // q ** k) % q, (cv // q ** k) % q) for k in range(n) if k != i)
                fib.setdefault(key, {})[x] = 1
            laws = [fib[k] for k in sorted(fib)]
            orbit = set()
            for law in laws:
                for x in law:
                    y = x
                    while y not in orbit:
                        orbit.add(y)
                        y = f[y]
            pts = [{x: 1} for x in sorted(orbit)]
            res, rj, _ = classify_full(f, r, pts, base)
            ok_chk, _ = checked(f, r, pts, rj)
            g = res['label'] == 'monomial' and ok_chk
            say('K-red N2 (%s, free site %d): V = point laws on the orbit of the supports (%d points): '
                'label=%s check=%s -> %s' % (gname, i, len(orbit), res['label'], ok_chk,
                                              'green' if g else 'FAILED'))
            green['K-red N2 %s %d' % (gname, i)] = g
            res2, rj2, dec2 = classify_full(f, r, laws, base)
            ok2, _ = checked(f, r, laws, rj2)
            say('  instance (reported, not a control): V = span of the %d fixed-rest laws: dimQ=%d '
                'label=%s G1cond=%s check=%s' % (len(laws), res2['dimQ'], res2['label'], res2['G1cond'], ok2))

    # --- K-hand (i), (ii), (iii) ---
    from classify import route_label, route_fine_graining, route_bb1, route_dq
    fg = route_label(route_fine_graining)
    bb = route_label(route_bb1)
    wl = route_label(route_dq(3))
    say('K-hand (i)/(ii) routes: fine-graining embedding=%s B-b1=%s (3,2) Weil model=%s' % (fg, bb, wl))
    g = fg == 'represents' and bb == 'kinematic-2' and wl == 'kinematic-2'
    green['K-hand routes'] = g
    say('  expected: represents, kinematic-2, kinematic-2 -> %s' % ('green' if g else 'FAILED'))
    reb = rebit()
    for nm, T in (('plain', FG.ident(3)), ('scrambled', SCRAMBLE)):
        fr = reb if nm == 'plain' else change_coords(reb, T)
        phi = FG.inverse(T)
        cert = rebit_closed(fr, phi)
        closed = {('R', 2): cert, ('C', 2): cert}
        dec = FG.decide(fr, closed)
        rt = FG.routine(fr)
        ok_cf = closed_independent(fr, 2, cert)
        ok_rt = rt[0] == 'yes' and verify_yes_independent(fr, {('R', 2): ('yes', {'routine': rt[1]})})
        sets = FG.exp_sets(dec)
        g = sets == {'R': [2], 'C': [2]} and ok_cf and ok_rt
        say('K-hand (iii) rebit fragment (%s coordinates): %s' % (nm, fmt_dec(dec)))
        say('  routine=%s (independent check %s); closed-form certificate independent check=%s; sets R=%s '
            'C=%s -> %s' % (rt[0], ok_rt, ok_cf, sets['R'], sets['C'], 'green' if g else 'FAILED'))
        green['K-hand (iii) rebit ' + nm] = g
    say('K-hand (iii) square: sets R=[] C=[] (K-reach line above) -> %s'
        % ('green' if green['K-reach square'] else 'FAILED'))
    green['K-hand (iii) square'] = green['K-reach square']
    wres = weil32_report()
    for s in wres:
        say(s)

    # --- K-hand (iv) calibration ---
    for rr in (2, 3, 4):
        fr, cert = calibration(rr)
        ex = FG.exclusion(fr, 'R', rr)
        ok_cf = FG.check_closed_form(fr, rr, cert)[0] and closed_independent(fr, rr, cert)
        dec = FG.decide(fr, {('R', rr): cert})
        ok = ex is None and ok_cf and dec[('R', rr)][0] == 'yes'
        extra = ''
        if rr == 2:
            rt = FG.routine(fr)
            ok = ok and rt is not None and rt[0] == 'yes' and verify_yes_independent(
                fr, {('R', 2): ('yes', {'routine': rt[1]})})
            extra = ' routine=%s' % (rt[0] if rt else 'out of domain')
        sets = FG.exp_sets(dec)
        if rr == 2:
            ok = ok and sets['R'] == [2]
        say('K-hand (iv) calibration r=%d: exclusion of r: %s; certificate (both checkers): %s;%s %s; '
            'sets R=%s C=%s -> %s' % (rr, ex, ok_cf, extra, fmt_dec(dec), sets['R'], sets['C'],
                                      'green' if ok else 'FAILED'))
        green['K-hand (iv) r=%d' % rr] = ok

    # --- routine controls ---
    fr = k5_int()
    rt = FG.routine(fr)
    ok = rt[0] == 'yes' and verify_yes_independent(fr, {('R', 2): ('yes', {'routine': rt[1]})})
    ind = CK.routine_check(fr['rays'], fr['A'], fr['effects'], 3)
    say('Routine control K5-int: %s (independent recomputation %s) -> %s'
        % (rt[0], ind[0], 'green' if ok and ind == ('yes',) else 'FAILED'))
    green['routine K5-int'] = ok and ind == ('yes',)
    for nm, e in (('K5-facet', [F(0), F(2), F(0)]), ('K5-sharp', [F(1, 10), F(2), F(1, 10)])):
        fr = k5_single(e)
        vals = [FG.dot(e, rr_) for rr_ in fr['rays']]
        rt = FG.routine(fr)
        ind = CK.routine_check(fr['rays'], fr['A'], fr['effects'], 3)
        ok = rt[0] == 'no' and rt[1] == 'd' and ind == ('no', 'd')
        say('Routine control %s: effect values on the rays %s; routine %s at step %s (independent %s) -> %s'
            % (nm, [str(v) for v in vals], rt[0], rt[1] if rt[0] == 'no' else '-', ind,
               'green' if ok else 'FAILED'))
        green['routine ' + nm] = ok

    # --- K-generic non-vacuity, and the rebit's K-generic outcome ---
    keys = list(FG.FP)
    out, per, rej, _ = FG.k_generic(sq_frag, SEED, 'square', lp_feasible, keys)
    g = all(out[k] == 'non-generic' for k in keys)
    say('K-generic non-vacuity, square draws: %s; rejections per draw %s -> %s'
        % ({'%s%d' % k: v for k, v in out.items()}, rej, 'green' if g else 'FAILED'))
    green['K-generic non-generic'] = g
    fr = k5_int()
    out, per, rej, yc = FG.k_generic(fr, SEED, 'K5-int', lp_feasible, [('R', 2), ('C', 2)])
    nyes = {k: sum(1 for v in per[k] if v == 'yes') for k in per}
    ok_v = all(verify_yes_independent(g_, {k: ('yes', c)}) for k in yc for (g_, c) in yc[k])
    rt = FG.routine(fr)
    g = rt[0] == 'yes' and all(nyes[k] >= 1 for k in nyes) and ok_v
    say('K-generic non-vacuity, K5-int: routine %s; draws reading yes R2=%d C2=%d of 20 (certificates '
        'independently verified: %s); per-draw R2 %s; rejections %s -> %s'
        % (rt[0], nyes[('R', 2)], nyes[('C', 2)], ok_v, per[('R', 2)], rej, 'green' if g else 'FAILED'))
    green['K-generic generic'] = g
    out, per, rej, _ = FG.k_generic(k5(), SEED, 'K5', lp_feasible, [('R', 2), ('C', 2)])
    say('K-generic K5 (reported): %s; per-draw R2 %s; rejections %s'
        % ({'%s%d' % k: v for k, v in out.items()}, per[('R', 2)], rej))
    out, per, rej, yc = FG.k_generic(rebit(), SEED, 'rebit', lp_feasible, [('R', 2), ('C', 2)])
    say('K-generic rebit (reported): %s; per-draw R2 %s; rejections %s'
        % ({'%s%d' % k: v for k, v in out.items()}, per[('R', 2)], rej))
    # --- simplex-embeddability LP (cone-separability) controls ---
    def lp_ctl(name, rays, effs, d, expected):
        st, data = NC.embed_lp(rays, effs, d)
        try:
            CK._check_lp(st, data, rays, effs, d)
            ok = True
        except AssertionError:
            ok = False
        g = st == expected and ok
        say('LP control %s: %s (independent check %s); expected %s -> %s'
            % (name, st, ok, expected, 'green' if g else 'FAILED'))
        green['LP ' + name] = g
    lp_ctl('square (G5 applies)', sq_frag['rays'], sq_frag['effects'], 3, 'simplex-embeddable')
    hexv = [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
    hex_rays = [[Fr(1), Fr(a), Fr(b)] for a, b in hexv]
    hex_w = []                # w_k: w_k.v_k = 1/2 and w_k.v_(k+1) = 1/4 (Cramer's rule)
    for k in range(6):
        (a1, b1), (a2, b2) = hexv[k], hexv[(k + 1) % 6]
        det = Fr(a1 * b2 - a2 * b1)
        hex_w.append(((Fr(1, 2) * b2 - Fr(1, 4) * b1) / det, (a1 * Fr(1, 4) - a2 * Fr(1, 2)) / det))
    hex_e = [[Fr(1, 2), a, b] for a, b in hex_w] + [[Fr(1), Fr(0), Fr(0)]]
    assert all(FG.dot(e, r) == ({0: 1, 1: Fr(3, 4), 2: Fr(1, 4), 3: 0, 4: Fr(1, 4), 5: Fr(3, 4)}[(j - k) % 6])
               for k, e in enumerate(hex_e[:6]) for j, r in enumerate(hex_rays))
    lp_ctl('hexagon (Mazurek et al. 2016 fragment)', hex_rays, hex_e, 3, 'nonclassical')
    allg = all(green.values())
    kgen_ok = green['K-generic non-generic'] and green['K-generic generic']
    say('K-generic: %s' % ('non-vacuous' if kgen_ok else 'reach-undetermined'))
    failed = [k for k, v in green.items() if not v and k not in ('K-generic non-generic', 'K-generic generic')]
    say('failed controls: %s' % (failed or 'none'))
    say('controls green: %s' % (not failed))
    return not failed, kgen_ok


def weil32_report():
    """K-hand (iii): the (3,2) Weil model (BORN-PHYS K-pos), entered through its record laws at
    the site-0 readout: Q = span of the signatures (p(t+s, .))_t over preparations and delays s,
    A the shift. Its Q-label and exponent sets are reported, not expected."""
    import itertools
    from physalg import Dyn, ring2, Cyc, Mat, labels
    from classify import readouts
    q = 3
    Fq = Cyc(q)
    Mx = Mat(Fq)
    d = Dyn(ring2(), q)
    n = 2
    basis = labels(2, q)
    bi = {c: k for k, c in enumerate(basis)}
    h = pow(2, q - 2, q)

    def W(fv):
        a = [fv[1] % q, fv[0] % q]
        gg = [fv[2] % q, fv[3] % q]
        Am = Mx.zeros(9, 9)
        ph0 = h * (a[0] * gg[0] + a[1] * gg[1])
        for c in basis:
            c2 = ((c[0] + a[0]) % q, (c[1] + a[1]) % q)
            Am[bi[c2]][bi[c]] = Fq.z(ph0 + gg[0] * c[0] + gg[1] * c[1])
        return Am
    funcs = labels(4, q)
    rowM = lambda fv: tuple(sum(fv[i] * d.M[i][j] for i in range(4)) % q for j in range(4))
    T = None
    for e in range(9):
        E = Mx.zeros(9, 9)
        E[e][e] = Fq.one
        acc = Mx.zeros(9, 9)
        for fv in funcs:
            acc = Mx.add(acc, Mx.mul(Mx.mul(W(fv), E), Mx.dag(W(rowM(fv)))))
        if not Mx.iszero(acc):
            T = acc
            break
    TT = Mx.mul(T, Mx.dag(T))
    lam = TT[0][0]
    Tinv = Mx.scal(Fq.const(1 / lam[0]), Mx.dag(T))
    P = {y: Mx.diagproj(9, [bi[y]]) for y in basis}
    Qr = readouts(Mx, T, Tinv, P, list(range(d.P)))
    coord = lambda k, s: s if k == 'p' else n + s
    sigs = []
    for rr in (1, 2):
        for R in itertools.combinations(range(n), rr):
            fixed = [s for s in range(n) if s not in R]
            for vals in itertools.product(range(q), repeat=2 * len(fixed)):
                rho = Mx.ident(9)
                for k, s in enumerate(fixed):
                    for kind, val in (('p', vals[2 * k]), ('c', vals[2 * k + 1])):
                        fv = [0] * 4
                        fv[coord(kind, s)] = 1
                        proj = Mx.zeros(9, 9)
                        for u in range(q):
                            fu = [u * x % q for x in fv]
                            proj = Mx.add(proj, Mx.scal(Fq.z(-u * val), W(fu)))
                        rho = Mx.mul(rho, Mx.scal(Fq.const(Fr(1, q)), proj))
                tr = Fq.zero
                for i in range(9):
                    tr = Fq.add(tr, rho[i][i])
                sig = []
                for t in range(d.P):
                    for v0 in range(q):
                        b = Fq.zero
                        for y in basis:
                            if y[0] != v0:
                                continue
                            Bm = Mx.mul(rho, Qr[t][y])
                            for i in range(9):
                                b = Fq.add(b, Bm[i][i])
                        assert Fq.isrational(b) and Fq.isrational(tr)
                        sig.append(b[0] / tr[0])
                sigs.append(sig)
    Pp = d.P
    shift = lambda s: s[q:] + s[:q]
    pts = {}
    for s in sigs:
        cur = s
        for _ in range(Pp):
            pts.setdefault(tuple(cur), True)
            cur = shift(cur)
    pts = [list(p) for p in pts]
    dim = FG.rank(pts)
    # record-concentrated vectors: the deterministic signatures of histories in Q
    R_, piv = FG.rref(pts)
    inQ = []
    for hist in itertools.product(range(q), repeat=Pp):
        v = [Fr(int(hist[t] == y)) for t in range(Pp) for y in range(q)]
        if FG.rank(R_ + [v]) == len(R_):
            inQ.append(v)
    mono = FG.rank(inQ) == dim if inQ else False
    # extreme points among the signature points
    flags = FG.extreme_flags(pts, lp_feasible)
    rays = [p for p, fl in zip(pts, flags) if fl]
    lines = ['K-hand (iii) (3,2) Weil model, record laws at the site-0 readout (reported, not expected): '
             'P=%d, %d preparations, %d signature points, dim Q=%d, deterministic history signatures in Q=%d, '
             'record-monomial=%s, extreme points=%d' % (Pp, len(sigs), len(pts), dim, len(inQ), mono, len(rays))]
    if not mono and len(rays) > dim:
        # fragment in pivot coordinates
        cols = piv
        rc = [[p[c] for c in cols] for p in rays]
        Bm = []
        bidx = []
        for i, p in enumerate(pts):
            pc = [p[c] for c in cols]
            if FG.rank(Bm + [pc]) > len(Bm):
                Bm.append(pc)
                bidx.append(i)
        Binv = FG.inverse(Bm)
        Aimg = [[shift(pts[i])[c] for c in cols] for i in bidx]
        A = FG.transpose(FG.matmul(Binv, Aimg))
        unit = FG.solve(Bm, [Fr(1)] * dim)
        t0 = [FG.solve(Bm, [pts[i][y] for i in bidx]) for y in range(q)]
        fr = FG.make_fragment(rc, A, unit, [t0])
        dec = FG.decide(fr)
        lines.append('  label=mixing rays=%d; %s; sets %s' % (len(rays), fmt_dec(dec), FG.exp_sets(dec)))
    return lines


# ---------------------------------------------------------------- grid

def all_instances():
    out = []
    for spec in RU.families():
        fam, par, g, q, car = spec
        f, r, states = RU.build(fam, par, g, q, car)
        for k, (pspec, laws) in enumerate(RU.prep_sets(fam, g, q, f, r, states)):
            out.append((spec, k, pspec))
    return out


def run_model(spec):
    signal.signal(signal.SIGALRM, _alarm)
    fam, par, g, q, car = spec
    f, r, states = RU.build(fam, par, g, q, car)
    base = NC.Base(f, r)
    psets = RU.prep_sets(fam, g, q, f, r, states)
    n_sites = 2 if g == 'P2' else int(g[1:])
    out = []
    for k, (pspec, laws) in enumerate(psets):
        kind, arc, cname = pspec
        rec = {'fam': fam, 'par': list(par) if isinstance(par, tuple) else par, 'graph': g, 'q': q,
               'carrier': car, 'k': k, 'coords': kind, 'arc': list(arc), 'g': cname,
               'fixed_rest': cname == 'cyl' and len(arc) == n_sites - 1 and kind in ('both', 'sites'),
               'n_laws': len(laws)}
        t0 = time.process_time()
        try:
            signal.alarm(LIMIT)
            res, rj, dec = classify_full(f, r, laws, base)
            signal.alarm(0)
        except (Timeout, NC.OrbitCap) as e:
            signal.alarm(0)
            rec.update({'label': 'undecided', 'why': type(e).__name__, 'cpu': time.process_time() - t0})
            out.append(rec)
            continue
        rec['cpu'] = time.process_time() - t0
        for key in ('dimQ', 'rank_mod', 'dimM', 'monomial', 'direct', 'G1cond', 'A_invertible', 'label',
                    'n_rays', 'n_points', 'embed', 'embed_by', 'effects_consistent'):
            if key in res:
                rec[key] = res[key]
        t1 = time.process_time()
        try:
            signal.alarm(LIMIT)
            ok, why = checked(f, r, laws, rj)
            signal.alarm(0)
        except Timeout:
            signal.alarm(0)
            ok, why = None, 'checker timeout'
        rec['check'] = ok
        rec['check_why'] = why
        rec['check_cpu'] = time.process_time() - t1
        if dec is not None:
            rec['exponent'] = {k_[0] + str(k_[1]): v[0] for k_, v in dec.items()}
            rec['exponent_why'] = {k_[0] + str(k_[1]): jsonable(v[1]) for k_, v in dec.items()
                                   if v[0] != 'undecided'}
            yes = [k_ for k_, v in dec.items() if v[0] == 'yes']
            gen = {}
            if yes:
                try:
                    signal.alarm(LIMIT)
                    name = '%s:%s:%s:%s:%s:%d' % (fam, par, g, q, car, k)
                    o, per, rej, yc = FG.k_generic(res['fragment'], SEED, name, lp_feasible, yes)
                    ok_v = all(verify_yes_independent(g_, {kk: ('yes', c)}) for kk in yc for (g_, c) in yc[kk])
                    signal.alarm(0)
                    gen = dict(o)
                    rec['kgeneric'] = {kk[0] + str(kk[1]): v for kk, v in o.items()}
                    rec['kgeneric_rej'] = rej
                    rec['kgeneric_verified'] = ok_v
                except Timeout:
                    signal.alarm(0)
                    gen = {kk: 'undecided' for kk in yes}
                    rec['kgeneric'] = {kk[0] + str(kk[1]): 'undecided' for kk in yes}
            rec['generic_map'] = {kk[0] + str(kk[1]): v for kk, v in gen.items()}
            rec['head'] = FG.head(dec, gen)
        out.append(rec)
    return spec, out


def grid(path, workers=2):
    from multiprocessing import Pool
    insts = all_instances()
    print('instances (A6 selection, coinciding preparation sets run once): %d' % len(insts), flush=True)
    if len(insts) >= COUNT_STOP:
        print('hard stop: count %d >= %d' % (len(insts), COUNT_STOP))
        return False
    specs = RU.families()
    t0 = time.time()
    done = 0
    with open(path, 'w') as fh, Pool(workers) as pool:
        for spec, recs in pool.imap_unordered(run_model, specs):
            for rec in recs:
                fh.write(json.dumps(rec, sort_keys=True) + '\n')
            fh.flush()
            done += 1
            if done % 25 == 0:
                print('models done %d/%d, wall %.0f s' % (done, len(specs), time.time() - t0), flush=True)
    print('grid done, wall %.0f s' % (time.time() - t0))
    return True


# ---------------------------------------------------------------- summary and verdict

LABELS = ('uninformative', 'monomial', 'classical-noisy', 'mixing', 'stochastic')
HEADS = ('Born-type candidate', 'exponent-other', 'non-Born rule', 'represents', 'undecided')


def family_of(rec):
    fam = rec['fam']
    if fam in ('R1a', 'R1b'):
        return 'R1'
    if fam == 'R4':
        return 'R4/' + rec['carrier']
    return fam


def ident(rec):
    par = rec['par']
    return '%s %s %s q=%d %s | %s arc=%s g=%s' % (rec['fam'], par, rec['graph'], rec['q'], rec['carrier'],
                                                 rec['coords'], rec['arc'], rec['g'])


def summary(path):
    from collections import Counter, defaultdict
    recs = [json.loads(l) for l in open(path)]
    recs.sort(key=lambda r: (r['fam'], json.dumps(r['par']), r['graph'], r['q'], r['carrier'], r['k']))
    P = print
    P('instances: %d' % len(recs))
    cpu = sum(r.get('cpu', 0) + r.get('check_cpu', 0) for r in recs)
    P('per-instance CPU (classification, exponent analysis, K-generic and check), total: %.0f s; max: %.1f s'
      % (cpu, max(r.get('cpu', 0) + r.get('check_cpu', 0) for r in recs)))
    # decided vs undecided
    und = [r for r in recs if r['label'] == 'undecided' or r.get('check') is not True]
    P('undecided instances: %d (%s)' % (len(und), dict(Counter(r.get('why') or r.get('check_why') for r in und))))
    dec = [r for r in recs if r not in und]
    # controls over the instances
    kg_fail = [r for r in dec if r['G1cond'] and not r['monomial']]
    g2 = [r for r in dec if r['monomial'] and not r['G1cond']]
    exh = [r for r in dec if r['label'] == 'K-exhaust failure']
    kex = [r for r in dec if any(x != r['dimQ'] for x in r['rank_mod'])]
    eff = [r for r in dec if r.get('effects_consistent') is False]
    kgv = [r for r in dec if r.get('kgeneric_verified') is False]
    P('K-G: G1 condition true and non-monomial: %d; G2 counterexamples (monomial, G1 condition false): %d'
      % (len(kg_fail), len(g2)))
    if g2:
        P('  first G2 counterexample: %s (dimQ=%d)' % (ident(g2[0]), g2[0]['dimQ']))
    P('K-exhaust failures: %d' % len(exh))
    P('K-exact: rank mismatches %d; certificate checks failed %d; effect-closure mismatches %d; '
      'K-generic certificates failed %d' % (len(kex), sum(1 for r in recs if r.get('check') is False),
                                            len(eff), len(kgv)))
    green = not (kg_fail or exh or kex or eff or kgv or any(r.get('check') is False for r in recs))
    P('instance controls green: %s' % green)
    fams = ['R1', 'R2', 'R3', 'R4/X', 'R4/E']
    by = defaultdict(list)
    for r in recs:
        by[family_of(r)].append(r)
    P('')
    P('labels per family (all instances):')
    for fm in fams:
        c = Counter(r['label'] for r in by[fm])
        P('  %-5s n=%5d  %s' % (fm, len(by[fm]), ', '.join('%s %d' % (k, c[k]) for k in LABELS + ('undecided',) if c[k])))
    for sub, cond in (('fixed-rest cylinders (one site free)', lambda r: r['fixed_rest']),
                      ('without single-site restriction (|A| <= n-2 sites or non-cylinder g)',
                       lambda r: not r['fixed_rest'] and (r['g'] != 'cyl' or len(r['arc']) <= (2 if r['graph'] == 'P2' else int(r['graph'][1:])) - 2))):
        P('labels per family, %s:' % sub)
        for fm in fams:
            rs = [r for r in by[fm] if cond(r)]
            c = Counter(r['label'] for r in rs)
            P('  %-5s n=%5d  %s' % (fm, len(rs), ', '.join('%s %d' % (k, c[k]) for k in LABELS + ('undecided',) if c[k])))
    P('')
    P('non-monomial instances (classical-noisy, mixing, stochastic):')
    for r in recs:
        if r['label'] in ('classical-noisy', 'mixing', 'stochastic'):
            extra = ''
            if r['label'] in ('classical-noisy', 'mixing'):
                extra = ' rays=%d points=%d dimM=%d embed=%s(%s)' % (r['n_rays'], r['n_points'], r['dimM'],
                                                                     r['embed'], r['embed_by'])
            if r['label'] == 'mixing':
                extra += ' exp=%s head=%s' % (r['exponent'], r['head'])
                if 'kgeneric' in r:
                    extra += ' K-generic=%s' % r['kgeneric']
            P('  %s: %s dimQ=%d G1=%s%s' % (ident(r), r['label'], r['dimQ'], r['G1cond'], extra))
    P('')
    P('mixing sub-labels and exponent heads per family:')
    for fm in fams:
        mx = [r for r in by[fm] if r['label'] == 'mixing']
        P('  %-5s mixing=%d embed %s heads %s' % (fm, len(mx), dict(Counter(r['embed'] for r in mx)),
                                                 dict(Counter(r['head'] for r in mx))))
    P('')
    P('undecided instances:')
    for r in und:
        P('  %s: %s' % (ident(r), r.get('why') or r.get('check_why')))
    # K-reach records
    P('')
    P('K-reach records (a: witness instance; b: proved unreachability; c: reach-undetermined):')
    bij = {'R1': True, 'R2': True, 'R3': True, 'R4/X': False, 'R4/E': True}
    reach = {}
    for fm in fams:
        reach[fm] = {}
        for lab in LABELS + ('simplex-embeddable', 'nonclassical') + HEADS:
            if lab in LABELS:
                w = [r for r in by[fm] if r['label'] == lab and r in dec]
            elif lab in ('simplex-embeddable', 'nonclassical'):
                w = [r for r in by[fm] if r['label'] == 'mixing' and r.get('embed') == lab]
            else:
                w = [r for r in by[fm] if r['label'] == 'mixing' and r.get('head') == lab]
            if w:
                reach[fm][lab] = 'a'
                rec = 'a (%s)' % ident(w[0])
            elif lab == 'stochastic' and bij[fm]:
                reach[fm][lab] = 'b'
                rec = 'b (G4: the rule is a bijection)'
            else:
                reach[fm][lab] = 'c'
                rec = 'c'
            P('  %-5s %-20s %s' % (fm, lab, rec))
    # unit verdict (plan section 6 precedence); every grid instance is native
    nat = [r for r in dec]
    has = lambda pred: any(pred(r) for r in nat)
    mixing_undet = [fm for fm in fams if reach[fm]['mixing'] in ('b', 'c')]
    if has(lambda r: r['label'] == 'mixing' and r.get('embed') == 'nonclassical'):
        verdict = 'native mixing / nonclassical'
    elif has(lambda r: r['label'] == 'mixing' and r.get('embed') == 'simplex-embeddable'):
        verdict = 'native mixing / simplex-embeddable'
    elif has(lambda r: r['label'] == 'stochastic'):
        verdict = 'native stochastic'
    elif has(lambda r: r['label'] == 'classical-noisy'):
        verdict = 'native classical-noisy'
    elif all(r['label'] in ('monomial', 'uninformative') for r in nat) and not und and not mixing_undet:
        verdict = 'none in the class'
    else:
        verdict = 'undecided'
    P('')
    P('controls green (instances): %s' % green)
    if green:
        P('unit verdict (precedence of plan section 6): %s' % verdict)
        mx = [r for r in nat if r['label'] == 'mixing']
        hl = next((h for h in HEADS if any(r['head'] == h for r in mx)), None)
        P('headline mixing sub-label: %s' % hl)
    else:
        P('no verdict line: an instance control failed')


if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'controls':
        controls()
    elif cmd == 'grid':
        grid(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 2)
    elif cmd == 'summary':
        summary(sys.argv[2])
    elif cmd == 'count':
        print(len(all_instances()))
