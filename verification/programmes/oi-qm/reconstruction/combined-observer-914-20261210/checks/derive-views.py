"""Exact pullback rows and common readable target subspaces on the frozen ring."""

from itertools import product


COORDINATES = ("u", "v", "w", "x1", "x2", "x4", "x5")
PRIME = 3
RING_SIZE = 6
ZERO = (0,) * len(COORDINATES)
TARGETS = tuple(
    (a, b) + (0,) * (len(COORDINATES) - 2)
    for a, b in product(range(PRIME), repeat=2)
)


def unit(name):
    return tuple(int(coordinate == name) for coordinate in COORDINATES)


def step(previous, current):
    new_current = []
    for site in range(RING_SIZE):
        left = current[(site - 1) % RING_SIZE]
        right = current[(site + 1) % RING_SIZE]
        new_current.append(tuple((a + b - c) % PRIME
                                 for a, b, c in zip(left, right, previous[site])))
    return current, tuple(new_current)


def rank(rows):
    reduced = {}
    for row in rows:
        residual = list(row)
        for pivot, known in sorted(reduced.items()):
            factor = residual[pivot]
            residual = [(a - factor * b) % PRIME for a, b in zip(residual, known)]
        pivot = next((i for i, value in enumerate(residual) if value), None)
        if pivot is not None:
            inverse = pow(residual[pivot], -1, PRIME)
            reduced[pivot] = tuple(value * inverse % PRIME for value in residual)
    return len(reduced)


def code(row):
    return "".join(str(value) for value in row)


def main():
    previous = (ZERO, unit("x1"), unit("x2"), ZERO, unit("x4"), unit("x5"))
    current = (unit("u"), unit("v"), ZERO, ZERO, unit("w"), ZERO)
    print("coordinates:", ",".join(COORDINATES))
    print("cut   p0,c0,p3,c3,p2,c2   base target coefficients   enlarged target coefficients")
    for cut in range(12):
        rows = tuple(slot[site] for site in (0, 3, 2) for slot in (previous, current))
        codes = []
        for view in (rows[:4], rows):
            view_rank = rank(view)
            readable = [code(target[:2]) for target in TARGETS
                        if rank((*view, target)) == view_rank]
            codes.append(",".join(readable))
        print(f"{cut:>2}    {','.join(map(code, rows))}   {codes[0]}   {codes[1]}")
        previous, current = step(previous, current)


if __name__ == "__main__":
    main()
