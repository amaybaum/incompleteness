"""Independent finite-grid attacks on thinning and the minimax proof."""
from itertools import product
from math import sqrt

TOL = 1e-11


def clip(a, b, n):
    """Allocate n counts with capacities a and comparison weights b."""
    y = [min(i, j) for i, j in zip(a, b)]
    if n <= sum(y):
        return [v * n / sum(y) for v in y]
    remaining = sum(b)
    for i in sorted(range(len(a)), key=lambda i: a[i]/b[i] if b[i] else float('inf')):
        y[i] = min(a[i], n * b[i] / remaining) if remaining else min(a[i], n)
        remaining -= b[i]
        n -= y[i]
    return y


def affinity(x, y):
    return sum(sqrt(i*j) for i, j in zip(x, y))


def thinning():
    rows = [a for a in product(range(7), repeat=3) if sum(a) == 6]
    sub = {a: [(sum(x), x) for x in product(*(range(i+1) for i in a))] for a in rows}
    cases = 0
    for a, b in product(rows, repeat=2):
        # Exhaustive search, independent of the continuous optimizer.
        fair, mean = [0.]*7, [0.]*7
        for (i, x), (j, y) in product(sub[a], sub[b]):
            if (i+j) % 2:
                continue
            n, h = (i+j)//2, affinity(x, y)
            mean[n] = max(mean[n], h)
            if i == j:
                fair[n] = max(fair[n], h)
        common = sum(min(i, j) for i, j in zip(a, b))
        for n in range(1, 7):
            x, y = clip(a, b, n), clip(b, a, n)
            assert max(abs(sum(v)-n) for v in (x, y)) < TOL
            z = clip(a+b, b+a, 2*n)
            assert abs(sum(z)-2*n) < TOL
            for candidate in (x+y, z):
                assert all(-TOL <= i <= cap+TOL for i, cap in zip(candidate, a+b))
            f, m = affinity(x, y), affinity(z[:3], z[3:])
            assert fair[n] <= f+TOL and mean[n] <= m+TOL
            assert f <= m+TOL and m*m <= n*n-max(0, n-common)**2+TOL
            cases += 1
            if (a, b, n) == ((5, 1, 0), (1, 2, 3), 4):
                assert abs(f-sqrt(3)-sqrt(2)) < TOL and abs(m-2-sqrt(2)) < TOL
                print(f'asymmetric counts   fair={f:.9f}   mean={m:.9f}')
    print(f'histogram pairs and rates={cases}   optimizer violations=0')


# Two-by-two complex matrices in row-major order.
def mul(a, b):
    return tuple(a[i]*b[j]+a[i+1]*b[j+2] for i in (0, 2) for j in (0, 1))


def trace(a):
    return a[0]+a[3]


def norm1(a):
    return sqrt(sum(abs(x)**2 for x in a)+2*abs(a[0]*a[3]-a[1]*a[2]))


def test_matrix(t):
    a = [complex((t*(i+1)+4*i) % 11-5, (t*(7-i)+i) % 13-6) for i in range(4)]
    return tuple(v/norm1(a) for v in a)


def q(k, x):
    return abs(trace(x))**2-sum(abs(trace(mul(c, x)))**2 for c in k)


def trine():
    u, v = sqrt(.3), sqrt(1/30)
    phases = (1, (-1+1j*sqrt(3))/2, (-1-1j*sqrt(3))/2)
    bare = [(u, v*z, v*z.conjugate(), u) for z in phases]
    bell = (.5, 0, 0, .5)
    assert abs(q(bare, bell)-.1) < TOL
    h = sqrt(.5)
    rotations = [(1, 0, 0, p) for p in (1, -1, 1j, -1j)]
    rotations += [(0, 1, 1, 0), (0, -1j, 1j, 0), (h, h, h, -h), (h, h*1j, h*1j, h)]
    for t, ops in enumerate(product(rotations, repeat=3), 1):
        k = [mul(r, c) for r, c in zip(ops, bare)]
        assert q(k, bell) >= .1-TOL
        x, y = test_matrix(t), test_matrix(5*t+11)
        a, b = trace(x).conjugate(), trace(y).conjugate()
        scale = sqrt(2*(abs(a)**2+abs(b)**2))
        z = tuple((a*i+b*j)/scale if scale else 0 for i, j in zip(x, y))
        assert norm1(z) <= 1+TOL
        assert q(k, z)+TOL >= (q(k, x)+q(k, y))/2
        for m in (x, y, z):
            assert q(bare, m) <= .1+TOL
            assert q(k, m)+TOL >= abs(trace(m))**2-sum(norm1(mul(c, m))**2 for c in bare)
    print(f'trine correction lists={t}   Bell error={q(bare, bell):.9f}   violations=0')


if __name__ == '__main__':
    thinning()
    trine()
