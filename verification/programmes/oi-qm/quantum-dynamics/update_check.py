"""Finite examples and sampled attacks on UPDATE, EXTENSIONS, and FROM-CELLS §5."""
from itertools import product
import json
import numpy as np

rng = np.random.default_rng(2003)
tol = 4.e-10
I = np.eye(2)
P, Q = np.diag([1, 0]), np.diag([0, 1])
X, Y, Z = I[::-1], np.array([[0, -1j], [1j, 0]]), P-Q
pauli = np.array([X, Y, Z])
kron = np.kron
eig = np.linalg.eigvalsh
dag = lambda a: a.conj().T


def check(x, y):
    if not np.max(np.abs(np.asarray(x)-y)) < tol:
        raise AssertionError((x, y))


def proj(x):
    return np.outer(x, x.conj())


def trace_distance(a):
    check(a, dag(a))
    return np.abs(eig(a)).sum()/2


def stats(B, w):
    # B_i supported in the i-th triple, all subnormalized.
    result = []
    for arr in [B, w]:
        for a in arr:
            check(a, dag(a))
            if eig(a).min() < -tol:
                raise AssertionError("nonpositive")
        check(np.trace(sum(arr)), 1)
    D = sum(trace_distance(a-b) for a, b in zip(w, B))
    T = sum(w)-sum(B)
    for i in (0, 1):
        ix = slice(3*i, 3*i+3)
        check(np.trace(B[i][ix, ix]), np.trace(B[i]))
        result.append((trace_distance(T[ix, ix]), np.trace(w[1-i][ix, ix]).real))
    e, l = np.sum(result, axis=0)
    bound = e+(l+np.sqrt(max(0., l*l+4*l*(1-e-l))))/2 if e+l < 1 else 1.
    if not D <= bound+tol:
        raise AssertionError((e, l, D, bound))
    return e, l, D, bound


def sharp(e, l):
    a, b, c = np.eye(6).reshape(2, 3, 6).transpose(1, 0, 2)
    B, w = [], []
    for i in (0, 1):
        if e+l <= 1:
            h = max(0., 1-e-l)
            B.append((h*proj(a[i])+(e+l)*proj(b[i]))/2)
            w.append((proj(np.sqrt(h)*a[i]+np.sqrt(l)*b[1-i])+e*proj(c[i]))/2)
        else:
            B.append(proj(b[i])/2)
            w.append(((1-l)*proj(c[i])+(1-e)*proj(b[1-i])+(e+l-1)*proj(c[1-i]))/2)
    E, L, D, bound = stats(B, w)
    check([E, L, D], [e, l, bound])


def normal(n):
    return rng.normal(size=(n, n))+1j*rng.normal(size=(n, n))


def density(n):
    d = normal(n)
    return d @ dag(d) / np.linalg.norm(d)**2


def random_case():
    p, t = rng.random(2)
    B = [p*kron(P, density(3)), (1-p)*kron(Q, density(3))]
    stats(B, [t*density(6), (1-t)*density(6)])
    # Check the block-erasure feedback identity in an arbitrary complex frame.
    u0, w = (np.linalg.qr(normal(2))[0] for _ in (0, 1))
    lam, phase = np.exp(2j*np.pi*rng.random(2))
    u1 = lam*u0 @ w @ Z @ dag(w)
    ready = w @ np.ones(2)/np.sqrt(2)
    u, v = u0 @ ready, u1 @ ready
    G = kron(P, u0)+kron(Q, u1)
    for i, s in enumerate([1, -1]):
        ket = (u+s*phase.conjugate()*v)/np.sqrt(2)
        first = kron(I, ket.conj()) @ G @ kron(I, ready[:, None])
        actual = G @ kron(first, w[:, i, None])
        check(actual, kron((P+lam*phase*Q)/np.sqrt(2), (u0 @ w[:, i])[:, None]))


def parity():
    even, odd = (np.eye(4)+kron(Z, Z))/2, (np.eye(4)-kron(Z, Z))/2
    rho = np.ones((4, 4))/4
    for p in [even, odd]:
        direct = p @ rho @ p
        fine = np.diag(np.diag(direct))
        for axis in (0, 1):
            check(np.trace((direct-fine).reshape(2, 2, 2, 2), axis1=axis, axis2=axis+2), 0)
        check(fine, (direct+kron(Z, I) @ direct @ kron(Z, I))/2)
        check(np.trace(kron(X, X) @ direct), .5)
        check(np.trace(kron(X, X) @ fine), 0)
        check(trace_distance(direct-fine), .25)
    for z in [0, *np.exp(2j*np.pi*np.arange(64)/64)]:
        state = np.array([[1, z], [np.conj(z), 1]])/2
        q = (1-np.trace(X @ state).real)/2
        check(trace_distance(state-(I+X)/2), abs(1-z)/2)
        if abs(z) > .5:
            check(q, abs(1-z)**2/4)


def extensions():
    tetra = [(I+np.einsum("k,kij->ij", v, pauli)/np.sqrt(3))/2
             for v in product([-1, 1], repeat=3) if np.prod(v) == 1]
    flip = np.eye(4)[[0, 2, 1, 3]]
    check(sum(kron(s.T, s.T) for s in tetra)/4, (np.eye(4)+flip)/6)
    check(sum(tetra)/2, I)
    for s in tetra:
        rho = sum(np.trace(a @ s)*a.T/2 for a in tetra)
        check(rho, (I+s.T)/3)
        check(np.trace(rho @ s.T), 2/3)
        check(trace_distance(rho-s.T), 1/3)
    bell = proj(I.ravel()/np.sqrt(2))
    check(eig(flip/2)[0], -.5)
    check(eig(flip/4+np.eye(4)/8)[0], -.125)
    for p in [1, .5]:
        t = -.5*p
        check(eig(t*bell+(1-t)*np.eye(4)/4)[0], (1+3*t)/4)
    count = 0
    for d in range(2, 9):
        gam = np.eye(d).ravel()
        for k in range(1, d):
            J = (k*np.eye(d*d)-proj(gam))/(k*d-1)
            check(np.trace(J.reshape(d, d, d, d), axis1=0, axis2=2), np.eye(d))
            for s in range(1, d+1):
                v = np.diag(np.arange(d)<s).ravel()/np.sqrt(s)
                check(v @ J @ v, (k-s)/(k*d-1))
                count += 1
    return count


if __name__ == "__main__":
    for e, l in product(np.linspace(0, 1, 51), repeat=2):
        sharp(e, l)
    for _ in range(512):
        random_case()
    parity()
    print(json.dumps(dict(seed=2003, grid=2601, random=512, kicks=1024,
                          parity_factors=65, tetrahedron=4, schmidt=extensions(),
                          tolerance=tol, passed=True), sort_keys=True))
