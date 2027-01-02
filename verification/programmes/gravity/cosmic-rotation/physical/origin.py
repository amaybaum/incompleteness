"""Two raw signal banks, then an external handoff to the earlier comparison."""
import json
import numpy as np


def check(c):
    if not np.all(c):
        raise ArithmeticError("reference check failed")


def masks():
    vectors = np.array([[2, 1], [1, 2], [-1, 2], [-2, 1],
                        [-2, -1], [-1, -2], [1, -2], [2, -1]])
    settings = np.array([[1, 0], [1, 1], [0, 1], [-1, 1],
                         [-1, 0], [-1, -1], [0, -1], [1, -1]])
    dot = settings.dot(vectors.T)
    check(dot != 0)
    first = np.repeat(dot, 8, axis=1)
    second = np.tile(dot, (1, 8))
    rows = np.where(first > 0, np.where(second > 0, 0, 3),
                    np.where(second > 0, 2, 1))
    cols = np.where(abs(first) >= abs(second), np.where(first > 0, 0, 3),
                    np.where(second > 0, 1, 2))
    return rows, cols


def run(d, rows, cols, indices, mode="full"):
    # Distinct endpoint settings are tested in pairs. The two causal cones
    # intersect only at the central input line among the initialized banks.
    n = 4*d+1
    base = np.array([0, 0, 1, 1], np.int8)[None, None, :, None]
    if mode == "flat":
        base = 0*base
    k, a, b = np.asarray(indices).T
    z = np.arange(256)
    u = np.broadcast_to(base, (len(k), n, 4, 256)).copy()
    v = u.copy()
    if mode != "no_source":
        v[:, 2*d, 0, :] = k[:, None] != z//4
    if mode != "no_masks":
        v[:, 0, 0, :] = rows[a][:, z//4] != z%4
        v[:, 4*d, 0, :] = cols[b][:, z//4] != z%4
    for _ in range(d):
        total = sum(np.roll(v, step, axis=axis)
                    for step in (-1, 1) for axis in (1, 2, 3))
        u, v = v, ((total+1)//3-u) % 2
    for loc, expected in ((d, rows[a, k]), (3*d, cols[b, k])):
        out = v[:, loc, 0, :]
        if mode == "full":
            check(out == (z != (4*k+expected)[:, None]))
        if mode == "flat":
            check(out == 0)
        if mode == "no_masks":
            check(out == (k[:, None] != z//4))
        if mode == "no_source":
            targets = (rows[a] if loc == d else cols[b])
            check(out == (targets[:, z//4] != z%4))
    return 2*len(k)


def table(rows, cols):
    raw = np.array([[7, 23, 39, 39], [43, 43, 11, 27],
                    [46, 30, 46, 30], [2, 34, 2, 34]])
    clicks = raw < 32
    counts = clicks[rows[:, None, :], cols[None, :, :]].sum(-1)
    check(counts == np.array([np.roll([64, 56, 32, 8, 0, 8, 32, 56], j)
                              for j in range(8)]))
    private = clicks[rows[:, None, :, None], cols[None, :, None, :]].sum((-1, -2))
    check(private == 2048)
    diag = np.arange(8)*9
    same = clicks[rows[:, None, diag], cols[None, :, diag]].sum(-1)
    check(same == np.array([np.roll([8, 6, 4, 2, 0, 2, 4, 6], j)
                            for j in range(8)]))
    return {"shared_counts": counts.tolist(), "separate_count_per_pair": 2048,
            "diagonal_first_row": same[0].tolist()}


if __name__ == "__main__":
    rows, cols = masks()
    tests = {}
    for d in (2, 5):
        n = 0
        for a in range(8):
            indices = [(k, a, (k+a) % 8) for k in range(64)]
            n += run(d, rows, cols, indices)
        tests[str(d)] = n
    for mode in ("flat", "no_source", "no_masks"):
        tests[mode] = run(3, rows, cols, [(k, k % 8, (k//8) % 8) for k in range(64)], mode)
    print(json.dumps(dict(physical_banks=tests, **table(rows, cols)), sort_keys=True))
