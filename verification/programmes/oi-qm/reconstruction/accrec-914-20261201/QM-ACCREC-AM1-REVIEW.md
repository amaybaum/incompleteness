# Targeted independent check: QM-ACCREC amendment AM1 (Part B data)

**Standing.**
- Independent non-author check, as required by owner decision #914 c.7309633700 (`amaybaum`, 2026-12-01T11:25:54Z): "Obtain targeted independent confirmation of the amendment before replaying Part B."
- Objects, on branch `research/accrec-914-20261201` at `dcd980c214b028e628e48f255044aceae076e435`:
  - `QM-ACCREC-AM1.md`;
  - `accrec_partb_am1.py` (SHA-256 `abf1b000…09bf`, confirmed);
  - against the plan frozen at `6149ddd1` and the execution at `37f20899`.
- Sources on `main` (base `29e3f44b`, an ancestor of `origin/main`): `univ-2-20261120/checks/univ2_checks.py` (blob `bb582df0…`) and `univ-2-20261120/RESULT.md` (blob `966474fa…`). Both blobs are identical at `29e3f44b`, `6149ddd1` and `origin/main`.
- Read-only. No GitHub write. Neither script was run, and nothing was evaluated on the amended data. The only working is hand checks of stated claims on RZ, shown below.

**Verdict: ACCEPT WITH NITS.**
- Part A is independent of Part B's data.
- The amendment changes only the background and the signal. Both are quoted verbatim from UNIV-2 on `main`, and they reproduce UNIV-2's K0 configuration exactly.
- The script diff is limited to those data, plus labels.
- The readiness prediction is correct. I checked it twice: through the mirror argument, and by direct hand evaluation of all eight placements.
- No choice in AM1 is driven by readiness.

The nits are text corrections, and none blocks the replay.

## 1. Part A independence (check item 1; AM1 §1, checklist 4)

Correct. I re-read the three proofs at `37f20899` (`QM-ACCREC-RESULT.md` §1):
- **S-AFF** is general in b, r, p and W. It uses only that the probe support is disjoint from the block. Under AM1 the probe sits at x = −11, −10 on ℓ and the block is off-line, so that still holds.
- **S-COPY** concerns priors equivalent to product Haar. Part B's pin enters only in a scope sentence.
- **S-THR**'s proof is general. Its closing remark, that the readiness failures "are instances of this mechanism", is commentary on the b = 0 runs and is not a proof step.

None of the three uses K1, the wire data or any run. The condition in c.7309633700 is therefore met.

## 2. Minimality (check item 2; checklist 1–2)

**D-1 and D-2 reproduce UNIV-2's K0 configuration exactly.**
- Every quotation was checked against `univ2_checks.py`:
  - `P = [-1, -1, 1, 1]` (line 32);
  - `Junction.background`: `self.put(s, p, P[(p[0] + 1) % 4])`;
  - `put` (current slice on even sites, previous on odd), with `parity(p) = (x+y+z) % 2`, which is x mod 2 on ℓ;
  - `SIG1 = (-11, -10)`;
  - `with_signal`, which negates `get` at those sites.
- The RESULT.md §1 quotation also matches.
- The values agree. At x = −11 (odd), `P[2] = +1` sits in the previous slice. At x = −10 (even), `P[3] = +1` sits in the current slice. So the pair (+1, +1) is flipped. At x = 0 the current slice is −1, and at x = 1 the previous slice is +1. This is (−P, C) in the record's notation, as AM1 states.

**Unchanged items.**
- The frozen plan is not edited: the commit adds only the two AM1 files.
- The question, the definitions D1–D4, the hypotheses, the block, the placements, W, the toys, P1–P4, the budgets, the labels, the decision rule and the verdict texts are untouched.
- K1's known answer, "UNIV-2 K0 / UNIV-1 E2: a defect on ≤ 3 sites, moving 2 per 6 ticks, ℓ at N(t) behind", is unchanged. With AM1 it is literally K0's own configuration, checked as [EC] for 60 ticks. Beyond 60 ticks AM1 discloses that the claim rests on K0b (the ring glider (6, 2)) and that the replay decides it.

**The cap remains valid, but for a different reason than the one AM1 gives (nit AN2).**

## 3. Script diff (check item 3; checklist 5)

I read the full diff of `accrec_partb.py` at `37f20899` (same blob at `dcd980c2`) against `accrec_partb_am1.py`. It changes exactly these:
- the docstring and usage text;
- the constants `D_UNIV1` → `P_UNIV2`, `SIGNAL_FLIPS`;
- `wire_value`, which now returns `v = P_UNIV2[(x+1) % 4]`, in the previous slice for odd x and in the current slice for even x;
- `mirrored_window` → `signal_window`, which gives the background on [−15, −8] with the slice values at −11 and −10 negated, at both call sites;
- the schema label and the `"amendment": "AM1"` parameter.

It leaves the rule, the evaluator, `reference` (which reads `wire_value`, so the evaluator check tests the new background), K1's test (≤ 3 sites, on ℓ, translated by +2 sites per 6 ticks), K2, the toys, the scorer, the readiness check and the decision code unchanged.

Python's `%` gives non-negative residues for negative x, matching UNIV-2's integer indexing. The script is correct by reading.

## 4. Readiness prediction and disclosure (check item 4; checklist 3)

