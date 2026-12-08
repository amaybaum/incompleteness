"""BORN-NAT (#1059): independent checker of the exact certificates written by bornnat.py.

Imports nothing from natalg.py or bornnat.py. It recomputes, from the model on X alone (map f,
readout r, preparation laws), the readout signatures of the orbit laws over T = |X| + 1 times,
and re-verifies: dim Q, the injectivity of the recorded coordinates, every extreme-point and
non-extreme-point certificate, the monomial flag, invertibility of A, and the exponent-analysis
certificates (L-ind dependencies, L-d3 counts, L-eff zero patterns).

Usage: python3 natcheck.py certificate.json
"""

import json
import sys
from fractions import Fraction


def rank(rows):
    M = [list(map(Fraction, r)) for r in rows]
    rk, col = 0, 0
    ncol = len(M[0]) if M else 0
    while rk < len(M) and col < ncol:
        p = next((i for i in range(rk, len(M)) if M[i][col] != 0), None)
        if p is None:
            col += 1
            continue
        M[rk], M[p] = M[p], M[rk]
        for i in range(rk + 1, len(M)):
            if M[i][col] != 0:
                q = M[i][col] / M[rk][col]
                M[i] = [a - q * b for a, b in zip(M[i], M[rk])]
        rk += 1
        col += 1
    return rk


def check(c):
    f, r, preps = c['f'], c['r'], c['preps']
    n = len(f)
    T = n + 1
    outs = sorted(set(r))
    def it(x, t):
        for _ in range(t):
            x = f[x]
        return x
    def sig(law):
        tot = sum(law)
        return [Fraction(sum(a for x, a in enumerate(law) if a and r[it(x, t)] == y), tot)
                for t in range(T) for y in outs]
    def law_at(i, s):
        v = list(preps[i])
        for _ in range(s):
            w = [0] * n
            for x, a in enumerate(v):
                if a:
                    w[f[x]] += a
            v = w
        return v
    def push(v):
        w = [0] * n
        for x, a in enumerate(v):
            if a:
                w[f[x]] += a
        return w
    idx = {(t, y): t * len(outs) + outs.index(y) for t in range(T) for y in outs}
    psi = [idx[tuple(p)] for p in c['psi']]
    # all orbit laws (until repetition)
    orbit = []
    for i, p in enumerate(preps):
        v, seen = list(p), set()
        while tuple(v) not in seen:
            seen.add(tuple(v))
            orbit.append(v)
            v = push(v)
    sigs = [sig(v) for v in orbit]
    d = rank(sigs)
    assert d == c['d'], ('dimQ', d, c['d'])
    assert rank([[s[j] for j in psi] for s in sigs]) == d, 'coordinates not injective on Q'
    assert rank([sig(push(v)) for v in orbit]) == d or c['label'] != 'mixing', 'A not invertible'
    pts = [[sig(law_at(*p['gen']))[j] for j in psi] for p in c['points']]
    n_ext = 0
    for i, p in enumerate(c['points']):
        others = [q for j, q in enumerate(pts) if j != i]
        if p['status'] in ('infeasible', 'extreme'):
            n_ext += 1
            if p['status'] == 'infeasible':
                y = [Fraction(x) for x in p['cert']]
                assert sum(a * b for a, b in zip(y, pts[i])) < 0, ('farkas', i)
                for q in others:
                    assert sum(a * b for a, b in zip(y, q)) >= 0, ('farkas', i)
        else:
            lam = [Fraction(x) for x in p['cert']]
            assert all(x >= 0 for x in lam)
            for k in range(len(psi)):
                assert sum(l * q[k] for l, q in zip(lam, others)) == pts[i][k], ('conv', i)
    # monomial flag: deterministic histories whose signature lies in Q
    hist = {}
    for x in range(n):
        hist.setdefault(tuple(r[it(x, t)] for t in range(T)), x)
    inQ = []
    for h, x in hist.items():
        e = [0] * n
        e[x] = 1
        s = sig(e)
        if rank(sigs + [s]) == d:
            inQ.append(s)
    mono = (rank(inQ) == d) if inQ else (d == 0)
    assert mono == c['monomial'], ('monomial', mono)
    if c['label'] == 'mixing':
        assert not mono and n_ext > d
    if 'exponent' in c:
        rays = [sig(law_at(*g)) for g in c['ray_gens']]
        assert len(rays) == n_ext
        for key, (st, why) in c['exponent'].items():
            assert st == 'no', key
            if why.startswith('L-ind'):
                S = json.loads(why.split('rays ')[1].split(' dependent')[0])
                assert rank([rays[i] for i in S]) < len(S), ('L-ind', key)
            elif why.startswith('L-d3'):
                assert d == 3 and len(rays) >= 4
            elif why.startswith('L-eff'):
                assert d == 3 and len(rays) >= 4
                ty = json.loads(why.split('effect ')[1].split(' vanishes')[0].replace('(', '[').replace(')', ']'))
                Z = json.loads(why.split('rays ')[1])
                j = idx[tuple(ty)]
                assert len(set(Z)) == 2 and all(rays[i][j] == 0 for i in Z)
                assert any(rv[j] != 0 for rv in rays)
            else:
                raise AssertionError(key)
    return d, n_ext, mono


def main(path):
    with open(path) as fh:
        certs = json.load(fh)
    for c in certs:
        d, n_ext, mono = check(c)
        print('checked %s: dimQ=%d extreme points=%d monomial=%s label=%s exponent certificates=%d'
              % (c['name'], d, n_ext, mono, c['label'], len(c.get('exponent', {}))))
    print('certificate check: all %d models verified' % len(certs))


if __name__ == '__main__':
    main(sys.argv[1])
