# Native copying into a free or ready holder; exact GF(2) computation per the copy decision rule
# in RESULT.md section 10. Deterministic. The helpers below are copied unchanged from freerec.py.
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


def colvec(P, rowsel, c):
    return sum((P[r] >> c & 1) << k for k, r in enumerate(rowsel))

def span_has(basis_cols, v):
    return rank(basis_cols + [v]) == rank(basis_cols)

def subspace(P, rows_out, hcols, tcols, free):
    """Target vectors a (over tcols) whose image on rows_out is in the span of the holder columns
    (free holder), or is zero (ready holder)."""
    Hc = [colvec(P, rows_out, c) for c in hcols] if free else []
    Tc = [colvec(P, rows_out, c) for c in tcols]
    K = []
    for a in range(1 << len(tcols)):
        v = 0
        for k in range(len(tcols)):
            if a >> k & 1: v ^= Tc[k]
        if span_has(Hc, v): K.append(a)
    return K

def copydim(P, hb, tb, outrows, free):
    K1 = subspace(P, hb, hb, tb, free)
    K2 = subspace(P, outrows, hb, tb, free)
    S = {x ^ y for x in K1 for y in K2}
    return len(tb) - (len(S).bit_length() - 1)

NOTIONS = ("CF", "CR", "CFT", "CRT")

def copy_dims(P, hb, tb, ob):
    return {"CF": copydim(P, hb, tb, ob, True), "CR": copydim(P, hb, tb, ob, False),
            "CFT": copydim(P, hb, tb, tb, True), "CRT": copydim(P, hb, tb, tb, False)}

def scan_copy(rows, cases, N, cap=CAP):
    I = [1 << i for i in range(N)]
    nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
    res = {c: {k: [] for k in NOTIONS} | {"max": {k: 0 for k in NOTIONS}, "free": [], "ready": []}
           for c in cases}
    P = rows[:]; t = 1
    while True:
        for c, (hb, tb, ob) in cases.items():
            dd = copy_dims(P, hb, tb, ob)
            for k in NOTIONS:
                if dd[k] > 0: res[c][k].append(t); res[c]["max"][k] = max(res[c]["max"][k], dd[k])
            f, r = dims(P, hb, hb, tb)
            if f > 0: res[c]["free"].append(t)
            if r > 0: res[c]["ready"].append(t)
        if P == I: return t, res
        if t >= cap: return None, res
        P = mul(nz, P); t += 1

def copy_cases(d, L, idx, N):
    out = {}
    for c, (hb, tb) in cases_for(d, L, idx).items():
        ob = [b for b in range(N) if b not in hb]
        out[c] = (hb, tb, ob)
    return out

def components(keys, groupings):
    parent = {k: k for k in keys}
    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]; x = parent[x]
        return x
    for g in groupings:
        first = {}
        for k in keys:
            lab = g[k]
            if lab in first: parent[find(k)] = find(first[lab])
            else: first[lab] = k
    return len({find(k) for k in keys})

if __name__ == "__main__":
    grid = [(1, L) for L in range(3, 17)] + [(2, L) for L in range(3, 7)]
    tot = {k: {"YES": 0, "NO": 0, "UNDECIDED": 0} for k in NOTIONS}
    ready_not_free = 0; implies = True; ncases = 0
    print("# main scan")
    for d, L in grid:
        S, idx, rows = leap_rows(d, L); N = len(rows)
        cases = copy_cases(d, L, idx, N)
        o, res = scan_copy(rows, cases, N)
        for c in cases:
            ncases += 1; r = res[c]
            for k in NOTIONS:
                tot[k]["YES" if r[k] else ("NO" if o is not None else "UNDECIDED")] += 1
            if r["CR"] and not r["CF"]: ready_not_free += 1
            if not (set(r["CF"]) <= set(r["free"]) and set(r["CR"]) <= set(r["ready"])): implies = False
            if any(r[k] for k in NOTIONS):
                print(f"d={d} L={L} ord={o} H={fmt(c[0])} T={fmt(c[1])} "
                      + " ".join(f"{k}={short(r[k])}/max{r['max'][k]}" for k in NOTIONS if r[k]))
        print(f"d={d} L={L} ord={o} cases={len(cases)} "
              + " ".join(f"{k}={sum(1 for c in cases if res[c][k])}" for k in NOTIONS))
    print("# summary cases", ncases, tot, "copyready_not_copyfree", ready_not_free, "copy_implies_record", implies)

    print("# S swap (must be NO)")
    rows = [1 << 1, 1 << 0, 1 << 2]
    dd = copy_dims(rows, [0], [1], [1, 2]); s_ok = dd["CF"] == 0 and dd["CR"] == 0; print("S", dd, "pass", s_ok)
    print("# C controlled-not (must fire)")
    rows = [(1 << 0) | (1 << 1), 1 << 1, 1 << 2]
    dd = copy_dims(rows, [0], [1], [1, 2]); c_ok = dd["CR"] == 1 and dd["CF"] == 0; print("C", dd, "pass", c_ok)
    print("# N2 F = 0")
    n2 = True
    for d, L in grid:
        S, idx, rows = leap_rows(d, L, zeroF=True); N = len(rows)
        o, res = scan_copy(rows, copy_cases(d, L, idx, N), N)
        n2 &= o is not None and all(not any(v[k] for k in NOTIONS) for v in res.values())
    print("N2 pass", n2)
    print("# B2 brute force, d = 1, L = 3..6")
    random.seed(1794)
    b2 = True
    for L in range(3, 7):
        S, idx, rows = leap_rows(1, L); N = len(rows)
        nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
        cases = copy_cases(1, L, idx, N)
        o, _ = scan_copy(rows, cases, N); T = min(2 * o, 64)
        for c, (hb, tb, ob) in cases.items():
            hm = sum(1 << b for b in hb); tm = sum(1 << b for b in tb); om = sum(1 << b for b in ob)
            envm = om ^ tm
            hsub = [sum(((v >> k) & 1) << b for k, b in enumerate(hb)) for v in range(1 << len(hb))]
            tsub = [sum(((a >> k) & 1) << b for k, b in enumerate(tb)) for a in range(1 << len(tb))]
            for e in (0, random.getrandbits(N) & envm):
                states = {(a, v): a | v | e for a in tsub for v in hsub}
                P = rows[:]
                for t in range(1, T + 1):
                    states = {k: apply(rows, y) for k, y in states.items()}
                    dd = copy_dims(P, hb, tb, ob)
                    for key, mask, free in (("CF", om, True), ("CR", om, False), ("CFT", tm, True), ("CRT", tm, False)):
                        if free:
                            gH = {a: frozenset(states[(a, v)] & hm for v in hsub) for a in tsub}
                            gO = {a: frozenset(states[(a, v)] & mask for v in hsub) for a in tsub}
                        else:
                            gH = {a: states[(a, hsub[0])] & hm for a in tsub}
                            gO = {a: states[(a, hsub[0])] & mask for a in tsub}
                        if components(tsub, [gH, gO]) != 2 ** dd[key]:
                            b2 = False; print("B2 FAIL", key, L, fmt(c[0]), fmt(c[1]), t)
                    P = mul(nz, P)
        print(f"B2 L={L} T={T} pass={b2}")
    print("# controls", {"S": s_ok, "C": c_ok, "N2": n2, "B2": b2})
