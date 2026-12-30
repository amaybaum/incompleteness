"""Fixed precision directional fronts, weak launch tests, active point detector."""
from itertools import product
import json
from math import sqrt
import numpy as np


def check(x):
    if not np.all(x):
        raise ArithmeticError("fixed precision check")


def update(a, b, q):
    return ((sum(np.roll(b, j, k) for k in range(3) for j in [-1, 1])+1)//3-a) % q


def envelope():
    r = lambda n: (n+1)//3
    # Each endpoint of the allowed signed range is treated separately.
    bounds = []
    for m in range(10):
        v = int(m >= 5)
        w = r(m+4*v)
        check(w <= min(4, m) and r(w) <= v and r(v) == 0)
        bounds.append([m, w, v])
    # A finite launch in an otherwise constant lattice. Test three zones.
    xyz = np.indices((27,)*3, dtype=np.int16)-13
    init = np.max(abs(xyz), axis=0) <= 2
    x, y, z = xyz
    cases = [(q, b) for q in range(2, 11) for b in range(q)]+[(16, 6), (19, 9)]
    directions = [(1,0,0), (0,-1,0), (1,1,0), (-1,-1,1), (2,1,0), (4,1,1), (-9,1,-1)]
    masks = []
    for t in range(1, 11):
        shell = []
        for n in directions:
            u, v, _ = sorted(map(abs, n), reverse=True)
            dist = sum(j*k for j,k in zip(n, xyz))-2*sum(map(abs,n))
            excess = 2*dist-t*(u+v)
            shell.append([excess > k*(u-v) for k in [0,1,2]])
        masks.append(np.any(shell, axis=0))
    for q, b in cases:
        a = np.where(init, (3*x+5*y+z*z+1) % q, b)
        c = np.where(init, (x*x-2*y+7*z) % q, b)
        for outer, thin, blank in masks:
            a, c = c, update(a, c, q)
            d = c-b
            check((d[outer] >= -bounds[b][1]) & (d[outer] <= bounds[q-1-b][1]))
            check((d[thin] >= -bounds[b][2]) & (d[thin] <= bounds[q-1-b][2]))
            check(d[blank] == 0)
    return dict(range_table=bounds, cases=len(cases), directions=len(directions), steps=10)


def moving_background():
    # d is a representative difference from the spatially uniform solution.
    counts, chains = [], []
    for q in range(2, 10):
        alive = longest = 0
        for b, v, x in product(range(q), repeat=3):
            d = x-b
            for t in range(1, q*(q-1)+1):
                base = (b+t*v) % q
                d = (base+(d+1)//3) % q-base
                if not d:
                    break
            alive += int(d != 0)
            longest = max(longest, t-1)
        counts.append(alive)
        if not alive:
            chains.append(longest)
    check(counts[:-1] == [0]*7 and counts[-1] > 0)
    a = np.full((27,)*3, 3, dtype=np.int16)
    b = a*0
    b[0,0,0] = 8
    for t in range(1, 13):
        a, b = b, update(a, b, 9)
        for k in range(3):
            for s in [-1,1]:
                pos = [0]*3
                pos[k] = t*s
                check(b[tuple(pos)]-(6*t)%9 == (8,-6,-2)[t%3])
    check(chains == [0,2,2,2,3,5,5])
    return dict(surviving=counts, longest=chains)


def profile(n, k):
    # u is signed normal distance. F is the same at times -1,0.
    L, scale = 4*n, n*sqrt(k)
    l = np.arange(-L, L+1)
    u = l[::4]/scale
    g = np.zeros(len(l), np.int16)
    g[::4] = np.diff(np.floor(np.cumsum(np.maximum(1-(20*u+21)**2, 0)**4)), prepend=0)
    x = 6+g+np.roll(g,-1)
    d = int(L-np.flatnonzero(g)[-1])
    first = None
    a = b = x
    t = round(n*1.85)
    for j in range(1, t+1):
        s = k*(np.roll(b, 1)+np.roll(b, -1))+(6-2*k)*b
        a, b = b, ((s+1)//3-a) % 8
        if b[L] != 6 and first is None:
            first = j
        if k == 1:
            check(b == x)
        if k == 3:
            check(b == 6+np.roll(g, j)+np.roll(g, -1-j))
    check(first == (None if k == 1 else d))
    return [n,k,int(g.sum()),d,first,round(float((b[abs(l) <= 0.01*scale]-6).mean()),6)]


def contact(d, probe, k):
    # Unit paired pulse. Compare with the additive prediction through contact.
    x, y, z = np.indices((40,)*3, dtype=np.int16)
    layer = x if k == 1 else x+y+z
    def g(u):
        return ((u+d)%40 == 0).astype(np.int16) if d else 0*layer
    def ref(t):
        a = 6+g(layer)+g(layer+1) if k == 1 else 6+g(layer-t)+g(layer+t+1)
        if probe:
            a[0,0,0] += (1,0,-1,0)[t%4]
        return a
    a, b = ref(-1), ref(0)
    fire = k == 3 and d == 12 and probe
    for t in range(1, 14):
        a, b = b, update(a, b, 8)
        if t <= 12 or not fire:
            check(b == ref(t) % 8)
        if t == 12:
            center = int(b[0,0,0])
    if fire:
        check(b[1,0,0] == 5 and b[-1,0,0] == 4)
        check(np.count_nonzero(b-ref(13)) == 6)
    else:
        check(b[1,0,0] >= 6)
    return [d,int(probe),k,center,int(b[1,0,0]),int(b[-1,0,0])]


def analyzer(selected, early, late):
    # Relative phase on a finite patch. Stop just after the selected hit.
    x, y, z = np.indices((40,)*3, dtype=np.int16)
    layer = x+y+z
    trig = (12 if early else None) if selected == 0 else (14 if late else None)
    def g(u):
        return early*((u+12)%40 == 0)+late*((u+14)%40 == 0)
    def additive(t):
        field = 6+g(layer-t)+g(layer+t+1)
        field[0,0,0] += (1,0,-1,0)[(t-selected)%4]
        return field
    a, b = additive(-1), additive(0)
    fire = 0
    for t in range(1, (trig or 16)+2):
        a, b = b, update(a, b, 8)
        if trig is None or t <= trig:
            check(b == additive(t) % 8)
            check(b[1,0,0] >= 6)
        else:
            check(a[0,0,0] == 0 and b[1,0,0] == 5)
            check(np.count_nonzero(b-additive(t)) == 6)
            fire = t
    return [selected,early,late,fire]


def dual():
    # Apply the fixed oriented layer and time mask to 256 simultaneous words.
    l = np.arange(32)
    words = np.arange(256)[:, None]
    def g(k):
        return np.where(k % 2 == 0, (words >> ((k//2) % 8)) & 1, 0)
    def val(t):
        return 6+g(l-t)+g(l+t+1)
    a, b = val(-1), val(0)
    timeless = b.copy()
    for j in range(16):
        check((b-6)*((l-j) % 2 == 0) == g(l-j))
        for r in (0, 2):
            check((b-6)*((l-j) % 4 == r) == g(l-j)*((l-j) % 4 == r))
            check((b-6)*((l+j+1) % 4 == r) == g(l+j+1)*((l+j+1) % 4 == r))
        nei = np.roll(b, 1, axis=1)+np.roll(b, -1, axis=1)
        a,b = b,(nei-a)%8
        check(b == val(j+1))
        lap = np.roll(timeless,1,axis=1)+np.roll(timeless,-1,axis=1)-2*timeless
        check(abs(lap) <= 1)
    return 256*32*16


def run():
    return dict(two_streams=dual(),
                selectivity=[analyzer(*args) for args in product([0,2],[0,1],[0,1])],
                envelope=envelope(), uniform_fast_cases=moving_background(),
                aperture=[profile(n,k) for n in (128,256,512,1024) for k in (1,2,3)],
                detector=[contact(*a) for a in [(12,True,3),(12,False,3),(0,True,3),
                                               (14,True,3),(12,True,1)]])


if __name__ == "__main__":
    print(json.dumps(run(), sort_keys=True))
