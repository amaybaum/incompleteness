"""BORN-NAT (#1059), run under PLAN.md as amended by amendments/AMEND-1.md and AMEND-2.md.

Usage:
  python3 run.py controls [NONNATIVE.jsonl]   every control of the plan, AMEND-1 and AMEND-2 B4;
                                              prints 'controls green'; writes the non-native
                                              instances it runs (K-red, reported) to NONNATIVE.jsonl
  python3 run.py grid OUT.jsonl [WORKERS] [CPU_BEFORE]
                                              the A6 grid (only after green controls), in two
                                              passes: the staged pipeline of every instance
                                              (OUT.jsonl), then the RecMono+ columns
                                              (OUT-columns.jsonl); records written as they complete
  python3 run.py summary OUT.jsonl NONNATIVE.jsonl   labels, undecided counts, controls over the
                                              instances, RecMono columns, K-reach and the verdict
  python3 run.py table OUT.jsonl              one deterministic line per instance
  python3 run.py count                        the number of grid instances

K-generic seed (AMEND-1 A2.5 requires a fixed seed; the amendment names none): 1059, fixed before
any draw. Each fragment's draws use random.Random('1059:<fragment name>') (AMEND-2 B8).

AMEND-2: one 60 s CPU budget per instance (ITIMER_PROF: user and system CPU of the worker process),
covering classification, the LP, the exponent analysis and K-generic, with the independent checker
run in the same process so that its CPU counts toward the budget (B5; B13 items 1-2). Each stage is
kept once it has completed and the checker has accepted it; the instance reads 'undecided' from the
first stage not so completed. The RecMono+pt and RecMono+prep columns follow under one separate
60 s CPU limit, pointwise first (B7; B13 item 4), computed after the labels of every instance.
Total CPU at most 6 h (B13 item 3), counting both passes.
"""

import json
import os
import signal
import sys
import time
from fractions import Fraction as Fr
from itertools import product

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # for python3 -I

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


TOTAL_CPU = 6 * 3600
RESERVE = 900          # kept back from the grid's share for the summary and the Lean compiles


class Timeout(Exception):
    pass


_ARMED = [False]


def _alarm(signum, frame):
    if _ARMED[0]:
        _ARMED[0] = False
        raise Timeout()


def arm(seconds):
    signal.signal(signal.SIGPROF, _alarm)
    _ARMED[0] = True
    signal.setitimer(signal.ITIMER_PROF, seconds)


def disarm():
    _ARMED[0] = False
    signal.setitimer(signal.ITIMER_PROF, 0)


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


class _Stop(Exception):
    """A control failure inside an instance: recorded, and a stop of the run (plan section 7)."""


class _Guard(Exception):
    """A resource guard (AMEND-1 / AMEND-2 B8): the stage reads undecided."""


REC_KEYS = ('dimQ', 'rank_mod', 'dimM', 'monomial', 'direct', 'G1cond', 'A_invertible', 'label',
            'n_rays', 'n_points', 'effects_consistent', 'n_prep_signatures', 'uninformative')


def instance_failures(rec):
    """Controls over one instance's certified label stage (K-exact ranks, K-G, K-exhaust, effect
    closure, AMEND-2 B13 item 5)."""
    out = []
    if any(x != rec['dimQ'] for x in rec['rank_mod']):
        out.append('K-exact rank mismatch')
    if rec['G1cond'] and not rec['monomial']:
        out.append('K-G: G1 condition true and non-monomial')
    if rec['label'] == 'K-exhaust failure':
        out.append('K-exhaust')
    if rec.get('effects_consistent') is False:
        out.append('K-exact effect closure')
    if rec.get('ctl5') and rec['label'] not in ('monomial', 'uninformative'):
        out.append('classification control (B13 item 5)')
    return out


