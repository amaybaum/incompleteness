# ENERGY-INV (#873): stage S4 checkpoint, part 2 (E1 at the plan bounds; E2)

## 0. Header

- **Frozen plan.** `ea0c350bf7c1adeaf9216efc8524f55fed72d226`.
- **Earlier checkpoints.**
  - S2 at `c1c494be`;
  - S3 (controls) at `698b889b`;
  - S4 part 1 (D1–D5) at `3ef0316edcf3741d90ff85995f8763cccdac8346`.
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`.
- **Stage.** S4 part 2: E1 at the PLAN §4.2 bounds, and E2 for the T2 densities that E1 or D1 found. No label and no headline (S5).
- **Status.** Writer's exact computations, run locally under OQ-4. Nothing here is established on `main`, and no premise is adopted (§A.50 item 6). E3 stays closed under decision N.
- **Script.** `e1_bounds.py`, standard library only, run as `python3 -I e1_bounds.py`.
  - Integer, `Fraction` and mod-P arithmetic only, with P = 2^61 − 1. No floating point is used.
  - It reuses S3's E1 engine (§2 there), with the one change stated in §2 below.
  - Exit status 0 means every result agrees with the D1 or D3 prediction.

## 1. Results

| Case (d, q, α, window) | Prediction (part 1) | E1 result | States used (L) |
|---|---|---|---|
| 1, 2, 1, w = 1 / 2 / 3 | D1: 0 / 2 / 4 | Count certified: 0 / 2 / 4 | 6 / 22 / 86 (L = w + 3, exhaustive order) |
| 1, 3, 1, w = 1 / 2 / 3 | D1: 0 / 4 / 12 | Count certified: 0 / 4 / 12 | 16 / 126 / 903 (exhaustive order) |
| 1, 3, 2, w = 1 / 2 / 3 | D1: 0 / 2 / 6 | Count certified: 0 / 2 / 6 | 11 / 135 / 958 (exhaustive order) |
| 1, 5, 1, w = 1 / 2 | D1: 0 / 8 | Count certified: 0 / 8 | 41 (exhaustive order) / 592 (sampled, L = 5) |
| 1, 5, 4, w = 1 / 2 | D1: 0 / 4 | Count certified: 0 / 4 | 33 (exhaustive order) / 596 (sampled, L = 5) |
| 2, 2, 1, W = 1×1 / 2×1 / 2×2 | D3: 0 | NONE-AT-RANGE (certified) for each | 3 / 12 / 228 (sampled, L = 5) |
| 2, 3, 1 and 2, W = 1×1 / 2×1 | D3: 0 | NONE-AT-RANGE (certified) for each | 8 / 72 (sampled, L = 5) |
| 3, 2, 1, W = 1×1×1 / 2×1×1 / 2×2×1 | D3: 0 | NONE-AT-RANGE (certified) for each | 3 / 12 / 228 (sampled, L = 5) |
| 3, 3, 1 and 2, W = 1×1×1 | D3: 0 | NONE-AT-RANGE (certified) | 8 (sampled, L = 5) |
| 3, 5, 1, 2 and 4, W = 1×1×1 | D3: 0 | NONE-AT-RANGE (certified) | 24 (sampled, L = 5) |

- **α values.** At every q, α runs over {1, 1/d where it exists, q − 1}. In d = 1 this is {1, q − 1}. At (d, q) = (2, 3), 1/2 = q − 1 = 2. At (3, 3), 1/3 does not exist. At (3, 5), 1/3 = 2.
- **Counts.** Every count agrees with its prediction: 28 E1 cases, with known_violations = 0 in each.
- **d = 1 is controls only (OQ-2).** There, E1 certifies the exact dimension of T2 modulo trivial at each window, and it equals Corollary D1's count of mover orbits.
- **d = 2 and d = 3.** E1 certifies NONE-AT-RANGE-r at every window in the bounds. This is the computational cross-check of D3. Under PLAN §4.2 it is not promoted beyond its windows; D3 carries the statement for every range.

**E2 (T2 densities were found only at d = 1).**
- *Explicit mover currents.* For every α-invariant indicator G of an a-window or b-window of length w − 1:
  - ρ_z = G(a_z, …) has the current J_z = −G(a_{z+1}, …);
  - ρ_z = G(b_z, …) has the current J_z = G(b_z, …).
  - Their range is r + 1.
  - The continuity equation holds exactly at 18 600 site checks over the 8 d = 1 cases with T2 densities, on random states (seeds 20266130 + i).
  - Non-uniqueness: an additive constant, and in general any divergence-free addition.
- *Exact solve* (d = 1, q = 2, α = 1, w = 2):
  - For the N_L density [a_z ≠ 0] and the N_R density [b_z ≠ 0], the linear system for J on 3 sites (64 unknowns) was solved over ℚ.
  - It was built from all states at L = 4–7 (253 unique equations, 63 independent), and the solution verifies on every equation.
  - The null space of the chosen system has dimension 1, the additive constant.
- **No E2 run at d ≥ 2.** No T2 density was found there.

**Summary line of the run:** "30 agree, 0 differ; d = 1 cases with T2 densities: 8".

## 2. One implementation choice, stated for review

**What changed.** E1 stops adding equations once the rank of the equations mod P reaches n − rank_Q(K). Remaining L values are then marked `skipped(saturated)`, and in exhaustive mode the enumeration of the current L stops early.

**Why the certificate is unaffected.**
- Every vector of K lies in the null space of every equation, whether processed or not. The trivial generators telescope to zero (Lemma C), and the d = 1 mover densities are conserved (part 1 §3; S3 C-POS-1).
- So rank_Q of all equations is at most n − rank_Q(K). Once the mod-P rank of the processed equations reaches that bound, further equations cannot change the outcome or the certified count.
- Every processed equation was also checked exactly against every vector of K (`known_violations` = 0 throughout).

**What it means for the table.**
- "Exhaustive order" means that states were enumerated exhaustively, in a fixed order, up to saturation; the number used is stated.
- Sampled tori used max(4n, 200) states, at least the plan's 4n.

**Plan wording.** PLAN §4.2 lists exhaustive enumeration where q^{2N} ≤ 4·10⁶ and does not mention stopping at saturation. If the reviewer reads the plan as requiring the full enumeration, the run without early stopping is a mechanical rerun with the same outcome, at greater cost. That reading is put to the S6 reviewer.

## 3. A cosmetic slip in part 1

The docstring of `s4p1_checks.py` (pinned at sha256 `3b076302…`, committed at `3ef0316e`) cites "CHECKPOINT-S4-PART1 §6" for the current of E. The current is in §7. The file is left unchanged, as the coordinator instructed; this note records the correction.

## 4. Artifacts

| File | SHA-256 |
|---|---|
| `e1_bounds.py` | `df7dc156225eecac5dc3f87e4d56b1949236dc86a20d2923386b9dfae5d5eff0` |
| Its standard output | `522a11fbc6b9a367fbbcd001c944c3c8eb3fc8416550a03a9e5c68c9c2bc750c` |

- **Runs.** Two runs in separate empty directories gave byte-identical output, each in about 24 seconds, locally and without CI.
- **Seeds.** Base seed 20261130. E1 case i uses 20264130 + 100·i, plus L for sampled tori. E2's explicit checks use 20266130 + i, a value that coincides with one E1 seed base; the generators are separate, so this is harmless. P = 2^61 − 1. Exhaustive bound: 4·10⁶ states.

## 5. Off-`main` trace (§A.42 item 8), S4 part 2

| Reference | Used for | Classification |
|---|---|---|
| This checkpoint and `e1_bounds.py`, with the plan and the S2, S3 and S4 part 1 records on `research/energy-inv-873-20261130` | E1 and E2 | The unit's own records; they land with the unit |

No other off-`main` content is used.

## 6. Next

S5: labels and headline per PLAN §7, applied to the S4 derivations (part 1) and these computations, followed by the §A.31 pressure test and productivity test.
