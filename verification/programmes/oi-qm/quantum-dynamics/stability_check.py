"""Numerical controls for STABILITY. No maximization by a finite sample is assumed."""
import json
import numpy as np

rng = np.random.default_rng(1216)
tol = 5.e-10
tau = (np.sqrt(5.)-1)/2
I = np.eye(2)
zero, one = I[:, 0], I[:, 1]
dag = lambda a: a.conj().T
ket = lambda a, b: np.outer(a, b.conj())


def check(a, b):
    if not np.max(np.abs(np.asarray(a)-b)) < tol:
        raise AssertionError((a, b))


def le(x, y):
    if not x <= y+tol:
        raise AssertionError((x, y))


def h(t):
    if t <= .5:
        return 2*np.sqrt(1-t*t)
    if t <= tau:
        return np.sqrt((1+t)/t)
    return 1+np.sqrt(1-t)


def matrix(n, m):
    return rng.normal(size=(n, m))+1j*rng.normal(size=(n, m))


def unitary(n, strength):
    a = matrix(n, n)
    vals, u = np.linalg.eigh(a+dag(a))
    return (u*np.exp(1j*strength*vals)) @ dag(u)


def distance(a):
    check(a, dag(a))
    return np.abs(np.linalg.eigvalsh(a)).sum()/2


def witness(t, d):
    if t <= .5:
        a = np.sqrt(1-t*t)
        k = [np.array([[a, -t], [t, a]]), 0*I]
        probe = zero
    elif t <= tau:
        c = np.sqrt(t+t*t)
        s = np.sqrt(max(0., 1-c*c))
        v, z = np.array([c, s]), np.array([-s, c])
        b = (1-t)/t
        k = [ket(one, z)+b*ket(zero, v), np.sqrt(1-b*b)*ket(z, v)]
        probe = zero
    else:
        k = [np.diag([1, np.sqrt(1-t)]), np.sqrt(t)*ket(zero, one)]
        probe = one
    blocks = [np.eye(d), np.zeros((d, d))]
    for a, b in zip(blocks, k):
        a[:2, :2] = b
    check(sum(dag(a) @ a for a in blocks), np.eye(d))
    check(sum(abs(np.trace(a))**2 for a in blocks), (d-2+h(t))**2)
    delta = ket(probe, probe)-sum(ket(a @ probe, a @ probe) for a in k)
    check(distance(delta), t)


def sample_channel(d):
    if rng.integers(2):
        ks = np.linalg.qr(matrix(3*d, d))[0].reshape(3, d, d)
    else:
        ks = [unitary(d, 10**rng.uniform(-3, 0))]
    check(sum(dag(a) @ a for a in ks), np.eye(d))
    v = matrix(d, d)
    v = v.ravel()/np.linalg.norm(v)
    w = [np.kron(k, np.eye(d)) @ v for k in ks]
    t = distance(ket(v, v)-sum(ket(x, x) for x in w))
    le(np.sqrt(sum(abs(np.trace(a))**2 for a in ks)), d-2+h(min(t, 1.)))


def process(n):
    # Fresh Bell probes retained together, and a separate coherent tester on the same law.
    # Wire and persistent private memory are both qubits. The tester has a further qubit.
    strength = 10**rng.uniform(-4, .1)
    v = matrix(4, 1).ravel()
    ideal = v/np.linalg.norm(v)
    psi = np.outer(ideal, zero)
    omega = zero[None, :].astype(complex)
    m = zero
    env = ket(zero, zero)
    p, cost, failures = 1., 0., 0.
    for _ in range(n):
        g = unitary(4, strength).reshape(2, 2, 2, 2)  # out, new memory, in, old memory
        T = np.einsum("jbja->ba", g)/2
        delta = 1-np.trace(T @ env @ dag(T)).real
        failures += delta
        env = np.einsum("obia,ac,odic->bd", g, env, g.conj())/2
        check(np.trace(env), 1)
        omega = (np.einsum("pa,obia->poib", omega, g)/np.sqrt(2)).reshape(-1, 2)
        check(omega.T @ omega.conj(), env)
        next_m = T @ m
        residual = np.einsum("obia,a->obi", g, m)-np.einsum("oi,b->obi", I, next_m)
        next_p = np.linalg.norm(next_m)**2
        check(np.linalg.norm(residual)**2, 2*(p-next_p))
        le(p-next_p, delta)
        cost += np.linalg.norm(residual)
        p, m = next_p, next_m
        psi = np.einsum("obia,ira->orb", g, psi.reshape(2, 2, 2)).reshape(4, 2)
        controller = unitary(4, 1.)
        ideal, psi = controller @ ideal, controller @ psi
        le(np.linalg.norm(psi-np.outer(ideal, m)), cost)
    bell = I.ravel()/np.sqrt(2)
    bra = np.array([1.])
    for _ in range(n):
        bra = np.kron(bra, bell)
    check(bra @ omega, m)
    dist = distance(psi @ dag(psi)-ket(ideal, ideal))
    le(dist, cost)
    le(cost**2, 2*n*(1-p))
    le(1-p, failures)
    if p > 0:
        le(dist**2, 1-max(0., 1+p-cost**2)**2/(4*p))
        scale = -2*n*np.log(min(1., p))
        le(dist, np.sqrt(scale/2)+1.5*scale)


def reference(d, rank):
    phi = np.diag(np.arange(d)<rank).ravel()/np.sqrt(rank)
    r = ket(phi, phi).reshape(d, d, d, d)
    tr = r.transpose(2, 1, 0, 3).reshape(d*d, d*d)
    check(distance(np.kron(tr, np.diag([1, -1]))/d), rank/d)


if __name__ == "__main__":
    for d in (2, 3, 5, 8):
        for t in [*np.linspace(0, 1, 401), tau]:
            witness(t, d)
        for _ in range(80):
            sample_channel(d)
    for d in range(2, 9):
        for k in range(1, d+1):
            reference(d, k)
    for n in range(1, 6):
        for _ in range(80):
            process(n)
    for n in [1, 2, 5, 12]:
        angles = np.full(n, 1.e-4)
        F = np.prod(np.cos(angles)**2)
        ratio = np.sin(angles.sum())**2/(2*n*(1-F))
        le(abs(ratio-.5), 1.e-6)
    print(json.dumps(dict(seed=1216, attaining=1608, sample=320, schmidt=35,
                          memory=400, leading=4, tolerance=tol, passed=True), sort_keys=True))
