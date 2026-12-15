"""Independent unsigned replay on fixed balls. Read published data, never import author code."""

from collections import Counter
from hashlib import sha256
from itertools import combinations, product
import csv
import json
from pathlib import Path
import resource
import sys

if not __debug__:
    raise RuntimeError("Assertions required")
root = Path(sys.argv[1]) if len(sys.argv) == 2 else Path(".")
report = {}
fingerprints = {}
signs = (1, -1)
labels = signs + (0,)
times = range(14)
window = (7, 8, 9)
O = (0, 0, 0)
H = {1: (2, 0, 1), -1: (0, 2, 1)}
D = {1: (3, 0, 1), -1: (0, 3, 1)}
B = {1: (2, 0, 2), -1: (0, 2, 2)}
A = {1: (2, 1, 2), -1: (1, 2, 2)}
C = {1: (3, 0, 2), -1: (0, 3, 2)}
R = {1: (2, 0, 3), -1: (0, 2, 3)}
U = {1: (3, 0, 3), -1: (0, 3, 3)}
V = {1: (2, 1, 3), -1: (1, 2, 3)}
W = {1: (3, 1, 3), -1: (1, 3, 3)}
squares = [p[j] for j in signs for p in (R, U, V, W)]
wire = {**{B[j]: (H[j], R[j]) for j in signs}, **{A[j]: (B[j], V[j]) for j in signs}}


def faces(p):
    i, j, k = p
    return [(i+1,j,k), (i-1,j,k), (i,j+1,k), (i,j-1,k), (i,j,k+1), (i,j,k-1)]


def distance(p, z=O):
    return sum(abs(i-j) for i, j in zip(p, z))


inward = [p for h in H.values() for p in faces(h)[1::2]]
hba = [p for sites in (H, B, A) for p in sites.values()]
zone = hba + list(D.values()) + inward + squares
assert len(set(zone)) == len(zone) == 22
c = 32768
s = 43
empty = [c] * s**3


def index(p):
    i, j, k = p
    return ((i+21)*s+j+21)*s+k+21


positions = {index(p): p for p in product(range(-20, 21), repeat=3) if distance(p) <= 20}
balls = [[i for i, p in positions.items() if distance(p) <= 7+t] for t in times]
wiring = [(index(p), index(l), index(r)) for p, (l, r) in wire.items()]


def dense(values):
    a = empty.copy()
    for p, y in values.items():
        assert distance(p) <= 7 and -c <= y < c
        a[index(p)] = y+c
    return a


