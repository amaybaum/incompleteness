"""BORN-NAT (#1059), AMEND-3: breadth-first staged run (stages 1, 2, 1D, 4, 5).

Usage (from the record directory):
  python3 comp/amend3.py controls OUTDIR          every control of the plan, AMEND-1, AMEND-2 and
                                                   AMEND-3 C8 at the frozen code; prints
                                                   'AMEND-3 controls green: True' when green
  python3 comp/amend3.py run OUTDIR CPU_BEFORE     stages 1, 2, 1D, 4 and 5 (only over green controls)
  python3 comp/amend3.py summary OUTDIR            counts per stratum and stage, the three record
                                                   classes, and the verdict text of AMEND-3 C10
  python3 comp/amend3.py replay OUTDIR             the independent checker over the stored
                                                   stage-4 certificates

Per-instance limits are CPU time of the worker process (ITIMER_PROF): 10 s for stages 1 and 2,
60 s for stages 1D, 4 and 5, each with the checker inside. Stage and stratum caps (C9) are CPU
time of the worker processes, read from /proc, model construction included. Floating point (I1)
only proposes; every reading rests on an exact certificate accepted by check2.
"""

import json
import os
import random
import signal
import sys
import time
from fractions import Fraction as Fr
from multiprocessing import Pipe, Process
from multiprocessing.connection import wait

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))   # for python3 -I

import natcore as NC
import frag as FG
import rules as RU
import check2 as CK
import run as RN
from natalg import lp_feasible

HERE = os.path.dirname(os.path.abspath(__file__))
REC = os.path.join(HERE, '..')
SEED = RN.SEED
HOUR = 3600.0
TOTAL = 11 * HOUR
RESERVE = 0.5 * HOUR
CAPS = {
    '1': {'R1': 0.25 * HOUR, 'R2': 0.5 * HOUR, 'R3': 1.0 * HOUR, 'R4/X': 1.25 * HOUR, 'R4/E': 1.0 * HOUR},
    '2': {'R1-preserved': 1.0 * HOUR, 'new': 1.0 * HOUR},
    '1D': {'all': 1.0 * HOUR},
    '4': {'all': 3.0 * HOUR},
    '5': {'all': 0.5 * HOUR},
}
LIM = {'1': 10, '2': 10, '1D': 60, '4': 60, '5': 60}
STRATA = ['R1', 'R2', 'R3', 'R4/X', 'R4/E']
FAMS = STRATA
CLK = os.sysconf('SC_CLK_TCK')
FLOAT_TOL = Fr(1, 10 ** 9)


def stratum_of(fam, car):
    if fam in ('R1a', 'R1b'):
        return 'R1'
    if fam == 'R4':
        return 'R4/' + car
    return fam


def spec_key(spec, k):
    fam, par, g, q, car = spec
    return (fam, json.dumps(list(par) if isinstance(par, tuple) else par), g, q, car, k)


def rec_key(r):
    return (r['fam'], json.dumps(r['par']), r['graph'], r['q'], r['carrier'], r['k'])


def ident(key):
    return '%s %s %s q=%d %s k=%d' % (key[0], key[1].replace(' ', ''), key[2], key[3], key[4], key[5])


# ---------------------------------------------------------------- instance list and order (C3.1)

def preserved_records():
    path = os.path.join(REC, 'amend2', 'grid.jsonl')
    return {rec_key(r): r for r in (json.loads(l) for l in open(path))}


def instance_plan():
    """All A6 instances with their stratum and model, the seeded model order per stratum, and the
    preserved/new split."""
    pres = preserved_records()
    models = {}
    order = []
    meta = {}
    for spec, k, pspec in RN.all_instances():
        key = spec_key(spec, k)
        models.setdefault(spec, []).append(key)
        meta[key] = pspec
        if spec not in order:
            order.append(spec)
    new = {s: [] for s in STRATA}
    old = []
    for spec in order:
        st = stratum_of(spec[0], spec[4])
        nk = [key for key in models[spec] if key not in pres]
        if nk:
            new[st].append((spec, nk))
        ok = [key for key in models[spec] if key in pres]
        if ok:
            old.append((spec, ok))
    for st in STRATA:
        random.Random('BORN-NAT AMEND-3:' + st).shuffle(new[st])
    random.Random('BORN-NAT AMEND-3:R1-preserved').shuffle(old)
    return new, old, pres, models, meta


def round_robin(groups):
    """groups: list of (stratum, [(spec, [keys])]) in stratum order; one model at a time."""
    out = []
    idx = {st: 0 for st, _ in groups}
    while True:
        any_ = False
        for st, ms in groups:
            if idx[st] < len(ms):
                spec, keys = ms[idx[st]]
                idx[st] += 1
                any_ = True
                for key in keys:
                    out.append((st, spec, key))
        if not any_:
            return out


# ---------------------------------------------------------------- worker-side stage functions

_MODEL = {}


def _model(spec):
    if spec not in _MODEL:
        if len(_MODEL) > 3:
            _MODEL.clear()
        fam, par, g, q, car = spec
        f, r, states = RU.build(fam, par, g, q, car)
        base = NC.Base(f, r)
        psets = RU.prep_sets(fam, g, q, f, r, states)
        _MODEL[spec] = (f, r, base, psets)
    return _MODEL[spec]


def _label(f, r, laws, base, name):
    """The AMEND-2 label stage with S1: classification, the checker, the B13 item 5 hypothesis and
    the per-instance controls. Returns (record fields, res, checker summary)."""
    inst = NC.Inst(f, r, laws, base)
    res = NC.classify(inst, cert=True, seed=SEED, s1=True)
    rj = RN.jsonable({k: v for k, v in res.items() if k != 'fragment'})
    sm = CK.check(f, r, laws, rj)
    applies, dvx = NC.classification_control(inst, res)
    rec = {key: res[key] for key in RN.REC_KEYS if key in res}
    rec['ctl5'] = applies
    rec['ctl5_dimVX'] = dvx
    rec['s1'] = res.get('s1')
    fails = RN.instance_failures(rec)
    if res['label'] == 'classical-noisy':
        # S2 (T-simp): the d certified extreme points are linearly independent (exact rank), so they
        # form a basis of Q; every effect is a readout probability, non-negative on them
        ok = FG.rank([list(x) for x in res['rays']]) == res['dimQ'] == len(res['rays'])
        rec['simplex_by_theorem'] = ok
        if not ok:
            fails.append('K-exact: classical-noisy extreme points not a basis')
    if fails:
        rec['control_failure'] = '; '.join(fails)
    return rec, res, rj, sm, inst


def _run_limited(limit, fn):
    RN.arm(limit)
    try:
        out = fn()
        RN.disarm()
        return 'done', out
    except RN.Timeout:
        RN.disarm()
        return 'cpu limit', None
    except NC.OrbitCap:
        RN.disarm()
        return 'orbit cap', None
    except AssertionError as e:
        RN.disarm()
        return 'checker rejection: %r' % (e,), None


def task_stage1(spec, key, limit):
    f, r, base, psets = _model(spec)
    laws = psets[key[5]][1]
    out = {'stage': '1', 'limit': limit}
    st, val = _run_limited(limit, lambda: _label(f, r, laws, base, ident(key)))
    out['status'] = st
    cert = None
    if st == 'done':
        rec, res, rj, sm, inst = val
        out.update(rec)
        cert = rj
    elif st.startswith('checker'):
        out['control_failure'] = 'K-exact: ' + st
    return out, cert


def task_stage2(spec, key, signed, limit):
    f, r, base, psets = _model(spec)
    laws = psets[key[5]][1]
    out = {'stage': '2', 'limit': limit, 'signed': signed}
    res = {}

    def go():
        inst = NC.Inst(f, r, laws, base)
        for nm, val in NC.recmono_plus(inst, signed):
            val = dict(val)
            val.pop('atoms', None)
            res['rm_' + nm] = val
    st, _ = _run_limited(limit, go)
    out['status'] = st
    out.update(RN.jsonable(res))
    if st.startswith('checker'):
        out['control_failure'] = 'K-exact: ' + st
    return out, None


def task_probe(spec, key, limit):
    """Admission of a preserved label-undecided instance to stage 1D (C3.2): S1 applies and the
    cycle count is at most a quarter of the point count."""
    f, r, base, psets = _model(spec)
    laws = psets[key[5]][1]

    def go():
        inst = NC.Inst(f, r, laws, base)
        res = NC.classify(inst, cert=False, seed=SEED, probe=True)
        return res.get('s1_probe'), res.get('label')
    st, val = _run_limited(limit, go)
    out = {'stage': '1D-admission', 'status': st}
    if st == 'done':
        pr, lab = val
        out['label_before_points'] = lab
        if pr is not None:
            out['n_points'] = pr['n_points']
            out['n_cycles'] = pr['n_cycles']
            out['admitted'] = pr['perm'] is not None and pr['n_points'] >= 4 * pr['n_cycles']
        else:
            out['admitted'] = False
    else:
        out['admitted'] = False
    return out, None


def replay_ok(rec_new, rec_old):
    keys = [k for k in RN.REC_KEYS if k in rec_old or k in rec_new] + ['ctl5']
    bad = [k for k in keys if rec_old.get(k) != rec_new.get(k)]
    return bad


# ---------------------------------------------------------------- stage 4: S3, S4, I1

def norm_vec(v):
    return tuple(Fr(x) for x in v)


def matvec(A, v):
    return [sum(a * b for a, b in zip(row, v)) for row in A]


def vecmat(y, A):
    d = len(A)
    return [sum(y[i] * A[i][j] for i in range(d)) for j in range(d)]


def s3_attempt(rays, effs, d, X=None, sep_in=None):
    """S3: the generators of the effect-dual cone, each decomposed exactly over the rays; separating
    covectors for the rays (the label stage's certified extremality covectors when given, each
    re-verified here; an exact LP otherwise). Returns (applies, certificate)."""
    if X is None:
        X = NC.cone_generators([list(e) for e in effs], d)
    if X is None:
        return False, {'reason': 'effect-dual cone not pointed'}
    cols = [[Fr(r[c]) for r in rays] for c in range(d)]
    dec = []
    for x in X:
        st, lam = lp_feasible(cols, [Fr(t) for t in x])
        if st != 'feasible':
            return False, {'reason': 'a generator of the effect-dual cone is outside the ray cone'}
        dec.append(lam)
    sep = []
    for i in range(len(rays)):
        y = None
        if sep_in is not None:
            y = [Fr(t) for t in sep_in[i]]
            dots = [sum(a * Fr(b) for a, b in zip(y, r)) for r in rays]
            if not (dots[i] < 0 and all(v >= 0 for j, v in enumerate(dots) if j != i)):
                y = None
        if y is None:
            others = [rays[j] for j in range(len(rays)) if j != i]
            st, y = lp_feasible([[Fr(o[c]) for o in others] for c in range(d)], [Fr(t) for t in rays[i]])
            if st != 'infeasible':
                return False, {'reason': 'a ray is in the cone of the others'}
        sep.append(y)
    return True, {'X': [[str(t) for t in x] for x in X], 'dec': [[str(t) for t in l] for l in dec],
                  'sep': [[str(t) for t in y] for y in sep]}


