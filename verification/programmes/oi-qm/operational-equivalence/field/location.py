"""Independent coefficient test. Thirteen basis labels, site arrays, no input loop."""
import json


def rank(rows):
    pivots = {}
    for a in rows:
        while a and a.bit_length() in pivots:
            a ^= pivots[a.bit_length()]
        if a:
            pivots[a.bit_length()] = a
    return len(pivots)


def determines(rows, value):
    return rank(rows + [value]) == rank(rows)


def run():
    n = 12
    # basis order X, Y, q11, p1 to p10
    q = [1] + [0]*10 + [4]
    p = [2] + [1 << k for k in range(3, 13)] + [0]
    initial = (q, p)
    frames = []
    for _ in range(n):
        frames.append((q, p))
        q, p = [p[i] ^ q[i-1] ^ q[(i+1) % n] for i in range(n)], q
    assert (q, p) == initial
    result = {}
    for i in range(n):
        read = [r[i] for r, _ in frames]
        adj = [r[i-1] for r, _ in frames]
        mode = [determines(read, label) for label in (1, 2)]
        assert mode == [i != 6, i == 0]
        assert rank(read + adj) == 13
        result[str(i)] = dict(rank=rank(read), X=mode[0], Y=mode[1],
                              with_preceding=rank(read+adj))
    assert rank([f[9] for f, _ in frames]) == 8
    q3, p3 = frames[3]
    assert q3[9] == 1 ^ (1 << 9) ^ (1 << 11)
    assert p3[9] == 4 ^ (1 << 10) ^ (1 << 12)
    assert q3[8] ^ q3[10] == 2 ^ (1 << 8)
    a = [q3[9], p3[9]]
    assert rank(a) == 2 and rank(a + [frames[4][0][9]]) == 3
    assert q3[9] ^ frames[9][0][9] == 1
    return result


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions required.")
    print(json.dumps(run(), indent=2, sort_keys=True))
