"""Exact evaluation of trees on a ring of N cells, (a) as ANF maps (anf.py) node by node,
(b) as explicit permutations by expanding the word (small N)."""
from anf import *
def eval_anf(n, R, memo=None):
    if memo is None: memo = {}
    k = id(n)
    if k in memo: return memo[k][1]
    h = n[0]; N = R.N
    if h == 'x': f = R.gate(R.C(n[1]), ONE)
    elif h == 'cat':
        f = ident(R.n)
        for c in n[1:]: f = compose(eval_anf(c, R, memo), f)
    elif h == 'cB': f = compose(R.pi, compose(eval_anf(n[1], R, memo), R.ph))
    elif h == 'cF': f = compose(R.ph, compose(eval_anf(n[1], R, memo), R.pi))
    elif h == 'cm':
        u = eval_anf(n[1], R, memo); v = eval_anf(n[2], R, memo)
        f = compose(u, compose(v, compose(u, v)))
    memo[k] = (n, f)
    return f
def target(R, t, M):
    m = ONE
    for a in M: m = pmul(m, var(R.P(a)))
    return R.gate(R.C(t), m)
