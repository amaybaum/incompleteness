# A5-FEAS (#1049): stage S1 checkpoint, known-answer controls

**Standing: execution of the frozen plan, stage S1. Model-written; not reviewed (the result review is S6).** No label of Q-A, Q-B or Q-C is assigned here. Nothing is adopted. The plan's controls come before any label, and this checkpoint must be committed before any S2 to S5 verdict (plan §7).

- **Frozen plan.** `A5-FEAS-PLAN.md` at `47964c9d416f0c2e69fdc622dbd913fe4d121e43`, sha256 `7a25ee80fd35f1d604b0478fa212a9dfc9e58a4d478ee300b6fe819c5e30f998`. The candidate list (`80fc62d0…`) and the selection result (`39d6c334…`) are as frozen.
- **Authorization.** Owner `amaybaum`, #1049 comment 7292348801 (2026-11-30T21:24:07Z), quoted: "Freeze the A5 feasibility plan at `47964c9d` (#1691)." and "Authorize execution of that exact frozen plan." The verdict space at freeze is {O1, O2, inconclusive}.
- **Owner's interpretation table, which governs the verdict wording at S5.** Retain: "Fundamental linearity is demonstrated necessary within the stated hypotheses, including the relabelling-invariant reading." Weaken: "Only observer-level linearity is demonstrated necessary within the investigated scope." Inconclusive: "The available evidence does not justify either conclusion." Also, quoted: "Failure to identify a successful nonlinear replacement is not evidence that fundamental linearity is necessary."
- **Labels.** [EA] exact algebra; [EC] exhaustive finite computation; [P] paper derivation; [K] kernel. The scripts and outputs are listed in §5.

## 1. Precondition for S2 (owner OQ-4)

A5-PHYS is on `main`: merge `8d9499a2d54fdf01f966b7bc98b887e5404402bf` ("Merge pull request #1690 …") is an ancestor of `origin/main`. Its five records are present at `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/`. **Met.**

## 2. Known-answer controls of §7 S1

