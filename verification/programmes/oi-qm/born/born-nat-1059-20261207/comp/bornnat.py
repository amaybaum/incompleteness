"""BORN-NAT (#1059): first check, run in the plan's order (section 7).

Usage: python3 bornnat.py first [certificate.json]

The plan fixes the order: K-reach (two-sided) runs first. A failed control is a hard stop: the
script then prints the control lines, 'controls green: False', and no verdict line, and runs no
further control or instance.
"""

import json
import sys
from fractions import Fraction

from natalg import Model, classify


# ---------------------------------------------------------------- models

def four_cycle():
    """K-reach positive control: X = Z/4, f = x+1, readout the identity, uniform laws on {x,x+1}."""
    f = [(x + 1) % 4 for x in range(4)]
    r = list(range(4))
    preps = [[1 if y in (x, (x + 1) % 4) else 0 for y in range(4)] for x in range(4)]
    return f, r, preps


def margolus(n, beta):
    """R3 on C_n: states (bits, phase); one step applies beta to the pairs of the current
    partition (phase 0: (0,1),(2,3),...; phase 1: (1,2),...,(n-1,0)) and flips the phase.
    beta is a permutation of {0,1,2,3}, with (a,b) encoded as 2a+b. Readout: site 0."""
    N = 2 ** n
    f, r = [], []
    for ph in (0, 1):
        for x in range(N):
            bits = [(x >> i) & 1 for i in range(n)]
            nb = bits[:]
            for i in range(ph, n + ph, 2):
                a, b = bits[i % n], bits[(i + 1) % n]
                v = beta[2 * a + b]
                nb[i % n], nb[(i + 1) % n] = v >> 1, v & 1
            y = sum(bit << i for i, bit in enumerate(nb))
            f.append((1 - ph) * N + y)
            r.append(bits[0])
    return f, r


def cylinder_preps_margolus(n, A):
    """H-prep cylinders on the site set A, every value and both phases."""
    N = 2 ** n
    preps = []
    for ph in (0, 1):
        for c in range(2 ** len(A)):
            vec = [0] * (2 * N)
            for x in range(N):
                if all(((x >> a) & 1) == ((c >> j) & 1) for j, a in enumerate(A)):
                    vec[ph * N + x] = 1
            preps.append(vec)
    return preps


# ---------------------------------------------------------------- certificate export

def export_cert(name, f, r, preps, model, res):
    P, certs = res['_cert_points']
    # locate each point's generator as (prep index, step s): regenerate orbits on X
    n = len(f)
    pts_X = []
    for i, p in enumerate(preps):
        v = list(p)
        seen = set()
        s = 0
        while tuple(v) not in seen:
            seen.add(tuple(v))
            pts_X.append((i, s, tuple(model.push_lab(v))))
            w = [0] * n
            for x, a in enumerate(v):
                if a:
                    w[f[x]] += a
            v = w
            s += 1
    # map each classified point to one (prep, s) with the same label mass up to scale
    from natalg import Basis
    QB = Basis(model.D)
    for g in model.gens:
        QB.add(model.phi(g))
    cols = QB.piv
    psi = [model.Phi[c][1] for c in cols]
    locate = {}
    for (i, s, m) in pts_X:
        tot = sum(m)
        key = tuple(Fraction(model.phi(list(m))[c], tot) for c in cols)
        locate.setdefault(key, (i, s))
    out = {'name': name, 'f': f, 'r': r, 'preps': preps, 'psi': [list(t) for t in psi],
           'd': res['dimQ'], 'points': [], 'label': res['label'],
           'monomial': res['monomial']}
    for (st, i, w) in certs:
        out['points'].append({'gen': list(locate[P[i]]), 'status': st,
                              'cert': None if w is None else [str(x) for x in w]})
    if res.get('exponent'):
        out['exponent'] = {'%s%d' % k: [v[0], v[1]] for k, v in res['exponent']['per'].items()}
        out['ray_gens'] = [list(locate[p]) for p in res['rays']]
    return out


# ---------------------------------------------------------------- K-reach

def k_reach(certs):
    lines = []
    ok = True
    f, r, preps = four_cycle()
    m = Model(f, r, preps, 'four-cycle')
    res = classify(m, want_cert=True)
    certs.append(export_cert('four-cycle', f, r, preps, m, res))
    ex = res.get('exponent', {})
    lines.append('K-reach pos (fitted 4-cycle): dimQ=%d rank_mod=%s dimM=%d rays=%d label=%s embed=%s'
                 % (res['dimQ'], res['rank_mod'], res['dimM'], res['n_rays'], res['label'],
                    res.get('embed')))
    for k, v in sorted(ex.get('per', {}).items()):
        lines.append('  exponent %s p=%d: %s%s' % (k[0], k[1], v[0], (' (' + v[1] + ')') if v[1] else ''))
    lines.append('  exponent sets: R=%s C=%s head=%s' % (ex['sets']['R'], ex['sets']['C'], ex['head']))
    exp_ok = (res['label'] == 'mixing' and res.get('embed') == 'simplex-embeddable')
    lines.append('  expected (plan): mixing, simplex-embeddable, exponent set {2} over R, '
                 'K-generic generic, head represents')
    rank_ok = all(x == res['dimQ'] for x in res['rank_mod'])
    pos1 = exp_ok and ex['sets']['R'] == [2] and ex['head'] == 'represents' and rank_ok
    lines.append('  label part: %s; exponent part: %s; K-exact ranks: %s'
                 % ('green' if exp_ok else 'FAILED',
                    'green' if ex['sets']['R'] == [2] and ex['head'] == 'represents' else 'FAILED',
                    'green' if rank_ok else 'FAILED'))
    lines.append('K-reach pos (fitted 4-cycle): %s' % ('green' if pos1 else 'FAILED'))
    ok &= pos1
    # native monomial: R3 on C4, beta = identity, cylinders on all sites (point laws)
    n = 4
    beta = [0, 1, 2, 3]
    f, r = margolus(n, beta)
    preps = cylinder_preps_margolus(n, list(range(n)))
    m = Model(f, r, preps, 'R3-C4-id-full')
    res = classify(m, want_cert=True)
    certs.append(export_cert('R3-C4-id-full', f, r, preps, m, res))
    pos2 = res['label'] == 'monomial' and all(x == res['dimQ'] for x in res['rank_mod'])
    lines.append('K-reach pos (native R3, C4, beta=id, cylinder on all sites): dimQ=%d rank_mod=%s '
                 'label=%s G1cond=%s -> %s' % (res['dimQ'], res['rank_mod'], res['label'],
                                              res['G1cond'], 'green' if pos2 else 'FAILED'))
    ok &= pos2
    return ok, lines


def first(cert_path):
    certs = []
    ok, lines = k_reach(certs)
    for ln in lines:
        print(ln)
    if not ok:
        print('controls green: False')
        print('hard stop: a K-reach positive control failed; K-red, K-hand, K-generic, K-G, '
              'the remaining K-reach records and the R3 instances were not run; no verdict line')
    else:
        print('K-reach positive controls green; the remaining first-check items are not '
              'implemented in this revision')
        print('controls green: False')
    if cert_path:
        with open(cert_path, 'w') as fh:
            json.dump(certs, fh, indent=1, sort_keys=True)
            fh.write('\n')


if __name__ == '__main__':
    if len(sys.argv) >= 2 and sys.argv[1] == 'first':
        first(sys.argv[2] if len(sys.argv) > 2 else None)
    else:
        print(__doc__)
