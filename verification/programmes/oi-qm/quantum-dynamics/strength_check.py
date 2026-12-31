"""Matrix checks of the measured-sharpness theorem. No external data."""
import itertools
import json
import numpy as np

tol = 4e-11
I = np.eye(2)
Z, X = np.diag([1., -1.]), I[::-1]
Y = np.array([[0., -1j], [1j, 0.]])
tau = np.array([Z, X, Y])
e = np.eye(2)
words = list(itertools.product((1, -1), repeat=2))
square = [np.array(v)/np.sqrt(2.) for v in words]
rng = np.random.default_rng(2089)


def check(a, b):
    if not np.max(np.abs(np.array(a)-b)) < tol:
        raise AssertionError((a, b))


def observable(t):
    return sum(w*s for w, s in zip(t, tau))


def roots(n, eta):
    return [sum(np.sqrt((1+s*b*eta)/2)*(I+b*observable(n))/2 for b in (1, -1))
            for s in (1, -1)]


def run(ops, fs, source):
    q = 0.
    table = np.zeros((4, 2, 2, 2, 2))
    for f in fs:
        check(f, f.conj().T)
        if np.max(np.abs(np.linalg.eigvalsh(f))) > 1+tol:
            raise AssertionError("meter")
    for y, channel in enumerate(ops):
        pos, neg = [sum(k.conj().T @ k for k in branch) for branch in channel]
        check(pos+neg, I)
        v = np.array([np.trace((pos-neg) @ t)/2 for t in tau])
        check(v.imag, 0)
        q += v.real @ v.real
        for i, vec in enumerate(source):
            rho = (I+observable(vec))/2
            check(np.trace(rho), 1)
            if np.min(np.linalg.eigvalsh(rho)) < -tol:
                raise AssertionError("source")
            for b, branch in enumerate(channel):
                sub = sum(k @ rho @ k.conj().T for k in branch)
                for z, f in enumerate(fs):
                    p = np.trace(sub @ (I+f))/2
                    check(p.imag, 0)
                    table[i, y, z, b] = [p.real, np.trace(sub).real-p.real]
    if table.min() < -tol:
        raise AssertionError("branch")
    check(table.sum(axis=(3, 4)), 1)
    check(table[:, :, 0].sum(axis=3), table[:, :, 1].sum(axis=3))
    scores = np.zeros(3)
    for i, y, z, b, c in np.ndindex(table.shape):
        p = table[i, y, z, b, c]
        if (-1)**b == words[i][y]:
            scores[0] += p/16
        if (-1)**c == words[i][z]:
            scores[1 if y == z else 2] += p/8
    B, S, D = 4*scores-2
    if max(B*B-q, S*S-2, B*B+D*D-2, S*S+D*D+q-4, q-2) > tol:
        raise AssertionError((B, S, D, q))
    return np.array([B, S, D, q])


def examples():
    tests = [
        (np.sqrt(3)/2, [np.array([np.sqrt(5), 1])/np.sqrt(6),
                         np.array([9, np.sqrt(5)])/np.sqrt(86)],
         square, [np.sqrt(5)/8, np.sqrt(43)/24]),
        (np.sqrt(8)/3, [np.array([3, 1])/np.sqrt(10), np.array([7, 3])/np.sqrt(58)],
         [e[0], e[1], -e[1], -e[0]], [2/(3*np.sqrt(5)), np.sqrt(58)/30])]
    result = []
    for eta, (n, f), source, exact in tests:
        ns = [n, n[::-1]] if source is square else [n, n*[1, -1]]
        fs = [f, f[::-1]] if source is square else [f, f*[1, -1]]
        B, S, D, q = run([[[k] for k in roots(a, eta)] for a in ns],
                         list(map(observable, fs)), source)
        WB, WC = .5+np.array([B/4, (S+D)/8])
        cap = .5+(1+np.sqrt(1-eta**2))/(4*np.sqrt(2))
        check(q, 2*eta**2)
        check([WB, WC], .5+np.array(exact))
        if min(WB, WC) <= .75 or WC <= cap:
            raise AssertionError("counterexample")
        result.append([float(k) for k in [eta, WB, WC, cap]])
    return result