def outer(known, mid, t, relay):
    # The two outer times are interchangeable. All arithmetic on Q is unsigned.
    out = empty.copy()
    for i in balls[t]:
        total = mid[i-1849] + mid[i+1849] + mid[i-s] + mid[i+s] + mid[i-1] + mid[i+1]
        out[i] = ((total+1)//3 - known[i]) % 65536
    if relay:
        for i, a, b in wiring:
            signal = int(min(mid[a], mid[b]) > c) - int(max(mid[a], mid[b]) < c)
            out[i] = (signal-known[i]) % 65536
    return out


def run(lag, current, horizon=13, relay=False):
    frames = {-1: dense(lag), 0: dense(current)}
    for t in range(1, horizon+1):
        frames[t] = outer(frames[t-2], frames[t-1], t, relay)
    newer, middle = frames[horizon], frames[horizon-1]
    for t in range(horizon, 0, -1):
        newer, middle = middle, outer(newer, middle, t, relay)
        assert middle == frames[t-2] and newer == frames[t-1]
    return {t: {positions[i]: a[i]-c for i in balls[max(t, 0)] if a[i] != c}
            for t, a in frames.items()}


def val(f, t, p):
    return f[t].get(p, 0)


def pair(f, t, p):
    return val(f, t-1, p), val(f, t, p)


def region(f, t, sites):
    return tuple(pair(f, t, p) for p in sites)


def support(f, t):
    return f[t-1].keys() | f[t].keys()


def record(name, f):
    h = sha256()
    for t in range(max(f)+1):
        h.update(("@%d\n" % t).encode())
        for p in sorted(support(f, t)):
            h.update(("%d,%d,%d,%d,%d\n" % (p + pair(f,t,p))).encode())
    assert name not in fingerprints
    fingerprints[name] = h.hexdigest()
    return h.hexdigest()


def read(name):
    return json.loads((root / (name + ".json")).read_bytes())


def key(*parts):
    return ",".join(map(str, parts))


def same(actual, reference):
    assert json.loads(json.dumps(actual)) == reference, (str(actual)[:300], str(reference)[:300])


def inputs(f, t, p):
    return [val(f, t, z) for z in faces(p)] + [val(f, t-1, p)]


def residue(a):
    return (a+1) % 3 - 1


def center(a):
    return (a+c) % 65536 - c


def equation(v):
    a = sum(v[:-1])
    return center((a-residue(a))//3 - v[-1])


def law(fs, t, p):
    vectors = [inputs(f, t-1, p) for f in fs]
    assert all(center(b+d-a) == h for a, b, d, h in zip(*vectors))
    sums = [sum(v[:-1]) for v in vectors]
    a, b, d, h = map(residue, sums)
    E = a+h-b-d
    a, b, d, h = [val(f, t, p) for f in fs]
    defect = center(h+a-b-d)
    assert defect == center(21845*E)
    a, b, d, h = sums
    assert (b+d-a-h) % 65536 == 0
    return dict(sums=sums, crossings=(b+d-a-h)//65536, E=E, defect=defect)


def starts(f, sites):
    return [[t, j] for t in range(1, 14) for j in signs
            if not any(pair(f, t-1, sites[j])) and any(pair(f, t, sites[j]))]


def code(group, ts):
    blocks = [{region(f, t, H.values()) for t in ts} for f in group.values()]
    return all(a.isdisjoint(b) for a,b in combinations(blocks, 2))


def clear(group):
    return all(not support(f,t).intersection(zone) for f in group.values() for t in range(7,12))


def hold(group):
    return all(val(f,t,p) == center(-val(f,t-2,p))
               for f in group.values() for p in H.values() for t in (8,9))


def read_event(group):
    for x, f in group.items():
        for t in range(10):
            if support(f,t).intersection(wire) or region(f,t,squares) != region(group[0],t,squares):
                return False
        for output, t in ((B,10), (A,11)):
            for j,p in output.items():
                source, clock = wire[p]
                if not val(f,t-1,clock) or bool(val(f,t,p)) != (x == j):
                    return False
                unequal = {z for z in faces(p) if val(f,t-1,z) != val(group[0],t-1,z)}
                if unequal - {source} or val(f,t-2,p) != val(group[0],t-2,p):
                    return False
                if j == x:
                    v = inputs(f,t-1,p)
                    if source not in unequal or equation(v) != val(f,t,p):
                        return False
                    v[faces(p).index(clock)] = 0
                    if equation(v):
                        return False
    return True


def committed(group):
    return all(starts(f,A) == ([[11,x]] if x else []) for x,f in group.items())


def calibration():
    K = (1,1,0)
    X, Y = (1,0,0), (0,1,0)
    a, b = {O:1,K:1}, {X:1,Y:1}
    checks = {"K2":run(a,{},6), "opposite":run({O:1,K:-1},{},4),
              "lowLag":run({O:-c},{},1), "lowSix":run({},dict.fromkeys(faces(O),-c),1)}
    assert list(checks["K2"].values()) == [a,{},dict.fromkeys(a,-1),dict.fromkeys(b,-1),{},b,a,{}]
    assert list(checks["opposite"].values()) == [{O:1,K:-1},{},{O:-1,K:1},{},{O:1,K:-1},{}]
    assert val(checks["lowLag"],1,O) == -c and val(checks["lowSix"],1,O) == 0
    for j in signs:
        f = run({},{O:2*j},1)
        assert f[1] == dict.fromkeys(faces(O), j)
        checks["double"+str(j)] = f
    mixed = {}
    for name, m, n, k in (("edge",32767,0,6), ("sum",0,3,9), ("bypass",0,-1,3), ("loss",0,1,3)):
        fs = [run({X:-i},{(2,0,0):v},4 if name == "loss" else 2) for v,i in product((0,k),(m,n))]
        checks.update({name+str(i):f for i,f in enumerate(fs)})
        mixed[name] = dict(centre=[val(f,2,O) for f in fs], law=law(fs,2,O))
        if name == "bypass":
            assert [val(f,2,K) for f in fs] == [0,0,1,0]
        if name == "loss":
            assert [val(f,2,K) for f in fs] == [0,0,1,1]
            assert [val(f,3,Y) for f in fs] == [0,0,0,1]
            assert all(not val(f,4,O) and not val(f,3,(-1,0,0)) for f in fs)
    assert [m["centre"] for m in mixed.values()] == [[10922,0,-10922,1],[0,1,1,2],[0]*4,[0,0,0,1]]
    assert [m["law"]["crossings"] for m in mixed.values()] == [-1,0,0,0]
    assert len(checks) == 22

    def fixture(x=None, acts=(11,)):
        f = {t:{} for t in range(-1,14)}
        if x is not None:
            f[9].update({R[j]:j for j in signs})
            f[10].update({V[j]:j for j in signs})
            if x:
                f[0][O], f[7][H[x]], f[9][H[x]], f[10][B[x]] = x,-x,x,x
                for t in acts:
                    f[t][A[x]] = x
        return f

    clean = {x:fixture(x) for x in labels}
    blank = fixture()
    residual = fixture()
    residual[6][H[1]] = 1
    early, duplicate = fixture(1,(6,)), fixture(1,(6,11))
    checks.update({"clean"+str(x):f for x,f in clean.items()})
    checks.update(blank0=blank,residual1=residual,early1=early,duplicate1=duplicate)
    assert code(clean,window) and hold(clean) and read_event(clean) and committed(clean)
    constant = dict.fromkeys(labels, clean[0])
    assert not code(constant,window) and not read_event(constant) and not committed(constant)
    assert clear(dict.fromkeys(labels,blank)) and not clear({1:residual})
    assert pair(residual,7,H[1]) == (1,0)
    for f, events in ((early,[[6,1]]),(duplicate,[[6,1],[11,1]])):
        assert starts(f,A) == events and not committed({**clean,1:f})
    for name,f in checks.items():
        record(name,f)
    assert len(fingerprints) == 29
    same(dict(histories=fingerprints, K2=True, L4=mixed, boundary=True,
              reversedAll22Q=True, scorer=True, signedSpread=True), read("controls"))
    report["controls"] = dict(physicalRule=22, synthetic=7)


def clock(q, t, corner):
    # Signed current at tick t, starting at -1. The two diagonals alternate.
    diag = 0 if corner in (R, W) else 1
    return [(1,0),(0,0),(-1,0),(0,-1),(0,0),(0,1)][(q+t+1) % 6][diag]


def apparatus(k, t):
    _, d, q, r = k
    result = {}
    for j in signs:
        result[D[j]] = j*d*[1,0,-1,0][t%4]
        for corner in (R,U,V,W):
            result[corner[j]] = j*r*clock(q,t,corner)
    return {p:y for p,y in result.items() if y}


def launches(k, variant):
    n, d, q, r = k
    front = {p for p in product(range(-n,n+1), repeat=3) if sum(p) == 0}
    rear = {(i-1,j-1,l) for i,j,l in front} if variant != "front" else set()
    assert len(front) == 1+3*n*(n+1) and (not rear or len(rear) == len(front))
    out = {}
    for x in labels:
        load = {p: (x if p in front else -x) for p in front | rear}
        slices = {t:apparatus(k,t) for t in (-1,0)}
        assert (front | rear).isdisjoint(slices[-1].keys() | slices[0].keys())
        if variant == "delay":
            slices[-1].update({p:-y for p,y in load.items()})
        else:
            slices[0].update(load)
        out[x] = run(slices[-1], slices[0], relay=(variant == "relay"))
    for x,f in out.items():
        assert not support(f,0).intersection(hba)
        for t in (-1,0):
            assert {p:y for p,y in f[t].items() if p not in front | rear} == out[0][t]
        assert val(f,-1,O) == (-x if variant == "delay" else 0)
        assert val(f,0,O) == (0 if variant == "delay" else x)
    return out


def cost(f):
    seen = set()
    rows = []
    for t in times:
        sites = support(f,t)
        seen.update(sites)
        weights = [abs(y) for i in (t-1,t) for y in f[i].values()]
        layers = sorted(map(sum, sites))
        delta = [sum(val(f,i,p) != val(f,i-1,p) for p in support(f,i))
                 for i in (t-1,t)] if t else [0,0]
        rows.append([len(weights),len(sites),sum(weights),max(weights,default=0),
                     min(layers,default=None),max(layers,default=None),*delta,len(seen-sites)])
    box = [[min(a), max(a)] for a in zip(*seen)]
    return dict(cuts=rows, box=box, visited=len(seen), new=len(seen-support(f,0)))


def coincidence(f,t,p):
    a,b = [val(f,t,z) for z in wire[p]]
    return 0 if a*b <= 0 else (1 if a > 0 else -1)


def compare_runs(cases, ledger, local):
    sites = [tuple(p) for p in local["sites"]]
    assert len(sites) == 24 and set(sites) == set(zone) | set(C.values())
    names = set()
    for (params, variant),group in cases.items():
        for x,f in group.items():
            name = key(*params,x,variant,"base")
            names.add(name)
            expected = ledger[name]
            assert record(name,f) == expected["sha256"], name
            assert starts(f,A) == expected["act"] and starts(f,B) == expected["bridge"]
            same(cost(f),expected["price"])
            ids = local["words"][name]
            assert len(ids) == 13*24
            for n,idx in enumerate(ids):
                t,i = divmod(n,24)
                p = sites[i]
                raw = inputs(f,t,p)
                delta = [a-b for a,b in zip(raw,inputs(group[0],t,p))]
                total = sum(raw[:6])
                drive = (total-residue(total))//3
                if variant == "relay" and p in wire:
                    drive = coincidence(f,t,p)
                y = center(drive-raw[-1])
                assert y == val(f,t+1,p)
                assert local["rows"][idx] == raw + [val(f,t,p),total,drive,y,y] + delta
    assert names == ledger.keys() == local["words"].keys()
    return 13*24*len(names)


def clearance(group):
    result = {}
    for x, f in group.items():
        table = []
        for t in range(7,12):
            nonblank = support(f,t)
            hit = sorted(nonblank.intersection(zone))
            gap = min((distance(p,q) for p in zone for q in nonblank), default=None)
            table.append([len(hit),gap,hit])
        result[x] = table
    return result


def emission(n, group):
    src = {}
    assert not any(group[0].values())
    for x in labels:
        f = group[x]
        layers, tails, samples = [], [], []
        for t in times:
            occupied = Counter(map(sum,support(f,t)))
            current = Counter(map(sum,f[t]))
            lags = set(f[t-1])-set(f[t])
            layers.append({l:[k,current[l],k-current[l]] for l,k in occupied.items()})
            tails.append([sum(k for l,k in current.items() if l < -2),
                          len(lags.intersection(support(f,0))),len(lags)])
            mid = tuple((t+m)//3 for m in (2,1,0))
            rim = (mid[0]+n,mid[1]-n,mid[2])
            row = []
            for p in (mid,rim,*H.values()):
                a = sum(inputs(f,t,p)[:6])
                row.append([*pair(f,t,p),a,residue(a)])
            samples.append(row)
        src[x] = dict(span=layers,tails=tails,samples=samples)
    return dict(source=src,clearance=clearance(group))


def changed(a,b,t):
    return {p for p in a[t].keys() | b[t].keys() if val(a,t,p) != val(b,t,p)}


def parents(t,p):
    return [(t-1,z) for z in faces(p)]+[(t-2,p)]


def edges(n,t,p):
    # Walk the unrestricted ancestor graph back to the launch layer.
    layer = {p}
    for _ in range(t):
        layer = {z for u in layer for z in faces(u)}
    result = []
    for k in (0,1):
        widths = [max(abs(i+k),abs(j+k),abs(l)) for i,j,l in layer if i+j+l == -2*k]
        result.append([widths.count(n),sum(w > n for w in widths)])
    return result


def check_front(x, free, live, ref):
    front = []
    for t in range(4):
        row = {p for p in free[t] if sum(p) == t}
        assert all(free[t][p] == x for p in row)
        if t:
            assert all(len(set(faces(p)).intersection(front[-1])) >= 2 for p in row)
        front.append(row)
    assert list(map(len,front)) == ref["layerCounts"]
    hits = front[3].intersection(H.values())
    assert hits == {tuple(chain[3]) for chain in ref["chains"]}
    contrasts = []
    for path in ref["chains"]:
        chain = list(map(tuple,path))
        for t,p in enumerate(chain):
            assert p in front[t]
            if t:
                assert distance(p,chain[t-1]) == 1
                u,v = (inputs(f,t-1,p) for f in (free,live))
                if u != v:
                    contrasts.append([t,p,u,v])
    same(contrasts,ref["inputContrasts"])
    return bool(hits), list(map(len,front))


def mixed(fs,n,ref):
    blank, source, idle, live = fs
    assert not any(blank.values())
    bad = set()
    counts, first = [], []
    for t in range(-1,14):
        sites = set().union(*(f[t] for f in fs))
        defects = sorted(p for p in sites if val(live,t,p) != center(val(source,t,p)+val(idle,t,p)))
        if t <= 0:
            assert not defects
            continue
        counts.append(len(defects))
        if not first:
            first = [[t,p,law(fs,t,p),edges(n,t,p)] for p in defects]
        for p in defects:
            if bad.isdisjoint(parents(t,p)):
                assert law(fs,t,p)["defect"]
            bad.add((t,p))
    assert counts == ref["counts"]
    same(first,ref["first"])
    endpoints = set()
    for path, witness in ref["markRoutes"]:
        nodes = [(t,tuple(z)) for t,z in path]
        assert set(nodes) <= bad and bad.isdisjoint(parents(*nodes[0]))
        assert all(u in parents(*v) for u,v in zip(nodes,nodes[1:]))
        assert law(fs,*nodes[0]) == witness
        endpoints.add(nodes[-1])
    assert endpoints == bad.intersection(product((6,7),H.values()))
    return first, endpoints


def contact(live, idle, without, ref):
    # Forward propagation of all candidate joint origins along changed output currents.
    reach = {}
    witnesses = {}
    for t in range(8):
        for p in changed(live,idle,t):
            node = t,p
            reach[node] = set()
            if t == 0:
                assert sum(p) in (0,-2)
                continue
            for u in parents(t,p):
                reach[node].update(reach.get(u,()))
            v = inputs(live,t-1,p)
            source, detector = [inputs(f,t-1,p) for f in (idle,without)]
            deltas = [[i for i,z in enumerate(v) if z != alt[i]] for alt in (source,detector)]
            if not all(deltas) or set(deltas[0]).intersection(deltas[1]):
                continue
            out = val(live,t,p)
            arms = {}
            for name, alt, indices, other in zip(("incident","detector"),(source,detector),
                                                  deltas,(idle,without)):
                candidate = v.copy()
                for i in indices:
                    candidate[i] = alt[i]
                y = equation(candidate)
                assert y == val(other,t,p)
                arms[name] = dict(index=indices,replacement=candidate,output=y)
            if all(a["output"] != out for a in arms.values()):
                witnesses[node] = dict(site=p,tick=t,output=out,live=v,**arms)
                reach[node].add(node)
    hits = {node:origins for node,origins in reach.items() if node[1] in H.values() and origins}
    if not hits:
        assert ref == {"first":None,"held":[]}
        return False
    first = min(set.union(*hits.values()))
    assert [first[0],list(first[1])] == ref["first"]["route"][0]
    ends = set()
    for record_ in [ref["first"], *ref["held"]]:
        route = [(t,tuple(p)) for t,p in record_["route"]]
        assert route[0] in hits[route[-1]] and set(route) <= reach.keys()
        assert all(a in parents(*b) for a,b in zip(route,route[1:]))
        assert record_["bothToEnd"] == all(val(live,*u) != val(without,*u) for u in route)
        expected = witnesses[route[0]]
        for name, other in (("incident",idle),("detector",without)):
            seq = record_[name]["chain"]
            chain = [(t,tuple(p)) for t,p in seq]
            assert chain[0][0] == 0
            assert all(val(live,*u) != val(other,*u) for u in chain)
            assert all(a in parents(*b) for a,b in zip(chain,chain[1:]))
            assert parents(*route[0]).index(chain[-1]) in expected[name]["index"]
            assert chain[0][1] in D.values() if name == "detector" else sum(chain[0][1]) in (0,-2)
            expected[name]["chain"] = seq
        same(expected, {k:v for k,v in record_.items() if k not in ("route","bothToEnd")})
        ends.add(route[-1])
    assert ends.issuperset(u for u in hits if u[0] in (6,7))
    return True


def difference(left, right):
    first = {}
    wide = []
    for x in labels:
        f,g = left[x], right[x]
        mismatch = [[t,x,p,pair(f,t,p),pair(g,t,p)] for t in range(10) for p in hba
                    if pair(f,t,p) != pair(g,t,p)]
        first[x] = mismatch[0] if mismatch else []
        for p in sorted((support(f,9) | support(g,9))-set(squares)):
            if near(p) <= 4 and pair(f,9,p) != pair(g,9,p):
                wide.append([x,p,pair(f,9,p),pair(g,9,p)])
    global_first = min((v for v in first.values() if v), key=lambda v:v[0], default=[])
    return global_first, first, wide


def near(p):
    return min(distance(p,z) for z in A.values())


def partition(seq):
    if seq[0] == seq[1] == seq[2]:
        return None
    for i in range(3):
        if seq[i-1] == seq[i-2]:
            return i
    return 3


def residual(group):
    copies = {}
    for p in set.union(*(support(f,9) for f in group.values())) - set(H.values()):
        seq = [pair(group[x],9,p) for x in labels]
        index_ = partition(seq)
        if index_ is not None:
            label = ("1","-1","0","three")[index_]
            copies.setdefault(label,[]).append((near(p),p,seq))
    return {k:dict(count=len(a),nearest=min(a),near=sum(w[0] <= 4 for w in a))
            for k,a in copies.items()}


def ancestry(group, wired=False):
    # Recursion in time includes lag transitions and stops at both launch slices.
    table = {}
    for j in signs:
        targets = {(x,t) for x in labels for t,y in starts(group[x], A) + [[11,j]] if y == j}
        for T in set(t for _,t in targets):
            cuts = {t:set() for t in range(-1,T+1)}
            cuts[T].add(A[j])
            for t in range(T,0,-1):
                for p in cuts[t]:
                    cuts[t-1].update(wire[p] if wired and p in wire else faces(p))
                    cuts[t-2].add(p)
            counts = {x:[] for x,u in targets if T == u}
            for t, sites in cuts.items():
                scores = [0]*4
                diffs = Counter()
                for p in sites.intersection(set().union(*(f[t] for f in group.values()))):
                    vals = [val(group[x],t,p) for x in labels]
                    i = partition(vals)
                    if i is not None:
                        scores[i] += 1
                        diffs.update(x for y,x in zip(vals,labels) if y != vals[2])
                for x in counts:
                    counts[x].append([scores, diffs[x]])
            for x,rows in counts.items():
                table[key(x,T,j)] = rows
    return table


def origins(f,idle):
    # Propagate identifiers of changed slots at 9 forward through changes.
    reach = {}
    for t in range(8,14):
        for p in changed(f,idle,t):
            if t <= 9:
                reach[t,p] = {(t,p,val(f,t,p),val(idle,t,p))}
            else:
                reach[t,p] = set().union(*(reach.get(k,()) for k in parents(t,p)))
                assert reach[t,p]
    goals = {(11,z) for z in A.values()} | {(10,z) for z in B.values()}
    goals.update((t,A[j]) for t,j in starts(f,A)+starts(idle,A) if t > 9)
    return [[t,p,sorted(reach.get((t,p),()))] for t,p in sorted(goals)]


def access(group, sites, tick):
    early = [region(group[x],9,sites) for x in labels]
    late = [region(group[x],tick,sites) for x in labels]
    mark = [region(group[x],9,H.values()) for x in labels]
    blocked = any(early[i] == early[j] and mark[i] == mark[j] and late[i] != late[j]
                  for i,j in combinations(range(3),2))
    return [len(set(late)) == 3, len(set(early)) < 3, not blocked]


def first_read(group):
    for t in range(10):
        for x,f in group.items():
            for p in hba[2:]:
                if any(pair(f,t,p)):
                    return ["earlyRead",t,x,p,pair(f,t,p)]
            if region(f,t,squares) != region(group[0],t,squares):
                return ["readerPrior",t,x]
    assert not val(group[1],9,R[1])
    return ["clockMissing",9,1,B[1],R[1]]


def first_window(free):
    if free is None:
        return None
    assert not clear(free)
    for t in range(7,12):
        for x,f in free.items():
            for p in hba[:2]+list(D.values())+hba[2:]+inward+squares:
                if any(pair(f,t,p)):
                    return ["freeField",t,x,p,pair(f,t,p)]


def margins(f):
    def gain(t,p):
        total = sum(val(f,t,z) for z in faces(p))
        return (total,residue(total),1-abs(residue(total)))
    return [[1-abs(gain(t,p)[0]) for p in H.values() for t in (7,8)],
            [gain(9,p) for p in B.values()],[gain(10,p) for p in A.values()]]


def stats(k, group, free):
    free_stock = {t:apparatus(k,t) for t in range(-1,14)}
    equip = {}
    for x,f in group.items():
        equip[x] = {}
        for kind,sites in (("D",D.values()), ("K2",squares), ("C",C.values())):
            delta = [[t,p,pair(free_stock,t,p),pair(f,t,p)] for t in times for p in sites
                     if pair(free_stock,t,p) != pair(f,t,p)]
            equip[x][kind] = [len(delta),delta[:1]]
    ingress = {x:[[t,p,pair(group[x],t,p),pair(group[0],t,p)] for t in range(7,14)
                  for p in inward if pair(group[x],t,p) != pair(group[0],t,p)] for x in signs}
    assert not committed(group) and not read_event(group)
    failed = next(x for x in labels if starts(group[x],A) != ([[11,x]] if x else []))
    return dict(ingress=ingress, equipment=equip, acts=["acts",failed,starts(group[failed],A)],
                window=first_window(free), read=first_read(group), clockFree=code(group,window),
                separated=[code(group,[t]) for t in window],
                origins={x:origins(group[x],group[0]) for x in signs},
                margins=None if free is None else {x:margins(group[x]) for x in labels},
                access=[access(group,z,t) for z,t in ((B.values(),10),(A.values(),11),(hba[2:],11))])


def vacancy(k, f):
    n,d,q,r = k
    T = next(t for t in times if val(f,t,U[1]) == val(f,t,D[1]) != 0)
    assert all(f[t] == apparatus(k,t) for t in range(-1,T+1))
    phase = (q+T)%6
    assert phase in (2,4)
    for j in signs:
        z = val(f,T,D[j])
        assert z and z == val(f,T,U[j]) == val(f,T+1,C[j])
        assert val(f,T,V[j]) == z and val(f,T-1,R[j]) == (z if phase == 2 else 0)
        if phase == 2:
            assert val(f,T+2,D[j]) == val(f,T+2,U[j]) == -z
            assert val(f,T+3,C[j]) == -2*z
            assert val(f,T+1,R[j]) == val(f,T+1,W[j]) == 0
            z = -z
        b = T + (4 if phase == 2 else 2)
        assert val(f,b-1,W[j]) == val(f,b-1,R[j]) == z
        aux = (3,1,2) if j == 1 else (1,3,2)
        for p in (B[j],aux):
            assert sum(inputs(f,b-1,p)[:-1]) == (3 if phase == 2 else 2)*z
            assert val(f,b,p) == z
        terms = {p:val(f,b,p) for p in faces(A[j]) if val(f,b,p)}
        assert terms == {B[j]:z,aux:z} and val(f,b+1,A[j]) == z
        assert not val(f,b-1,A[j]) and not val(f,b,V[j])
    for sites,tick in ((B,b),(A,b+1)):
        assert starts(f,sites)[:2] == [[tick,1],[tick,-1]]
    return [T,phase,b,b+1]


def actual(k, group, off, absent):
    n,d,q,r = k
    assert n == 2 and q == 0 and r == -d
    assert code(group,window) and hold(group)
    assert all(not support(group[0],t).intersection(H.values()) for t in window)
    assert not code(off,window) and not code(absent,window)
    for x in signs:
        f = group[x]
        assert all(region(f,t,inward) == region(group[0],t,inward) for t in range(7,14))
        assert [pair(f,t,H[d*x]) for t in window] == [(0,-x),(-x,0),(0,x)]
        assert all(pair(f,t,H[-d*x]) == (0,0) for t in window)
        assert all(not support(absent[x],t).intersection(H.values()) for t in window)
        assert all(sum(inputs(f,t,p)[:6]) in (-1,0,1) for p in H.values() for t in (7,8))
        assert starts(f,A)[:2] == [[5,1],[5,-1]]
        assert starts(f,B)[:2] == [[4,1],[4,-1]]
        if d == -1:
            assert val(f,6,D[-x]) == val(f,6,B[-x]) == -x
            assert sum(map(abs,inputs(f,6,H[-x]))) == 2
            assert starts(off[x],A) == [[5,1],[5,-1]]
            assert starts(f,A) == [[5,1],[5,-1],[11,x]]
            assert val(f,10,B[x]) == val(f,10,V[x]) == 0
            assert val(f,9,A[-x])
            raw = inputs(f,10,A[x])
            assert raw == ([0,0,-1,0,0,-1,0] if x > 0 else [1,0,0,0,0,1,0])
            assert inputs(f,9,B[x]) == ([0,0,0,-1,1,0,0] if x > 0 else [0,1,0,0,-1,0,0])
            for i,z in enumerate(raw):
                if z:
                    assert not equation(raw[:i]+[0]+raw[i+1:])


def family(k):
    n,d,q,r = k
    return (n,0,q,r),(n,d,-1,0),(n,0,-1,0)


def line(f):
    return "|".join("%d/%+d"%(t,j) for t,j in starts(f,A)) or "-"


def primary():
    designs = list(product((1,2),(-1,1),(0,2,4),(-1,1)))
    keys = set(designs).union(*(family(k) for k in designs))
    runs = {k:launches(k,"paired") for k in sorted(keys)}
    assert len(designs) == 24 and len(runs) == 42
    rows = compare_runs({(k,"paired"):g for k,g in runs.items()},read("base"),read("local"))
    same({n:emission(n,runs[n,0,-1,0]) for n in (1,2)},read("emission"))
    contacts = read("contacts")
    ancestry_table = read("ancestors")
    observations = read("observations")
    prior = read("assessment")
    assert prior["winners"] == [] and not read("edits")
    assert len(contacts) == 28 and len(ancestry_table) == 24 and len(observations) == 42
    steps, readings, costs, results = {}, {}, {}, {}
    for k,g in runs.items():
        n,d,q,r = k
        absent,off,alone = (runs[p] for p in family(k))
        readings[k] = metrics = stats(k,g,alone)
        if k in designs:
            metrics["residual"] = residual(g)
            same(ancestry(g),ancestry_table[key(*k)])
        same(metrics,observations[key(*k)])
        if not d:
            continue
        failures = []
        for x in signs:
            ref = contacts[key(*k)][str(x)]
            hit, counts = check_front(x,alone[x],g[x],ref["front"])
            departures, marks = mixed([alone[0],alone[x],g[0],g[x]],n,ref["L4"])
            if not hit:
                assert ref["joint"] is None
                assert [p for p in alone[x][3] if sum(p) == 3] == [(1,1,1)]
                failures.append([1,"noHFront",x,counts])
                continue
            joint = contact(g[x],g[0],absent[x],ref["joint"])
            changed_h = [(t,p) for t in range(1,8) for p in H.values()
                         if val(g[x],t,p) != val(g[0],t,p)]
            if not joint:
                assert changed_h == [(3,p) for p in H.values()]
                assert all(val(g[x],3,p) == val(absent[x],3,p) == x for p in H.values())
                failures.append([2,"jointMissing",x])
                continue
            assert departures and marks == {(7,H[d*x])}
            assert not code(absent,window) and not committed(absent)
            assert all(pair(alone[x],7,p) == (-x,0) for p in B.values())
            assert all(pair(alone[x],7,p) == (0,-x) for p in A.values())
            failures.append([3,*first_window(alone)])
        steps[k] = min(failures,key=lambda row:row[0])
        assert failures[0][0] == failures[1][0]

    vac, clock_free = {}, []
    for k in designs:
        n,d,q,r = k
        g = runs[k]
        no_d,off,_ = family(k)
        absent,disabled = runs[no_d],runs[off]
        rem = readings[no_d]
        removal = dict(marked=rem["separated"],clockFree=rem["clockFree"],read=rem["read"],
                       acts=rem["acts"],commitment=[starts(absent[x],A) == ([[11,x]] if x else [])
                                                   for x in labels])
        mismatch, by_input, wide = difference(g,disabled)
        assert mismatch and wide and not committed(g)
        costs[k] = cost(g[1])["cuts"][0][:2]
        done = steps[k][0]-1
        info = dict(byInput=by_input,completed=done,disabledMismatch=mismatch,edits={},
                    failure=steps[k],initial=costs[k],removal=removal,wideChanges=wide)
        same(info,prior["designs"][key(*k)])
        if done == 2:
            actual(k,g,disabled,absent)
        if code(g,window):
            assert hold(g)
            if n == 1:
                assert q == 0 and all(region(g[x],7,inward) != region(g[0],7,inward) for x in signs)
            clock_free.append(k)
        v = key(q,d*r)
        assert vac.setdefault(v,vacancy(k,g[0])) == vacancy(k,g[0])
        results[k] = [*k,*costs[k],done,steps[k][1],*(line(g[x]) for x in labels),
                      "different",len(wide),readings[k]["window"][0],int(code(g,window)),
                      readings[k]["read"][0],int(committed(g)),int(committed(absent)),
                      sum(len(starts(f,A)) for f in disabled.values())]
    assert len(vac) == 6 and len(clock_free) == 6 and len(prior["designs"]) == 24
    ordered = sorted(designs,key=lambda k:(costs[k],k))
    with (root/"designs.tsv").open() as handle:
        sheet = list(csv.reader(handle,delimiter="\t"))
    assert sheet[1:] == [list(map(str,results[k])) for k in ordered]
    ranking = sorted(ordered,key=lambda k:-steps[k][0])
    selected = ranking[0]
    assert list(selected) == prior["selected"] == [2,-1,0,1]
    assert ranking[1] == (2,1,0,-1)
    assert readings[selected]["access"] == [[True,False,True]]*3
    hazard = runs[2,-1,4,-1][1]
    assert inputs(hazard,7,B[1]) == [0,0,-1,0,0,1,0]
    assert inputs(hazard,9,B[1]) == [-1,0,0,-1,-1,-2,0]
    phases = read("phases")
    pairs = [(a,b) for a,b in combinations(ordered,2) if a[:2] == b[:2]]
    assert len(pairs) == len(phases) == 60
    for (a,b),ref in zip(pairs,phases):
        change, first, wide = difference(runs[a],runs[b])
        assert change
        acts = [[starts(runs[k][x],A) for x in labels] for k in (a,b)]
        same(dict(first=a,second=b,acts=acts,byInput=first,isolated=False,matched=False,
                  mismatch=change,wide=wide),ref)
    failures = Counter(steps[k][1] for k in designs)
    assert failures == dict(noHFront=12,jointMissing=10,freeField=2)
    report["primary"] = dict(histories=126,localRows=rows,firstFailures=failures,selected=selected,
                             vacancyByShiftAndProduct=vac,clockFree=clock_free,phasePairs=len(pairs),
                             matches=0,qualifiedForEdits=0)
    return selected,runs


def arrival(group):
    result = {}
    for x in signs:
        layers, marks = {}, {}
        for t in times:
            for p in changed(group[x],group[0],t):
                layers.setdefault(sum(p),t)
                marks.setdefault(p,t)
        result[x] = dict(H=[marks[p] for p in H.values()], layers=[layers[i] for i in (1,2,3)])
    return result


def booking(group):
    return {x:dict(acts=starts(f,A),bridge=starts(f,B),holder=[region(f,t,H.values()) for t in window],
                   actuator=[region(f,t,A.values()) for t in times]) for x,f in group.items()}


def prediction(group, free, original, source, variant):
    slow = variant == "delay"
    for g in (group,free):
        assert all(v["H"] == [3+slow]*2 and v["layers"] == [1+slow,2+slow,3+slow]
                   for v in arrival(g).values())
    assert not clear(free) and code(group,window) != slow and hold(group) == slow
    assert group[0] == original[0] and not any(free[0].values())
    misses = []
    for x,f in group.items():
        if slow and x:
            for t in times:
                # One whole parity sector follows the primary emitter with a one-tick delay.
                assert free[x][t] == source[x][t-1]
                assert not set(group[0][t]).intersection(free[x][t])
                assert f[t] == group[0][t] | free[x][t]
            assert all(not support(f,t).intersection(H.values()) for t in window)
            assert all(val(free[x],7,z) == -x for z in B.values())
        elif x:
            assert [val(f,t,H[-x]) for t in (7,9)] == [-x,-x]
            assert [val(f,t,H[x]) for t in (7,9)] == [0,-3*x]
        for j in signs:
            if not x:
                pred = {13:j}
            elif slow:
                pred = {6:x,8:-x,12:x,13:j}
            else:
                pred = dict.fromkeys((5,7,9,11,13),x)
                actual_vals = [val(f,t,A[j]) for t in pred]
                expected = [x,0,-2*x,-x,x] if x == j else [x,-x,0,-2*x,0]
                assert actual_vals == expected
            for t in range(-1,14):
                if val(f,t,A[j]) != pred.get(t,0):
                    misses.append([x,j,t])
    if slow:
        assert not misses
    else:
        assert misses and min(row[2] for row in misses) == 7
    return misses


def relay_difference(base, other=None):
    answer = {}
    for x,f in base.items():
        for t,p in product(range(13),wire):
            y = center(coincidence(f,t,p)-val(f,t-1,p))
            if val(f,t+1,p) != y:
                answer[x] = [t+1,p,inputs(f,t,p),val(f,t+1,p),y]
                break
        if x:
            assert answer[x][0:2] == [4,B[1]] and answer[x][-2:] == [x,0]
        if other is not None:
            t = next((t for t in times if f[t] != other[x][t]),None)
            assert t == (answer[x][0] if x in answer else None)
            assert not starts(other[x],A)
    return answer


def challenges(k,runs):
    data = read("challenge")
    no_d, off, source = family(k)
    assert list(k) == data["selected"]
    digest = sha256((root/"PREDICTION.md").read_bytes()).hexdigest()
    assert data["forecastSha256"] == digest
    assert digest == "25c170ad143d59e5229abfc14d25e60825b42e32aad2aef943708286c8aa74bb"
    extra, misses = {}, {}
    for v in ("front","delay"):
        g = extra[k,v] = launches(k,v)
        free = extra[source,v] = launches(source,v)
        sample = dict(actualArrival=arrival(g),freeArrival=arrival(free),clearance=clearance(free),
                      booking=booking(g),cones=ancestry(g),read=stats(k,g,free),residual=residual(g))
        same(sample,data["releases"][v])
        misses[v] = prediction(g,free,runs[k],runs[source],v)

    relay = data["relay"]
    assert not relay["edits"]
    same(relay_difference(runs[source]),relay["freeDifference"])
    for p in (k,no_d,off):
        g = extra[p,"relay"] = launches(p,"relay")
        sample = dict(arrival=arrival(g),firstDelta=relay_difference(runs[p],g),read=stats(p,g,None),
                      booking=booking(g),residual=residual(g))
        same(sample,relay["cases"][key(*p)])
        assert not starts(g[0],B)
        for x in signs:
            assert starts(g[x],B)[0] == ([6,-x] if p == no_d else [12,x])
    g = extra[k,"relay"]
    disabled = extra[off,"relay"]
    assert not code(g,window) and not code(disabled,window)
    assert val(g[1],12,B[1]) == 1 and not val(g[1],12,V[1])
    narrow,_,wide = difference(g,disabled)
    assert not narrow and narrow == relay["disabledMismatch"] and len(wide) == 42
    same(wide,relay["wideChanges"])
    assert ancestry(g) == relay["cones"]
    # Keep six-face opportunity counts distinct from the narrower actual relay graph.
    wired = ancestry(g,wired=True)
    n = key(1,11,1)
    rows = compare_runs(extra,data["histories"],read("challenge-local"))
    report["challenges"] = dict(histories=21, localRows=rows, predictionCurrentMisses=misses,
                                relayStarts=0, relayWideChanges=len(wide),
                                relayPositiveAt11From10=dict(geometric=relay["cones"][n][-2],
                                                             wired=wired[n][-2]))


def review():
    calibration()
    selected, histories = primary()
    challenges(selected,histories)
    assert len(fingerprints) == 176
    report["traceListSha256"] = sha256(json.dumps(fingerprints,sort_keys=True,
                                                  separators=(",",":")).encode()).hexdigest()
    report["traceCount"] = len(fingerprints)
    report["inverted"] = len(fingerprints)-7
    report["verdict"] = "No qualifying triplet in the 24 designs"
    Path("replay.json").write_text(json.dumps(report,sort_keys=True,indent=2)+"\n",encoding="ascii")


if __name__ == "__main__":
    try:
        review()
    finally:
        print("Peak KiB",resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)

