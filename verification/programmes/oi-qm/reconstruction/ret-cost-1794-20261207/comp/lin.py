"""Exact linear algebra over Z/q (q prime) and the second-order update, for RET-COST (#1794).
Configurations: site k has (prev, cur); coordinate 2k is prev, 2k+1 is cur.
"""
def rank(rows, q):
    M = [r[:] for r in rows if any(x % q for x in r)]
    if not M: return 0
    n = len(M[0]); r = 0
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c] % q), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        inv = pow(M[r][c], q - 2, q)
        M[r] = [x * inv % q for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] % q:
                f = M[i][c]; M[i] = [(a - f * b) % q for a, b in zip(M[i], M[r])]
        r += 1
        if r == len(M): break
    return r

def step_lin(state, nsites, q, ring=True):
    """state: list of per-coordinate linear forms (lists); returns next state."""
    new = [None] * (2 * nsites)
    for k in range(nsites):
        prev, cur = state[2 * k], state[2 * k + 1]
        if ring:
            l, r = state[2 * ((k - 1) % nsites) + 1], state[2 * ((k + 1) % nsites) + 1]
        else:
            z = [0] * len(prev)
            l = state[2 * (k - 1) + 1] if k > 0 else z
            r = state[2 * (k + 1) + 1] if k < nsites - 1 else z
        new[2 * k] = cur[:]
        new[2 * k + 1] = [(a + b - c) % q for a, b, c in zip(l, r, prev)]
    return new

def history(nsites, q, T, ring=True):
    """forms[t][coord] for t = 0..T-1 (linear forms in the 2*nsites initial coordinates)."""
    N = 2 * nsites
    st = [[1 if i == j else 0 for j in range(N)] for i in range(N)]
    out = []
    for t in range(T):
        out.append(st)
        st = step_lin(st, nsites, q, ring)
    return out

def step_int(x, nsites, q, ring=True):
    """Integer update on a concrete configuration (list of 2*nsites values)."""
    y = [0] * (2 * nsites)
    for k in range(nsites):
        if ring:
            l, r = x[2 * ((k - 1) % nsites) + 1], x[2 * ((k + 1) % nsites) + 1]
        else:
            l = x[2 * (k - 1) + 1] if k > 0 else 0
            r = x[2 * (k + 1) + 1] if k < nsites - 1 else 0
        y[2 * k] = x[2 * k + 1]
        y[2 * k + 1] = (l + r - x[2 * k]) % q
    return y

def blocks(H, t, hold, targ, med):
    """A_t (holder x target) and B_t (holder x medium) at time t; hold/targ/med are coordinate lists."""
    A = [[H[t][h][c] for c in targ] for h in hold]
    B = [[H[t][h][c] for c in med] for h in hold]
    return A, B

def cost_window(H, W, hold, targ, med, q):
    """No-slack cost in units of log q: rank of stacked B, or None if some A_t is singular."""
    rows = []
    for t in W:
        A, B = blocks(H, t, hold, targ, med)
        if rank(A, q) < len(targ): return None
        rows += B
    return rank(rows, q)
