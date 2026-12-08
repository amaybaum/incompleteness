"""CTRL-COH-2 (#865), plan §3: permutation-group computations for the named rules and controls.
Primary implementation. Permutations are numpy int64 arrays p with p[x] = image of x.
Exact: integer arithmetic and fractions.Fraction only."""
import time
from fractions import Fraction as Fr

import numpy as np


def compose(a, b):
    """apply a, then b"""
    return b[a]


def inverse(p):
    q = np.empty_like(p)
    q[p] = np.arange(len(p), dtype=p.dtype)
    return q


def cycle_lengths(p):
    n = len(p)
    seen = np.zeros(n, dtype=bool)
    out = []
    for s in range(n):
        if seen[s]:
            continue
        L = 0
        x = s
        while not seen[x]:
            seen[x] = True
            x = int(p[x])
            L += 1
        out.append(L)
    return out


def is_prime(k):
    if k < 2:
        return False
    i = 2
    while i * i <= k:
        if k % i == 0:
            return False
        i += 1
    return True


def jordan_cycle(p):
    """If some power of p is a cycle of prime length l with l <= n - 3 (Jordan), return l, else 0.
    Used: p has a cycle of prime length l, and no other cycle length divisible by l; then
    p^m, m = lcm of the other lengths, is an l-cycle."""
    n = len(p)
    lens = cycle_lengths(p)
    nontriv = [L for L in lens if L > 1]
    for i, L in enumerate(nontriv):
        if is_prime(L) and L <= n - 3:
            others = nontriv[:i] + nontriv[i + 1:]
            if all(o % L != 0 for o in others):
                return L
    return 0


def atkinson_minimal_block(gens, b, n, deadline):
    """Finest block system in which 0 and b share a block (Atkinson). Returns number of blocks
    of that system, or None on timeout."""
    parent = list(range(n))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    gl = [g.tolist() for g in gens]
    queue = [(0, b)]
    parent[find(b)] = find(0)
    nblocks = n - 1
    it = 0
    while queue:
        x, y = queue.pop()
        for g in gl:
            u, v = find(g[x]), find(g[y])
            if u != v:
                parent[v] = u
                nblocks -= 1
                queue.append((g[x], g[y]))
        it += 1
        if (it & 4095) == 0 and time.time() > deadline:
            return None
        if nblocks == 1:
            return 1
    return nblocks


def primitivity(gens, n, timeout):
    """True / False (primitive or not), or None (timeout). Assumes the group is transitive
    (checked separately). Returns also a witness b of a nontrivial block when imprimitive."""
    deadline = time.time() + timeout
    for b in range(1, n):
        r = atkinson_minimal_block(gens, b, n, deadline)
        if r is None:
            return None, None
        if r > 1:
            return False, b
    return True, None


def transitive(gens, n):
    seen = np.zeros(n, dtype=bool)
    seen[0] = True
    frontier = np.array([0])
    while len(frontier):
        nxt = np.concatenate([g[frontier] for g in gens])
        nxt = np.unique(nxt[~seen[nxt]])
        seen[nxt] = True
        frontier = nxt
    return bool(seen.all())


class SchreierSims:
    """Deterministic Schreier-Sims (deepest level first, restart at the level of each new strong
    generator). order() is the exact order, or None if the deadline passed."""

    def __init__(self, gens, n, timeout):
        self.n = n
        self.id = np.arange(n, dtype=np.int64)
        deadline = time.time() + timeout
        self.B = []
        self.S = []
        for g in gens:
            if (g == self.id).all():
                continue
            self.S.append(g)
            if all(g[b] == b for b in self.B):
                self.B.append(int(np.nonzero(g != self.id)[0][0]))
        self.T = {}
        self.ok = True
        i = len(self.B) - 1
        while i >= 0:
            if time.time() > deadline:
                self.ok = False
                return
            Si = [s for s in self.S if all(s[b] == b for b in self.B[:i])]
            bp = self.B[i]
            T = {bp: self.id}
            frontier = [bp]
            while frontier:
                nf = []
                for pt in frontier:
                    for s in Si:
                        q = int(s[pt])
                        if q not in T:
                            T[q] = compose(T[pt], s)
                            nf.append(q)
                frontier = nf
            self.T[i] = T
            restart = None
            for pt, t in T.items():
                for s in Si:
                    sch = compose(compose(t, s), inverse(T[int(s[pt])]))
                    h, j = self._sift(sch, i + 1)
                    if not (h == self.id).all():
                        if j == len(self.B):
                            self.B.append(int(np.nonzero(h != self.id)[0][0]))
                        self.S.append(h)
                        restart = j
                        break
                    if time.time() > deadline:
                        self.ok = False
                        return
                if restart is not None:
                    break
            if restart is not None:
                i = restart
            else:
                i -= 1

    def _sift(self, g, start):
        for j in range(start, len(self.B)):
            img = int(g[self.B[j]])
            T = self.T.get(j)
            if T is None or img not in T:
                return g, j
            g = compose(g, inverse(T[img]))
        return g, len(self.B)

    def order(self):
        if not self.ok:
            return None
        o = 1
        for i in range(len(self.B)):
            o *= len(self.T[i])
        return o


