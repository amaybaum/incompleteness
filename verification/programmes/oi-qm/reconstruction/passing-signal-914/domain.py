"""Finite Q histories and the common admission tests for the passing signal."""
import hashlib
import itertools
import json
import resource
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable Python assertions")

O = (0, 0, 0)
X, Y, Z = (1, 0, 0), (0, 1, 0), (0, 0, 1)
SIGNS = (1, -1)
INPUTS = (*SIGNS, 0)
EMPTY = (0, 0)


def add(p, q):
    return p[0]+q[0], p[1]+q[1], p[2]+q[2]


def sub(p, q):
    return p[0]-q[0], p[1]-q[1], p[2]-q[2]


def faces(p):
    x, y, z = p
    return ((x+1, y, z), (x-1, y, z), (x, y+1, z),
            (x, y-1, z), (x, y, z+1), (x, y, z-1))


def rho(s):
    return (s+32768) % 65536 - 32768


def g(s):
    return (s+1)//3


H = {1: (2, 0, 1), -1: (0, 2, 1)}
U = {1: X, -1: Y}
V = {1: Y, -1: X}
D = {j: add(H[j], U[j]) for j in SIGNS}
B = {j: add(H[j], Z) for j in SIGNS}
A = {j: add(B[j], V[j]) for j in SIGNS}
R = {j: add(B[j], Z) for j in SIGNS}
C = {j: add(D[j], Z) for j in SIGNS}
RU = {j: add(R[j], U[j]) for j in SIGNS}
RV = {j: add(R[j], V[j]) for j in SIGNS}
RW = {j: add(RV[j], U[j]) for j in SIGNS}
SQUARE = tuple(k[j] for j in SIGNS for k in (R, RU, RV, RW))
HOLD = tuple(H.values())
READ = (*B.values(), *A.values())
INLET = tuple(sub(h, e) for h in HOLD for e in (X, Y, Z))
ZONE = (*HOLD, *D.values(), *READ, *INLET, *SQUARE)
assert len(set(ZONE)) == len(ZONE)
WIRE = {out[j]: (first[j], ref[j]) for j in SIGNS
        for out, first, ref in ((B, H, R), (A, B, RV))}
assert all(all(p in faces(k) for p in s) for k, s in WIRE.items())


def coincidence(x, y):
    return int(x > 0 and y > 0) - int(x < 0 and y < 0)


def update(old, now, relay=False):
    # Only sites in this union can have a lag or incoming current.
    work = old.keys() | now.keys()
    for p in now:
        work.update(faces(p))
    new = {}
    for p in work:
        if relay and p in WIRE:
            a, b = WIRE[p]
            drive = coincidence(now.get(a, 0), now.get(b, 0))
        else:
            drive = g(sum(now.get(q, 0) for q in faces(p)))
        y = rho(drive-old.get(p, 0))
        if y:
            new[p] = y
    return new


def evolve(start, ticks=13, relay=False):
    trace = [start]
    for _ in range(ticks):
        a, b = trace[-1]
        trace.append((b, update(a, b, relay)))
    return trace


def rewind(trace, relay=False, edit=None):
    # At an intervention the replaced pair may break slot overlap.
    a, b = trace[-1]
    for t in range(len(trace)-1, -1, -1):
        assert (a, b) == trace[t]
        if edit is not None and t == edit[0]:
            (a, b) = replace((a, b), edit[1], edit[2])
            assert (a, b) == edit[1]
        if t:
            a, b = update(b, a, relay), a


def replace(state, donor, sites):
    out = tuple(s.copy() for s in state)
    for s, source in zip(out, donor):
        for p in sites:
            s.pop(p, None)
            if p in source:
                s[p] = source[p]
    return out


def pair(state, p):
    return state[0].get(p, 0), state[1].get(p, 0)


def project(state, sites):
    return tuple(pair(state, p) for p in sites)


def digest(trace):
    h = hashlib.sha256()
    for t, (a, b) in enumerate(trace):
        h.update(("@%d\n" % t).encode())
        for p in sorted(a.keys() | b.keys()):
            h.update(("%d,%d,%d,%d,%d\n" % (*p, a.get(p, 0), b.get(p, 0))).encode())
    return h.hexdigest()


def parents(state, p):
    a, b = state
    return tuple(b.get(q, 0) for q in faces(p)) + (a.get(p, 0),)


def kicks(p, values, relay=False):
    if relay and p in WIRE:
        x, y = (values[faces(p).index(q)] for q in WIRE[p])
        return coincidence(x, y)
    return g(sum(values[:6]))


def output(p, values, relay=False):
    return rho(kicks(p, values, relay) - values[6])


