"""Sparse exact linear algebra over Q(zeta_q) (Cyc elements).

A sparse vector is a dict index -> element; a sparse matrix is a dict
row -> sparse row (dict col -> element).
"""
def vclean(F, v): return {k: a for k, a in v.items() if not F.iszero(a)}
def vadd(F, u, v):
    w = dict(u)
    for k, a in v.items(): w[k] = F.add(w[k], a) if k in w else a
    return vclean(F, w)
def vsub(F, u, v): return vadd(F, u, {k: F.neg(a) for k, a in v.items()})
def vscal(F, c, v): return vclean(F, {k: F.mul(c, a) for k, a in v.items()})
def veq(F, u, v): return not vsub(F, u, v)
def matT(F, A):
    T = {}
    for i, row in A.items():
        for j, a in row.items(): T.setdefault(j, {})[i] = a
    return T
def matvec(F, A, v, AT=None):
    # A v using column access
    AT = AT if AT is not None else matT(F, A)
    w = {}
    for j, b in v.items():
        col = AT.get(j)
        if not col: continue
        for i, a in col.items():
            p = F.mul(a, b)
            w[i] = F.add(w[i], p) if i in w else p
    return vclean(F, w)
def matmul(F, A, B):
    C = {}
    BT = None
    for i, row in A.items():
        acc = {}
        for k, a in row.items():
            for j, b in B.get(k, {}).items():
                p = F.mul(a, b)
                acc[j] = F.add(acc[j], p) if j in acc else p
        acc = vclean(F, acc)
        if acc: C[i] = acc
    return C
def matdag(F, A):
    D = {}
    for i, row in A.items():
        for j, a in row.items(): D.setdefault(j, {})[i] = F.conj(a)
    return D
def mateq(F, A, B):
    keys = set(A) | set(B)
    return all(veq(F, A.get(i, {}), B.get(i, {})) for i in keys)
def matadd(F, A, B):
    C = {}
    for i in set(A) | set(B):
        r = vadd(F, A.get(i, {}), B.get(i, {}))
        if r: C[i] = r
    return C
def matscal(F, c, A):
    C = {}
    for i, row in A.items():
        r = vscal(F, c, row)
        if r: C[i] = r
    return C
def ident(F, N): return {i: {i: F.one} for i in range(N)}
def trace(F, A):
    t = F.zero
    for i, row in A.items():
        if i in row: t = F.add(t, row[i])
    return t
