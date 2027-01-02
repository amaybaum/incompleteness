"""Full sparse three-dimensional evolution for B. Python 3.11+, no packages."""
from itertools import product

if not __debug__:
    raise RuntimeError("Assertions must be enabled")


def code(a, t=0):
    s = 2*t - 1
    return [(s, s, -1), (-a, 1 - 2*a, -a), (-1, -s, -s)]


def strip(k=0):
    """Rows 3..16+4k of either arm, ordered from its source."""
    prefix = "... .-. +++ -.. .-. +-+ ..+ -+. -.- ..."
    words = prefix + " .+. -+- -.- ..." * (k+1)
    return [tuple({".": 0, "-": -1, "+": 1}[c] for c in r) for r in words.split()]


def place(rows, b=1):
    """Dictionaries of representatives, with default b on both slices."""
    s = {}, {}
    for y, row in enumerate(rows):
        for x, v in enumerate(row):
            if v:
                s[(x+y) % 2][x, y, 0] = b + v
    return s


def pair(a, c, program, k=0, b=1, t=0):
    return place(code(a, t) + strip(k) + [(0, 1, program)]
                 + (code(c) + strip(k))[::-1], b)


def neighbors(p):
    x, y, z = p
    return ((x-1,y,z), (x+1,y,z), (x,y-1,z), (x,y+1,z), (x,y,z-1), (x,y,z+1))


def step(s, q=3, b=1):
    old, now = s
    after = {}
    for p in set(old) | {u for v in now for u in neighbors(v)}:
        v = ((1 + sum(now.get(u,b) for u in neighbors(p)))//3 - old.get(p,b)) % q
        if v != b:
            after[p] = v
    return now, after


def block(s, j, side):
    """Restore local coordinates of a square. j is the central row."""
    def pick(y):
        return y if side == 0 else 2*j - y
    return tuple({(x,pick(y),z): v for (x,y,z),v in r.items()
                  if z == 0 and 0 <= x <= 2 and 0 <= pick(y) <= 2} for r in s)


def read(s, y, b=1):
    return s[1].get((1,y,0), b)


def gate(a, c, p):
    return (a | c) if p else (a & c)


def cut(s, p):
    # Counterfactual only. No such intervention in the physical run.
    for a,c in product(range(2),repeat=2):
        m = tuple({v:u for v,u in r.items() if 14 <= v[1] <= 20} for r in s)
        m[1][1,14,0] = 2 - a
        m[1][1,20,0] = 2 - c
        for _ in range(3):
            m = step(m)
        assert read(m,17) == 2 - gate(a,c,p)


def exercise(k):
    j = 17+4*k
    stop = max(48, j+10)
    for p in range(2):
        base = pair(0,0,p,k)
        # Under zero input, the reference for both arms has period four.
        s = base
        for _ in range(4):
            s = step(s)
        assert s == base
        for a,c in product(range(2),repeat=2):
            s = pair(a,c,p,k)
            ref = base
            bare = [place(code(a)), place(code(c))]
            fail = [None, None]
            for h in range(stop+1):
                assert all(z == 0 and 0 <= x <= 2 and 0 <= y <= 2*j
                           for layer in s for x,y,z in layer)
                for i,bit in enumerate((a,c)):
                    sq = block(s,j,i)
                    if sq != bare[i] and fail[i] is None:
                        fail[i] = h
                    if h in (12,24,36):
                        assert sq == place(code(bit, 0 if h==24 else bit))
                    if h == 48 and bit:
                        assert sq != place(code(bit))
                if h in (12,36):
                    assert (read(s,2),read(s,2*j-2)) == (2-2*a,2-2*c)
                    assert (read(s,0),read(s,2*j)) == (2*a,2*c)
                if not k and h == 12:
                    # Analyst intervention. Override only the two pointers.
                    for f,g in product(range(2),repeat=2):
                        alt=tuple(layer.copy() for layer in s)
                        alt[1][1,2,0]=2-2*f
                        alt[1][1,32,0]=2-2*g
                        for tick in range(13,28):
                            alt=step(alt)
                            if tick==24:
                                assert (read(alt,14),read(alt,20))==(2-f,2-g)
                        assert read(alt,17)==2-gate(f,g,p)
                if h <= 12:
                    for u,v in zip(s,ref):
                        assert {w:x for w,x in u.items() if 2 < w[1] < 2*j-2} == {
                                w:x for w,x in v.items() if 2 < w[1] < 2*j-2}
                if 13 <= h <= j+9:
                    y = h-10
                    for u,v in zip(s,ref):
                        assert {w:x for w,x in u.items() if y < w[1] < 2*j-y} == {
                                w:x for w,x in v.items() if y < w[1] < 2*j-y}
                    assert read(s,y) == read(ref,y) - a
                    assert read(s,2*j-y) == read(ref,2*j-y) - c
                if h == 24:
                    assert (read(s,14),read(s,2*j-14)) == (2-a,2-c)
                    if not k:
                        cut(s,p)
                if h == j+9:
                    assert (read(s,j-1),read(s,j+1)) == (1-a,1-c)
                    assert s[0].get((1,j,0),1) == 0
                    assert s[1].get((2,j,0),1) == 1-p
                if h == j+10:
                    assert read(s,j) == 2 - gate(a,c,p)
                if h < stop:
                    s = step(s)
                    ref = step(ref)
                    bare = list(map(step,bare))
            for i,bit in enumerate((a,c)):
                if bit:
                    assert fail[i] == 43
                else:
                    assert fail[i] is None or fail[i] > 42
    print(f"{2*j+1} rows, 8 histories x {stop} ticks, comparison tick {j+10}")


def controls():
    # No assumption of blank targets in this second 32-history test.
    hits = 0
    for a,t,c,u,p in product(range(2),repeat=5):
        s = place(code(a,t) + strip() + [(0,1,p)] + (code(c,u)+strip())[::-1])
        bare = [place(code(a,t)), place(code(c,u))]
        first = [None, None]
        for h in range(1,37):
            s = step(s)
            bare = list(map(step,bare))
            for i,(bit,target) in enumerate(((a,t),(c,u))):
                sq = block(s,17,i)
                if first[i] is None and sq != bare[i]:
                    first[i] = h
                if h == 12:
                    assert sq == place(code(bit,bit^target))
                if h == 24:
                    assert sq == place(code(bit,target))
                    def y(j):
                        return 34-j if i else j
                    assert read(s,y(8)) == (bit^target)
                    assert s[1].get((0,y(7),0),1) == 1+bit
                    assert (s[0].get((0,y(14),0),1) != 0) == bool(target)
            if h == 15:
                assert read(s,17) == 2 - gate(t,u,p)
            if h == 27:
                hits += read(s,17) == 2 - gate(a^t,c^u,p)
        for i,(bit,target) in enumerate(((a,t),(c,u))):
            if bit and target:
                assert first[i] == 31
            else:
                assert first[i] is None
    print("All 32 histories restore both squares and retain both pointer bits at 24")
    assert hits == 13
    print("Tick 27 gate with unrestricted targets",hits,"/32")
    # Generic interior alphabet check. A larger q can change the return.
    x = pair(1,0,0,b=3)
    y = place(code(1),3)
    first = None
    for h in range(1,25):
        x,y = step(x,8,3),step(y,8,3)
        if first is None and block(x,17,0) != y:
            first = h
    assert first == 22 and block(x,17,0) != y and read(x,14,3)==3
    print("q=8, b=3, first disturbance",first,"transmission survives at 24")


if __name__ == "__main__":
    for k in (0,1,6):
        exercise(k)
    controls()
