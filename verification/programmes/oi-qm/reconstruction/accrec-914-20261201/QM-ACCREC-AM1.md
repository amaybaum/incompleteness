# QM-ACCREC amendment AM1: Part B data (draft for targeted independent check)

**Standing.** Draft amendment to the plan `QM-ACCREC-PLAN.md`, frozen at `6149ddd155260ecd5bd43c91a400319854969c14`. The amendment is authorized for drafting by the owner (#914 c.7309633700, as relayed to the writer; the landing record should quote it with its author and time, §A.42 item 7). The authorization:
- limits the VOID to Part B, provided Part A is independent of the failed calibration;
- preserves execution commit `37f20899c9c4b5fa9341e3032439c5dfd2cb07a7` and its outcome unchanged;
- authorizes drafting a minimal amendment to the incompatible Part B data, preserving the question, the controls and the verdict criteria;
- places a targeted independent check before any replay.

**Not done.** Nothing has been run on the amended data, K1 included. The amended script was verified by reading only. No commit, push or GitHub write was made. The record at `37f20899` (K1 FAIL, Part B VOID) stands as the execution of the plan as frozen. AM1 does not edit it.

## 1. Part A independence

| Statement | What its proof uses | What it uses from Part B (data table D, K1, the runs) |
| --- | --- | --- |
| S-AFF | An affine map φ = Mz + β on a product of abelian groups. The decomposition z_i = b + r + p_i, with the probe support disjoint from the block. The W-slice as a homomorphic image of the state | **None.** The proof is general in b, r, p and W. Disjointness of probe and block is a property of every admissible data table, the original and AM1 alike. The scope sentence on E1* names Part B's placements only to say that S-AFF covers them, and no evaluation is run for E1* (plan §4) |
| S-COPY | R_q's copy form, its inverse, continuity of R, Haar invariance of x ↦ R(y) − x; O-P2G D1–D2 | **None.** It concerns priors equivalent to product Haar. Part B's pin is cited only to state that S-COPY does *not* bear on it |
| S-THR | RZ, UNIV-1 Lemma 2.1 (one direction), G(s) = 0 iff \|s\| ≤ 1, and counting with ternary values | **None in the proof.** The result record's closing remark, that the readiness failures "are instances of this mechanism", is commentary on the b = 0 runs. It is not a step of the proof, and it was stated for UNIV-1's background only. It is not a step of the K1 run either: the b = 0 runs carry no signal |

Each proof is unchanged under any choice of wire background or signal, so none depends on the failed calibration. The independence condition of c.7309633700 is met: Part A's verdicts (S-AFF, S-COPY and S-THR VERIFIED, S-COPY with O-P2G's model-review-only status) are not voided by K1.

## 2. The amendment

### 2.1 Changed data (and nothing else)

Source: UNIV-2 on `main`, at the plan's base `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. That commit is an ancestor of `main`, and the blobs are identical at `6149ddd1` and at the current `main`:
- `verification/programmes/oi-qm/reconstruction/univ-2-20261120/checks/univ2_checks.py`, blob `bb582df03c69119398f1f346f3c840fec86274d3`;
- `verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md`, blob `966474fa9f49190b6acf560b1f6a0b4845de6db5`.

**D-1. Wire background (replaces the plan §4 "Phase convention").**
- Frozen text: "At t₀ the wire's two slices are exactly UNIV-1's written W2 background: the previous slice nonzero on odd sites, the current slice on even sites."
- AM1 text: at t₀ the wire's two slices are exactly UNIV-2's written W2 background on line A. Quoted verbatim from `univ2_checks.py`:
  - `P = [-1, -1, 1, 1]          # W2 background pattern along a line (U1 E2), period 4`
  - `            self.put(s, p, P[(p[0] + 1) % 4])` (in `Junction.background`, for every p in A)
  - `        """Write component value v at site p (current slice on even sites, previous on odd)."""` (`Junction.put`)
- Explicitly: the current slice on even x is −1 at x ≡ 0 and +1 at x ≡ 2 (mod 4), as in UNIV-1. The previous slice on odd x is **+1 at x ≡ 1 and −1 at x ≡ 3**, the opposite sign of UNIV-1's. The slice parity is unchanged: previous on odd sites, current on even. In the notation of the result record §4, the background changes from (P, C) to (−P, C), the mirror chirality.

