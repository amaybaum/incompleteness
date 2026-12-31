"""Exhaustive finite checks for native.md. Python 3, standard library."""
from itertools import product

BITS = (0, 1)
# x, y, z periods. No direction has repeated neighbours.
X, Y, Z = 24, 3, 5
SPACE = list(product(range(X), range(Y), range(Z)))
def at(x, y, z):
    return ((x % X) * Y + y % Y) * Z + z % Z
NB = [(at(x-1,y,z), at(x+1,y,z), at(x,y-1,z), at(x,y+1,z),
       at(x,y,z-1), at(x,y,z+1)) for x,y,z in SPACE]

def step(p, v, rounded):
    out = []
    for i, (a,b,c,d,e,f) in enumerate(NB):
        s = v[a]+v[b]+v[c]+v[d]+v[e]+v[f]
        out.append((((s+1)//3 if rounded else s) - p[i]) % 2)
    return v, out

def prepare(t, h, xbits):
    # Leading edge reaches x=0 at 2+4*i.
    active = {(t-2-4*i-d) % X for i,b in enumerate(xbits) if b for d in BITS}
    return [int((h and z in (1,2)) or (z == 0 and x in active))
            for x,y,z in SPACE]

def main():
    count = 0
    linear = {}
    for h, *bits in product(BITS, repeat=6):
        p, v = initial = (prepare(-1,h,bits), prepare(0,h,bits))
        assert (p[0],v[0]) == (0,0)
        for t in range(1,2*X+1):
            p, v = step(p,v,True)
            assert v[0] == h * (bits+[0])[((t-2) % X)//4] * int((t-2)%4 < 2)
            if h:
                assert v == prepare(t,h,bits)
            else:
                assert all(not a for a,(x,y,z) in zip(v,SPACE)
                           if z or x in (0,1))
            count += 1
        if h:
            assert (p,v) == initial
        for _ in range(2*X):
            v,p = step(v,p,True)
        assert (p,v) == initial
        p,v = initial
        trace = bytearray()
        for _ in range(2*X):
            p,v = step(p,v,False)
            trace.extend(v)
        linear[h,tuple(bits)] = trace
    zero = (0,)*5
    for bits in product(BITS,repeat=5):
        traces = [linear[c,b] for c,b in product(BITS,(zero,bits))]
        assert all(a^b^c^d == 0 for a,b,c,d in zip(*traces))
    print(f'periods {X} x {Y} x {Z}, q=2, 64 preparations, 48 steps each')
    print(f'rounded: {count} detector ticks, 640 data slots, 64 reverse runs passed')
    print('rounded: 32 open runs repeat exactly, 32 closed runs keep the gap blank')
    print(f'selected: {32*2*X*len(SPACE)} mixed differences vanish modulo 2')
    a = linear[0,(1,0,0,0,0)][len(SPACE)]
    b = linear[1,(1,0,0,0,0)][len(SPACE)]
    print(f'selected: first bit 1 at t=2 gives {a} closed, {b} open')

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    main()
