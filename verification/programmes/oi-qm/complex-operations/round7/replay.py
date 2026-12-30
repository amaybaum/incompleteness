"""Direct cubic checks with no graph changes. Run python3 -I -B replay.py."""
from collections import Counter
from itertools import product

DELTAS = ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
M = (0,0,-1)


def step(p, q):
    n = Counter((x+i,y+j,z+k) for x,y,z in q for i,j,k in DELTAS)
    return p ^ {v for v,c in n.items() if ((c+1)//3)%2}


def run(points, inputs, horizon):
    # Crop to a backward cone in horizontal coordinates, retaining every z.
    G = horizon+8
    def init(t):
        s = {(x,y,z) for x,y,z in points if (t+x+y+z)%2}
        for u,z in inputs:
            s.update((i,t-u-i,z) for i in range(-G-1,G+2))
        return s
    p,q = init(-1),init(0)
    out = []
    for t in range(horizon+1):
        out.append(q)
        p,q = q,{v for v in step(p,q) if abs(v[0])+abs(v[1]) <= G-t-1}
    return out


def inputs(pair, mask):
    # Positive queries arrive at 34 and 48. Send a real late pair for zero.
    cmds = [(8,1),(62,1)]+[(abs(u),-3 if u<0 else 1) for u in pair]
    for j,u in enumerate((34,48)):
        cmds.extend((u+1-((mask>>j)&1),z) for z in (1,-3))
    return cmds


def results(history):
    def at(u,x,z):
        return int((x,0,z) in history[u+x+1])
    return ([int(M in history[t]) for t in (28,40,54)],
            [at(a,x,z) for a in (34,48) for x in (0,8) for z in (0,-2)],
            [at(a,x,0) for a in (8,62) for x in (0,8)])


def check_rays():
    # Exhaust the active parity in two small boxes. Both faces can start active.
    for y0 in (0,1):
        box = list(product((-1,0),(y0,y0+1),(0,-1,-2)))
        bright = 0
        for code in range(4096):
            seed = {v for i,v in enumerate(box) if code>>i&1}
            h = run(seed,[(4,1),(4,-3)],8)
            seen = any((3,0,z) in h[8] for z in (0,-2))
            dark_half = not any(y<=0 for x,y,z in seed)
            if dark_half:
                free = run(seed,[],4)
                contact = any((x,1,z) in free[4+x] for x in (-1,0) for z in (0,-2))
                assert seen == contact
            else:
                assert seen
            bright += int(seen)
        print("box y minimum",y0,"positive on at least one ray",bright,"of 4096")


def check_seed():
    sites = list(product((-3,),range(1,7),(0,-1,-2)))
    seed = {s for i,s in enumerate(sites) if 150658 >> i & 1}
    print("seed",sorted(seed))
    idle = run(seed,[(u,z) for u in (8,34,48,62) for z in (1,-3)],71)
    assert results(idle) == ([0]*3,[0]*8,[0]*4)
    records = {}
    for pair in ((12,),(-16,-24),(-19,-23),(-19,-25)):
        for mask in (3,0,1,2):
            h = run(seed,inputs(pair,mask),71)
            test = results(h)
            records[pair,mask] = test
            if pair == (12,):
                assert test == ([0]*3,[0]*8,[0]*4)
            if pair == (-16,-24):
                assert (8,0,-2) in h[33]
                assert test[0] == [1]*3
            print(pair,mask,test)
    assert records[(-16,-24),3] == ([1]*3,[1]*8,[0,0,1,1])
    assert records[(-16,-24),0][1] == [0,0,0,0,0,1,0,0]
    for mask in range(4):
        assert records[(-19,-23),mask] == records[(-19,-25),mask]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    check_rays()
    check_seed()
    print("PASS")
