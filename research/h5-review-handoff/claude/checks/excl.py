# Information-exclusion test: can two DISJOINT record regions jointly hold a site's
# current value and its conjugate (previous value)?  Decision rule fixed before running:
#   control A   additive rule, isotropic start       -> max sum must be <= log q (else test void)
#   counter B   additive rule, non-isotropic start   -> must exceed log q somewhere (else test void)
#   counter C   linear non-symplectic countermap     -> informational
#   rounded     report max; "exceeds" or "no violation found in range"
import numpy as np, itertools, sys, math

def cen(x, q):                       # centred representative
    h = (q - 1) // 2
    return ((x + h) % q) - h

def Gfl(s):                          # G(s) = floor((s+1)/3)
    return np.floor_divide(s + 1, 3)

def drive(name, c, q):
    L = c.shape[1]
    l, r = np.roll(c, 1, 1), np.roll(c, -1, 1)
    if name == "additive":
        return (l + r) % q
    if name == "roundsum":           # G of the centred neighbour sum (rule-Q type)
        return Gfl(cen(l, q) + cen(r, q)) % q
    if name == "roundsum3":          # G of centred sum incl. self
        return Gfl(cen(l, q) + cen(r, q) + cen(c, q)) % q
    if name == "onsite":             # additive + on-site non-affine term (gradient type)
        return (l + r + Gfl(cen(c, q))) % q
    raise ValueError(name)

def step(name, c, p, q, B=None):
    F = drive(name if name != "nonsymp" else "additive", c, q)
    if name == "nonsymp":
        return (F - (p * B) % q) % q, c
    return (F - p) % q, c

def H(keys):
    _, cnt = np.unique(keys, return_counts=True)
    pr = cnt / cnt.sum()
    return float(-(pr * np.log(pr)).sum())

def enc(cols, q):
    k = np.zeros(cols[0].shape[0], dtype=np.int64)
    for col in cols:
        k = k * q + col
    return k

def run(name, q, L, start, T, B=None):
    idx = np.array(list(itertools.product(range(q), repeat=L)), dtype=np.int64)
    z = np.zeros_like(idx)
    if start == "c0":   c, p = z.copy(), idx.copy()          # c known, p uniform
    elif start == "p0": c, p = idx.copy(), z.copy()          # p known, c uniform
    elif start == "pairhalf":                                # non-isotropic, same cardinality
        half = L // 2
        idx2 = np.array(list(itertools.product(range(q), repeat=2 * half)), dtype=np.int64)
        n = idx2.shape[0]
        c = np.zeros((n, L), dtype=np.int64); p = np.zeros((n, L), dtype=np.int64)
        # even sites pair-known (0,0); odd sites fully unknown
        odd = [i for i in range(L) if i % 2 == 1][:half]
        for a, s in enumerate(odd):
            c[:, s] = idx2[:, a]; p[:, s] = idx2[:, half + a]
        if L % 2 == 1: pass
    best = (-1.0, None)
    others = list(range(1, L))
    for t in range(1, T + 1):
        c, p = step(name, c, p, q, B)
        Hc, Hp = H(c[:, 0]), H(p[:, 0])
        for mask in range(1, 2 ** len(others) - 1):
            R1 = [s for b, s in enumerate(others) if mask >> b & 1]
            R2 = [s for b, s in enumerate(others) if not mask >> b & 1]
            k1 = enc([c[:, s] for s in R1] + [p[:, s] for s in R1], q)
            k2 = enc([c[:, s] for s in R2] + [p[:, s] for s in R2], q)
            I1 = Hc + H(k1) - H(k1 * q + c[:, 0])
            I2 = Hp + H(k2) - H(k2 * q + p[:, 0])
            if I1 + I2 > best[0]:
                best = (I1 + I2, (t, R1, R2, round(I1, 6), round(I2, 6)))
    return best

if __name__ == "__main__":
    out = []
    for q, L, T in [(3, 6, 12), (5, 5, 12)]:
        lq = math.log(q)
        print(f"--- q={q} L={L} T<={T}  log q = {lq:.6f}")
        A  = [run("additive", q, L, s, T) for s in ("c0", "p0")]
        Bc = run("additive", q, L, "pairhalf", T)
        Bm = np.array([1 + (i % 2) for i in range(L)], dtype=np.int64)   # diag(1,2,1,2,..)
        Cc = [run("nonsymp", q, L, s, T, B=Bm) for s in ("c0", "p0")]
        okA = all(a[0] <= lq + 1e-9 for a in A); okB = Bc[0] > lq + 1e-9
        print("control A additive/isotropic  :", [round(a[0] / lq, 6) for a in A], "PASS" if okA else "FAIL")
        print("counter B additive/pair-known :", round(Bc[0] / lq, 6), Bc[1], "PASS" if okB else "FAIL")
        print("counter C linear non-symplectic:", [(round(a[0] / lq, 6), a[1]) for a in Cc])
        if not (okA and okB):
            print("CONTROLS NOT GREEN -> no verdict"); continue
        for name in ("roundsum", "roundsum3", "onsite"):
            for s in ("c0", "p0"):
                b = run(name, q, L, s, T)
                v = "EXCEEDS log q" if b[0] > lq + 1e-9 else "no violation found in range"
                print(f"{name:10s} start={s}: max sum / log q = {b[0] / lq:.6f}  {v}  at {b[1]}")