def bfs_elements(gens, n, maxlen, cap, deadline):
    """Distinct group elements reached by words of length <= maxlen over gens (left to right),
    deduplicated; stops at cap elements or the deadline. Returns (list of (len, perm), depth
    fully explored)."""
    ident = np.arange(n, dtype=np.int64)
    seen = {ident.tobytes(): 0}
    out = []
    frontier = [ident]
    depth = 0
    for L in range(1, maxlen + 1):
        nf = []
        for w in frontier:
            for g in gens:
                p = g[w]          # w then g
                k = p.tobytes()
                if k in seen:
                    continue
                seen[k] = L
                nf.append(p)
                out.append((L, p))
                if len(seen) >= cap or time.time() > deadline:
                    return out, depth
        frontier = nf
        depth = L
        if not nf:
            break
    return out, depth


def displacement(p, ylab, W, fW):
    """d0(p, id) = max_y (weight of F_y sent out of F_y) / W(F_y); None if coarse identity."""
    out = ylab[p] != ylab
    if not out.any():
        return None
    nY = len(fW)
    lw = np.bincount(ylab[out], weights=W[out].astype(np.float64), minlength=nY)
    lw = np.rint(lw).astype(np.int64)
    return max(Fr(int(lw[y]), int(fW[y])) for y in range(nY))


def alt_delta(ylab, W, fW):
    """delta of a group containing Alt(X): min over ordered fibre pairs (y, y'), |F_y'| >= 2, of
    max(w_min(F_y)/W(F_y), w_min(F_y')/W(F_y'))."""
    nY = len(fW)
    best = None
    for y in range(nY):
        wy = W[ylab == y]
        for y2 in range(nY):
            if y2 == y:
                continue
            w2 = W[ylab == y2]
            if len(w2) < 2 or len(wy) < 1:
                continue
            v = max(Fr(int(wy.min()), int(fW[y])), Fr(int(w2.min()), int(fW[y2])))
            best = v if best is None or v < best else best
    return best


def _insert(basis, v):
    """Insert v (int bit vector) into an F_2 echelon basis dict {pivot: vector}; True if new."""
    while v:
        h = v.bit_length() - 1
        if h in basis:
            v ^= basis[h]
        else:
            basis[h] = v
            return True
    return False


def primitivity_translations(gens, nbits, timeout):
    """Primitivity of a group that contains every translation of F_2^nbits (sub-lemma of T-C:
    its blocks containing 0 are subgroups U with g(x+U) = g(x)+U). For each b != 0 the smallest
    such U containing b is the closure of span{b} under u -> {g(x+u) - g(x)}; the group is
    primitive iff every closure is the whole space. Returns (bool, witness b) or (None, None)."""
    deadline = time.time() + timeout
    n = 1 << nbits
    xs = np.arange(n, dtype=np.int64)
    for b in range(1, n):
        basis = {}
        _insert(basis, b)
        todo = [b]
        while todo and len(basis) < nbits:
            u = todo.pop()
            for g in gens:
                vals = np.unique(g[xs ^ u] ^ g)
                for v in vals.tolist():
                    w = v
                    if _insert(basis, w):
                        todo.append(w)
                    if len(basis) == nbits:
                        break
                if len(basis) == nbits:
                    break
        if len(basis) < nbits:
            return False, b
        if time.time() > deadline:
            return None, None
    return True, None
