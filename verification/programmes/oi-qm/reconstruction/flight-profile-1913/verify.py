"""Independent F5 audit of fixed inequalities and controls. No flight search."""
from itertools import product
from resource import RUSAGE_SELF, getrusage
from time import monotonic

start = monotonic()
if not __debug__:
    raise RuntimeError("Run without -O")


def drive(s):
    q, r = divmod(abs(s), 3)
    return (-1 if s < 0 else 1) * (q + (r == 2))


def output(s, m):
    a = (drive(s) - m) % 65536
    return a if a < 32768 else a - 65536


def controls():
    # All inputs here fit in [-1,1]^3. Check the whole enlarged cube.
    def step(m, y):
        assert all(max(map(abs, p)) <= 1 for p in m.keys() | y.keys())
        z = {}
        for p in product(range(-2, 3), repeat=3):
            s = sum(v for q, v in y.items()
                    if sum(abs(a-b) for a, b in zip(p, q)) == 1)
            a = output(s, m.get(p, 0))
            if a:
                z[p] = a
        return z

    def window(w):
        for i in range(1, len(w)-1):
            for d in (-1, 1):
                assert step(w[i-d], w[i]) == w[i+d]

    o = (0, 0, 0)
    x, y = (1, 0, 0), (0, 1, 0)
    left = {x: 1, (-1, 0, 0): 1, y: 1}
    right = {(0, 0, -1): 1, (0, 0, 1): 1, (0, -1, 0): 1}
    for sign in (-1, 1):
        assert step({}, {o: 2*sign}) == {p: sign for p in left | right}
    assert drive(-196608) == -65536
    assert o not in step({}, {p: -32768 for p in left | right})
    a = {o: -1, (1, 1, 0): 1, (-1, 1, 0): 1}
    b = {o: -1, (0, -1, 1): 1, (0, -1, -1): 1}
    window([a, left, {o: 2}, right, b])
    for m, triple in [(a, left), (b, right)]:
        assert step(m, {})[o] == step({}, triple)[o] == 1
        for p in triple:
            assert o not in step({}, {p: 1})
            assert step(m, {q: 1 for q in triple if q != p})[o] == 2

    diag = (1, 1, 0)
    seed = {o: 1, diag: 1}
    k2 = [seed, {}]
    for _ in range(6):
        k2.append(step(*k2[-2:]))
    window(k2)
    assert k2[2:6] == [{o: -1, diag: -1}, {x: -1, y: -1}, {}, {x: 1, y: 1}]
    assert k2[6:] == k2[:2]
    assert k2[4] == {} and k2[3] != {x: 1, (2, 1, 0): 1}

    # Toy constraint is drive(v) = 1. Delete only infeasible endpoints.
    def valid(upper, deletions, witness=None):
        domain = list(range(upper+1))
        for v in deletions:
            if not domain or v not in (domain[0], domain[-1]) or drive(v) == 1:
                return False
            domain.remove(v)
        if witness is None:
            return not domain
        return witness in domain and drive(witness) == 1

    assert not valid(4, (4, 3, 2, 1, 0))
    assert valid(4, (), 2) and valid(1, (0, 1))
    print("spread, wrap, joint gain and removals, K2, toy corruption and controls OK")


# At x=0 the eight input and output positions in spacetime map to these terms.
terms = [(dt-3*dx, dy, dz, -3 if dt else 1)
         for dt, dx, dy, dz in product(range(-1, 2), repeat=4)
         if abs(dt)+abs(dx)+abs(dy)+abs(dz) == 1]
box = set(product(range(4), repeat=2))


def audit(last):
    rows = {}
    for n, i, j in product(range(-3, last+1), range(-1, 5), range(-1, 5)):
        row = {}
        for t, di, dj, c in terms:
            assert (n+t+i+di+j+dj) % 2 != (n+i+j) % 2
            if last == 5:
                assert n+t <= 8
            if 0 <= n+t <= 8 and (i+di, j+dj) in box:
                row[n+t, i+di, j+dj] = c
        rows[n, i, j] = row

    def faces(q):
        i, j = q
        return {(i-1, j), (i+1, j), (i, j-1), (i, j+1)}

    def exterior(n, q):
        centre = (n, *min(faces(q) - box))
        assert rows[centre] == {(n, *q): 1}
        return centre

    def root(a):
        for q in sorted(box):
            v = a.get((0, *q), 0)
            if v:
                return q, 1 if v > 0 else -1
        return None

    assert root({}) is None
    counts = [0, 0]
    for q in box:
        for t in (0, 1):
            assert rows[(t-3, *q)] == {(t, *q): 1}
        edge = bool(faces(q) - box)
        if edge:
            weights = [((-1, *q), 1), (exterior(2, q), -1)]
        else:
            weights = [((-1, *q), 12), ((1, *q), 3), ((3, *q), 1)]
            for p in faces(q):
                weights.append(((-2, *p), -3))
                if faces(p) - box:
                    weights.append((exterior(3, p), -1))

        for sign in (-1, 1):
            initial = (0, *q)
            assert root({initial: sign}) == (q, sign)
            # Sum the author's inequalities, cancelling intermediate variables.
            total = {}
            bound = 0
            for centre, weight in weights:
                bound += abs(weight)
                for p, c in rows[centre].items():
                    total[p] = total.get(p, 0) + sign*weight*c
            upper = sign*total.pop(initial) + 4*sum(map(abs, total.values()))
            assert (upper, -bound) == ((-3, -2) if edge else (-32, -30))
            assert upper < -bound
            counts[int(edge)] += 1
    assert counts == [8, 24] and len(rows) == (last+4)*36
    print(f"{len(rows)} rows, blank rejected, 24 edge and 8 interior roots excluded")


if __name__ == "__main__":
    controls()
    for s, m, z in product(range(-24, 25), range(-4, 5), range(-4, 5)):
        assert drive(s) == (s+1)//3
        assert abs(drive(s)-m) <= 12
        assert (output(s, m) == z) == (abs(s-3*(m+z)) <= 1)
    audit(11)
    audit(5)
    usage = getrusage(RUSAGE_SELF)
    print(f"elapsed {monotonic()-start:.6f} s, peak RSS {usage.ru_maxrss} KiB")
