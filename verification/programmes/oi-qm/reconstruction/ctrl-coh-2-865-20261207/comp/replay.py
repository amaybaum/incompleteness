"""CTRL-COH-2 (#865) control K3: independent replay, importing nothing from cc2.py or groups.py.
For every case of degree <= 1024 in PRIMARY.json it rebuilds the generators from the rule
tables with plain Python, computes the group order and primitivity with SymPy's permutation
groups, decides the Alt flag from the order, and recomputes every delta value: exactly over
the group (Alt formula or enumeration via SymPy's generator), or, for word-search upper bounds,
by its own breadth-first search with the same semantics.

Jordan certificate (added after the primary results were known, owner decision of 2026-12-07,
#914 comment 7494279551): before any group-order computation, every replayed case is tested by
the replay's own certificate, which reads only the case's generators. The rule, fixed before the
run: a case is certified when (a) its group is primitive by this file's own minimal-block test
(Atkinson's algorithm) and (b) a deterministic pseudo-random word search over the generators and
phi^-1 finds an element having a power that is a p-cycle, p prime, p <= degree - 3, the power
being checked directly. By Jordan's theorem (a primitive group containing a p-cycle with p prime
and p <= n - 3 contains Alt(n)), a certified case has Alt <= G, the conclusion the order test
`order in (n!, n!/2)` gave. For a certified case the order is not computed (a certified case whose order the primary
quotes is recorded as a K3 mismatch, `order-not-replayed`); for every other case the order is
computed with SymPy as before. The certificate's controls run first, in both directions.
A hard CPU cap (RLIMIT_CPU, seconds, third argument) stops the run; the output then records the
completed cases and `halted: true`.
Usage: python3 replay.py PRIMARY.json OUT.json CPU_SECONDS"""
import itertools
import json
import math
import random
import resource
import signal
import sys
from fractions import Fraction

from sympy.combinatorics import Permutation, PermutationGroup

TABLES = {
    "R1": [l | r for l in (0, 1) for c in (0, 1) for r in (0, 1)],
    "R2": [l & r for l in (0, 1) for c in (0, 1) for r in (0, 1)],
    "R3": [c & (l | r) for l in (0, 1) for c in (0, 1) for r in (0, 1)],
    "LIN": [l ^ r for l in (0, 1) for c in (0, 1) for r in (0, 1)],
}
PR = {"hres": None, "1/3": Fraction(1, 3), "2/3": Fraction(2, 3)}


def bits(x, k):
    return [(x >> i) & 1 for i in range(k)]


def num(v):
    return sum(b << i for i, b in enumerate(v))


def generators(rule, L, cls):
    if rule == "BP-swap":
        k = L
        def step(v):
            v = list(v)
            for par in (0, 1):
                for a in range(par, L, 2):
                    b = (a + 1) % L
                    v[a], v[b] = v[b], v[a]
            return v
        cur0 = 0
    else:
        k = 2 * L
        f = TABLES[rule]
        def step(v):
            p, c = v[:L], v[L:]
            new = [(f[c[(i - 1) % L] * 4 + c[i] * 2 + c[(i + 1) % L]] - p[i]) % 2 for i in range(L)]
            return c + new
        cur0 = L
    n = 1 << k
    phi = [num(step(bits(x, k))) for x in range(n)]
    flips = [[x ^ (1 << (cur0 + j)) for x in range(n)] for j in range(L)]
    gens = [phi] + ([flips[0]] if cls == "O0" else flips)
    return gens, n, k, cur0


def coarse(x, k, cur0, L, cg, L0, m):
    v = bits(x, k)[cur0:cur0 + L]
    y = 0
    for j in range(L0):
        s = sum(v[j * m:(j + 1) * m])
        y |= ((1 if s > 0 else 0) if cg == "occ" else s % 2) << j
    return y


def weight(x, k, pc):
    if PR[pc] is None:
        return 1
    w = PR[pc]
    out = 1
    for b in bits(x, k):
        out *= w.numerator if b else (w.denominator - w.numerator)
    return out


def disp(img, ys, ws, fw):
    lw = {}
    any_out = False
    for x, ix in enumerate(img):
        if ys[ix] != ys[x]:
            any_out = True
            lw[ys[x]] = lw.get(ys[x], 0) + ws[x]
    if not any_out:
        return None
    return max(Fraction(lw.get(y, 0), fw[y]) for y in fw)


