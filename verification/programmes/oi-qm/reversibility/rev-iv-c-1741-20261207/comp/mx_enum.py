#!/usr/bin/env python3
"""REV-IV-C (#1741), plan section 3.1: exact finite enumeration for row MX-sel.

For shapes (2, 2) and (2, 3): every map phi of S = {0, ..., |S|-1}; two invariant laws, the generic
one (weights 1, 2, ... on the distinct periodic cycles, constant on each cycle) and the uniform law
on the periodic points; every G_rel class of identifications beta : S -> prod S_i. For each
(phi, mu, class) in which phi couples two sites, the script decides whether
Z(phi, mu) = {c in Sym(S) : c phi = phi c, mu o c = mu} lies in beta^-1 G_rel beta.
By K-MX1 the Remark's conclusion fails at (phi, mu, beta) exactly when it does.

Integer arithmetic only. Control (E+): for every bijective phi and every coupling class, Z is not
contained in beta^-1 G_rel beta; a bijective exception is an enumerator defect. The control state is
written to comp/controls_u.tsv (row MX-sel, control E+).

Usage: python3 -I mx_enum.py   (from the record's comp directory or with the path of that directory)
"""
import itertools
import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))


def product_points(shape):
    return list(itertools.product(*[range(k) for k in shape]))


def grel(shape):
    """G_rel as permutations of the point indices: a bijection in each factor, factors of equal size
    permuted."""
    pts = product_points(shape)
    idx = {p: i for i, p in enumerate(pts)}
    out = set()
    n = len(shape)
    for perm in itertools.permutations(range(n)):
        if any(shape[perm[i]] != shape[i] for i in range(n)):
            continue
        for fs in itertools.product(*[list(itertools.permutations(range(k))) for k in shape]):
            # output component i is fs[i] applied to input component perm[i]
            g = tuple(idx[tuple(fs[i][p[perm[i]]] for i in range(n))] for p in pts)
            out.add(g)
    return out


def classes(shape, G):
    """One representative per G_rel class of bijections beta : S -> P (beta as a tuple of indices)."""
    m = len(G and next(iter(G)))
    seen, reps = set(), []
    for beta in itertools.permutations(range(m)):
        if beta in seen:
            continue
        reps.append(beta)
        for g in G:
            seen.add(tuple(g[b] for b in beta))
    return reps


def cycles(phi):
    m = len(phi)
    per = []
    for s in range(m):
        x = s
        for _ in range(m):
            x = phi[x]
        # x is periodic; s periodic iff it lies on x's cycle
        y, cyc = x, []
        while True:
            cyc.append(y)
            y = phi[y]
            if y == x:
                break
        if s in cyc and min(cyc) == s:
            per.append(tuple(sorted(cyc)))
    return per


def laws(phi):
    cyc = cycles(phi)
    m = len(phi)
    gen = [0] * m
    uni = [0] * m
    for k, c in enumerate(cyc):
        for s in c:
            gen[s] = k + 1
            uni[s] = 1
    return {'generic': gen, 'uniform': uni}


def invariant(phi, mu):
    push = [0] * len(phi)
    for t, w in enumerate(mu):
        push[phi[t]] += w
    return push == list(mu)


def couples(F, shape, pts, idx):
    """Some output component of F depends on two distinct input components."""
    n = len(shape)
    for i in range(n):
        deps = 0
        for j in range(n):
            dep = False
            for p in pts:
                for v in range(shape[j]):
                    q = list(p)
                    q[j] = v
                    if pts[F[idx[p]]][i] != pts[F[idx[tuple(q)]]][i]:
                        dep = True
                        break
                if dep:
                    break
            deps += dep
        if deps >= 2:
            return True
    return False


