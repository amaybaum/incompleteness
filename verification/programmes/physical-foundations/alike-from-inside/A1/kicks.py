"""A1: (1) like devices undo every kick; (2) a reading whose kick wipes nothing out reads an ordinary fact; what is left when a clause is dropped; (3) levels E3 to E8."""
from fractions import Fraction as F
from itertools import permutations, product
import random, sys
from worlds import closure, span, inside, describe, shape
ok = True
X = list(product((0, 1), repeat=2)); ix = {x: i for i, x in enumerate(X)}
def plan(K, KI, x, dev, m, p):
    """read with devices 0..m+p-1 in turn, then undo the first m in reverse order"""
    dev = list(dev)
    for i in range(m+p): x, dev[i] = K[(x, dev[i])]
    for i in reversed(range(m)): x, dev[i] = KI[(x, dev[i])]
    return x, dev
def recur(K, D, XX):
    """least m, then p, with phi^(m+p) = phi^m for every device content"""
    N = len(XX); best = (0, 1)
    import math
    M, P = 0, 1
    for s in D:
        f = {x: K[(x, s)][0] for x in XX}; seen = {}; g = {x: x for x in XX}; n = 0
        while tuple(g.values()) not in seen: seen[tuple(g.values())] = n; g = {x: f[g[x]] for x in XX}; n += 1
        m = seen[tuple(g.values())]; M = max(M, m); P = math.lcm(P, n-m)
    return M, P
print("== 1. like devices")
tot = good = onlys = bad_unlike = 0; worst = (0, 0)
pairs = [(x, d) for x in X for d in (0, 1)]
# all one-to-one contacts of a body (a,h) with a device bit b that copy a onto b=0 and keep a; likewise with b=1 (record = a+1)
blank = [(x, 0) for x in X]; used = [(x, 1) for x in X]
def copies(s): return [[((a, h), (a+s) % 2) for h in (0, 1)] for a, _ in X]
from itertools import product as pr
for c0 in pr(*copies(0)):
    if len(set(c0)) < 4: continue
    rest = [p for p in pairs if p not in c0]
    for c1 in permutations(rest):
        K = dict(zip(blank, c0)); K.update(zip(used, c1)); KI = {v: k for k, v in K.items()}
        tot += 1; both = all(c1[i][0][0] == X[i][0] and c1[i][1] == (X[i][0]+1) % 2 for i in range(4))
        m, p = recur(K, (0,), X); worst = max(worst, (m, p))
        fine = all((lambda r: r[0] == x and r[1][:m] == [0]*m and all(t == x[0] for t in r[1][m:]))(plan(K, KI, x, [0]*(m+p), m, p)) for x in X)
        good += fine
        if both:
            onlys += 1; m, p = recur(K, (0, 1), X)
            ok &= all((lambda r: r[0] == x and all(t == (x[0]+s) % 2 for t in r[1][m:]))(plan(K, KI, x, [s]*(m+p), m, p)) for x in X for s in (0, 1))
            bad_unlike += any(plan(K, KI, x, list(dv), m, p)[0] != x for x in X for dv in product((0, 1), repeat=m+p))
print(f"body of 4 contents, device bit sharp at 0: {tot} contacts that copy the pointer, body handed back untouched with a record in {good}; longest plan m,p = {worst}")
print(f"device content 0 or 1, unknown but equal in all devices: {onlys} contacts, all fine: {ok}; with unlike devices {bad_unlike} of them fail"); ok &= good == tot
rnd = random.Random(1); cnt = fine = 0; mx = 0; D = X
for _ in range(3000):   # devices (b,k) of the same kind as the body: pointer a copied when b=0, hidden parts mixed at random
    K = {}
    cells = {}
    for a in (0, 1):
        for b in (0, 1):
            t = [((a, h), ((a+b) % 2, k)) for h in (0, 1) for k in (0, 1)]; rnd.shuffle(t)
            for (h, k), v in zip(product((0, 1), repeat=2), t): K[((a, h), (b, k))] = v
    KI = {v: k for k, v in K.items()}; m, p = recur(K, D, X); mx = max(mx, m+p); cnt += 1
    fine += all((lambda r: r[0] == x and r[1][:m] == [s]*m and all(t[0] == (x[0]+s[0]) % 2 for t in r[1][m:]))(plan(K, KI, x, [s]*(m+p), m, p)) for x in X for s in D)
