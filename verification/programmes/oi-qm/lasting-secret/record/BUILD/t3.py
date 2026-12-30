# above the no-influence limit in the world, all hidden starts; then un-deciding everything, repeated
from w import *
import collections
n = 6                                 # A: a0=0 a1=1 ; B: b0=2 b1=3 ; note of B: 4 ; memory of A or blank: 5
def H(a): return ('H', a)
def C(a, b): return ('C', a, b)
def par_S(a, b, k): return [("S", a), ("S", b)] * k          # quarter phases on both cells
make = [H(0), C(0, 2), H(1), C(1, 3)]
def run(s, L, log):
    for a in L: s = do(s, a, n); log.append(a)
    return s
def sideA(s, sa, log):
    if sa: s = run(s, [H(1)], log)
    if s[1] >> 1 & 1: s = run(s, [H(0)], log)
    return s, s[1] & 1, (s[1] >> 1 & 1, s[1] & 1)
def sideB(s, sb, log):
    if not sb:
        if s[1] >> 3 & 1: s = run(s, [H(2)], log)
        return s, s[1] >> 2 & 1, (s[1] >> 3 & 1, s[1] >> 2 & 1)
    s = run(s, par_S(2, 3, 1) + [H(2), H(3), C(2, 4), C(3, 4), H(2), H(3)] + par_S(2, 3, 3), log)
    b0 = s[1] >> 4 & 1
    if not b0: s = run(s, [H(3)], log)
    p = (s[1] >> 2 ^ s[1] >> 3) & 1; return s, p ^ b0 ^ 1, (b0, p)
def back(s, log):
    for a in reversed(log):
        for b in inv(a): s = do(s, b, n)
    return s
start = [(blank(n), 0, y) for y in range(2 ** n)]
def table(order, rounds=1):
    E = {}; mA = collections.defaultdict(list); mB = collections.defaultdict(list); lost = 0
    for sa in (0, 1):
        for sb in (0, 1):
            t = 0; dA = collections.Counter(); dB = collections.Counter()
            for s0 in start:
                s = s0
                for r in range(rounds):
                    log = []; s = run(s, make, log)
                    if order: s, B, nb = sideB(s, sb, log); s, A, na = sideA(s, sa, log)
                    else: s, A, na = sideA(s, sa, log); s, B, nb = sideB(s, sb, log)
                    if r < rounds - 1: s = back(s, log); lost += s != s0
                t += (-1) ** (A ^ B); dA[na] += 1; dB[nb] += 1
            E[sa, sb] = t / len(start); mA[sa].append(dA); mB[sb].append(dB)
    v = list(E.values()); return E, 'S', max(abs(sum(v) - 2 * u) for u in v), 'blind', all(d[0] == d[1] for m in (mA, mB) for d in m.values()), 'start not restored', lost
print('A first ', table(0)); print('B first ', table(1)); print('200 rounds, each un-decided and undone', table(0, 200), flush=True)
# game of nine questions, no decisions by results: rows and columns of Paulis on two cells
I = (0, 0, 0)
def P(a, b):                          # letters on cells 0,1
    d = {'I': (0, 0, 0), 'X': (0, 1, 0), 'Z': (0, 0, 1), 'Y': (1, 1, 1)}; u, v = d[a], d[b]; return ((u[0] + v[0]) % 4, u[1] | v[1] << 1, u[2] | v[2] << 1)
sq = [['XI', 'IX', 'XX'], ['IZ', 'ZI', 'ZZ'], ['XZ', 'ZX', 'YY']]
def circuit(ops):
    st = [((), tuple(P(*o) for o in ops))]; seen = set()
    while st:
        nx = []
        for c, q in st:
            if all(r[1] == 0 for r in q): return c, q
            for a in acts((0, 1)):
                u = tuple(rows(q, a))
                if u not in seen: seen.add(u); nx.append((c + (a,), u))
        st = nx
sh = lambda c, off: [(a[0],) + tuple(i + off for i in a[1:]) for a in c]
win = 0; tot = 0; odd = 0
def tr(p): return (p[0] + 2 * par(p[1] & p[2])) % 4, p[1], p[2]
for r in range(3):
    for c in range(3):
        ca, qa = circuit(sq[r]); cb, qb = circuit([sq[i][c] for i in range(3)])
        for s in start:
            s = run(s, make + list(ca) + sh(cb, 2), []); x = s[1]
            A = [(q[0] // 2) ^ par(q[2] & x) for q in qa]; B = [(q[0] // 2) ^ par(q[2] & x >> 2) for q in qb]
            # the pairs give equal answers for X, Z and opposite for Y: flip B for one Y
            yy = lambda o: o.count('Y') & 1
            tot += 1; win += A[c] == B[r] ^ yy(sq[r][c]); odd += (sum(A) & 1) != 0 or (sum(B) & 1) != (c == 2)
print('nine questions: agreeing', win, 'of', tot, '; parity rule broken', odd, flush=True)