**D-2. Signal (replaces the plan §4 "Signal" first two bullets; the probe bullet is unchanged).**
- Frozen text: "The signal window sits so that its nearest site to the block is at e₁ = −8 at t₀, matching UNIV-2's input distance 8." and "It is oriented to travel toward +e₁. If UNIV-1's window travels toward −e₁, its mirror image is used".
- AM1 text: the signal is UNIV-2's first input, quoted verbatim:
  - `SIG1 = (-11, -10)                       # first signal: window [-15, -8], 8 sites from the junction`
  - `        """Flip the background pair at x-positions xs on A (the W2 defect; K0 checks its motion)."""`
  - `            self.put(s, (x, 0, 0), -self.get(s, (x, 0, 0)))`
  - and from `RESULT.md` §1: "The input is the W2 defect: an adjacent `(+1,+1)` pair of A's background is flipped, 8 sites from the junction."
- Explicitly, in the D-1 background: the previous-slice value +1 at x = −11 and the current-slice value +1 at x = −10 are negated. The window is [−15, −8], so its nearest site to the block is at e₁ = −8 at t₀. UNIV-2 K0 ([EC]) reports that it moves toward +e₁ at speed 1/3 and is a ≤ 3-site defect leaving the line in phase N(t). No mirror image is used.

**D-3. Disclosure update (plan §4 "Expected readiness (disclosed)").** This is a disclosure, not a datum. The frozen expectation was derived for UNIV-1's background and is replaced by §3 below.

**D-4. "Copied verbatim" sentence (plan §4, Wire).** This becomes "Background and signal are those quoted in AM1 D-1 and D-2 from UNIV-2 at `29e3f44b`". It closes the defect noted in the result record (no copy in the frozen text).

### 2.2 What stays unchanged, and why

- **Question, goal link, definitions D1–D4 and hypotheses.** These are unchanged.
  - Nothing in §1–§3 of the plan refers to the background's chirality.
  - H-R, H-LIN and H-EQ are untouched. H-BG (c = 2^15) is untouched.
  - H-RDY's statement ("a pre-laid W2 wire with the two-site block … a designed junction pattern") is unchanged. A W2 wire of UNIV-2's chirality is a W2 wire in UNIV-1's sense: UNIV-2's `P` is commented "(U1 E2)", and K0 is calibrated against U1 E2.
  - The pin cost per site-slice is unchanged.
- **Placements.** The block is unchanged: its sites, state 0 and its orbit. So are δ ∈ {1, 2}, k ∈ {0, …, 3} and W.
- **Offset, cap, horizon and window.** These are unchanged. The window [−15, −8] has the same extent as the frozen mirror window, so UNIV-2 K0's trailing-edge arithmetic behind the cap (t_c ≤ t₀ + 72; horizon t₀ + 97) is unchanged.
- **Controls.**
  - K1's object and known answer are unchanged, and the known answer is UNIV-2 K0 itself: "a defect on ≤ 3 sites, moving 2 sites per 6 ticks, with ℓ in phase N(t) behind it". AM1 adopts exactly the configuration that K0 checked. It is not a new signal fitted to K1.
  - K2 does not involve the wire.
  - C-PASS, C-TRANS and C-NULL are toys and are unchanged.
  - P1–P4 are unchanged.
- **Budgets, decision rule, labels, verdict texts, pressure test and productivity test.** These are unchanged. The RECORD text's "a W2 signal arriving from distance 8" remains true.
- **Preservation of the earlier execution.** K1's FAIL at `37f20899` is kept as the outcome for the frozen data. AM1 is a new data table, and its replay would be a new execution.

### 2.3 Readiness facts to be re-derived for the new background

- The readiness precondition at all 8 placements. The wire's phase at the junction sites (x = −1, 0, 1, 2) changes with D-1, so the frozen readiness table (`37f20899`) does not carry over as data.
- The plan's disclosed expectation (D-3).
- Its consequence for the yield: which δ has two READY phases, and so whether ROBUST is available.
- K1 through the horizon t₀ + 97. UNIV-2 K0 checked 60 ticks; extending it to all times rests on the ring-glider result K0b ((p, s) = (6, 2)) and on the translation argument of UNIV-1 E2b. The replay decides it.

## 3. Placements and readiness

The placements stay fixed: δ ∈ {1, 2} × k ∈ {0, 1, 2, 3}, all reported, none added.

