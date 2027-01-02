"""Convex observer: s lies in a flat face, n is the single unknown cell above it, q1..q4 the unknown cells around n, up the one above n.
Slice 2: q1..q4, up and a = X2(s) = b xor h are fair and independent.  The four cells beside s show v_i = c_i xor F(k_i + q_i + a) in slice 3,
the cell below shows v_5 = c_5 xor F(k_5 + a).  c = slice 1 (known), k = number of known ones around in slice 2.
X4(s) = a xor F(v_1+..+v_5 + X3(n)),  X3(n) = h xor F(q_1+..+q_4 + a + up).  Certificate: v decides b together with X4(s), for every unknown value."""
import itertools
F = lambda m: int(2 <= m <= 4)
X = list(itertools.product((0, 1), repeat=5))                                   # q1..q4, a
def chance(ks, cs, k5, c5):
    see = {}
    for x in X:
        a = x[4]; v = tuple(c ^ F(k + q + a) for k, c, q in zip(ks, cs, x)) + (c5 ^ F(k5 + a),); see.setdefault(v, []).append(x)
    good = 0
    for v, l in see.items():
        if sum(v) in (1, 4) and len({F(sum(x) + up) for x in l for up in (0, 1)}) == 1: good += len(l)
    return good
if __name__ == "__main__":
    best = {}
    for four in itertools.combinations_with_replacement(list(itertools.product(range(5), (0, 1))), 4):
        ks, cs = zip(*four)
        for k5 in range(6):
            for c5 in (0, 1):
                if sum(cs) + c5 not in (1, 4): continue                          # first step: s must take up h
                g = chance(ks, cs, k5, c5); best.setdefault(g, []).append((ks, cs, k5, c5))
    print("certificate chance (of 32) : number of settings", {g: len(l) for g, l in sorted(best.items())}); m = max(best); print("best", m, "/ 32"); print(best[m][:6])
