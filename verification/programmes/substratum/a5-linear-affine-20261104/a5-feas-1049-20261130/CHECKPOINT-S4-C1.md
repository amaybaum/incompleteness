# A5-FEAS (#1049): stage S4, step C1 checkpoint (Q-C)

**Standing: execution of the frozen plan, stage S4, step C1 only. Model-written; not reviewed (the result review is S6).** The frozen plan requires that "C1 property statement committed before C2 runs" (§7). This checkpoint therefore stops after C1. It fixes everything C2 uses, and C2 has not been run. No label of Q-C is assigned here. Nothing is adopted.

- **Frozen plan.** `A5-FEAS-PLAN.md` at `47964c9d`, sha256 `7a25ee80…`.
- **Earlier stages.** S1 at `68810862`, S2 at `08d23bdf`, S3 at `d5d2df5f`.
- **Members.**
  - The frozen C1 list: the exact linear rule, one affine rule, one integer-coefficient polynomial rule (preserving control), R_q and X-NL.
  - S1 is added. Its own C1 list was frozen before S1 existed, but the frozen §5 names S1 "a Q-C test object" and C2 names S1's P-S1 test.
- **Owner's distinctions, kept throughout.** Information transfer, useful information access (the total-variation (TV) criterion, access evidence only) and persistent record formation (credited only through C4) are distinct. Scrambling counts as neither access nor record formation.

## 1. Controls (before labels)

**C1 (i), exact census over (ℤ/q)⁶ at q = 4 and q = 8** (`s4_c1.py`). Known answers:
- the linear (α = 3⁻¹, α = 1), affine and polynomial (e2) site maps preserve every level;
- R_q does not.

Both are reproduced. This matches S1's C-LP.

**C1 (ii), known answer.** The level-preserving controls show no dependence of the mod-2 readout on deeper digits at any t. Result: 0 non-constant classes at every t ≤ 6 for all four controls. A level-preserving rule's low digits evolve autonomously (audit §4.2), so this is the required exact zero.

**Every control reproduces its known answer.**

## 2. C1 results

**C1 (i): does the site map preserve each level?** Exact census at q = 4 (level m = 1) and q = 8 (m = 1, 2).

| Member | q = 4 | q = 8 |
|-|-|-|
| linear α = 3⁻¹ (3 mod 4, 3 mod 8) | preserved | preserved, both levels |
| linear α = 1 | preserved | preserved |
| affine α = 1, b = 1 | preserved | preserved |
| polynomial e2 | preserved | preserved |
| R_q | **not preserved** | **not preserved**, both levels |
| X-NL | **not preserved** | **not preserved**, both levels |
| S1 | **not preserved** | **not preserved**, both levels |

**C1 (ii): multi-step downward dependence (exhaustive over the ball family).**
- *Setting.* q = 4, d = 3, torus L = 15 (no wrap within t ≤ 6).
- *Initial states.* The previous slice and every site outside the radius-1 ball are at the member's background c. The seven ball values range over all 4⁷ = 16 384 assignments.
- *Readout.* Digit 0 of the origin's current value.
- *Entries.* The number of the 128 mod-2 classes of initial states whose readout is not constant, at t = 1, …, 6.

| Member (background) | t = 1 | 2 | 3 | 4 | 5 | 6 | Multi-step transfer (t ≥ 2) |
|-|-|-|-|-|-|-|-|
| linear α = 3⁻¹ (c = 0) | 0 | 0 | 0 | 0 | 0 | 0 | no |
| linear α = 1 (c = 0) | 0 | 0 | 0 | 0 | 0 | 0 | no |
| affine (c = 0) | 0 | 0 | 0 | 0 | 0 | 0 | no |
| polynomial e2 (c = 0) | 0 | 0 | 0 | 0 | 0 | 0 | no |
| R_q (c = q/2 = 2) | 128 | 0 | 126 | 0 | 128 | 0 | **yes** (t = 3, 5) |
| X-NL (c = 0) | 128 | 0 | 128 | 0 | 128 | 0 | **yes** (t = 3, 5) |
| S1 (c = 0) | 124 | 0 | 124 | 0 | 0 | 0 | **yes** (t = 3); none at t = 5 |

**Observations [EC].**
- Dependence appears only at odd t in this family, for every non-preserving member. Its source is not identified here.
- For S1, the dependence present at t = 1 and t = 3 is absent at t = 5 for every class of this family.
- These are statements about this family, lattice and horizon only.

**C1 verdict.** R_q, X-NL and S1 each show multi-step downward dependence. C2's gate ("C1 finds multi-step transfer for some member") is met, and C2's members are R_q, X-NL and S1.

This is *information transfer* only. Transfer is not access and not record formation: whether the transferred dependence is usable (the TV criterion) or recorded (C4) is C2's question. Scrambling counts as neither.

## 3. Fixed at this commit, before C2 runs

