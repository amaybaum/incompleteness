"""CTRL-COH-2 (#865) control K3: independent replay, importing nothing from cc2.py or groups.py.
For every case of degree <= 1024 in PRIMARY.json it rebuilds the generators from the rule
tables with plain Python, computes the group order and primitivity with SymPy's permutation
groups, decides the Alt flag from the order, and recomputes every delta value: exactly over
the group (Alt formula or enumeration via SymPy's generator), or, for word-search upper bounds,
by its own breadth-first search with the same semantics.
Usage: python3 replay.py PRIMARY.json OUT.json"""
import itertools
import json
import math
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


def main():
    prim = json.load(open(sys.argv[1]))
    res = {"cases": [], "mismatches": []}
    for rec in prim["cases"]:
        if rec["degree"] > 1024:
            continue
        L = rec["L0"] * rec["m"]
        gens, n, k, cur0 = generators(rec["rule"], L, rec["O"])
        G = PermutationGroup([Permutation(g) for g in gens])
        order = G.order()
        primitive = G.is_primitive()
        fact = math.factorial(n)
        alt = order in (fact, fact // 2)
        row = {"rule": rec["rule"], "L0": rec["L0"], "m": rec["m"], "O": rec["O"],
               "order": str(order), "primitive": primitive, "alt": alt, "delta": {}}
        if rec["order"] is not None and rec["order"] != str(order):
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
        print(row["rule"], L, rec["O"], "done", flush=True)
    res["green"] = not res["mismatches"]
    json.dump(res, open(sys.argv[2], "w"), indent=1)
    print("K3 green", res["green"], res["mismatches"][:10])


if __name__ == "__main__":
    main()
