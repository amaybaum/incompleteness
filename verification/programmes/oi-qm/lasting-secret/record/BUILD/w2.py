# World: psi = canonical list of rows (p,x,z) meaning i^p X^x Z^z; x shown digits; y reserve modulo V
import itertools, random
def par(a): return bin(a).count('1') & 1
def mul(a, b): return ((a[0] + b[0] + 2 * par(a[2] & b[1])) % 4, a[1] ^ b[1], a[2] ^ b[2])
def canon(rows, n):
    R = list(rows); r = 0
    for part in (1, 2):
        for i in range(n):
            b = 1 << i
            k = next((j for j in range(r, len(R)) if R[j][part] & b and (part == 1 or R[j][1] == 0)), None)
            if k is None: continue
            R[r], R[k] = R[k], R[r]
            for j in range(len(R)):
                if j != r and R[j][part] & b: R[j] = mul(R[j], R[r])
            r += 1
    return tuple(R)
def V(psi): return [q[1] for q in psi if q[1]]
def red(y, vs):                      # vs reduced, leading = lowest bit
    for v in vs:
        if y & (v & -v): y ^= v
    return y
def rows(psi, act):
    k = act[0]; out = []
    for p, x, z in psi:
        if k == 'H':
            b = 1 << act[1]; xa = x & b; za = z & b
            if xa and za: p = (p + 2) % 4
            x = x & ~b | za; z = z & ~b | xa
        elif k == 'S':
            b = 1 << act[1]
            if x & b: p = (p + 1) % 4; z ^= b
        else:
            c, t = act[1], act[2]
            if x >> c & 1: x ^= 1 << t
            if z >> t & 1: z ^= 1 << c
        out.append((p, x, z))
    return out
memo = {}
def info(psi, act, n):
    key = (psi, act)
    if key not in memo:
        if len(memo) > 200000: memo.clear()
        q = canon(rows(psi, act), n); v = V(psi); w = V(q); kind = 0; row = None
        if act[0] == 'H':
            b = 1 << act[1]; old = red(b, v) == 0; new = red(b, w) == 0
            if old and new:                       # neutral turn: digit gets the sign of the y answer added
                kind = 0; g = (0, 0, 0); u = b
                for h in psi:
                    if h[1] and u & (h[1] & -h[1]): g = mul(g, h); u ^= h[1]
                assert g[1] == b and g[2] & b; row = g
            elif new: kind = 1        # takes a digit
            else:
                kind = 2 if old else 3
                row = next(r for r in q if r[1] == 0 and r[2] & b)
        memo[key] = (q, v, w, kind, row)
    return memo[key]
def do(s, act, n):
    psi, x, y = s; q, v, w, kind, row = info(psi, act, n)
    if act[0] == 'C':
        c, t = act[1], act[2]
        x ^= (x >> c & 1) << t; y ^= (y >> c & 1) << t
        return q, x, red(y, w)
    if act[0] == 'S': return q, x, y
    b = 1 << act[1]
    if kind == 0: return q, x ^ (b if (row[0] == 3) ^ par(row[2] & x & ~b) else 0), red(y, w)
    if kind == 1:
        yc = red(y, w); x = x & ~b | (b if red(y ^ yc, v) else 0); return q, x, yc
    if kind >= 2:
        old = x & b; x = x & ~b
        if (row[0] // 2) ^ par(row[2] & x): x |= b
        if kind == 2: y = red(y ^ old, w)
        else: y = red(y, w)
        return q, x, y
    return q, x, red(y, w)
def blank(n): return tuple((0, 0, 1 << i) for i in range(n))
def acts(cells):
    cells = list(cells)
    return [('H', a) for a in cells] + [('S', a) for a in cells] + [('C', a, b) for a in cells for b in cells if a != b]
def inv(a): return [a] if a[0] != 'S' else [a] * 3
