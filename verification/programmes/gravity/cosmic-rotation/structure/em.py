"""Exact controls for the diagonal Maxwell code. Requires NumPy."""
from itertools import permutations, product
import json
import numpy as np

axes = (0, 1, 2)
coords = np.indices((4, 4, 4))
x, y, z = coords
layer = (x + y + z) % 4
n = np.array([1, 1, 1])
table = np.array([[0, 0, 0], [1, -1, 0], [0, 1, -1], [1, 0, -1]])
profiles = np.array(list(product(range(4), repeat=4)))
masks = [layer == j for j in range(4)]
phases = [1, 1, -1, -1]


def check(condition):
    if not np.all(condition):
        raise ArithmeticError("control failed")


def background():
    c = np.array([1, 0, -1, 0])
    f = ((-1)**y * ((x + y) % 2) * c[z]
         + (-1)**z * ((y + z) % 4 == 1) * c[x]
         + (-1)**x * ((z + x) % 4 == 3) * c[y])
    return f


def templates():
    f = background()
    catalogue = {}
    for idx, base in enumerate((f, f[x, -y, z])):
        for perm in permutations(axes):
            g = base.transpose(perm)
            check(np.roll(g, (2, 2, 2), axis=axes) == -g)
            check(sum(np.roll(g, s, axis=j) for s in (-1, 1) for j in axes) == 0)
            for shift in product(range(4), repeat=3):
                candidate = np.roll(g, shift, axis=axes)
                for mask in masks:
                    a = candidate[mask]
                    check(a.min() + a.max() == 0)
                key = tuple(candidate.ravel())
                check(key not in catalogue)
                catalogue[key] = (idx, perm)
    return catalogue


def symbols(raw):
    # On the four-torus, each mask is precisely one 16-site stencil.
    result = np.zeros_like(raw)
    for mask in masks:
        a = raw[:, mask]
        doubled = a.min(axis=1) + a.max(axis=1) - 4
        check(doubled % 2 == 0)
        result[:, mask] = doubled[:, None] // 2
    return result


def delta(a, axis, sign):
    return sign * (np.roll(a, -sign, axis=axis + 1) - a)


def div(a, sign):
    return sum(delta(a[..., j], j, sign) for j in axes)


def curl(a, sign):
    def component(i, j):
        return delta(a[..., j], i, sign) - delta(a[..., i], j, sign)
    return np.stack([component(1, 2), component(2, 0), component(0, 1)], axis=-1)


def fields(raw, catalogue):
    f = symbols(raw)
    residual = raw - f - 2
    check(residual == residual[0])
    _, perm = catalogue[tuple(residual[0].ravel())]
    e = table[f][..., list(perm)]
    b = np.cross(n, np.roll(e, -1, axis=1))
    return e, b


def main():
    catalogue = templates()
    trials = 0
    linear_failures = 0
    f = background()
    for base, perm, t in product((f, f[x, -y, z]), permutations(axes), range(4)):
        a = base.transpose(perm)

        def state(i):
            return 2 + phases[i % 4] * a + profiles[:, (layer - i) % 4]

        prev, raw = state(t - 1), state(t)
        check((raw >= 0) & (raw < 8))
        total = sum(np.roll(raw, s, axis=j + 1) for s in (-1, 1) for j in axes)
        nxt = ((total + 1) // 3 - prev) % 8
        check(nxt == state(t + 1))
        selected = (total - prev) % 8
        linear_failures += int(np.any(selected != nxt, axis=(1, 2, 3)).sum())
        e, b = fields(raw, catalogue)
        en, bn = fields(nxt, catalogue)
        check(e == table[profiles[:, (layer - t) % 4]][..., list(perm)])
        check(div(e, -1) == 0)
        check(div(b, 1) == 0)
        check(bn - b == -curl(e, 1))
        check(3 * (en - e) == curl(bn, -1))
        trials += len(raw)
    check(linear_failures > 0)
    # Same normalized scalar wave with deliberately longitudinal decoder.
    l = profiles[:, layer, None] * n
    check(3 * (np.roll(l, 1, axis=1) + np.roll(l, -1, axis=1))
          == sum(np.roll(l, s, axis=j + 1) for s in (-1, 1) for j in axes))
    invalid = int(np.any(div(l, -1) != 0, axis=(1, 2, 3)).sum())
    check(invalid == len(profiles) - 4)
    return {"distinct_templates": len(catalogue), "rounded_maxwell_trials": trials,
            "selected_profile_failures": linear_failures,
            "longitudinal_profiles": len(profiles), "longitudinal_gauss_failures": invalid}


if __name__ == "__main__":
    print(json.dumps(main(), sort_keys=True))
