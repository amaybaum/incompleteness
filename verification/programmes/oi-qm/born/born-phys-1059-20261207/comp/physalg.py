# BORN-PHYS (#1059): exact arithmetic shared by cp6.py and controls.py.
#
# GF(q) linear algebra on lists of Python integers; the graph dynamics (p, c) -> (c, A c - p) on
# V = (Z/q)^{2n}, p first; the slice C_t = (0 | I) M^t; pinned modules and one round of the
# refinement as in BORN-HM; Q(zeta_q) with Fraction coefficients; dense matrices over it.
import itertools
from fractions import Fraction as Fr


# ---------- GF(q) ----------

def rref(rows, q, ncol):
    R = [[v % q for v in r] for r in rows]
    piv, r = [], 0
    for c in range(ncol):
        p = next((i for i in range(r, len(R)) if R[i][c]), None)
        if p is None:
            continue
        R[r], R[p] = R[p], R[r]
        iv = pow(R[r][c], q - 2, q)
        R[r] = [v * iv % q for v in R[r]]
        for i in range(len(R)):
            if i != r and R[i][c]:
                f = R[i][c]
                R[i] = [(a - f * b) % q for a, b in zip(R[i], R[r])]
        piv.append(c)
        r += 1
    return R[:r], piv


def rank(rows, q, ncol):
    return len(rref(rows, q, ncol)[1]) if rows else 0


def nullspace(rows, q, ncol):
    """Basis of {v : r . v = 0 for every row r}."""
    if not rows:
        return [[int(i == j) for j in range(ncol)] for i in range(ncol)]
    R, piv = rref(rows, q, ncol)
    out = []
    for f in [c for c in range(ncol) if c not in piv]:
        v = [0] * ncol
        v[f] = 1
        for k, p in enumerate(piv):
            v[p] = (-R[k][f]) % q
        out.append(v)
    return out


def inter(spans, q, ncol):
    eqs = []
    for B in spans:
        eqs += nullspace(B, q, ncol) if B else [[int(i == j) for j in range(ncol)] for i in range(ncol)]
    return nullspace(eqs, q, ncol)


def ssum(spans, q, ncol):
    rows = [r for B in spans for r in B]
    return rref(rows, q, ncol)[0] if rows else []


def apply(Mx, v, q):
    return [sum(a * b for a, b in zip(row, v)) % q for row in Mx]


def image(B, Mx, q, nout):
    """Spanning rows of Mx(span B)."""
    rows = [apply(Mx, b, q) for b in B]
    return rref(rows, q, nout)[0] if rows else []


def matmul(X, Y, q):
    return [[sum(X[i][k] * Y[k][j] for k in range(len(Y))) % q for j in range(len(Y[0]))]
            for i in range(len(X))]


def eye(m):
    return [[int(i == j) for j in range(m)] for i in range(m)]


def transpose(X):
    return [list(r) for r in zip(*X)]


# ---------- graphs and dynamics ----------

def adj(n, edges):
    A = [[0] * n for _ in range(n)]
    for a, b in edges:
        A[a][b] = A[b][a] = 1
    return A


def cycle(L):
    return adj(L, [(k, (k + 1) % L) for k in range(L)])


def kbip(m, k):
    return adj(m + k, [(a, m + b) for a in range(m) for b in range(k)])


def star(m):
    return kbip(1, m)


def cube():
    return adj(8, [(a, a ^ b) for a in range(8) for b in (1, 2, 4) if a < a ^ b])


def ring2():
    """The ring with L = 2 sites as BORN-W6-SYMP builds it: A = [[0, 2], [2, 0]]."""
    return [[0, 2], [2, 0]]


GRAPHS = {'C4': cycle(4), 'C5': cycle(5), 'C6': cycle(6), 'K1,3': star(3), 'K3,3': kbip(3, 3),
          'cube': cube()}


