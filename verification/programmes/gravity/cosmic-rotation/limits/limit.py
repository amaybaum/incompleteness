"""Rounded scalar lattice, two Hertz potentials, one fixed field map. Requires NumPy."""
from itertools import product
import json
import numpy as np

C = 1/np.sqrt(3)
LENGTH = 1/(6*np.pi)
T = 1/4
CARRIERS = ((3, 0, 0), (2, 2, 0), (2, 2, 2), (2, 2, 1))


def check(value):
    if not value:
        raise ArithmeticError("packet control failed")


def target(m, n):
    modes = np.array(list(product(range(-2, 3), repeat=3)))
    w = np.prod(np.array([1, 4, 6, 4, 1])[modes+2]/16, axis=1)
    k = 2*np.pi*(modes+m)
    omega = C*np.sqrt(np.sum(k*k, axis=1))
    shape = (n,)*3

    def synth(a):
        f = np.zeros(shape, dtype=complex)
        f[tuple((modes+m).T)] = a
        return np.fft.ifftn(f, norm="forward")

    def initial(t):
        return synth(w*np.exp(-1j*t*omega))

    # Complex atoms, physical fields are the real parts. psi uses the -i multiple.
    a = np.stack((np.ones(len(k)), 1j*LENGTH*k[:, 0], np.zeros(len(k))), axis=-1)
    g = 1j*np.cross(k, a)
    j = 1j*np.cross(k, a.conj())
    e = 1j*omega[:, None]*g + C*np.cross(k, j)
    b = 1j*np.cross(k, g) - omega[:, None]*j/C
    check(np.max(abs(np.cross(k, e)-omega[:, None]*b)) < 1e-9)
    check(np.all(np.linalg.norm(g, axis=1)[omega > 0] > 0))
    wt = w*np.exp(-1j*T*omega)
    fields = [synth(wt*v).real.copy() for v in np.hstack((e, C*b)).T]
    return initial(0), initial(1/n), fields


def evolve(m, n):
    a, b, truth = target(m, n)
    parity = sum(np.ogrid[:n, :n, :n]) % 2
    scale = n**6
    q = 8*scale
    mid = q//2
    t0 = n//4
    left = np.where(parity, a.imag-2, a.real+2)
    right = np.where(parity, b.real+2, b.imag-2)
    x = np.rint(scale*left).astype(np.int64)+mid
    y = np.rint(scale*right).astype(np.int64)+mid
    del a, b
    check(min(x.min(), y.min()) >= 0 and max(x.max(), y.max()) < q)
    near = lambda f: sum(np.roll(f, s, axis=i) for i in range(3) for s in (-1, 1))
    frames, linear = {}, {}
    for t in range(2, t0+3):
        z = (near(y)+1)//3 - x
        check(z.min() >= 0 and z.max() < q)
        x, y = y, z % q
        left, right = right, near(right)/3-left
        check(np.array_equal(y < mid, ((parity+t) % 2).astype(bool)))
        check(np.min(abs(y-mid)) > 0)
        check(np.array_equal(right < 0, y < mid))
        if t >= t0-2:
            frames[t-t0] = (y-mid)/scale
            linear[t-t0] = right

    def grad(f, i):
        return n/2*(np.roll(f, -1, axis=i)-np.roll(f, 1, axis=i))

    def curl(f):
        return [grad(f[(i+2) % 3], (i+1) % 3)-grad(f[(i+1) % 3], (i+2) % 3)
                for i in range(3)]

    def extract(t, swap):
        raw = frames[t]
        f = raw-2*np.sign(raw)
        across = (np.roll(f, 1, axis=0)+np.roll(f, -1, axis=0))/2
        odd = (raw < 0) ^ bool(swap)
        phi = np.where(odd, across, f)
        psi = np.where(odd, f, across)
        return phi, psi

    def potentials(t, swap):
        p, s = extract(t, swap)
        zero = np.zeros_like(p)
        return curl((p, LENGTH*grad(p, 0), zero)), curl((s, -LENGTH*grad(s, 0), zero))

    def fields(t, swap):
        a, b = potentials(t, swap)
        a1, b1 = potentials(t+1, swap)
        a0, b0 = potentials(t-1, swap)
        e = [C*z-(u-v)*n/2 for z, u, v in zip(curl(b), a1, a0)]
        cb = [C*z+(u-v)*n/2 for z, u, v in zip(curl(a), b1, b0)]
        return e+cb

    field = fields(0, 0)
    wrong = fields(0, 1)
    norm = lambda f: np.sqrt(sum(np.mean(v*v) for v in f))
    rel = lambda f: norm([a-b for a, b in zip(f, truth)])/norm(truth)
    diff = [n/2*(a-b) for a, b in zip(fields(1, 0), fields(-1, 0))]
    rhs = [C*f for f in curl(field[3:])] + [-C*f for f in curl(field[:3])]
    balance = norm([a-b for a, b in zip(diff, rhs)])*T/norm(truth)
    div = [sum(grad(field[j+i], i) for i in range(3)) for j in (0, 3)]
    check(norm(div)*T/norm(truth) < 1e-10)
    frames = linear
    rounding = norm([a-b for a, b in zip(field, fields(0, 0))])/norm(truth)
    check(rounding < 0.0001)
    return [round(float(v), 4) for v in (rel(field), balance, rel(wrong))]


def main():
    data = {}
    for m in CARRIERS:
        rows = [evolve(m, n) for n in (24, 48, 72)]
        check(all(rows[0][j] > rows[1][j] > rows[2][j] for j in (0, 1)))
        check(rows[2][2] > rows[2][0])
        data[str(m)] = rows
    print(json.dumps(data, sort_keys=True))


if __name__ == "__main__":
    main()
