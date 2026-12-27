#!/usr/bin/env python3
"""REV-III exact enumeration (PLAN.md section 7), independent of the kernel.

Population: every map F on V x H with |V| = 2 and |H| in {1, 2, 3}, and every nonempty hidden
support S with the uniform prior on S (327,364 members). Arithmetic is integer (weights count
hidden values) and fractions.Fraction where a quotient is formed.

Quantities, for a member (F, S), with weights w_0(x, h) = [h in S]:
  vm_k(v)      visible marginal of F^k pushed from w_0 (uniform iff vm_k(v) = |S| for every v)
  J_k(v, v')   joint weight of (X_k, X_{k+1}) = (v, v')
  P_k          the one-step kernel J_k(v, .) / vm_k(v); DS(P_k): every vm_k(v) > 0 and every
               column of P_k sums to 1 (rows then sum to 1)
  Gamma_t      REV-FR's rooted map, in counts: Gamma_t(a, j) = #{h in S : F^t(a, h)_1 = j}
  G            F bijective;  W2s  every state of V x S lies on a cycle of F
  FI_t         x -> F^t(x, h) injective for every h in S;  FIinf  FI_t for every t >= 1
  W4           Gamma_n = |S| * identity for some n >= 1
  E1           Gamma_t doubly stochastic (column sums |S|) for every t >= 1
Every all-time quantity is decided exactly on t <= n + L, where n = |V x H| bounds the transient
and L is the lcm of F's cycle lengths: for t >= n, F^t maps into the eventual image and
F^(t+L) = F^t.

Replay of REV-OBS (RESULT.md section 5.4 item 7 of that record): for S = H, the stationarity
condition StatCond F perm K for K <= 3 (letters 0 = identity, 1 = flip; definition of
InterventionNecessity.StatCond), reducedness Red (InterventionNecessity.Red, times t <= n) and G
are tallied; REV-OBS reports 642 (Red, G), 1,482 (not Red, not G), 104 (not Red, G).

Controls (each must hold; the last line is generated from them):
  E-C1  K3: (DS(P_k) for every k) iff (vm_k uniform for every k), on every member
  E-C2  K3 countermodel F(v, h) = (h, 0), |H| = 2, S = H: DS(P_0), and vm_2 = (4, 0), not uniform
  E-C3  specialization: G with S = H gives a uniform marginal at every k, on every member
  E-C4  E1 iff uniform marginal at every k, on every member
  E-C5  REV-OBS tally replays: (Red, G) = 642, (not Red, not G) = 1482, (not Red, G) = 104,
        (Red, not G) = 0
  E-C6  REV-FR FR-3 shadow: with S = H, W2s iff G, on every member
  E-C7  the hidden merge (x, h) -> (x, 0) on |H| = 2 and the six-state map of REV-OBS on |H| = 3,
        S = H: uniform marginal at every k and F not injective
"""
import itertools
import math
from fractions import Fraction as Fr

NV = 2


def lcm_list(xs):
    out = 1
    for x in xs:
        out = out * x // math.gcd(out, x)
    return out


def analyse_map(nh, F):
    """Iterates F^t for t <= n + L + 1, the cycle set and L."""
    n = NV * nh
    # cycle states: z with F^m(z) = z for some 1 <= m <= n
    on_cycle = [False] * n
    cyc_lens = []
    for z in range(n):
        y = F[z]
        for m in range(1, n + 1):
            if y == z:
                on_cycle[z] = True
                cyc_lens.append(m)
                break
            y = F[y]
    L = lcm_list(cyc_lens) if cyc_lens else 1
    T = n + L
    its = [tuple(range(n))]
    for _ in range(T + 1):
        prev = its[-1]
        its.append(tuple(F[prev[z]] for z in range(n)))
    return on_cycle, T, its


