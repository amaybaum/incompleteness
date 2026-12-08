#!/usr/bin/env python3
"""REV-IV-C (#1741), plan section 3.1, control (E x) for row MX-sel.

Independent recomputation for each reported countermodel. A brute force over all |S|! identifications
gamma evaluates the explicit criterion "equal data to beta" (gamma phi gamma^-1 = beta phi beta^-1 and
gamma_* mu = beta_* mu), lists the selected set and sorts it into G_rel classes. G_rel membership is
tested directly from its definition (a factor permutation between factors of equal size, and in each
output component an injective function of the one input component it is routed from); no centralizer
is computed. The countermodel stands iff the selected set contains beta and lies in beta's class, so
that the criterion singles out beta up to G_rel. The result must agree with comp/mx_enum.py and with
the kernel theorem `mx_countermodel`. The control state is written to comp/controls_u.tsv.
"""
import itertools
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

# (shape, phi, mu, beta): the kernel countermodel and one countermodel of shape (2, 3) from mx_enum.out
REPORTED = [
    ((2, 2), (0, 0, 1, 3), (1, 0, 0, 1), (0, 1, 2, 3)),
    ((2, 3), (0, 0, 0, 0, 1, 2), (1, 0, 0, 0, 0, 0), (0, 1, 2, 3, 4, 5)),
]


def in_grel(g, shape):
    pts = list(itertools.product(*[range(k) for k in shape]))
    n = len(shape)
    for route in itertools.permutations(range(n)):
        if any(shape[route[i]] != shape[i] for i in range(n)):
            continue
        good = True
        for i in range(n):
            f = {}
            for k, p in enumerate(pts):
                a, b = p[route[i]], pts[g[k]][i]
                if f.setdefault(a, b) != b:
                    good = False
                    break
            if not good or len(set(f.values())) != shape[route[i]]:
                good = False
                break
        if good:
            return True
    return False


def data(gamma, phi, mu):
    m = len(phi)
    ginv = [0] * m
    for s, p in enumerate(gamma):
        ginv[p] = s
    conj = tuple(gamma[phi[ginv[p]]] for p in range(m))
    push = tuple(mu[ginv[p]] for p in range(m))
    return conj, push


def check(shape, phi, mu, beta):
    m = len(phi)
    d0 = data(beta, phi, mu)
    sel = [g for g in itertools.permutations(range(m)) if data(g, phi, mu) == d0]
    binv = [0] * m
    for s, p in enumerate(beta):
        binv[p] = s
    classes = {}
    for g in sel:
        h = tuple(g[binv[p]] for p in range(m))  # g = h beta
        key = 'beta' if in_grel(h, shape) else 'other'
        classes.setdefault(key, []).append(g)
    holds = tuple(beta) in sel and set(classes) == {'beta'}
    return sel, classes, holds


def write_control(row, ctl, state, note):
    path = os.path.join(HERE, 'controls_u.tsv')
    lines = []
    if os.path.exists(path):
        with open(path, encoding='utf-8') as fh:
            lines = [l.rstrip('\n') for l in fh if l.strip()]
    lines = [l for l in lines if not l.startswith(f'{row}\t{ctl}\t')]
    if not lines or not lines[0].startswith('#'):
        lines.insert(0, '# row\tcontrol\tstate\tsource and note')
    lines.append(f'{row}\t{ctl}\t{state}\t{note}')
    with open(path, 'w', encoding='utf-8') as fh:
        fh.write('\n'.join(lines) + '\n')


def main():
    ok = True
    for shape, phi, mu, beta in REPORTED:
        sel, classes, holds = check(shape, phi, mu, beta)
        print(f'shape {shape}, phi {list(phi)}, mu {list(mu)}, beta {list(beta)}: selected '
              f'{len(sel)} of {len(list(itertools.permutations(range(len(phi)))))} identifications; '
              f'in the class of beta {len(classes.get("beta", []))}, outside it {len(classes.get("other", []))}; '
              f'the criterion singles out beta up to G_rel: {holds}')
        for g in sel:
            print(f'  selected {list(g)}')
        ok = ok and holds
    state = 'green' if ok else 'failed'
    write_control('MX-sel', 'E-x', state,
                  'comp/mx_cross.py: brute force over all identifications; for each reported countermodel '
                  'the equal-data criterion selects only identifications equivalent to beta'
                  if ok else 'comp/mx_cross.py: disagreement with the enumerator')
    print(f'E x: {state}')
    return 0 if ok else 2


if __name__ == '__main__':
    sys.exit(main())