def alt_formula(ys, ws, fw):
    best = None
    for y, y2 in itertools.permutations(fw, 2):
        m1 = [ws[x] for x in range(len(ys)) if ys[x] == y]
        m2 = [ws[x] for x in range(len(ys)) if ys[x] == y2]
        if len(m2) < 2:
            continue
        v = max(Fraction(min(m1), fw[y]), Fraction(min(m2), fw[y2]))
        best = v if best is None or v < best else best
    return best


def bfs(gens, n, maxlen, cap):
    ident = tuple(range(n))
    seen = {ident}
    out, frontier = [], [ident]
    for L in range(1, maxlen + 1):
        nf = []
        for w in frontier:
            for g in gens:
                p = tuple(g[i] for i in w)
                if p in seen:
                    continue
                seen.add(p)
                nf.append(p)
                out.append((L, p))
                if len(seen) >= cap:
                    return out
        frontier = nf
        if not nf:
            break
    return out


def is_prime(p):
    return p >= 2 and all(p % d for d in range(2, int(p ** 0.5) + 1))


def own_primitive(gens, n):
    """Atkinson: G is primitive iff for every b != 0 the finest G-invariant partition joining 0
    and b is the trivial one-block partition. Requires transitivity, checked first."""
    seen, stack = {0}, [0]
    while stack:
        x = stack.pop()
        for g in gens:
            if g[x] not in seen:
                seen.add(g[x]); stack.append(g[x])
    if len(seen) != n:
        return False
    for b in range(1, n):
        par = list(range(n))

        def find(x):
            while par[x] != x:
                par[x] = par[par[x]]; x = par[x]
            return x
        par[find(b)] = find(0)
        queue = [(0, b)]
        while queue:
            x, y = queue.pop()
            for g in gens:
                u, v = find(g[x]), find(g[y])
                if u != v:
                    par[v] = u
                    queue.append((g[x], g[y]))
        if len({find(x) for x in range(n)}) != 1:
            return False
    return True


def cycles(perm):
    n = len(perm)
    seen = [False] * n
    out = []
    for i in range(n):
        if not seen[i]:
            c, j = 0, i
            while not seen[j]:
                seen[j] = True; j = perm[j]; c += 1
            out.append(c)
    return out


def power(perm, e):
    n = len(perm)
    res, base = list(range(n)), list(perm)
    while e:
        if e & 1:
            res = [base[x] for x in res]
        base = [base[x] for x in base]
        e >>= 1
    return res


def prime_cycle_witness(gens, n, tries=4000, maxlen=60, seed=865):
    """Deterministic search for an element with a power that is a p-cycle, p prime, p <= n-3.
    Returns (p, word length) or None. The p-cycle is verified directly."""
    rng = random.Random(seed)
    for _ in range(tries):
        g = list(range(n))
        length = rng.randint(1, maxlen)
        for _ in range(length):
            h = gens[rng.randrange(len(gens))]
            g = [h[x] for x in g]
        cl = cycles(g)
        for p in sorted(set(cl), reverse=True):
            if not is_prime(p) or p > n - 3 or cl.count(p) != 1:
                continue
            rest = [c for c in cl if c != p]
            if any(c % p == 0 for c in rest):
                continue
            e = 1
            for c in rest:
                e = e * c // math.gcd(e, c)
            q = power(g, e)
            cq = [c for c in cycles(q) if c > 1]
            if cq == [p]:
                return p, length
    return None


def jordan_certificate(gens, n):
    if n < 5 or not own_primitive(gens, n):
        return None
    return prime_cycle_witness(gens, n)


def cert_controls():
    """Both directions. Positive: Alt(16) from a 15-cycle and a 3-cycle (certified); Sym(9)
    from a 9-cycle and a transposition (certified). Negative: AGL(3,2) on 8 points, primitive,
    no p-cycle with p <= 5 (not certified); Sym(3) wr Sym(2) on 6 points, contains a 3-cycle but
    imprimitive (not certified); the cyclic group of order 7 on 7 points (prime degree,
    primitive, its 7-cycles exceed n - 3; not certified)."""
    c15 = [(i + 1) % 15 for i in range(15)] + [15]
    t3 = list(range(16)); t3[13], t3[14], t3[15] = 14, 15, 13
    c9 = [(i + 1) % 9 for i in range(9)]
    tr9 = list(range(9)); tr9[0], tr9[1] = 1, 0
    # AGL(3,2): translations x -> x ^ e and linear maps from GL(3,2) generators
    def lin(rows):
        return [sum(((bin(rows[i] & x).count("1") & 1) << i) for i in range(3)) for x in range(8)]
    agl = [[x ^ 1 for x in range(8)], lin([2, 4, 1]), lin([1 | 2, 2, 4])]
    w1 = [1, 2, 0, 3, 4, 5]
    w2 = [3, 4, 5, 0, 1, 2]
    c7 = [(i + 1) % 7 for i in range(7)]
    out = {"alt16": jordan_certificate([c15, t3], 16) is not None,
           "sym9": jordan_certificate([c9, tr9], 9) is not None,
           "agl32_not": jordan_certificate(agl, 8) is None,
           "agl32_primitive": own_primitive(agl, 8),
           "wreath_not": jordan_certificate([w1, w2], 6) is None,
           "wreath_imprimitive": not own_primitive([w1, w2], 6),
           "c7_not": jordan_certificate([c7], 7) is None}
    out["green"] = all(out.values())
    return out


