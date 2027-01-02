"""Direct six-neighbour evolution. Unlisted cells start at zero."""
from itertools import product
from collections import Counter

P, A, F = (0, 0, 0), (0, 0, -1), (0, 0, -2)


def step(a, b):
    counts = Counter()
    for x, y, z in b:
        for h in (-1, 1):
            counts[x+h, y, z] += 1
            counts[x, y+h, z] += 1
            counts[x, y, z+h] += 1
    return b, a ^ {p for p, s in counts.items() if ((s+1)//3) % 2}


def prepare(word, enable):
    d = 2*len(word)
    reserve = {A, F} if enable else {A}
    old = reserve | {(i, d-i, 1) for i in range(d+1)}
    data = {(2*i+2, d-2*i-2, 2) for i, bit in enumerate(word) if not bit}
    return old, reserve | data


def query(d, j):
    k = 2*j+2
    return (k, d+1-k, 1)


def trial(d, a, b, enable, expected):
    for _ in range(d+2):
        assert P not in b and A in b
        a, b = step(a, b)
    assert (P in b) == expected and A in b
    aa, bb = step(a, b)
    assert (P in aa) == expected and (A not in bb) == (enable and expected)
    _, flip = step(a, b ^ {P})
    assert ((A in flip) != (A in bb)) == enable


def check():
    tests = missing = dirty = 0
    for n in range(1, 6):
        d = 2*n
        for word in product((0, 1), repeat=n):
            for enable in (False, True):
                a, b = prepare(word, enable)
                trial(d, a, b, enable, True)  # no question
                missing += 1
                for j in range(n):
                    cmd = query(d, j)
                    assert cmd not in a | b
                    trial(d, a, b | {cmd}, enable, word[j])
                    tests += 1
                    # Remove the first excitation in the prior row, outside the data register.
                    trial(d, a - {(0, d, 1)}, b | {cmd}, enable, False)
                    dirty += 1
    print(tests, "reads,", missing, "absent questions,", dirty, "one-cell faults")
    print("Pointer flip tested in every run")


if __name__ == "__main__":
    check()