1. **Matched control.** The exact linear rule with α = 3⁻¹ mod 2ⁿ (the plan's default), at the same background as the member: c = 2 for R_q, c = 0 for X-NL and S1. Same lattice, family, readout and horizon.
2. **Common property Π** (for COMMON-PROPERTY-SUPPORTED). "The member's site map does not preserve the digit levels of the readout (C1 (i)), and its mod-2 readout depends on initial digits at level ≥ 1 at some t ≥ 2 (C1 (ii))." R_q, X-NL and S1 have Π. The matched control does not.
3. **Setting for every C2 test.**
   - d = 3, q = 4, torus L = 15, horizon T = 6, the ball family above.
   - The hidden prior is uniform and independent over the 4⁷ ball assignments; everything else is at the background.
   - All laws are computed exactly over the family. There is no sampling, and the error is 0.
4. **Deep variable D for the TV criterion.**
   - D is digit 1 of the initial current value at site +ê₁, the first neighbour in the stencil's fixed order.
   - The site is fixed by that rule, not by any result: C1 (ii) does not identify which site's digit carries the dependence, and no TV has been computed.
   - The readout history is digit 0 of the origin at t = 1, …, T.
   - **Access evidence** holds when the TV between the history laws given D = 0 and D = 1 exceeds 0.1 at some t ≤ T, and exceeds the matched control's TV by more than 0 (exact).
5. **Phenomenon tests, for each C2 member and the matched control.**

| Phenomenon | Present when (fixed now) |
|-|-|
| EL, emergent linearity | S3's label under B-H is RECOVERED-LO or RECOVERED-LO-FLAGGED (taken from S3; not recomputed) |
| RC, a real conserved quantity | P-S1's corrected statement (`A5-SELECTION-RESULT.md` §4) holds for the member. Cells: n = 2 at windows 1×1×1 and 2×1×1; n = 3 at 1×1×1 and 2×1×1; n = 4 at 1×1×1; torus L = 5. *Absence* is certified exactly by an E1-type rank certificate, computed mod a prime p: the rank over ℚ is at least the rank mod p, so a rank-p certificate that only the trivial space (constants plus telescoping differences) survives is exact. Equations come from torus states drawn with a fixed seed (1049); sampling affects completeness, not the soundness of an absence certificate. *Presence*: a non-trivial density that survives the equations is reported as a candidate only. No exact presence certificate fits the resource bound (the L = 5 torus has (q²)^125 states), so such a cell is UNDETERMINED, and RC is present only if no cell is ABSENT and at least one is certified present. A cell whose elimination does not complete within 30 minutes is UNDETERMINED |
| RF, record formation in the sense of C4 | both (a) and (b): (a) C4 for the readout process under the prior, M_t = I(X_{<t}; X_{t+1} \| X_t) > 0 exactly at some t ≤ T − 1; and (b) the access criterion holding at two horizons t₁ < t₂ with t₂ − t₁ ≥ 2, so that D is both stored and retrieved. Per the owner, a TV pass alone is access evidence, not record formation |
| SL, stable localized structure | some non-background initial state of the ball family whose deviation from the background stays within radius 2 of the origin for every t ≤ T, and is non-zero at t = T (exhaustive over 4⁷ − 1 states) |

**Access** (the TV criterion) is reported separately for every member. It is not one of the four phenomena, and it is not record formation.

6. **Decision rule** (frozen). COMMON-PROPERTY-SUPPORTED requires Π to accompany at least two of EL, RC, RF and SL on the same member, each absent on that member's matched control.
7. **C3** runs only if C2 returns COMMON-PROPERTY-SUPPORTED. It is paper-only and bounded (owner OQ-5).

## 4. §A.31

No favourable result is claimed. C1 shows transfer, which is a property of the definitions and is expected for non-preserving maps. It is not access, records or a mechanism. The odd-t pattern, and S1's loss of dependence by t = 5, are recorded without interpretation.

## 5. Scripts, outputs and resources

| File | sha256 |
|-|-|
| `s4_c1.py` | `1dcde725e0fd5753f11950682257ffe836309d2d30b40e7af7ac3382827b2bf4` |
| `s4_c1.out` | `e3931d473b2adb083c30183143c6763b4b42fc4dbf2a623205169e582342d7d9` |

- **Method.** numpy integer arrays reduced mod q, so the arithmetic is exact; no randomness; run with `python3 -I`.
- **Resource bound, observed strictly.**
  - Alphabets q ∈ {4, 8}.
  - The largest exhaustive census is 8⁶ = 262 144 states. The dependence run covers 4⁷ = 16 384 initial states, each evolved on a 15³ torus.
  - d = 3; horizon 6.
  - All are within the frozen bound. No evaluation above q = 16 was made.
- **Not computed.** No TV, access, conserved-quantity, record, structure, Q-B or prediction quantity was computed.
