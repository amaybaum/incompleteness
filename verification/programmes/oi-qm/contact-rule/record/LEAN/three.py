# third cell: which of the four laws keep all chances of three cells nonnegative? a question = (a1,a2,a3), 0 = not asked, 1 x, 2 p, 3 y
import itertools, re
from collections import deque
def dec(q): return (q + 1, 0) if q < 3 else ((0, q - 2) if q < 6 else ((q - 6) // 3 + 1, (q - 6) % 3 + 1))
def enc(a, b): return b + 2 if a == 0 else (a - 1 if b == 0 else 6 + 3 * (a - 1) + b - 1)
def copy(law, i, j, t):
    q, s = t
    if q[i] == 0 and q[j] == 0: return t
    v = law[enc(q[i], q[j])]; a, b = dec(v // 2); r = list(q); r[i], r[j] = a, b
    return tuple(r), s ^ (v & 1)
def turn(sg, i, t):
    q, s = t; r = list(q); r[i] = {0: 0, 1: 2, 2: 1, 3: 3}[q[i]]
    return tuple(r), s ^ (1 if q[i] == 3 and sg < 0 else 0)
subs = [(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
starts = list(itertools.product((1, 2, 3), repeat=3)); sig = list(itertools.product((0, 1), repeat=3))
def fine(t):
    for st in starts:
        v = [0 if any(c and c != d for c, d in zip(q, st)) else 1 - 2 * s for q, s in t]
        if not any(v): continue
        for g in sig:
            if 1 + sum(x * (-1) ** sum(a * b for a, b in zip(u, g)) for u, x in zip(subs, v)) < 0: return False, st, g, v
    return True, None, None, None
def search(law, sg, cap=12000):
    acts = [('t', i) for i in range(3)] + [('c', i, j) for i in range(3) for j in range(3) if i != j]
    seen = {}; todo = deque(); mem = {}
    for a in starts:
        t = tuple((tuple(x * y for x, y in zip(a, u)), 0) for u in subs); seen[t] = ((), a); todo.append(t)
    while todo and len(seen) < cap:
        t = todo.popleft(); w, a = seen[t]
        for g in acts:
            u = tuple(turn(sg, g[1], x) if g[0] == 't' else copy(law, g[1], g[2], x) for x in t)
            if u in seen: continue
            f = fine(u)
            if not f[0]: return 'NEGATIVE after', w + (g,), 'line', a, 'start', f[1:], len(seen)
            seen[u] = (w + (g,), a); todo.append(u)
    return ('all fine, closed' if not todo else 'no fault so far'), len(seen)
for f, sg in (('c1.txt', -1), ('c2.txt', 1)):
    L = eval(re.search(r'LAWS (.*)', open(f).read()).group(1))
    for l in L: print(sg, l, search(l, sg, 1500), flush=True)
