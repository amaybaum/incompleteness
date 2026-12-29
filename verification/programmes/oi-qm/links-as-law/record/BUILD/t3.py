# test 3: the game of nine questions inside the self-running world
import itertools
from world import World
# Half labels: pair 1 -> label 0, pair 2 -> label 1. a-halves (kind S) go left, b-halves (kind R) go right.
# Asker trains: letters in the order in which a half meets them: ('T',mask) ('N',mask)
ROW = [[('N', 1), ('N', 2)], [('T', 3), ('N', 2), ('N', 1)], [('T', 2), ('N', 3), ('T', 3), ('N', 3)]]
COL = [[('N', 1), ('T', 2), ('N', 2)], [('N', 2), ('T', 1), ('N', 1)], [('N', 3), ('T', 3), ('N', 3)]]
ROW1, COL1 = ROW, COL                       # careless version: one turner serves two halves
def split(P): return [[q for K, m in p for q in ((('T', 1), ('T', 2)) if (K, m) == ('T', 3) else ((K, m),))] for p in P]
ROW, COL = split(ROW), split(COL)
def build(r, c, co, sign=True, cut=False, dB=0, swap=False):
    L = 200; w = World(L); co = iter(co)
    # sources: halves approach each other; a turner in front of the b half prepares the a half
    for k in (0, 1):
        w.cell('S', 100 + 4, -1, lab=k); w.cell('R', 100 - 4, +1, lab=k)
        w.cell('T', 100 - 2, +1, mask=1 << k, t=next(co))
    A = []; B = []
    for j, (K, m) in enumerate(ROW[r]):
        i = w.cell(K, 100 - 20 - 2 * j, +1, mask=m, t=next(co) if K == 'T' else 0)
        if K == 'N': A.append(i)
    for j, (K, m) in enumerate(COL[c]):
        i = w.cell(K, 100 + 20 + 2 * j + 2 * dB, -1, mask=m, t=next(co) if K == 'T' else 0)
        if K == 'N': B.append(i)
    w.start(sign); w.cut = cut
    return w, A, B
def play(r, c, co, **k):
    w, A, B = build(r, c, co, **k)
    for _ in range(40): w.step()
    a = [w.x(i) for i in A]; b = [w.x(i) for i in B]
    a.append(a[0] ^ a[1]); b.append(b[0] ^ b[1] ^ (c == 2)); return a, b
def ncoins(r, c): return 2 + sum(K == 'T' for K, m in ROW[r] + COL[c])
if __name__ == '__main__':
    import sys
    if len(sys.argv) > 1: ROW, COL = ROW1, COL1
    for name, k in (('the law', {}), ('B asked much later', dict(dB=5)), ('A asked first by 1', dict(dB=1)), ('sign term removed', dict(sign=False)), ('links between sides removed after parting', dict(cut=8))):
        tot = 0; tab = []; marg = {}
        for r in range(3):
            for c in range(3):
                n = ncoins(r, c); win = 0; da = {}; db = {}
                for co in itertools.product((0, 1), repeat=n):
                    a, b = play(r, c, co, **k); win += a[c] == b[r]
                    da[tuple(a)] = da.get(tuple(a), 0) + 2. ** -n; db[tuple(b)] = db.get(tuple(b), 0) + 2. ** -n
                tab.append(win / 2 ** n)
                marg.setdefault(('A', r), []).append(da); marg.setdefault(('B', c), []).append(db)
        same = all(all(d == v[0] for d in v) for v in marg.values())
        print(name, '| chance per question', [round(t, 3) for t in tab], 'mean', sum(tab) / 9, '| each side blind to the other question:', same, flush=True)
