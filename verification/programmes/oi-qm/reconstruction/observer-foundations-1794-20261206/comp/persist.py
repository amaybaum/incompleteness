# OF-2 exact enumeration (plan section 7(i)). For every bijection of V x A and the ready state
# v0 = 0 (every other ready state is the same up to relabelling V, and all bijections are
# enumerated), and every partition q of A with k >= 2 classes: the longest window [1, W] on which
# the holder records q, and the longest run of consecutive recording times anywhere. Times range
# over one full period T = lcm of the periods of the ready states (0, a); at t = T the holder is
# back at v0 and nothing nonconstant is recorded, so no window is cut off. Integer arithmetic only.
import itertools
from math import gcd

def parts(n):
    def rec(i, lab, k):
        if i == n:
            yield tuple(lab); return
        for c in range(k + 1):
            yield from rec(i + 1, lab + [c], max(k, c + 1))
    yield from rec(0, [], 0)

def run(nV, nA):
    N = nV * nA
    S = [(v, a) for v in range(nV) for a in range(nA)]   # index of (0, a) is a
    P = [p for p in parts(nA) if max(p) >= 1]
    best, bestany = {}, {}
    for perm in itertools.permutations(range(N)):
        T = 1
        for a in range(nA):
            x, p = perm[a], 1
            while x != a:
                x, p = perm[x], p + 1
            T = T * p // gcd(T, p)
        traj = []
        for a in range(nA):
            x, seq = a, []
            for t in range(1, T + 1):
                x = perm[x]; seq.append(S[x][0])
            traj.append(seq)
        for lab in P:
            k = max(lab) + 1
            ok = []
            for t in range(T):
                dec, good = {}, True
                for a in range(nA):
                    if dec.setdefault(traj[a][t], lab[a]) != lab[a]:
                        good = False; break
                ok.append(good)
            assert not ok[T - 1]
            W = 0
            while ok[W]:
                W += 1
            run_ = mx = 0
            for g in ok:
                run_ = run_ + 1 if g else 0; mx = max(mx, run_)
            best[k] = max(best.get(k, 0), W); bestany[k] = max(bestany.get(k, 0), mx)
    return best, bestany

if __name__ == "__main__":
    for nV, nA in [(2, 2), (3, 2), (2, 3), (3, 3)]:
        b, ba = run(nV, nA)
        print(nV, nA, "from t=1:", dict(sorted(b.items())), "any window:", dict(sorted(ba.items())), flush=True)
