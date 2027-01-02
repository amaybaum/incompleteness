"""Independent sparse full lattice replay on integer representatives, no dependencies."""
from itertools import product
from collections import Counter

def neighbors(v):
    x, y, z = v
    return ((x-1,y,z), (x+1,y,z), (x,y-1,z), (x,y+1,z), (x,y,z-1), (x,y,z+1))

def step(q, b, state):
    p, c = state
    # Outside this set all seven inputs are b, and the output is b.
    sites = set(p) | {u for v in c for u in neighbors(v)}
    new = {}
    for v in sites:
        s = sum(c.get(u, b) for u in neighbors(v))
        z = ((s+1)//3 - p.get(v,b)) % q
        if z != b:
            new[v] = z
    return c, new

def code(b, a, t):
    s = 2*t-1
    p = {(0,0,0):b+s, (2,0,0):b-1, (1,1,0):b+1-2*a,
         (0,2,0):b-1, (2,2,0):b-s}
    c = {(1,0,0):b+s, (1,2,0):b-s}
    if a:
        c.update({(0,1,0):b-1, (2,1,0):b-1})
    return p,c

def rotate(state):
    return tuple({(2-x,2-y,z): v for (x,y,z),v in field.items()} for field in state)

def tick_many(q, b, state, n):
    for _ in range(n):
        state = step(q, b, state)
    return state

def tests():
    sites = {(x,y,0) for x,y in product(range(3),repeat=2)}
    count = 0
    for (q,b),a,t in product([(3,1), (4,1), (4,2), (8,3), (20,10), (65536,32768)], range(2), range(2)):
        s = code(b, a, t)
        assert rotate(s) == code(b, a, 1-t)
        for i in range(1,49):
            s = step(q,b,s)
            assert all(set(d) <= sites and all(abs(v-b)==1 for v in d.values()) for d in s)
            if i%12 == 0:
                assert s == code(b, a, t ^ (a*(i//12%2)))
            count += 1
    print('Exact full-field ticks', count)
    # Four independent spectator assignments for each input. This also covers
    # arbitrary classical correlations by mixing these deterministic rows.
    for a,t,u,v in product(range(2),repeat=4):
        def marked(target):
            p,c = code(3,a,target)
            p[(5,1,0)], c[(5,1,0)] = 2+2*u, 2+2*v
            return p,c
        assert tick_many(8,3,marked(t),12) == marked(t^a)
    print('Spectator rows', 16)
    # With one changed older reference, charge every failed run.
    failures = Counter()
    for a,t in product(range(2),repeat=2):
        s = code(3,a,t)
        del s[0][(2,0,0)]
        end = tick_many(8,3,s,12)
        failures['reset'] += end != code(3,a,t^a)
        pointer = end[1].get((1,0,0),3)
        control = end[0].get((1,1,0),3)
        failures['pointer_code'] += pointer != 2+2*(a^t)
        failures['control_code'] += control != 4-2*a
        failures['pointer_bit'] += (pointer > 3) != bool(a^t)
        failures['control_bit'] += (control < 3) != bool(a)
        failures['leak'] += any(set(d)-sites for d in end)
    assert dict(failures) == dict(reset=4, pointer_code=1, control_code=1,
                                  pointer_bit=0, control_bit=1, leak=3)
    print('One faulty reference, failures over 4 rows', dict(failures))
    for a,t in product(range(2),repeat=2):
        def line(target):
            d = {(i,0,0):1 for i,x in enumerate((a,target,1)) if x}
            return d, d.copy()
        assert tick_many(2,0,line(t),2) == line(a^t)
    print('Binary line rows',4)

if __name__ == '__main__':
    tests()
