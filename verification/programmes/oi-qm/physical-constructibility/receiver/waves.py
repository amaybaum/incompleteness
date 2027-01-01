"""Exact binary propagation. Integers represent GF(2) linear forms in free slots.
No search over topologies. Verify every start on each listed graph by linearity."""
from functools import reduce
from operator import xor
from itertools import product
import json

def ps(rows):
    return reduce(xor, rows, 0)

def rank(rows):
    pivots = {}
    for x in rows:
        while x:
            k = x.bit_length()
            if k not in pivots:
                pivots[k] = x
                break
            x ^= pivots[k]
    return len(pivots)

class Graph:
    def __init__(self):
        self.E, self.q, self.p = [], [], []
        self.n = 0

    def var(self):
        self.n += 1
        return 1 << (self.n - 1)

    def nodes(self, n):
        start = len(self.E)
        ids = list(range(start, start+n))
        self.E.extend(set() for _ in ids)
        self.q.extend(0 for _ in ids)
        self.p.extend(0 for _ in ids)
        return ids

    def link(self, i, j):
        assert j != i and i not in self.E[j]
        self.E[i].add(j)
        self.E[j].add(i)

    def ring(self):
        r = self.nodes(12)
        for i in range(12):
            self.link(r[i-1], r[i])
        self.q[r[0]], self.p[r[0]] = self.var(), self.var()
        self.q[r[11]] = self.var()
        for i in range(1,11):
            self.p[r[i]] = self.var()
        return r

    def path(self, L, src):
        a = self.nodes(L)
        for u,v in zip(a,a[1:]):
            self.link(u,v)
        for u in src:
            self.link(u,a[0])
        return [None]+a  # index by distance

    def pair(self, L, src, free=False):
        a,b = self.path(L, src), self.path(L, src)
        if free:
            for u,v in zip(a[1:],b[1:]):
                self.q[u] = self.q[v] = self.var()
                self.p[u] = self.p[v] = self.var()
        return a,b

    def sensor(self, L, r, free=False):
        a,_ = self.pair(L,[r[8]],free)
        b,_ = self.pair(L,[r[9],a[1]],free)
        return b

    def run(self, T):
        q,p = self.q,self.p
        for _ in range(T+1):
            yield q,p
            q,p = [y ^ ps(q[i] for i in e) for e,y in zip(self.E,p)],q

def control():
    g = Graph()
    r = g.ring()
    hist = [q for q,p in g.run(36)]
    assert hist[0:12] == hist[12:24] == hist[24:36]
    assert rank(q[i] for i in (8,9) for q in hist[:12]) == 13
    assert rank(q[9] for q in hist[:12]) == 8
    for fail in ('single','unequal'):
        g = Graph()
        r = g.ring()
        a = g.path(8,[r[8]])
        if fail == 'unequal':
            b = g.path(8,[r[8]])
            g.q[b[1]] = g.var()
        hit = next(t for t,(q,p) in enumerate(g.run(8)) if q[:12] != hist[t])
        yield dict(negative=fail, first_difference=hit)

def calibrated(L=8,T=6):
    g = Graph()
    r = g.ring()
    b = g.sensor(L,r,True)
    ref = Graph()
    ref.ring()
    for (q,p),(s,a) in zip(g.run(4*L),ref.run(4*L)):
        assert (q[:12],p[:12]) == (s,a)
    q,p = list(g.run(T))[-1]
    obs = [q[b[T-3]],q[b[T-4]]]
    rows = q[12:]+p[12:]
    mask = (1<<13)-1
    assert [x & mask for x in obs] == [1,2]
    assert rank(rows) == rank(x & ~mask for x in rows) == 4*L
    checks = [x & ~mask for x in obs]
    assert rank(checks) == 2
    for cal in ([],[0],[1],[0,1]):
        # Free source and constrained apparatus. Eliminate pivot bits of each check.
        data,eqs = rows.copy(),[checks[i] for i in cal]
        while eqs:
            h = eqs.pop()
            bit = h & -h
            eqs = [x^h if x&bit else x for x in eqs]
            data = [x^h if x&bit else x for x in data]
        k = len(cal)
        assert rank(data) == 4*L
        assert rank(x & ~mask for x in data) == 4*L-k
        assert [i for i in range(13) if rank(data+[1<<i]) == rank(data)] == cal
        yield dict(L=L,T=T,selected=cal,check_masks=[hex(checks[i]>>13) for i in cal],
                   k=k,apparatus_sites=4*L,ready_dim=4*L-k,export_bits=k,
                   hits_by_XY=[[2048 if i in cal else 1024 for i in (0,1)]+
                               [2048//(2**(2-k))] for _ in range(4)],
                   missed=0)

def stream(n):
    # Two parallel banks. Compare both pairs. A third line carries clock pulses.
    g = Graph()
    L = 16*n+16
    banks = [[g.ring() for _ in range(n)] for _ in range(2)]
    buses = []
    for bank in banks:
        taps = []
        for i,r in enumerate(bank):
            s = g.sensor(L,r)
            d = 1+16*i
            taps.extend([s[d],s[d+12]])
        buses.append(g.pair(L,taps)[0])
    c = 3
    diff,_ = g.pair(L,[bus[c] for bus in buses])
    clk = g.path(3*L+1,[])
    deadlines = [c+1+16*i+4 for i in range(n)]
    for t in deadlines:
        j = 2*L-t
        g.q[clk[j]] = 1 << g.n
        g.p[clk[j-1]] = 1 << g.n
    ref = Graph()
    for _ in range(2*n):
        ref.ring()
    saved = {}
    for t,((q,p),(a,z)) in enumerate(zip(g.run(L),ref.run(L))):
        assert q[:24*n] == a and p[:24*n] == z
        assert q[clk[2*L]] == ((1<<g.n) if t in deadlines else 0)
        if t in deadlines:
            i = deadlines.index(t)
            for h,bus in enumerate(buses):
                X = 1 << (13*(h*n+i))
                assert (q[bus[c+1]],q[bus[c]],p[bus[c]]) == (X,2*X,X)
            val = ps(1<<(13*(h*n+i)) for h in range(2))
            saved[t+1] = val
            saved[t+2] = val*2
        if t in saved:
            assert q[diff[2]] == saved[t]
    return dict(banks=2,length=n,horizon=L,free_bits=g.n,vertices=len(g.E),
                max_degree=max(map(len,g.E)),deadlines=deadlines,missed=0,errors=0)

def price():
    # Bias one calibration coordinate while keeping the other fixed. Two draws
    # are distinct preparations here. No conditional switching in the host.
    for m in (0,1,2,3,4):
        err = [0]*m+[1]*(4-m)
        hits = sum((x^e)==x for x,e in product((0,1),err))
        assert hits == 2*m
        yield hits

if __name__ == '__main__':
    assert __debug__
    print(json.dumps(dict(negative=list(control()),calibrated=list(calibrated()),
                     trains=[stream(n) for n in (1,2,3,8)],density=list(price())),indent=2))