def starts(trace, channels):
    events = []
    for t in range(1, len(trace)):
        for j in SIGNS:
            p = channels[j]
            if pair(trace[t-1], p) == EMPTY and pair(trace[t], p) != EMPTY:
                events.append((t, j))
    return events


def commitment(trace, x):
    return starts(trace, A) == ([(11, x)] if x else [])


def unequal_between(rows):
    index = {}
    for arg, val in rows:
        if index.setdefault(arg, val) != val:
            return (arg, index[arg], val)
    return None


def record_collisions(runs, where, ticks):
    return unequal_between((project(runs[x][t], where), x)
                           for t in ticks for x in INPUTS)


def check_window(runs, free):
    """First failed passage/record test. Empty list means success."""
    for t, x, p in itertools.product(range(7, 12), INPUTS, ZONE):
        v = pair(free[x][t], p)
        if v != EMPTY:
            return ["freeField", t, x, p, v]
    for t, x, p in itertools.product(range(7, 10), SIGNS, INLET):
        u, v = (pair(runs[m][t], p) for m in (x, 0))
        if u != v:
            return ["inlet", t, x, p, u, v]
    for t, x, p in itertools.product((7, 8), INPUTS, HOLD):
        raw = parents(runs[x][t], p)
        if g(sum(raw[:6])) or pair(runs[x][t+1], p)[1] != rho(-raw[6]):
            return ["kick", t, x, p, raw]
    collision = record_collisions(runs, HOLD, (7, 8, 9))
    return ["holderCollision", collision] if collision else []


def access(runs, region, end):
    before = {m: project(runs[m][9], region) for m in INPUTS}
    joint = {m: (before[m], project(runs[m][9], HOLD)) for m in INPUTS}
    after = {m: project(runs[m][end], region) for m in INPUTS}
    return [len(set(after.values())) == 3, len(set(before.values())) < 3,
            unequal_between((joint[m], after[m]) for m in INPUTS) is None]


def check_use(runs, relay=False):
    for t in range(10):
        for x in INPUTS:
            for p in READ:
                v = pair(runs[x][t], p)
                if v != EMPTY:
                    return ["earlyRead", t, x, p, v]
            if project(runs[x][t], SQUARE) != project(runs[0][t], SQUARE):
                return ["readerPrior", t, x]
    for t, sites in ((9, B), (10, A)):
        for j in SIGNS:
            p = sites[j]
            main, clock = WIRE[p]
            k, r = faces(p).index(main), faces(p).index(clock)
            blank = parents(runs[0][t], p)
            for x in INPUTS:
                tr = runs[x]
                raw = parents(tr[t], p)
                if not raw[r]:
                    return ["clockMissing", t, x, p, clock]
                if any(v != blank[i] for i, v in enumerate(raw) if i != k):
                    return ["rival", t, x, p, raw, blank]
                value = pair(tr[t+1], p)[1]
                if pair(tr[t], p) != EMPTY or bool(value) != (x == j):
                    return ["wrongStart", t+1, x, p, pair(tr[t], p), value]
                if value != output(p, raw, relay):
                    return ["updateError", t, x, p, raw]
                if x == j:
                    if raw[k] == blank[k] or value == output(p, blank, relay):
                        return ["noDependence", t, x, p]
                    off = list(raw)
                    off[r] = 0
                    if output(p, off, relay):
                        return ["clockRedundant", t, x, p, raw]
    if starts(runs[0], B):
        return ["vacancyBridge", starts(runs[0], B)]
    if not all(access(runs, READ, 11)):
        return ["noAccess", access(runs, READ, 11)]
    return []


def check_acts(runs):
    for x in INPUTS:
        if not commitment(runs[x], x):
            return ["acts", x, starts(runs[x], A)]
    return []


def first_mix(a, b, c, d):
    """Raw local L4 test. The prediction for each input uses centered values."""
    pred = tuple(rho(v+w-u) for u, v, w in zip(a, b, c))
    assert d == pred
    sums = [sum(m[:6]) for m in (a, b, c, pred)]
    r0, r1, r2, rp = [s-3*g(s) for s in sums]
    e = r0+rp-r1-r2
    crossings = (sums[1]+sums[2]-sums[0]-sums[3])//65536
    y0, y1, y2, y3 = [rho(s-m[6]) for s, m in
                      zip(map(g, sums), (a, b, c, d))]
    defect = rho(y3-y1-y2+y0)
    assert defect == rho(21845*e)
    return dict(sums=sums, crossings=crossings, E=e, defect=defect)


def save(path, data):
    raw = json.dumps(data, separators=(",", ":"), sort_keys=True)+"\n"
    assert len(raw) < 900000
    Path(path).write_text(raw, encoding="ascii")


def report(**kwargs):
    print(json.dumps(dict(kwargs, rssKiB=resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)))