def run(shape):
    pts = product_points(shape)
    idx = {p: i for i, p in enumerate(pts)}
    m = len(pts)
    G = grel(shape)
    reps = classes(shape, G)
    perms = np.array(list(itertools.permutations(range(m))), dtype=np.int64)
    res = {'maps': 0, 'noninj': 0, 'classes': len(reps), 'G_rel': len(G)}
    for lname in ('generic', 'uniform'):
        res[lname] = {'inst': 0, 'coupling': 0, 'bij_coupling': 0, 'bij_exception': 0,
                      'noninj_coupling': 0, 'counter': 0, 'noninj_holds': 0}
    examples = []
    inv_ok = True
    for phi in itertools.product(range(m), repeat=m):
        res['maps'] += 1
        bij = len(set(phi)) == m
        if not bij:
            res['noninj'] += 1
        ph = np.array(phi)
        cent = perms[(perms[:, ph] == ph[perms]).all(axis=1)]
        for lname, mu in laws(phi).items():
            if not invariant(phi, mu):
                inv_ok = False
            mua = np.array(mu)
            Z = cent[(mua[cent] == mua).all(axis=1)]
            r = res[lname]
            for beta in reps:
                r['inst'] += 1
                binv = [0] * m
                for s, p in enumerate(beta):
                    binv[p] = s
                F = [beta[phi[binv[p]]] for p in range(m)]
                if not couples(F, shape, pts, idx):
                    continue
                r['coupling'] += 1
                inside = all(tuple(beta[c[binv[p]]] for p in range(m)) in G for c in Z.tolist())
                if bij:
                    r['bij_coupling'] += 1
                    if inside:
                        r['bij_exception'] += 1
                else:
                    r['noninj_coupling'] += 1
                    if inside:
                        r['counter'] += 1
                        if len(examples) < 3 and lname == 'uniform':
                            examples.append((phi, lname, mu, beta, len(Z)))
                    else:
                        r['noninj_holds'] += 1
    return res, examples, inv_ok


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
    tot_bij = 0
    tot_counter = 0
    for shape in ((2, 2), (2, 3)):
        res, ex, inv_ok = run(shape)
        print(f'shape {shape}: |S| = {res["maps"] and len(product_points(shape))}, maps {res["maps"]}, '
              f'non-injective {res["noninj"]}, |G_rel| {res["G_rel"]}, classes {res["classes"]}; '
              f'every law invariant: {inv_ok}')
        ok = ok and inv_ok
        for lname in ('generic', 'uniform'):
            r = res[lname]
            print(f'  law {lname}: instances {r["inst"]}, coupling {r["coupling"]}; '
                  f'bijective coupling {r["bij_coupling"]} (exceptions {r["bij_exception"]}); '
                  f'non-injective coupling {r["noninj_coupling"]}: conclusion fails {r["counter"]}, '
                  f'holds {r["noninj_holds"]}')
            tot_bij += r['bij_coupling']
            tot_counter += r['counter']
            if r['bij_exception']:
                ok = False
        for phi, lname, mu, beta, nz in ex:
            print(f'  countermodel: phi {list(phi)}, law {lname} {mu}, beta {list(beta)}, |Z| {nz}')
    km = (0, 0, 1, 3)
    shape = (2, 2)
    pts = product_points(shape)
    idx = {p: i for i, p in enumerate(pts)}
    G = grel(shape)
    mu = laws(km)['uniform']
    Z = [c for c in itertools.permutations(range(4))
         if all(c[km[s]] == km[c[s]] for s in range(4)) and all(mu[c[s]] == mu[s] for s in range(4))]
    beta = (0, 1, 2, 3)
    kc = couples(list(km), shape, pts, idx) and all(c in G for c in Z) and len(set(km)) < 4
    print(f'kernel countermodel phi {list(km)} (S = Fin 2 x Fin 2 indexed 2x+y, beta the identity), '
          f'uniform law on periodic points {mu}: |Z| {len(Z)}, couples and Z inside G_rel: {kc}')
    ok = ok and kc
    state = 'green' if ok else 'failed'
    write_control('MX-sel', 'E+', state,
                  f'comp/mx_enum.py: {tot_bij} bijective coupling instances, no exception; '
                  f'{tot_counter} non-injective countermodel instances' if ok else
                  'comp/mx_enum.py: bijective exception or non-invariant law')
    print(f'E+: {state}')
    return 0 if ok else 2


if __name__ == '__main__':
    sys.exit(main())