def member(nh, F, S, on_cycle, T, its):
    n = NV * nh
    s = len(S)
    vis = lambda z: z // nh
    st = lambda x, h: x * nh + h
    res = {}
    res["G"] = len(set(F)) == n
    res["W2s"] = all(on_cycle[st(x, h)] for x in range(NV) for h in S)
    fi = True
    for t in range(1, T + 1):
        Ft = its[t]
        for h in S:
            if len({Ft[st(x, h)] for x in range(NV)}) < NV:
                fi = False
                break
        if not fi:
            break
    res["FIinf"] = fi
    w4 = False
    e1 = True
    for t in range(1, T + 1):
        Ft = its[t]
        gam = [[0] * NV for _ in range(NV)]
        for a in range(NV):
            for h in S:
                gam[a][vis(Ft[st(a, h)])] += 1
        if all(gam[a][j] == (s if a == j else 0) for a in range(NV) for j in range(NV)):
            w4 = True
        if any(sum(gam[a][j] for a in range(NV)) != s for j in range(NV)):
            e1 = False
    res["W4"] = w4
    res["E1"] = e1
    unif = True
    ds_all = True
    ds0 = None
    vms = []
    for k in range(T + 1):
        Fk, Fk1 = its[k], its[k + 1]
        vm = [0] * NV
        J = [[0] * NV for _ in range(NV)]
        for x in range(NV):
            for h in S:
                z = st(x, h)
                vm[vis(Fk[z])] += 1
                J[vis(Fk[z])][vis(Fk1[z])] += 1
        vms.append(vm)
        if any(c != s for c in vm):
            unif = False
        ds = all(c > 0 for c in vm) and all(
            sum(Fr(J[v][v2], vm[v]) for v in range(NV)) == 1 for v2 in range(NV))
        if k == 0:
            ds0 = ds
        if not ds:
            ds_all = False
    # the marginal at T + 1 is covered by periodicity (T + 1 - L >= n)
    res["unif"] = unif
    res["DSall"] = ds_all
    res["DS0"] = ds0
    res["vms"] = vms
    return res


# REV-OBS replay ---------------------------------------------------------------------------------