def corners():
    count = 0
    for eta, c in itertools.product(np.linspace(0, 1, 13), repeat=2):
        n = np.array([c, np.sqrt(1-c*c)])
        q = np.sqrt(1-eta*eta)
        T = q*I+(1-q)*np.outer(n, n)
        a, b = np.linalg.norm(T, axis=0)
        f = [T[:, i]/s if s else e[i] for i, s in enumerate((a, b))]
        # Plane reflection swapping the two normalized directions after
        # a coordinate swap. Each reflection is a physical Pauli half turn.
        unitary = observable((f[0]+f[1])/np.linalg.norm(f[0]+f[1])) @ ((Z+X)/np.sqrt(2))
        for j, k, l in itertools.product((1, -1), repeat=3):
            fs = [k*observable(f[0]), l*observable(f[1])]
            turns = [I, (I if k == l else Y) @ unitary]
            ops = [[[turns[y] @ op] for op in roots(n[::1-2*y], eta)[::j]]
                   for y in range(2)]
            measured = run(ops, fs, square)
            check(measured[:3], np.sqrt(2)*np.array([j*eta*c, k*a, l*b]))
            check(measured[-1], 2*eta*eta)
            count += 1
    return count


def rand_iso(n):
    return np.linalg.qr(rng.normal(size=(n, 2))+1j*rng.normal(size=(n, 2)))[0]


def random_case():
    ops = [rand_iso(12).reshape((2, 3, 2, 2)) for _ in range(2)]
    fs = [2*a.conj().T @ a-I for a in (rand_iso(4)[:2], rand_iso(4)[:2])]
    vs = rng.normal(size=(4, 3))
    vs /= np.linalg.norm(vs, axis=1)[:, None]
    run(ops, fs, vs*rng.random((4, 1)))


def overlap():
    # Validate Gram alignment and the trace optimum on the active plane.
    count = rectangles = 0
    for x, h in itertools.product(np.linspace(0, 1, 33), repeat=2):
        q = np.sqrt(1-x)
        radius = np.hypot(x*h, 2*q)
        delta = x*h/radius if radius else 0.
        N = np.diag(np.sqrt(np.array([1+delta, 1-delta])/2))
        values = []
        n = np.sqrt(np.array([1+h, 1-h])/2)
        for axis in (n, n*[1, -1]):
            D = q*I+(1-q)*np.outer(axis, axis)
            # A planar orthogonal maximizer extends to a proper 3D rotation.
            u, s, v = np.linalg.svd(N @ D)
            turn = u @ v
            check(turn @ turn.T, I)
            values.append(np.trace(N.T @ turn @ D))
            check(values[-1], np.sum(s))
        check(values[0], values[1])
        check(2*np.mean(values)**2, 2-x+radius)
        # Real apparatus with a pair of opposite rotations. At the two
        # rectangle corners the same meters read both first settings.
        a, b, d = q+(1-q)*n[0]**2, (1-q)*n[0]*n[1], q+(1-q)*n[1]**2
        mat = np.array([[a*a+d*d, b*(a-d)], [b*(a-d), 2*b*b]])
        eigs, axes = np.linalg.eigh(mat)
        check(eigs[-1], (2-x+radius)/2)
        if int(round(32*x)) % 4 == 0 and int(round(32*h)) % 4 == 0:
            cs, sn = axes[:, -1]
            angle = np.arctan2(sn, cs)
            rotations = [np.cos(angle/2)*I + s*1j*np.sin(angle/2)*Y for s in (1, -1)]
            ops = [[[r @ op] for op in roots(axis, np.sqrt(x))]
                   for r, axis in zip(rotations, (n, n*[1, -1]))]
            M = np.diag([a*cs+b*sn, d*cs-b*sn])
            basis = (Z+X)/np.sqrt(2)
            for sign in (1, -1):
                source = [sign*basis @ r for r in square]
                fs = [observable(np.sqrt(2)*M @ (sign*u)/values[0]) for u in basis]
                B, S, D, Q = run(ops, fs, source)
                check([B, (S+D)/2, Q], [sign*np.sqrt(x)*n.sum(), values[0], 2*x])
                rectangles += 1
        count += 1
    return count, rectangles


if __name__ == '__main__':
    cases = examples()
    for _ in range(256):
        random_case()
    planes, rectangles = overlap()
    print(json.dumps(dict(seed=2089, tolerance=tol, counterexamples=cases,
                          corners=corners(), overlap=planes, rectangles=rectangles,
                          random=256, passed=True), sort_keys=True))
