# Definitional checks only (D3 witnesses, D5 for S1, D7 for S1/S2/S3 at background 0). No Q-B, K5,
# prediction or Q-C quantity is computed.
import itertools
def cen(r, q): r %= q; return r - q if r >= q // 2 else r
def S1(nb, q): return max(v % q for v in nb)
def S2(nb, q): return max(v % q for v in nb) + min(v % q for v in nb)
def S3(nb, q): return sum(1 for v in nb if v % q >= q // 2)
def S4(nb, q): return sum(nb[j] * nb[k] for j in range(6) for k in range(j + 1, 6))
for n in (2, 3, 4, 16):
    q = 1 << n
    f = lambda F, u, a, b: (F([a, b, 0, 0, 0, 0], q) - u) % q
    w1 = f(S1,0,0,0) == f(S1,1,1,0) and f(S1,0,0,2) != f(S1,1,1,2)
    w2 = f(S2,0,0,0) == f(S2,1,1,0) and f(S2,0,0,2) != f(S2,1,1,2)
    w4 = f(S4,0,0,0) == f(S4,0,1,0) and f(S4,0,0,1) != f(S4,0,1,1)
    d5 = all((S1([1 << m, 1, 0, 0, 0, 0], q) - S1([0, 1, 0, 0, 0, 0], q)) % (1 << m) != 0 for m in range(1, n))
    print("n=%d D3 witnesses S1 %s S2 %s S4 %s; D5 S1 all levels %s" % (n, w1, w2, w4, d5))
for n in (4, 5):
    q = 1 << n; A = q // 8
    worst = {}
    for name, F, K in (("S1", S1, 1), ("S2", S2, 2), ("S3", S3, 6)):
        ok = True
        for y in itertools.product(range(-A, A + 1), repeat=6):
            m = max(abs(v) for v in y)
            if abs(cen(F(list(y), q) - F([0]*6, q), q)) > K * m: ok = False; break
        worst[name] = ok
    print("n=%d D7 at c=0, all neighbour deviations |y|<=q/8 (exhaustive): %s" % (n, worst))