def record(nh, F, tau, word, x, h):
    z = (x, h)
    out = [x]
    for a in word:
        y = F[tau[a][z[0]] * nh + z[1]]
        z = (y // nh, y % nh)
        out.append(z[0])
    return tuple(out)


PERM = ((0, 1), (1, 0))  # letter 0 identity, letter 1 flip


def statcond(nh, F, K):
    words = [()]
    for m in range(1, K):
        words += list(itertools.product(range(2), repeat=m))
    for a in range(2):  # both letters bijective
        for w in words:
            if len(w) + 1 > K:
                continue
            lhs = {}
            for x in range(NV):
                for h in range(nh):
                    r = record(nh, F, PERM, (a,) + w, x, h)
                    if r[0] != x:
                        continue
                    key = r[1:]
                    lhs[key] = lhs.get(key, 0) + 1
            rhs = {}
            for y in range(NV):
                for h in range(nh):
                    r = record(nh, F, PERM, w, y, h)
                    rhs[r] = rhs.get(r, 0) + 1
            keys = set(lhs) | set(rhs)
            for key in keys:
                if lhs.get(key, 0) != rhs.get(key, 0):
                    return False
    return True


def red(nh, F, its):
    n = NV * nh
    for g in range(nh):
        for g2 in range(g + 1, nh):
            if not any((its[t][x * nh + g] // nh) != (its[t][x * nh + g2] // nh)
                       for x in range(NV) for t in range(n + 1)):
                return False
    return True


def main():
    counts = {}
    ctl = {k: True for k in ["E-C1", "E-C2", "E-C3", "E-C4", "E-C5", "E-C6", "E-C7"]}
    tally = {}
    first_cm = {}
    total = 0

    def bump(key):
        counts[key] = counts.get(key, 0) + 1

    for nh in (1, 2, 3):
        n = NV * nh
        nm = 0
        supports = [tuple(c) for r in range(1, nh + 1) for c in itertools.combinations(range(nh), r)]
        for F in itertools.product(range(n), repeat=n):
            on_cycle, T, its = analyse_map(nh, F)
            for S in supports:
                total += 1
                nm += 1
                r = member(nh, F, S, on_cycle, T, its)
                full = len(S) == nh
                if r["DSall"] != r["unif"]:
                    ctl["E-C1"] = False
                if r["E1"] != r["unif"]:
                    ctl["E-C4"] = False
                if full and r["G"] and not r["unif"]:
                    ctl["E-C3"] = False
                if full and r["W2s"] != r["G"]:
                    ctl["E-C6"] = False
                if r["DS0"] and not r["DSall"]:
                    bump(("DS(P_0) without DS(P_k) for every k", "full" if full else "partial"))
                key = ("full" if full else "partial", "G", r["G"], "W2s", r["W2s"],
                       "FIinf&W4", r["FIinf"] and r["W4"], "unif", r["unif"])
                bump(key)
                for cond in ("W2s", "FIinf&W4"):
                    holds = r["W2s"] if cond == "W2s" else (r["FIinf"] and r["W4"])
                    if holds and not r["unif"]:
                        ck = (cond, "full" if full else "partial")
                        if ck not in first_cm:
                            first_cm[ck] = (nh, F, S, r["vms"][:4])
                if full:
                    if statcond(nh, F, 3):
                        tk = ("Red", red(nh, F, its), "G", r["G"])
                        tally[tk] = tally.get(tk, 0) + 1
        print(f"|H|={nh} members={nm}")
    print(f"members={total}")

    # E-C2: K3 countermodel
    nh = 2
    F = tuple((h * nh + 0) for v in range(NV) for h in range(nh))  # (v, h) -> (h, 0)
    oc, T, its = analyse_map(nh, F)
    r = member(nh, F, (0, 1), oc, T, its)
    print(f"K3 countermodel (v,h)->(h,0): DS(P_0)={r['DS0']} vm_0..2={r['vms'][:3]} unif={r['unif']}")
    if not (r["DS0"] and r["vms"][2] == [4, 0] and not r["unif"]):
        ctl["E-C2"] = False

    # E-C7: hidden merge and six-state map
    hm = tuple((v * 2 + 0) for v in range(NV) for h in range(2))
    oc, T, its = analyse_map(2, hm)
    rh = member(2, hm, (0, 1), oc, T, its)
    six = {}
    for v in range(NV):
        for h in range(3):
            if v == 0:
                y = (1, 0) if h == 2 else (0, 0)
            else:
                y = (0, 2) if h == 0 else (1, 1)
            six[v * 3 + h] = y[0] * 3 + y[1]
    six = tuple(six[z] for z in range(6))
    oc, T, its = analyse_map(3, six)
    rs = member(3, six, (0, 1, 2), oc, T, its)
    print(f"hidden merge: unif={rh['unif']} G={rh['G']}; six-state: unif={rs['unif']} G={rs['G']}")
    if not (rh["unif"] and not rh["G"] and rs["unif"] and not rs["G"]):
        ctl["E-C7"] = False

    for k in sorted(counts, key=str):
        print("count", k, counts[k])
    for k in sorted(tally, key=str):
        print("replay REV-OBS (perm, S=H, StatCond K<=3)", k, tally[k])
    want = {("Red", True, "G", True): 642, ("Red", False, "G", False): 1482,
            ("Red", False, "G", True): 104}
    if any(tally.get(k, 0) != v for k, v in want.items()) or tally.get(("Red", True, "G", False), 0):
        ctl["E-C5"] = False
    for ck in sorted(first_cm):
        nh, F, S, vms = first_cm[ck]
        print(f"first member with {ck[0]} and a non-uniform marginal ({ck[1]} support): |H|={nh} "
              f"F={F} S={S} vm_0..3={vms}")
    for k in sorted(ctl):
        print(f"{k}={'pass' if ctl[k] else 'FAIL'}")
    ok = all(ctl.values())
    print("VERDICT: every control holds; controls green" if ok else "VERDICT: a control failed")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
