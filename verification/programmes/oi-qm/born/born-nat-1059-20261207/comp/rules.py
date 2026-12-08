"""BORN-NAT (#1059): the native rules R1-R4 and the preparation grid of AMEND-1 A4-A6.

Every model is (f, r) on X = {0, ..., |X|-1}: a map f and the site-0 readout r. Preparations are
nonnegative integer vectors on X (laws up to positive scale).

States and readouts.
  R1, R2: x = (prev slice, current slice), index sum_i p_i q^i + q^n sum_i c_i q^i; one step maps
          (p, c) to (c, c'), c'_i = F(...) - p_i mod q; readout c_0.
  R3:     x = (bits, Margolus phase), index phase * 2^n + sum_i b_i 2^i; one step applies beta to the
          pairs of the current partition (phase 0: (0,1),(2,3),...; phase 1: (1,2),...,(n-1,0)) and
          flips the phase; readout b_0.
  R4:     x = bits, index sum_i b_i 2^i; elementary rule; readout b_0. On the eventual image E the
          states are those of E, in increasing order.
"""

from itertools import permutations, product
from math import gcd


# ---------------------------------------------------------------- graphs and arcs

def graph(name):
    if name.startswith('C'):
        n = int(name[1:])
        return n, [((i - 1) % n, (i + 1) % n) for i in range(n)]
    if name == 'P2':
        return 2, [(1,), (0,)]
    raise ValueError(name)


def arcs(name):
    """Arcs containing site 0, sizes 1 to n-1 (A6), in a fixed order; on P2 only {0}."""
    if name == 'P2':
        return [[0]]
    n = int(name[1:])
    out = []
    for ln in range(1, n):
        for s in range(-(ln - 1), 1):
            out.append([(s + k) % n for k in range(ln)])
    return out


# ---------------------------------------------------------------- rules

