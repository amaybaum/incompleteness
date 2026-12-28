"""Exact finite controls on binding material and effects of a returning bit."""
from itertools import product
from collections import Counter

if not __debug__:
    raise SystemExit('Checks require assertions')


def select():
    words = list(product(range(2), repeat=3))
    keep = []
    for A, B, u, v, w in product(range(2), repeat=5):
        table = {(A*a ^ B*b ^ u*m, B*a ^ A*b ^ u*m, v*a ^ v*b ^ w*m)
                 for a, b, m in words}
        if len(table) == 8 and u and v:
            keep.append((A, B, u, v, w))
    assert keep == [(0, 1, 1, 1, 1), (1, 0, 1, 1, 1)]
    hist = Counter((a ^ m, b ^ m, a ^ b) for a, b, m in words)
    assert len(hist) == 4 and set(hist.values()) == {2}
    return keep


def traffic(T, r, l, right, left, salt, exchange=False):
    # Use arbitrary bit-vectors as colors, and None for an empty port.
    I = range(-T, T+1)
    a = {i: right(i) if r(i) else None for i in I}
    b = {i: left(i) if l(i) else None for i in I}
    m = {i: salt(i) for i in I}
    ready = set()
    for t in range(T+1):
        yield a, b, m.copy()
        ra, lb = {}, {}
        for x in range(t-T, T-t+1):
            p, q = a[x], b[x]
            if p is not None and q is not None:
                z = m[x]
                m[x] = p ^ q ^ (z if x in ready else 0)
                if exchange and x in ready:
                    p, q = q, p
                ready.add(x)
                p, q = p ^ z, q ^ z
            ra[x+1], lb[x-1] = p, q
        a, b = ra, lb

def independent(rows):
    piv = {}
    for p in rows:
        while p and p.bit_length() in piv:
            p ^= piv[p.bit_length()]
        if not p:
            return False
        piv[p.bit_length()] = p
    return True


def fresh(T, swap):
    failed = 0
    counts = Counter()
    for mask in range(1 << (4*T+2)):
        def offset(x):
            return 2*(x+T)
        rows = []
        for t, (a, b, m) in enumerate(traffic(T, lambda x: mask >> offset(x) & 1,
                lambda x: mask >> (offset(x)+1) & 1, lambda x: 1 << offset(x),
                lambda x: 2 << offset(x), lambda x: 0, swap)):
            assert (a[0] is not None) == bool(mask >> offset(-t) & 1)
            assert (b[0] is not None) == bool(mask >> (offset(t)+1) & 1)
            rows.extend(x for x in [a[0], b[0]] if x is not None)
        counts[len(rows)] += 1
        failed += int(not independent(rows))
    return sum(counts.values()), failed


def echo():
    states = []
    for a,b,m in traffic(5, lambda x: 1, lambda x: 1, lambda x: int(x == -1),
                         lambda x: 0, lambda x: 0):
        states.append([''.join(str(p[x]) for p in [a,b,m]) for x in (-1,0) if x in a and x in b])
    assert states[:5] == [['100','000'], ['001','100'], ['001','101'],
                           ['011','100'], ['100','111']]
    return states[:5]


if __name__ == '__main__':
    print('Bound choices', select(), 'echo', echo())
    v, w = fresh(3, False), fresh(3, True)
    print('Occupancy words and failed joint rank tests, straight and exchange', v,w)
    assert v == (16384,0) and w[1] > 0
