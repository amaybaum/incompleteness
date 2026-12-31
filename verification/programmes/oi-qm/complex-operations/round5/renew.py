"""Python 3.9+, run with python3 -I -B renew.py from this directory."""
from functools import lru_cache
from itertools import product
from pathlib import Path
import sys

root = Path(__file__).resolve().parent.parent
sys.path[:0] = [str(root/"round3"), str(root/"round4")]
from memory import step, M, O, LOW
from rewrite import fuel, plan, source_lines

BITS = (0, 1)
Z = (1, 0, -1, -2, -3)


def row(j):
    return (0, j-2, -1)


def rest(m, r):
    # Pairs of consecutive time slices are the physical code.
    js = ((0,2), (3,), (0,2), (1,3), (0,), (1,3))[r % 6] if m else ((0,), (3,))[r % 2]
    return {row(j) for j in js}


def ray(k, z):
    return {(x,k-x-2,z) for x in range(k+1)}


def local_table():
    # Compare the entire interior inside an exact finite cone to the table.
    # At ticks 9 and 10 the outgoing packet and free row separate.
    for m in BITS:
        for hit in BITS:
            def state(t):
                return rest(m,t) | {(x,t-2-x,z) for z in (1,-3) for x in range(-50,51) if hit}
            p,q = state(-1),state(0)
            values = []
            for t in range(17):
                inner = {a for a in q if abs(a[0])+abs(a[1]) <= 42-t and a[2] not in (1,-3)}
                faces = {a for a in inner if a[2] in (0,-2)}
                assert faces == (ray(t-1,0) | ray(t-1,-2) if hit else set())
                for z in (1,-3):
                    actual = {a for a in q if a[2]==z and abs(a[0])+abs(a[1]) <= 42-t}
                    expected = {a for a in state(t) if a[2]==z and abs(a[0])+abs(a[1]) <= 42-t}
                    assert actual == expected
                if hit and t <= 10:
                    tab = ("0 3 - 13 02 - 02 13 0 13 02", "02 3 2 13 0 - 0 3 0 3 0")[m].split()
                    rowset = {row(int(j)) for j in tab[t] if j != "-"}
                    tail = ray(t-2,-1) - {row(i) for i in range(4)}
                    assert inner == faces | rowset | tail
                values.append(int(M in q))
                if hit and t >= 9:
                    want = rest(1-m,t-16) | ray(t-1,0) | ray(t-1,-2) | ray(t-2,-1)
                elif not hit:
                    want = rest(m,t)
                else:
                    want = None
                if want is not None:
                    assert inner == want, (m, hit, t, inner^want)
                p,q = q,step(p,q)
            assert values[8] == m*(1-hit)
            print("local", m, "hit", hit, "M ticks 0..16", "".join(map(str,values)))


# A second implementation packs one x,j square per layer into a Python integer.
# Fixed zero edges with a blank guard bit. We only infer infinite-lattice results
# in the shrinking region that cannot depend on those edges.
H = 196
R = H+8
P = 2*R+2
BOARD = ((1 << (2*R+1))-1) * (((1 << (P*(2*R+1)))-1)//((1 << P)-1))


def bit(x,j):
    return 1 << ((x+R)*P+j+R)


@lru_cache(None)
def diagonal(k):
    low,hi = max(-R,k-R),min(R,k+R)
    if hi < low:
        return 0
    return bit(low,k-low)*(((1 << ((P-1)*(hi-low+1)))-1)//((1 << (P-1))-1))


def force(a,b,c,d,e,f):
    # Count two triples separately. Each has a low bit and a carry bit.
    l1,l2 = a^b^c, d^e^f
    h1,h2 = (a&b)|(c&(a^b)), (d&e)|(f&(d^e))
    return (h1|h2|(l1&l2)) & ~(h1&h2&(l1|l2))


def advance(p,q):
    a = (0,)+q+(0,)
    return tuple(old ^ (BOARD & force(x<<P,x>>P,x<<1,x>>1,a[i],a[i+2]))
                 for i,(old,x) in enumerate(zip(p,q)))


def packed(points):
    result = [0]*5
    for x,y,z in points:
        if max(abs(x),abs(y+2)) <= R:
            result[1-z] |= bit(x,y+2)
    return tuple(result)


def cycles(old,toggle,c,again,d):
    # Pulse times relative to x=j=0, with no changes once launched.
    slots = []
    requests = {}
    strobes = {0:old}
    m = old
    for base,flip,message in ((12,toggle,c),(104,again,d)):
        slots += [base+16*i+1-flip for i in range(3)]
        m ^= flip
        read = base+48
        strobes[read] = m
        slots += [read+12*message,read+12*message+16]
        requests[read+8] = m*message
        strobes[read+44] = m
    assert min(b-a for a,b in zip(slots,slots[1:])) >= 15
    def prep(t):
        outer = sum(diagonal(t-u) for u in slots)
        return outer,0,packed(rest(old,t))[2],0,outer
    p,q = seed = (prep(-1),prep(0))
    for t in range(H+1):
        if t in strobes:
            for state,r in ((p,-1),(q,0)):
                assert state[2] & CORE == packed(rest(strobes[t],r))[2], (strobes,t,r)
                assert not ((state[1]|state[3])&CORE)
        if t in requests:
            assert int(bool(q[2]&bit(0,2))) == requests[t]
        # The earlier detector on the faces sees the clock, regardless of m.
        for z in (1,3):
            assert bool(q[z]&bit(0,2)) == any(u%2==0 and t==u+3 for u in slots)
        if t in slots or t-2 in slots:
            assert q[0]&bit(0,0 if t in slots else 2)
            assert q[4]&bit(0,0 if t in slots else 2)
        if t < H:
            p,q = q,advance(p,q)
    for _ in range(H):
        p,q = advance(q,p),p
    assert (p,q) == seed


def one_refill():
    answers = []
    for a,b in product(BITS, repeat=2):
        slots,reads = plan(a,b,1,1,1,1,0)
        def prep(t):
            return source_lines(t,slots,125) | fuel(t,56) | ({M} if t==0 else set())
        p,q = prep(-1),prep(0)
        out = []
        for t in range(111):
            if t in (50,64,74,86,100,110):
                assert M not in p and (M in q) == (t in (64,74))
            if t-1 in reads:
                assert (O in q) == (LOW in q)
                assert (0,0,1) in p and (0,0,-3) in p
                out.append(int(O in q))
            p,q = q,step(p,q)
        assert out == [1,0]
        answers.append(out)
    print("old channel, one supplied packet, two positive requests", answers)


CORE = sum(bit(0,j) for j in range(4))
if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    for vals in product(BITS,repeat=6):
        assert force(*vals) == int(2 <= sum(vals) <= 4)
    local_table()
    one_refill()
    for case in product(BITS,repeat=5):
        cycles(*case)
    print("32 histories, 64 toggles or holds, 64 local replies, 64 recoveries, 32 box reversals")
    print("PASS")
