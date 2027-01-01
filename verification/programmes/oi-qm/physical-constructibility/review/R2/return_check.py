"""R2. Independent port-load and delivery tests. No packet imports."""
from functools import reduce
from itertools import product
from operator import xor
import json

assert __debug__

def total(masks):
    return reduce(xor, masks, 0)

class Field:
    def __init__(self):
        self.vertices = {}
        self.edges = []
        self.mates = []
    def add(self, n=1):
        number = len(self.vertices)
        path = list(range(number, number+n))
        for j in path:
            self.vertices[j] = set()
        for i, j in zip(path, path[1:]):
            self.link(i,j)
        return path
    def link(self,i,j):
        assert i != j and i not in self.vertices[j]
        self.vertices[i].add(j)
        self.vertices[j].add(i)
        self.edges.append((i,j))
    def ring(self):
        r = self.add(12)
        self.link(r[0], r[-1])
        return r
    def pair(self, n, *drivers):
        paths = [self.add(n) for _ in range(2)]
        for z in drivers:
            for path in paths:
                self.link(path[0],z)
        self.mates.extend(zip(*paths))
        return paths
    def cost(self):
        return [len(self.vertices), len(self.edges), max(map(len, self.vertices.values()))]
    def step(self, state):
        current, old = state
        launch = old.copy()
        for i,j in self.edges:
            launch[i] ^= current[j]
            launch[j] ^= current[i]
        return launch, current
    def blank(self):
        return [0]*len(self.vertices),[0]*len(self.vertices)
    def symbolic(self):
        return [1<<(2*i) for i in self.vertices], [2<<(2*i) for i in self.vertices]
    def history(self, state, steps):
        for _ in range(steps+1):
            yield state
            state = self.step(state)

def span(vectors):
    # Keep the least available pivot. Re-eliminate against every pivot already chosen.
    piv = {}
    for vector in vectors:
        for flag,mask in piv.items():
            if vector & flag:
                vector ^= mask
        if vector:
            piv[vector & -vector] = vector
    return list(piv.values())

def cost(rows):
    # Split off one hyperbolic plane at a time by symplectic orthogonalization.
    def pair(x, y):
        return (((x & (y>>1)) ^ (y & (x>>1))) & even).bit_count() & 1
    even = sum(1<<i for i in range(0,max(r.bit_length() for r in rows),2))
    vectors = span(rows)
    checks = len(vectors)
    k = 0
    while vectors:
        x = vectors.pop()
        for y in vectors:
            if pair(x,y):
                vectors.remove(y)
                vectors = [z ^ (x*pair(z,y)) ^ (y*pair(z,x)) for z in vectors]
                k += 1
                break
    return [checks,k]

