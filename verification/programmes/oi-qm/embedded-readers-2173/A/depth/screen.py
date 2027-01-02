"""A reduced signed-stripe screen. Heuristic candidates are replayed in checks.py."""
from itertools import combinations, product
from collections import Counter


def evolution(obs, a, b):
    lo, hi = -48, 80
    f = {t: [0]*(hi-lo+1) for t in range(-6, 120)}
    for z, v in obs:
        f[-6+z % 2][z-lo] = v
    for t in range(-4, 120):
        x, y, r = f[t-2], f[t-1], f[t]
        for j in range(2-t % 2, hi-lo, 2):
            r[j] = (1+y[j-1]+y[j+1])//3-x[j]
        if t in (-4, 0):
            for d in (-3, 3):
                r[d-1-lo] += 1
                r[d+1-lo] += 1 if t < 0 else -1
        elif t == -3:
            r[-3-lo] += 1-a
            r[3-lo] += 1-b
        if max(r) > 3 or min(r) < -3 or any(r[1:3]+r[-3:-1]):
            return None
    return f


def survey():
    stats = Counter()
    selected = set()
    for size in (1, 2):
        for sites in combinations(range(13, 21), size):
            for values in product((-2, -1, 1, 2), repeat=size):
                stats['tried'] += 1
                obs = tuple(zip(sites, values))
                f = [evolution(obs, a, b) for a in range(2) for b in range(2)]
                if None in f:
                    continue
                stats['bounded'] += 1

                def v(t, z):
                    return tuple(3+h[t][z+48] for h in f)

                if (v(4, 0), v(4, 6), v(22, 6)) != ((4, 4, 3, 3), (4, 3, 4, 3), (4, 4, 3, 3)):
                    continue
                stats['visits'] += 1
                candidates = []
                for t in (43, 46, 98):
                    for w in range(2+t % 2, 25, 2):
                        q = v(t, w)
                        if t == 43 and q == (2, 2, 3, 3) and v(t, w+2) == (5, 4, 5, 4):
                            if len(set(v(t-1, w+1))) == 1 and len(set(v(t+1, w+1))) > 1:
                                candidates.append((t, w, q, v(t+1, w+1)))
                        if t in (46, 98) and len(set(q)) == 4:
                            for s in (-1, 1):
                                if len(set(v(t-1, w+s))) > 1 or len(set(v(t, w+2*s))) > 1:
                                    continue
                                out = v(t+1, w+s)
                                if len(set(out)) < 2:
                                    continue
                                if t == 98 and (q != v(t+20, w) or out != v(t+21, w+s)):
                                    continue
                                candidates.append((t, w, q, out))
                for k in set(z[0] for z in candidates):
                    stats['offer '+str(k)] += 1
                if candidates:
                    print(obs, candidates)
                    selected.add(obs)
    assert {((18, -1),), ((15, -2), (18, 1)), ((16, 1), (20, -2))} <= selected
    print(sorted(stats.items()))


if __name__ == '__main__':
    survey()
