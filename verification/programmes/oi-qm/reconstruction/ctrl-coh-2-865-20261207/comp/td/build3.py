"""T-D construction for R3 (F = c(l or r)), same tree conventions as build2.py."""
class TD3:
    def __init__(s):
        s.memo = {}
    def X(s, j): return ('x', j)
    def Tp(s, j): return ('cB', s.X(j))                                   # p_j += 1
    def C(s, j):   # c_j+=p_{j-1} v p_{j+1}; c_{j+1}+=p_{j+1}(1+p_{j+2}); c_{j-1}+=p_{j-1}(1+p_{j-2})
        return ('cat', s.Tp(j), ('cF', s.X(j)))
    def V(s, t):   # vertical CNOT c_t += p_t
        return ('cm', s.C(t - 1), s.Tp(t + 1))
    def Xpc(s, b, sv): return ('cB', s.Q1(b, sv))                          # p_b += c_sv
    def Sp(s, b, sv, M): return ('cm', s.Xpc(b, sv), s.Q(sv, M))          # p_b += prod_M p
    def Wlin(s, j):  # c_j += p_{j-1}, c_{j+1} += p_{j+2}
        return ('cat', ('cm', s.C(j), s.Tp(j + 1)), s.X(j), s.X(j + 1))
    def Q1base(s, t):  # c_t += p_{t-1} = [Q1(t,t), Sp(t, p_{t-1})], Sp(t,p_{t-1}) = [Xpc(t,t), Wlin(t)]
        return ('cm', s.V(t), ('cm', s.Xpc(t, t), s.Wlin(t)))
    def Q1(s, t, a):
        d = t - a
        assert d >= 0
        key = ('Q1', t, a)
        if key in s.memo: return s.memo[key]
        if d == 0: n = s.V(t)
        elif d == 1: n = s.Q1base(t)
        else:
            d1 = d // 3; d2 = (d - d1) // 2; d3 = d - d1 - d2
            if d1 == 0: d1, d2, d3 = 1, 0, d - 1
            b = t - d1; sv = b - d2
            n = ('cm', s.Q1(t, b), s.Sp(b, sv, (a,)))
        s.memo[key] = n
        return n
    def Tof(s, a):   # S^p(a+2, p_a p_{a+1})
        j = a - 1
        T = ('cat', s.C(j), s.V(j + 1), s.V(j - 1))
        return ('cm', s.Xpc(a + 2, j + 1), T)
    def ok(s, t, M):
        M = tuple(sorted(M)); key = ('ok', t, M)
        if key in s.memo: return s.memo[key]
        r = None
        if not all(a <= t for a in M) or len(set(M)) != len(M): r = None
        elif len(M) == 1: r = ('one',)
        elif len(M) == 2 and M[1] == M[0] + 1 and M[0] + 2 <= t: r = ('two',)
        else:
            best = None
            for b in range(M[0], t + 1):
                if b in M: continue
                for s1 in range(1, len(M)):
                    if len(M) >= 3 and s1 < 2: continue
                    M1, M2 = M[:s1], M[s1:]
                    for sv in range(M1[-1], b + 1):
                        if s.ok(t, (b,) + M2) is None or s.ok(sv, M1) is None: continue
                        if len(M) == 2 and s.ok(t, (b,) + M2)[0] != 'two': continue
                        score = (abs(len(M1) - len(M2) - 1), t - b, b - sv)
                        if best is None or score < best[0]: best = (score, b, sv, M1, M2)
            if best: r = ('split',) + best[1:]
        s.memo[key] = r
        return r
    def Q(s, t, M):
        M = tuple(sorted(M)); key = ('Q', t, M)
        if key in s.memo: return s.memo[key]
        plan = s.ok(t, M); assert plan is not None, (t, M)
        if plan[0] == 'one': n = s.Q1(t, M[0])
        elif plan[0] == 'two': n = ('cm', s.Q1(t, M[0] + 2), s.Sp(M[0] + 2, M[0] + 2, ()) ) if False else ('cm', s.Q1(t, M[0] + 2), s.Tof(M[0]))
        else:
            _, b, sv, M1, M2 = plan
            n = ('cm', s.Q(t, (b,) + M2), s.Sp(b, sv, M1))
        s.memo[key] = n
        return n
def family3(k, t=0):
    return tuple(t - 3 - j for j in range(k))
