"""Retarded impulse controls. NumPy. The detector uses fixed smooth test weights."""
import json
import numpy as np

C = 1/np.sqrt(3)
R = 0.45
P = 10
AXIS = np.array([1., 0., 0.])
DIRECTIONS = [np.array(n)/np.linalg.norm(n) for n in
              [(0, 0, 1), (0, 3, 4), (1, 1, 1)]]


def check(ok):
    if not np.all(ok):
        raise ArithmeticError("causal control failed")


def step(u, v):
    # Evolve one octant of a reflection-symmetric displacement.
    # The three inner boundaries are reflecting, the outer edge is blank.
    total = np.ones_like(v)
    for i in range(3):
        y, b = total.swapaxes(i, 0), v.swapaxes(i, 0)
        y[1:] += b[:-1]
        y[:-1] += b[1:]
        y[0] += b[1]
    return total//3-u


def grid(n, last):
    m = n**5
    v = np.zeros((last+2,)*3, dtype=np.int64)
    u = np.zeros_like(v)
    yield u
    v[0, 0, 0] = m
    yield v
    for t in range(2, last+1):
        u, v = v, step(u, v)
        check(v.max() < 2*m and v.min() > -2*m)
        yield v


def exact(r, d, t):
    # Shell formula and its radial derivatives outside the detector.
    a, p = r-C*t, P+1
    b = max(0., 1-(a/R)**2)
    k = R**2/(4*C*p)
    g = k*b**p
    gp = -k*2*p*a/R**2*b**(p-1)
    gpp = k*2*p/R**2*(2*(p-1)*(a/R)**2*b**(p-2)-b**(p-1))
    fp = gp/r-g/r**2
    fpp = gpp/r-2*gp/r**2+2*g/r**3
    fpt = -C*(gpp/r-gp/r**2)
    hess = (fpp-fp/r)*np.outer(d, d)+fp/r*np.eye(3)
    return np.array([-fpt*np.cross(d, AXIS),
                     C*(hess[:, 0]-np.trace(hess)*AXIS)])


def weights(n, r, d):
    x = r*d
    coords = [np.arange(int(np.ceil(n*(a-R))), int(np.floor(n*(a+R)))+1) for a in x]
    idx = np.stack(np.meshgrid(*coords, indexing='ij'), axis=-1).reshape(-1, 3)
    w = x-idx/n
    b = 1-(w*w).sum(axis=1)/R**2
    keep = b > 0
    b, w, idx = b[keep], w[keep], idx[keep]
    k = -2*P/R**2
    grad = (k*b**(P-1))[:, None]*w
    diag = k*b**(P-1)
    outer = -2*k*(P-1)/R**2*b**(P-2)
    curlcurl = (-2*diag[:, None]*AXIS+outer[:, None]*
                (w*w[:, :1]-(w*w).sum(axis=1)[:, None]*AXIS))
    return tuple(abs(idx).T), -np.cross(grad, AXIS), C*curlcurl


def sweep(n):
    # The same Green function is used independently on each parity.
    tests = {}
    for r in (.6, 1.):
        for i, d in enumerate(DIRECTIONS):
            for off in (-.5, 0, .5):
                tick = round(n*(r+off)/C)
                tests.setdefault(tick, []).append((r, i, d, off))
    rows, tails = {}, []
    seq = grid(n, max(tests)+1)
    earlier, now = next(seq), next(seq)
    for t, later in enumerate(seq, 1):
        for r, i, d, off in tests.get(t, []):
            idx, w1, w2 = weights(n, r, d)
            # Zero beyond the computational cube by finite propagation.
            hit = np.max(np.array(idx), axis=0) < len(now)
            idx = tuple(j[hit] for j in idx)
            ed = (later[idx]-earlier[idx])[:, None]*w1[hit]/2
            eb = now[idx][:, None]*w2[hit]/n
            field = np.array([ed.sum(axis=0), eb.sum(axis=0)])/n**5
            target = exact(r, d, t/n)
            if off == 0:
                # E for the two impulses, each at the same propagation age.
                rows[str((r, i))] = [np.linalg.norm(field-target)/np.linalg.norm(target),
                                      np.linalg.svd(field, compute_uv=False)[-1]]
            else:
                check(np.linalg.norm(target) == 0)
                tails.append(np.linalg.norm(field))
        earlier, now = now, later
    error, rank = np.asarray(list(rows.values())).T
    return dict(mesh=n, peak_error=np.round(error, 6).tolist(),
                minimum_singular=round(float(rank.min()), 6),
                off_shell=round(float(max(tails)), 6))


def raw():
    n = 8
    m = n**5
    limit = 12
    folded = list(grid(n, limit))
    side = 2*(limit+1)
    i = np.arange(-side//2, side//2)
    indices = np.ix_(abs(i), abs(i), abs(i))
    count = 0
    for phi, psi in [(1, 0), (0, 1), (1, 1), (-1, 1), (0, 0)]:
        def expected(t):
            first = folded[t][indices]
            second = folded[t-1][indices] if t else -folded[1][indices]
            return 8*m+phi*first+psi*second

        u, v = expected(0), expected(1)
        for t in range(2, limit+1):
            total = sum(np.roll(v, k, axis=j) for j in range(3) for k in (-1, 1))
            u, v = v, ((total+1)//3-u) % (16*m)
            check(v == expected(t))
            count += v.size
    return count




def fixed():
    # Single-step bound for centered alphabets and a traveling plane.
    for q in range(3, 10):
        for b in range(max(1, q-5), min(q-1, 5)):
            direct = {((x-b+1)//3+b) % q-b for x in range(q)}
            check(max(map(abs, direct)) <= 1)
            check(all((n+1)//3 == 0 for n in direct))
    arg = np.arange(-2, 6)
    def f(u):
        return np.where((u >= 0) & (u < 4), np.array([1, 2, 2, 1])[u % 4], 0)
    check((f(arg-2)+4*f(arg)+f(arg+2)+1)//3 == f(arg-1)+f(arg+1))
    widths = {}
    z = np.arange(-36, 36)[None, None, :]
    x = np.arange(8)[:, None, None]
    y = np.arange(8)[None, :, None]
    for base in (3, 4):
        for name in ("single", "slab", "mixed"):
            def start(t):
                if name == "single":
                    return np.where((x == 0) & (y == 0) & (z == 0) & (t == 1), 7, base)
                if name == "slab":
                    return np.where((z == 0) & (t == 1), 7, base)+0*x+0*y
                return np.where(z == 0, (3*x+2*y+2*x*y+3*t) % 8, base)
            u, v = start(0), start(1)
            reach = []
            for t in range(2, 56):
                total = sum(np.roll(v, k, axis=j) for j in range(3) for k in (-1, 1))
                u, v = v, ((total+1)//3-u) % 8
                current = int((abs(z)*(v != base)).max())
                check(current <= t//2)
                reach.append(current)
            check(reach[:2] == [1, 1] or reach[:2] == [1, 0])
            widths[str((base, name))] = max(reach)
    return widths


if __name__ == "__main__":
    data = [sweep(n) for n in [16, 24, 32, 40]]
    check(data[-1]["minimum_singular"] > .4)
    check(max(data[-1]["peak_error"]) < .045 and data[-1]["off_shell"] < .0006)
    check(max(data[-1]["peak_error"]) < max(data[0]["peak_error"]))
    print(json.dumps(dict(raw_sites=raw(), tests=data, fixed=fixed()), sort_keys=True))
