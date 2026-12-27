# X1: relabelling-invariant test of affinity for X-NL's local map.
# If phi is affine in some site-wise relabelling onto any abelian group H (AFF_*, or site-dependent),
# then the second-slice output at site i, as a function of (u_i, v_j, v_k) with all else fixed,
# is sigma^{-1}(h0(u) + h1(a) + h2(b)) for an injective sigma. Then for all u,a,u',a',b,b':
#   f(u,a,b) == f(u',a',b)  implies  f(u,a,b') == f(u',a',b').
# A single violation refutes affinity under every abelian group structure and every site-wise relabelling.
import itertools

def rho(y, n):  # digit k of rho(y) = digit k+1 of y; digit n-1 = digit 0 of y
    return (y >> 1) | ((y & 1) << (n - 1))

def find_violation(f, q):
    for b, b2 in itertools.permutations(range(q), 2):
        seen = {}
        for u in range(q):
            for a in range(q):
                seen.setdefault(f(u, a, b), []).append((u, a))
        for cls in seen.values():
            vals = {f(u, a, b2) for (u, a) in cls}
            if len(vals) > 1:
                (u, a), (u2, a2) = cls[0], next(p for p in cls if f(p[0], p[1], b2) != f(cls[0][0], cls[0][1], b2))
                return dict(u=u, a=a, u2=u2, a2=a2, b=b, b2=b2)
    return None

for n in (2, 3, 4, 5):
    q = 1 << n
    for r in (0, 1):
        xnl = lambda u, a, b, n=n, q=q, r=r: (rho(a ^ b ^ r, n) - u) % q
        print("X-NL n=%d r=%d violation:" % (n, r), find_violation(xnl, q))
    lin = lambda u, a, b, q=q: (a + b - u) % q             # control: separable over Z/q
    xor = lambda u, a, b, n=n: rho(a ^ b ^ u, n)            # control: separable over F_2^n
    mixed_sep = lambda u, a, b, n=n, q=q: (rho(a, n) + rho(b, n) - u) % q   # control: Z/q-separable after relabelling inputs
    print("  controls n=%d: linear %s, xor-only %s, relabelled-sum %s" % (
        n, find_violation(lin, q) is None, find_violation(xor, q) is None, find_violation(mixed_sep, q) is None))
