"""Direct isometries, Bell contractions and live inputs for RECORDS."""
import json
import numpy as np

rng = np.random.default_rng(2090)
tol = 4e-11


def check(a, b):
    if not np.max(np.abs(np.array(a)-b)) < tol:
        raise AssertionError((a, b))


def build(rs, t, release, tail):
    d, r = sum(rs), min(rs)
    labels = np.repeat(np.arange(len(rs)), rs)
    # Wire 0 designated. Use r in another sector when present.
    v = 1 if len(rs) == 1 else r
    cos, sin = np.cos(t), np.sin(t)
    V = np.zeros((len(rs), d, 2, d, 2))
    for j in range(d):
        V[labels[j], j, 0, j, 0] = 1.
    if tail:
        V[0, 0, 0, 0, 0] = V[0, v, 0, v, 0] = cos
        V[0, v, 0, 0, 0] = sin
        V[0, 0, 0, v, 0] = -sin
    else:
        bit = 0 if release else 1
        V[0, 0, 0, 0, 0] = V[0, v, bit, v, 1] = cos
        V[0, v, bit, 0, 0] = sin
        V[0, 0, 0, v, 1] = -sin
    # Extend the specified columns from unused computational output rows.
    a = V.reshape(-1, 2*d)
    missing = np.where(~np.any(a, axis=0))[0]
    rows = np.where(~np.any(a, axis=1))[0]
    a[rows[:len(missing)], missing] = 1
    check(a.T @ a, np.eye(2*d))
    return V, labels, v


def trial(seq, angles):
    k = max([i for i, rs in enumerate(seq) if len(rs) > 1], default=-1)
    # Full designated path. The returned lab label is classical each time.
    hist = {(): np.array([1., 0.])}
    d0 = sum(seq[0])
    live = np.zeros((d0, 2))
    live[0, 0] = 1.
    p = R = A = 1.
    S = []
    losses = []
    total = 0.
    for i, (rs, t) in enumerate(zip(seq, angles)):
        d = sum(rs)
        V, labels, v = build(rs, t, i == k, i > k)
        if i:
            live = np.zeros((d, 2))
            live[0] = last[0]
            live[v] = last[vprev]
        out = np.einsum("loujm,jm->lou", V, live)
        check(np.linalg.norm(out), 1.)
        check(np.linalg.norm(out[1:]), 0.)
        last = out[0]
        vprev = v
        check(sum(last[0]**2)+sum(last[v]**2), 1.)
        total += t
        check(sum(last[0]**2), np.cos(total)**2)
        # All successful classical histories, contracted on both wire indices.
        nxt = {}
        for h, mem in hist.items():
            if any(h):
                for b, r in enumerate(rs):
                    nxt[h+(b,)] = np.sqrt(r/d)*mem
            else:
                bell = np.einsum("loujm,m->louj", V, mem)/np.sqrt(d)
                for b, r in enumerate(rs):
                    ref = np.diag(labels == b)/np.sqrt(r)
                    nxt[h+(b,)] = np.einsum("ouj,oj->u", bell[b], ref)
        hist = nxt
        new_p = sum(a @ a for a in hist.values())
        S.append(d*R)
        R *= d/min(rs)
        c = 1-(1-np.cos(t))*(2 if i > k else 1)/min(rs)
        check(p-new_p, A*A*(1-c*c)/R)
        losses.append(max(0., p-new_p))
        A *= c
        p = new_p
    rho = last @ last.T
    rho[0, 0] -= 1
    distance = np.abs(np.linalg.eigvalsh(rho)).sum()/2
    check(distance, np.sin(total))
    if distance > np.sum(np.sqrt(np.array(S)*losses))+tol:
        raise AssertionError("angle")
    return 1-p, distance


def schedules():
    cases = 0
    tail = 0
    for n in range(1, 6):
        for index in range(64):
            k = int(rng.integers(-1, n)) if index % 2 else n-1
            seq = []
            for i in range(n):
                if i > k or (i < k and rng.integers(2)):
                    seq.append([int(rng.integers(2, 7))])
                else:
                    seq.append(sorted(map(int, rng.integers(1, 4, rng.integers(2, 4)))))
            ts = rng.random(n)
            ts *= (np.pi/2 if index % 8 == 0 else rng.random()*np.pi/2)/ts.sum()
            trial(seq, ts)
            cases += 1
            tail += int(k != n-1)
    for n in range(1, 11):
        loss, d = trial([[1, 1]]*n, [0.]*(n-1)+[np.pi/2])
        check(loss, 2.**(-n))
        check(d, 1.)
    return cases, tail


def marginal_trap():
    # Maximally mixed memoryless Z test followed by a fair bit or a private copy.
    a = np.eye(2)/2
    b = np.ones((2, 2))/4
    for i in (0, 1):
        check(a.sum(i), b.sum(i))
    check(np.abs(a-b).sum()/2, .5)
    for s in np.geomspace(1e-4, .99, 31):
        e = (np.eye(2)+s*np.diag([1., -1.]))/2
        k = np.diag(np.sqrt(np.diag(e)))
        check((np.trace(k)/np.sqrt(2))**2, (1+np.sqrt(1-s*s))/2)


if __name__ == '__main__':
    marginal_trap()
    n, tail = schedules()
    print(json.dumps(dict(seed=2090, schedules=n, trailing=tail, rare=10, weak=31,
                          tolerance=tol, passed=True), sort_keys=True))
