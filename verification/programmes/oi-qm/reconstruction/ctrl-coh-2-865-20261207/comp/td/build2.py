"""T-D construction (rules R1 'or', R2 'and'): expression trees over integer cell positions.
Node: ('x', j) flip current cell j | ('f',) phi | ('b',) phi^-1 | ('cat', n1, n2, ...) apply n1 first
| ('cB', n) = phi^-1 o n o phi | ('cF', n) = phi o n o phi^-1 | ('cm', u, v) = u o v o u o v (v first).
Words are applied left to right."""
from functools import lru_cache
class TD:
    def __init__(s, rule):
        s.rule = rule
        s.memo = {}
    def X(s, j): return ('x', j)
    def Tp(s, j): return ('cB', s.X(j))                       # p_j += 1
    def C(s, j):                                              # c_{j+1}+=p_{j+2}; c_{j-1}+=p_{j-2}
        n = ('cat', s.Tp(j), ('cF', s.X(j)))
        if s.rule == 'or':
            n = ('cat', n, s.X(j + 1), s.X(j - 1))
        return n
    def P(s, j): return ('cB', s.C(j))                        # p_{j+1}+=c_{j+2}; p_{j-1}+=c_{j-2}
    def Q1base(s, t):                                         # c_t += p_{t-1}
        return ('cm', s.C(t - 1), ('cm', s.P(t + 2), s.C(t + 1)))
    def Q1(s, t, a):                                          # c_t += p_a, t-a odd > 0
        d = t - a
        assert d > 0 and d % 2 == 1, (t, a)
        key = ('Q1', t, a)
        if key in s.memo: return s.memo[key]
        if d == 1:
            n = s.Q1base(t)
        else:
            k = (d - 1) // 2          # d = 2k+1, split into three odd parts summing to d
            d1 = 2 * (k // 3) + 1; rem = d - d1
            d2 = 2 * ((rem - 1) // 4) + 1; d3 = d - d1 - d2
            if d3 <= 0 or d3 % 2 == 0:
                d1, d2, d3 = 1, 1, d - 2
            b = t - d1; sv = b - d2
            n = ('cm', s.Q1(t, b), s.Sp(b, sv, (a,)))
        s.memo[key] = n
        return n
    def Xpc(s, b, sv): return ('cB', s.Q1(b, sv))             # p_b += c_sv
    def Sp(s, b, sv, M):                                       # p_b += prod_M p  (M < sv < b)
        return ('cm', s.Xpc(b, sv), s.Q(sv, M))
    def Sc(s, i, b, sv):                                       # c_i += c_sv via p_b
        return ('cm', s.Q1(i, b), s.Xpc(b, sv))
    def Q2base(s, t, sv, a):                                   # c_t += p_sv p_a ; sv < t-2
        i = t - 1
        T = ('cat', s.Sp(i, i - 1, (sv,)), ('cF', s.Sc(i, i - 1, sv)))
        V = s.Sp(i + 2, i + 1, (a,))
        return ('cm', T, V)
    def ok(s, t, M):
        M = tuple(sorted(M))
        key = ('ok', t, M)
        if key in s.memo: return s.memo[key]
        if not all((t - a) > 0 and (t - a) % 2 == 1 for a in M): r = None
        elif len(M) == 1: r = ('one',)
        elif len(M) == 2: r = ('two',) if M[0] <= t - 3 else None
        else:
            r = None; best = None
            for b in range(M[0] + 1, t):
                if (t - b) % 2 == 0 or b in M: continue
                M2 = tuple(a for a in M if a > b)
                for sv in range(b - 1, M[0], -2):
                    M1 = tuple(a for a in M if a < sv)
                    if len(M1) < 2 or len(M2) < 1 or len(M1) + len(M2) != len(M): continue
                    if s.ok(t, (b,) + M2) is None or s.ok(sv, M1) is None: continue
                    score = (abs(len(M1) - len(M2) - 1), b - sv)
                    if best is None or score < best[0]: best = (score, b, sv, M1, M2)
            if best is not None: r = ('split',) + best[1:]
        s.memo[key] = r
        return r
    def Q(s, t, M):
        M = tuple(sorted(M))
        key = ('Q', t, M)
        if key in s.memo: return s.memo[key]
        plan = s.ok(t, M)
        assert plan is not None, (t, M)
        if plan[0] == 'one':
            n = s.Q1(t, M[0])
        elif plan[0] == 'two':
            n = s.Q2base(t, M[0], M[1])
        else:
            _, b, sv, M1, M2 = plan
            n = ('cm', s.Q(t, (b,) + M2), s.Sp(b, sv, M1))
        s.memo[key] = n
        return n
def length(n, memo={}):
    k = id(n)
    if k in memo: return memo[k][1]
    h = n[0]
    if h == 'x': L = 1
    elif h == 'cat': L = sum(length(c) for c in n[1:])
    elif h in ('cB', 'cF'): L = 2 + length(n[1])
    elif h == 'cm': L = 2 * (length(n[1]) + length(n[2]))
    memo[k] = (n, L)
    return L
def phis(n, memo={}):
    """number of phi^{+-1} letters"""
    k = id(n)
    if k in memo: return memo[k][1]
    h = n[0]
    if h == 'x': L = 0
    elif h == 'cat': L = sum(phis(c) for c in n[1:])
    elif h in ('cB', 'cF'): L = 2 + phis(n[1])
    elif h == 'cm': L = 2 * (phis(n[1]) + phis(n[2]))
    memo[k] = (n, L)
    return L
def positions(n, acc=None, seen=None):
    if acc is None: acc, seen = set(), set()
    if id(n) in seen: return acc
    seen.add(id(n))
    if n[0] == 'x': acc.add(n[1])
    else:
        for c in n[1:]: positions(c, acc, seen)
    return acc
def expand(n, out):
    h = n[0]
    if h == 'x': out.append(('x', n[1]))
    elif h == 'cat':
        for c in n[1:]: expand(c, out)
    elif h == 'cB': out.append('f'); expand(n[1], out); out.append('b')
    elif h == 'cF': out.append('b'); expand(n[1], out); out.append('f')
    elif h == 'cm':
        for c in (n[2], n[1], n[2], n[1]): expand(c, out)
    return out
def family(k, t=0):
    return tuple(t - 5 - 4 * j for j in range(k))