**The mirror argument is sound.**
- *Step 1.* Take σ: x ↦ 1 − x. On ℓ, σN takes the previous slice at x ≡ 0 to +1 and at x ≡ 2 to −1, and the current slice at x ≡ 1 to −1 and at x ≡ 3 to +1. O after one tick (each site (a,b) → (b,−a)) has previous slice −1 and +1 at x ≡ 0 and 2, and current slice +1 and −1 at x ≡ 1 and 3. So σN = −O(t₀+1) = O(t₀+3).
- *Step 2.* The two block sites carry opposite orbits, so swapping them negates the block state, which is state k + 2.
- *Step 3.* Readiness is a property of the period-4 reference orbit: from any phase, a failing transition is reached within 4 ticks. σ preserves RZ, c, ℓ, the block site set and W.
- *Step 4.* Hence k′ + 3 ≡ k + 2, that is k′ = k − 1, and readiness_N(δ, k) = readiness_O(δ, k − 1). With the exact table at `37f20899` this gives READY exactly at δ = 2, k ∈ {1, 2}.

**A direct hand check under N agrees.** Wire current-slice sequences over four ticks: x0 = (−1,0,1,0), x1 = (0,−1,0,1), x(−1) = (0,1,0,−1), x2 = (1,0,−1,0).
- δ = 2:
  - k = 1: the intermediate site sums are 0 and (−1,−1,1,1). READY.
  - k = 2: the sums are (−1,−1,1,1) and 0. READY.
  - k = 0: site (1,1,0) sums to −2. NOT-READY.
  - k = 3: site (0,1,0) sums to −2. NOT-READY.
- δ = 1:
  - k = 0: site (−1,1,0) sums to +2. NOT-READY.
  - k = 1: block site 0 sums to −2. NOT-READY.
  - k = 2: block site 1 sums to −2. NOT-READY.
  - k = 3: site (2,1,0) sums to +2. NOT-READY.

So the prediction is exactly right on paper, and the replay decides it.

**On the disclosure and on choosing data knowing readiness.**
- AM1 discloses that the prediction was derived after the original readiness table was known, and the placements are not changed.
- The one choice AM1 makes is option (a) of the result record's §4: UNIV-2's chirality and signal. It is not readiness-driven. Under option (b), mirroring the geometry while keeping UNIV-1's background, readiness would be exactly the original table (δ = 2, k ∈ {0, 1}), because readiness does not involve the signal. So (a) and (b) give the same yield: two READY phases at δ = 2, with ROBUST available and needing both. They differ only in labels.
- Option (a) is also the only option whose K1 known answer is an [EC] fact on `main` for the exact configuration (UNIV-2 K0). Option (c) would need a search.
- The signal's position and phase are copied verbatim, not chosen.

Nothing in AM1 therefore amounts to choosing data for readiness. AM1 should state this argument (nit AN1).

## 5. Findings

All findings are nits.

- **AN1. Record why the choice is not readiness-driven.** Add one sentence to AM1 §3: under the alternative (b), readiness is the original table, so the choice of (a) does not change the READY count or the δ at which it occurs; (a) was chosen because K1's known answer is UNIV-2 K0 for exactly this configuration.
- **AN2. Cap reasoning and the "nearest site −8" wording.**
  - The defect at t₀ is the flipped pair {−11, −10}. Its nearest site to the block is at −10. "Window [−15, −8] … nearest site at −8" is UNIV-2's window convention, not the defect's position.
  - The cap remains valid for a different reason than "same extent". K0 gives a minimum defect position of −11 + ⌊t/3⌋. Contact therefore ends once that minimum passes x = 2 (δ = 2), at about t₀ + 42, or x = 3 (δ = 1), at about t₀ + 45. Both are well inside t_c ≤ t₀ + 72, and the frozen "about 48 ticks" still bounds them.
  - Replace "same extent" with this argument. State that "distance 8" in the RECORD text follows UNIV-2's window convention.
- **AN3. One stale frozen sentence is missing from D-1 to D-4.** Plan §8's invariant row "The wire is copied verbatim from UNIV-1 §3 … the offset (8), phase convention … are fixed" (frozen plan line 222) should be listed as replaced, together with D-4, so that no frozen sentence still asserts UNIV-1's wire.
- **AN4. Quote the authorization now.** c.7309633700 is on GitHub (`amaybaum`, 2026-12-01T11:25:54Z). AM1 can quote its #914 items now (§A.42 item 7), rather than defer the quotation to landing.
- **AN5. K1's horizon (disclosure is adequate).** K0 is [EC] for 60 ticks on a finite segment [−40, 40] under RZ. K1 runs to t₀ + 97 in Q on [−200, 200], and its test (exact +2-site translation per 6 ticks) is stricter than K0's (minimum position at multiples of 3 ticks). K0b supports the stricter form. If K1 fails after t₀ + 60, the result is VOID again by the frozen rule. AM1 says so in §2.3 and §4, and no change is needed. The owner should know that a second VOID remains possible.

## 6. AM1 §5 checklist

| # | Item | Answer |
|---|---|---|
| 1 | D-1 and D-2 reproduce UNIV-2's configuration on ℓ exactly | Yes (§2) |
| 2 | The list of unchanged items is complete; the cap, horizon and K1 known answer remain valid | Yes, with AN2 (the cap's reason) and AN3 (one stale frozen sentence) |
| 3 | readiness_N(δ,k) = readiness_O(δ,k−1), steps 1–4 | Correct; also confirmed by direct hand check (§4) |
| 4 | §1 independence table | Correct (§1) |
| 5 | Script diff limited to data, and correct by reading | Yes (§3) |
