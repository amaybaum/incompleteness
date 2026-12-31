"""Independent matrix vs table checks for READERS.md. Inputs and outputs use signs."""
from itertools import product
import json
import numpy as np

rng = np.random.default_rng(1996)
I = np.eye(2)
Z = np.diag([1., -1.])
X = I[::-1]
axes = [Z, X]
indices = [0, 1]
signs = [1, -1]
words = list(product(signs, repeat=2))
root = np.sqrt(2.)
square = [(I + (a*Z+b*X)/root)/2 for a, b in words]
tol = 4e-12


def check(a, b):
    if not np.max(np.abs(np.array(a)-b)) < tol:
        raise AssertionError((a, b))


def read(states, ops, final, formula=None):
    scores = np.zeros(3)
    zscores = np.zeros(2)
    table = np.zeros((4, 2, 2, 2, 2))
    for rho in states:
        check(rho, rho.conj().T)
        check(rho.trace(), 1)
        if np.linalg.eigvalsh(rho).min() < -tol:
            raise AssertionError("state")
    for M in final:
        check(M, M.conj().T)
        if np.abs(np.linalg.eigvalsh(M)).max() > 1+tol:
            raise AssertionError("observable")
    for y, channel in enumerate(ops):
        check(sum(k.conj().T @ k for branch in channel for k in branch), I)
        for i, rho in enumerate(states):
            for b, branch in enumerate(channel):
                sub = sum(k @ rho @ k.conj().T for k in branch)
                for z, M in enumerate(final):
                    for c, t in enumerate(signs):
                        p = np.trace((I+t*M) @ sub)/2
                        check(p.imag, 0)
                        table[i, y, z, b, c] = p.real
    check(table.sum(axis=(3, 4)), 1)
    check(table[:, :, 0].sum(axis=-1), table[:, :, 1].sum(axis=-1))
    if np.min(table) < -tol:
        raise AssertionError("negative")
    for i, y, z, b, c in np.ndindex(table.shape):
        p = table[i, y, z, b, c]
        r, s, t = words[i], signs[b], signs[c]
        if formula:
            check(p, formula(r, s, t, y, z))
        if s == r[y]:
            scores[0] += p/16
            zscores[int(y == z)] += p/8
        if t == r[z]:
            scores[1 if z == y else 2] += p/8
    check(zscores, scores[0])
    first, same, cross = 4*scores-2
    if max(first**2+cross**2, same**2) > 2+tol:
        raise AssertionError(scores)
    # Old support, positive and negative reply conventions.
    t = np.linspace(0, np.pi/2, 101)
    aa, bb = np.cos(t), np.sin(t)
    if np.max(aa*abs(first) + bb*abs(same+cross)-root*(1+bb)) > tol:
        raise AssertionError("support")
    return scores, table


def cylinder(a, b, v):
    # v controls an independent sign on the transverse output.
    q = np.sqrt(1-a*a)
    c = v*q
    ops = []
    for y, M in enumerate(axes):
        pu, pd = (I+M)/2, (I-M)/2
        ops.append([])
        for s in signs:
            k = np.sqrt((1+s*a)/2)*pu + np.sqrt((1-s*a)/2)*pd
            ops[-1].append([np.sqrt((1+h*b)*(1+j*v)/4)
                            * (I if h == 1 else axes[1-y]) @ (I if j == 1 else M) @ k
                            for h, j in product(signs, repeat=2)])

    def formula(r, s, t, y, z):
        if y == z:
            return (1+s*t*a*b+(s*a+t*b)*r[y]/root)/4
        return (1+(s*a*r[y]+t*c*r[z])/root)/4
    scores, _ = read(square, ops, axes, formula)
    check(scores, .5+np.array([a, b, c])/(2*root))
    if b == v == 1:
        w = scores[0]
        check(np.mean(scores[1:]), (4+root+np.sqrt(max(0., 16*w*(1-w)-2)))/8
              if abs(a) < 1 else (4+root)/8)


def endpoints():
    for a, g in product([-1, 1], np.linspace(-1, 1, 17)):
        f = [Z, g*Z+np.sqrt(1-g*g)*X]
        ops = []
        for y, n in enumerate(f):
            ops.append([])
            for s in signs:
                j = (1+s*a)//2
                ops[-1].append([np.outer(np.linalg.eigh(n)[1][:, j],
                                         np.linalg.eigh(axes[y])[1][:, j])])
        scores, _ = read(square, ops, f, lambda r, s, t, y, z:
                         (1+s*a*r[y]/root)*(1+t*s*a*(1 if y == z else g))/4)
        check(scores, .5+np.array([a, 1, 0])/(2*root))
    for a, b in product(np.linspace(-1, 1, 5), repeat=2):
        bias = [a, b]
        ops = [[[np.sqrt((1+s*h)/2)*I] for s in signs] for h in bias]
        scores, _ = read(square, ops, axes, lambda r, s, t, y, z:
                         (1+s*bias[y])*(1+t*r[z]/root)/4)
        check(scores, .5+np.array([0, 1, 1])/(2*root))


def random_case():
    def draw(n):
        return rng.normal(size=(n, 2))+1j*rng.normal(size=(n, 2))
    states = []
    for _ in words:
        d = draw(2)
        rho = d @ d.conj().T
        states.append(rho/rho.trace())
    ops, final = [], []
    for y in indices:
        # QR isometry into 2 answers x 3 Kraus x 2 output components.
        ops.append(np.linalg.qr(draw(12))[0].reshape(2, 3, 2, 2))
        v = np.linalg.qr(draw(2))[0]
        final.append(v @ np.diag(rng.uniform(-1, 1, 2)) @ v.conj().T)
    read(states, ops, final)


def negative_controls():
    ops = [[[I], [0*I]]] * 2
    read(square, ops, axes)
    tests = [(square, ops, [2*X, Z], None),
             (square, [[[I], [I]]] * 2, axes, None),
             (square, ops, axes, lambda *args: .25)]
    for bad in [np.diag([2, -1]), I, np.array([[1, 1], [0, 0]])]:
        tests.append(([bad, *square[1:]], ops, axes, None))
    for args in tests:
        try:
            read(*args)
        except AssertionError:
            continue
        raise AssertionError("missed a deliberate fault")
    return len(tests)


if __name__ == "__main__":
    for eta, same, transverse in product(np.linspace(-1, 1, 41),
                                         np.linspace(-1, 1, 5), np.linspace(-1, 1, 5)):
        cylinder(eta, same, transverse)
    endpoints()
    for _ in range(512):
        random_case()
    print(json.dumps(dict(seed=1996, grid=1025, endpoints=59, random=512,
                          entries_per_case=64, support_angles=101, faults=negative_controls(), tolerance=tol,
                          passed=True), sort_keys=True))
