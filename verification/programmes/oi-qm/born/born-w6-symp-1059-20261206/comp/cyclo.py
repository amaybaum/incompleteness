"""Exact arithmetic in Q(zeta_q), q an odd prime.

An element is a tuple of q Fractions (coefficients of 1, z, ..., z^(q-1)),
normalised so that the last coefficient is 0 (using 1+z+...+z^(q-1)=0).
"""
from fractions import Fraction as Fr

class Cyc:
    def __init__(self, q):
        self.q = q
        self.zero = tuple([Fr(0)] * q)
        self.one = self.norm([Fr(1)] + [Fr(0)] * (q - 1))
    def norm(self, v):
        last = v[-1]
        return tuple(Fr(a) - last for a in v)
    def z(self, k):
        v = [Fr(0)] * self.q; v[k % self.q] = Fr(1); return self.norm(v)
    def const(self, r):
        v = [Fr(0)] * self.q; v[0] = Fr(r); return self.norm(v)
    def add(self, a, b): return tuple(x + y for x, y in zip(a, b))
    def sub(self, a, b): return tuple(x - y for x, y in zip(a, b))
    def neg(self, a): return tuple(-x for x in a)
    def scal(self, r, a): return tuple(Fr(r) * x for x in a)
    def mul(self, a, b):
        q = self.q; out = [Fr(0)] * q
        for i, x in enumerate(a):
            if x == 0: continue
            for j, y in enumerate(b):
                if y == 0: continue
                out[(i + j) % q] += x * y
        return self.norm(out)
    def conj(self, a):  # complex conjugation z -> z^{-1}
        q = self.q; out = [Fr(0)] * q
        for i, x in enumerate(a): out[(-i) % q] += x
        return self.norm(out)
    def iszero(self, a): return all(x == 0 for x in a)
    def inv(self, a):
        # solve a*b = 1 via the multiplication matrix on the basis 1..z^(q-2)
        q = self.q; n = q - 1
        cols = []
        for j in range(n):
            c = self.mul(a, self.z(j)); cols.append(c[:n])
        A = [[cols[j][i] for j in range(n)] + [self.one[i]] for i in range(n)]
        for c in range(n):
            p = next(r for r in range(c, n) if A[r][c] != 0)
            A[c], A[p] = A[p], A[c]
            iv = 1 / A[c][c]; A[c] = [x * iv for x in A[c]]
            for r in range(n):
                if r != c and A[r][c] != 0:
                    f = A[r][c]; A[r] = [x - f * y for x, y in zip(A[r], A[c])]
        return self.norm([A[i][n] for i in range(n)] + [Fr(0)])
    def isrational(self, a): return all(x == 0 for x in a[1:])
    def show(self, a):
        terms = [f"{x}*z^{i}" for i, x in enumerate(a) if x != 0]
        return " + ".join(terms) if terms else "0"

# dense matrices over Cyc as lists of lists
def mzeros(F, m, n): return [[F.zero] * n for _ in range(m)]
def meye(F, m): 
    A = mzeros(F, m, m)
    for i in range(m): A[i][i] = F.one
    return A
def mmul(F, A, B):
    m, k, n = len(A), len(B), len(B[0])
    C = mzeros(F, m, n)
    for i in range(m):
        Ai = A[i]
        for l in range(k):
            a = Ai[l]
            if F.iszero(a): continue
            Bl = B[l]
            Ci = C[i]
            for j in range(n):
                b = Bl[j]
                if F.iszero(b): continue
                Ci[j] = F.add(Ci[j], F.mul(a, b))
    return C
def madd(F, A, B): return [[F.add(x, y) for x, y in zip(r, s)] for r, s in zip(A, B)]
def msub(F, A, B): return [[F.sub(x, y) for x, y in zip(r, s)] for r, s in zip(A, B)]
def mscal(F, c, A): return [[F.mul(c, x) for x in r] for r in A]
def mdag(F, A): return [[F.conj(A[j][i]) for j in range(len(A))] for i in range(len(A[0]))]
def miszero(F, A): return all(F.iszero(x) for r in A for x in r)
def meq(F, A, B): return miszero(F, msub(F, A, B))
def mtrace(F, A):
    t = F.zero
    for i in range(len(A)): t = F.add(t, A[i][i])
    return t
def mvec(F, A, v):
    return [ (lambda i: _dot(F, A[i], v))(i) for i in range(len(A))]
def _dot(F, r, v):
    s = F.zero
    for a, b in zip(r, v):
        if F.iszero(a) or F.iszero(b): continue
        s = F.add(s, F.mul(a, b))
    return s
def rank(F, rows):
    """rank over Q(zeta) of a list of vectors"""
    R = [list(r) for r in rows if not all(F.iszero(x) for x in r)]
    if not R: return 0
    n = len(R[0]); r = 0
    for c in range(n):
        p = next((i for i in range(r, len(R)) if not F.iszero(R[i][c])), None)
        if p is None: continue
        R[r], R[p] = R[p], R[r]
        iv = F.inv(R[r][c]); R[r] = [F.mul(iv, x) for x in R[r]]
        for i in range(len(R)):
            if i != r and not F.iszero(R[i][c]):
                f = R[i][c]; R[i] = [F.sub(x, F.mul(f, y)) for x, y in zip(R[i], R[r])]
        r += 1
        if r == len(R): break
    return r
