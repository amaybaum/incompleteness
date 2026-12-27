# Plan section 7(ii): the matrices M_t, N_t of the wave rule (alphabet ZMod 2, alpha = 1) on the
# torus (Z/L)^d, phase space (prev, cur) per site, one step (p, c) -> (c, F(c) - p) with
# F(c)_i = sum of c over the 2d axis neighbours (with multiplicity). Holder region H, target T,
# environment = the rest. M_t maps the target's initial phase space to the holder's state at t,
# N_t maps the environment's. Over ZMod 2, LIN-REC says the robustly recordable part of the
# target at t has dimension r_t = rank[M_t | N_t] - rank N_t. Exact GF(2) arithmetic (integers as
# bit vectors); deterministic.
import itertools

def sites(d, L):
    return list(itertools.product(range(L), repeat=d))

def step_matrix(d, L):
    S = sites(d, L); idx = {s: k for k, s in enumerate(S)}; n = len(S)
    rows = []  # row r = bitmask over 2n input coordinates; coord 2k = prev at k, 2k+1 = cur at k
    for k, s in enumerate(S):
        rows.append(1 << (2 * k + 1))                    # new prev = cur
        m = 1 << (2 * k)                                 # new cur = F(c)_k - prev (= + prev mod 2)
        for ax in range(d):
            for sg in (1, -1):
                t = list(s); t[ax] = (t[ax] + sg) % L
                m ^= 1 << (2 * idx[tuple(t)] + 1)
        rows.append(m)
    return rows, n

def mul(A, B, n2):
    # (A B) rows: row of A combines rows of B
    out = []
    for r in A:
        acc = 0; j = 0
        while r:
            if r & 1: acc ^= B[j]
            r >>= 1; j += 1
        out.append(acc)
    return out

def rank(vecs):
    basis = []
    for v in vecs:
        for b in basis:
            v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)

def cols(rows, colset, rowset):
    # column vectors (indexed by output rows in rowset) for each input coordinate in colset
    out = []
    for c in colset:
        v = 0
        for k, r in enumerate(rowset):
            if (rows[r] >> c) & 1: v |= 1 << k
        out.append(v)
    return out

def run(d, L, H, T):
    P, n = step_matrix(d, L); n2 = 2 * n
    S = sites(d, L); idx = {s: k for k, s in enumerate(S)}
    hc = [2 * idx[s] + c for s in H for c in (0, 1)]
    tc = [2 * idx[s] + c for s in T for c in (0, 1)]
    ec = [j for j in range(n2) if j not in hc and j not in tc]
    I = [1 << j for j in range(n2)]
    X = I[:]; period = None
    for t in range(1, 10 ** 6):
        X = mul(P, X, n2)
        if X == I: period = t; break
    res = []; X = I[:]
    for t in range(0, 2 * period + 1):
        if t > 0: X = mul(P, X, n2)
        M = cols(X, tc, hc); N = cols(X, ec, hc)
        rN = rank(N); rMN = rank(M + N)
        res.append((t, rank(M), rN, rMN - rN))
    return period, res

def brute(d, L, H, T, tmax):
    # Independent control: simulate the update itself on every initial state with the holder
    # ready at 0, and count the target classes that the holder state can separate (union of
    # target values sharing a holder state at time t). Returns log2 of the class count per t.
    S = sites(d, L); idx = {s: k for k, s in enumerate(S)}; n = len(S)
    nb = [[idx[tuple((s[a] + g) % L if a == ax else s[a] for a in range(d))]
           for ax in range(d) for g in (1, -1)] for s in S]
    Hi = [idx[s] for s in H]; Ti = [idx[s] for s in T]
    free = [k for k in range(n) if k not in Hi]
    out = []
    states = []
    for bits in range(1 << (2 * len(free))):
        p = [0] * n; c = [0] * n
        for m, k in enumerate(free):
            p[k] = (bits >> (2 * m)) & 1; c[k] = (bits >> (2 * m + 1)) & 1
        states.append((p, c))
    for t in range(tmax + 1):
        parent = {}
        def find(x):
            while parent.setdefault(x, x) != x:
                x = parent[x]
            return x
        seen = {}
        for p, c in states:
            a = tuple((p[k], c[k]) for k in Ti)
            h = tuple((p[k], c[k]) for k in Hi)
            find(a)
            if h in seen:
                ra, rb = find(a), find(seen[h])
                if ra != rb: parent[ra] = rb
            else:
                seen[h] = a
        classes = len({find(a) for a in list(parent)})
        out.append(classes.bit_length() - 1)
        states = [(c, [(sum(c[j] for j in nb[k]) + p[k]) % 2 for k in range(n)]) for p, c in states]
    return out

if __name__ == "__main__":
    cases = []
    for d in (1, 2):
        for L in (2, 3, 4):
            z = (0,) * d; e = (1,) + (0,) * (d - 1); far = (L // 2,) + (0,) * (d - 1)
            cases.append((d, L, "H={0}, T={e0} (neighbour)", [z], [e]))
            if far != e:
                cases.append((d, L, "H={0}, T={far}", [z], [far]))
            rest = [s for s in sites(d, L) if s != e]
            cases.append((d, L, "H=all sites but e0, T={e0} (no environment)", rest, [e]))
    for d, L, lab, H, T in cases:
        period, res = run(d, L, H, T)
        print(f"d={d} L={L} {lab} period={period}")
        print("  t: rank M_t, rank N_t, r_t")
        print("  " + " ".join(f"{t}:{a},{b},{c}" for t, a, b, c in res))
        if (d, L) in [(1, 2), (1, 3), (1, 4), (2, 2), (2, 3)]:
            bf = brute(d, L, H, T, 2 * period)
            ok = bf == [c for _, _, _, c in res]
            print(f"  control (direct simulation, class count): {'agrees' if ok else 'DISAGREES'} {bf}")