def staged(f, r, laws, base=None, name='', columns=False):
    """One instance under one 60 s CPU budget (AMEND-2 B5, B13 items 1-2). Stages: 'label'
    (classification and its check, with the B13 item 5 hypothesis), 'LP' (mixing only: the B3
    preconditions, the exact LP and their checks), 'exponent' (mixing only), 'kgeneric' (mixing with
    some 'yes'). Returns (record, extras). With columns=True the RecMono+ columns follow under their
    own 60 s limit (B7, B13 item 4)."""
    rec = {'stages': [], 'undecided_stage': None}
    ext = {}
    stage = 'label'
    inst = None
    t0 = time.process_time()
    try:
        arm(LIMIT)
        inst = NC.Inst(f, r, laws, base)
        res = NC.classify(inst, cert=True, seed=SEED)
        rj = jsonable({k: v for k, v in res.items() if k != 'fragment'})
        sm = CK.check(f, r, laws, rj)
        applies, dvx = NC.classification_control(inst, res)
        for key in REC_KEYS:
            if key in res:
                rec[key] = res[key]
        rec['ctl5'] = applies
        rec['ctl5_dimVX'] = dvx
        rec['stages'].append('label')
        ext['res'] = res
        fails = instance_failures(rec)
        if fails:
            rec['control_failure'] = '; '.join(fails)
            raise _Stop()
        if res['label'] == 'mixing':
            fr = res['fragment']
            ext['fragment'] = fr
            stage = 'LP'
            if fr['effects'] is None:
                rec['why'] = 'effect cap'
                raise _Guard()
            st, pcert, data = NC.embed_stage(fr['rays'], fr['effects'], fr['unit'], res['dimQ'])
            if st.startswith('precondition'):
                rec['control_failure'] = 'K-exact: LP ' + st
                raise _Stop()
            rays, A, unit, effs, d = sm['ctx']
            CK.check_preconditions(pcert, rays, effs, unit, d)
            CK._check_lp(st, data, rays, effs, d)
            rec['embed'] = st
            ext['lp'] = data
            rec['stages'].append('LP')
            stage = 'exponent'
            dec = FG.decide(fr)
            for k_, v in dec.items():
                CK._check_exponent(k_[0] + str(k_[1]), jsonable([v[0], v[1]]), rays, A, effs, d)
            ext['dec'] = dec
            rec['exponent'] = {k_[0] + str(k_[1]): v[0] for k_, v in dec.items()}
            rec['exponent_why'] = {k_[0] + str(k_[1]): (v[1]['rule'] if v[0] == 'no' else
                                                         ('routine' if v[0] == 'yes' else ''))
                                   for k_, v in dec.items()}
            rec['stages'].append('exponent')
            stage = 'kgeneric'
            yes = [k_ for k_, v in dec.items() if v[0] == 'yes']
            gen = {}
            if yes:
                o, per, rej, yc = FG.k_generic(fr, SEED, name, lp_feasible, yes)
                verify_yes_independent_all(yc)
                gen = dict(o)
                rec['kgeneric'] = {kk[0] + str(kk[1]): v for kk, v in o.items()}
                rec['kgeneric_rej'] = rej
            rec['head'] = FG.head(dec, gen)
            rec['stages'].append('kgeneric')
        disarm()
    except Timeout:
        disarm()
        rec['undecided_stage'] = stage
        rec['why'] = 'cpu limit'
    except NC.OrbitCap:
        disarm()
        rec['undecided_stage'] = stage
        rec['why'] = 'orbit cap'
    except _Guard:
        disarm()
        rec['undecided_stage'] = stage
    except _Stop:
        disarm()
    except AssertionError as e:
        disarm()
        rec['control_failure'] = 'K-exact: checker rejection at stage %s: %r' % (stage, e)
    rec['cpu'] = time.process_time() - t0
    if 'label' not in rec['stages']:
        rec['label'] = 'undecided'
    if columns and not rec.get('control_failure'):
        rec.update(rm_columns(f, r, laws, base, sgn(rec), inst))
    return rec, ext


def sgn(rec):
    return rec.get('monomial') if 'label' in rec.get('stages', []) else None


def rm_columns(f, r, laws, base, signed, inst=None):
    """The RecMono+pt and RecMono+prep columns under one separate 60 s CPU limit (B7), pointwise
    first; a column not completed within it is absent (undecided). `signed` is the certified signed
    RecMono reading, or None when the label stage did not complete."""
    out = {}
    t1 = time.process_time()
    try:
        arm(LIMIT)
        if inst is None:
            inst = NC.Inst(f, r, laws, base)
        for nm, val in NC.recmono_plus(inst, signed):
            val = dict(val)
            val.pop('atoms', None)
            out['rm_' + nm] = val
        disarm()
    except Timeout:
        disarm()
        out['why_rm'] = 'cpu limit'
    except NC.OrbitCap:
        disarm()
        out['why_rm'] = 'orbit cap'
    out['cpu_rm'] = time.process_time() - t1
    return out


def verify_yes_independent_all(yc):
    for kk in yc:
        for (g_, c) in yc[kk]:
            verify_yes_independent(g_, {kk: ('yes', c)})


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

