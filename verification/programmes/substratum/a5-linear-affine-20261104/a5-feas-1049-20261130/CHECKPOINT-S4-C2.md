# A5-FEAS (#1049): stage S4, step C2 checkpoint (Q-C)

**Standing: execution of the frozen plan, stage S4, step C2. Model-written; not reviewed (the result review is S6).** Everything run here was fixed by CHECKPOINT-S4-C1 (`ed572d5e`) and by the RC method correction (`f2e02ff9`) before any C2 quantity was computed. No frozen criterion is changed. Nothing is adopted. Nothing is credited toward O3.

- **Members** (from C1): R_q (background c = 2), X-NL (c = 0) and S1 (c = 0). Each has the property Π fixed at C1.
- **Matched control.** The linear rule α = 3⁻¹ mod 2ⁿ, at each member's background.
- **Setting** (from C1). d = 3, q = 4, torus L = 15, horizon T = 6, the ball family (4⁷ = 16 384 states), uniform prior. Exact counts, no sampling.
- **RC setting** (method file). Torus L = 5. Rank mod 2³¹ − 1 from states drawn with seed 1049. The same cells, seed, prime and ansatz for the control and every member; the control is run first.
- **Owner's clarification, applied identically to every rule.** A cell is ABSENT only when its absence certificate completes within the frozen limits, including the 30-minute cap. If the cap is hit, or the certificate does not complete for any other reason, the cell is UNRESOLVED.
- **Owner's distinctions.**
  - *Transfer* (C1) is kept apart from *useful access* (the TV criterion; access evidence only).
  - Both are kept apart from *persistent record formation*, which is credited only through C4.
  - Scrambling counts as neither access nor record formation.

## 1. Controls (before labels)

- **RC.** The control's known answer is ABSENT at every cell (ENERGY-INV T2). Result: ABSENT at all five cells. **Reproduced.**
- **Access.** The control's TV is 0 at every t ≤ 6, at both backgrounds. This is the required exact zero: level preservation makes the mod-2 readout independent of D. **Reproduced.**
- **SL.** The control has 0 confined non-background states at both backgrounds. This is consistent with STRING-2's Theorem M for E1, d ≥ 2.
- **C4 memory on the control.** M_t = 1 bit at every t = 2, …, 5. This is not a known-answer control, but it bears on RF (§2.3): the second-order (xiii) form alone puts memory into the readout process.

## 2. Results

### 2.1 RC: real conserved quantity (`s4_c2_rc.py`)

| Cell | control | R_q | X-NL | S1 | Unknowns / trivial / rank | Time (s) |
|-|-|-|-|-|-|-|
| n = 2, 1×1×1 | ABSENT | ABSENT | ABSENT | ABSENT | 16 / 1 / 15 | < 1 |
| n = 2, 2×1×1 | ABSENT | ABSENT | ABSENT | ABSENT | 256 / 16 / 240 | < 1 |
| n = 3, 1×1×1 | ABSENT | ABSENT | ABSENT | ABSENT | 64 / 1 / 63 | < 1 |
| n = 3, 2×1×1 | ABSENT | ABSENT | ABSENT | ABSENT | 4096 / 64 / 4032 | 560 to 586 |
| n = 4, 1×1×1 | ABSENT | ABSENT | ABSENT | ABSENT | 256 / 1 / 255 | < 1 |

- Every absence certificate completed within the 30-minute cap, so no cell is UNRESOLVED.
- Since no cell was non-ABSENT, the presence certificate was never invoked.
- **RC: ABSENT for every rule.** For each member and the control: no density on these windows at these n, other than constants and telescoping differences, is conserved on the L = 5 torus, and so none is conserved on every torus.

