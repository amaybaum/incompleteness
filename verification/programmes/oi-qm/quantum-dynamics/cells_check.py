"""Numerical controls for FROM-CELLS. Run with Python 3 and NumPy, one BLAS thread."""
import itertools
import json

import numpy as np

rng = np.random.default_rng(2088)
idt, x, y, z = (np.eye(2), np.array([[0, 1], [1, 0]]),
                np.array([[0, -1j], [1j, 0]]), np.diag([1, -1]))
basis = [np.kron(a, b) for a, b in itertools.product([idt, x, y, z], repeat=2)]
kron = np.kron
dag = lambda a: a.conj().T
tol = 2e-12


def check(a, b):
    if not np.max(np.abs(a - b)) < tol:
        raise AssertionError((a, b))


def unitary():
    return np.linalg.qr(rng.normal(size=(2, 2)) + 1j*rng.normal(size=(2, 2)))[0]


def ket(v):
    return np.outer(v, v.conj())


def record():
    # Nonstandard offsets, eigendirections and phases. Avoid real-only tests.
    s, u, w = unitary(), unitary(), unitary()
    lam = np.exp(2j*np.pi*rng.random())
    p, q = ket(s[:, 0]), ket(s[:, 1])
    plus, minus = w[:, 0], w[:, 1]
    v = lam * w @ z @ dag(w)
    g = kron(p, u) + kron(q, u @ v)
    check(dag(g) @ g, np.eye(4))
    ready = (plus + minus) / np.sqrt(2)
    t = u @ ready
    check(np.vdot(t, u @ v @ ready), 0)
    # Both unnormalized branches on a basis of input amplitudes.
    for j, proj in enumerate((p, q)):
        a = t if j == 0 else u @ v @ ready
        check(kron(idt, a.conj()) @ g @ kron(idt, ready[:, None]), proj)
    # Wire order control, target 1, target 2. Test the entire isometry.
    swap = np.eye(4)[[0, 2, 1, 3]]
    perm = kron(idt, swap)
    total = perm @ kron(dag(g), idt) @ perm @ kron(g, idt)
    ins = kron(plus, u @ minus)
    outs = kron(u @ plus, minus)
    check(total @ kron(idt, ins[:, None]), kron(p-q, outs[:, None]))
    # Reusing the same eigenvalue for the inverse would erase the phase.
    wrong = kron(plus, u @ plus)
    check(total @ kron(idt, wrong[:, None]), kron(idt, kron(u @ plus, plus)[:, None]))
    check(np.linalg.norm(p-q-idt), 2.)
    cz = kron(np.diag([1, lam.conjugate()]) @ dag(s),
              dag(w) @ dag(u)) @ g @ kron(s, w)
    check(cz, np.diag([1, 1, 1, -1]))


def superop(fn):
    return np.array([[np.trace(a @ fn(b))/4 for b in basis] for a in basis])


def witness():
    dep = superop(lambda a: (4*np.trace(a)*np.eye(4)-a)/15)
    mix = superop(lambda a: sum(p @ a @ p for p in basis[1:])/15)
    check(dep, mix)
    check(dep, np.diag([1] + [-1/15]*15))
    sign, logsize = np.linalg.slogdet(dep)
    check(sign, -1)
    check(logsize, -15*np.log(15))
    # Negative one-cell determinant becomes positive after extension.
    local = superop(lambda a: sum(p @ a @ p for p in basis[4::4])/3)
    check(np.linalg.slogdet(local)[0], 1)
    flip = np.eye(4)[[0, 2, 1, 3]]
    def partial(a):
        return a.reshape(2, 2, 2, 2).transpose(2, 1, 0, 3).reshape(4, 4)
    bell = ket(np.array([1, 0, 0, 1])/np.sqrt(2))
    check(partial(bell), flip/2)
    check(np.linalg.eigvalsh(partial(bell)), np.array([-.5, .5, .5, .5]))


if __name__ == "__main__":
    for _ in range(512):
        record()
    witness()
    print(json.dumps(dict(seed=2088, recorders=512, basis=16, mixed_paulis=15,
                          tolerance=tol, passed=True), sort_keys=True))
