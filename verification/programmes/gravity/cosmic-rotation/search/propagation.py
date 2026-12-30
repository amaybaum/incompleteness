"""Bounded smooth source controls and exact finite-time staggered fields."""
import json
import numpy as np


def check(x):
    if not np.all(x):
        raise ArithmeticError("propagation check")


def nn(x):
    return sum(np.roll(x, j, k) for j in [-1, 1] for k in range(3))


def rounded(a, b, half):
    # Signed displacements about half in an alphabet of size 2*half.
    return ((nn(b)+1)//3 - a + half) % (2*half) - half


def pulse(n, m, err=0):
    h = 2*n
    xyz = np.ogrid[-h:h, -h:h, -h:h]
    r2 = sum(t*t for t in xyz)
    w = np.maximum(0, 1-4*r2/n**2)**6
    a = np.zeros(w.shape, dtype=np.int64)
    b = np.rint(m*w/n).astype(np.int64)
    b[h+1, h, h] += err
    for i in range(1, 2*n):
        a, b = b, rounded(a, b, 4*m)
    return b, r2


def controls():
    n = 12
    out = []
    for m in (4, n**2, n**4):
        b, r = pulse(n, m)
        shell = b[r == n*n]
        errors = []
        for err in [1, -1]:
            d = pulse(n, m, err)[0]-b
            errors.append([int(np.count_nonzero(d)), int(abs(d).max())])
        out.append([m, int(shell.min()), int(shell.max()), errors])
    check(out[-1][-1][0][0] == 743)
    return out


def spectrum(n):
    k = 2*np.pi*np.arange(n)/n
    a, b, c = np.meshgrid(k, k, k, indexing='ij')
    lap = 2*(3-np.cos(a)-np.cos(b)-np.cos(c))
    center = sum(np.sin(t)**2 for t in (a, b, c))
    dp = np.exp(1j*np.stack([a, b, c], axis=-1))-1
    dm = -np.conj(dp)
    frame = np.empty_like(dp)
    frame[..., 0] = 1
    frame[..., 1] = 2
    frame[..., 2] = 3 + dm[..., 0]
    first = np.cross(dm, frame)
    second = np.cross(dm, np.cross(dp, np.conj(frame)))
    check(abs(np.sum(np.conj(first)*second, axis=-1)) < 1e-10)
    check(abs(lap-np.sum(abs(dp)**2, axis=-1)) < 1e-10)
    active = (lap > 1e-10) & (lap < 12-1e-10)
    check(np.sum(abs(first[active])**2, axis=-1) > 1e-12)
    check(np.sum(abs(second[active])**2, axis=-1) > 1e-12)
    count = int(np.count_nonzero(abs(lap*(1-lap/12)-center) < 1e-10))
    check(count == 4*n-6)
    return [n, count, int(active.sum())]


def d(x, i, s):
    return s*(np.roll(x, -s, i)-x)


def grad(x, s):
    return np.stack([d(x, i, s) for i in range(3)])


def curl(x, s):
    return np.stack([d(x[(i+2)%3], (i+1)%3, s)-d(x[(i+1)%3], (i+2)%3, s)
                     for i in range(3)])


def div(x, s):
    return sum(d(x[i], i, s) for i in range(3))


def read(raw, even):
    # Suppress the common normalization and use unit mesh and length.
    def potential(x, s):
        for _ in range(3):
            x = 6*x + nn(x)
        return curl(np.stack([x, 2*x, 3*x-s*d(x, 0, -s)]), s)
    return potential(raw*even, -1), potential(raw*(~even), 1)


def protected():
    size, T = 24, 8
    x, y, z = np.indices((size,)*3)-size//2
    r2 = x*x+y*y+z*z
    phase = (x+3*y+5*z) % 12
    mask = (phase < 2).astype(np.int64)
    check(nn(mask) == 1)
    scale = 3**(T+1)
    b = scale*np.where((x+y+z) % 2 == 1, np.maximum(4-r2, 0),
                       np.maximum(6-r2, 0))
    a = 0*b
    half = 10**8
    err0 = mask*np.where(x % 3 == 0, 1, -1)
    err1 = mask*np.where(y % 4 == 0, -1, 1)
    da, db = a+err0, b+err1
    pots = []
    for i in range(T+2):
        check(abs(a) < half-1)
        check(a % 3 == 0)
        check(da-a == (err0, err1, -err0, -err1)[i % 4])
        clean = 3*((da+1)//3)
        check(clean == a)
        pots.append(read(clean, (x+y+z+i) % 2 == 0))
        if i < T:
            check(nn(b) % 3 == 0)
            check(3*(rounded(a, b, half)+a) == nn(b))
            bnext = rounded(a, b, half)
            dbnext = rounded(da, db, half)
        else:
            bnext = dbnext = 0*b
        a, b, da, db = b, bnext, db, dbnext
    fields = []
    for i in range(1, T+1):
        u, v = pots[i]
        E = u-pots[i+1][0]+curl(v, -1)
        B = curl(u, 1)+3*(v-pots[i-1][1])
        check(div(E, -1) == 0)
        check(div(B, 1) == 0)
        chi = (x+y*z+i)**2
        chi_next = (x+y*z+i+1)**2
        check(curl(u+grad(chi, 1), 1) == curl(u, 1))
        check((u+grad(chi, 1))-(pots[i+1][0]+grad(chi_next, 1)) -
              grad(chi-chi_next, 1)+curl(v, -1) == E)
        if fields:
            e, b0 = fields[-1]
            check(B-b0 == -curl(e, 1))
            check(3*(E-e) == curl(B, -1))
        fields.append((E, B))
    # At a clean update, two like errors meeting at one center create a new unit.
    bad = np.zeros_like(x)
    bad[1, 0, 0] = bad[0, 1, 0] = 1
    check(rounded(0*x, bad, half)[0, 0, 0] == 1)
    peak = int(max(abs(f).max() for pair in fields for f in pair))
    check(peak > 0)
    return dict(cells=size**3, errors_per_slice=int(mask.sum()),
                field_steps=T-1, peak_unscaled=peak)


def radial(n):
    # Octant reflection, hence periodic extension to 4*n sites on each axis.
    h, m = 2*n, n**7
    xyz = np.ogrid[:h+1, :h+1, :h+1]
    r2 = sum(t*t for t in xyz)
    w = np.maximum(0, 1-4*r2/n**2)**6
    a = np.zeros(w.shape, dtype=np.int64)
    b = np.rint(m*w/n).astype(np.int64)
    for _ in range(1, h):
        c = np.pad(b, 1, mode='reflect')
        s = (c[:-2, 1:-1, 1:-1]+c[2:, 1:-1, 1:-1]+c[1:-1, :-2, 1:-1]
             + c[1:-1, 2:, 1:-1]+c[1:-1, 1:-1, :-2]+c[1:-1, 1:-1, 2:])
        a, b = b, (s+1)//3-a
        check(abs(b) < 4*m)
    if n == 12:
        check(b[:-1, :-1, :-1] == pulse(n, m)[0][h:, h:, h:])
    return [n, m, int(b[n, 0, 0]), int(b[n//3, 2*n//3, 2*n//3])]


def dense():
    T, L = 8, 9
    K = (2*L+1)**2*(2*L+L*L)
    spacing = 2*K+1
    x, y, z = np.indices((24,)*3)-12
    a = 0*x
    b = np.maximum(5-x*x-y*y-z*z, 0)*3**T*spacing
    half = 10**12
    def noise(i):
        return np.where((x+5*y+2*z+i*(y+4)) % 11 < 6, 1, -1)
    da, db = a+noise(0), b+noise(1)
    peak = 0
    for j in range(2, T+2):
        check(nn(b) % 3 == 0)
        a, b = b, nn(b)//3-a
        da, db = db, rounded(da, db, half)+noise(j)
        check(abs(b) < half-K)
        check(spacing*((db+K)//spacing) == b)
        peak = max(peak, int(abs(db-b).max()))
    return [spacing, K, peak]


def run():
    return dict(radial=controls(), fourier=[spectrum(n) for n in (8, 12, 16, 20)],
                exact=protected(), dense=dense(),
                smooth=[radial(n) for n in (12, 24, 36)])


if __name__ == '__main__':
    print(json.dumps(run(), sort_keys=True))
