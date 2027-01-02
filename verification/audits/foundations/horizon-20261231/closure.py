"""Finite controls for Closure.md. Python 3. No dependencies."""
from itertools import product

def words(F, r, L):
    result = []
    for x in range(4):
        out = []
        for _ in range(L):
            out.append(r[x])
            x = F[x]
        result.append(tuple(out))
    return result

def certified(x, w):
    # The address may depend on x. Four states are 00, 01, 10, 11.
    return any(all(w[x] == w[y] for y in range(4)
                   if x & mask == y & mask) for mask in (1, 2))

def run():
    # q=2, K=1, k=p=2. Check the trajectory assertion even for non-onto F.
    counts = dict(machines=0, good_starts=0, globally_good_onto=0,
                  transient=0, per_read_failure=0)
    for F in product(range(4), repeat=4):
        onto = len(set(F)) == 4
        for r in product(range(2), repeat=4):
            counts['machines'] += 1
            w = words(F, r, 4)
            good = [certified(x, w) for x in range(4)]
            for x in range(4):
                y = F[F[x]]
                if good[x] and good[F[x]] and good[y]:
                    assert r[y] == r[F[F[y]]]
                    counts['good_starts'] += 1
            ret = all(r[x] == r[F[F[x]]] for x in range(4))
            if all(good):
                if onto:
                    assert ret
                    counts['globally_good_onto'] += 1
                elif not ret:
                    counts['transient'] += 1
            if onto and not ret and all(certified(x, t) for t in zip(*w)
                                        for x in range(4)):
                counts['per_read_failure'] += 1
    # Translation of a visible moving window and of a faster second layer.
    for L in range(1, 11):
        tape = list(product(range(2), repeat=L))
        # Tapes on a ring of size L are enough to test the first L readings.
        for speed, expected in ((1, 2), (2, 2**L)):
            seen = {tuple(a[((1-speed)*t)%L] for t in range(L)) for a in tape}
            assert len(seen) == expected
    assert all(counts.values())
    print(counts)
    print('moving-window cases passed', 20)

if __name__ == '__main__':
    run()