def _perm(vecs, f):
    idx = {tuple(v): i for i, v in enumerate(vecs)}
    out = []
    for v in vecs:
        j = idx.get(tuple(f(v)))
        if j is None:
            return None
        out.append(j)
    return out if len(set(out)) == len(out) else None


def mat_order(A, cap=720):
    d = len(A)
    I = [[Fr(int(i == j)) for j in range(d)] for i in range(d)]
    M = [list(r) for r in A]
    pw = [I]
    for m in range(1, cap + 1):
        if M == I:
            return m, pw
        pw.append(M)
        M = [[sum(M[i][k] * A[k][j] for k in range(d)) for j in range(d)] for i in range(d)]
    return None, None


def s4_setup(X, W, A, rays, unit, d, Ause=None):
    """S4: normalized generators (u(x) = 1; w(c) = 1 with c the sum of the rays), the permutations
    x -> A x and w -> w A^-1, checked exactly, and the orbits of the generator pairs. Returns None
    (with a reason) if the permutation property fails."""
    A = Ause if Ause is not None else A
    u = [Fr(t) for t in unit]
    c = [sum(Fr(r[i]) for r in rays) for i in range(d)]
    Xn = []
    for x in X:
        s = sum(a * b for a, b in zip(u, x))
        if s <= 0:
            return None, 'u(x) <= 0'
        Xn.append([Fr(t) / s for t in x])
    Wn = []
    for w in W:
        s = sum(a * b for a, b in zip(w, c))
        if s <= 0:
            return None, 'w(c) <= 0'
        Wn.append([Fr(t) / s for t in w])
    order, pw = mat_order(A)
    if order is None:
        return None, 'order of A not found'
    Ainv = pw[order - 1] if order > 1 else pw[0]
    pX = _perm(Xn, lambda v: matvec(A, v))
    pW = _perm(Wn, lambda v: vecmat(v, Ainv))
    if pX is None or pW is None:
        return None, 'A does not permute the generators'
    nW = len(Wn)
    seen = {}
    orbits = []
    for a in range(len(Xn)):
        for b in range(nW):
            if (a, b) in seen:
                continue
            O = []
            aa, bb = a, b
            while (aa, bb) not in seen:
                seen[(aa, bb)] = len(orbits)
                O.append(aa * nW + bb)
                aa, bb = pX[aa], pW[bb]
            orbits.append(O)
    return {'Xn': Xn, 'Wn': Wn, 'orbits': orbits, 'order': order, 'pw': pw}, None


FLOAT_ENTRY_GUARD = 4 * 10 ** 7     # largest float column matrix (entries) built per solve


def _float_phase1(Cf, b, tlim):
    """I1's floating-point phase I (proposal only): min sum(a+ + a-) s.t. C s + a+ - a- = b."""
    import numpy as np
    from scipy.optimize import linprog
    m, n = Cf.shape
    Aeq = np.hstack([Cf, np.eye(m), -np.eye(m)])
    cost = np.concatenate([np.zeros(n), np.ones(2 * m)])
    t0, w0 = time.process_time(), time.time()
    try:
        res = linprog(cost, A_eq=Aeq, b_eq=np.array([float(x) for x in b]), bounds=(0, None),
                      method='highs-ds', options={'time_limit': max(tlim, 0.01), 'presolve': True})
    except Exception as e:
        return None, None, None, {'error': repr(e), 'cpu': time.process_time() - t0,
                                  'wall': time.time() - w0}
    diag = {'status': int(res.status), 'cpu': time.process_time() - t0, 'wall': time.time() - w0}
    if res.status != 0:
        return None, None, None, diag
    diag['opt'] = float(res.fun)
    marg = list(res.eqlin.marginals) if res.eqlin is not None else None
    return res.fun, list(res.x[:n]), marg, diag