def controls(nonnative_path=None):
    lines = []
    green = {}

    def say(s):
        lines.append(s)
        print(s, flush=True)

    # --- K-reach ---
    f, r, preps = four_cycle()
    rec, ext = staged(f, r, preps, name='square')
    res = ext['res']
    sq_frag = ext['fragment']
    dec = ext.get('dec')
    sets = FG.exp_sets(dec) if dec else None
    hd = rec.get('head')
    say('K-reach square (fitted 4-cycle; A2.1 as amended by AMEND-2 B3): dimQ=%d rank_mod=%s dimM=%d rays=%d '
        'label=%s embed=%s (LP) stages=%s control failure=%s' % (
            res['dimQ'], res['rank_mod'], res['dimM'], res['n_rays'], rec['label'], rec.get('embed'),
            rec['stages'], rec.get('control_failure')))
    if dec:
        say('  ' + fmt_dec(dec))
        say('  exponent sets R=%s C=%s head=%s' % (sets['R'], sets['C'], hd))
    g = (rec['label'] == 'mixing' and rec.get('embed') == 'nonclassical' and sets == {'R': [], 'C': []}
         and hd == 'non-Born rule' and not rec.get('control_failure')
         and rec['stages'] == ['label', 'LP', 'exponent', 'kgeneric'])
    say('  expected: mixing, nonclassical, sets {} over R and C, head non-Born rule -> %s'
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
    rec, ext = staged(f, r, preps, name='native monomial')
    g = rec['label'] == 'monomial' and not rec.get('control_failure') and rec['stages'] == ['label']
    say('K-reach native monomial (R3, C4, beta=id, cylinders on all sites, both phases): dimQ=%d '
        'label=%s G1cond=%s control failure=%s -> %s' % (rec['dimQ'], rec['label'], rec['G1cond'],
                                                          rec.get('control_failure'), 'green' if g else 'FAILED'))
    green['K-reach native monomial'] = g

    # --- K-red ---
    sys.path.insert(0, PHYS)
    from physalg import GRAPHS
    nonnative = []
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
        rec, _ = staged(f, r, points, base, name='K-red N1 ' + gname)
        g = rec['label'] == 'monomial' and not rec.get('control_failure')
        say('K-red N1 (%s, q=3, site-0 readout, all point laws): dimQ=%s label=%s G1cond=%s control failure=%s -> %s'
            % (gname, rec.get('dimQ'), rec['label'], rec.get('G1cond'), rec.get('control_failure'),
               'green' if g else 'FAILED'))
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
            rec, _ = staged(f, r, pts, base, name='K-red N2 point laws')
            g = rec['label'] == 'monomial' and not rec.get('control_failure')
            say('K-red N2 (%s, free site %d): V = point laws on the orbit of the supports (%d points): '
                'label=%s control failure=%s -> %s' % (gname, i, len(orbit), rec['label'],
                                                       rec.get('control_failure'), 'green' if g else 'FAILED'))
            green['K-red N2 %s %d' % (gname, i)] = g
            rec2, _ = staged(f, r, laws, base, name='K-red N2 %s %d' % (gname, i))
            say('  non-native instance (reported, not a control): V = span of the %d fixed-rest laws: dimQ=%s '
                'label=%s embed=%s G1cond=%s stages=%s undecided stage=%s control failure=%s'
                % (len(laws), rec2.get('dimQ'), rec2['label'], rec2.get('embed'), rec2.get('G1cond'),
                   rec2['stages'], rec2['undecided_stage'], rec2.get('control_failure')))
            green['non-native instance %s %d (no control failure)' % (gname, i)] = not rec2.get('control_failure')
            rec2 = {k: v for k, v in rec2.items() if k not in ('cpu', 'cpu_rm')}
            rec2['ident'] = 'N2 fixed-rest span %s free site %d' % (gname, i)
            nonnative.append(rec2)
    if nonnative_path:
        with open(nonnative_path, 'w') as fh:
            for rr_ in nonnative:
                fh.write(json.dumps(jsonable(rr_), sort_keys=True) + '\n')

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
    # --- AMEND-2 B4: LP controls L1-L8 (each through the same precondition check as an instance) ---
    hexv = [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
    hex_rays = [[Fr(1), Fr(a), Fr(b)] for a, b in hexv]
    hex_w = []                # w_k: w_k.v_k = 1/2 and w_k.v_(k+1) = 1/4 (Cramer's rule)
    for k in range(6):
        (a1, b1), (a2, b2) = hexv[k], hexv[(k + 1) % 6]
        det = Fr(a1 * b2 - a2 * b1)
        hex_w.append(((Fr(1, 2) * b2 - Fr(1, 4) * b1) / det, (a1 * Fr(1, 4) - a2 * Fr(1, 2)) / det))
    hex_e = [[Fr(1, 2), a, b] for a, b in hex_w]
    hex_u = [Fr(1), Fr(0), Fr(0)]
    assert all(FG.dot(e, r) == ({0: 1, 1: Fr(3, 4), 2: Fr(1, 4), 3: 0, 4: Fr(1, 4), 5: Fr(3, 4)}[(j - k) % 6])
               for k, e in enumerate(hex_e) for j, r in enumerate(hex_rays))

    def noisy(effs, u, eta):
        return [[(1 - eta) * a + eta * b / 2 for a, b in zip(e, u)] for e in effs]
    sq_rays = [[F(1, 2), F(1, 2), F(0)], [F(0), F(1, 2), F(1, 2)], [F(0), F(0), F(1, 2)], [F(1, 2), F(0), F(0)]]
    sq_e = [[F(1), F(0), F(0)], [F(1), F(-1), F(1)], [F(0), F(0), F(1)], [F(0), F(1), F(0)]]
    sq_u = [F(2), F(0), F(2)]
    tri = [[F(1), F(0), F(0)], [F(0), F(1), F(0)], [F(0), F(0), F(1)]]
    tri_u = [F(1), F(1), F(1)]
    t3 = F(1, 3)
    dec_L4 = [(t3, (1, -2, -1), (1, -1, 0)), (t3, (1, 1, -1), (1, 1, -1)), (t3, (1, 1, 2), (1, 0, 1))]
    dec_L6 = [(t3, (-1, -1, 2), (0, 0, 1)), (t3, (-1, 2, 2), (0, 1, 0)), (t3, (-1, 2, 2), (1, -1, 1)),
              (t3, (2, -1, -1), (1, -1, 1)), (t3, (2, -1, -1), (1, 0, 0)), (t3, (2, 2, -1), (0, 1, 0))]
    L = {
        'L1 square (A2.1)': (sq_frag['rays'], sq_frag['effects'], sq_frag['unit'], 'nonclassical'),
        'L2 hexagon': (hex_rays, hex_e + [hex_u], hex_u, 'nonclassical'),
        'L3 noisy hexagon, eta=33/100': (hex_rays, noisy(hex_e, hex_u, F(33, 100)) + [hex_u], hex_u, 'nonclassical'),
        'L4 noisy hexagon, eta=1/3': (hex_rays, noisy(hex_e, hex_u, F(1, 3)) + [hex_u], hex_u, 'simplex-embeddable'),
        'L5 triangle': (tri, tri + [tri_u], tri_u, 'simplex-embeddable'),
        'L6 noisy square, eta=1/2': (sq_rays, noisy(sq_e, sq_u, F(1, 2)) + [sq_u], sq_u, 'simplex-embeddable'),
        'L7 triangle rays; effects e1*, unit': (tri, [tri[0], tri_u], tri_u, 'precondition: non-spanning'),
        'L8 triangle rays; effects e1*, e2*, unit': (tri, [tri[0], tri[1], tri_u], tri_u,
                                                     'precondition: not complement-closed'),
    }
    # the L4 and L6 decompositions, verified by the checker before any LP control runs
    for nm, dcmp in (('L4 noisy hexagon, eta=1/3', dec_L4), ('L6 noisy square, eta=1/2', dec_L6)):
        rays_, effs_, _, _ = L[nm]
        try:
            ok = CK.check_decomposition(dcmp, rays_, effs_, 3)
        except AssertionError as e:
            ok = False
        say('B4 decomposition of %s (checker): %s -> %s' % (nm, ok, 'green' if ok else 'FAILED'))
        green['B4 decomposition ' + nm] = ok
    # L1: the fragment must be the square of RESULT.md section 2, in its coordinates
    same = ([[Fr(x) for x in rr_] for rr_ in sq_frag['rays']] == sq_rays
            and {tuple(e) for e in sq_frag['effects']} == {tuple(e) for e in sq_e + [sq_u]})
    Ypre = [[0, 1, 1], [0, -1, 0], [1, 1, 0]]
    try:
        okY = same and CK.check_farkas_matrix(Ypre, sq_frag['rays'], sq_frag['effects'], 3)
    except AssertionError:
        okY = False
    say('L1 fragment in the coordinates of RESULT.md section 2: %s; preregistered Farkas matrix '
        '[[0,1,1],[0,-1,0],[1,1,0]] verified by the checker: %s' % (same, okY))
    for nm, (rays_, effs_, u_, expected) in L.items():
        st, pcert, data = NC.embed_stage(rays_, effs_, u_, 3)
        ok = False
        extra = ''
        try:
            if st.startswith('precondition'):
                # the checker confirms the failure independently
                ok = CK.check_precondition_failure(st.split(': ', 1)[1], pcert, rays_, effs_, u_, 3)
                extra = ' (no LP run; failure confirmed by the checker: %s)' % ok
            else:
                CK.check_preconditions(pcert, rays_, effs_, u_, 3)
                CK._check_lp(st, data, rays_, effs_, 3)
                ok = True
                if st == 'nonclassical':
                    Y = [[data['vec'][3 * a + b] for b in range(3)] for a in range(3)]
                    extra = ' Farkas matrix %s' % Y
        except AssertionError as e:
            ok = False
            extra = ' (checker rejected: %r)' % (e,)
        g = st == expected and ok
        if nm.startswith('L1'):
            g = g and okY
        say('LP control %s: %s (checker %s)%s; expected %s -> %s'
            % (nm, st, ok, extra, expected, 'green' if g else 'FAILED'))
        green['LP ' + nm] = g
    allg = all(green.values())
    kgen_ok = green['K-generic non-generic'] and green['K-generic generic']
    say('K-generic: %s' % ('non-vacuous' if kgen_ok else 'reach-undetermined'))
    failed = [k for k, v in green.items() if not v and k not in ('K-generic non-generic', 'K-generic generic')]
    say('failed controls: %s' % (failed or 'none'))
    say('controls green: %s' % (not failed))
    return not failed, kgen_ok, nonnative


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


_CACHE = {}


def _model(spec):
    if spec not in _CACHE:
        _CACHE.clear()
        fam, par, g, q, car = spec
        f, r, states = RU.build(fam, par, g, q, car)
        base = NC.Base(f, r)
        psets = RU.prep_sets(fam, g, q, f, r, states)
        _CACHE[spec] = (f, r, base, psets)
    return _CACHE[spec]


def run_task(task):
    """Pass 1, one grid instance: the staged pipeline. Returns (record, CPU of the task in this
    worker, model construction included)."""
    t0 = time.process_time()
    spec, k = task
    fam, par, g, q, car = spec
    f, r, base, psets = _model(spec)
    pspec, laws = psets[k]
    kind, arc, cname = pspec
    n_sites = 2 if g == 'P2' else int(g[1:])
    name = '%s:%s:%s:%s:%s:%d' % (fam, par, g, q, car, k)
    rec, _ = staged(f, r, laws, base, name=name)
    rec.update({'fam': fam, 'par': list(par) if isinstance(par, tuple) else par, 'graph': g, 'q': q,
                'carrier': car, 'k': k, 'coords': kind, 'arc': list(arc), 'g': cname,
                'fixed_rest': cname == 'cyl' and len(arc) == n_sites - 1 and kind in ('both', 'sites'),
                'n_laws': len(laws)})
    return jsonable(rec), time.process_time() - t0


def col_task(task):
    """Pass 2, one grid instance: the RecMono+ columns, given the signed reading of pass 1."""
    t0 = time.process_time()
    spec, k, signed = task
    f, r, base, psets = _model(spec)
    out = rm_columns(f, r, psets[k][1], base, signed)
    fam, par, g, q, car = spec
    out.update({'fam': fam, 'par': list(par) if isinstance(par, tuple) else par, 'graph': g, 'q': q,
                'carrier': car, 'k': k})
    return jsonable(out), time.process_time() - t0


def colpath(path):
    return path[:-len('.jsonl')] + '-columns.jsonl' if path.endswith('.jsonl') else path + '.columns'


def load(path):
    """Pass-1 records with the pass-2 columns merged in (a column absent is undecided)."""
    recs = {skey(r): r for r in (json.loads(l) for l in open(path))}
    if os.path.exists(colpath(path)):
        for c in (json.loads(l) for l in open(colpath(path))):
            rec = recs[skey(c)]
            rec.update({key: v for key, v in c.items() if key.startswith('rm_') or key in ('cpu_rm', 'why_rm')})
            rec['task_cpu_rm'] = c['task_cpu']
    return sorted(recs.values(), key=skey)


def _pass(path, fn, tasks, workers, budget, used0, label):
    """Runs one pass; returns (stop reason or None, CPU used in total so far)."""
    from multiprocessing import Pool
    t0 = time.time()
    used = used0
    done = 0
    stop = None
    with open(path, 'w') as fh:
        pool = Pool(workers)
        try:
            for rec, cpu in pool.imap_unordered(fn, tasks, chunksize=1):
                rec['task_cpu'] = cpu
                fh.write(json.dumps(rec, sort_keys=True) + '\n')
                fh.flush()
                used += cpu
                done += 1
                if rec.get('control_failure'):
                    stop = 'control failure at %s: %s' % (ident(rec), rec['control_failure'])
                    break
                if used >= budget:
                    stop = 'total CPU limit reached (grid share %.0f s)' % budget
                    break
                if done % 250 == 0:
                    print('%s: done %d/%d, grid CPU %.0f s, wall %.0f s' % (label, done, len(tasks), used,
                                                                       time.time() - t0), flush=True)
        finally:
            pool.terminate()
            pool.join()
    print('%s: %d of %d instances written, wall %.0f s, grid CPU so far %.0f s'
          % (label, done, len(tasks), time.time() - t0, used), flush=True)
    return stop, used


def grid(path, workers=4, cpu_before=0.0):
    """Two passes: every instance's staged pipeline first (OUT.jsonl), then the RecMono+ columns
    (OUT-columns.jsonl), so that the labels and the verdict are complete before the investigation
    columns spend CPU; the 6 h limit counts both."""
    import resource
    insts = all_instances()
    print('instances (A6 selection, coinciding preparation sets run once): %d' % len(insts), flush=True)
    if len(insts) >= COUNT_STOP:
        print('hard stop: count %d >= %d' % (len(insts), COUNT_STOP))
        return False
    budget = TOTAL_CPU - cpu_before - RESERVE
    print('CPU before the grid %.0f s; grid share of the 6 h limit %.0f s' % (cpu_before, budget), flush=True)
    stop, used = _pass(path, run_task, [(spec, k) for spec, k, _ in insts], workers, budget, 0.0, 'pass 1')
    if not stop:
        signed = {skey(r): sgn(r) for r in (json.loads(l) for l in open(path))}
        tasks = [(spec, k, signed[skey({'fam': spec[0], 'par': list(spec[1]) if isinstance(spec[1], tuple)
                                        else spec[1], 'graph': spec[2], 'q': spec[3], 'carrier': spec[4],
                                        'k': k})]) for spec, k, _ in insts]
        stop, used = _pass(colpath(path), col_task, tasks, workers, budget, used, 'pass 2 (columns)')
    ch = resource.getrusage(resource.RUSAGE_CHILDREN)
    print('workers CPU (user+system, all children): %.0f s; reported task CPU %.0f s' % (ch.ru_utime + ch.ru_stime, used))
    if stop:
        print('HARD STOP: %s' % stop)
        return False
    print('grid done')
    return True


# ---------------------------------------------------------------- summary and verdict

LABELS = ('uninformative', 'monomial', 'classical-noisy', 'mixing', 'stochastic')
HEADS = ('Born-type candidate', 'exponent-other', 'non-Born rule', 'represents', 'undecided')
STAGES = ('label', 'LP', 'exponent', 'kgeneric')
FAMS = ['R1', 'R2', 'R3', 'R4/X', 'R4/E']
BIJ = {'R1': True, 'R2': True, 'R3': True, 'R4/X': False, 'R4/E': True}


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


def skey(r):
    return (r['fam'], json.dumps(r['par']), r['graph'], r['q'], r['carrier'], r['k'])


def col(rec, nm):
    v = rec.get('rm_' + nm)
    return None if v is None else v['value']


def tri(v):
    return {True: 'T', False: 'F', None: 'u'}[v]


def table(path):
    recs = load(path)
    print('# fam par graph q carrier k coords arc g | label dimQ G1cond monomial | embed head | '
          'undecided_stage | RecMono RecMono+pt RecMono+prep')
    for r in recs:
        print('%s %s %s %d %s %d %s %s %s | %s %s %s %s | %s %s | %s | %s %s %s' % (
            r['fam'], json.dumps(r['par']).replace(' ', ''), r['graph'], r['q'], r['carrier'], r['k'],
            r['coords'], json.dumps(r['arc']).replace(' ', ''), r['g'], r['label'], r.get('dimQ', '-'),
            r.get('G1cond', '-'), r.get('monomial', '-'), r.get('embed', '-'), r.get('head', '-'),
            r['undecided_stage'] or '-', tri(sgn(r)), tri(col(r, 'pt')), tri(col(r, 'prep'))))


def summary(path, nonnative_path):
    from collections import Counter, defaultdict
    recs = load(path)
    nonnative = [json.loads(l) for l in open(nonnative_path)] if nonnative_path else []
    P = print
    n_expected = len(all_instances())
    P('grid instances written: %d of %d' % (len(recs), n_expected))
    cpu1 = sum(r.get('task_cpu', 0) for r in recs)
    cpu2 = sum(r.get('task_cpu_rm', 0) for r in recs)
    P('grid CPU (worker task CPU, model construction included): pass 1 %.0f s, pass 2 (columns) %.0f s, '
      'total %.0f s; max per instance (stages) %.1f s, (columns) %.1f s; column records written %d'
      % (cpu1, cpu2, cpu1 + cpu2, max([r.get('cpu', 0) for r in recs] or [0]),
         max([r.get('cpu_rm', 0) for r in recs] or [0]), sum(1 for r in recs if 'cpu_rm' in r)))
    fails = [r for r in recs if r.get('control_failure')]
    P('control failures over the instances: %d' % len(fails))
    for r in fails[:20]:
        P('  %s: %s' % (ident(r), r['control_failure']))
    dec = [r for r in recs if 'label' in r['stages']]
    g2 = [r for r in dec if r['monomial'] and not r['G1cond']]
    P('K-G: G1 condition true and non-monomial: %d; G2 counterexamples (monomial, G1 condition false): %d'
      % (sum(1 for r in dec if r['G1cond'] and not r['monomial']), len(g2)))
    if g2:
        P('  first G2 counterexample: %s (dimQ=%d)' % (ident(g2[0]), g2[0]['dimQ']))
    P('K-exhaust failures: %d; K-exact rank mismatches: %d; effect-closure mismatches: %d'
      % (sum(1 for r in dec if r['label'] == 'K-exhaust failure'),
         sum(1 for r in dec if any(x != r['dimQ'] for x in r['rank_mod'])),
         sum(1 for r in dec if r.get('effects_consistent') is False)))
    c5 = [r for r in dec if r.get('ctl5')]
    P('classification control (B13 item 5): instances with N = 0 in k^X and injective restriction: %d; '
      'labels among them %s; failures %d'
      % (len(c5), dict(Counter(r['label'] for r in c5)),
         sum(1 for r in c5 if r['label'] not in ('monomial', 'uninformative'))))
    green = not fails and len(recs) == n_expected
    P('instance controls green: %s%s' % (not fails, '' if len(recs) == n_expected else
                                         ' (grid incomplete: no verdict)'))
    by = defaultdict(list)
    for r in recs:
        by[family_of(r)].append(r)

    def lab_line(rs):
        c = Counter(r['label'] for r in rs)
        u = Counter(r['undecided_stage'] for r in rs if r['undecided_stage'])
        return ('%s | undecided per stage: %s' %
                (', '.join('%s %d' % (k, c[k]) for k in LABELS + ('undecided',) if c[k]),
                 ', '.join('%s %d' % (s_, u[s_]) for s_ in STAGES) if u else 'none'))
    P('')
    P('labels per family (all instances), with undecided counts per stage:')
    for fm in FAMS:
        P('  %-5s n=%5d  %s' % (fm, len(by[fm]), lab_line(by[fm])))
    P('  all   n=%5d  %s' % (len(recs), lab_line(recs)))
    for sub, cond in (('fixed-rest cylinders (one site free)', lambda r: r['fixed_rest']),
                      ('without single-site restriction (|A| <= n-2 sites or non-cylinder g)',
                       lambda r: not r['fixed_rest'] and (r['g'] != 'cyl' or len(r['arc']) <= (2 if r['graph'] == 'P2' else int(r['graph'][1:])) - 2))):
        P('labels per family, %s:' % sub)
        for fm in FAMS:
            rs = [r for r in by[fm] if cond(r)]
            P('  %-5s n=%5d  %s' % (fm, len(rs), lab_line(rs)))
    P('')
    P('mixing: LP sub-labels and exponent heads per family (undecided counted per stage):')
    for fm in FAMS:
        mx = [r for r in by[fm] if r['label'] == 'mixing']
        P('  %-5s mixing=%d  sub-label %s  heads %s' % (
            fm, len(mx), dict(Counter(r.get('embed', 'undecided') for r in mx)),
            dict(Counter(r.get('head', 'undecided') for r in mx))))
    P('')
    P('non-monomial instances (classical-noisy, mixing, stochastic):')
    for r in recs:
        if r['label'] in ('classical-noisy', 'mixing', 'stochastic'):
            extra = ''
            if r['label'] in ('classical-noisy', 'mixing'):
                extra = ' rays=%d points=%d dimM=%d' % (r['n_rays'], r['n_points'], r['dimM'])
            if r['label'] == 'mixing':
                extra += ' embed=%s exp=%s head=%s' % (r.get('embed', 'undecided'), r.get('exponent'),
                                                       r.get('head', 'undecided'))
                if 'kgeneric' in r:
                    extra += ' K-generic=%s' % r['kgeneric']
                if r['undecided_stage']:
                    extra += ' undecided from stage %s' % r['undecided_stage']
            P('  %s: %s dimQ=%d G1=%s%s' % (ident(r), r['label'], r['dimQ'], r['G1cond'], extra))
    P('')
    P('undecided instances (stage, reason):')
    for r in recs:
        if r['undecided_stage']:
            P('  %s: %s (%s)' % (ident(r), r['undecided_stage'], r.get('why')))
    # --- the three record classes (B7; B13 item 4)
    P('')
    P('record classes per family: signed RecMono, pointwise non-negative RecMono+pt, preparation-mixture '
      'RecMono+prep (T true, F false, u undecided):')
    for fm in FAMS + ['all']:
        rs = recs if fm == 'all' else by[fm]
        cs = Counter(tri(sgn(r)) for r in rs)
        cp = Counter(tri(col(r, 'pt')) for r in rs)
        cq = Counter(tri(col(r, 'prep')) for r in rs)
        P('  %-5s RecMono T=%d F=%d u=%d | RecMono+pt T=%d F=%d u=%d | RecMono+prep T=%d F=%d u=%d'
          % (fm, cs['T'], cs['F'], cs['u'], cp['T'], cp['F'], cp['u'], cq['T'], cq['F'], cq['u']))
    P('joint readings (RecMono, RecMono+pt, RecMono+prep) per family, rows where the three differ marked *:')
    for fm in FAMS + ['all']:
        rs = recs if fm == 'all' else by[fm]
        c = Counter((tri(sgn(r)), tri(col(r, 'pt')), tri(col(r, 'prep'))) for r in rs)
        P('  %-5s %s' % (fm, ', '.join('%s%s%s%s %d' % (a, b, cc, '*' if len({a, b, cc} - {'u'}) > 1 else '', n)
                                       for (a, b, cc), n in sorted(c.items()))))
    P('instances where the classes differ, by label (decided columns only):')
    for fm in FAMS:
        rs = [r for r in by[fm] if sgn(r) is not None and col(r, 'pt') is not None and col(r, 'prep') is not None]
        diff = [r for r in rs if len({sgn(r), col(r, 'pt'), col(r, 'prep')}) > 1]
        P('  %-5s %d of %d: %s' % (fm, len(diff), len(rs), dict(Counter(
            (r['label'], tri(sgn(r)) + tri(col(r, 'pt')) + tri(col(r, 'prep'))) for r in diff))))
    P('columns undecided (60 s limit of B7, or pass 2 not reached): pt %d, prep %d; column CPU total %.0f s'
      % (sum(1 for r in recs if col(r, 'pt') is None), sum(1 for r in recs if col(r, 'prep') is None),
         sum(r.get('cpu_rm', 0) for r in recs)))
    # P1-P5 per definition, per instance
    both = [r for r in dec]
    for nm in ('pt', 'prep'):
        rs = [r for r in both if col(r, nm) is not None]
        p1 = [r for r in rs if col(r, nm) and not r['monomial']]
        p3 = [r for r in rs if BIJ[family_of(r)] and col(r, nm) and not r['G1cond']]
        p4 = [r for r in rs if r['G1cond'] and not col(r, nm)]
        inq = [r for r in recs if r.get('rm_' + nm) and not r['rm_' + nm]['in_Q']]
        P('RecMono+%s: decided on %d label-certified instances; (P1) violations (RecMono+%s and not RecMono): %d; '
          'witness columns outside Q: %d; (P3) refuting instances (bijective family, RecMono+%s, not Cond): %d%s; '
          '(P4) refuting instances (Cond, not RecMono+%s): %d%s'
          % (nm, len(rs), nm, len(p1), len(inq), nm, len(p3), (' first: ' + ident(p3[0])) if p3 else '',
             nm, len(p4), (' first: ' + ident(p4[0])) if p4 else ''))
    sub = [r for r in recs if r.get('rm_prep') is not None]
    P('RecMono+prep implies RecMono+pt on every instance where both are decided: %s; prep atoms within pt atoms: %s'
      % (all(not col(r, 'prep') or col(r, 'pt') for r in sub), all(r['rm_prep']['subset_of_pt'] for r in sub)))
    # --- K-reach records
    P('')
    P('K-reach records (a: witness instance; b: proved unreachability; c: reach-undetermined); sub-labels '
      'by LP decisions only:')
    reach = {}
    for fm in FAMS:
        reach[fm] = {}
        for lab in LABELS + ('simplex-embeddable', 'nonclassical') + HEADS:
            if lab in LABELS:
                w = [r for r in by[fm] if r['label'] == lab]
            elif lab in ('simplex-embeddable', 'nonclassical'):
                w = [r for r in by[fm] if r['label'] == 'mixing' and r.get('embed') == lab]
            else:
                w = [r for r in by[fm] if r['label'] == 'mixing' and r.get('head') == lab]
            if w:
                reach[fm][lab] = 'a'
                rr = 'a (%s)' % ident(w[0])
            elif lab == 'stochastic' and BIJ[fm]:
                reach[fm][lab] = 'b'
                rr = 'b (G4: the rule is a bijection)'
            else:
                reach[fm][lab] = 'c'
                rr = 'c'
            P('  %-5s %-20s %s' % (fm, lab, rr))
    # --- unit verdict (AMEND-2 B6); every grid instance is native
    nat = recs
    mx = [r for r in nat if r['label'] == 'mixing']
    und_sub = [r for r in mx if 'LP' not in r['stages']]
    und_rec = [r for r in nat if r['label'] == 'undecided']
    nn_mix = [r for r in nonnative if r['label'] == 'mixing']
    mixing_undet = [fm for fm in FAMS if reach[fm]['mixing'] in ('b', 'c')]
    if any(r.get('embed') == 'nonclassical' for r in mx):
        verdict, supplies = 'native mixing / nonclassical', 'a polytope mixing action, simplex-embeddable: no'
    elif und_sub:
        verdict = 'native mixing; sub-label undetermined for %d instances' % len(und_sub)
        supplies = 'a polytope mixing action, simplex-embeddable: undetermined'
    elif any(r.get('embed') == 'simplex-embeddable' for r in mx):
        verdict, supplies = 'native mixing / simplex-embeddable', 'a polytope mixing action, simplex-embeddable: yes'
    elif any(r['label'] == 'stochastic' for r in nat):
        verdict, supplies = 'native stochastic', 'a stochastic one'
    elif any(r['label'] == 'classical-noisy' for r in nat):
        verdict, supplies = 'native classical-noisy', 'a classical-noisy one'
    elif nn_mix:
        verdict, supplies = 'mixing-non-native-only', 'only non-native ones'
    elif all(r['label'] in ('monomial', 'uninformative') for r in nat) and not mixing_undet:
        verdict, supplies = 'none in the class', 'no non-monomial action'
    else:
        verdict, supplies = 'undecided', 'an undecided set of actions'
    P('')
    P('non-native instances other than the controls (K-red, reported): %d, labels %s'
      % (len(nonnative), dict(Counter(r['label'] for r in nonnative))))
    P('controls green (instances): %s' % green)
    if green:
        line = 'unit verdict (AMEND-2 B6 precedence): %s' % verdict
        if und_rec:
            line += '; %d instances undecided; labels above the stated one are not excluded' % len(und_rec)
        P(line)
        hl = next((h for h in HEADS if any(r.get('head', 'undecided') == h for r in mx)), None)
        P('headline mixing exponent head: %s' % hl)
        g2s = ('refuted (kernel: g2_bij_counter)' + (', and at instance %s' % ident(g2[0]) if g2 else ''))
        reach_s = '; '.join('%s mixing %s' % (fm, reach[fm]['mixing']) for fm in FAMS)
        P('verdict line: On the native class of PLAN section 3 with the AMEND-1 A6 grid, the native interface '
          'supplies %s%s; G1: proved; G2: %s; reach: %s.'
          % (supplies, (', exponent head: %s' % hl) if mx else '', g2s, reach_s))
    else:
        P('no verdict line: an instance control failed or the grid is incomplete')


if __name__ == '__main__':
    cmd = sys.argv[1]
    if cmd == 'controls':
        t0 = time.process_time()
        controls(sys.argv[2] if len(sys.argv) > 2 else None)
        sys.stderr.write('controls CPU %.1f s\n' % (time.process_time() - t0))
    elif cmd == 'grid':
        grid(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 4,
             float(sys.argv[4]) if len(sys.argv) > 4 else 0.0)
    elif cmd == 'summary':
        summary(sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else None)
    elif cmd == 'table':
        table(sys.argv[2])
    elif cmd == 'count':
        print(len(all_instances()))
