# The law. Link picture of n cells: F mark (free/tied), N links (bit masks), s phase (free: 0..3; tied: constant 0/1), x shown digits.
class W:
    sign = True          # the term x*x = x in the phase; False = control "ordinary digits"
    def __init__(w, n):
        w.n = n; w.F = [0] * n; w.N = [0] * n; w.s = [0] * n; w.x = [0] * n
    def copy(w):
        v = W(w.n); v.F = w.F[:]; v.N = w.N[:]; v.s = w.s[:]; v.x = w.x[:]; v.sign = w.sign; return v
    def key(w): return (tuple(w.F), tuple(w.N), tuple(w.s))
    def bits(w, m):
        i = 0
        while m:
            if m & 1: yield i
            m >>= 1; i += 1
    def tog(w, i, j): w.N[i] ^= 1 << j; w.N[j] ^= 1 << i
    def phase(w, c, S, k):          # add k*(c + sum_S x mod 2) to the phase
        if c: k = -k
        L = list(w.bits(S))
        for i in L: w.s[i] = (w.s[i] + k) % 4
        if k & 1:
            for a in range(len(L)):
                for b in range(a): w.tog(L[a], L[b])
    def pair(w, c, S, j):           # add 2*(c + sum_S x)*x_j
        if c: w.s[j] = (w.s[j] + 2) % 4
        for i in w.bits(S):
            if i == j:
                if w.sign: w.s[j] = (w.s[j] + 2) % 4
            else: w.tog(i, j)
    def subst(w, v, c, S):          # free x_v is replaced by c + sum_S x  (S may contain v)
        nb = w.N[v]; k = w.s[v]
        for j in w.bits(nb): w.tog(v, j)
        w.s[v] = 0
        w.phase(c, S, k)
        for j in w.bits(nb):
            if w.F[j]: w.pair(c, S, j)
            else:
                w.s[j] ^= c
                for i in w.bits(S): w.tog(i, j)
    def pivot(w, d, v):             # tied d and linked free v exchange marks
        c = w.s[d]; S = (w.N[d] & ~(1 << v)) | (1 << d)
        for j in w.bits(w.N[d]): w.tog(d, j)
        w.F[d] = 1; w.s[d] = 0
        w.subst(v, c, S)
        w.F[v] = 0; w.s[v] = c
        for j in w.bits(S): w.tog(v, j)
    def canon(w):
        go = True
        while go:
            go = False
            for d in range(w.n):
                if not w.F[d] and w.N[d] >> d:
                    w.pivot(d, w.N[d].bit_length() - 1); go = True; break
    def form(w, a): return (w.s[a], w.N[a]) if not w.F[a] else (0, 1 << a)
    def tiedto(w, a):               # smallest tied cell linked to a
        for d in w.bits(w.N[a]):
            if not w.F[d]: return d
        return None
    # contacts
    def add(w, S, R):               # x_R += x_S, kick p_S -= p_R
        if w.F[R]:
            if not w.F[S] and w.N[S] >> R & 1: w.pivot(S, R)
        c, L = w.form(S)
        if w.F[R]: w.subst(R, c, L | 1 << R)
        else:
            w.s[R] ^= c
            for i in w.bits(L): w.tog(i, R)
        w.x[R] ^= w.x[S]; w.canon()
    def shift(w, a):                # p_a += x_a (phase cell)
        c, L = w.form(a); w.phase(c, L, 1); w.canon()
    def val(w, a):                  # constant + linked digits
        return (w.s[a] + sum(w.x[i] for i in w.bits(w.N[a]))) & 1
    def turn(w, a, t, m):           # returns new coin, memory of the turner
        if w.F[a]:
            d = w.tiedto(a)
            if d is not None: w.pivot(d, a)
        if not w.F[a]:              # tied -> free
            e = w.x[a] ^ w.val(a)
            w.F[a] = 1; w.s[a] = 2 * w.s[a]; w.x[a] = t; t = e
        elif w.s[a] % 2 == 0:       # free -> tied
            w.F[a] = 0; w.s[a] //= 2
            old = w.x[a]; w.x[a] = w.val(a) ^ m; m = old
        else:                       # odd phase: neighbours' links toggle
            k = w.s[a]; w.s[a] = 0; nb = w.N[a]
            for j in list(w.bits(nb)): w.tog(a, j)
            w.phase(0, nb | 1 << a, -k)
        w.canon(); return t, m
