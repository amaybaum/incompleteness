# OF-4 native, weaker preparation notions; exact GF(2) computation per the decision rule in RESULT.md section 9.
# The helpers below are copied unchanged from prep.py (which runs its scan on import).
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

def scan_full(rows, regions, cap=CAP):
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

def blocks(P, m, rr):
    B = [P[i] & m for i in rr]
    G = [P[i] & m for i in rr[1::2]]
    return B, G

def scan(rows, regions, cap=CAP):
    N = len(rows); I = [1 << i for i in range(N)]
    nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
    res = {R: {"SLICE": [], "FUNC": [], "SFUNC": [], "minrank": None, "cons": True,
               "prevG0": all(I[i] & m == 0 for i in rr[1::2])} for R, (m, rr) in regions.items()}
    P = rows[:]; t = 1
    while True:
        for R, (m, rr) in regions.items():
            B, G = blocks(P, m, rr); r = res[R]
            g0 = all(g == 0 for g in G); b0 = all(b == 0 for b in B)
            if b0 != (g0 and r["prevG0"]): r["cons"] = False
            r["prevG0"] = g0
            rb = rank(B)
            r["minrank"] = rb if r["minrank"] is None else min(r["minrank"], rb)
            if g0: r["SLICE"].append(t)
            if rb < len(rr): r["FUNC"].append(t)
            if rank(G) < len(rr) // 2: r["SFUNC"].append(t)
        if P == I: return t, res
        if t >= cap: return None, res
        P = mul(nz, P); t += 1

def short(h): return f"{h[:10]}{'...' if len(h) > 10 else ''} n={len(h)}"

if __name__ == "__main__":
    grid = [(1, L) for L in range(3, 17)] + [(2, L) for L in range(3, 7)]
    tot = {k: {"YES": 0, "NO": 0, "UNDECIDED": 0} for k in ("SLICE", "FUNC", "SFUNC")}
    cons = True
    print("# main scan")
    for d, L in grid:
        S, idx, rows = leap_rows(d, L)
        regs = regions_for(d, L, idx)
        o, res = scan(rows, regs)
        for R in regs:
            r = res[R]; cons &= r["cons"]
            line = []
            for k in ("SLICE", "FUNC", "SFUNC"):
                oc = "YES" if r[k] else ("NO" if o is not None else "UNDECIDED")
                tot[k][oc] += 1
                if r[k]: line.append(f"{k} {short(r[k])}")
            if line:
                print(f"d={d} L={L} ord={o} R={fmt(R)} |R|={len(R)} minrankB={r['minrank']} " + "; ".join(line))
        print(f"d={d} L={L} ord={o} regions={len(regs)} "
              + " ".join(f"{k}={sum(1 for R in regs if res[R][k])}" for k in ("SLICE", "FUNC", "SFUNC")))
    print("# summary", tot, "consistency", cons)

    print("# W1 whole torus")
    w1 = True
    for d, L in grid:
        S, idx, rows = leap_rows(d, L)
        o, res = scan(rows, {"all": mask_of(S, idx)})
        r = res["all"]; ok = o is not None and not (r["SLICE"] or r["FUNC"] or r["SFUNC"]); w1 &= ok
    print("W1 pass", w1)
    print("# W2 F = 0")
    w2 = True
    for d, L in grid:
        S, idx, rows = leap_rows(d, L, zeroF=True)
        o, res = scan(rows, regions_for(d, L, idx))
        ok = o is not None and all(not (r["SLICE"] or r["FUNC"] or r["SFUNC"]) for r in res.values()); w2 &= ok
    print("W2 pass", w2)
    print("# W3 brute force, d = 1, L = 3..6")
    random.seed(1794)
    w3 = True
    for L in range(3, 7):
        S, idx, rows = leap_rows(1, L); N = len(rows)
        nz = [[j for j in range(N) if rows[i] >> j & 1] for i in range(N)]
        regs = regions_for(1, L, idx)
        o, _ = scan(rows, regs); T = min(2 * o, 64)
        for R, (m, rr) in regs.items():
            restm = ((1 << N) - 1) ^ m
            gm = sum(1 << i for i in rr[1::2])
            for e in (0, random.getrandbits(N) & restm):
                ys = [x for x in range(1 << N) if x & restm == e]
                P = rows[:]
                for t in range(1, T + 1):
                    ys = [apply(rows, y) for y in ys]
                    B, G = blocks(P, m, rr)
                    if len({y & m for y in ys}) != 2 ** rank(B): w3 = False; print("W3 FAIL B", L, fmt(R), t)
                    if len({y & gm for y in ys}) != 2 ** rank(G): w3 = False; print("W3 FAIL G", L, fmt(R), t)
                    P = mul(nz, P)
        print(f"W3 L={L} T={T} pass={w3}")
    print("# W4 cyclic shift")
    rows = [1 << ((i + 1) % 5) for i in range(5)]
    B = [rows[0] & 1]
    w4 = rank(B) < 1; print("W4 rankB1", rank(B), "pass", w4)
    print("# W5 partial preparation")
    rows = [1 << 2, 1 << 1, 1 << 0]
    B = [rows[i] & 3 for i in (0, 1)]
    w5 = rank(B) == 1 and any(B); print("W5 rankB1", rank(B), "B1nonzero", any(B), "pass", w5)
    print("# controls", {"W1": w1, "W2": w2, "W3": w3, "W4": w4, "W5": w5, "consistency": cons})
