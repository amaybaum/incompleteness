"""A1: which one-to-one contacts of two bodies respect likeness beside each other?
Contents = points whose chances span V.  K respects V(x)V exactly if it commutes with the orthogonal projection onto V(x)V, i.e. is a symmetry of the table G(x)G.
The number of such K is counted exactly (orbits of stabilisers, each step decided by complete backtracking) and compared with turns x turns x exchange."""
from fractions import Fraction as F
from itertools import product, permutations
import sys
def proj(pts):
    n = len(pts); B = [[F(1)]*n] + [[F(p[j]) for p in pts] for j in range(len(pts[0]))]; O = []
    for v in B:
        for o in O:
            c = sum(a*b for a, b in zip(v, o))/sum(a*a for a in o); v = [a - c*b for a, b in zip(v, o)]
        if any(v): O.append(v)
    return [[sum(o[i]*o[j]/sum(a*a for a in o) for o in O) for j in range(n)] for i in range(n)], len(O)
def order(T):
    n = len(T); code = {}; M = [[code.setdefault(x, len(code)) for x in r] for r in T]
    sig = [tuple(sorted(r)) for r in M]
    def extend(img, used):
        k = len(img)
        if k == n: return True
        for t in range(n):
            if t not in used and sig[t] == sig[k] and M[t][t] == M[k][k] and all(M[t][img[i]] == M[k][i] for i in range(k)):
                img.append(t); used.add(t)
                if extend(img, used): return True
                img.pop(); used.discard(t)
        return False
    tot = 1
    for k in range(n):   # stabiliser of 0..k-1: orbit of k
        c = sum(1 for t in range(k, n) if sig[t] == sig[k] and M[t][t] == M[k][k] and all(M[t][i] == M[k][i] for i in range(k)) and extend(list(range(k)) + [t], set(range(k)) | {t}))
        tot *= c
    return tot
def kron(P): n = len(P); return [[P[i//n][j//n]*P[i % n][j % n] for j in range(n*n)] for i in range(n*n)]
e = lambda i, s: tuple(s if j == i else 0 for j in range(3))
W = {'square': [(1, 1), (1, -1), (-1, 1), (-1, -1)], 'hexagon': [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)], 'octahedron': [e(i, s) for i in range(3) for s in (1, -1)],
     'cube': list(product((1, -1), repeat=3)), 'square and its centre': [(1, 1), (1, -1), (-1, 1), (-1, -1), (0, 0)],
     'simplex, 3 contents': [(1, 0), (0, 1), (0, 0)], 'two segments with centres (simplex + mixtures)': [(0, 0), (1, 0), (2, 0)], 'classical bit + square': [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (0, 0, 1)]}
ok = True
for k, p in W.items():
    P, d = proj(p); one = order(P); two = order(kron(P)); loc = 2*one*one
    print(f"{k}: {len(p)} contents, dim V = {d}; turns {one}; contacts respecting likeness {two}; turns and exchange alone give {loc}", "-> NO real contact" if two == loc else "-> real contacts exist")
    if k in ('square', 'hexagon', 'octahedron', 'cube'): ok &= two == loc
    if k in ('simplex, 3 contents', 'classical bit + square'): ok &= two > loc
print("CHECK", "ok" if ok else "FAILED"); sys.exit(not ok)