def lp_i1(rays, effs, A, unit, d, t_end, reduce=True, inject=None, expand=True, Ause=None, X=None):
    """The B3 LP under S4 (if its permutation property holds, checked exactly) with the I1 solver.
    Certificates are exact and expanded to every generator pair. Returns (reading, data, info);
    reading None if no certificate was found before t_end (process CPU time)."""
    import numpy as np
    W = NC.cone_generators([list(r) for r in rays], d)
    if X is None:
        X = NC.cone_generators([list(e) for e in effs], d)
    info = {'solves': []}
    if W is None or X is None:
        return None, None, dict(info, reason='cone not full-dimensional')
    setup, why = (s4_setup(X, W, A, rays, unit, d, Ause) if reduce else (None, 'not requested'))
    info['s4'] = setup is not None
    nX, nW = len(X), len(W)
    if setup is None:
        info['s4_fallback'] = why
        Xn = [[Fr(t) for t in x] for x in X]
        Wn = [[Fr(t) for t in w] for w in W]
        orbits = None
    else:
        Xn, Wn, orbits = setup['Xn'], setup['Wn'], setup['orbits']
        info['order'] = setup['order']
    ncol = nX * nW
    nO = ncol if orbits is None else len(orbits)
    info['n_cols'] = ncol
    info['n_orbits'] = nO
    b = [Fr(int(i == j)) for i in range(d) for j in range(d)]

    def members(o):
        return [o] if orbits is None else orbits[o]

    def colO(o):
        out = [Fr(0)] * (d * d)
        for j in members(o):
            x, w = Xn[j // nW], Wn[j % nW]
            for i in range(d):
                if x[i]:
                    for k in range(d):
                        out[i * d + k] += x[i] * w[k]
        return out

    def zdots(Z):
        """z(c_O) for every orbit, through Z w then x.(Z w)."""
        Zw = [[sum(Z[i][k] * w[k] for k in range(d)) for i in range(d)] for w in Wn]
        val = {}
        for o in range(nO):
            s_ = Fr(0)
            for j in members(o):
                x, zw = Xn[j // nW], Zw[j % nW]
                s_ += sum(x[i] * zw[i] for i in range(d))
            val[o] = s_
        return val
    data_base = {'X': [[str(t) for t in x] for x in Xn], 'W': [[str(t) for t in w] for w in Wn]}

    def expand_vec(J, v):
        vec = [Fr(0)] * ncol
        for o, t in zip(J, v):
            for j in members(o):
                vec[j] = t
        return vec

    def feasible_cert(J):
        cols = [colO(o) for o in J]
        st, v = lp_feasible([[c[k] for c in cols] for k in range(d * d)], b)
        if st != 'feasible':
            return None
        return dict(data_base, status='feasible', vec=[str(t) for t in expand_vec(J, v)])

    def farkas_cert(z):
        Z = [[Fr(z[i * d + k]) for k in range(d)] for i in range(d)]
        if sum(Z[i][i] for i in range(d)) >= 0:
            return None
        if any(v < 0 for v in zdots(Z).values()):
            return None
        if setup is not None and expand:
            m = setup['order']
            pw = setup['pw']
            Y = [[Fr(0)] * d for _ in range(d)]
            for g in range(m):
                Ag = pw[g]
                Agi = pw[(m - g) % m]
                T1 = [[sum(Ag[k][i] * Z[k][l] for k in range(d)) for l in range(d)] for i in range(d)]
                for i in range(d):
                    for j in range(d):
                        Y[i][j] += sum(T1[i][l] * Agi[j][l] for l in range(d)) / m
        else:
            Y = Z
        return dict(data_base, status='infeasible', vec=[str(Y[i][k]) for i in range(d) for k in range(d)])

    opt = s = marg = None
    if inject is not None:
        opt, s, marg = inject.get('opt'), inject.get('s'), inject.get('marg')
        info['solves'].append({'injected': True})
    elif nO * d * d <= FLOAT_ENTRY_GUARD:
        Xf = np.array([[float(t) for t in x] for x in Xn])
        Wf = np.array([[float(t) for t in w] for w in Wn])
        full = np.einsum('ai,bk->ikab', Xf, Wf).reshape(d * d, ncol)
        if orbits is None:
            Cf = full
        else:
            idx = np.array([j for O in orbits for j in O])
            starts = np.cumsum([0] + [len(O) for O in orbits[:-1]])
            Cf = np.add.reduceat(full[:, idx], starts, axis=1)
            del idx
        del full
        opt, s, marg, diag = _float_phase1(Cf, b, t_end - time.process_time())
        del Cf
        info['solves'].append(diag)
    else:
        info['solves'].append({'skipped': 'float column matrix above the size guard'})
    J = []
    cert = None
    if opt is not None:
        J = [o for o, t in enumerate(s) if t > 1e-12] if s is not None else []

        def try_feasible():
            return feasible_cert(J) if J else None

        def try_infeasible():
            if marg is None:
                return None
            return farkas_cert([Fr(-t).limit_denominator(10 ** 6) for t in marg])
        branches = (try_feasible, try_infeasible) if opt <= 1e-9 else (try_infeasible, try_feasible)
        for br in branches:
            if time.process_time() > t_end:
                break
            cert = br()
            if cert is not None:
                info['route'] = 'I1 ' + br.__name__[4:]
                break
    if cert is None:
        # B3 exact column generation over the (orbit) columns, J added to the start set
        info['route'] = 'exact column generation'
        Jc = sorted(set(range(min(nO, d * d))) | set(J))
        while True:
            if time.process_time() > t_end:
                return None, None, info
            cols = [colO(o) for o in Jc]
            st, v = lp_feasible([[c[k] for c in cols] for k in range(d * d)], b)
            if st == 'feasible':
                cert = dict(data_base, status='feasible', vec=[str(t) for t in expand_vec(Jc, v)])
                break
            Z = [[v[i * d + k] for k in range(d)] for i in range(d)]
            zd = zdots(Z)
            viol = [o for o in range(nO) if zd[o] < 0]
            if not viol:
                cert = farkas_cert(v)
                break
            Jc = sorted(set(Jc) | set(viol[:max(d * d, 1)]))
    reading = 'simplex-embeddable' if cert['status'] == 'feasible' else 'nonclassical'
    return reading, cert, info


def task_stage4(spec, key, old, limit, store=True):
    """Stage 4 for one candidate: regeneration under K-replay, the B3 preconditions, S3, then the LP
    under S4 with I1, and the checker; one 60 s CPU budget."""
    f, r, base, psets = _model(spec)
    laws = psets[key[5]][1]
    out = {'stage': '4', 'limit': limit}
    cert = {}
    t0 = time.process_time()
    t_end = t0 + limit

    def go():
        rec, res, rj, sm, inst = _label(f, r, laws, base, ident(key))
        bad = replay_ok(rec, old)
        if bad:
            out['control_failure'] = 'K-replay mismatch: %s' % bad
            return
        out['replay'] = True
        if rec['label'] != 'mixing':
            out['control_failure'] = 'K-exact: stage-4 candidate not mixing'
            return
        fr = res['fragment']
        if fr['effects'] is None:
            out['why'] = 'effect cap'
            return
        rays, A, unit, effs, d = sm['ctx']
        if len(rays) <= d:
            out['control_failure'] = 'K-exact: candidate with at most d rays'
            return
        pre, pcert = NC.lp_preconditions(rays, effs, unit, d)
        if pre is not None:
            out['control_failure'] = 'K-exact: LP precondition: ' + pre
            return
        CK.check_preconditions(pcert, rays, effs, unit, d)
        out['n_effects'] = len(effs)
        X = NC.cone_generators([list(e) for e in effs], d)
        ext = [p['cert'] for p in rj['points'] if p['status'] == 'infeasible']
        ok3, c3 = s3_attempt(rays, effs, d, X=X, sep_in=ext if len(ext) == len(rays) else None)
        out['s3_applies'] = ok3
        if ok3:
            try:
                CK.check_s3(c3, rays, effs, unit, d)
                out['nonclassical_by_S3'] = True
                out['embed'] = 'nonclassical'
                out['embed_source'] = 'S3'
                cert['s3'] = c3
                cert['ctx'] = RN.jsonable([rays, A, unit, effs, d])
                return
            except AssertionError as e:
                out['s3_rejected'] = repr(e)
        else:
            out['s3_reason'] = c3.get('reason')
        reading, data, info = lp_i1(rays, effs, A, unit, d, t_end, X=X)
        out['lp_info'] = info
        if reading is None:
            out['why'] = 'no certificate within the limit'
            return
        CK._check_lp(reading, data, rays, effs, d)
        out['embed'] = reading
        out['embed_source'] = 'LP'
        cert['lp'] = data
        cert['ctx'] = RN.jsonable([rays, A, unit, effs, d])
    st, _ = _run_limited(limit, go)
    out['status'] = st if 'control_failure' not in out else 'control failure'
    if st.startswith('checker'):
        out['control_failure'] = 'K-exact: ' + st
    if 'embed' not in out and 'control_failure' not in out:
        out['status'] = 'undecided' if st == 'done' else st
    out['cpu_in_task'] = time.process_time() - t0
    return out, (cert or None)


def task_stage5(spec, key, old, limit):
    f, r, base, psets = _model(spec)
    laws = psets[key[5]][1]
    out = {'stage': '5', 'limit': limit}
    cert = {}

    def go():
        rec, res, rj, sm, inst = _label(f, r, laws, base, ident(key))
        bad = replay_ok(rec, old)
        if bad:
            out['control_failure'] = 'K-replay mismatch: %s' % bad
            return
        out['replay'] = True
        fr = res['fragment']
        rays, A, unit, effs, d = sm['ctx']
        dec = FG.decide(fr)
        for k_, v in dec.items():
            CK._check_exponent(k_[0] + str(k_[1]), RN.jsonable([v[0], v[1]]), rays, A, effs, d)
        out['exponent'] = {k_[0] + str(k_[1]): v[0] for k_, v in dec.items()}
        cert['exponent'] = RN.jsonable({k_[0] + str(k_[1]): [v[0], v[1]] for k_, v in dec.items()})
        cert['ctx'] = RN.jsonable([rays, A, unit, effs, d])
        yes = [k_ for k_, v in dec.items() if v[0] == 'yes']
        gen = {}
        if yes:
            o, per, rej, yc = FG.k_generic(fr, SEED, ident(key), lp_feasible, yes)
            RN.verify_yes_independent_all(yc)
            gen = dict(o)
            out['kgeneric'] = {kk[0] + str(kk[1]): v for kk, v in o.items()}
        out['head'] = FG.head(dec, gen)
    st, _ = _run_limited(limit, go)
    out['status'] = st if 'control_failure' not in out else 'control failure'
    if st.startswith('checker'):
        out['control_failure'] = 'K-exact: ' + st
    return out, (cert or None)


def task_burn(spec, key, secs):
    t0 = time.process_time()
    x = 0
    while time.process_time() - t0 < secs:
        x += 1
    return {'stage': 'burn', 'status': 'done'}, None


def run_task(kind, args):
    if kind == '1':
        spec, key, limit = args
        return task_stage1(spec, key, limit)
    if kind == '2':
        spec, key, signed, limit = args
        return task_stage2(spec, key, signed, limit)
    if kind == '1D':
        spec, key, mode, info, limit = args
        outs = []
        cert = None
        signed = info.get('signed')
        if mode == 'admit':
            pr, _ = task_probe(spec, key, limit)
            outs.append(pr)
            if not pr['admitted']:
                return {'stage': '1D', 'mode': mode, 'parts': outs}, None
        if mode in ('admit', 'stage1'):
            o1, cert = task_stage1(spec, key, limit)
            outs.append(o1)
            if o1['status'] != 'done' or o1.get('control_failure'):
                return {'stage': '1D', 'mode': mode, 'parts': outs}, cert
            signed = o1.get('monomial')
            if info.get('stage2_done'):
                return {'stage': '1D', 'mode': mode, 'parts': outs}, cert
        o2, _ = task_stage2(spec, key, signed, limit)
        outs.append(o2)
        return {'stage': '1D', 'mode': mode, 'parts': outs}, cert
    if kind == '4':
        spec, key, old, limit = args
        return task_stage4(spec, key, old, limit)
    if kind == '5':
        spec, key, old, limit = args
        return task_stage5(spec, key, old, limit)
    if kind == 'burn':
        spec, key, secs = args
        return task_burn(spec, key, secs)
    raise ValueError(kind)


def worker_main(conn):
    os.nice(0)
    while True:
        msg = conn.recv()
        if msg is None:
            return
        tid, kind, args = msg
        try:
            out, cert = run_task(kind, args)
        except Exception as e:      # an unexpected exception is a K-exact failure of that task
            out, cert = {'stage': kind, 'status': 'error',
                         'control_failure': 'unexpected exception: %r' % (e,)}, None
        conn.send((tid, RN.jsonable(out), RN.jsonable(cert) if cert else None))


# ---------------------------------------------------------------- scheduler (C3.1, C9)

def proc_cpu(pid):
    try:
        with open('/proc/%d/stat' % pid) as fh:
            parts = fh.read().rsplit(')', 1)[1].split()
        return (int(parts[11]) + int(parts[12])) / CLK
    except (OSError, IndexError, ValueError):
        return None


class Worker:
    def __init__(self):
        self.conn, child = Pipe()
        self.p = Process(target=worker_main, args=(child,), daemon=True)
        self.p.start()
        child.close()
        self.task = None
        self.cpu0 = None
        self.dead_cpu = 0.0          # CPU of terminated workers is read before termination

    def cpu(self):
        c = proc_cpu(self.p.pid)
        return c if c is not None else 0.0

    def kill(self):
        c = self.cpu()
        self.p.terminate()
        self.p.join()
        return c


class Ledger:
    """CPU of the whole run: stages (worker task CPU), the master process, and earlier items."""

    def __init__(self, before):
        self.before = before
        self.tasks = 0.0
        self.t0 = time.process_time()

    def master(self):
        return time.process_time() - self.t0

    def total(self):
        return self.before + self.tasks + self.master()


def run_stage(name, queue, caps, bucket_of, ledger, out_path, cert_path, nworkers=4, log=print,
              total_limit=TOTAL - RESERVE, extra_stop=None):
    """queue: list of (stratum, task_kind, args, key) in the fixed order. caps: bucket -> CPU s.
    Returns a report: used per bucket and stratum, completed, stopped, not-run, and whether the total
    limit was reached. Records are written as they complete."""
    used = {b: 0.0 for b in caps}
    used_st = {}
    cap = dict(caps)
    exhausted = set()
    released = {b: False for b in caps}
    pending = list(range(len(queue)))
    workers = [Worker() for _ in range(nworkers)]
    running = {}
    stopped, notrun, done = [], [], []
    total_hit = False
    control_stop = None
    fo = open(out_path, 'a')
    import gzip
    fc = gzip.open(cert_path, 'at') if cert_path else None
    pos = 0

    def bucket_left(b):
        return [i for i in pending if bucket_of(queue[i][0]) == b]

    def live(b):
        s = used[b]
        for w in workers:
            if w.task is not None and bucket_of(queue[w.task][0]) == b:
                s += max(w.cpu() - w.cpu0, 0.0)
        return s

    def release_check():
        for b in caps:
            if released[b] or b in exhausted:
                continue
            if not bucket_left(b) and not any(w.task is not None and bucket_of(queue[w.task][0]) == b
                                              for w in workers):
                released[b] = True
                rest = max(cap[b] - used[b], 0.0)
                others = [c for c in caps if c != b and not released[c] and c not in exhausted
                          and (bucket_left(c) or any(w.task is not None and bucket_of(queue[w.task][0]) == c
                                                     for w in workers))]
                for c in others:
                    cap[c] += rest / len(others)
                if others:
                    cap[b] -= rest
    try:
        while pending or any(w.task is not None for w in workers):
            release_check()
            # dispatch in the fixed order, skipping exhausted buckets
            for w in workers:
                if w.task is not None or control_stop or total_hit:
                    continue
                while pending and bucket_of(queue[pending[0]][0]) in exhausted:
                    notrun.append(pending.pop(0))
                if not pending:
                    break
                i = pending.pop(0)
                st, kind, args, key = queue[i]
                w.task = i
                w.cpu0 = w.cpu()
                w.conn.send((i, kind, args))
            ready = wait([w.conn for w in workers if w.task is not None], timeout=0.5)
            for w in workers:
                if w.task is not None and w.conn in ready:
                    try:
                        tid, out, cert = w.conn.recv()
                    except (EOFError, OSError):
                        tid, out, cert = w.task, {'status': 'error', 'control_failure':
                                                  'worker process ended without a result'}, None
                        w.p.join(timeout=5)
                        workers[workers.index(w)] = Worker()
                    c = max(w.cpu() - w.cpu0, 0.0)
                    st, kind, args, key = queue[tid]
                    b = bucket_of(st)
                    used[b] += c
                    used_st[st] = used_st.get(st, 0.0) + c
                    ledger.tasks += c
                    rec = {'key': list(key), 'stratum': st, 'stage': name, 'task_cpu': c}
                    rec.update(out)
                    fo.write(json.dumps(rec, sort_keys=True) + '\n')
                    fo.flush()
                    if cert and fc:
                        fc.write(json.dumps({'key': list(key), 'stage': name, 'cert': cert}, sort_keys=True) + '\n')
                        fc.flush()
                    done.append(tid)
                    w.task = None
                    if rec.get('control_failure') or any(p.get('control_failure') for p in rec.get('parts', [])):
                        control_stop = '%s at %s: %s' % (name, ident(key), rec.get('control_failure') or
                                                         [p.get('control_failure') for p in rec['parts']])
            if extra_stop is not None and not control_stop:
                why = extra_stop()
                if why:
                    control_stop = why
            # caps and the total
            for b in caps:
                if b not in exhausted and live(b) >= cap[b]:
                    exhausted.add(b)
            run_cpu = sum(max(w.cpu() - w.cpu0, 0.0) for w in workers if w.task is not None)
            if ledger.total() + run_cpu >= total_limit:
                total_hit = True
            for wi, w in enumerate(workers):
                if w.task is None:
                    continue
                st = queue[w.task][0]
                if bucket_of(st) in exhausted or control_stop or total_hit:
                    c = max(w.kill() - w.cpu0, 0.0)
                    b = bucket_of(st)
                    used[b] += c
                    used_st[st] = used_st.get(st, 0.0) + c
                    ledger.tasks += c
                    key = queue[w.task][3]
                    fo.write(json.dumps({'key': list(key), 'stratum': st, 'stage': name, 'status': 'stopped',
                                         'task_cpu': c}, sort_keys=True) + '\n')
                    fo.flush()
                    stopped.append(w.task)
                    workers[wi] = Worker()
            if control_stop or total_hit:
                notrun.extend(pending)
                pending = []
    finally:
        for w in workers:
            if w.task is None:
                try:
                    w.conn.send(None)
                except (BrokenPipeError, OSError):
                    pass
            w.p.join(timeout=5)
            if w.p.is_alive():
                w.p.terminate()
        fo.close()
        if fc:
            fc.close()
    rep = {'stage': name, 'caps': caps, 'final_caps': cap, 'used': used, 'used_stratum': used_st,
           'n_tasks': len(queue), 'done': len(done), 'stopped': [list(queue[i][3]) for i in stopped],
           'not_run': [list(queue[i][3]) for i in notrun], 'exhausted': sorted(exhausted),
           'total_hit': total_hit, 'control_stop': control_stop}
    log('stage %s: %d of %d tasks done, %d stopped, %d not run; CPU %s; total so far %.0f s%s'
        % (name, len(done), len(queue), len(stopped), len(notrun),
           {b: round(v) for b, v in used.items()}, ledger.total(),
           ('; CONTROL STOP: ' + control_stop) if control_stop else ''))
    return rep


# ---------------------------------------------------------------- off-grid fragments (B4, C8)

def square():
    f, r, preps = RN.four_cycle()
    res = NC.classify(NC.Inst(f, r, preps, NC.Base(f, r)), cert=True, seed=SEED)
    return res['fragment'], res


def lfrags():
    """B4's L1-L8 as run.py builds them, the full-dual hexagon of K-S3, and the maps of C8."""
    F = Fr
    sq, _ = square()
    hexv = [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
    hex_rays = [[F(1), F(a), F(b)] for a, b in hexv]
    hex_w = []
    for k in range(6):
        (a1, b1), (a2, b2) = hexv[k], hexv[(k + 1) % 6]
        det = F(a1 * b2 - a2 * b1)
        hex_w.append(((F(1, 2) * b2 - F(1, 4) * b1) / det, (a1 * F(1, 4) - a2 * F(1, 2)) / det))
    hex_e = [[F(1, 2), a, b] for a, b in hex_w]
    hex_u = [F(1), F(0), F(0)]

    def noisy(effs, u, eta):
        return [[(1 - eta) * a + eta * b / 2 for a, b in zip(e, u)] for e in effs]
    sq_rays = [[Fr(x) for x in r_] for r_ in sq['rays']]
    sq_e = [[F(1), F(0), F(0)], [F(1), F(-1), F(1)], [F(0), F(0), F(1)], [F(0), F(1), F(0)]]
    sq_u = [F(2), F(0), F(2)]
    tri = [[F(1), F(0), F(0)], [F(0), F(1), F(0)], [F(0), F(0), F(1)]]
    tri_u = [F(1), F(1), F(1)]
    full_hex = [[F(1, 2), F(-a, 2), F(-b, 2)] for a, b in ((1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1))]
    Asq = [[Fr(x) for x in row] for row in sq['A']]
    R = [[F(1), F(0), F(0)], [F(0), F(1), F(-1)], [F(0), F(1), F(0)]]
    C3 = [[F(0), F(0), F(1)], [F(1), F(0), F(0)], [F(0), F(1), F(0)]]
    L = {
        'L1': (sq_rays, [[Fr(x) for x in e] for e in sq['effects']], [Fr(x) for x in sq['unit']], 'nonclassical', Asq),
        'L2': (hex_rays, hex_e + [hex_u], hex_u, 'nonclassical', R),
        'L3': (hex_rays, noisy(hex_e, hex_u, F(33, 100)) + [hex_u], hex_u, 'nonclassical', R),
        'L4': (hex_rays, noisy(hex_e, hex_u, F(1, 3)) + [hex_u], hex_u, 'simplex-embeddable', R),
        'L5': (tri, tri + [tri_u], tri_u, 'simplex-embeddable', C3),
        'L6': (sq_rays, noisy(sq_e, sq_u, F(1, 2)) + [sq_u], sq_u, 'simplex-embeddable', Asq),
        'L7': (tri, [tri[0], tri_u], tri_u, 'precondition: non-spanning', None),
        'L8': (tri, [tri[0], tri[1], tri_u], tri_u, 'precondition: not complement-closed', None),
        'HEX': (hex_rays, full_hex + [hex_u], hex_u, 'nonclassical', R),
    }
    return L


def lp_checked(rays, effs, A, unit, d, secs=600.0, **kw):
    """lp_i1 with the unchanged checker; returns (reading or None, accepted, info, data)."""
    t_end = time.process_time() + secs
    reading, data, info = lp_i1(rays, effs, A, unit, d, t_end, **kw)
    if reading is None:
        return None, False, info, None
    try:
        CK._check_lp(reading, data, rays, effs, d)
        return reading, True, info, data
    except AssertionError:
        return reading, False, info, data


def rejects(fn):
    try:
        fn()
        return False
    except AssertionError:
        return True


def orbit_vec_check(cols, s, b):
    return [sum(t * c[k] for t, c in zip(s, cols)) for k in range(len(b))] == list(b)


def regenerate(rec, models_meta):
    """The label stage of a preserved record, regenerated under K-replay (C2 item 3)."""
    key = rec_key(rec)
    spec = models_meta[key]
    f, r, base, psets = _model(spec)
    laws = psets[key[5]][1]
    out = _label(f, r, laws, base, ident(key))
    return key, spec, out


# ---------------------------------------------------------------- controls (C8)

def controls(outdir):
    from contextlib import redirect_stdout
    lines = []
    green = {}
    t0 = time.process_time()

    def say(s):
        lines.append(s)
        print(s, flush=True)

    def mark(name, ok, text):
        green[name] = bool(ok)
        say('%s: %s -> %s' % (name, text, 'green' if ok else 'FAILED'))

    # --- the plan, AMEND-1 and AMEND-2 controls, unchanged (run.py controls, B4 table included)
    say('== plan, AMEND-1 and AMEND-2 controls (run.py controls), at this code ==')
    buf_path = os.path.join(outdir, 'controls-amend2.out')
    with open(buf_path, 'w') as fh, redirect_stdout(fh):
        g_old, kgen_ok, _ = RN.controls(None)
    old_lines = open(buf_path).read().splitlines()
    for l in old_lines:
        say('  ' + l)
    os.remove(buf_path)
    ref = open(os.path.join(REC, 'amend2', 'controls.out')).read().splitlines()
    say('  (reported) lines differing from amend2/controls.out: %d of %d'
        % (sum(1 for a, b in zip(old_lines, ref) if a != b) + abs(len(old_lines) - len(ref)), len(ref)))
    mark('run.py controls', g_old, 'controls green: %s; K-generic non-vacuous: %s' % (g_old, kgen_ok))

    L = lfrags()
    d = 3
    # --- K-S2
    rays, effs, unit, _, _ = L['L5']
    Binv = FG.inverse([list(x) for x in rays])            # rows of B are the rays: w_i = column i of B^-1
    ws = [[Binv[c][i] for c in range(d)] for i in range(d)]
    pairs = [(1, rays[i], ws[i]) for i in range(d)]
    ok = FG.rank([list(x) for x in rays]) == d and CK.check_decomposition(pairs, rays, effs, d)
    mark('K-S2 positive (L5)', ok, 'rays a basis; decomposition sum rho_i w_i^T accepted by the checker: %s' % ok)
    rays, effs, unit, _, A = L['L1']
    s2 = len(rays) == d and FG.rank(rays) == d
    rd, acc, _, _ = lp_checked(rays, effs, A, unit, d)
    mark('K-S2 negative (L1 rays, L1 effects)', (not s2) and rd == 'nonclassical' and acc,
         'S2 applies: %s (%d rays); LP %s, certificate accepted %s' % (s2, len(rays), rd, acc))

    # --- K-S3
    for nm in ('L1', 'HEX'):
        rays, effs, unit, _, A = L[nm]
        ok3, c3 = s3_attempt(rays, effs, d)
        acc3 = ok3 and not rejects(lambda: CK.check_s3(c3, rays, effs, unit, d))
        rd, acc, _, _ = lp_checked(rays, effs, A, unit, d)
        mark('K-S3 positive (%s)' % nm, ok3 and acc3 and rd == 'nonclassical' and acc,
             'nonclassical_by_S3 %s (certificate accepted %s); LP %s (accepted %s)' % (ok3, acc3, rd, acc))
    rays, effs, unit, _, A = L['L5']
    ok3, c3 = s3_attempt(rays, effs, d)
    mark('K-S3 positive (L5)', ok3 and len(rays) == d and FG.rank(rays) == d,
         'inclusion C_eff* in the ray cone: %s; %d rays, a basis: T-simp gives simplex-embeddable' % (ok3, len(rays)))
    rays, effs, unit, _, _ = L['L6']
    ok3, c3 = s3_attempt(rays, effs, d)
    mark('K-S3 negative (L6)', not ok3, 'S3 applies: %s (%s)' % (ok3, c3.get('reason')))
    for nm in ('L2', 'L3', 'L4'):
        rays, effs, unit, exp, A = L[nm]
        ok3, c3 = s3_attempt(rays, effs, d)
        rd, acc, _, _ = lp_checked(rays, effs, A, unit, d)
        mark('K-S3 negative (%s)' % nm, (not ok3) and rd == exp and acc,
             'S3 applies: %s; LP %s (accepted %s), B4 expects %s' % (ok3, rd, acc, exp))
    rays, effs, unit, _, _ = L['L1']
    ok3, c3 = s3_attempt(rays, effs, d)
    bad = dict(c3, X=c3['X'][1:], dec=c3['dec'][1:])
    mark('K-S3 negative (L1, one generator dropped)', ok3 and rejects(lambda: CK.check_s3(bad, rays, effs, unit, d)),
         'checker rejects the shortened generator list: %s' % rejects(lambda: CK.check_s3(bad, rays, effs, unit, d)))

    # --- K-S4 on L1-L6 (maps of C8)
    for nm in ('L1', 'L2', 'L3', 'L4', 'L5', 'L6'):
        rays, effs, unit, exp, A = L[nm]
        r1, a1, i1, _ = lp_checked(rays, effs, A, unit, d, reduce=True)
        r0, a0, i0, _ = lp_checked(rays, effs, A, unit, d, reduce=False)
        mark('K-S4 positive (%s)' % nm, i1.get('s4') and r1 == r0 == exp and a1 and a0,
             'reduced %s (S4 used %s, %s orbits of %s columns, accepted %s); unreduced %s (accepted %s)'
             % (r1, i1.get('s4'), i1.get('n_orbits'), i1.get('n_cols'), a1, r0, a0))
    rays, effs, unit, exp, _ = L['L2']
    shear = [[Fr(1), Fr(0), Fr(0)], [Fr(0), Fr(1), Fr(1)], [Fr(0), Fr(0), Fr(1)]]
    rs, acs, ins, _ = lp_checked(rays, effs, shear, unit, d)
    mark('K-S4 negative (L2, shear)', (not ins.get('s4')) and rs == exp and acs,
         'S4 used %s (%s); fallback reads %s (accepted %s)' % (ins.get('s4'), ins.get('s4_fallback'), rs, acs))
    # a reduced Farkas vector expanded without pi: z' = z + t (q - q o g) has the same orbit sums as z
    ok_m = False
    for nm in ('L1', 'L2'):
        rays, effs, unit, _, A = L[nm]
        W = NC.cone_generators([list(x) for x in rays], d)
        X = NC.cone_generators([list(e) for e in effs], d)
        setup, _ = s4_setup(X, W, A, rays, unit, d)
        rd, acc, info, data = lp_checked(rays, effs, A, unit, d, reduce=True)
        z = [Fr(t) for t in data['vec']]
        Ag, Agi = setup['pw'][1], setup['pw'][setup['order'] - 1]
        for q in range(d * d):
            Q = [[Fr(int(i * d + k == q)) for k in range(d)] for i in range(d)]
            QA = [[sum(Ag[kk][i] * Q[kk][l] for kk in range(d)) for l in range(d)] for i in range(d)]
            QA = [[sum(QA[i][l] * Agi[j][l] for l in range(d)) for j in range(d)] for i in range(d)]
            delta = [Q[i][k] - QA[i][k] for i in range(d) for k in range(d)]
            if not any(delta):
                continue
            zz = [a + 1000 * b for a, b in zip(z, delta)]
            Xn, Wn = setup['Xn'], setup['Wn']
            nW = len(Wn)
            colv = lambda j: [Xn[j // nW][i] * Wn[j % nW][k] for i in range(d) for k in range(d)]
            red_ok = all(sum(sum(a * c for a, c in zip(zz, colv(j))) for j in O) >= 0 for O in setup['orbits']) \
                and sum(zz[i * d + i] for i in range(d)) < 0
            bad = dict(data, vec=[str(t) for t in zz])
            rej = rejects(lambda: CK._check_lp('nonclassical', bad, rays, effs, d))
            # pi applied: the average over <A> of zz is z's average, accepted
            Y = [[Fr(0)] * d for _ in range(d)]
            m = setup['order']
            for g in range(m):
                P_, Pi = setup['pw'][g], setup['pw'][(m - g) % m]
                Z = [[zz[i * d + k] for k in range(d)] for i in range(d)]
                T1 = [[sum(P_[kk][i] * Z[kk][l] for kk in range(d)) for l in range(d)] for i in range(d)]
                for i in range(d):
                    for j in range(d):
                        Y[i][j] += sum(T1[i][l] * Pi[j][l] for l in range(d)) / m
            good = dict(data, vec=[str(Y[i][k]) for i in range(d) for k in range(d)])
            accp = not rejects(lambda: CK._check_lp('nonclassical', good, rays, effs, d))
            if red_ok and rej and accp:
                ok_m = True
                say('  K-S4 Farkas mutation on %s: orbit sums of z\' non-negative and z\'.b < 0; checker '
                    'rejects z\' unexpanded; accepts pi(z\')' % nm)
                break
        if ok_m:
            break
    mark('K-S4 negative (Farkas vector expanded without pi)', ok_m, 'rejected without pi, accepted with pi: %s' % ok_m)
    c1, c2, b = [Fr(1), Fr(0)], [Fr(0), Fr(1)], [Fr(1), Fr(1)]
    okt = orbit_vec_check([[c1[0] + c2[0], c1[1] + c2[1]]], [Fr(1)], b) and orbit_vec_check([c1, c2], [Fr(1), Fr(1)], b) \
        and not orbit_vec_check([c1, c2], [Fr(1, 2), Fr(1, 2)], b)
    mark('K-S4 toy orbit {1,2}', okt, 's_O = 1 expands to (1,1), accepted; (1/2,1/2) rejected')

    # --- K-LP3 (off-grid part)
    for nm in ('L1', 'L2', 'L3', 'L4', 'L5', 'L6', 'L7', 'L8', 'HEX'):
        rays, effs, unit, exp, A = L[nm]
        if exp.startswith('precondition'):
            pre, pc = NC.lp_preconditions(rays, effs, unit, d)
            ok = pre is not None and exp == 'precondition: ' + pre and \
                CK.check_precondition_failure(pre, pc, rays, effs, unit, d)
            mark('K-LP3 %s' % nm, ok, 'precondition %s confirmed by the checker' % pre)
            continue
        rd, acc, info, _ = lp_checked(rays, effs, A, unit, d)
        mark('K-LP3 %s' % nm, rd == exp and acc, '%s (accepted %s; route %s)' % (rd, acc, info.get('route')))
    rays, effs, unit, _, A = L['L1']
    for k in range(4):
        rr = rays[k:] + rays[:k]
        rd, acc, _, _ = lp_checked(rr, effs, A, unit, d)
        mark('K-LP3 L1 relabelling %d' % k, rd == 'nonclassical' and acc, '%s (accepted %s)' % (rd, acc))
    for nm in ('L2', 'L3'):
        rays, effs, unit, exp, R = L[nm]
        Ri = FG.inverse(R)
        rr = [matvec(R, x) for x in rays]
        ee = [vecmat(e, Ri) for e in effs]
        uu = vecmat(unit, Ri)
        rd, acc, _, _ = lp_checked(rr, ee, R, uu, d)
        mark('K-LP3 %s under R' % nm, rd == 'nonclassical' and acc, '%s (accepted %s)' % (rd, acc))
    rays, effs, unit, _, A = L['L6']
    rd, acc, info, data = lp_checked(rays, effs, A, unit, d)
    v = [Fr(t) for t in data['vec']]
    j = next(i for i, t in enumerate(v) if t)
    v[j] = 2 * v[j] + 1
    mark('K-LP3 mutation: one coefficient changed (L6)',
         rejects(lambda: CK._check_lp('simplex-embeddable', dict(data, vec=[str(t) for t in v]), rays, effs, d)),
         'checker rejects')
    rays, effs, unit, _, A = L['L1']
    rd, acc, info, data = lp_checked(rays, effs, A, unit, d)
    v = [Fr(t) for t in data['vec']]
    v[0] = v[0] + 10 ** 6
    mark('K-LP3 mutation: one Farkas entry changed (L1)',
         rejects(lambda: CK._check_lp('nonclassical', dict(data, vec=[str(t) for t in v]), rays, effs, d)),
         'checker rejects')
    for nm in ('L4', 'L6'):
        rays, effs, unit, _, A = L[nm]
        inj = {'opt': 1.0, 's': None, 'marg': [((7 * i) % 5) - 2.5 for i in range(d * d)]}
        rd, acc, info, _ = lp_checked(rays, effs, A, unit, d, inject=inj)
        mark('K-LP3 mutation: injected infeasibility claim (%s)' % nm, rd in ('simplex-embeddable', None) and
             (rd is None or acc), 'reading %s (accepted %s; route %s)' % (rd, acc, info.get('route')))
    rays, effs, unit, _, A = L['L1']
    inj = {'opt': 0.0, 's': [1.0 if i < 2 else 0.0 for i in range(10 ** 4)], 'marg': None}
    W = NC.cone_generators([list(x) for x in rays], d)
    X = NC.cone_generators([list(e) for e in effs], d)
    setup, _ = s4_setup(X, W, A, rays, unit, d)
    inj['s'] = inj['s'][:len(setup['orbits'])]
    rd, acc, info, _ = lp_checked(rays, effs, A, unit, d, inject=inj)
    mark('K-LP3 mutation: wrong support (L1)', rd in ('nonclassical', None) and (rd is None or acc),
         'reading %s (accepted %s; route %s)' % (rd, acc, info.get('route')))

    # --- K-cap (synthetic burn tasks; scheduler)
    tmp = os.path.join(outdir, 'kcap.tmp')
    q = [('A', 'burn', (None, None, 2.0), ('A', i)) for i in range(5)] + \
        [('B', 'burn', (None, None, 0.5), ('B', i)) for i in range(2)]
    led = Ledger(0.0)
    rep = run_stage('K-cap', q, {'A': 3.0, 'B': 6.0, 'C': 3.0}, lambda s: s, led, tmp, None, nworkers=2,
                    log=lambda s: None, total_limit=10 ** 9)
    recs = [json.loads(l) for l in open(tmp)]
    os.remove(tmp)
    nA_done = sum(1 for r in recs if r['key'][0] == 'A' and r.get('status') == 'done')
    nA_stop = sum(1 for r in recs if r['key'][0] == 'A' and r.get('status') == 'stopped')
    lost = abs(sum(rep['final_caps'].values()) - 12.0) > 1e-6
    ok = ('A' in rep['exhausted'] and nA_stop >= 1 and len(rep['not_run']) + nA_stop + nA_done == 5
          and all(k[0] == 'A' for k in rep['not_run']) and rep['final_caps']['C'] == 0.0 and not lost
          and sum(1 for r in recs if r['key'][0] == 'B' and r.get('status') == 'done') == 2)
    mark('K-cap', ok, 'A stopped at its cap: %s; A done %d, stopped %d, not run %d; B done 2; empty stratum C '
         'skipped and its cap released (final caps %s); budget lost: %s'
         % ('A' in rep['exhausted'], nA_done, nA_stop, len(rep['not_run']),
            {k: round(v, 2) for k, v in rep['final_caps'].items()}, lost))

    # --- K-replay, K-S1, K-S4 and K-LP3 on preserved instances (fragments regenerated)
    new, old, pres, models, meta = instance_plan()
    keyspec = {}
    for spec, keys in models.items():
        for key in keys:
            keyspec[key] = spec
    tab = [l.split() for l in open(os.path.join(REC, 'amend2', 'table.out')) if not l.startswith('#')]
    tab_keys = [(t[0], t[1], t[2], int(t[3]), t[4], int(t[5])) for t in tab]
    pres_c = {(k[0], k[1].replace(' ', ''), k[2], k[3], k[4], k[5]): k for k in pres}
    order_keys = [pres_c[k] for k in tab_keys]
    se = [k for k in order_keys if pres[k].get('embed') == 'simplex-embeddable']
    und = [k for k in order_keys if pres[k]['label'] == 'mixing' and pres[k].get('undecided_stage') == 'LP']
    sample = random.Random('BORN-NAT AMEND-3:K-S1').sample(und, 50)
    say('K-S1 sample: the 18 simplex-embeddable instances and 50 of the %d LP-undecided instances' % len(und))
    ks1_ok, rep_ok, n_used, n_cmp = True, True, 0, 0
    mut_done = False
    for key in se + sample:
        spec = keyspec[key]
        f, r, base, psets = _model(spec)
        laws = psets[key[5]][1]
        inst = NC.Inst(f, r, laws, base)
        a = NC.classify(inst, cert=True, seed=SEED, s1=False)
        inst = NC.Inst(f, r, laws, base)
        b = NC.classify(inst, cert=True, seed=SEED, s1=True)
        same = a['rays'] == b['rays'] and a['n_points'] == b['n_points']
        rj = RN.jsonable({k: v for k, v in b.items() if k != 'fragment'})
        acc = not rejects(lambda: CK.check(f, r, laws, rj))
        n_cmp += 1
        n_used += bool(b['s1'].get('used'))
        if not (same and acc):
            ks1_ok = False
            say('  K-S1 mismatch at %s: same extreme points %s, checker %s' % (ident(key), same, acc))
        # K-replay on the sample
        rec, _, _, _, _ = _label(f, r, laws, base, ident(key))
        bad = replay_ok(json.loads(json.dumps(RN.jsonable(rec))), pres[key])
        if bad:
            rep_ok = False
            say('  K-replay mismatch at %s: %s' % (ident(key), bad))
        if not mut_done and b['s1'].get('used'):
            reps = set(b['s1']['reps'])
            j = next((i for i, p in enumerate(rj['points']) if i not in reps), None)
            if j is not None:
                rjm = json.loads(json.dumps(rj))
                p = rjm['points'][j]
                if p['status'] == 'infeasible':
                    p['cert'] = [str(-Fr(t)) for t in p['cert']]
                else:
                    p['cert'] = {k_: str(2 * Fr(v_)) for k_, v_ in p['cert'].items()}
                mut_rej = rejects(lambda: CK.check(f, r, laws, rjm))
                mark('K-S1 negative (corrupted transported certificate, %s)' % ident(key), mut_rej, 'checker rejects')
                mut_done = True
                rm = json.loads(json.dumps(RN.jsonable(rec)))
                fld = 'dimQ'
                rm[fld] = rm[fld] + 1
                mark('K-replay negative (one field altered, %s)' % ident(key), replay_ok(rm, pres[key]) == [fld],
                     'mismatch reported on %s' % replay_ok(rm, pres[key]))
    mark('K-S1 positive', ks1_ok and n_used > 0, '%d instances: same extreme points and every certificate accepted; '
         'S1 used on %d' % (n_cmp, n_used))
    mark('K-replay positive', rep_ok, '%d regenerated label stages equal their records' % n_cmp)
    if not mut_done:
        mark('K-S1 negative (corrupted transported certificate)', False, 'no S1 instance with a transported certificate')
    sq, sqres = square()
    P = [list(x) for x in sqres['rays']]
    st, info = NC.extreme_status(P[1:], sqres['A'], sqres['unit'], d, random.Random(SEED), s1=True)
    mark('K-S1 negative (one orbit point removed, square)', not info['used'] and info.get('fallback') == 'A(P) != P'
         and len(st) == 3, 'S1 used %s; %s' % (info['used'], info.get('fallback')))
    s4ok, lp3ok = True, True
    for key in se:
        spec = keyspec[key]
        f, r, base, psets = _model(spec)
        laws = psets[key[5]][1]
        rec, res, rj, sm, inst = _label(f, r, laws, base, ident(key))
        rays, A, unit, effs, dd = sm['ctx']
        r1, a1, i1, _ = lp_checked(rays, effs, A, unit, dd, reduce=True)
        r0, a0, i0, _ = lp_checked(rays, effs, A, unit, dd, reduce=False)
        if not (r1 == 'simplex-embeddable' and a1):
            lp3ok = False
        if not (r1 == r0 and a1 and a0):
            s4ok = False
        say('  %s: reduced %s (S4 %s, %s of %s columns, accepted %s, route %s); unreduced %s (accepted %s, route %s)'
            % (ident(key), r1, i1.get('s4'), i1.get('n_orbits'), i1.get('n_cols'), a1, i1.get('route'), r0, a0,
               i0.get('route')))
    mark('K-S4 positive (18 preserved)', s4ok, 'reduced and unreduced agree, both accepted')
    mark('K-LP3 (18 preserved)', lp3ok, 'each reads simplex-embeddable with an accepted certificate')

    failed = [k for k, v in green.items() if not v]
    cpu = time.process_time() - t0
    say('failed controls: %s' % (failed or 'none'))
    say('controls CPU %.1f s' % cpu)
    say('AMEND-3 controls green: %s' % (not failed))
    with open(os.path.join(outdir, 'controls.out'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')
    return not failed, cpu


# ---------------------------------------------------------------- the staged run (C3, C9)

def disk_stop():
    st = os.statvfs(REC)
    free = st.f_bavail * st.f_frsize
    return ('free disk below 500 MB (%d MB)' % (free // 2 ** 20)) if free < 500 * 2 ** 20 else None


def load_jsonl(path):
    return [json.loads(l) for l in open(path)] if os.path.exists(path) else []


def tkey(k):
    return tuple(k)


def leftover(rep):
    return sum(max(rep['final_caps'][b] - rep['used'][b], 0.0) for b in rep['caps'])


def split_carry(caps, carry, live):
    out = dict(caps)
    if live and carry > 0:
        for b in live:
            out[b] += carry / len(live)
    return out


def label_state(outdir, pres):
    """Per instance: the label-stage record that completed (stage 1, or stage 1D), and the stage-1
    reading otherwise ('undecided', 'stopped' or absent = not run)."""
    lab, st1 = {}, {}
    for r in load_jsonl(os.path.join(outdir, 'stage1.jsonl')):
        k = tkey(r['key'])
        st1[k] = r['status']
        if r['status'] == 'done':
            lab[k] = r
    col = {}
    for r in load_jsonl(os.path.join(outdir, 'stage2.jsonl')):
        col[tkey(r['key'])] = r
    for r in load_jsonl(os.path.join(outdir, 'stage1D.jsonl')):
        k = tkey(r['key'])
        if r.get('status') == 'stopped':
            continue
        for p in r.get('parts', []):
            if p['stage'] == '1' and p['status'] == 'done':
                lab[k] = dict(p, from_1D=True)
                st1[k] = 'done'
            if p['stage'] == '2':
                col[k] = dict(p, from_1D=True)
    return lab, st1, col


def stage_order_key(r, k, model_rank):
    return (r['n_rays'], r['dimQ'], model_rank, k[5])


def run(outdir, cpu_before):
    log_path = os.path.join(outdir, 'run.log')

    def log(s):
        with open(log_path, 'a') as fh:
            fh.write(s + '\n')
        print(s, flush=True)
    co = os.path.join(outdir, 'controls.out')
    if not os.path.exists(co) or open(co).read().splitlines()[-1] != 'AMEND-3 controls green: True':
        log('no run: the controls are not green')
        return
    ledger = Ledger(cpu_before)
    new, old, pres, models, meta = instance_plan()
    log('plan: new instances per stratum %s; models %s; preserved %d in %d models'
        % ({s_: sum(len(k) for _, k in new[s_]) for s_ in STRATA}, {s_: len(new[s_]) for s_ in STRATA},
           sum(len(k) for _, k in old), len(old)))
    model_rank = {}
    for s_ in STRATA:
        for i, (spec, _) in enumerate(new[s_]):
            model_rank[(s_, spec)] = i
    for i, (spec, _) in enumerate(old):
        model_rank[('R1-preserved', spec)] = i
    sched = {'cpu_before': cpu_before, 'stages': {}}
    certs = os.path.join(outdir, 'certs.jsonl.gz')

    def finish(why):
        sched['stop'] = why
        sched['total_cpu'] = ledger.total()
        with open(os.path.join(outdir, 'sched.json'), 'w') as fh:
            json.dump(sched, fh, indent=1, sort_keys=True)
        log('run ended: %s; total CPU %.0f s' % (why, ledger.total()))

    def stopped(rep):
        if rep['control_stop']:
            finish('STOP: ' + rep['control_stop'])
            return True
        if rep['total_hit']:
            finish('total CPU limit reached')
            return True
        return False
    tl = TOTAL - 300.0
    # ---- stage 1
    q1 = [(st, '1', (spec, key, LIM['1']), key)
          for st, spec, key in round_robin([(s_, new[s_]) for s_ in STRATA])]
    rep = run_stage('1', q1, CAPS['1'], lambda s_: s_, ledger, os.path.join(outdir, 'stage1.jsonl'), certs,
                    log=log, total_limit=tl, extra_stop=disk_stop)
    sched['stages']['1'] = rep
    if stopped(rep):
        return
    carry = leftover(rep)
    lab, st1, col = label_state(outdir, pres)
    # ---- stage 2
    und35 = {k for k, r in pres.items() if r['label'] == 'undecided'}
    g2 = [('R1-preserved', [(spec, [k for k in keys if k not in und35]) for spec, keys in old])]
    g2 += [(s_, [(spec, [k for k in keys if lab.get(k)]) for spec, keys in new[s_]]) for s_ in STRATA]
    q2 = []
    for st, spec, key in round_robin(g2):
        signed = pres[key]['monomial'] if st == 'R1-preserved' else lab[key]['monomial']
        q2.append((st, '2', (spec, key, signed, LIM['2']), key))
    b2 = lambda s_: 'R1-preserved' if s_ == 'R1-preserved' else 'new'
    live = [b for b in CAPS['2'] if any(b2(t[0]) == b for t in q2)]
    caps2 = split_carry(CAPS['2'], carry, live)
    rep = run_stage('2', q2, caps2, b2, ledger, os.path.join(outdir, 'stage2.jsonl'), None, log=log,
                    total_limit=tl, extra_stop=disk_stop)
    rep['carry_in'] = carry
    sched['stages']['2'] = rep
    if stopped(rep):
        return
    carry = leftover(rep)
    lab, st1, col = label_state(outdir, pres)
    # ---- stage 1D
    q1d = []
    for st, kind, args, key in q1:
        if st1.get(key) in ('cpu limit', 'orbit cap'):
            q1d.append((st, '1D', (args[0], key, 'stage1', {'stage2_done': False}, LIM['1D']), key))
        elif st1.get(key) == 'done' and key in col and col[key]['status'] in ('cpu limit', 'orbit cap'):
            q1d.append((st, '1D', (args[0], key, 'stage2', {'signed': lab[key]['monomial']}, LIM['1D']), key))
    for spec, keys in old:
        for key in keys:
            if key in und35:
                q1d.append(('R1', '1D', (spec, key, 'admit', {'stage2_done': False}, LIM['1D']), key))
    caps1d = split_carry(CAPS['1D'], carry, ['all'] if q1d else [])
    rep = run_stage('1D', q1d, caps1d, lambda s_: 'all', ledger, os.path.join(outdir, 'stage1D.jsonl'), certs,
                    log=log, total_limit=tl, extra_stop=disk_stop)
    rep['carry_in'] = carry
    sched['stages']['1D'] = rep
    if stopped(rep):
        return
    carry = leftover(rep)
    lab, st1, col = label_state(outdir, pres)
    # ---- stage 4 candidates and order (C6)
    spec_of = {}
    for spec, keys in models.items():
        for k in keys:
            spec_of[k] = spec
    per = {s_: [] for s_ in STRATA}
    pres_c = []
    for k, r in lab.items():
        if r['label'] == 'mixing':
            st = stratum_of(k[0], k[4])
            if k in pres:
                pres_c.append((stage_order_key(r, k, model_rank[('R1-preserved', spec_of[k])]), k, r))
            else:
                per[st].append((stage_order_key(r, k, model_rank[(st, spec_of[k])]), k, r))
    for k, r in pres.items():
        if r['label'] == 'mixing' and r.get('undecided_stage') == 'LP':
            pres_c.append((stage_order_key(r, k, model_rank[('R1-preserved', spec_of[k])]), k, r))
    lists = {s_: [x for x in sorted(per[s_])] for s_ in STRATA}
    lists['R1'] += sorted(pres_c)
    order4 = []
    idx = {s_: 0 for s_ in STRATA}
    while any(idx[s_] < len(lists[s_]) for s_ in STRATA):
        for s_ in STRATA:
            if idx[s_] < len(lists[s_]):
                _, k, r = lists[s_][idx[s_]]
                idx[s_] += 1
                order4.append((s_, k, {x: r[x] for x in list(RN.REC_KEYS) + ['ctl5'] if x in r}))
    with open(os.path.join(outdir, 'order4.json'), 'w') as fh:
        json.dump([[s_, list(k)] for s_, k, _ in order4], fh)
    q4 = [(s_, '4', (spec_of[k], k, oldr, LIM['4']), k) for s_, k, oldr in order4]
    caps4 = split_carry(CAPS['4'], carry, ['all'] if q4 else [])
    rep = run_stage('4', q4, caps4, lambda s_: 'all', ledger, os.path.join(outdir, 'stage4.jsonl'), certs,
                    log=log, total_limit=tl, extra_stop=disk_stop)
    rep['carry_in'] = carry
    sched['stages']['4'] = rep
    if stopped(rep):
        return
    carry = leftover(rep)
    # ---- stage 5: every mixing instance with stage 1 completed, the 18 excluded, in the stage-4 order
    q5 = [(s_, '5', (spec_of[k], k, oldr, LIM['5']), k) for s_, k, oldr in order4]
    caps5 = split_carry(CAPS['5'], carry, ['all'] if q5 else [])
    rep = run_stage('5', q5, caps5, lambda s_: 'all', ledger, os.path.join(outdir, 'stage5.jsonl'), certs,
                    log=log, total_limit=tl, extra_stop=disk_stop)
    rep['carry_in'] = carry
    sched['stages']['5'] = rep
    if stopped(rep):
        return
    finish('all stages finished or reached their caps')


# ---------------------------------------------------------------- summary and verdict (C10)

N_GRID = 13136
N_PRES = 3485
LABS1 = ('classical-noisy', 'mixing', 'stochastic')
SUBS = ('simplex-embeddable', 'nonclassical')
BAD = ('stopped', 'not run')


def instance_state(outdir):
    new, old, pres, models, meta = instance_plan()
    lab, st1, col = label_state(outdir, pres)
    s4 = {tkey(r['key']): r for r in load_jsonl(os.path.join(outdir, 'stage4.jsonl'))}
    s5 = {tkey(r['key']): r for r in load_jsonl(os.path.join(outdir, 'stage5.jsonl'))}
    S = {}
    for spec, keys in models.items():
        for k in keys:
            fam = stratum_of(k[0], k[4])
            e = {'key': k, 'fam': fam, 'preserved': k in pres, 'meta': meta[k]}
            if k in lab:
                e['l1'] = lab[k]['label']
                e['rec'] = lab[k]
                e['src1'] = 'AMEND-3 stage 1D' if lab[k].get('from_1D') else 'AMEND-3 stage 1'
            elif k in pres and pres[k]['label'] != 'undecided':
                e['l1'] = pres[k]['label']
                e['rec'] = pres[k]
                e['src1'] = 'AMEND-2'
            elif k in pres:
                e['l1'] = 'undecided'
            else:
                s_ = st1.get(k)
                e['l1'] = {'cpu limit': 'undecided', 'orbit cap': 'undecided', 'stopped': 'stopped'}.get(s_, 'not run')
            if e['l1'] == 'mixing':
                r4 = s4.get(k)
                if k in pres and pres[k].get('embed') == 'simplex-embeddable':
                    e['sub'], e['sub_src'] = 'simplex-embeddable', 'LP (AMEND-2)'
                elif r4 is not None and r4.get('embed'):
                    e['sub'], e['sub_src'] = r4['embed'], r4['embed_source']
                elif r4 is not None and r4['status'] != 'stopped':
                    e['sub'] = 'undecided'
                elif r4 is not None:
                    e['sub'] = 'stopped'
                elif k in pres:
                    e['sub'] = 'undecided'       # AMEND-2 reading, the 60 s LP limit reached (C2 item 2)
                else:
                    e['sub'] = 'not run'
                r5 = s5.get(k)
                if k in pres and pres[k].get('embed') == 'simplex-embeddable':
                    e['head'], e['exponent'] = pres[k]['head'], pres[k].get('exponent')
                elif r5 is not None and r5['status'] == 'done':
                    e['head'], e['exponent'] = r5['head'], r5.get('exponent')
                elif r5 is not None and r5['status'] != 'stopped':
                    e['head'] = 'undecided'
                elif r5 is not None:
                    e['head'] = 'stopped'
                else:
                    e['head'] = 'not run'
            rec = e.get('rec')
            e['signed'] = rec['monomial'] if rec is not None and 'monomial' in rec else None
            c = col.get(k)
            e['col_status'] = c['status'] if c else 'not run'
            e['pt'] = c['rm_pt']['value'] if c and 'rm_pt' in c else None
            e['prep'] = c['rm_prep']['value'] if c and 'rm_prep' in c else None
            e['sbt'] = rec.get('simplex_by_theorem') if rec is not None else None
            S[k] = e
    return S, pres, models, meta


def summary(outdir, regen=True):
    from collections import Counter, defaultdict
    t0 = time.process_time()
    lines = []

    def P(s=''):
        lines.append(s)
        print(s, flush=True)
    co = os.path.join(outdir, 'controls.out')
    green = os.path.exists(co) and open(co).read().splitlines()[-1] == 'AMEND-3 controls green: True'
    sched = json.load(open(os.path.join(outdir, 'sched.json'))) if os.path.exists(os.path.join(outdir, 'sched.json')) else {}
    S, pres, models, meta = instance_state(outdir)
    fails = []
    for st in ('1', '2', '1D', '4', '5'):
        for r in load_jsonl(os.path.join(outdir, 'stage%s.jsonl' % st)):
            if r.get('control_failure') or any(p.get('control_failure') for p in r.get('parts', [])):
                fails.append((st, r['key']))
    stop = sched.get('stop', 'run not finished')
    P('controls green: %s; instance control failures: %d; run end: %s' % (green, len(fails), stop))
    ok_verdict = green and not fails and not stop.startswith('STOP')
    by = defaultdict(list)
    for e in S.values():
        by[e['fam']].append(e)
    # ---- coverage per stratum and stage
    P('')
    P('coverage per stratum and stage (completed / undecided / stopped / not run):')
    for fm in STRATA:
        es = by[fm]
        c1 = Counter('completed' if e['l1'] not in ('undecided',) + BAD else e['l1'] for e in es)
        mx = [e for e in es if e['l1'] == 'mixing']
        c4 = Counter('completed' if e['sub'] in SUBS else e['sub'] for e in mx)
        c5 = Counter('completed' if e['head'] not in ('undecided',) + BAD else e['head'] for e in mx)
        cc = Counter('completed' if e['col_status'] == 'done' else ('undecided' if e['col_status'] in ('cpu limit', 'orbit cap') else e['col_status']) for e in es)
        f4 = lambda c: '%d/%d/%d/%d' % (c['completed'], c['undecided'], c['stopped'], c['not run'])
        P('  %-5s n=%5d  stage 1: %s  stage 2: %s  stage 4 (mixing %d): %s  stage 5: %s'
          % (fm, len(es), f4(c1), f4(cc), len(mx), f4(c4), f4(c5)))
    for st, rep in sorted(sched.get('stages', {}).items()):
        P('  stage %s CPU per bucket %s; per stratum %s; caps %s' % (
            st, {b: round(v) for b, v in rep['used'].items()}, {b: round(v) for b, v in rep['used_stratum'].items()},
            {b: round(v) for b, v in rep['final_caps'].items()}))
    if 'total_cpu' in sched:
        P('  total CPU of the run (controls and stages): %.0f s of %.0f s' % (sched['total_cpu'], TOTAL))
    # ---- global coverage (C10)
    n = sum(1 for e in S.values() if e['l1'] not in BAD)
    u = sum(1 for e in S.values() if e['l1'] == 'undecided')
    m = N_GRID - n
    cov = 'over %d of 13,136 instances (3,485 preserved, %d new); %d undecided at stage 1; %d not run or stopped' % (
        n, n - N_PRES, u, m)
    P('')
    P('coverage (stage 1): ' + cov)
    # ---- labels per stratum
    P('')
    P('stage-1 labels per family (preserved and new):')
    for fm in STRATA:
        c = Counter(e['l1'] for e in by[fm])
        P('  %-5s %s' % (fm, ', '.join('%s %d' % kv for kv in sorted(c.items()))))
    P('S2 (simplex_by_theorem, a separate field) on classical-noisy instances per family: %s' % {
        fm: sum(1 for e in by[fm] if e['l1'] == 'classical-noisy' and e['sbt']) for fm in STRATA})
    P('')
    P('mixing: classicality sub-label per family, with its source (LP, S3, LP of AMEND-2):')
    for fm in STRATA:
        mx = [e for e in by[fm] if e['l1'] == 'mixing']
        P('  %-5s mixing %d: %s' % (fm, len(mx), dict(Counter((e['sub'], e.get('sub_src', '-')) for e in mx))))
    P('')
    P('representability classification (stage 5; reported separately from classicality, not a nonclassicality '
      'or Born-selection reading): exponent heads per family, by classicality sub-label:')
    for fm in STRATA:
        mx = [e for e in by[fm] if e['l1'] == 'mixing']
        P('  %-5s %s' % (fm, dict(Counter((e['head'], e['sub']) for e in mx))))
    # ---- stage 2 report
    P('')
    P('stage 2: label x (RecMono, RecMono+pt, RecMono+prep) per stratum and preparation kind (T/F/u; n = column not run):')
    t = lambda v: {True: 'T', False: 'F', None: 'u'}[v]
    for fm in STRATA:
        for kind in ('cyl', 'sum', 'eq', 'recsel'):
            for fr_ in (True, False):
                es = [e for e in by[fm] if e['meta'][2] == kind and fixed_rest(e) == fr_]
                if not es:
                    continue
                c = Counter((e['l1'], t(e['signed']), t(e['pt']) if e['col_status'] != 'not run' else 'n',
                             t(e['prep']) if e['col_status'] != 'not run' else 'n') for e in es)
                P('  %-5s %-6s fixed-rest=%-5s %s' % (fm, kind, fr_, ', '.join(
                    '%s %s%s%s %d' % (a, b, cc, dd, nn) for (a, b, cc, dd), nn in sorted(c.items()))))
    sep = [e for e in S.values() if e['pt'] is True and e['prep'] is False]
    P('instances with RecMono+pt true and RecMono+prep false: %d%s' % (len(sep), ''.join(
        '\n  ' + ident(e['key']) for e in sep)))
    p1 = [e for e in S.values() if e['pt'] is True and e['signed'] is False]
    P('(P1) violations (RecMono+pt and not RecMono): %d' % len(p1))
    # ---- verdict (C10 table)
    P('')
    if not ok_verdict:
        P('no verdict: controls not green, an instance control failed, or the run stopped on a plan stop')
        P('summary CPU %.1f s' % (time.process_time() - t0))
        open(os.path.join(outdir, 'summary.out'), 'w').write('\n'.join(lines) + '\n')
        return lines
    s1cov = lambda es: 'stage 1: %d of %d completed, %d undecided, %d stopped or not run, C3.1 seeded model order' % (
        sum(1 for e in es if e['l1'] not in ('undecided',) + BAD), len(es),
        sum(1 for e in es if e['l1'] == 'undecided'), sum(1 for e in es if e['l1'] in BAD))

    def s4cov(es):
        mx = [e for e in es if e['l1'] == 'mixing']
        return ('stage 4: %d of %d mixing instances decided (LP %d, S3 %d), %d undecided, %d stopped or not run, '
                '(n_rays, dimQ) order of C6' % (
                    sum(1 for e in mx if e['sub'] in SUBS), len(mx),
                    sum(1 for e in mx if e['sub'] in SUBS and e.get('sub_src', '').startswith('LP')),
                    sum(1 for e in mx if e.get('sub_src') == 'S3'),
                    sum(1 for e in mx if e['sub'] == 'undecided'), sum(1 for e in mx if e['sub'] in BAD)))

    def s5cov(es):
        mx = [e for e in es if e['l1'] == 'mixing']
        return ('stage 5: %d of %d mixing instances with a head, %d undecided, %d stopped or not run, '
                '(n_rays, dimQ) order of C6' % (
                    sum(1 for e in mx if e['head'] not in ('undecided',) + BAD), len(mx),
                    sum(1 for e in mx if e['head'] == 'undecided'), sum(1 for e in mx if e['head'] in BAD)))

    def row(fm, label):
        es = by[fm]
        mx = [e for e in es if e['l1'] == 'mixing']
        if label in LABS1:
            w = [e for e in es if e['l1'] == label]
            incomplete = any(e['l1'] in BAD for e in es)
            und = sum(1 for e in es if e['l1'] == 'undecided')
            covs = s1cov(es)
        elif label in SUBS:
            w = [e for e in mx if e['sub'] == label]
            incomplete = any(e['l1'] in BAD for e in es) or any(e['sub'] in BAD for e in mx)
            und = sum(1 for e in es if e['l1'] == 'undecided') + sum(1 for e in mx if e['sub'] == 'undecided')
            covs = s1cov(es) + '; ' + s4cov(es)
        else:
            w = [e for e in mx if e['head'] == label]
            incomplete = any(e['l1'] in BAD for e in es) or any(e['head'] in BAD for e in mx)
            und = sum(1 for e in es if e['l1'] == 'undecided') + sum(1 for e in mx if e['head'] == 'undecided')
            covs = s1cov(es) + '; ' + s5cov(es)
        if not any(e['l1'] not in ('undecided',) + BAD for e in es):
            incomplete = True
        if w:
            wsel = sorted(w, key=lambda e: e['preserved'])[0]
            return 1, '%s exists in %s (witness: %s)' % (label, fm, ident(wsel['key'])), wsel, covs
        if incomplete:
            return 2, '%s not found within the investigated subset of %s (%s)' % (label, fm, covs), None, covs
        if und:
            return 3, '%s in %s: unresolved (%d undecided)' % (label, fm, und), None, covs
        return 4, 'no %s in %s' % (label, fm), None, covs
    P('VERDICT (AMEND-3 C10; generated from the measurements over green controls)')
    P('Coverage prefix: ' + cov)
    rows = {}
    regen_list = []
    for fm in STRATA:
        P('')
        P('%s:' % fm)
        for label in LABS1 + SUBS + ('Born-type candidate',):
            rw, text, wit, covs = row(fm, label)
            rows[(fm, label)] = rw
            P('  [%s] %s' % (cov, text))
            if rw == 1:
                P('      (%s)' % covs)
                src = wit.get('src1') if label in LABS1 else wit.get('sub_src', 'stage 5')
                P('      witness source: %s' % src)
                if wit['preserved'] and wit.get('src1') == 'AMEND-2' and not any(
                        not e['preserved'] for e in by[fm] if (e['l1'] == label if label in LABS1 else
                                                               (e.get('sub') == label if label in SUBS else e.get('head') == label))):
                    regen_list.append((fm, label, wit['key']))
    # template lines
    P('')
    P('Family lines (template of C10):')
    for fm in STRATA:
        es = by[fm]
        mx = [e for e in es if e['l1'] == 'mixing']
        c = Counter(e['l1'] for e in es)
        parts = []
        if not mx and not c['classical-noisy'] and not c['stochastic']:
            parts.append('no non-monomial action found')
        if c['classical-noisy']:
            parts.append('classical-noisy (simplex by theorem: %d)' % sum(1 for e in es if e['l1'] == 'classical-noisy' and e['sbt']))
        if c['stochastic']:
            parts.append('stochastic')
        if mx:
            b1 = sum(1 for e in mx if e['sub'] == 'nonclassical' and e.get('sub_src') == 'LP')
            b2 = sum(1 for e in mx if e['sub'] == 'nonclassical' and e.get('sub_src') == 'S3')
            parts.append('mixing: %d instances, of which simplex-embeddable %d, nonclassical %d (by LP %d, by S3 %d), '
                         'undecided %d, stopped or not run %d' % (
                             len(mx), sum(1 for e in mx if e['sub'] == 'simplex-embeddable'), b1 + b2, b1, b2,
                             sum(1 for e in mx if e['sub'] == 'undecided'), sum(1 for e in mx if e['sub'] in BAD)))
        rc = lambda f_: dict(Counter(t(e[f_]) for e in es if e['l1'] not in ('undecided',) + BAD))
        reach = {}
        for label in LABS1 + SUBS + ('Born-type candidate',):
            if not any(e['l1'] not in ('undecided',) + BAD for e in es):
                reach[label] = 'reach-undetermined'
            elif rows[(fm, label)] == 1:
                reach[label] = 'a'
            elif label == 'stochastic' and RN.BIJ[fm]:
                reach[label] = 'b (G4)'
            else:
                reach[label] = 'c'
        heads = dict(Counter(e['head'] for e in mx))
        P('  Over %s, %s supplies %s; record classes: signed %s, pt %s, prep %s; representability classification, '
          'reported separately from classicality and not a nonclassicality or Born-selection reading: exponent heads %s; '
          'G1: proved; G2: refuted (g2_bij_counter); reach: %s.'
          % (cov[len('over '):], fm, '; '.join(parts), rc('signed'), rc('pt'), rc('prep'), heads, reach))
    # unit verdict (B6 precedence over the completed instances)
    done = [e for e in S.values() if e['l1'] not in ('undecided',) + BAD]
    mx = [e for e in done if e['l1'] == 'mixing']
    open_ = [e for e in S.values() if e['l1'] in ('undecided',) + BAD] + [e for e in mx if e['sub'] not in SUBS]
    if any(e['sub'] == 'nonclassical' for e in mx):
        v = 'native mixing / nonclassical'
    elif any(e['sub'] not in SUBS for e in mx):
        v = 'native mixing; sub-label undetermined for %d instances' % sum(1 for e in mx if e['sub'] not in SUBS)
    elif mx:
        v = 'native mixing / simplex-embeddable'
    elif any(e['l1'] == 'stochastic' for e in done):
        v = 'native stochastic'
    elif any(e['l1'] == 'classical-noisy' for e in done):
        v = 'native classical-noisy'
    elif all(rows[(fm, lab_)] == 4 for fm in STRATA for lab_ in LABS1):
        v = 'none in the class'
    else:
        v = 'undecided'
    P('')
    P('Unit verdict (B6 precedence over the completed instances): %s%s' % (
        v, ('; %d instances undecided, stopped or not run at a stage the label depends on: labels above the stated '
            'one are not excluded' % len(open_)) if open_ else ''))
    P('Representability readings at p = 2 are not read as quantum nonclassicality or as physical selection of the '
      'Born rule (Q4 ruling).')
    # regenerate preserved-only witnesses (C6), in the reserve
    if regen and regen_list:
        import gzip
        with gzip.open(os.path.join(outdir, 'certs-witness.jsonl.gz'), 'wt') as fh:
            for fm, label, key in regen_list:
                spec = next(sp for sp, ks in models.items() if key in ks)
                f, r, base, psets = _model(spec)
                laws = psets[key[5]][1]
                rec, res, rj, sm, inst = _label(f, r, laws, base, ident(key))
                bad = replay_ok(json.loads(json.dumps(RN.jsonable(rec))), pres[key])
                cert = {'label': rj}
                if label == 'simplex-embeddable':
                    rays, A, unit, effs, d = sm['ctx']
                    rd, acc, info, data = lp_checked(rays, effs, A, unit, d)
                    cert['lp'] = data
                    cert['ctx'] = RN.jsonable([rays, A, unit, effs, d])
                    ok = rd == 'simplex-embeddable' and acc
                else:
                    ok = rec['label'] == label
                fh.write(json.dumps({'key': list(key), 'family': fm, 'label': label, 'cert': RN.jsonable(cert)},
                                    sort_keys=True) + '\n')
                P('witness certificate regenerated for %s / %s at %s: replay %s, accepted %s'
                  % (fm, label, ident(key), 'ok' if not bad else bad, ok))
    P('summary CPU %.1f s' % (time.process_time() - t0))
    open(os.path.join(outdir, 'summary.out'), 'w').write('\n'.join(lines) + '\n')
    return lines


def fixed_rest(e):
    k = e['key']
    g = k[2]
    kind, arc, cname = e['meta']
    n_sites = 2 if g == 'P2' else int(g[1:])
    return cname == 'cyl' and len(arc) == n_sites - 1 and kind in ('both', 'sites')


def replay(outdir):
    """The independent checker over the stored stage-4 and stage-5 certificates (C6 Replay)."""
    import gzip
    t0 = time.process_time()
    n = {'lp': 0, 's3': 0, 'exponent': 0}
    bad = []
    for path in ('certs.jsonl.gz', 'certs-witness.jsonl.gz'):
        p = os.path.join(outdir, path)
        if not os.path.exists(p):
            continue
        for line in gzip.open(p, 'rt'):
            r = json.loads(line)
            c = r['cert']
            if not isinstance(c, dict) or 'ctx' not in c:
                continue
            rays, A, unit, effs, d = c['ctx']
            rays = [[Fr(x) for x in v] for v in rays]
            effs = [[Fr(x) for x in v] for v in effs]
            try:
                if 'lp' in c:
                    CK._check_lp(c['lp']['status'] == 'feasible' and 'simplex-embeddable' or 'nonclassical',
                                 c['lp'], rays, effs, d)
                    n['lp'] += 1
                if 's3' in c:
                    CK.check_s3(c['s3'], rays, effs, unit, d)
                    n['s3'] += 1
                if 'exponent' in c:
                    Am = [[Fr(x) for x in v] for v in A]
                    for kk, dec in c['exponent'].items():
                        CK._check_exponent(kk, dec, rays, Am, effs, d)
                    n['exponent'] += 1
            except AssertionError as e:
                bad.append((r['key'], repr(e)))
    out = 'replay: certificates accepted %s; rejected %d %s; CPU %.1f s' % (n, len(bad), bad[:5], time.process_time() - t0)
    print(out)
    with open(os.path.join(outdir, 'replay.out'), 'w') as fh:
        fh.write(out + '\n')
    return not bad


if __name__ == '__main__':
    cmd, outdir = sys.argv[1], sys.argv[2]
    os.makedirs(outdir, exist_ok=True)
    if cmd == 'controls':
        controls(outdir)
    elif cmd == 'run':
        run(outdir, float(sys.argv[3]))
    elif cmd == 'summary':
        summary(outdir)
    elif cmd == 'replay':
        replay(outdir)
    else:
        raise SystemExit('unknown command')