print(f"devices of the same kind as the body, {cnt} random contacts: {fine} fine, at most {mx} devices"); ok &= fine == cnt
print("== 2. kicks")
def rm(f, M): return lambda v: [f[i]*sum(M[i][j]*v[j] for j in range(len(v))) for i in range(len(v))]
def det0(M): return len(span(M)) < len(M)
turn = lambda v: [v[ix[(h, a)]] for a, h in X]
for e in (F(1, 1000), F(2, 5), F(1, 2), F(3, 5)):
    M = [[(1-e if Y == x else e if Y == (x[0], 1-x[1]) else F(0)) for Y in X] for x in X]
    V = closure([[1]*4], [turn] + [rm([F(x[0] == o) for x in X], M) for o in (0, 1)]); d = describe(V, 4)
    print(f"square world, hidden bit flipped with chance {e}: dim V {d['dim']}, lumping {d['products_closed']}, kick wipes something out: {det0(M)}"); ok &= (d['products_closed'] == (e != F(1, 2)))
C = list(range(8)); chi = lambda c, x: bin(c & x).count('1') % 2   # contents: 3 bits; questions: parities; kicks: random shifts that keep the parity read
res = {True: [0, 0, 0, 0], False: [0, 0, 0, 0]}
for t in range(400):
    lazy = t % 2 == 0; maps = []; qs = rnd.sample(range(1, 8), rnd.choice((2, 3))); wipes = False
    for c in qs:
        sh = [d for d in C if not chi(c, d)]   # shifts that keep the answer: a group of four
        if lazy: w = [rnd.randint(0, 2) for _ in sh]; w[0] = sum(w) + 1
        else: k = rnd.choice(sh[1:]); w = [int(d in (0, k)) for d in sh]
        w = [F(x, sum(w)) for x in w]; M = [[sum(p for p, d in zip(w, sh) if x ^ d == y) for y in C] for x in C]; wipes |= det0(M)
        maps += [rm([F(chi(c, x) == o) for x in C], M) for o in (0, 1)]
    V = closure([[1]*8], maps); d = describe(V, 8); r = res[lazy]; r[0] += 1
    r[1] += all(inside(V, [chi(c, x)*a for x, a in zip(C, v)]) for c in qs for _, v in V); r[2] += len(V) < 8; r[3] += d['genuine']; ok &= lazy == (not wipes)
for lz, r in res.items(): print(f"{r[0]} random worlds of 8 contents, {'unmoved chance > 1/2' if lz else 'fair kicks that wipe a parity out'}: all facts ordinary in {r[1]}, V not everything in {r[2]}, genuine likeness in {r[3]}")
ok &= res[True][1] == 200 and res[True][3] == 0 and res[True][2] > 0 and res[False][3] > 0
print("-- clause 'settled answers' dropped: six stabiliser waves of one quantum bit, reading done with chance e, else a coin")
W6 = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
def weak(ax, o, e):
    def m(v):
        r = []
        for w in W6:
            c = F(1 + o*w[ax], 2); t = tuple(o if i == ax else 0 for i in range(3)); r.append((1-e)/2*v[W6.index(w)] + e*c*v[W6.index(t)])
        return r
    return m
V = closure([[1]*6], [weak(ax, o, F(1, 10)) for ax in range(3) for o in (1, -1)]); d = describe(V, 6); print("  ", d, shape(V, 6)); ok &= d['dim'] == 4
print("-- clause 'contents told apart by settled answers' dropped: a shown, h in {0,1,2} only weights the coin of a rare kick")
Y = list(product((0, 1), (0, 1, 2))); iy = {y: i for i, y in enumerate(Y)}; e = F(1, 10)
def rk(o): return lambda v: [F(a == o)*((1-e)*v[iy[(a, h)]] + e*(F(h, 2)*v[iy[(1, 0)]] + (1-F(h, 2))*v[iy[(0, 0)]])) for a, h in Y]
V = closure([[1]*6], [rk(0), rk(1)]); d = describe(V, 6); print("  ", d, "; the fact a is ordinary:", all(inside(V, [y[0]*b for y, b in zip(Y, v)]) for _, v in V)); ok &= d['genuine']
print("-- errors tied to the kick (world of the opponent AX, counted again here): contents x+,x-,y+,y-; question a: x no, y yes")
t = F(1, 100); m = (1-t)/(1+t); no = [[0]*4 for _ in range(4)]; yes_ = [[0]*4 for _ in range(4)]
for i in (0, 1): no[i][i] = m; no[i][2+i] = m*t; yes_[i][3-i] = t
for i in (2, 3): yes_[i][i] = F(1)
gy = [F(1, 2)-t/2, F(1, 2)+t/2, F(1), F(0)]; mul = lambda M: lambda v: [sum(a*b for a, b in zip(r, v)) for r in M]
V = closure([[1]*4], [mul(no), mul(yes_), lambda v: [p*v[2] for p in gy], lambda v: [(1-p)*v[3] for p in gy]]); d = describe(V, 4)
wrong = max(sum(yes_[0]), sum(yes_[1]), sum(no[2]), sum(no[3])); kick = max(1 - no[i][i] - yes_[i][i] for i in range(4)); ordi = all(inside(V, [a*b for a, b in zip((0, 0, 1, 1), v)]) for _, v in V)
print("  ", d, f"; wrong answers at most {wrong}, kick at most {kick}, fact ordinary: {ordi}"); ok &= d['genuine'] and not ordi and kick == F(2, 101)
print("== 4. the world of locks (NR): balls as devices, each contact writes the partner's name into the key")
side = lambda m, t: (m-t) % 6 in (5, 0, 1)
def lock(x, d, t):   # body (mark, key); device (name, mark, key, spent, pointer, stored key of the body); undoes itself if neither was touched since
    (mx, kx), (n, md, kd, sp, po, st) = x, d
    if not sp: no = 0 if side(mx, t) else 1; return ((md + 3*no) % 6, n), (n, mx, 0, 1, no, kx)
    if kd == 0 and kx == n and side(md, t) == (po == 0): return (md, st), (n, (mx - 3*po) % 6, 0, 0, 0, 0)
    return x, d
