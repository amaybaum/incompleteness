"""Exact computations for MEAN-DEFECT-LEAN (#1049), target 5 and the target 4 control.

R_q on the cubic lattice: y(t+1) = G(S(t)) - y(t-1), G(s) = floor((s+1)/3), S the sum over the
six neighbours. Residual r(s) = G(s) - s/3. Initial slices y(0), y(1): independent two-point
offsets {0, 1} with common fraction f at every site, independent across slices unless stated.
Elements of Q(w), w a primitive cube root of unity, are pairs (a, b) = a + b w, exact.
For z = a + b w: Re z = a - b/2, Im z = b sqrt(3)/2, so -(2/(3 sqrt 3)) Im z = -b/3.
Run: python3 mean_defect_comp.py  (deterministic; output in mean_defect_comp_output.txt).
"""
from fractions import Fraction as Fr
import math

E = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
O = (0, 0, 0)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def G(s):
    return (s + 1) // 3


def r(s):
    return Fr(G(s)) - Fr(s, 3)


def qmul(z, u):  # (a + b w)(c + d w), w^2 = -1 - w
    a, b = z
    c, d = u
    return (a * c - b * d, a * d + b * c - b * d)


def qconj(z):  # conj(a + b w) = a + b w^2 = (a - b) - b w
    a, b = z
    return (a - b, -b)


def wpow(n):
    return [(Fr(1), Fr(0)), (Fr(0), Fr(1)), (Fr(-1), Fr(-1))][n % 3]


def resid_of_char(z):  # -(2/(3 sqrt 3)) Im z
    return -z[1] / 3


def re(z):
    return z[0] - z[1] / 2


FS = [Fr(1, 3), Fr(1, 2), Fr(2, 3), Fr(1, 4), Fr(1, 8)]
out = []

# Step 1: direct enumeration over the six neighbour offsets, against target 3 and beta_1.
out.append("step 1: E r(S(1)) by enumeration, by the residue formula, and beta_1")
for f in FS:
    direct = sum(f ** bin(c).count("1") * (1 - f) ** (6 - bin(c).count("1")) * r(bin(c).count("1"))
                 for c in range(64))
    h = (1 - f, f)  # E w^y
    H = (Fr(1), Fr(0))
    for _ in range(6):
        H = qmul(H, h)
    formula = resid_of_char(H)
    beta1 = f * (1 - f) * (2 * f - 1) * (3 * f - 1) * (3 * f - 2)
    out.append(f"  f={f}: enum={direct} formula={formula} beta1={beta1} agree={direct == formula == beta1}")

# Step 2: first-slice cone of S_0(2) = sum_{j~0} G(S_j(1)) - S_0(0).
nbr = E
cone1 = sorted({add(j, k) for j in nbr for k in E})          # origin and distance-2 sites
idx = {s: i for i, s in enumerate(cone1)}
rows = [[idx[add(j, k)] for k in E] for j in nbr]
n1 = len(cone1)
far_bits = [idx[add(e, e)] for e in E]                          # the six sites 2e
cnt = {}          # (popcount, T mod 3) -> count, T = sum_j G(S_j(1))
cnt_corr = {}     # (popcount, T mod 3, copied S_0(0) mod 3) -> count, for the countercontrol
for c in range(1 << n1):
    T = 0
    for row in rows:
        T += G(sum((c >> i) & 1 for i in row))
    k = bin(c).count("1")
    key = (k, T % 3)
    cnt[key] = cnt.get(key, 0) + 1
    s0 = sum((c >> i) & 1 for i in far_bits)
    key2 = (k, T % 3, s0 % 3)
    cnt_corr[key2] = cnt_corr.get(key2, 0) + 1
out.append(f"step 2: first-slice cone {n1} sites, {1 << n1} configurations; zero-slice cone 6 sites")


def law_T(f):
    pT = [Fr(0)] * 3
    for (k, t), v in cnt.items():
        pT[t] += v * f ** k * (1 - f) ** (n1 - k)
    return pT


def law_S0(f):
    pY = [Fr(0)] * 3
    for j in range(7):
        pY[j % 3] += math.comb(6, j) * f ** j * (1 - f) ** (6 - j)
    return pY


