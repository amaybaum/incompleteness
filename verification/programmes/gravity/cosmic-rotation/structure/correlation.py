"""Clock-free local correlation test in the rounded rule. NumPy, integer only."""
import json
from itertools import product
import numpy as np

def require(x):
    if not np.all(x):
        raise ArithmeticError("correlation control failed")

def near(a):
    return sum(np.roll(a, s, axis=i) for i in range(3) for s in (-1, 1))

def previous(a, b):
    return ((near(a) + 1)//3 - b) % 16

def observe(prev, now):
    # No knowledge of coordinates, background phase, distance or timing.
    older = previous(prev, now)
    past = previous(older, prev)
    c = now + older - 8
    p = prev + past - 8
    def diff(a, i):
        return np.roll(a, -1, axis=i) - np.roll(a, 1, axis=i)
    def patch(a):
        return sum(np.roll(a, s, axis=i) for i in (0, 1) for s in (-1, 1)) + a
    x, y = (patch(c*diff(p, i) - p*diff(c, i)) for i in (0, 1))
    return np.sign(x-y), np.sign(x+y)

def shape(n):
    return np.array([1, 0, -2, 0, 2, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0])[n % 16]

def run():
    x, y, z = np.ogrid[:24, :24, :32]
    r, s = x+y, x-y
    P = np.array([1, -1, 1, -1, -1, 1, -1, 1, 1, -1, -1, 1])
    Q = np.array([-1, 1, 1, -1, -1, 1, 1, -1, 1, -1, -1, 1])
    C = np.array([1, 0, -1, 0])
    parity = (r % 2 == 0)
    A = (-1)**y * np.where(parity, P[(r//2) % 12], Q[(s//2) % 12])
    n_read = blank = failed_linear = 0
    for mirror, u, v in product((1, -1), repeat=3):
        j = mirror*y
        F = ((1-2*(j % 2))*((x+j) % 2)*C[z % 4]
             + (-1)**z*((j+z) % 4 == 1)*C[x % 4]
             + (-1)**x*((z+x) % 4 == 3)*C[j % 4])
        B = (-1)**y * np.where(parity, v*Q[(s//2) % 12], u*P[(r//2+1) % 12])
        def exact(t):
            n = 3*z-t
            return 4 + (1 if t % 4 < 2 else -1)*F + (-1)**t*(A*shape(n) + B*shape(n-1))
        a, b = exact(-1), exact(0)
        for t in range(96):
            require((b >= 0) & (b < 16))
            i, j2 = observe(a, b)
            active = np.isin((3*z-t) % 16, (14, 15, 0, 4, 5, 6))
            require((i == u*active) & (j2 == v*active))
            n_read += int(np.count_nonzero(i))
            blank += int(np.count_nonzero(i == 0))
            total = near(b)
            nxt = ((total+1)//3 - a) % 16
            require(nxt == exact(t+1))
            failed_linear += int(np.count_nonzero((total-a) % 16 != nxt))
            a, b = b, nxt
    require(failed_linear > 0)
    return dict(active=n_read, blank=blank, selected_step_disagreements=failed_linear,
                mirrors=2, sign_pairs=4, planes=32, ticks=96)

if __name__ == "__main__":
    print(json.dumps(run(), sort_keys=True))