def second_order(n, q, nbrs, update):
    """update(i, c, p) -> new value at site i (before subtracting p_i)."""
    N = q ** n
    f, r = [], []
    for x in range(N * N):
        pv, cv = x % N, x // N
        p = [(pv // q ** i) % q for i in range(n)]
        c = [(cv // q ** i) % q for i in range(n)]
        new = [(update(i, c) - p[i]) % q for i in range(n)]
        y = sum(c[i] * q ** i for i in range(n)) + N * sum(new[i] * q ** i for i in range(n))
        f.append(y)
        r.append(c[0])
    return f, r


def r1(Fidx, gname, three=False):
    n, nb = graph(gname)
    if three:
        upd = lambda i, c: (Fidx >> (4 * c[nb[i][0]] + 2 * c[i] + c[nb[i][1]])) & 1
    else:
        upd = lambda i, c: (Fidx >> (2 * c[nb[i][0]] + c[nb[i][1]])) & 1
    return second_order(n, 2, nb, upd)


def r2(a, cdiv, gname, q):
    n, nb = graph(gname)
    upd = lambda i, c: (sum(c[j] for j in nb[i]) + a) // cdiv
    return second_order(n, q, nb, upd)


def r3(beta, gname):
    n = int(gname[1:])
    N = 2 ** n
    f, r = [], []
    for ph in (0, 1):
        for x in range(N):
            bits = [(x >> i) & 1 for i in range(n)]
            nbits = bits[:]
            for i in range(ph, n + ph, 2):
                a, b = bits[i % n], bits[(i + 1) % n]
                v = beta[2 * a + b]
                nbits[i % n], nbits[(i + 1) % n] = v >> 1, v & 1
            y = sum(bit << i for i, bit in enumerate(nbits))
            f.append((1 - ph) * N + y)
            r.append(bits[0])
    return f, r


def r4(rule, gname):
    n = int(gname[1:])
    N = 2 ** n
    f, r = [], []
    for x in range(N):
        b = [(x >> i) & 1 for i in range(n)]
        nb = [(rule >> (4 * b[(i - 1) % n] + 2 * b[i] + b[(i + 1) % n])) & 1 for i in range(n)]
        f.append(sum(v << i for i, v in enumerate(nb)))
        r.append(b[0])
    return f, r


def eventual_image(f):
    S = set(range(len(f)))
    while True:
        T = {f[x] for x in S}
        if T == S:
            return sorted(S)
        S = T


def eca_representatives():
    def refl(k):
        return sum(((k >> (4 * a + 2 * b + c)) & 1) << (4 * c + 2 * b + a)
                   for a in (0, 1) for b in (0, 1) for c in (0, 1))

    def comp(k):
        return sum((1 - ((k >> (7 - j)) & 1)) << j for j in range(8))
    reps = set()
    for k in range(256):
        reps.add(min(k, refl(k), comp(k), refl(comp(k))))
    return sorted(reps)


# ---------------------------------------------------------------- coordinates

def coord_value(fam, gname, q, x, coord):
    """Value of a coordinate at state index x (R1/R2: (site, 'prev'|'cur'); R3/R4: site)."""
    if fam in ('R1a', 'R1b', 'R2'):
        n, _ = graph(gname)
        N = q ** n
        i, sl = coord
        v = (x % N) if sl == 'prev' else (x // N)
        return (v // q ** i) % q
    if fam == 'R3':
        n = int(gname[1:])
        return ((x % (2 ** n)) >> coord) & 1
    return (x >> coord) & 1


def coord_sets(fam, gname):
    out = []
    for a in arcs(gname):
        if fam in ('R1a', 'R2'):
            out.append(('both', a, [(i, s) for i in a for s in ('prev', 'cur')], [(i, 'cur') for i in a]))
            out.append(('cur', a, [(i, 'cur') for i in a], [(i, 'cur') for i in a]))
        elif fam == 'R1b':
            out.append(('both', a, [(i, s) for i in a for s in ('prev', 'cur')], [(i, 'cur') for i in a]))
        else:
            out.append(('sites', a, list(a), list(a)))
    return out


# ---------------------------------------------------------------- preparations (A4-A6)

def _norm(v):
    g = 0
    for a in v:
        g = gcd(g, a)
    return tuple(a // g for a in v) if g else tuple(v)


def prep_sets(fam, gname, q, f, r, states):
    """All preparation sets of the A6 grid for one model, deduplicated by content.

    states: the carrier (list of state indices of the original X; for R4 on E, the states of E).
    f, r are given on the carrier's own indices 0..len(states)-1.
    Returns a list of (spec, laws)."""
    nX = len(states)
    phase = (lambda x: x // (2 ** int(gname[1:]))) if fam == 'R3' else (lambda x: 0)
    phases = (0, 1) if fam == 'R3' else (0,)
    out = []
    seen = {}
    for kind, arc, coords, cur in coord_sets(fam, gname):
        vals = [[coord_value(fam, gname, q, states[k], c) for c in coords] for k in range(nX)]
        curv = [[coord_value(fam, gname, q, states[k], c) for c in cur] for k in range(nX)]
        cons = [('cyl', lambda k: tuple(vals[k])),
                ('sum', lambda k: sum(vals[k]) % q)]
        if len(arc) >= 2:
            cons.append(('eq', lambda k: int(curv[k][0] == curv[k][-1])))
        for cname, g in cons:
            laws = {}
            for k in range(nX):
                key = (phase(states[k]), g(k))
                laws.setdefault(key, [0] * nX)[k] = 1
            lawlist = [laws[k] for k in sorted(laws)]
            out.append(((kind, tuple(arc), cname), lawlist))
            if cname == 'cyl':
                sel = []
                for mu in lawlist:
                    push = [0] * nX
                    for k, a in enumerate(mu):
                        if a:
                            push[f[k]] += a
                    for y in sorted(set(r)):
                        v = [a if r[k] == y else 0 for k, a in enumerate(push)]
                        if any(v):
                            sel.append(v)
                out.append(((kind, tuple(arc), 'recsel'), sel))
    res = []
    for spec, laws in out:
        key = frozenset(_norm(v) for v in laws)
        if key in seen:
            continue
        seen[key] = spec
        res.append((spec, laws))
    return res


def restrict(f, r, E):
    idx = {x: k for k, x in enumerate(E)}
    return [idx[f[x]] for x in E], [r[x] for x in E]


def families():
    """The A6 rule list: (family, params, graph, q, carrier)."""
    out = []
    for g in ('C3', 'C4'):
        for F in range(16):
            out.append(('R1a', F, g, 2, 'X'))
    for F in range(256):
        out.append(('R1b', F, 'C3', 2, 'X'))
    for g, q in (('C3', 3), ('P2', 4), ('P2', 5)):
        for a in (0, 1):
            for c in (2, 3):
                out.append(('R2', (a, c), g, q, 'X'))
    for g in ('C4', 'C6'):
        for beta in permutations(range(4)):
            out.append(('R3', beta, g, 2, 'X'))
    for g in ('C4', 'C5'):
        for rule in eca_representatives():
            for car in ('X', 'E'):
                out.append(('R4', rule, g, 2, car))
    return out


def build(fam, par, g, q, car):
    """(f, r, states) on the carrier."""
    if fam == 'R1a':
        f, r = r1(par, g)
    elif fam == 'R1b':
        f, r = r1(par, g, three=True)
    elif fam == 'R2':
        f, r = r2(par[0], par[1], g, q)
    elif fam == 'R3':
        f, r = r3(list(par), g)
    else:
        f, r = r4(par, g)
    states = list(range(len(f)))
    if car == 'E':
        states = eventual_image(f)
        f, r = restrict(f, r, states)
    return f, r, states