| Control | Known answer | Result | Layer |
|-|-|-|-|
| C-LP: level preservation, linear (α = 1 and α = 3⁻¹), affine (α = 1, b = 1), polynomial (e2, S4's form) | each preserves every digit level | all preserve every level at q = 4 and q = 8, exhaustively over (ℤ/q)⁶. Countercontrol: R_q fails at m = 1, as it must | [EC]; [EA] for every q (audit §4.2) |
| C-W1: R_q transfers deeper digits downward | for every q = 2ⁿ and m < n, a neighbour value 0 against 2^m changes the output mod 2^m | holds for every n from 2 to 16 and every m < n. In the q = 4 census, all 128 mod-2 classes give a non-constant low bit for R_q, and none do for the linear controls α = 1 and α = 3 | [EC] |
| C-PHYS: A5-PHYS §5.1 on one instance (q = 16, d = 3, scalar linear members) | no admissible leading-order lift reproduces M-8 under H-bridge | at q = 16, no amplitude A ≥ 1 meets (L3) on the box, for α = 1 or α ≡ 3⁻¹ (a = −5). For α ≡ 3⁻¹ the window \|a\|A < q/4 already fails (§5.1 step 6). The instability branch for α = 1 (2d·a = 6, so \|λ\| > 1) needs q ≥ 32, beyond the resource bound, and is carried as A5-PHYS §5.1 [P] on `main` | [EC] window branch; [P] instability branch |
| C-KOOP: the Koopman identity (NL4) and Theorem 1a's projected identity | for every bijection, U f = f∘φ is linear and a permutation, and the projected identity holds exactly | on the d = 1 reduction (ring L = 2, q = 4, 256 states), for the linear, R_q-type, X-NL-type and S1-type rules: bijective, U linear, Theorem 1a's identity exact for t ≤ 6 in rational arithmetic. Countercontrols: a first-order map is not bijective, and the Markov term alone does not reproduce p₂ | [EC]; [EA] for every d (the identity does not use d) |

**Verdict of the controls.** Every known answer is reproduced, and every countercontrol returns the opposite result, as it must. No control failed or was vacuous, so no dependent verdict is void.

**Scope.** C-KOOP is checked on a d = 1 reduction, because a d = 3 torus at q ≥ 4 exceeds 2^24 states. The identity is dimension-independent [EA], and the reduction is recorded as such. C-PHYS reproduces A5-PHYS's window branch only; the instability branch is cited, not recomputed.

## 3. Controls K1 to K7 on the exact linear rule (plan §2)

| Control | Known answer on the exact linear rule | Recorded at S1 |
|-|-|-|
| K1 | holds for every bijection (`obsTheory_rule_independent` [K]) | holds; does not discriminate between classes |
| K2 | NL4, automatic | holds (C-KOOP) |
| K3 | the causal cone from the stencil and the (xiii) form | holds [P]; does not discriminate |
| K4 | the corpus route through SM Theorem 17 [K] | holds; does not discriminate |
| K5 | fails for scalar members under H-bridge | reproduced in its window branch (C-PHYS) |
| K6 | no known answer | recorded: open; not a known-answer control |
| K7 | open; reported target only (owner OQ-1) | recorded: open |

## 4. X-NL's definitional checks, and the preserved pre-freeze computations

**X-NL (§4b), repeated under the frozen plan** [EC]:
- F(0) = 0;
- the additivity defect F(1 + 1) − 2F(1) = 1, so X-NL is not additive, for n = 2, 3, 4, 16;
- one-step downward transfer at every level m < n, for the same n;
- bijective, by the (xiii) form and by C-KOOP's X-NL-type instance.

**Membership of `AFF_*`, recorded as found.** X-NL is not in `AFF_*`. The joint review's separability witness holds for n = 2, 3, 4, 5 and 16: f(0,0,0) = f(1,2,0) = 0, while f(0,0,2) = 1 ≠ f(1,2,2) = q − 1.

**Pre-freeze computations, preserved and repeated where the plan says so.**
- The writer's definitional check `xnl_check.py` (sha256 `df920d5b…`, unchanged) is re-run here. It reproduces its pre-freeze statements: F(0) = 0; additivity defect 1; downward transfer at every level for n = 2, 3, 4, 16; fixed points 8, 4, 2 on rings of 3, 4, 5 sites at n = 2, and 2 on a ring of 3 sites at n = 3.
- The joint reviewer's `x1_separability.py`, `x2_qb_and_px.py` and `x3_transfer.py`, and the joint check's `s1_defchecks.py`, are preserved as disclosed in plan §13. Per §13, x1 and x2 are repeated at S3 (Q-B) and not here. Their findings are not changed:
  - X-NL is NOT-RECOVERED;
  - P-X is not credited;
  - P-S1 is not credited;
  - S1 is selected under the D1 to D7 checks.

## 5. Scripts, outputs and resources

| File | sha256 |
|-|-|
| `s1_controls.py` | `81eb149387319b121fe0eff0b2368d0bca2087cc7bcf109b7b668d44c46d8a72` |
| `s1_controls.out` | `dc27d6be91d1f17e14d3c4e1c89d78b5c8bba86e55a4228210008ed4afca152b` |
| `xnl_check.py` (pre-freeze, unchanged) | `df920d5b2e472eb88dd2759db6b17cecb78c37cb02606623182f8f79d66dee5f` |
| `xnl_check_rerun.out` | `b81eed0a061a0afad56d76b8920417db5b4a0b06a2ca752052e9445ab44f4b3c` |

- **Arithmetic.** Standard library only, run with `python3 -I`. Exact integer arithmetic, and `Fraction` for Theorem 1a. One fixed seed (1049) chooses the C-KOOP test vectors.
- **Resource bound (plan §7).** Alphabets q ≤ 16. The largest exhaustive run is 8⁶ = 262 144 states. Censuses: 4⁷ = 16 384 states; C-KOOP: 256 states. Horizons ≤ 6. All are within the bound.
- **Excluded.** No Q-B, K5 (beyond C-PHYS's known-answer reproduction), K6, K7, prediction or Q-C quantity was computed for X-NL, S1 or R_q.

## 6. §A.31 note

No result here is favourable to either direction: every item is a known-answer control. The controls show the following and nothing more:
- the level-preservation criterion separates the linear, affine and polynomial controls from R_q as stated;
- A5-PHYS's window branch reproduces at q = 16;
- Koopman linearity holds for every rule tested, which is NL4 and is not NL5.

The controls are green, and S2 (Q-A) may proceed.
