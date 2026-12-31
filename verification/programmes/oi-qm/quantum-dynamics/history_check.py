"""Exact masks and numerical temporal, feed-forward and gate controls."""
from fractions import Fraction
from itertools import product
from math import comb
import json
import numpy as np

I = np.eye(2)
P, Q = np.diag([1, 0]), np.diag([0, 1])
X = I[::-1]
H = np.array([[1., 1.], [1., -1.]])/np.sqrt(2)
z0, plus, minus = I[:, 0], H[:, 0], H[:, 1]
X4 = np.kron(X, I)
pi = np.pi
rng = np.random.default_rng(1995)
tol = 2.e-11


def check(a, b):
    if not np.max(np.abs(np.array(a)-b)) < tol:
        raise AssertionError((a, b))


def proj(v):
    return np.outer(v, v.conj())


def R(t):
    return np.array([[np.cos(t), -np.sin(t)], [np.sin(t), np.cos(t)]])


def Z(a):
    return np.diag([1, np.exp(1j*a)])


def gate(a, t):
    return np.kron(P, I)+np.exp(1j*a)*np.kron(Q, R(t))


def channel(U):
    return np.kron(U, U.conj())


def once(a, t):
    c = np.cos(t)
    psi = gate(a, t) @ np.kron(plus, z0)
    markers = [z0, R(t) @ z0]
    check(np.linalg.norm(psi), 1)
    check(np.linalg.eigvalsh(proj(markers[0])-proj(markers[1])), np.sin(t)*np.array([-1, 1]))
    weights = []
    for x, arm in [(1, plus), (-1, minus)]:
        m = np.kron(arm, I) @ psi
        check(np.vdot(m, m), (1+x*c*np.cos(a))/2)
        for v in (1, -1):
            # Half-angle vectors also give a basis at zero marking.
            erase = R(t/2) @ (z0 if v == 1 else I[:, 1])
            p = abs(np.vdot(erase, m))**2
            check(p, (1+v*c)*(1+x*v*np.cos(a))/4)
            weights.append(p)
    check(sum(weights), 1)
    check(gate(0, -t) @ psi, np.kron(Z(a) @ plus, z0))


def echo(a, t):
    offsets = [0, pi/2, pi, 3*pi/2]
    for b in (0, pi):
        single, pair = 0, 0
        for r in offsets:
            u, v = gate(a+r, t), gate(a+r+b, t)
            single += channel(v)/4
            pair += channel(v @ u)/4
            total = v @ X4 @ u
            check(total, np.exp(1j*(a+r))*np.kron(Z(b) @ X, R(t)))
            check(np.linalg.norm(np.kron(minus, I) @ total @ np.kron(plus, z0))**2,
                  int(b != 0))
        # Full channel matrices, all path-marker input matrix units.
        dephase = (channel(np.kron(P, I))+channel(np.kron(Q, I)))
        check(single, dephase @ channel(gate(a, t)))
        check(pair, dephase @ channel(gate(2*a, 2*t)))


def repeated(t, n):
    total, tv = 0., 0.
    for signs in product([-1, 1], repeat=n):
        m = z0
        for x in signs:
            m = (I+1j*x*R(t)) @ m/2
        p = np.linalg.norm(m)**2
        p2 = sum(np.prod([(1+x*np.cos(pi/2-y*t))/2 for x in signs]) for y in [-1, 1])/2
        check(p, p2)
        total += p
        tv += abs(p-2.**(-n))/2
    check(total, 1)
    if n == 2:
        check(tv, np.sin(t)**2/2)
    if t == pi/2:
        check(tv, 1-2.**(1-n))
    return 2**n


def sign_controls():
    # For all complex balanced transfer frames W = D_L H D_R.
    l, r = [Z(a) for a in 2*pi*rng.random(2)]
    w = l @ H @ r
    for j in [0, 1]:
        branch = l.conj().T @ w @ Z(pi*j) @ r.conj().T
        check(branch, np.linalg.matrix_power(X, j) @ H)
    k = rng.integers(1, 8)
    z = (1+1j*3**k)/(1-1j*3**k)
    p = 1/(1-z.real)
    t = np.sqrt([1-p, p])
    A = np.column_stack((t, np.diag([1, z]) @ t))
    B = np.column_stack((t, -np.diag([1, z.conjugate()]) @ t))
    check(A.conj().T @ A, B.conj().T @ B)
    check(np.diag(B[0]), t[0]*(P-Q))
    check(np.diag([1, z]) @ np.diag(B[1]), t[1]*(P-Q))


if __name__ == "__main__":
    results = []
    for n in [1, 2]:
        results.append(sum((-1)**(3-k)*comb(3, k)*Fraction(k, 3)**(2*n) for k in range(4)))
    if results != [0, Fraction(4, 9)]:
        raise AssertionError(results)
    angles = np.linspace(0, pi/2, 17)
    for angle, phase in product(angles, np.linspace(-pi, pi, 33)):
        once(phase, angle)
        echo(phase, angle)
    strings = sum(repeated(t, n) for t in angles for n in range(1, 8))
    for _ in range(256):
        sign_controls()
    print(json.dumps(dict(seed=1995, settings=561, echo_words=4488, strings=strings,
                          masks=list(map(str, results)), transfer=256, tolerance=tol,
                          passed=True), sort_keys=True))
