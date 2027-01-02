"""A1: small worlds, exact counting (fractions).  V = functions of the contents spanned by the chances of all plan paths.
Two spreads are alike exactly if their difference is perpendicular to V."""
from fractions import Fraction as F
from itertools import product, combinations
import sys
def reduce_(basis, v):
    v = list(v)
    for p, b in basis:
        if v[p]: c = v[p]; v = [x - c*y for x, y in zip(v, b)]
    return v
def add(basis, v):
    v = reduce_(basis, v)
    for p, x in enumerate(v):
        if x:
            v = [y/x for y in v]; basis[:] = [(q, [s - b[p]*t for s, t in zip(b, v)]) for q, b in basis]; basis.append((p, v)); return True
    return False
def span(vs):
    B = []
    for v in vs: add(B, [F(x) for x in v])
    return B
def inside(B, v): return not any(reduce_(B, [F(x) for x in v]))
def closure(seed, maps):
    """least space containing seed and kept by all maps (functions -> functions)"""
    B = []; todo = [[F(x) for x in s] for s in seed]
    while todo:
        v = todo.pop()
        if add(B, v): todo += [m(v) for m in maps]
    return B
def describe(B, n):
    vs = [b for _, b in B]; pts = [tuple(v[i] for v in vs) for i in range(n)]; L = sorted(set(pts))
    alg = all(inside(B, [x*y for x, y in zip(u, v)]) for u in vs for v in vs)
    return dict(contents=n, dim=len(B), lumps=len(L), products_closed=alg, genuine=len(B) < len(L))
def convex_extremes(pts):
    """which points aren't mixtures of the others (tiny exact simplex by brute force: Caratheodory)"""
    L = sorted(set(pts)); ext = []
    for i, p in enumerate(L):
        o = L[:i] + L[i+1:]; d = len(p); mix = False
        for k in range(2, d+2):
            for c in combinations(o, k):
                s = solve(c, p)
                if s is not None and all(x >= 0 for x in s): mix = True; break
            if mix: break
        if not mix: ext.append(p)
    return ext
def solve(c, p):
    rows = [[F(q[j]) for q in c] + [F(p[j])] for j in range(len(p))] + [[F(1)]*len(c) + [F(1)]]
    n = len(c); r = 0; piv = []
    for col in range(n):
        k = next((i for i in range(r, len(rows)) if rows[i][col]), None)
        if k is None: return None
        rows[r], rows[k] = rows[k], rows[r]; x = rows[r][col]; rows[r] = [y/x for y in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][col]: z = rows[i][col]; rows[i] = [a - z*b for a, b in zip(rows[i], rows[r])]
        r += 1
    return None if any(row[-1] for row in rows[r:]) else [rows[i][-1] for i in range(n)]
def shape(B, n):
    vs = [b for _, b in B]; pts = [tuple(v[i] for v in vs) for i in range(n)]; e = convex_extremes(pts)
    return f"{len(e)} corners in dimension {len(B)-1}: " + ("simplex" if len(e) == len(B) else "NOT a simplex")