for names in ((1, 2), (1, 1)):
    home = rec = 0
    for mx in range(6):
        x = (mx, 0); d = [(n, 2, 0, 0, 0, 0) for n in names]
        for i in (0, 1, 0): x, d[i] = lock(x, d[i], 1)     # two readings along 60 degrees, then the first contact again
        home += x == (mx, 0); rec += d[1][3] == 1 and d[1][4] == (0 if side(mx, 1) else 1)
    print(f"   two devices, same exact mark, names {names}: body home with a right record left in {min(home, rec)} of 6 contents"); ok &= min(home, rec) == (6 if names == (1, 1) else 0)
print("== 3. neighbouring levels: two spreads alike on one level and not on the next (chances of 1)")
def tell(name, a, b, c, d): 
    global ok; good = a == b and c != d; ok &= good; print(f"{name}: lower level {a} = {b}, next level {c} against {d}", "" if good else "FAILED")
av = lambda S, f: sum(F(f(x)) for x in S)/len(S)
mu, nu = [(0, 0), (1, 1)], [(0, 1), (1, 0)]
tell("E3, not E4 (4 contents; a, b each fair, equal or opposite)", [av(mu, lambda x: x[0]), av(mu, lambda x: x[1])], [av(nu, lambda x: x[0]), av(nu, lambda x: x[1])], av(mu, lambda x: x[0] == x[1]), av(nu, lambda x: x[0] == x[1]))
nx = {'x': ('x', 0), 'y': ('z', 0), 'z': ('z', 1)}
tell("E4, not E5 (3 contents; one question, second asking differs)", nx['x'][1], nx['y'][1], nx[nx['x'][0]][1], nx[nx['y'][0]][1])
tell("E6, not E7 with a sharp helper (2 contents, shown to nobody; contact compares body and helper)", 1, 1, int(0 == 0), int(1 == 0))
fair = [(x, y) for x in (0, 1) for y in (0, 1)]
tell("E7 with independent fair helpers, not with a helper linked beforehand (one-time pad; the act turns x over)", av([s for s in fair if s[0] == 0], lambda s: s[0] ^ s[1]), av([s for s in fair if s[0] == 1], lambda s: s[0] ^ s[1]), av([(0, 0), (1, 1)], lambda s: s[0] ^ s[1]), av([(1, 0), (0, 1)], lambda s: s[0] ^ s[1]))
def level(k, x, helpers):   # body (x, count): each fresh helper raises the count; at count k it receives x
    c = 0; out = []
    for _ in range(helpers):
        if c < k: c += 1; out.append(0)
        else: out.append(x)
    return out
for k in (1, 2, 5): tell(f"E7 with {k} helpers, not with {k+1}", level(k, 0, k), level(k, 1, k), level(k, 0, k+1), level(k, 1, k+1))
tell("two bodies, each alike beside a third, told apart by one third body that meets both", [av(mu, lambda s: s[0]), av(mu, lambda s: s[1])], [av(nu, lambda s: s[0]), av(nu, lambda s: s[1])], av(mu, lambda s: (0 + s[0] + s[1]) % 2), av(nu, lambda s: (0 + s[0] + s[1]) % 2))
print("CHECK", "ok" if ok else "FAILED"); sys.exit(not ok)