**Finding (owner's table): non-existence proved within a specified class.** The class is real densities on 1×1×1 windows (n = 2, 3, 4) and on 2×1×1 windows (n = 2, 3), for each of R_q, X-NL, S1 and the linear control, at d = 3.

**P-S1's question** (uncredited test, frozen C2). Its corrected statement fails at every frozen cell: S1 has no such density. The rank certificates are exact. The result is reported. It is not credited toward O3, and P-S1 stays not credited.

### 2.2 Useful access: the TV criterion (`s4_c2.py`)

Each entry is the TV between the laws of the readout history X₁ … X_t given D = 0 and given D = 1. The threshold is 0.1, and the matched control's value is 0 throughout.

| Member | t = 1 | 2 | 3 | 4 | 5 | 6 | Access evidence |
|-|-|-|-|-|-|-|-|
| R_q | 0 | 0 | 143/1024 ≈ 0.140 | 0.140 | 371/2048 ≈ 0.181 | 0.181 | **yes**, from t = 3 |
| X-NL | 0 | 0 | 0 | 0 | 1/16 = 0.0625 | 0.0625 | no |
| S1 | 45/512 ≈ 0.088 | 0.088 | 0.088 | 0.088 | 0.088 | 0.088 | no (below 0.1) |
| control (c = 2) | 0 | 0 | 0 | 0 | 0 | 0 | — |
| control (c = 0) | 0 | 0 | 0 | 0 | 0 | 0 | — |

- All three members transfer information (C1).
- Only R_q meets the access criterion, and that is access evidence only.
- For X-NL, transfer reaches the readout but carries at most 1/16 of TV about D: scrambling-dominated. It counts neither as access nor as record formation.
- For S1, a fixed dependence of 45/512 appears at t = 1 and does not grow. It is below the threshold.

### 2.3 Record formation in the sense of C4 (RF)

Fixed test (C1): (a) M_t > 0 at some t ≤ 5, and (b) the access criterion at two horizons t₁ < t₂ with t₂ − t₁ ≥ 2.

| Rule | (a) M_t > 0 at t = 2..5 | (b) | Formal result |
|-|-|-|-|
| R_q | yes, yes, yes, yes | yes (t₁ = 3, t₂ = 5) | formally present |
| X-NL | no, yes, yes, yes | no | absent |
| S1 | yes, no, no, no | no | absent |
| control (c = 2) | yes at every t (1 bit) | no | absent |
| control (c = 0) | yes at every t (1 bit) | no | absent |

**The test is void, under the controls rule** ("a computational verdict is invalid if a required control … is vacuous").
- Clause (b) is vacuous by construction. The history TV is non-decreasing in t, since the history up to t₂ contains the history up to t₁. Any access at some t₁ ≤ T − 2 therefore satisfies (b), so (b) does not test persistence.
- Clause (a) also holds for the control, at 1 bit, from the second-order form itself. So (a) does not discriminate.
- RF as fixed thus reduces to "access at some t ≤ T − 2", which the owner rules is access evidence and not record formation.

**RF: NOT ESTABLISHED for every member.** R_q's formal pass is reported as access evidence only. This voiding was found after computation. It is a defect in my own operationalization at C1, recorded here, and no test was re-specified. Persistent storage and reliable retrieval remain undemonstrated under C4.

### 2.4 SL: stable localized structure

| Rule | Non-background states confined within graph distance 2 for every t ≤ 6, and non-zero at t = 6 |
|-|-|
| R_q (c = 2) | **569** of 16 384 |
| X-NL | 0 |
| S1 | 0 |
| control (c = 2) | 0 |
| control (c = 0) | 0 |

**SL: present for R_q, absent for X-NL and S1, absent on the controls.** Scope: horizon 6 and radius 2 in the ball family. This is consistent with STRING-2's confined breather structures in R_q [P]; whether these are the same objects is not examined.

### 2.5 EL: emergent linearity (from S3, B-H)

- R_q: present, RECOVERED-LO-FLAGGED (MS3).
- X-NL and S1: absent (NOT-RECOVERED).
- Matched control: absent (A5-PHYS §5.1; S1's C-PHYS).

## 3. C2 decision (frozen rule)

| Member | Π | EL | RC | RF | SL | Phenomena present and absent on the control |
|-|-|-|-|-|-|-|
| R_q | yes | present (flagged) | absent | not established | present | **EL, SL** |
| X-NL | yes | absent | absent | not established | absent | none |
| S1 | yes | absent | absent | not established | absent | none |

**Label: COMMON-PROPERTY-SUPPORTED.** The frozen rule asks for one property, fixed at C1, that accompanies at least two phenomena on the same rule, each absent on the matched control. R_q has Π with EL and SL, and the control has neither.

**§A.31 pressure test.** This label favours a cross-level account, so it was tested hardest:
1. **Π is not sufficient for either phenomenon.** X-NL and S1 have Π and show neither EL nor SL. Both phenomena occur on R_q alone, so the co-occurrence tracks R_q, not Π.
2. **EL's source in R_q is its linear leading part.** That part is (1/3)Σ, inherited from the linear formula by construction (MS3). It is not shown to come from Π.
3. **SL is short-horizon.** It covers t ≤ 6, radius 2 and one family. It is plausibly tied to R_q's threshold nonlinearity, which also makes R_q non-preserving, but no derivation links the two.
4. **The frozen rule tests co-occurrence, not mechanism.** The label is the rule's output and states no mechanism.

The label is reported with these qualifications. It is not credited toward O3, and it gates C3 (paper-only) as frozen.

## 4. Candidate mechanisms for recursive-substate research (candidates only)

- **Threshold-type level coupling with usable access (R_q).**
  - Deeper digits reach the coarse readout in a recoverable form: access evidence, TV 0.18 at the matched control's 0.
  - This happens in a rule that also keeps a linear leading part and confines short-lived structures.
  - A candidate for how cross-level transfer, effective linearity and stable structure might co-occur. It is not established as a mechanism, and it does not reach record formation.
- **Transfer without access (X-NL).** Scrambling-dominated transfer. Under the owner's rule this counts as neither access nor records.
- **A conserved real local energy is absent alike for linear and non-linear members.** At the windows tested, none of the four rules has one. On this record the energy question (ENERGY-INV, GR:58) does not separate the linear rule from these non-linear members.

## 5. Scripts, outputs and resources

| File | sha256 |
|-|-|
| `s4_c2.py` | `7ad6160e1ae619a02861cebac7388d177b997fcbb2b159b92e1111e0cd71435f` (the script disclosed as written-not-run in the method file, run unchanged) |
| `s4_c2.out` | `4442a3e1147b08b943191a1326a0f2111d7c2ea28e65dce406b4a86f18a436cd` |
| `s4_c2_rc.py` | `3f1c2bd8b209507375d5e9ac0738e4cb4b3cbef076cb9610469203773df5aa7a` |
| `s4_c2_rc.out` | `1aaa746f1fe519600a34273a9a7cb151eed3361602c89362c023efe82c8b7e97` |

- **Method.** Exact integer arithmetic throughout:
  - numpy integer arrays;
  - Fractions for TV;
  - integer counts for the C4 independence test (the bit values are floats, for information only);
  - rank mod a prime for RC.
- **Seed.** 1049, for the RC equation states only.
- **Resources, within the frozen bound.**
  - q ≤ 16. The largest state run is 16 384 states on a 15³ torus.
  - RC: the largest system is 4 352 × 4 096; equation states on a 5³ torus.
  - d = 3; horizon 6.
  - The largest RC cell took 586 s, under the 30-minute cap.
  - No evaluation above q = 16.
- **Order.** RC ran the control first in every cell. The TV, SL and C4 script computed the controls in the same run; all labels were assigned after the controls were checked.
