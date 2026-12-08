# Native recording into a free holder; exact GF(2) computation per the decision rule in
# RESULT.md section 10. Deterministic. The helpers below are copied unchanged from prepweak.py.
import itertools, random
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

def scan_full_unused(rows, regions, cap=CAP):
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



def mul(nz, P):
    out = []
    for js in nz:
        v = 0
        for j in js: v ^= P[j]
        out.append(v)
    return out

def apply(rows, x):
    return sum(1 << i for i, r in enumerate(rows) if bin(r & x).count("1") & 1)

def rank(vecs):
    basis = {}
    for v in vecs:
        while v:
            h = v.bit_length() - 1
            if h in basis: v ^= basis[h]
            else: basis[h] = v; break
    return len(basis)


def cols(rowsel, P, colbits):
    """Rows rowsel of P restricted to the column positions colbits, packed as ints."""
    out = []
    for i in rowsel:
        v = 0
        for k, c in enumerate(colbits):
            if P[i] >> c & 1: v |= 1 << k
        out.append(v)
    return out

def dims(P, hrows, hcols, tcols):
    B = cols(hrows, P, hcols)
    Mt = cols(hrows, P, tcols)
    nb = len(hcols)
    BM = [b | (m << nb) for b, m in zip(B, Mt)]
    rb = rank(B)
    return rank(BM) - rb, rank(Mt)

def site_bits(R, idx):
    out = []
    for s in R:
        k = idx[s]; out += [2 * k, 2 * k + 1]
    return out

def scan_case(rows, cases, cap=CAP):
    N = len(rows); I = [1 << i for i in range(N)]
    nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
    res = {c: {"free": [], "ready": [], "maxfree": 0} for c in cases}
    P = rows[:]; t = 1
    while True:
        for c, (hb, tb) in cases.items():
            f, r = dims(P, hb, hb, tb)
            if f > 0: res[c]["free"].append(t); res[c]["maxfree"] = max(res[c]["maxfree"], f)
            if r > 0: res[c]["ready"].append(t)
        if P == I: return t, res
        if t >= cap: return None, res
        P = mul(nz, P); t += 1

def cases_for(d, L, idx):
    out = {}
    if d == 1:
        for h in (1, 2, 3):
            H = tuple((i,) for i in range(h))
            for k in (1, 2):
                for j in range(h, L - k + 1):
                    T = tuple((i,) for i in range(j, j + k))
                    out[(H, T)] = None
    else:
        for H in (((0, 0),), ((0, 0), (1 % L, 0))):
            for T in (((2 % L, 0),), ((1 % L, 1 % L),), ((0, 2 % L),)):
                if not set(H) & set(T): out[(H, T)] = None
    return {c: (site_bits(c[0], idx), site_bits(c[1], idx)) for c in out}

def short(h): return f"{h[:10]}{'...' if len(h) > 10 else ''} n={len(h)}"

if __name__ == "__main__":
    grid = [(1, L) for L in range(3, 17)] + [(2, L) for L in range(3, 7)]
    tot = {"FREE": {"YES": 0, "NO": 0, "UNDECIDED": 0}, "READY": {"YES": 0, "NO": 0, "UNDECIDED": 0}}
    ready_not_free = 0; implication = True; ncases = 0
    print("# main scan")
    for d, L in grid:
        S, idx, rows = leap_rows(d, L)
        cases = cases_for(d, L, idx)
        o, res = scan_case(rows, cases)
        nfree = 0
        for c in cases:
            ncases += 1
            r = res[c]
            fo = "YES" if r["free"] else ("NO" if o is not None else "UNDECIDED")
            ro = "YES" if r["ready"] else ("NO" if o is not None else "UNDECIDED")
            tot["FREE"][fo] += 1; tot["READY"][ro] += 1
            if not set(r["free"]) <= set(r["ready"]): implication = False
            if ro == "YES" and fo == "NO": ready_not_free += 1
            empty_env = len(c[0]) + len(c[1]) == len(S)
            if r["free"]:
                nfree += 1
                print(f"d={d} L={L} ord={o} H={fmt(c[0])} T={fmt(c[1])}{' EMPTYENV' if empty_env else ''} "
                      f"FREE {short(r['free'])} maxfree={r['maxfree']}")
        print(f"d={d} L={L} ord={o} cases={len(cases)} free={nfree} "
              f"ready={sum(1 for c in cases if res[c]['ready'])}")
    print("# summary cases", ncases, tot, "ready_not_free", ready_not_free, "free_implies_ready", implication)

    print("# P1 swap (positive, must fire)")
    rows = [1 << 1, 1 << 0, 1 << 2]
    f, r = dims(rows, [0], [0], [1]); p1 = f == 1; print("P1 free(1)", f, "pass", p1)
    print("# N1 add (negative)")
    rows = [(1 << 0) | (1 << 1), 1 << 1, 1 << 2]
    f, r = dims(rows, [0], [0], [1]); n1 = f == 0 and r == 1; print("N1 free(1)", f, "ready(1)", r, "pass", n1)
    print("# N2 F = 0")
    n2 = True
    for d, L in grid:
        S, idx, rows = leap_rows(d, L, zeroF=True)
        o, res = scan_case(rows, cases_for(d, L, idx))
        ok = o is not None and all(not v["free"] and not v["ready"] for v in res.values()); n2 &= ok
    print("N2 pass", n2)
    print("# B1 brute force, d = 1, L = 3..6")
    random.seed(1794)
    b1 = True
    for L in range(3, 7):
        S, idx, rows = leap_rows(1, L); N = len(rows)
        nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
        cases = cases_for(1, L, idx)
        o, _ = scan_case(rows, cases); T = min(2 * o, 64)
        for c, (hb, tb) in cases.items():
            hm = sum(1 << b for b in hb); tm = sum(1 << b for b in tb)
            envm = ((1 << N) - 1) ^ hm ^ tm
            hsub = [sum(((v >> k) & 1) << b for k, b in enumerate(hb)) for v in range(1 << len(hb))]
            tsub = [sum(((a >> k) & 1) << b for k, b in enumerate(tb)) for a in range(1 << len(tb))]
            for e in (0, random.getrandbits(N) & envm):
                states = {(a, v): a | v | e for a in tsub for v in hsub}
                P = rows[:]
                for t in range(1, T + 1):
                    states = {k: apply(rows, y) for k, y in states.items()}
                    f, r = dims(P, hb, hb, tb)
                    sets = {frozenset(states[(a, v)] & hm for v in hsub) for a in tsub}
                    readies = {states[(a, hsub[0])] & hm for a in tsub}
                    if len(sets) != 2 ** f: b1 = False; print("B1 FAIL free", L, fmt(c[0]), fmt(c[1]), t)
                    if len(readies) != 2 ** r: b1 = False; print("B1 FAIL ready", L, fmt(c[0]), fmt(c[1]), t)
                    P = mul(nz, P)
        print(f"B1 L={L} T={T} pass={b1}")
    print("# controls", {"P1": p1, "N1": n1, "N2": n2, "B1": b1})
