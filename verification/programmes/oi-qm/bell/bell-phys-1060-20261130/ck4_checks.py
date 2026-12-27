#!/usr/bin/env python3
"""BELL-PHYS CK-4: small exact checks used by the milestone-3 cells (PLAN rev 1.2, §4.1).

Exact rationals only, standard library only (OQ-6).

Run:  python3 -I -B ck4_checks.py
Expected: one PASS line per predicate, then "ck4_checks: ALL PASS", exit 0.
"""
import itertools
import sys
from fractions import Fraction as F

RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append((name, bool(ok)))
    print(("PASS " if ok else "FAIL ") + name + ((" : " + detail) if detail else ""))


S01 = (0, 1)
SET = [(x, y) for x in S01 for y in S01]


def pr(x, y):
    return {(a, b): (F(1, 2) if (a ^ b) == (x & y) else F(0)) for a in S01 for b in S01}


def det(qa, rb):
    return lambda x, y: {(a, b): F(1 if (a == qa[x] and b == rb[y]) else 0) for a in S01 for b in S01}


def mix(ws_boxes):
    def box(x, y):
        out = {(a, b): F(0) for a in S01 for b in S01}
        for w, bx in ws_boxes:
            for k, v in bx(x, y).items():
                out[k] += w * v
        return out
    return box


def chsh(box):
    # S = sum_{x,y} (-1)^{xy} E_xy, i.e. the PR-aligned CHSH form
    s = F(0)
    for x, y in SET:
        E = sum(v if a == b else -v for (a, b), v in box(x, y).items())
        s += E if (x & y) == 0 else -E
    return s


# ---------------------------------------------------------------------------
# IC T1 hypothesis match: the depolarization of Pawlowski et al. (their ref. [7]) uses only
# shared randomness and local relabellings, so it lies in R_IC (CK-3). The eight maps
#   x -> x^al, y -> y^be, a -> a ^ be*x ^ al*be ^ ga, b -> b ^ al*y ^ ga
# preserve a^b = xy; averaging over them gives an isotropic box with E = S/4.
def twirl(box):
    def out(x, y):
        res = {(a, b): F(0) for a in S01 for b in S01}
        for al, be, ga in itertools.product(S01, repeat=3):
            src = box(x ^ al, y ^ be)
            for (a, b), v in src.items():
                a2 = a ^ (be & x) ^ (al & be) ^ ga
                b2 = b ^ (al & y) ^ ga
                res[(a2, b2)] += v / 8
        return res
    return out


samples = []
for qa in itertools.product(S01, repeat=2):
    for rb in itertools.product(S01, repeat=2):
        for w in (F(0), F(1, 3), F(3, 4), F(1)):
            samples.append(mix([(w, pr), (1 - w, det(qa, rb))]))
tw_ok = True
for bx in samples:
    S = chsh(bx)
    t = twirl(bx)
    E = S / 4
    for x, y in SET:
        want = {(a, b): ((1 + E) / 4 if (a ^ b) == (x & y) else (1 - E) / 4) for a in S01 for b in S01}
        if t(x, y) != want:
            tw_ok = False
    if chsh(t) != S:
        tw_ok = False
check("T1-IC depolarization by shared randomness and local relabellings maps each of 64 sample NS boxes to the isotropic box with E = S/4 and the same S",
      tw_ok)


# The identity above is affine in the box. The 16 deterministic tables are among the samples;
# if their probability vectors span the same affine space as all NS boxes (rank 9 = NS dimension 8 + 1,
# with the PR box in their span), the identity holds for every NS box in this scenario.
def vec(box):
    return [box(x, y)[(a, b)] for (x, y) in SET for a in S01 for b in S01]


def rank(rows):
    m = [list(r) for r in rows]
    r = 0
    for c in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c] / m[r][c]
                m[i] = [u - f * v for u, v in zip(m[i], m[r])]
        r += 1
    return r


dets = [vec(det(qa, rb)) for qa in itertools.product(S01, repeat=2) for rb in itertools.product(S01, repeat=2)]
r_det = rank(dets)
r_with_pr = rank(dets + [vec(pr)])
check("T1-IC-SPAN the 16 deterministic tables have rank 9 and the PR box lies in their span, so the depolarization identity extends from the samples to every NS box in Gamma2",
      r_det == 9 and r_with_pr == 9, f"rank {r_det}, with PR {r_with_pr}")


# ---------------------------------------------------------------------------
# REP-NTCC: the Brassard et al. threshold p > (3+sqrt6)/6 corresponds to E = 2p-1 > sqrt6/3,
# i.e. S = 4E > 4 sqrt6/3. Compare with the Tsirelson value E = 1/sqrt2: E_B^2 = 2/3 > 1/2.
E_B_sq = F(6, 9)
E_T_sq = F(1, 2)
check("NTCC the Brassard et al. threshold lies strictly above the Tsirelson value (E^2 = 2/3 > 1/2), leaving the isotropic interval 1/sqrt2 < E <= sqrt6/3 undecided by that source",
      E_B_sq > E_T_sq and E_B_sq < 1)


# ---------------------------------------------------------------------------
# OBS-LOC control: P = L. T2 fails (the Tsirelson box has S = 2 sqrt2 > 2, exactly: 8 > 4),
# TL fails (every L behaviour has S <= 2: the 16 vertices).
vert_max = max(abs(chsh(det(qa, rb))) for qa in itertools.product(S01, repeat=2) for rb in itertools.product(S01, repeat=2))
check("OBS-LOC P = L: max |S| over the 16 vertices is 2, so TL fails; the Tsirelson box (S^2 = 8 > 4) is outside L, so T2 fails",
      vert_max == 2 and F(8) > F(4))


failed = [n for n, ok in RESULTS if not ok]
if failed:
    print(f"ck4_checks: {len(failed)} FAILURE(S): {failed}")
    sys.exit(1)
print("ck4_checks: ALL PASS")