out.append("step 2: E r(S(2)) by residue convolution; identity -(2/(3 sqrt 3)) Im(Phi conj H0);"
           " decomposition -Re(Phi) E r(S(1)) - (2/(3 sqrt 3)) Im(Phi) Re(H)")
for f in FS:
    pT, pY = law_T(f), law_S0(f)
    er2 = sum(pT[a] * pY[b] * r(a - b) for a in range(3) for b in range(3))
    Phi = (pT[0] - pT[2], pT[1] - pT[2])
    H = (pY[0] - pY[2], pY[1] - pY[2])
    ident = resid_of_char(qmul(Phi, qconj(H)))
    er1 = resid_of_char(H)
    decomp = -re(Phi) * er1 - (Phi[1] / 3) * re(H)
    out.append(f"  f={f}: E r(S(2))={er2} (~{float(er2):.6e}); identity agrees={er2 == ident};"
               f" decomposition agrees={er2 == decomp}; Re Phi={re(Phi)} (~{float(re(Phi)):.4f});"
               f" sign(step1)={(er1 > 0) - (er1 < 0)} sign(step2)={(er2 > 0) - (er2 < 0)};"
               f" |step2|<|step1|={abs(er2) < abs(er1)}")

# Countercontrol: the identity needs independent slices. Correlated law with the same
# marginals: the zero-slice offset at each neighbour e copies the first-slice offset at 2e.
out.append("countercontrol: zero-slice offset at e copies the first-slice offset at 2e (same marginals)")
for f in (Fr(1, 4), Fr(1, 8)):
    er2 = Fr(0)
    for (k, t, s0), v in cnt_corr.items():
        er2 += v * f ** k * (1 - f) ** (n1 - k) * r(t - s0)
    pT, pY = law_T(f), law_S0(f)
    Phi = (pT[0] - pT[2], pT[1] - pT[2])
    H0 = (pY[0] - pY[2], pY[1] - pY[2])
    ident = resid_of_char(qmul(Phi, qconj(H0)))
    out.append(f"  f={f}: exact={er2} identity-with-independence={ident} agree={er2 == ident}")

# Step 3 dependency cone of S_0(3) = sum_{j~0} G(S_j(2)) - S_0(1).
d2 = {add(j, k) for j in nbr for k in E}                       # y(2) sites feeding S_j(2)
first = set(nbr)                                               # S_0(1)
first |= {add(k, e) for k in d2 for e in E}                   # S_k(1) for y_k(2)
zero = set(d2)                                                 # y_k(0) for y_k(2)
out.append(f"step 3: cone of S_0(3): first slice {len(first)} sites, zero slice {len(zero)} sites,"
           f" 2^{len(first) + len(zero)} configurations; stop threshold 2^24")

# Target 4 control on the complete graph K7 (degree six): mean residual at site 0 and mean block
# error (P = average over all sites, L = 2) at steps 1..5, exact, both slices i.i.d. two-point
# offsets {0,1} with fraction f. On K7 the block error equals the site-averaged residual.
V = 7
NB = [[j for j in range(V) if j != i] for i in range(V)]


def stepK(u, v):
    return v, tuple(G(sum(v[j] for j in NB[i])) - u[i] for i in range(V))


out.append("target 4 control on K7: mean residual at site 0 and mean block error, steps 1..5")
for f in (Fr(1, 2), Fr(1, 4)):
    acc_r = [Fr(0)] * 5
    acc_e = [Fr(0)] * 5
    for c in range(1 << (2 * V)):
        u = tuple((c >> i) & 1 for i in range(V))
        v = tuple((c >> (V + i)) & 1 for i in range(V))
        k = sum(u) + sum(v)
        w = f ** k * (1 - f) ** (2 * V - k)
        for t in range(5):
            S = sum(v[j] for j in NB[0])
            acc_r[t] += w * r(S)
            u2, v2 = stepK(u, v)
            P = lambda y: Fr(sum(y), V)
            acc_e[t] += w * (P(v2) - (2 * P(v) - P(u)))
            u, v = u2, v2
    out.append(f"  f={f}: residual={[str(x) for x in acc_r]} block error={[str(x) for x in acc_e]}")

text = "\n".join(out) + "\n"
print(text, end="")
