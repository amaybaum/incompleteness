"""Replay with Python 3.9+ and assertions enabled. Standard library only."""
from collections import Counter
from functools import lru_cache
from itertools import product

BITS = (0, 1)
Z = (1, 0, -1, -2, -3)  # packing order
R = 156
PITCH = 2*R + 2
MASK = ((1 << (PITCH-1))-1)*(((1 << (PITCH*(2*R+1)))-1)//((1 << PITCH)-1))


def cell(x,y):
    return 1 << ((x+R)*PITCH+y+R)


M = cell(0,0)


@lru_cache(None)
def line(k):
    a, b = max(-R,k-R), min(R,k+R)
    if a > b:
        return 0
    return cell(a,k-a)*(((1 << ((b-a+1)*(PITCH-1)))-1)//((1 << (PITCH-1))-1))


@lru_cache(None)
def wedge(k):
    if k < 0:
        return 0
    return cell(0,k)*(((1 << ((k+1)*(PITCH-1)))-1)//((1 << (PITCH-1))-1))


@lru_cache(None)
def square(r):
    return cell(-r,-r)*((1 << (2*r+1))-1)*(((1 << (PITCH*(2*r+1)))-1)//((1 << PITCH)-1))


def force(a,b,c,d,e,f):
    u,v = a^b^c,d^e^f
    s,t = (a&b)|(c&(a^b)),(d&e)|(f&(d^e))
    return (s|t|(u&v)) & ~(s&t&(u|v))


EDGES = {0: [], 2: [(4,-1,-1),(4,1,1)],
         5: [(0,0,0)]+[(4,i,-i) for i in (-2,-1,0,1)]}
TAPS = {n:[(z,cell(x,y)) for z,x,y in sites] for n,sites in EDGES.items()}


def rounded(total):
    return ((total+1)//3)%2


def step(p,q,link=0):
    h = (0,)+q+(0,)
    out = [old ^ (MASK & force(a<<PITCH,a>>PITCH,a<<1,a>>1,h[i],h[i+2]))
           for i,(old,a) in enumerate(zip(p,q))]
    if link:
        # Replace the forcing at the affected sites by counting all their
        # actual neighbours, including both directions of every added edge.
        for z,x,y in [(2,0,0)]+EDGES[link]:
            b = cell(x,y)
            n = sum(bool(q[z]&u) for u in (b<<PITCH,b>>PITCH,b<<1,b>>1))
            n += int(bool(h[z]&b)) + int(bool(h[z+2]&b))
            extra = sum(bool(q[i]&u) for i,u in TAPS[link]) if z==2 else int(bool(q[2]&M))
            if rounded(n) != rounded(n+extra):
                out[z] ^= b
    return tuple(out)


def sheets():
    # All 3 by 3 seeds in the parity of an even probe. Independent scalar
    # recurrence for the undriven memory plane, then a direct rectangle OR.
    sites = list(product(range(-1,2),repeat=2))
    u = 6
    counts = [0,0,0]
    for code in range(512):
        seed = {s for j,s in enumerate(sites) if code>>j&1}
        def init(t):
            A = {s for s in seed if (sum(s)-t)%2==0}
            return A, (line(t-u),0,sum(cell(*s) for s in A),0,line(t-u))
        last,p = init(-1)
        cur,q = init(0)
        hits = set()
        for t in range(14):
            hits.update((x,y) for x,y in cur if t == u+x+y)
            for x,y in product(range(-2,4),repeat=2):
                if t != u+x+y+1:
                    continue
                expect = any(i<=x and j<=y for i,j in hits)
                assert bool(q[1]&cell(x,y)) == bool(q[3]&cell(x,y)) == expect
                if (x,y)==(0,0):
                    counts[0] += expect
                if (x,y)==(3,0):
                    assert expect == any(j<=0 for i,j in seed)
                    counts[1] += expect
                if (x,y)==(3,3):
                    assert expect == bool(seed)
                    counts[2] += expect
            toggled = {(x,y) for x,y in sites if sum(s in cur for s in
                       ((x-1,y),(x+1,y),(x,y-1),(x,y+1)))>=2}
            last,cur = cur,last^toggled
            p,q = q,step(p,q)
    print("512 seeds, 18432 paired face comparisons. Positive at origin, axial, diagonal:",counts)


def program(data):
    # Each event is specified independently of the old bit.
    _,v,c,d,w,e,f = data
    return [(a,kind,b) for base,target,first,second in ((8,v,c,d),(62,w,e,f))
            for a,kind,b in ((base,'clear',0),(base+13,'load',target),
                             (base+26+1-first,'read',first),(base+40+1-second,'read',second))]


def rails(events,t,link):
    top = bottom = 0
    for a,kind,b in events:
        if kind == 'load':
            if link == 5:
                if b:
                    bottom |= line(t-a)
                else:
                    top |= line(t-a)
            else:
                bottom |= line(t-(a-2)) | line(t-(a+4-2*b))
        else:
            top |= line(t-a)
            if kind == 'read':
                bottom |= line(t-a)
    return top,bottom


def predict(old,events,t,link):
    # Independent geometric solution, never used in the time step.
    top,bottom = rails(events,t,link)
    mid = upper = lower = 0
    for a,kind,b in events:
        r = t-a
        if r < 0:
            continue
        if kind == 'load':
            if r >= 1:
                old = int(bool(link))*b
        elif old and a%2==0:
            upper |= wedge(r-1)
            if kind == 'read':
                lower |= wedge(r-1)
                if r == 2:
                    old = 0
            if r >= 3:
                mid |= wedge(r-2)
                if kind == 'clear':
                    old = 0
    if old and t%2==0:
        mid |= M
    return top,upper,mid,lower,bottom


def history(data,link):
    old,v,c,d,w,e,f = data
    events = program(data)
    def init(t):
        a,b = rails(events,t,link)
        return a,0,M if old and t==0 else 0,0,b
    p,q = initial = init(-1),init(0)
    # Fixed readings, including two reads before each subsequent reset or end.
    expected = {}
    for start,prior,target,h,j in ((8,old,v,c,d),(62,v if link else 0,w,e,f)):
        val = target if link else 0
        for x in (8,24):
            expected[start+x+1,1,x] = prior
        for time,bit in ((start+26,h),(start+40,j)):
            for layer in (1,3):
                for x in (0,8,24):
                    expected[time+1+x,layer,x] = val*bit
        for dt in (20,32,46):
            expected[start+dt,2,0] = val
    tested = 0
    for t in range(128):
        pred = predict(old,events,t,link)
        assert all(not ((a^b)&square(R-t)) for a,b in zip(q,pred)), (data,t,link)
        for (tick,z,x),value in expected.items():
            if t==tick:
                assert bool(q[z]&cell(x,0)) == value, (data,t,z,x)
                tested += 1
        if t < 127:
            p,q = q,step(p,q,link)
    assert tested == 34
    for _ in range(127):
        p,q = step(q,p,link),p
    assert (p,q) == initial


def sparse_controls():
    # Separate sparse cubic calculation. One clear at 8, write doublet,
    # positive probe at 34. No walls or removed cells. Delete each edge
    # in turn or mistime the second pulse.
    m = (0,0,-1)
    taps = ((-1,-1,-3),(1,1,-3))
    offsets = ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
    totals = Counter()
    for mask,delta,old in product(range(4),(-1,0,1,2),BITS):
        def init(t):
            events = ((8,1),(19,-3),(23+delta,-3),(34,1),(34,-3))
            return {(x,t-a-x,z) for a,z in events for x in range(-50,51)} | ({m} if old and not t else set())
        p,q = init(-1),init(0)
        for t in range(44):
            if t==17:
                assert ((8,0,0) in q) == old
            if t==35 or t==43:
                for z in (0,-2):
                    assert ((t-35,0,z) in q) == (mask==3 and delta==0)
            counts = Counter((x+i,y+j,z+k) for x,y,z in q for i,j,k in offsets)
            for j,v in enumerate(taps):
                if mask>>j&1:
                    counts[m] += int(v in q)
                    counts[v] += int(m in q)
            p,q = q,p^{v for v,n in counts.items() if rounded(n)}
        totals[int(mask==3 and delta==0)] += 1
    print("32 sparse controls, positive:",totals[1],"silent:",totals[0])


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions are required")
    for a in product(BITS,repeat=6):
        assert force(*a)==int(2<=sum(a)<=4)
    sheets()
    sparse_controls()
    for link in (0,2,5):
        for data in product(BITS,repeat=7):
            history(data,link)
        print("added edges",link,"128 histories, 16384 central slices, 4352 readings, 128 reversals")
    print("PASS")