if __name__ == "__main__":
    ok = True
    def show(name, B, n, **want):
        global ok; d = describe(B, n); s = shape(B, n) if n <= 20 else ''; print(f"{name}: {d}; {s}")
        for k, v in want.items(): ok &= (d[k] == v)
        return d
    print("== A. genuine likeness doesn't exclude a simplex"); show("three contents, one question with chances 0, 1/2, 1", span([[1]*3, [0, F(1, 2), 1]]), 3, genuine=True, products_closed=False)
    print("== B. one clause of the theorem on like devices dropped at a time. Body (a,h): a readable, h not; turn g exchanges a and h")
    X = list(product((0, 1), repeat=2)); ix = {x: i for i, x in enumerate(X)}
    turn = lambda v: [v[ix[(h, a)]] for a, h in X]
    # adaptive reading maps: v -> chance of the answer o times what follows
    def readmap(o, nxt): return lambda v: [sum(w*v[ix[y]] for w, y in nxt(a, h)) if a == o else F(0) for a, h in X]
    one = [1]*4
    W = {}
    W['all clauses hold: the reading leaves (a,h)'] = [turn] + [readmap(o, lambda a, h: [(F(1), (a, h))]) for o in (0, 1)]
    W['kick known: h -> h+1 at every reading'] = [turn] + [readmap(o, lambda a, h: [(F(1), (a, 1-h))]) for o in (0, 1)]
    W['not one-to-one: reading sets h to 0'] = [turn] + [readmap(o, lambda a, h: [(F(1), (a, 0))]) for o in (0, 1)]
    W['unlike devices: h gets a fresh fair kick'] = [turn] + [readmap(o, lambda a, h: [(F(1, 2), (a, 0)), (F(1, 2), (a, 1))]) for o in (0, 1)]
    for k, m in W.items(): show(k, closure([one], m), 4, products_closed=(k[:3] in ('all', 'kic')))
    # pointer doesn't survive: only exchange of bodies and a single last look; V = span 1, a, h
    show('pointer not copied: bodies only change places, one last look', closure([one, [a for a, h in X]], [turn]), 4, products_closed=False)
    # lean: kick with chance (1-b)/2
    for b in (F(1, 2), F(1, 100)):
        m = [turn] + [readmap(o, lambda a, h, b=b: [((1+b)/2, (a, h)), ((1-b)/2, (a, 1-h))]) for o in (0, 1)]
        show(f'kick with lean {b}', closure([one], m), 4, products_closed=True)
    print("== C. reciprocal bits with half-known devices (q=0, p even): law one-to-one, every contact linear")
    # one body (q,p) and m helpers; contact i->j: q_j+=q_i, p_i+=p_j; exchange (q,p)->(p,q); last look at all q. Effects on body 0, averaged over helpers' p.
    from collections import deque
    for m in (1, 2):
        n = m+1; k = 2*n   # contents as bit vectors; an effect = parity of a linear functional (mask); start: masks of q's
        def con(i, j, mask):   # functional after contact pulled back: q_j -> q_j+q_i ; p_i -> p_i+p_j
            r = mask
            if mask >> (2*j) & 1: r ^= 1 << (2*i)
            if mask >> (2*i+1) & 1: r ^= 1 << (2*j+1)
            return r
        def ex(i, mask):
            a, b = mask >> (2*i) & 1, mask >> (2*i+1) & 1
            return mask & ~(3 << (2*i)) | (b << (2*i)) | (a << (2*i+1))
        # a pattern of q's at the end: characters = all sums of q masks; so follow every subset of q's
        seen = set(); dq = deque()
        for s in range(1 << n):
            M = sum(1 << (2*i) for i in range(n) if s >> i & 1); seen.add(M); dq.append(M)
        while dq:
            M = dq.popleft()
            for N in [ex(i, M) for i in range(n)] + [con(i, j, M) for i in range(n) for j in range(n) if i != j]:
                if N not in seen: seen.add(N); dq.append(N)
        body = {M & 3 for M in seen if all(not (M >> (2*i+1) & 1) for i in range(1, n))}   # helpers' p even: any p_i kills the average; q_i=0
        V = span([[(-1)**((c & 1)*q ^ (c >> 1 & 1)*p) for q, p in X] for c in body])
        d = show(f'{m} helper(s), contacts and exchange', V, 4, products_closed=False)
        pair = {M & 15 for M in seen if all(not (M >> (2*i+1) & 1) for i in range(2, n))}
        XX = list(product((0, 1), repeat=4)); VV = span([[(-1)**(sum((c >> i & 1)*x[i] for i in range(4)) % 2) for x in XX] for c in pair])
        tab = span([[u[ix[x[:2]]]*v[ix[x[2:]]] for x in XX] for _, u in V for _, v in V])
        print(f"   two bodies: {len(VV)} independent counts, tables of separate answers {len(tab)}; extra:", sorted(c for c in pair if not inside(tab, [(-1)**(sum((c >> i & 1)*x[i] for i in range(4)) % 2) for x in XX])), "(15 = q p q p, the product YY)")
        ok &= len(VV) == 10 and len(tab) == 9
    print("== D. real likeness that survives everything, with dice in the law (or dice from devices that nobody gets back)")
    bits = list(product((1, -1), repeat=3)); ib = {x: i for i, x in enumerate(bits)}
    c = [[F(1), F(1, 2), F(-1, 2)], [F(1, 2), F(1), F(1, 2)], [F(-1, 2), F(1, 2), F(1)]]   # 0, 60, 120 degrees: average of answer m after answer +1 to q.  SUPPLIED TABLE
    def remake(q, x):   # reading q: answer x_q, the other two bits are tossed anew, each leaning as the table says
        r = []
        for y in bits:
            if y[q] == x[q]:
                w = F(1)
                for m in range(3):
                    if m != q: w *= (1 + y[m]*x[q]*c[q][m])/2
                r.append((w, y))
        return r
    V = closure([[1]*8], [(lambda q, o: lambda v: [sum(w*v[ib[y]] for w, y in remake(q, x)) if x[q] == o else F(0) for x in bits])(q, o) for q in range(3) for o in (1, -1)])
    show("three carried answers, two remade at every reading", V, 8, products_closed=False, genuine=True)
    mu = {x: F(1, 8) for x in bits}; aft = []
    for q in range(3):
        nu = {x: F(0) for x in bits}
        for x in bits:
            for w, y in remake(q, x): nu[y] += mu[x]*w
        aft.append(nu); same = all(sum(nu[x]*v[i] for i, x in enumerate(bits)) == sum(mu[x]*v[i] for i, x in enumerate(bits)) for _, v in V)
        print(f"   unused reading {q}: spread changed by {sum(abs(nu[x]-mu[x]) for x in bits)/2}, alike for every plan: {same}"); ok &= same and nu != mu
    dif = lambda q, m: sum(mu[x]*w for x in bits for w, y in remake(q, x) if y[m] != x[q])
    print("   chance that the answers differ, read one after the other:", dif(0, 1), dif(1, 2), dif(0, 2)); ok &= (dif(0, 1), dif(1, 2), dif(0, 2)) == (F(1, 4), F(1, 4), F(3, 4))
    reach = sorted({tuple(sum(w*y[m] for w, y in remake(q, tuple(o if i == q else 1 for i in range(3)))) for m in range(3)) for q in range(3) for o in (1, -1)})
    print("   states reached by reading:", len(convex_extremes(reach)), "corners in", len(span([list(r) for r in reach])), "dimensions (a hexagon); all spreads: a cube")
    # square with tossed hidden bits: one pair contact, helpers of any content, both orders
    V = span([one, [(-1)**a for a, h in X], [(-1)**h for a, h in X]]); XX = [(x, y) for x in X for y in X]
    tab = span([[u[ix[x]]*v[ix[y]] for x, y in XX] for _, u in V for _, v in V])
    def T(v): return [sum(F(1, 4)*v[16*0 + XX.index(((a, h2), ((a+b) % 2, k2)))] for h2 in (0, 1) for k2 in (0, 1)) for (a, h), (b, k) in XX]
    def T1(v): return [v[XX.index(((a, (h+k) % 2), ((a+b) % 2, k)))] for (a, h), (b, k) in XX]
    good = all(inside(tab, T(v)) for _, v in tab); rec_ = all(inside(tab, T1(v)) for _, v in tab)
    print(f"   square, reading contact whose hidden bits are tossed by the law keeps tables of separate answers: {good}; the one-to-one reciprocal contact does: {rec_}"); ok &= good and not rec_
    print("CHECK", "ok" if ok else "FAILED"); sys.exit(not ok)
