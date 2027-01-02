"""Search collinear apparatuses and replay the four-cell detector on Z^3."""
from itertools import product
from collections import Counter


def step(a, b):
    tally = Counter()
    for x, y, z in b:
        for d in (-1, 1):
            tally[x+d, y, z] += 1
            tally[x, y+d, z] += 1
            tally[x, y, z+d] += 1
    return b, a ^ {p for p, s in tally.items() if (s+1)//3 % 2}


def search(n):
    """Two unknown sample bits. Every non-pointer equipment bit is free."""
    pos = [(i, 0, 0) for i in range(n)]
    tested = 0
    hits = []
    for s, p, a in product(range(n), repeat=3):
        if len({s, p, a}) != 3 or abs(p-a) != 1:
            continue
        other = [r for r in pos if r not in {pos[s], pos[p]}]
        starts = [set(r for r, bit in zip(other, bits) if bit)
                  for bits in product((0, 1), repeat=len(other))]
        for old, now in product(starts, repeat=2):
            tested += 1
            for x, y in product((0, 1), repeat=2):
                q0 = old | ({pos[s]} if y else set()), now | ({pos[s]} if x else set())
                q = q0
                for t in range(1, 7):
                    nxt = step(*q)
                    if t in (1, 2) and (pos[p] in nxt[1]) != (x if t == 1 else y):
                        break
                    if t in (2, 3):
                        if (pos[a] in nxt[1]) != (1-x if t == 2 else 1-y):
                            break
                        other_action = step(q[0], q[1] ^ {pos[p]})[1]
                        if (pos[a] in other_action) == (pos[a] in nxt[1]):
                            break
                    q = nxt
                else:
                    if q == q0:
                        continue
                break
            else:
                hits.append((s, p, a, sorted(r[0] for r in old), sorted(r[0] for r in now)))
    return tested, hits


def drive(word):
    old, now = (0, 1), (0, 1)
    returns = []
    for t, s in enumerate(word, 1):
        old, now = now, (old[0] ^ (s & now[1]), old[1] ^ now[0])
        if old == now == (0, 1):
            returns.append(t)
    return returns


def check():
    for n in (3, 4):
        total, hits = search(n)
        print(n, "sites,", total, "assignments,", len(hits), "passed", hits)
        if n == 3:
            assert not hits
        else:
            assert hits == [(0, 1, 2, [2, 3], [2, 3]), (3, 2, 1, [0, 1], [0, 1])]
    count = 0
    for word in product((0, 1), repeat=6):
        x, y, u, v, w, z = word
        returns = drive(word)
        assert (6 in returns) == (u <= x and v <= y and w == x and z == y)
        if x == y == 1:
            assert all(t >= 6 for t in returns)
        count += 6 in returns
    assert count == 9
    for d in (5, 6):
        a = b = {(i, 0, 0) for i in (0, 2, 3, d)}
        for _ in range(3):
            a, b = step(a, b)
        assert ((2, 0, 0) in b) == (d == 5)
    print("One empty plane can corrupt the second action, two pass the control")
    print(count, "of 64 driven sequences reset both interior slices at tick six")


if __name__ == "__main__":
    check()