def install(menu):
    g = Field()
    g.ring()
    j = g.add()[0]
    a = g.pair(8,8)
    b = g.pair(8,a[0][0],9)
    x,y = b[0][2],b[0][1]
    c = g.pair(8,y,x)
    h = g.pair(8,j,*[s for index,s in enumerate((x,y)) if menu & (1<<index)])
    assert g.cost() == [77,80 + 2*menu.bit_count(),6 if menu else 4]
    start = g.symbolic()
    s = list(g.history(start,34))
    duties = [s[6][0][z] for z in (j,x,y)] + [s[7][0][v[0][0]] for v in (c,h)]
    source_mask = (1<<24)-1
    xwide, ywide = 1^(1<<23), 2^4
    assert [w & source_mask for w in duties] == [
        0,xwide,ywide,xwide^ywide,(xwide if menu&1 else 0)^(ywide if menu&2 else 0)]
    duty = [w & ~source_mask for w in duties]
    for t,site in [(6,x),(6,y),(7,c[0][0]),(7,h[0][0])]:
        assert s[t][0][site] == s[t+1][1][site]
    # Return loads at the two boundary vertices before each update.
    # No source coefficient is possible. Vanishing through h-1 is equivalent
    # to passive trajectories through h, including both current and old slots.
    all_load = [[q[path[0][0]]^q[path[1][0]] for path in [a,b,c,h]] for q,p in s]
    assert all(not v & source_mask for bank in all_load for v in bank)
    for horizon in range(1,17):
        assert len(span(sum(all_load[:horizon],[]))) == 4*horizon
    assert len(span(sum(all_load[:17],[]))) == 64
    progress = {}
    for horizon in range(1,34):
        w = span([v for bank in all_load[:horizon] for v in bank[:2]])
        assert len(w) == min(16,horizon)+min(32,horizon)
        if horizon >= 6:
            actual = [cost(w+duty[:n]) for n in (1,3,4,5)]
            expected = [
                [len(w)+1,0], [len(w)+3,2], [len(w)+4,2+int(horizon>=9)],
                [len(w)+5,2+int(horizon>=9)+int(menu in [1,2] and horizon>=10)]]
            assert actual == expected, (menu,horizon,actual)
            if horizon < 11 or horizon in [16,32,33]:
                progress[horizon] = actual[-1]
    # Stabilization after 32 boundary rows per side gives closure under one more tick.
    for full in (False,True):
        forced = [start[0][j]]
        for group in (a,b,c,h):
            places = 8 if full or group in (a,b) else 6
            for u,v in zip(*group):
                if u in group[0][:places]:
                    forced.extend(z[u]^z[v] for z in start)
        forced += [start[0][group[0][7]] ^ start[1][group[0][6]] for group in (c,h)]
        n = 67 if full else 59
        k = 2 if full else 0
        assert cost(forced) == [n,k]
        errors = duty[1:3]
        for row in errors+[total(errors)]:
            assert cost(forced+[row]) == [n+1,k+1]
        assert cost(forced+errors) == [n+2,k+2]
        assert len(span(forced+duty)) == n+2
        assert len(span(forced+[duty[0],duty[3]^total(errors),duty[4]^
            total(z for i,z in enumerate(errors) if menu & (1<<i))])) == n
        protected = 33 if full else 8
        assert len(span(forced+[v for bank in all_load[:protected] for v in bank[:2]])) == n
    # A single bit on the negative C path is compatible with both calibrations.
    tail = start[0][c[1][6]]
    assert not any(v&tail for v in duty)
    differences = [(t,i) for t,(q,p) in enumerate(s) for i in range(12) if q[i]&tail]
    assert differences[0] == (9,9)
    # A late impulse at J. Verify continued cancellation via the stabilized span.
    pulse = g.blank()
    pulse[0][j] = 1
    assert not any(v & start[0][j] for bank in all_load for v in bank[:2])
    pulse_at_7 = g.step(pulse)[0]
    assert [pulse_at_7[k[0][0]] for k in (c,h)] == [0,1]
    # Check complementing the H tail, and expose a one-tick-late request failure.
    shifted = start[0][h[0][7]]
    assert [bool(z&shifted) for z in duty] == [False]*4+[True]
    shifts = [g.step(pulse_at_7_state)[0][h[0][0]] for pulse_at_7_state in [g.step(pulse),pulse]]
    shifts.append(pulse[0][h[0][0]])
    assert shifts == [0,1,0]
    return dict(menu=menu, prices=progress, tail_first=differences[0])

def compact():
    g = Field()
    g.ring()
    a = g.pair(8,8)
    b = g.pair(8,9,a[0][0])
    q,p = g.blank()
    q[0],p[0],q[11] = 1,2,4
    for i in range(1,11):
        p[i]=4<<i
    for i,(u,v) in enumerate(g.mates):
        q[u]=q[v]=1<<(13+2*i)
        p[u]=p[v]=2<<(13+2*i)
    t = list(g.history((q,p),7))
    outputs = [t[6][0][b[0][d]] for d in [2,1]]
    assert [z & 8191 for z in outputs] == [1,2]
    noise = [z>>13 for z in outputs]
    assert noise == [0x99800060,0x66000180]
    assert len(span([r>>13 for block in t[6] for r in block[12:]])) == 32
    assert [t[7][1][b[0][d]] for d in [2,1]] == outputs
    return [hex(z) for z in noise]

if __name__ == '__main__':
    print(json.dumps(dict(installations=[install(m) for m in range(4)], checks=compact())))