class Dyn:
    def __init__(self, A, q):
        self.A, self.q, self.n = A, q, len(A)
        n = self.n
        M = [[0] * (2 * n) for _ in range(2 * n)]
        for i in range(n):
            M[i][n + i] = 1
            M[n + i][i] = (-1) % q
            for j in range(n):
                M[n + i][n + j] = A[i][j] % q
        self.M = M
        X, P = M, 1
        while X != eye(2 * n):
            X = matmul(X, M, q)
            P += 1
        self.P = P
        self.Mt = [eye(2 * n)]
        for _ in range(P):
            self.Mt.append(matmul(self.Mt[-1], M, q))
        self.C = [[self.Mt[t][n + k] for k in range(n)] for t in range(P + 1)]

    def Ct(self, t):
        return self.C[t % self.P]

    def D(self, i):
        n = self.n
        a = [0] * (2 * n)
        b = [0] * (2 * n)
        a[i] = 1
        b[n + i] = 1
        return [a, b]

    def img(self, t, i):
        return image(self.D(i), self.Ct(t), self.q, self.n)

    def pinned(self, T, i):
        """N_i^T = {d : C_s d in Im_i^(s) for s in T}."""
        q, n = self.q, self.n
        eqs = []
        for s in T:
            for e in nullspace(self.img(s, i), q, n):
                eqs.append([sum(e[k] * self.Ct(s)[k][j] for k in range(n)) % q for j in range(2 * n)])
        return nullspace(eqs, q, 2 * n)

    def refine(self, Ks):
        q, n = self.q, self.n
        return [inter([Ks[i]] + [ssum([self.D(i), Ks[j]], q, 2 * n) for j in range(n) if j != i],
                      q, 2 * n) for i in range(n)]

    def common(self, Ks, t):
        return inter([image(K, self.Ct(t), self.q, self.n) for K in Ks], self.q, self.n)


# ---------- Q(zeta_q) ----------

class Cyc:
    """Elements of Q(zeta_q) as q Fractions (coefficients of 1, z, ..., z^(q-1)), normalized so
    that the last coefficient is 0."""

    def __init__(self, q):
        self.q = q
        self.zero = tuple([Fr(0)] * q)
        self.one = self.norm([Fr(1)] + [Fr(0)] * (q - 1))

    def norm(self, v):
        last = v[-1]
        return tuple(Fr(a) - last for a in v)

    def z(self, k):
        v = [Fr(0)] * self.q
        v[k % self.q] = Fr(1)
        return self.norm(v)

    def const(self, r):
        v = [Fr(0)] * self.q
        v[0] = Fr(r)
        return self.norm(v)

    def add(self, a, b):
        return tuple(x + y for x, y in zip(a, b))

    def sub(self, a, b):
        return tuple(x - y for x, y in zip(a, b))

    def scal(self, r, a):
        return tuple(Fr(r) * x for x in a)

    def mul(self, a, b):
        q = self.q
        out = [Fr(0)] * q
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    if y:
                        out[(i + j) % q] += x * y
        return self.norm(out)

    def conj(self, a):
        q = self.q
        out = [Fr(0)] * q
        for i, x in enumerate(a):
            out[(-i) % q] += x
        return self.norm(out)

    def isrational(self, a):
        return all(x == 0 for x in a[1:])


# ---------- dense matrices over Q(zeta_q) ----------

class Mat:
    def __init__(self, F):
        self.F = F

    def zeros(self, m, n):
        return [[self.F.zero] * n for _ in range(m)]

    def ident(self, m):
        A = self.zeros(m, m)
        for i in range(m):
            A[i][i] = self.F.one
        return A

    def mul(self, A, B):
        F = self.F
        m, k, n = len(A), len(B), len(B[0])
        out = self.zeros(m, n)
        for i in range(m):
            for l in range(k):
                a = A[i][l]
                if a == F.zero:
                    continue
                row = B[l]
                for j in range(n):
                    if row[j] != F.zero:
                        out[i][j] = F.add(out[i][j], F.mul(a, row[j]))
        return out

    def add(self, A, B):
        return [[self.F.add(x, y) for x, y in zip(r, s)] for r, s in zip(A, B)]

    def sub(self, A, B):
        return [[self.F.sub(x, y) for x, y in zip(r, s)] for r, s in zip(A, B)]

    def scal(self, c, A):
        return [[self.F.mul(c, x) for x in r] for r in A]

    def dag(self, A):
        return [[self.F.conj(A[i][j]) for i in range(len(A))] for j in range(len(A[0]))]

    def iszero(self, A):
        return all(x == self.F.zero for r in A for x in r)

    def eq(self, A, B):
        return A == B

    def diagproj(self, m, idx):
        A = self.zeros(m, m)
        for i in idx:
            A[i][i] = self.F.one
        return A


def labels(n, q):
    return list(itertools.product(range(q), repeat=n))
