"""Independent rounded controls for OI 2173. Python 3 standard library."""
from itertools import product
from fractions import Fraction
from math import log2

assert __debug__
pairs = range(4)
digits = range(8)
arms = (-4, -2, 2, 4)
contacts = [(-j % 4, j, w) for w in (-3, 3) for j in range(4)]
probes = [(3, 0, 0), (0, 1, 0), (0, 0, -1)]


def bias(sites, bit):
    out = {}
    for j, w in product(range(4), sites):
        out[(-j % 4, j, w)] = (-1)**j * bit(w)
    return out


marker = bias(arms, lambda w: 1)


def ask(q):
    return bias(arms, lambda w: (-1)**(arms.index(w)+q))


def load(x):
    return bias((-3, 3), lambda w: 1-((x >> int(w < 0)) & 1))


class Field:
    def __init__(self, radius):
        self.L = L = 2 * radius + 1
        self.sites = list(product(range(4), range(4), range(L)))
        self.n = len(self.sites)
        self.adj = []
        for i, j, w in self.sites:
            self.adj.append(tuple(self.ix((i+di, j+dj, w+dw))
                                  for di, dj, dw in ((0,1,0),(0,-1,0),(1,0,0),
                                                     (-1,0,0),(0,0,1),(0,0,-1))))

    def ix(self, pos):
        i, j, w = pos
        return (4*(i % 4) + j % 4)*self.L + w % self.L

    def advance(self, u, v, drive=None):
        t = [((v[a]+v[b]+v[c]+v[d]+v[e]+v[f]+1)//3 - old) & 7
             for old, (a,b,c,d,e,f) in zip(u, self.adj)]
        if drive:
            for site, inc in drive.items():
                k = self.ix(site)
                t[k] = (t[k]+inc) & 7
        return t

    def read(self, v):
        return sum((1-(v[self.ix(contacts[k])] & 1)) << j for j,k in enumerate((4,0)))


def timing(asymmetric):
    # Common end at tick 45, just after the second acquisition.
    # Build all preimages, varying the second input before the first.
    g = Field(60)
    end = [[3]*g.n, [3]*g.n]
    if asymmetric:
        end = [[(k*k//39+7*k+2*j)%8 for k in range(g.n)] for j in range(2)]
    y2 = g.read(end[1])
    for request in range(2):
        replay = set()
        fallback = {}
        hit = last = original = product_sum = 0
        for v in pairs:
            plan = {0:ask(request), 44:marker, 45:load(v)}
            a,b = end
            for tick in range(45,-3,-1):
                a,b = g.advance(b,a,plan.get(tick)),a
            y1 = g.read(b)
            x,y = a,b
            for tick in range(-2,46):
                x,y = y,g.advance(x,y,plan.get(tick))
                if tick == 44:
                    e2 = 3 ^ g.read(g.advance(x,y))
            assert [x,y] == end and e2 == y2 ^ v
            if e2:
                fallback[e2] = y1
            for u in pairs:
                before = g.advance(b,a,load(u))
                assert g.advance(before,a,load(u)) == b
                replay.add((bytes(before),bytes(a),u,v))
                e1 = y1 ^ u
                err = e1 if e2 else e2
                hit += err == 0
                last += e2 == 0
                original += (17,0,0,3)[err]
                retained = [e1,e2] if e2 else [e2]
                product_sum += (4**len(retained)) * (not any(retained))
        assert (len(replay),hit,last,original,product_sum) == (16,7,4,128,16)
        values = [fallback[e] for e in range(1,4)]
        assert values == ([[2,1,3],[2,3,3]][request] if asymmetric else [0,0,0])
        extra = sum(-log2(values.count(y)/3)/4 for y in values)
        bits = -0.25*log2(0.25)-0.75*log2(0.75)
        print("patterned" if asymmetric else "all 3", "direction", request,
              "preimages", len(replay), "early/last", Fraction(hit,16), Fraction(last,16),
              "early label", Fraction(original,320), "stake total", product_sum)
        print("fallback estimates in E2 order 01/10/11",values,
              "H(time), H(time,estimate) on this fibre",f"{bits:.9f}",f"{bits+extra:.9f}")


# Entries for consecutive tags, in lexicographic error order.
P = [(1,4,4,0), (4,1,0,4), (4,0,1,4), (3,1,1,0),
     (5,0,0,5), (3,1,1,0), (6,0,0,6), (3,1,1,0)]
Q = [(4,1,1,3), (1,4,3,1), (1,3,4,1), (4,0,0,1),
     (5,0,0,5), (4,0,0,1), (6,0,0,6), (4,0,0,1)]


def masses(x, a,b,c):
    # Invert the drive on three observed positions to recover input classes.
    u,v = divmod(x,2)
    raw = ((a-1+u) % 8, (b+1-u) % 8, (c-1+v) % 8)
    tag = sum(raw[:2]) % 8
    error = 2*(raw[0] % 2) + raw[2] % 2
    return P[tag][error], Q[tag][error]


def tables():
    assert sorted(sum(P,())) == sorted(sum(Q,()))
    for x in pairs:
        partials = [[0]*64 for i in range(3)]
        dist = 0
        totals = [0,0]
        for a,b,c in product(digits,repeat=3):
            w,z = masses(x,a,b,c)
            totals[0] += w
            totals[1] += z
            dist += abs(w-z)
            for part,k in zip(partials,(8*a+b,8*a+c,8*b+c)):
                part[k] += w-z
        assert totals == [1024,1024] and not any(sum(partials,[]))
        assert Fraction(dist,2048) == Fraction(3,8)
    print("four loads, proper-pair marginal differences zero, joint TV", Fraction(dist,2048))
    for t in (P,Q):
        m = list(map(sum,zip(*t)))
        assert m == [29,8,8,19]
        assert sum(map(sum,t)) == 64
        print("tagged table aggregate", m, "error parity hit", Fraction(m[0]+m[3],64))


def response():
    # At all three apertures, different fourth inputs can share a value
    # during quadrature. Each individual output depends on only one of them.
    def d(p,q):
        x,y,z = [abs(a-b) for a,b in zip(p,q)]
        return min(x,4-x) + min(y,4-y) + z
    active = [[i for i,s in enumerate(contacts) if d(s,p) <= 4] for p in probes]
    assert active == [[0,1,4,5],[0,1,4,5],[0,1,3,4]]
    assert d(contacts[1], contacts[4]) == 8
    print("radius-four contact lists", active)
    g = Field(7)
    old = [3]*g.n
    c = old.copy()
    for p,inc in marker.items():
        c[g.ix(p)] += inc
    base = g.advance(old,c)
    assert all(y == 3 for k,y in enumerate(base) if k not in {g.ix(p) for p in contacts})
    for q in range(2):
        counts = [[[0]*8 for _ in probes] for x in pairs]
        turn = ask(q)
        for a,b,r,v in product(digits,repeat=4):
            post = base.copy()
            for j,digit in zip((0,1,4,3,5),(a,b,r,v,v)):
                post[g.ix(contacts[j])] = digit
            u,w = c,post
            for tick in range(-2,2):
                u,w = w,g.advance(u,w,turn if tick == 0 else None)
            for x in pairs:
                A,B = masses(x,a,b,r)
                for i,p in enumerate(probes):
                    counts[x][i][w[g.ix(p)]] += A-B
        delta = [0,0,3,-2,-1,0,0,0]
        for x in pairs:
            sign = (-1)**sum(divmod(x,2))
            assert counts[x] == [[sign*y for y in delta]]*2 + [[0]*8]
        print("tick +1, request",q,"even parity P minus Q over 8192",counts[0])


if __name__ == '__main__':
    timing(False)
    timing(True)
    tables()
    response()
