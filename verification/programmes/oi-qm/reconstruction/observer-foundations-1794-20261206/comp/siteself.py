"""Q1 check: the single-site block of the second-order wave update over GF(2).

Exact finite computation, as registered in RESULT.md section 12. The update is simulated from
the kernel definitions: leap F x i = ((x i).2, F (cur x) i - (x i).1) and
waveF d L q 1 c i = sum over p in Fin d x Bool of c (i + dir p), dir (k, true) = e_k,
dir (k, false) = -e_k.
"""
import itertools

CAP = 2048


def torus(d, L):
    sites = list(itertools.product(range(L), repeat=d))
    idx = {s: n for n, s in enumerate(sites)}
    nb = []
    for s in sites:
        row = []
        for k in range(d):
            for sgn in (1, -1):
                t = list(s)
                t[k] = (t[k] + sgn) % L
                row.append(idx[tuple(t)])
        nb.append(row)
    return nb


def complete(n):
    return [[j for j in range(n) if j != i] for i in range(n)]


def step(nb, q, prev, cur):
    new = [(sum(cur[j] for j in nb[i]) - prev[i]) % q for i in range(len(nb))]
    return cur, new


def unit(n, i, slot):
    prev = [0] * n
    cur = [0] * n
    (prev if slot == 0 else cur)[i] = 1
    return prev, cur


def blocks(nb, q, i, cap):
    """Blocks B_t at site i (rows: prev, cur at t; columns: prev, cur at 0), t = 1..K."""
    n = len(nb)
    starts = [unit(n, i, 0), unit(n, i, 1)]
    states = [s for s in starts]
    out = []
    K = cap
    for t in range(1, cap + 1):
        states = [step(nb, q, p, c) for p, c in states]
        (p0, c0), (p1, c1) = states
        out.append(((p0[i], p1[i]), (c0[i], c1[i])))
        if all(states[m][0] == starts[m][0] and states[m][1] == starts[m][1] for m in range(2)):
            K = t
            break
    return out, K


def diag_powers(nb, q, K):
    n = len(nb)
    w = [0] * n
    w[0] = 1
    vals = []
    for _ in range(K):
        w = [sum(w[j] for j in nb[i]) % q for i in range(n)]
        vals.append(w[0])
    return vals


def u(n):
    if n < 0:
        return 0
    return 1 if n % 2 == 0 else 0


def check(nb, q):
    bl, K = blocks(nb, q, 0, CAP)
    dp = diag_powers(nb, q, K)
    i2 = all(v == 0 for v in dp)
    i1 = all((b[0][0] * b[1][1] - b[0][1] * b[1][0]) % q != 0 for b in bl)
    i3 = all(b == ((u(t - 2), u(t - 1)), (u(t - 1), u(t))) for t, b in enumerate(bl, 1))
    first2 = next((k for k, v in enumerate(dp, 1) if v != 0), None)
    return K, i1, i2, i3, first2


def main():
    lines = []
    allok = True
    # controls
    K, i1, i2, i3, f2 = check(complete(5), 2)
    P = i1 and i2 and i3
    lines.append(f"P  K5 GF(2): K={K} I1={i1} I2={i2} I3={i3} -> {'PASS' if P else 'FAIL'}")
    K, i1, i2, i3, f2 = check(complete(4), 2)
    X1 = not i2
    lines.append(f"X1 K4 GF(2): K={K} I1={i1} I2={i2} (first k with (A^k)_00 != 0: {f2}) I3={i3} -> {'PASS' if X1 else 'FAIL'}")
    K, i1, i2, i3, f2 = check(torus(1, 5), 3)
    X2 = not i2
    lines.append(f"X2 waveRule 1 5 3 1 GF(3): K={K} I1(GF(3) block invertible)={i1} I2={i2} (first k: {f2}) -> {'PASS' if X2 else 'FAIL'}")
    T = True
    for d, Ls in ((1, range(1, 17)), (2, range(1, 7))):
        for L in Ls:
            nb = torus(d, L)
            b0, K0 = blocks(nb, 2, 0, CAP)
            for i in range(1, len(nb)):
                bi, Ki = blocks(nb, 2, i, CAP)
                if bi != b0:
                    T = False
    lines.append(f"T  translation (d=1 L<=16, d=2 L<=6): {'PASS' if T else 'FAIL'}")
    B = True
    for L in range(1, 6):
        nb = torus(1, L)
        _, K = blocks(nb, 2, 0, CAP)
        tmax = min(K, 64)
        for rest in itertools.product(range(4), repeat=L - 1):
            outs = {t: set() for t in range(1, tmax + 1)}
            for a in range(4):
                pairs = [(a >> 1) & 1, a & 1] + [x for r in rest for x in ((r >> 1) & 1, r & 1)]
                prev = pairs[0::2]
                cur = pairs[1::2]
                for t in range(1, tmax + 1):
                    prev, cur = step(nb, 2, prev, cur)
                    outs[t].add((prev[0], cur[0]))
            if any(len(v) != 4 for v in outs.values()):
                B = False
    lines.append(f"B  brute force d=1 L=1..5, every rest, t<=min(K,64): {'PASS' if B else 'FAIL'}")
    controls = P and X1 and X2 and T and B
    lines.append(f"CONTROLS {'PASS' if controls else 'FAIL'}")
    # Countercontrols added after the registered run (independent review, nit N1); they are not
    # part of the registered gate above. Each violates one hypothesis only and must break the
    # site return itself (I1 and I3 false), not only I2.
    K, i1, i2, i3, f2 = check([[0, 1, 2, 3]] * 4, 2)
    X3 = not i1 and not i3
    lines.append(f"X3 all-ones 4x4 GF(2) (S, E hold; Z fails): K={K} I1={i1} I2={i2} (first k: {f2}) I3={i3} -> {'PASS' if X3 else 'FAIL'}")
    K, i1, i2, i3, f2 = check([[1, 3], [2, 3], [0, 3], []], 2)
    X4 = not i1 and not i3
    lines.append(f"X4 directed 0->1,3; 1->2,3; 2->0,3 GF(2) (Z, E hold; S fails): K={K} I1={i1} I2={i2} (first k: {f2}) I3={i3} -> {'PASS' if X4 else 'FAIL'}")
    lines.append("# main check")
    fails = []
    for d, Ls in ((1, range(1, 129)), (2, range(1, 17)), (3, range(1, 9))):
        for L in Ls:
            K, i1, i2, i3, f2 = check(torus(d, L), 2)
            full = K < CAP or (K == CAP)
            cov = "period" if K < CAP else "cap"
            ok = i1 and i2 and i3
            lines.append(f"d={d} L={L} K={K} ({cov}) I1={i1} I2={i2} I3={i3}")
            if not ok:
                fails.append((d, L))
    n = 128 + 16 + 8
    lines.append(f"TORI {n} FAILURES {len(fails)} {fails}")
    if not controls:
        lines.append("VERDICT VOID (control failed)")
    elif fails:
        lines.append("VERDICT COUNTEREXAMPLE")
    else:
        lines.append("VERDICT CONSISTENT on the tori and times checked")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