**What is known (paper derivation; made knowing the original readiness table; to be confirmed by the targeted check and decided by the replay).**
- Let σ be the reflection x ↦ 1 − x (fixing y and z). It is a lattice isometry, so it is a symmetry of Q and RZ, and it maps the block's site set {(0,δ,0), (1,δ,0)} onto itself, swapping the two sites.
- Write N for UNIV-2's background (−P, C) and O for UNIV-1's (P, C).
  1. σN places the value N(1 − x) at x. This puts the previous slice on even sites, equal to −C, and the current slice on odd sites, equal to P. One tick of O (each line site (a,b) → (b,−a)) gives previous slice C on even sites and current slice −P on odd sites. Hence σN = −O(t₀+1) = O(t₀+3), because two ticks negate the background.
  2. The block's site-1 orbit is the negative of site 0's (state 0: (−1,0) and (1,0)). So swapping the sites maps block state k to block state k + 2.
  3. The b = 0 reference is a period-4 orbit. Readiness holds iff that orbit solves the rule, which is decided in 4 ticks (plan §4) and is independent of the time origin. It is preserved by any symmetry of the rule that maps the reference orbit to a reference orbit.
  4. The σ-image of placement (N, δ, k) is the configuration of placement (O, δ, k′) at tick 3, with k′ + 3 ≡ k + 2, that is k′ = k − 1 (mod 4).
- Therefore readiness_N(δ, k) = readiness_O(δ, k − 1). Taking the exact table of `37f20899` (O: READY exactly at δ = 2, k ∈ {0, 1}), the prediction under AM1 is **READY exactly at δ = 2, k ∈ {1, 2}**, and NOT-READY at the other six placements.
- On this prediction, Part B would score two placements, both at δ = 2, so ROBUST would remain available and would need both.

**Disclosure.** This prediction was derived after the original readiness was known, and the placements are not changed in response to it. It is a hand derivation. It is not a computation on the amended data, and it must be checked independently. The readiness that counts is the replay's.

**What is not known.** Nothing is known about any write outcome, about K1's behaviour beyond UNIV-2's 60 ticks, or about DESTRUCTIVE flags or the ℓ residue. No b = 1 with-block run under AM1 has been made, and none will be before the check.

## 4. The script

The amended script `accrec_partb_am1.py` is a separate file. It was derived from the execution script at `37f20899` (blob identical), and it was verified by reading only: **it has not been run.**

The complete diff against `accrec_partb.py`:
- **Constants.** `D_UNIV1` (UNIV-1's window) is replaced by `P_UNIV2 = [-1, -1, 1, 1]` and `SIGNAL_FLIPS = (-11, -10)`.
- **`wire_value(x)`.** It returns `v = P_UNIV2[(x + 1) % 4]` in the previous slice for odd x and in the current slice for even x. This is UNIV-2's `put(p, P[(p[0] + 1) % 4])` on the line, where `parity(p) = x mod 2`. Python's `%` returns non-negative residues for negative x, as UNIV-2's integer index does.
- **`signal_window()`.** It replaces `mirrored_window()`. On [−15, −8] it returns the background value, negated at x ∈ {−11, −10} in the slice that carries it, which is UNIV-2's `with_signal(SIG1)`. Its two call sites (`initial`, and the `parameters` record) are renamed.
- **Labels.** The output schema label is `qm-accrec-partb-am1/1`, a parameter `"amendment": "AM1"` is added, and the docstring states what changed.
- **Unchanged.** Everything else is unchanged: the rule, the evaluator, the reference N(t), which reads `wire_value`, K1's test, K2, the toys, the scorer, readiness, the stop rule and the decision rule.

**Read-through checks.**
- At x = −11 (odd), `P_UNIV2[(−10) % 4] = P_UNIV2[2] = +1` is in the previous slice. At x = −10 (even), `P_UNIV2[(−9) % 4] = P_UNIV2[3] = +1` is in the current slice. Both are negated: this is the "(+1,+1) pair".
- At x = 0 the current slice is `P_UNIV2[1] = −1`, and at x = 1 the previous slice is `P_UNIV2[2] = +1`. This matches D-1.
- Because the reference reads the same `wire_value`, the evaluator check "free b = 0 equals N(t)" tests the amended background.

Script SHA-256: `abf1b00035ffa7f6b68401d36d32ab4807b000c55802b4e1c516aaaead1609bf`. Proposed regeneration command after the check: `python3 -I accrec_partb_am1.py accrec_partb_am1_output.json`. The expected output hash is to be fixed by the replay.

**No feasibility run.** An earlier instruction allowed K1 alone as a feasibility check. That was withdrawn before any run, because K1 on the amended data is part of the Part B replay. K1's expected behaviour is therefore known only from UNIV-2 K0 ([EC], 60 ticks, for this exact configuration), not from this unit.

## 5. Items for the targeted independent check

1. Do D-1 and D-2 reproduce UNIV-2's configuration on ℓ exactly (values, slices and window)?
2. Is §2.2's list of unchanged items complete? In particular, are the cap and horizon arithmetic and K1's known answer still valid for this signal?
3. Is the derivation readiness_N(δ, k) = readiness_O(δ, k − 1) correct, steps 1–4 of §3?
4. Is §1's independence table correct?
5. Is the script diff limited to the data, and is it correct by reading?
