"""Own check of two statements of V2 (exact laws, separate program).
A: outside E, observer O (n bits). tick: every bit replaced by a random one with probability d, then any bijection of E x O.
   x_t = observer just after the errors. Claim: I(E_T ; x_0..x_{T-1} | O_T) >= T d(2-d) J0 - n ln2, J0 = smallest knowledge about O before the errors.
B: n copies of a bit, majority repair with blanks, outside sees which copies differed: advantage shrinks by exactly 1-w, w = 2 P(majority flipped); any other
   repair (random stochastic map to observer and outside) shrinks it by at least that, as long as the outside shows nothing."""
import numpy as np
from math import comb, log
rng = np.random.default_rng(11)
H = lambda p: -(p[p > 0] * np.log(p[p > 0])).sum()
def noise(n, d):
    k = np.array([[1 - d / 2, d / 2], [d / 2, 1 - d / 2]]); K = np.ones((1, 1))
    for _ in range(n): K = np.kron(K, k)
    return K
def world(n, m, d, T, rand_start, noisy=True):
    O, E = 1 << n, 1 << m; K = noise(n, d) if noisy else np.eye(O)
    f = {}                                               # (e, o, path) -> weight
    if rand_start: w = rng.dirichlet(np.ones(E * O) * .05); f = {(e, o, ()): w[e * O + o] for e in range(E) for o in range(O) if w[e * O + o] > 1e-15}
    else: f = {(0, 0, ()): 1.}
    J0 = 9e9
    for t in range(T):
        po = np.zeros(O)
        for (e, o, h), w in f.items(): po[o] += w
        J0 = min(J0, n * log(2) - H(po))
        if rand_start or t % 2: perm = rng.permutation(E * O)
        else:                                            # a useful helper: swap the observer with clean cells
            perm = np.array([(e & ~(O - 1) | x) * O + (e & (O - 1)) if m >= n else e * O + x for e in range(E) for x in range(O)])
        g = {}
        for (e, o, h), w in f.items():
            for x in range(O):
                if K[o, x] == 0: continue
                y = perm[e * O + x]; k = (y // O, y % O, h + (x,)); g[k] = g.get(k, 0) + w * K[o, x]
        f = g
    def ent(sel):
        q = {}
        for k, w in f.items(): s = sel(k); q[s] = q.get(s, 0) + w
        return H(np.array(list(q.values())))
    left = ent(lambda k: k[:2]) + ent(lambda k: k[1:]) - ent(lambda k: k) - ent(lambda k: k[1])
    return left, T * d * (2 - d) * J0 - n * log(2)
res = [world(*c) for c in [(1, 3, d, T, s) for d in (.1, .5, .9) for T in (2, 4) for s in (0, 1)] + [(2, 3, d, 3, s) for d in (.3, .8, 1.) for s in (0, 1)] for _ in range(4)]
bad = sum(a < b - 1e-9 for a, b in res); pos = sum(b > 0 for _, b in res)
print("A:", len(res), "worlds, bound positive in", pos, ", violated in", bad, "; smallest gap", round(min(a - b for a, b in res), 4))
a, b = world(1, 3, .9, 4, 0, noisy=False); print("A control, no errors: left side", round(a, 4), "claimed", round(b, 4), "-> fails as it should:", a < b)
ok = bad == 0 and pos > 0 and a < b
for n in (1, 3, 5):
    for d in (.02, .3):
        p = d / 2; w = 2 * sum(comb(n, k) * p**k * (1 - p)**(n - k) for k in range(n // 2 + 1, n + 1)); K = noise(n, d); N = 1 << n
        maj = lambda x: bin(x).count("1") * 2 > n
        def adv(P): return abs(P[0] - P[1]).sum() / 2
        L = [np.eye(N)[0], np.eye(N)[N - 1]]; out = []
        for r in range(3):                               # repair: O -> 0..0 / 1..1, outside gets the pattern of differences
            J = []
            for f in L:
                g = np.zeros((N, N))
                for x in range(N): g[(N - 1) if maj(x) else 0, x ^ ((N - 1) if maj(x) else 0)] += (f @ K)[x]
                J.append(g)
            out.append(abs(J[0].sum(0) - J[1].sum(0)).max()); L = [g.sum(1) for g in J]
        exact = abs(adv(L) - (1 - w)**3) < 1e-12 and max(out) < 1e-12
        worst = 0; over = -1                              # any single use from any two starting laws
        for _ in range(200):
            A = rng.dirichlet(np.ones(N) * .1, 2); before = adv(A); after = adv(A @ K); over = max(over, after - (1 - w) * before); worst = max(worst, after / before if before > 1e-6 else 0)
        ok &= exact and over <= 1e-13                   # absolute difference: ratios of nearly equal laws are only rounding
        print(f"B: n={n} d={d}: factor 1-w = {1-w:.6f}, copies reach it exactly and outside shows nothing: {exact}; largest factor in 200 random pairs {worst:.6f}")
print("all as expected" if ok else "UNEXPECTED")
