# OF-4 native preparation, exact GF(2) computation per the decision rule in RESULT.md section 9. Deterministic.
import itertools, random, sys
CAP = 200000

def sites(d, L):
    return list(itertools.product(range(L), repeat=d))

def leap_rows(d, L, zeroF=False):
    S = sites(d, L); idx = {s: k for k, s in enumerate(S)}; n = len(S)
    rows = [0] * (2 * n)
    for s, k in idx.items():
        rows[2 * k] = 1 << (2 * k + 1)                      # new c = pi
        r = 1 << (2 * k)                                    # new pi = F(pi) - c
        if not zeroF:
            for a in range(d):
                for sg in (1, -1):
                    t = list(s); t[a] = (t[a] + sg) % L
                    r ^= 1 << (2 * idx[tuple(t)] + 1)        # multiplicity mod 2, as waveF
        rows[2 * k + 1] = r
    return S, idx, rows

def mask_of(R, idx):
    m = 0; rr = []
    for s in R:
        k = idx[s]; m |= 3 << (2 * k); rr += [2 * k, 2 * k + 1]
    return m, rr

def scan(rows, regions, cap=CAP):
    N = len(rows); I = [1 << i for i in range(N)]
    nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
    P = rows[:]; hits = {R: [] for R in regions}; t = 1
    while True:
        for R, (m, rr) in regions.items():
            if all(P[i] & m == 0 for i in rr): hits[R].append(t)
        if P == I: return t, hits
        if t >= cap: return None, hits
        Q = []
        for i in range(N):
            v = 0
            for j in nz[i]: v ^= P[j]
            Q.append(v)
        P = Q; t += 1

def regions_for(d, L, idx):
    out = []
    if d == 1:
        for k in range(1, L): out.append(tuple((i,) for i in range(k)))
        for sz in range(1, 4):
            for rest in itertools.combinations(range(1, L), sz - 1):
                out.append(tuple(sorted([(0,)] + [(i,) for i in rest])))
    else:
        out += [((0, 0),), ((0, 0), (1, 0)), ((0, 0), (0, 1), (1, 0), (1, 1))]
    seen = []; [seen.append(R) for R in out if R not in seen]
    return {R: mask_of(R, idx) for R in seen}

def fmt(R): return "{" + ",".join("".join(map(str, s)) for s in R) + "}"

grid = [(1, L) for L in range(3, 17)] + [(2, L) for L in range(3, 7)]
summary = {"PREP": 0, "NOPREP": 0, "UNDECIDED": 0}
print("# main scan")
for d, L in grid:
    S, idx, rows = leap_rows(d, L)
    regs = regions_for(d, L, idx)
    o, hits = scan(rows, regs)
    for R in regs:
        h = hits[R]
        if o is None: oc = "PREP" if h else "UNDECIDED"
        else: oc = "PREP" if h else "NOPREP"
        summary[oc] += 1
        if oc != "NOPREP":
            print(f"d={d} L={L} ord={o} R={fmt(R)} {oc} times={h[:12]}{'...' if len(h)>12 else ''} count={len(h)}")
    print(f"d={d} L={L} ord={o} regions={len(regs)} prep={sum(1 for R in regs if hits[R])}")
print("# summary", summary)

print("# C1 R = all sites")
c1 = True
for d, L in grid:
    S, idx, rows = leap_rows(d, L)
    o, hits = scan(rows, {"all": mask_of(S, idx)})
    ok = (o is not None) and not hits["all"]; c1 &= ok
    print(f"C1 d={d} L={L} ord={o} pass={ok}")
print("# C2 F = 0")
c2 = True
for d, L in grid:
    S, idx, rows = leap_rows(d, L, zeroF=True)
    regs = regions_for(d, L, idx)
    o, hits = scan(rows, regs)
    ok = (o is not None) and all(not h for h in hits.values()); c2 &= ok
    print(f"C2 d={d} L={L} ord={o} pass={ok}")
print("# C3 brute force, d = 1, L = 3..6")
random.seed(1794)
def mul(nz, P):
    out = []
    for js in nz:
        v = 0
        for j in js: v ^= P[j]
        out.append(v)
    return out

def apply(rows, x):
    return sum(1 << i for i, r in enumerate(rows) if bin(r & x).count("1") & 1)
c3 = True
for L in range(3, 7):
    S, idx, rows = leap_rows(1, L); N = len(rows)
    regs = regions_for(1, L, idx)
    o, _ = scan(rows, regs)
    T = min(2 * o, 64)
    for R, (m, rr) in regs.items():
        restm = ((1 << N) - 1) ^ m
        for e in (0, random.getrandbits(N) & restm):
            sub = [x for x in range(1 << N) if x & restm == e]
            P = rows[:]; nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
            ys = sub[:]
            for t in range(1, T + 1):
                ys = [apply(rows, y) for y in ys]
                const = len({y & m for y in ys}) == 1
                blk = all(P[i] & m == 0 for i in rr)
                if const != blk:
                    c3 = False; print("C3 FAIL", L, fmt(R), t)
                P = mul(nz, P)
    print(f"C3 L={L} T={T} pass={c3}")
print("# C4 cyclic shift")
n = 5; rows = [1 << ((i + 1) % n) for i in range(n)]
o, hits = scan(rows, {"0": (1, [0])})
c4 = 1 in hits["0"]; print(f"C4 ord={o} B1zero={c4} pass={c4}")
print("# controls", {"C1": c1, "C2": c2, "C3": c3, "C4": c4})