def main():
    prim = json.load(open(sys.argv[1]))
    cap = int(sys.argv[3])
    res = {"cases": [], "mismatches": [], "cpu_cap_seconds": cap, "halted": False}

    def dump():
        json.dump(res, open(sys.argv[2], "w"), indent=1)

    def on_cap(signum, frame):
        res["halted"] = True
        res["green"] = False
        dump()
        print("K3 halted at the CPU cap", flush=True)
        sys.exit(3)
    signal.signal(signal.SIGXCPU, on_cap)
    resource.setrlimit(resource.RLIMIT_CPU, (cap, cap + 30))
    res["cert_controls"] = cert_controls()
    print("certificate controls", res["cert_controls"], flush=True)
    for rec in prim["cases"]:
        if rec["degree"] > 1024:
            continue
        L = rec["L0"] * rec["m"]
        gens, n, k, cur0 = generators(rec["rule"], L, rec["O"])
        G = PermutationGroup([Permutation(g) for g in gens])
        inv0 = [0] * n
        for x, y in enumerate(gens[0]):
            inv0[y] = x
        cert = jordan_certificate(gens + [inv0], n)
        fact = math.factorial(n)
        if cert is not None:
            order, primitive, alt = None, True, True
            if rec["order"] is not None:
                # a quoted order the replay does not reproduce: K3 not green for it
                res["mismatches"].append((rec["rule"], L, rec["O"], "order-not-replayed"))
        else:
            order = G.order()
            primitive = G.is_primitive()
            alt = order in (fact, fact // 2)
        row = {"rule": rec["rule"], "L0": rec["L0"], "m": rec["m"], "O": rec["O"],
               "order": None if order is None else str(order), "primitive": primitive,
               "alt": alt, "alt_method": "jordan-certificate" if order is None else "order",
               "certificate": None if cert is None else {"p": cert[0], "word_length": cert[1]},
               "delta": {}}
        if rec["order"] is not None and order is not None and rec["order"] != str(order):
            res["mismatches"].append((row["rule"], L, rec["O"], "order"))
        if rec["alt_identified"] != alt:
            res["mismatches"].append((row["rule"], L, rec["O"], "alt"))
        if rec["primitive"] is not None and rec["primitive"] != primitive:
            res["mismatches"].append((row["rule"], L, rec["O"], "primitive"))
        inv = [0] * n
        for x, y in enumerate(gens[0]):
            inv[y] = x
        els = None
        for key, q in rec["delta"].items():
            cg, pc = key.split("/", 1)
            ys = [coarse(x, k, cur0, L, cg, rec["L0"], rec["m"]) for x in range(n)]
            ws = [weight(x, k, pc) for x in range(n)]
            fw = {}
            for x in range(n):
                fw[ys[x]] = fw.get(ys[x], 0) + ws[x]
            if q["method"] == "alt-formula":
                v = alt_formula(ys, ws, fw)
            elif q["method"] == "enumeration":
                v = None
                for g in G.generate():
                    d = disp(g.array_form, ys, ws, fw)
                    if d is not None and (v is None or d < v):
                        v = d
            else:
                if els is None:
                    els = bfs(gens + [inv], n, rec["bfs_depth_complete"] + 1,
                              rec["bfs_elements"] + 1)
                v = None
                for _, p in els:
                    d = disp(p, ys, ws, fw)
                    if d is not None and (v is None or d < v):
                        v = d
            row["delta"][key] = None if v is None else str(v)
            if row["delta"][key] != q["value"]:
                res["mismatches"].append((row["rule"], L, rec["O"], key))
        res["cases"].append(row)
        dump()
        print(row["rule"], L, rec["O"], "done", row["alt_method"], flush=True)
    res["green"] = not res["mismatches"] and res["cert_controls"]["green"]
    dump()
    print("K3 green", res["green"], res["mismatches"][:10])


if __name__ == "__main__":
    main()
