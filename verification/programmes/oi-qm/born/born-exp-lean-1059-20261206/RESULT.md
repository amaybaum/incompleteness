# BORN-EXP-LEAN: result

**Standing.** A paper-and-kernel research record under #1059, landed on `main` by #1797 (merge `eba5c9848fc2a83115c93950ebceb482d96cb993`). It covers:
- `BornExpThreshold.lean`, now blob `6ff861dd80fdbc450080c8e02f9ae5c421705c7e`, which adds the cells `N = 4, 5` of §10.B to blob `af14044e9d0824cc69873d5a4a74851c28987a67` of `a4d3bd4a` and changes no earlier theorem. Blob `af14044e` added `exists_nonforcing_four_points_p6` and the cells `N = 6, 7` of §10.B to blob `eefe606e07f9187cc367e511073f8c2317b99904` of `1307312b`. Blob `eefe606e` added the A1 section (§10.A) to blob `99d81f81d79f59801d3171e1ead666c495d1c86c` of `0ebece2036e14381b7dc3e6edfb0d93987737c96`. The `0ebece20` version supersedes the reviewed version at `9630493739d6d1b0ba92c69d0ddd48892fada28c`, blob `f738c787`, as follows:
  - it rewords the header (review F4, F12);
  - it adds `hadamard_columns_overlap` (F6) and the T3 section;
  - it leaves every theorem reviewed at `96304937` unchanged.
- `PLAN.md`, blob `92af655371577e4bbe839c0dcd86685952bc8474`, unchanged since the accepted plan `255a8336`.

The result has had one independent non-author review, of the Lean results at `96304937`: ACCEPT WITH NITS (reproduced on PR #1797, comment 7454275117). The nits are applied here. A second independent non-author review, of `0ebece20`, covered the T3 section, the S6 record and the T5 table: ACCEPT WITH NITS (PR #1797, comment 7454275418). The nits are applied here. A third review confirmed their application at `be288f08` (CONFIRMED WITH NITS). The guiding draft pull request is #1797, linked from #1059 comment 7454277101. An independent non-author review of `1307312b` covered A1, its lemmas and the reported statement: ACCEPT WITH NITS. The nits are applied here. An independent non-author review of `a4d3bd4a` and `78102b18` covered the cells `N = 6, 7`, `exists_nonforcing_four_points_p6` and the A3 registration: REVISE on one finding, with the mathematics accepted. The finding and its nits are applied here. All four B cells registered in §10 are proved (§10, Outcome of B). An independent non-author review of `a9aaf2de` covered the cells `N = 4, 5`: ACCEPT WITH NITS. The nits are applied here. A3, seven arbitrary points at `p = 8`, is registered (§10.C) and is not pursued, by owner decision (§12). The stage-A3 results (§14–§16) had an independent non-author review: ACCEPT WITH CHANGES, items C1–C4 (PR #1797, comment 7457640114). The changes are applied, as a read-only non-author confirmation on `main` at `f8160907` found (PR #1797, comment 7459640264).

This record authorizes nothing (§A.45 rule 3), adopts no premise and changes no manuscript, ledger or status surface. Landing is a separate owner decision (§A.46 item 8).

**Authorization.** As quoted in PLAN.md, by `amaybaum`:
- #914 comment 7453478218 (2026-12-06);
- #914 comment 7453648060 (2026-12-06);
- #1059 comment 7453643987 (2026-12-06T07:23:48Z);
- earlier, #914 comment 7447093116 (2026-12-05).

**Goal link (§A.47).** #1059 (Foundational), part (a), the exponent; #914 row 1e. For the finite model of PLAN §3 the unit decides:
- how many nonnegative counting inputs force a linear map that keeps a power readout normalized to have disjoint column supports;
- whether that number is sharp, and how it depends on the exponent.

It does not decide (a), which stays open with its status unchanged.

**Accountable Issue.** #1059.

***

## 1. How every result is stated

Every result is a conditional mathematical theorem within the finite model of PLAN §3: "H0 ∧ H1 ∧ H2 ∧ H3 ⇒ …", except T3(i) and A1, whose hypotheses are stated in §2 and §10.
- H0 (power readout), H1 (a linear map acts) and H2 (phase-free encoding) fix the form of the admissibility hypothesis `h`.
- H3 (normalization on the counting inputs) is `h` itself.
- The exclusion reading also carries P6.

H0–H3 and P6 stay open, and none is adopted as a physical premise.

**Kernel check.**
- The module is checked with `lake env lean` against the pinned Mathlib and the built `OIBridge.C5Discovery`. It contains no `sorry`.
- Each of its 23 `#print axioms` lines shows only `propext`, `Classical.choice` and `Quot.sound` (K-axioms).

**Notation.** `encW r N k := ((k : ℝ) / N) ^ ((1 : ℝ) / (2 * r))`. The face hypothesis at `(r, N)` is
```lean
h : ∀ k : ℕ, k ≤ N →
  ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1
```

## 2. Theorems

| Lean name | Statement (H0–H3 ⇒ …) | Label | Field |
|-|-|-|-|
| `disjoint_of_admissible_face` | `{m} (r N) (hr : 2 ≤ r) (hN : 2 * r ≤ N) (a b : Fin m → ℂ) (h) : ∀ i, a i = 0 ∨ b i = 0` | T1, PROVED | complex `a, b`, any `m` |
| `disjointCols_of_admissible` | `{m n} (r N) (hr : 2 ≤ r) (hN : 2 * r ≤ N) (A : Matrix (Fin m) (Fin n) ℂ) (h : ∀ μ : Fin n → ℕ, ∑ j, μ j = N → ∑ i, ‖∑ j, A i j * (((μ j : ℝ) / N) ^ ((1 : ℝ) / (2 * r)) : ℝ)‖ ^ (2 * r) = 1) : ∀ i j j', j ≠ j' → A i j = 0 ∨ A i j' = 0` | T1, PROVED | complex `A` |
| `exists_nondisjoint_admissible_N2` | `(r) (hr : 2 ≤ r) : ∃ a b : Fin 2 → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧ h` at `N = 2` | T2(i), WITNESS | statement over `ℂ`; witnesses real by construction |
| `exists_nondisjoint_admissible_N3` | the same at `N = 3` | T2(i), WITNESS | as above |
| `disjoint_of_admissible_face_p6_N4` | `{m} (a b : Fin m → ℂ) (h at r = 3, N = 4) : ∀ i, a i = 0 ∨ b i = 0` | T2(ii), FORCED | complex `a, b`, any `m` |
| `disjoint_of_admissible_face_p6_N5` | the same at `N = 5` | T2(ii), FORCED | as above |
| `disjoint_of_admissible_points` | `{m} (r) (hr : 2 ≤ r) (a b : Fin m → ℂ) (pt : Fin (2 * r + 1) → ℝ × ℝ) (hon : ∀ j, (pt j).1 ^ (2 * r) + (pt j).2 ^ (2 * r) = 1) (hnp : ∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2) (h : ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) : ∀ i, a i = 0 ∨ b i = 0` | T3(i), PROVED | complex `a, b`; real points |
| `fewer_points_force_r3` | `∃ pt : Fin 5 → ℝ × ℝ, (on the curve at r = 3) ∧ (pairwise non-proportional) ∧ ∀ {m} (a b : Fin m → ℂ), (readout normalized at every point) → ∀ i, a i = 0 ∨ b i = 0` | T3(ii), well-chosen points, PROVED | as above |
| `disjoint_of_admissible_five_points_p6` | `{m} (a b : Fin m → ℂ) (pt : Fin 5 → ℝ × ℝ) (hon at r = 3) (hnp) (h at r = 3) : ∀ i, a i = 0 ∨ b i = 0` (§10.A) | A1, PROVED (FORCED-UNIVERSAL) | complex `a, b`; real points, which may be signed |
| `exists_nonforcing_four_points_p6` | `∃ pt : Fin 4 → ℝ × ℝ, (on the curve at r = 3) ∧ (pairwise non-proportional) ∧ ∃ m (a b : Fin m → ℂ), (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧ (readout normalized at every point)` | WITNESS (the `N = 3` grid's points) | statement over `ℂ`; real points |
| `disjoint_of_admissible_face_p8_N6` | `{m} (a b : Fin m → ℂ) (h at r = 4, N = 6) : ∀ i, a i = 0 ∨ b i = 0` (§10.B) | B, FORCED | complex `a, b`, any `m` |
| `disjoint_of_admissible_face_p8_N7` | the same at `N = 7` | B, FORCED | as above |
| `disjoint_of_admissible_face_p8_N4` | the same at `N = 4` | B, FORCED | as above |
| `disjoint_of_admissible_face_p8_N5` | the same at `N = 5` | B, FORCED | as above |

Two of these are restatements of others:
- `disjointCols_of_admissible` is derived from the face form, which assumes less, since it uses only the inputs on the face spanned by two columns.
- `fewer_points_force_r3` is `disjoint_of_admissible_face_p6_N4` read as a point-set statement, on the five points of the `N = 4` grid.

The T3(i) proof is T1's argument with the grid replaced by points: interpolation through the point ratios `s / t`, followed by the `x²` coefficient.
- At most one point can have `t = 0`. Any such point supplies the normalization of the first column.
- The helper lemmas are `faceP_eval_point`, `faceP_natDegree_le`, `faceP_natDegree_le'` and `disjoint_of_faceP_eq_zero`.

T3(i) carries H0 and H1, and its own hypothesis that the readout is normalized at the given points; the points may be signed. Its counting-grid instance, at `N ≥ 2r`, is the case covered by H2 and H3.

**Not kernel-checked (review F5).**
- *The square-matrix corollary of T1.* For a square `A` with nonzero columns, disjoint supports make `A` monomial. This is an elementary paper consequence: `n` pairwise disjoint nonempty supports in `n` rows are singletons. It is not a lemma of the module.
- *Realness of the T2(i) witnesses.* It holds by the definitions `wa` and `wb`, which are `ofReal` casts. The exported theorems quantify over `ℂ`.
- *Invertibility of `A_r`.* PLAN T2(i) calls `A_r` invertible. That is not reported here: `det A_r = −2xy` needs `Y < 1`, and the module proves only `Y ≤ 1` at `N = 3`. The exported theorems prove non-disjointness only.

## 3. Cells and the sharpness verdict

**p = 6 (r = 3).**

| N | Label | Source |
|-|-|-|
| 1 | WITNESS | By the §7 containment rule (the `N = 1` grid lies in the `N = 2` grid), applied to `exists_nondisjoint_admissible_N2 3`. Not a separate kernel theorem |
| 2 | WITNESS | `exists_nondisjoint_admissible_N2 3` |
| 3 | WITNESS | `exists_nondisjoint_admissible_N3 3` |
| 4 | FORCED | `disjoint_of_admissible_face_p6_N4` |
| 5 | FORCED | `disjoint_of_admissible_face_p6_N5` |

**Convention.** The §7 rule does not say which `N₀` is reported when several cells are FORCED. The verdict reports the least FORCED cell.

> p = 6: NOT-SHARP at N₀ = 4 (least FORCED cell; cells 1–3 WITNESS, cells 4–5 FORCED, N ≥ 6 FORCED by T1).

Together with T1 at `r = 3`, this classifies the face condition at `p = 6` completely within the model: non-disjoint admissible pairs exist exactly for `N ≤ 3`. That classification combines kernel theorems; it is not itself a single kernel theorem.

**p = 4 (r = 2).** Cells `N ≤ 3` are WITNESS (T2(i)), and `N ≥ 4` is FORCED (T1). The threshold of T1 is sharp at 4.

**p = 8 (r = 4).** Cells `N ≤ 3` are WITNESS (T2(i) and the containment rule), cells `4 ≤ N ≤ 7` are FORCED (§10, Outcome of B), and `N ≥ 8` is FORCED (T1). The verdict is "p = 8: NOT-SHARP at N₀ = 4" (§10, Outcome of B).

**Controls licensing the labels.**
- **K-face:** `face_norm_left` and `face_norm_right`, used by T1, T2(ii) and T3(i) through `faceP_natDegree` and `faceP_natDegree_le`.
- **K-mono:** `identity_admissible` (matrix form) and `permPhase_face_admissible` (face form, every `r` and `N`). The hypotheses of T1, T2(ii) and T3(i) are therefore satisfiable, so the FORCED statements are not vacuous.
- **K-quad and T4:** `hadamard_face_admissible`, for every `N ≥ 1`, together with `hadamard_columns_overlap`. At `p = 2` an overlapping-column map is admissible, so `r ≥ 2` cannot be dropped. The latter agrees with the kernel fact `hadamard_not_monomial` in `C5Discovery`.
- **K-lin and T4:** `stochastic_admissible_p1` and `half_admissible_p1_N4`. At `p = 1` every column-stochastic real matrix is admissible, including a non-monomial one.
- **K-thresh:** `not_forced_p4_N3`.
- **K-axioms:** green.

No control failed, so the verdicts above may be printed.

## 4. Classification (§A.31) and the S6 literature check

| Result | Class |
|-|-|
| T1 | ELABORATING. Known mathematics, as PLAN §4 fixed in advance: a finite, unsigned form of the even-p polynomial-identity argument of Aaronson, quant-ph/0401062 §2. The kernel proof is new to the corpus, not to mathematics |
| T2(i) | ELABORATING (PLAN §7: T1 with T2(i) alone is ELABORATING). Sharpness of T1 at `p = 4` |
| T2(ii) | NEW, provisional. It meets the productivity test as preregistered: a cell with `4 ≤ N ≤ 2r − 1` is decided. The S6 check below found no prior statement. It stays provisional until a literature check wider than the one recorded here, as fixed below |
| T3(i) | ELABORATING. The same interpolation argument on a general point set |
| T3(ii), well-chosen points | Carries T2(ii)'s classification (NEW, provisional); a restatement of `disjoint_of_admissible_face_p6_N4` as a point-set statement, not a separate finding |
| A1 (`disjoint_of_admissible_five_points_p6`) | NEW, provisional pending the same S6 survey as T2(ii) (§8). It implies the T2(ii) cells, whose grids supply five or six such points, so T2(ii) and A1 are one finding at `p = 6`, counted once |
| B cells (`disjoint_of_admissible_face_p8_N6`, `_N7`, via `disjoint_of_admissible_face_p8_of_six_le`) | NEW, provisional pending the same S6 survey (§8). It meets the productivity test: cells `N = 6, 7` with `4 ≤ N ≤ 2r − 1` are decided at `r = 4`. Its method is A1's, at index 3 |
| B cells `N = 4, 5` (`disjoint_of_admissible_face_p8_N4`, `_N5`, via `disjoint_of_admissible_face_p8_of_pairs`) | NEW, provisional pending the same S6 survey (§8). It uses T2(ii)'s reciprocal pairs, with a new row-positivity certificate (`pairV_nonneg`, `pairT_sq`) in place of interpolation and `faceP3_cs`, and no real-rootedness. It differs from A1's method, and says nothing about arbitrary points. `disjoint_of_admissible_face_p8_of_pairs` with `k = 2`, `l = 1` also applies at `N = 6, 7` (an elementary check, not kernel-checked for general `N`), so the B cells `N = 4..7` are one finding at `p = 8`, counted once. |
| `exists_nonforcing_four_points_p6` | CONFIRMING; `exists_nondisjoint_admissible_N3 3` as a point-set statement |
| Controls | CONFIRMING |

**Exposed assumption.** The result exposes one hidden assumption: that the interpolation count `2r` (T1, T3(i)) is the threshold. The T2(ii) proofs use two further ingredients, which degree counting ignores; A1 (§10, Outcome) shows that the first is not needed at `p = 6`:
- *Reciprocal pairs on every counting grid.* `faceX_mul_symm` gives `x_k · x_{N−k} = 1`, and at even `N` the midpoint gives `x = 1`.
- *The `r = 3` coefficient inequality.* `faceP3_cs` gives `9 p₃² ≤ 16 p₄ p₂`. It is proved row by row, from `β² ≤ αγ` and the identity `16XZ − 9Y² = 144(αγ − β²)(α²γ² + 4β⁴)`, and summed by a discriminant argument.

At `p = 8` the cells `N = 4, 5` are proved with the reciprocal pairs; whether five or six arbitrary points force at `p = 8` is not decided by them.

**S6 record.** The check looked for a finite-sample, nonnegative-input or carrier-size version of the isometry theorems. Who searched what:
- **Reviewer.** One web search, on finite-set and nonnegative-input p-norm preservers. It returned whole-space p-isometry results (Li–So and its summaries) and parallel-pair preservers (arXiv:2407.19276).
- **Plan stage.** Aaronson quant-ph/0401062 §2 was read first-hand. Lyubich–Vaserstein (*Geom. Dedicata* 47, 1993) is cited in PLAN §2 from its published statement; its full text was not read first-hand.
- **Author.** Four web searches:
  - finite sets of nonnegative test vectors for `ℓ_p`-norm preservers;
  - `ℓ_p` isometries determined by finitely many vectors at even `p`;
  - Lyubich–Vaserstein, cubature and sums of powers;
  - Aaronson's `p`-norm result.

  The author also read the abstract page of arXiv:2407.19276 first-hand (Li–Tsai–Wang–Wong, preservers of `ℓ_p`-norm parallel vectors on `F^n`).

  The author's searches returned only search-engine summaries of four further sources, none of them consulted first-hand: the Lyubich–Vaserstein abstract, Reznick's memoir on sums of even powers of real linear forms, the Lyubich projective-cubature papers, and the even-`p` subspace results of the "question of Pietsch" literature.

Together these returned only:
- whole-space characterizations, where a map preserving the norm on every vector is a generalized permutation for `p ≠ 2`;
- preservers of parallel or triangle-equality pairs;
- `ℓ_2 → ℓ_{2k}` embeddings and their cubature equivalents.

None states a forcing result on a finite set of nonnegative inputs, or a carrier-size threshold.

Sources not consulted first-hand, and still owed (§8):
- the full text of Lyubich–Vaserstein;
- Reznick;
- the projective-cubature papers;
- the Pietsch literature;
- Li–So, which the author did not locate first-hand;
- the full text of arXiv:2407.19276.

The check is a search, not a survey. If the result is found in the literature, it is recorded as known (S6).

## 5. Open items

- **T2(iii): answered for even `p` (§16.D); open for odd and non-integer `p`.** At every even `p = 2r ≥ 4` the grid forcing threshold is 4: GT forces disjoint supports for every `N ≥ 4`, and `exists_nondisjoint_admissible_N2`, `_N3` give non-disjoint admissible pairs at `N = 2, 3`. For odd and non-integer `p` no answer is conjectured.
- **T3(ii), arbitrary points.** At `r = 3`: A1 is PROVED (§10, Outcome). Every set of five pairwise non-proportional points forces, and the four points of the `N = 3` grid do not. For other `r`, and for which four-point sets force at `r = 3`, it is OPEN.
  - At `r = 3` the `N = 4` grid's five points force (`fewer_points_force_r3`). The proof uses that grid's structure, including `x = 1`, so it says nothing about five arbitrary points; A1 covers that case.
  - At `r = 2` the four points of the `N = 3` grid do not force (`not_forced_p4_N3`). Whether some other four points force is not decided.
- **Odd and non-integer `p`:** open and not targeted. T1's method does not extend to them.
- **T5, the source check on `main`, with no new physical assumption.** Labels as PLAN T5 defines them:

| Hypothesis | Label | Source |
|-|-|-|
| H0 (power readout) | STAYS-OPEN | No OI result on `main` sources a modulus-only power readout. The product-carrier route trades H0 for a tensor encoding of amplitudes, multiplicativity of the readout and continuity. None of these is sourced. The trade is recorded and none of its conditions is adopted |
| H1 (a linear map acts) | STAYS-OPEN | The native one-step maps are bijections, so their marginals are doubly stochastic, convex combinations of permutations (Main §3.2, Lemma "Reverse direction, scoped"). On permutation maps T1's conclusion holds trivially, since they satisfy its hypothesis and already have disjoint columns (K-mono). No OI result supplies a non-permutation linear action on amplitudes |
| H2 (phase-free encoding) | STAYS-OPEN | It rests on W6 (BORN-MIX RESULT §5), which is open |
| H3 (normalization on counting inputs) | STAYS-OPEN | The native counting pushforward is normalized. That the readout of `Aψ` is such a pushforward is W6 again |
| P6 (some acting map is non-monomial) | STAYS-OPEN | BORN-MIX RESULT §4 lists candidates only, none a source |

What the proofs consume, proved:
- the face forms consume only normalization on the `N + 1` face inputs of one column pair, a subset of H3's inputs;
- `disjoint_of_admissible_points` consumes normalization on any `2r + 1` pairwise non-proportional points of the curve. H3 at any `N ≥ 2r` supplies such a set, the face grid, but the point-set hypothesis is a different condition, not a subset of H3.

The face-form reduction is not WEAKENED in PLAN T5's sense: the reduced condition is not implied by H0 together with results on `main`. It is recorded as a mathematical reduction of what the theorems consume.

No proof needed a hypothesis outside H0–H3 (S2 was not triggered). The complex entries enter only through `Re(a · conj b)` and the Cauchy–Schwarz bound `β² ≤ αγ`. No result depends on complex matrix kinematics.

## 6. Exclusion, not derivation

Under H0–H3:
- T1 excludes linear maps with overlapping column supports at `p = 2r`, `r ≥ 2`, on a carrier of size `N ≥ 2r`. For square maps with nonzero columns, these are the non-monomial maps.
- T2(ii) excludes them at `p = 6` already for `N ≥ 4`.
- A1 excludes them at `p = 6` given normalization at any five pairwise non-proportional real points of `s⁶ + t⁶ = 1`, under H0, H1 and that point-normalization hypothesis.
- The B cells exclude them at `p = 8` for `N ≥ 4`.
- An exclusion of those exponents also needs P6.

These results:
- derive neither the Born rule nor `p = 2`;
- do not separate `p = 2` from `p = 1` (K-lin) or from odd or non-integer `p`;
- source none of H0–H3 or P6;
- say nothing about OI's preparation measure;
- are not read as a constraint on OI's relating evolution.

## 7. Owner conditions

The owner conditions are #1059 comment 7453643987. Each is met as follows:
- **Conditional theorems.** All results are recorded as conditional mathematical theorems within the finite model (§1, §2).
- **Hypotheses open.** H0–H3 and P6 stay open; none is adopted as a physical premise.
- **Obligation (a).** (a) stays open, and its scientific status is unchanged.
- **O1 and (d).** O1 is not decided, no comparison with O1 options is made, and no formal target for (d) is adopted.
- **Sharpness.** The bound on `N` was investigated with counterexamples (T2(i)), forced cells (T2(ii), and the B cells at `p = 8`), a threshold for arbitrary points at `p = 6` (A1) and weaker sufficient conditions (T3, and the H3 reduction of §5).
- **Exclusion, not derivation.** §6 states the distinction.
- **Deferrals and suspensions.** The deferral and suspension table of PLAN §8 is preserved unchanged. In particular, the #1082 measure analysis and C-1 are not touched, and coherent-evolution selection stays suspended.
- **Hypotheses weakened or derived.** T5 is in §5.

## 8. Remaining obligations

- No manuscript, ledger or status surface is changed. Any bearing on `papers/Main.md` goes to the coordinator for §A.25 handling.
- A second independent non-author review, of `0ebece20`, covered the T3 section, the S6 record and the T5 table: ACCEPT WITH NITS. The nits are applied here. Re-review of their application is limited to its nits N1–N5 and the H1-row wording; the `.lean` blob is unchanged. The application was confirmed at `be288f08` (CONFIRMED WITH NITS).
- Remediation plan for each open item (§A.46 item 4), all under #1059:
  - **T2(iii).** Evidence level: kernel theorems for every even `p ≥ 4` (§16.D). Missing: odd and non-integer `p`, which this model's even-exponent route does not reach. Would resolve it: a kernel theorem either way for those exponents.
  - **T3(ii) for arbitrary points.** Evidence level: `r = 3` decided for five points (A1), one non-forcing four-point grid at `r = 2` and at `r = 3`. Missing: other `r`, and the four-point sets. Would resolve it: a kernel theorem, or a witness for a specified set.
  - An independent non-author review of `1307312b` covered A1, its lemmas and the reported statement: ACCEPT WITH NITS.
  - An independent non-author review of `a4d3bd4a` and `78102b18` covered the cells `N = 6, 7`, `exists_nonforcing_four_points_p6` and the A3 registration: REVISE on one finding, with the mathematics accepted.
  - An independent non-author review of `a9aaf2de` covered the cells `N = 4, 5`: ACCEPT WITH NITS.
  - **The novelty of T2(ii).** Evidence level: one reviewer web search, four author web searches, Aaronson §2 first-hand and one abstract first-hand (§4). Missing: first-hand checks of the sources listed in §4 as still owed. Those are the full text of Lyubich–Vaserstein, Reznick, the projective-cubature papers, the Pietsch literature, Li–So and the full text of arXiv:2407.19276, together with a survey of the design and cubature literature and of the literature on real-rooted polynomials and Newton's inequalities that A1 uses. Would resolve it: that check, or a located prior statement.
  - **H0–H3 and P6.** Missing: OI sources. Would resolve it: a sourced derivation on `main`.
  - Each of these may remain open.
- Landing is a separate owner decision (§A.46 item 8).

## 9. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| PR #1797, comments 7454275117 and 7454275418; #1059 comment 7454277101 | review record, PR link | provenance |
| `9630493739d6d1b0ba92c69d0ddd48892fada28c` (branch) | review provenance | provenance; the reviewed theorems are unchanged in this commit's module |
| `255a8336` (branch) | plan provenance | provenance; PLAN.md blob unchanged |
| #914 comments 7453478218, 7453648060, 7447093116; #1059 comment 7453643987 | authorization, conditions | provenance; quoted in PLAN.md |
| BORN-MIX `RESULT.md` §4, §5 | T5 | on `main`; model-reviewed, not established; a source check, never a premise (§A.46 item 7) |
| `papers/Main.md` §3.2, Lemma "Reverse direction, scoped" | T5, H1 | on `main` |
| `OIBridge.C5Discovery` (`hadamard`, `hc_ne_zero`, `hadamard_not_monomial`) | K-quad, T4 | on `main` |
| Aaronson quant-ph/0401062; Banach; Lamperti; Li–So; arXiv:2407.19276; Lyubich–Vaserstein 1993; Reznick | §4, S6 | external literature, independently checkable |

No off-`main` content supports any theorem. Every theorem is re-established by checking `BornExpThreshold.lean` at this commit.

***

## 10. Registered statements and their outcomes

These statements are fixed before any proof is attempted. A label is issued only by the decision rule below, over green controls (K-mono, K-face, K-axioms), and the module's existing theorems are not changed. Every statement carries H0 and H1, and its own normalization hypothesis `h`. The points in A1 may be signed.

**Guidance computation.** The forms below were chosen with a numerical computation. It is guidance only, not evidence for any label, and it is not committed. The computation:
- treats the readout coefficients as a conic linear program over the cone generated by `q^r`, for positive semidefinite real quadratics `q`;
- maximizes the `x²` coefficient subject to the root constraints;
- uses floating point with column generation, with the dual bound checked on a fine grid.

It is not an exact computation.

Its controls reproduce every kernel cell at `r = 2` and `r = 3`: `N = 3` positive, `N ≥ 4` zero.

### A. Arbitrary points at p = 6 (first priority)

**A1. Five arbitrary points (FORCED form).**
```lean
theorem disjoint_of_admissible_five_points_p6 {m : ℕ} (a b : Fin m → ℂ)
    (pt : Fin 5 → ℝ × ℝ)
    (hon : ∀ j, (pt j).1 ^ (2 * 3) + (pt j).2 ^ (2 * 3) = 1)
    (hnp : ∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2)
    (h : ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1) :
    ∀ i, a i = 0 ∨ b i = 0
```
Six or more points follow at once by restriction to five of them, and are not registered separately.

**A1-alt. The alternative form (WITNESS), if A1 fails.**
```lean
theorem exists_nonforcing_five_points_p6 :
    ∃ pt : Fin 5 → ℝ × ℝ,
      (∀ j, (pt j).1 ^ (2 * 3) + (pt j).2 ^ (2 * 3) = 1) ∧
      (∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2) ∧
      ∃ (m : ℕ) (a b : Fin m → ℂ), (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
        ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 3) = 1
```

**Why A1 is registered.**
- *Computation.* 2000 random five-point configurations were tested, a third containing the points at `x = 0` and `∞`, a third with `∞` only and a third with neither. In every one, the single inequality `9 p₃² ≤ 16 p₂ p₄` with `p₂, p₄ ≥ 0` (the lemma `faceP3_cs` of the module) already excludes every nonzero admissible `P`. A further 300 configurations were tested in the conic program, and all gave maximum zero.
- *Proof route.* This is the intended route, not a result:
  - The face sextic `P` (as a binary form) vanishes at five distinct real projective points, so all six of its roots are real.
  - Newton's inequality at the middle coefficient of a real-rooted sextic is `9 p₃² ≥ 16 p₂ p₄`. It is obtained as the discriminant of `∂_s² ∂_t² G`, and the real roots are carried through the derivatives by Rolle's theorem.
  - It is the reverse of `faceP3_cs`, so equality is forced.
  - The equality case is then to be excluded, or shown to give `p₂ = 0` or `p₄ = 0`.
- The interior-of-cone route does not apply, since `1 + x^6` lies on the boundary of the cone of sums of 6th powers. The Newton route does not use it.
- The equality case of Newton's inequality, with a root at infinity, is the step not yet checked.

**A2. Four points (data, no new statement).** A1 would not extend to four arbitrary points. The four points of the `N = 3` grid are a WITNESS configuration (`exists_nondisjoint_admissible_N3 3`). Which four-point sets force is not registered.

**Decision rule for A.**
- A1 proved: A1 is FORCED-UNIVERSAL. Then at `r = 3`:
  - every set of five pairwise non-proportional points forces;
  - some four-point set does not force (the `N = 3` grid);
  - the reported statement is: "at p = 6 the arbitrary-points threshold is 5", the least `n` such that every `n`-point set forces.
- A1-alt proved: A1 is REFUTED, and the configuration is reported.
- Neither proved: A1 is OPEN.

### B. The cells at r = 4, p = 8 (second priority)

For `N ∈ {4, 5, 6, 7}`, in the form of T2(ii):
```lean
theorem disjoint_of_admissible_face_p8_N4 {m : ℕ} (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 4 →
      ∑ i, ‖((encW 4 4 k : ℝ) : ℂ) * a i + ((encW 4 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0
```
`…_p8_N5`, `…_p8_N6` and `…_p8_N7` are the same, with `N = 5, 6, 7` in place of 4.

**Alternative form, per cell.** The WITNESS existence statement in the form of `exists_nondisjoint_admissible_N3`, at `r = 4`:
`∃ m, ∃ a b : Fin m → ℂ, (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧ h`.

**Computation.** The conic program gives maximum zero for each of `N = 4, 5, 6, 7`, with dual bounds that hold on the check grid, so the FORCED form is registered for each.
- Reverse Newton does not hold row by row at `r = 4`: for `q = 1 + x²` the middle coefficient of `q⁴` is nonzero while its neighbours vanish. So the A1 route does not carry over.
- No proof route is fixed.

**Decision rule for B.** Cells 1–3 at `r = 4` are WITNESS by T2(i) and the containment rule. Each cell `N = 4..7` is labelled FORCED, WITNESS or OPEN by the PLAN §7 labels. The verdict is generated as in PLAN §7, reporting the least FORCED cell:
- "p = 8: NOT-SHARP at N₀" if some cell `N₀ ≤ 7` is FORCED;
- SHARP if every cell `N ≤ 7` is WITNESS;
- otherwise OPEN.

No statement about growth in `r` is made, whatever the outcome.

**Stops.** S1–S7 of PLAN §9 apply. S4's bound is per statement. If A1 is not closed within that bound, A1 is reported OPEN, with the remaining step named.

### Outcome of A (after registration)

**A1: PROVED, so FORCED-UNIVERSAL by the registered rule.** `disjoint_of_admissible_five_points_p6` is proved with the registered statement unchanged. It depends only on `propext`, `Classical.choice` and `Quot.sound`. A1-alt is not attempted.

**Proof, as checked by the kernel.** Let `P = faceP 3 a b`.
1. *Roots.*
   - With no point at `t = 0`, the five ratios `s / t` are distinct real roots of `P`, and `deg P ≤ 6`.
   - With one such point, it gives the normalization of the first column, so `deg P ≤ 5`, and the other four ratios are distinct roots.
   - Either way, `P` has a set `S` of at least four distinct real roots, with `deg P ≤ |S| + 1`.
2. *Cases.* If `p₂ = 0` (`disjoint_of_coeff2`) or `p₄ = 0` (`disjoint_of_coeff4`), the supports are disjoint. Otherwise `p₂, p₄ > 0`, so `P ≠ 0`.
3. *P is real-rooted.* `P` factors as `∏_{x ∈ S}(X − x) · L` with `deg L ≤ 1`, so its roots counted with multiplicity fill its degree (`card_roots_eq_of_roots`).
4. *Q = P'' is real-rooted.* By Rolle's theorem with multiplicity (`card_roots_le_derivative`), the same holds for `P'` and for `Q = P''` (`card_roots_derivative_eq`). Here `deg Q ≤ 4`, `Q(0) = 2p₂ ≠ 0`, `Q'(0) = 6p₃` and `Q''(0)/2 = 12p₄`.
5. *Two distinct roots.* By Rolle's theorem on distinct roots (`card_roots_toFinset_le_derivative`), `Q` has at least `4 − 2 = 2` distinct roots.
6. *Strict Newton.* `newton_bottom_strict` applies to a real-rooted polynomial of degree at most 4 with nonzero constant term and two distinct roots. With `w = 1/root`, the identities `q₁ = −q₀ Σw` and `q₁² − 2q₀q₂ = q₀² Σw²` (`prod_coeff_invariants`) give
   ```
   3q₁² − 8q₀q₂ = q₀²(4Σw² − (Σw)²) > 0
   ```
   This is strict because `k Σw² − (Σw)² > 0` for `k ≤ 4` values that are not all equal (`card_mul_sum_sq_sub`). It reads `9p₃² > 16p₂p₄`.
7. *Contradiction.* That contradicts `faceP3_cs`, which gives `9p₃² ≤ 16p₂p₄`.

The proof uses the second derivative and Newton's inequality at the bottom coefficients. The route registered before the proof used the mixed derivative `∂_s²∂_t²` and named an equality case to check. The strict form above removes that equality case, including a zero at infinity.

**Reported statement.** This combines two kernel theorems, A1 and `exists_nonforcing_four_points_p6`, the latter built from `exists_nondisjoint_admissible_N3 3`; it is not a single kernel theorem:

> At p = 6 the arbitrary-points threshold is 5: every set of five pairwise non-proportional real points on `s^6 + t^6 = 1` forces disjoint supports, and the four points of the `N = 3` grid do not.

Six or more points force by restriction. The statement carries H0 and H1 and the point-normalization hypothesis, as T3(i) does.

**Exposed assumption.** The `p = 6` forcing does not depend on the counting grid. Given five real zeros, the face polynomial is real-rooted. Newton's inequality for real-rooted polynomials then bounds the middle coefficients from below, `9p₃² ≥ 16p₂p₄`, strictly when two roots of `P''` differ. The positive-semidefinite rows bound the same coefficients from above, `9p₃² ≤ 16p₂p₄` (`faceP3_cs`). The two bounds are incompatible unless a column pair is disjoint.

The upper bound at the middle index is specific to `r = 3`: at `r = 4`, the row `q = 1 + x²` violates the corresponding inequality (a paper computation, not kernel-checked). At `r = 4` the bound at index 3 holds (`faceP4_cs`, §10, Outcome of B). No statement is made about other `r`.

The guidance computation of §10 is not cited as support for this label.

### Outcome of B (after registration)

**Cells `N = 6, 7`: FORCED.** `disjoint_of_admissible_face_p8_N6` and `disjoint_of_admissible_face_p8_N7` are proved with the registered statements unchanged. Both depend only on `propext`, `Classical.choice` and `Quot.sound`. They are instances of `disjoint_of_admissible_face_p8_of_six_le`, which holds for every `N ≥ 6`.

**Proof, as checked by the kernel.** The registration's remark that the A1 route does not carry over holds at the middle index, where the row bound fails (a paper computation, not kernel-checked); at index 3 the route carries over. It is A1's route at index 3 instead of the middle index.
1. *Row bound.* For PSD rows, `8 a₂ a₄ − 5 a₃² = c₀² (4c₀c₂ − c₁²)(32c₁⁴ + 48c₀²c₂²) ≥ 0` (`row_quadratic_nonneg_r4`). Summed over rows, this gives `5 p₃² ≤ 8 p₂ p₄` (`faceP4_cs`).
2. *Disjoint case.* If `p₂ = 0`, the supports are disjoint (`disjoint_of_coeff2_r4`).
3. *Real-rootedness.* Otherwise `P` has the `N ≥ 6` distinct grid roots and `deg P ≤ 7`, so it is real-rooted. By Rolle, so is `Q = P''`, which has `deg Q ≤ 5` and at least two distinct roots.
4. *Strict Newton.* Newton's inequality at the bottom coefficients for degree at most 6 (`newton_bottom_strict_le 6`) gives `5 q₁² > 12 q₀ q₂`, that is `5 p₃² > 8 p₂ p₄`. This contradicts step 1.

**Cells `N = 4, 5`: FORCED.** `disjoint_of_admissible_face_p8_N4` and `disjoint_of_admissible_face_p8_N5` are proved with the registered statements unchanged. Both depend only on `propext`, `Classical.choice` and `Quot.sound`. They are instances of `disjoint_of_admissible_face_p8_of_pairs`. These cells have fewer than six grid roots, so `P` need not be real-rooted, and the route above does not apply to them. The proof uses a linear functional instead.

**Proof, as checked by the kernel.** Write row `i` as `q = c₀ + c₁x + c₂x²` with `c₀ = ‖bᵢ‖²`, `c₁ = 2 Re(aᵢ conj bᵢ)`, `c₂ = ‖aᵢ‖²`, so that `c₁² ≤ 4c₀c₂`, and let `a_j` be the coefficients of `q⁴`.
1. *Reciprocal pairs.* Each grid root `x = x_k`, `0 < k < N`, comes with the root `x⁻¹ = x_{N−k}` (`faceX_mul_symm`). The two root equations and the normalizations `Σ c₀⁴ = Σ c₂⁴ = 1` give `Σ_rows W(x) = 0`, where `W(x) = q(x)⁴ + q̃(x)⁴ − (1 + x⁸)(c₀⁴ + c₂⁴)` and `q̃` is the reversed quadratic. `W(x)/x⁴` is a combination of `a₂ + a₆`, `a₃ + a₅`, `a₄` and `a₁ + a₇` with coefficients that depend only on `u = x + x⁻¹`.
2. *Two pairs.* For two grid points `x_l < x_k ≤ 1`, with `u = x_k + x_k⁻¹ < v = x_l + x_l⁻¹`, the combination `W(x_k)(x_l + x_l⁷) − W(x_l)(x_k + x_k⁷)` eliminates `a₁ + a₇`. It equals `x_k⁴ x_l⁴ (v − u)` times
   ```
   V = (a₂ + a₆)(u²v² + uv − 2u² − 2v² + 6) + (a₃ + a₅) uv(u + v) + a₄ · 2(u² + uv + v² − 3)
   ```
   (`pairW_cross`). Summed over rows it vanishes.
3. *Row positivity.* For every positive-semidefinite row and `u, v ≥ 2`, `V ≥ 0`, and `V > 0` when `c₀c₂ > 0` (`pairV_nonneg`). With `p = √(c₀c₂)`, `w = |c₁|/2`, `d = p − w`, `z = c₀ + c₂ − 2p`, `e = u − 2` and `f = v − 2`, all nonnegative, `V` is at least a polynomial `pairT` in `e, f, w, d, z`. That polynomial equals `28w⁴ + 180d⁴ + 8d²(w − d)²` plus a polynomial with nonnegative coefficients (`pairT_sq`, `pairT_ge`).
4. *Conclusion.* Every row has `V = 0`, so `c₀c₂ = 0`, and the supports are disjoint. The cells use the pairs `k = 2, l = 1`: at `N = 4`, `x₂ = 1` and `x₁⁸ = 1/3`; at `N = 5`, `x₂⁸ = 2/3` and `x₁⁸ = 1/4`.

The route needs two grid points in `(0, 1]` with distinct `u`, that is two distinct reciprocal pairs, counting the midpoint `x = 1` as one. The `N = 3` grid has only one, which agrees with the WITNESS at cell 3.

**How the functional was found.** This was an exploratory floating-point computation. It is guidance, not evidence, and it is not committed. No label rests on it.
- *Dual search.* It searched for weights on the grid points that annihilate the coefficients 0, 1, 7 and 8 and are nonnegative on every row `q⁴`. At `N = 4` and `N = 5` the search found a symmetric choice with a positive margin on a sample of rows. At `N = 3` there is no such choice: the annihilation conditions leave only the zero weights.
- *Monotonicity.* For random rows it also showed that `(Σ_{j=2}^{6} a_j (y^j + y^{8−j}))/(y + y⁷)` decreases on `y ≥ 1`. The kernel proof's functional `V` is, up to a positive factor, minus the divided difference of this function in `u = y + y⁻¹`.

Because this computation found certificates and no counterexample, no witness search beyond it was run. The kernel proof decides both cells, so the WITNESS forms are false for them.

**Verdict for B (§10.B rule, least FORCED cell).**

> p = 8: NOT-SHARP at N₀ = 4 (least FORCED cell; cells 1–3 WITNESS, cells 4–7 FORCED, N ≥ 8 FORCED by T1).

The forcing threshold at `p = 8`, the least `N₀` such that every cell `N ≥ N₀` is FORCED, is therefore 4. Within the model, non-disjoint admissible pairs at `p = 8` exist exactly for `N ≤ 3`. That classification combines kernel theorems, with cell 1 by the §7 containment rule; it is not itself a single kernel theorem. No statement about growth in `r` is made.

Cells 4 and 5 are FORCED, so the §10.C consequences conditioned on their being OPEN or WITNESS do not arise: `N₀(8) = 4`, and the grids of cells 4 and 5 give no witness bearing on A3.

### C. Seven arbitrary points at p = 8 (registered after the B outcome)

This statement is registered before any proof work on it. It is named A3 because the name A2 is already used in §10.A for the four-point data item.

**A3. Seven arbitrary points (FORCED form).**
```lean
theorem disjoint_of_admissible_seven_points_p8 {m : ℕ} (a b : Fin m → ℂ)
    (pt : Fin 7 → ℝ × ℝ)
    (hon : ∀ j, (pt j).1 ^ (2 * 4) + (pt j).2 ^ (2 * 4) = 1)
    (hnp : ∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2)
    (h : ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1) :
    ∀ i, a i = 0 ∨ b i = 0
```
It carries the same hypotheses as A1: H0, H1 and the point-normalization hypothesis `h`, here at `r = 4`. The points may be signed. Eight or more points follow at once by restriction to seven of them, and are not registered separately.

**A3-alt. The alternative form (WITNESS), if A3 fails.**
```lean
theorem exists_nonforcing_seven_points_p8 :
    ∃ pt : Fin 7 → ℝ × ℝ,
      (∀ j, (pt j).1 ^ (2 * 4) + (pt j).2 ^ (2 * 4) = 1) ∧
      (∀ j k, j ≠ k → (pt j).1 * (pt k).2 ≠ (pt k).1 * (pt j).2) ∧
      ∃ (m : ℕ) (a b : Fin m → ℂ), (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
        ∀ j, ∑ i, ‖(((pt j).1 : ℝ) : ℂ) * a i + (((pt j).2 : ℝ) : ℂ) * b i‖ ^ (2 * 4) = 1
```

Both statements type-check against the module with a placeholder proof. That check is not committed.

**Why A3 is registered.** No computation was run for this statement. The intended route, which is not a result, is the route of the B cells applied to arbitrary points:
- Seven pairwise non-proportional real points give the face polynomial `P` a set `S` of distinct real roots with `deg P ≤ |S| + 1`. A point with `t = 0` lowers the degree by one and removes one root.
- `P` is then real-rooted, and so is `P''`.
- Strict Newton at the bottom coefficients (`newton_bottom_strict_le 6`) is to be set against `faceP4_cs`, with `p₂ = 0` handled by `disjoint_of_coeff2_r4`.

The steps not yet checked are the case with a point at `t = 0` and the count of distinct roots of `P''`.

**Decision rule for A3.** A label is issued only over green controls (K-mono, K-face, K-axioms), and neither the registered statements nor the module's existing theorems are changed.
- FORCED-UNIVERSAL if A3 is proved with the registered statement unchanged.
- REFUTED if A3-alt is proved, and the configuration is reported.
- Otherwise OPEN, with the remaining step named.

**Consequence for `N₀(8)`.**
- A3 does not change `N₀(8)` or the B verdict.
  - The `N = 6` grid has seven points, so A3 restricted to that grid gives cell 6 again, which is already FORCED.
  - The `N = 4` and `N = 5` grids have five and six points, so A3 decides neither cell.
  - While cells 4 and 5 are OPEN, `N₀(8)` stays in `{4, 5, 6}`.
- What A3 would decide is the arbitrary-points threshold at `p = 8`, the least `n` such that every set of `n` pairwise non-proportional points on `s⁸ + t⁸ = 1` forces. Proved, A3 would put it in `{5, 6, 7}`.
  - The upper bound 7 is A3.
  - The lower bound 5 is from the four points of the `N = 3` grid, which do not force (`exists_nondisjoint_admissible_N3 4`). That these points lie on `s⁸ + t⁸ = 1` and are pairwise non-proportional is an elementary check, not kernel-checked at `r = 4`.
- If A3 is proved and cell 5 is WITNESS, the six points of the `N = 5` grid do not force (given the elementary check that they lie on `s⁸ + t⁸ = 1` and are pairwise non-proportional), and that threshold is 7. If cell 4 were WITNESS, it would be at least 6.

These are consequences, not results. No statement about growth in `r` is made.

## 11. Stage report

Within the finite model, under H0 and H1 and each statement's normalization hypothesis, and with every hypothesis status unchanged (§5, §7):
- **Grid thresholds.** At `p = 4`, `p = 6` and `p = 8` the grid forcing threshold, the least `N₀` such that every cell `N ≥ N₀` is FORCED, is 4 (§3; §10, Outcome of B). Each is a combination of kernel theorems, with cell 1 by the §7 containment rule.
- **Arbitrary points at `p = 6`.** A1 and `exists_nonforcing_four_points_p6` give an arbitrary-points threshold of exactly 5 (§10, Outcome of A).
- **`p = 8` on the grid.** It is classified exactly: non-disjoint admissible pairs exist for `N ≤ 3` and for no `N ≥ 4`. Whether five or six arbitrary points force at `p = 8` is not decided.
- **A3.** It is registered (§10.C) and is not pursued, by owner decision (`amaybaum`, 2026-12-06, given in session; §12).
- **Cells `N = 4, 5` for every `r ≥ 2`.** Proved in the kernel by a reciprocal-pair functional (G4, G5), together with every `N ≥ 4` (GT): §16. The feasibility proposal is §12, the registration GENEXP-PLAN.md.

No statement about growth in `r` is made. H0–H3 and P6 stay open, obligation (a) is unchanged, and the deferrals and suspensions of PLAN §8 are preserved.

## 12. Feasibility proposal: general exponent theorem at N = 4, 5 (not authorized)

This is requested by owner decision (`amaybaum`, 2026-12-06T09:19Z, recorded at #914 comment 7455080431): "Prepare a short mathematical feasibility proposal for a general exponent theorem at N = 4 and 5." The same decision says: "No new proof investigation is authorized yet." This section is a proposal only. The paper checks it cites are cheap checks, not results.

**Target statement (proposed, not registered).** For every `r ≥ 2` and `N ∈ {4, 5}`, the face condition at `p = 2r` on the `N`-grid forces disjoint supports. With T1, this would decide cells 4 and 5, and their multiples, for every even `p ≥ 4`. It does not by itself answer T2(iii): cells `6 ≤ N < 2r` that are not multiples of 4 or 5 are not implied. The same pair route applies to every `N ≥ 4`, since each such grid has the reciprocal pairs `k = 1, 2` with `x₁ < x₂ ≤ 1`. Forcing at every `N ≥ 4`, with cells 1–3 WITNESS for every `r ≥ 2` (T2(i)), would make the grid threshold 4 for every even `p ≥ 4`.

**Exponent domain.**
- *In reach: `p = 2r`, `r ≥ 2`.* `r = 1` is excluded by K-quad.
- *Out of reach: odd integer and non-integer `p > 2`.* There the readout `Σ |q|^{p/2}` is not a polynomial in the input ratio, and every step of the route uses polynomial coefficients. T1's method does not extend to them either (§5). A different, analytic method would be needed, and none is proposed.

**Necessary hypotheses.** These are the hypotheses of the cells, unchanged:
- H0 at even `p`;
- H1;
- the normalization hypothesis `h`.

H2 and H3 enter only through the grid. The grid supplies:
- the two axis inputs, `k = 0, N`, which fix `Σ c₀^r = Σ c₂^r = 1`;
- the swap symmetry `k ↔ N − k`, which gives reciprocal pairs of roots (`faceX_mul_symm`);
- the count of distinct pairs: two at `N = 4, 5`, one at `N = 3`.

**Route and obstacle.**
- *What generalizes.* With `u = x + x⁻¹` and `T_k(u) = x^k + x^{−k}`, a reciprocal pair gives `Σ_rows Σ_{k=0}^{r−1} F_k T_k(u) = 0`, where `F_k = a_{r−k} + a_{r+k}`, with `F₀ = a_r` and `T₀ = 2`. Two pairs eliminate `F_{r−1}`. Forcing follows if, for every positive-semidefinite row with `c₀c₂ > 0`, the function `G(u) = Σ_{k<r−1} F_k T_k(u) / T_{r−1}(u)` is strictly decreasing on `u ≥ 2`. This is the structure of `pairV` at `r = 4`.
- *Why it might hold.* Each ratio `T_k / T_{r−1} = cosh(kτ)/cosh((r−1)τ)`, `k < r − 1`, decreases in `τ > 0`. So `G` decreases whenever every `F_k ≥ 0`.
- *The obstacle.* `F_k` with `r − k` odd collects odd-index coefficients, which change sign with `Re(a conj b)`. The kernel certificate at `r = 4` (`pairT_sq`) handles that sign for one `r` only. Neither it nor the index-3 bound, which holds at `r = 3, 4`, says anything about general `r`.
- *What a general proof needs.* A uniform bound of the sign-changing `F_k` by the nonnegative ones, for every `r`.

**Paper checks** (by hand, not kernel-checked):
- *`r = 2`.* `G = 2a₂/u`, and `a₂ ≥ 0`.
- *`r = 3`.* Here `F₀ = a₃` is sign-changing and `F₁ = a₂ + a₄`. The pair functional is `F₁(uv + 2) + 2F₀(u + v)`. Because `(u + v)/(uv + 2) ≤ 2/3` on `u, v ≥ 2`, it suffices that `3F₁ ≥ 4|F₀|`, that is `9σ(π + 4β²) ≥ 16|β|(2β² + 3π)`, with `σ ≥ 2√π ≥ 2|β|`. At the worst `σ` and `|β| = t√π` this reads `18 + 72t² − 48t − 32t³ ≥ 0` on `[0, 1]`, and the minimum is near 8 (hand evaluation at `t = 0.4, 0.5, 0.6, 0.75, 1`). This agrees with the kernel cells T2(ii).
- So the route holds at `r = 2, 3` on paper and at `r = 4` in the kernel. That is three cases, not evidence for general `r`.

**Potential counterexamples.**
- *Within the route.* Nothing in the record excludes failure at large `r`. The sign-changing `F_k` grow in number with `r`, and the decrease of the ratios `T_k/T_{r−1}` that offsets them weakens near `u = 2`.
- *The extremal rows.* The rows most likely to fail are rank-one rows at the worst sign (`c₁ = −2√(c₀c₂)`, so `q` has a positive double root). There `q^r` is a `2r`-th power with alternating coefficients. At `r = 4` the reviewer's exact spot checks found positive values there.
- *Failure of the route is not a witness.* Up to scale, the functional is the only one supported on the grid that annihilates the coefficients `0, 1, 2r − 1, 2r` (at `N = 5`, the only swap-symmetric one), provided those four conditions are independent. If it fails, conic duality suggests a witness, but the witness would still have to be exhibited exactly.
- *No small dimension count decides the question*, since the binding constraint is the cone of rows, not the number of free coefficients.

**Weakest sufficient conditions the argument uses** (an observation on the `r = 4` proof, not a kernel statement):
- normalization at the two axis inputs and at two swap orbits of real inputs with distinct `u`, one of which may be the diagonal point;
- the readout's power form at even `p`;
- linearity.

Equal spacing of the grid is not used. A swap-symmetric configuration with distinct `u` would do as well. This replaces the counting grid by a weaker symmetric configuration. It does not remove the symmetry, which arbitrary points lack; arbitrary points are A1's setting and are not addressed.

**Derivation from foundations, with the gap for each.** None of these is adopted:
- *H0, the even power readout.* No OI result on `main` sources a modulus-only power readout (§5, T5). The gap is the whole hypothesis.
- *H1, a linear action.* The native one-step maps are bijections, and on them the conclusion is trivial (K-mono). The gap is a non-permutation linear action on amplitudes.
- *The axis normalizations and the swap symmetry.*
  - The swap `k ↔ N − k` is the exchange of the two outcomes of a two-outcome count. It is the most plausible candidate for derivation from the counting structure itself.
  - The axis normalizations say that the all-on-one-outcome inputs read out as normalized.
  - Both inherit H2 and H3. The gap is W6 (BORN-MIX RESULT §5): that the readout of `Aψ` is the native counting pushforward. W6 is open.
- *P6.* Candidates only (BORN-MIX RESULT §4).

So a general theorem would sharpen the exclusion, but it would not move any of these hypotheses. The foundations question turns on W6 and H0, not on the exponent analysis.

**Scientific value.**
- *If proved.* It would replace three data points with one theorem: finite-input exclusion of overlapping supports at every even `p ≥ 4` with a carrier size of 4, independent of `p`. Extended to every `N ≥ 4`, it answers T2(iii) for even `p`.
- *If it fails.* A counterexample at some `r` would show that the threshold exceeds 4 at that `p`. That is also a finding.
- *Either way.* The result is an exclusion for even exponents only, under H0–H3, not a derivation of the Born rule, and it says nothing about odd or non-integer `p` (§6).

**Decision rule, fixed now for any later registration.**
- PROVED (FORCED for every `r ≥ 2` at `N = 4, 5`): cells 4 and 5 are FORCED for every `r ≥ 2`; T2(iii) is answered (threshold 4 for every even `p ≥ 4`) only when every `N ≥ 4` is FORCED.
- REFUTED: a kernel counterexample at some `r`, reported with `r` and the configuration.
- Otherwise OPEN, with the remaining step named.
- A proof for a further single `r` is not reported as a result of this target.

**Budget, if authorized.** About two sessions:
- one for a paper route to a uniform bound of the sign-changing `F_k`;
- one for its kernel proof, or for an exact counterexample search at bounded `r`, as controls only.

If no uniform bound is found within the first session, stop and report OPEN with the gap.

## 13. General exponent, session 1 (GENEXP-PLAN.md)

This section records session 1 of the plan in GENEXP-PLAN.md, accepted at `702d012e`. It is written in the order the plan fixes. Labels are generated by the decision rule of GENEXP-PLAN §4 over the controls it names. H0–H3 and P6 stay open, obligation (a) is unchanged, and the deferrals and suspensions of PLAN §8 are preserved.

### A. Literature (GENEXP-PLAN §8, Step 4)

Recorded before any closure attempt. Six web searches; none is a survey, and each result is read only as far as its abstract or excerpt.
- *Finite-sample and carrier-size forms of the even-`p` isometry theorem.* Query: "linear isometry ℓ_p even p, finite number of vectors determines disjoint supports, finite sample version". Returned the infinite-dimensional theory only: the characterization of ℓ_p isometries for `p ≠ 2` by disjointly supported columns (Lamperti 1958; restated in arXiv:2510.18780, appendix), disjointness preservation for `p ≠ 2` (arXiv:1508.04074, arXiv:1605.00641), and the failure of the Rudin–Plotkin extension theorem at even `p` (arXiv:math/9709214). No finite-input or carrier-size form was found.
- Query: "linear map preserving ℓ_p norm (p even, p > 2) on finitely many vectors forces monomial matrix, minimal number of test vectors". Returned parallel-pair and TEA-pair preservers (arXiv:2407.19276, already noted in GENEXP-PLAN §8) and related matrix-space preservers. No test-set count was found.
- *Reznick's memoir.* Query: "Reznick, Sums of even powers of real linear forms, memoir, binary forms identities". Confirms the memoir (Mem. AMS 96, no. 463, 1992), with a chapter on binary forms; its content on the identities in question was not reached. A further query on sums of `2r`-th powers of binary quadratic forms with reciprocal zeros returned Reznick, "Linearly dependent powers of binary quadratic forms" (arXiv:1903.11569, Pacific J. Math. 2019), which studies linear dependence of `d`-th powers of binary quadratics by trinomial expansion, and two papers on sums of powers of integers. None states a sign or positivity property of the pair combination of GENEXP-PLAN §2.
- *Lyubich–Vaserstein.* Query: "Lyubich Vaserstein, isometric embeddings between classical Banach spaces, cubature formulas, spherical designs". Confirms the paper (Geom. Dedicata 47, 1993, 327–362) and its equivalence of embeddings `ℓ_2^m → ℓ_q^n` with cubature formulas of index `q`; this concerns embeddings of Euclidean spaces, not forcing of disjoint supports by finitely many normalizations.
- *Monotone ratios of hyperbolic or Chebyshev polynomials.* Query: "monotonicity, ratio cosh(kt)/cosh(nt), Chebyshev polynomial ratio, decreasing sum with sign-changing coefficients". Returned Jameson's note on monotonic ratios (JIPAM), which proves that `Σ a_k f_k / f` is monotone when the `a_k` are nonnegative and each ratio `f_k/f` is monotone, and covers `cosh(px)/cosh(x)`. It does not treat sign-changing coefficients, which is the obstacle of GENEXP-PLAN §2 step 4.

Outcome: neither the uniform bound G-row nor the threshold statement GT was found in the sources reached. The nonnegative-coefficient case of the ratio monotonicity is known (Jameson). The phase-averaging identity used in §13.B step 2 is known: it is the cubature on the circle of index `2r` with `2r + 1` nodes (Reznick, Mem. AMS 463; Lyubich–Vaserstein). The sources owed under §8 stay owed. The first owed queries for Lemma L (§13.B step 5) are the monotone-ratio literature for quotients whose coefficients change sign: the monotone l'Hôpital rule and the Biernacki–Krzyż lemma (Anderson–Vamanamurthy–Vuorinen); criteria for quotients of power series whose coefficient ratio changes monotonicity (Z.-H. Yang and coauthors); and positivity of Chebyshev or Jacobi coefficient sums of Askey–Gasper type, for the coefficient signs of `L_r(1 + t)`.

### B. Paper route to G-row (GENEXP-PLAN §2, session 1)

This is a paper argument. It is not kernel-checked and is not a result. Notation is that of GENEXP-PLAN §2, with `n = r − 1`, `x = e^{−τ}` and `τ ≥ 0` for `0 < x ≤ 1`.

1. *Reduction to one function.* From `W_r(x)/x^r = Σ_{k<r} F_k T_k(u)` and `Σ_{k≤r} F_k T_k(u) = (q/x)^r + (q̃/x)^r`, the identity of §2 step 5 holds at every `r`, and G-row is equivalent, row by row, to `Φ` being nonincreasing on `τ ≥ 0`, strictly decreasing when `c₀c₂ > 0`.
2. *Phase averaging.* For real `x`, `q(x) = |aᵢx + bᵢ|²`. For complex `w` and `M = 2r + 1` equally spaced unit phases `ω_l`, `|w|^{2r} = (4^r / C(2r, r)) · (1/M) Σ_l (Re(w ω_l))^{2r}`. So `Φ` of a row is a positive multiple of the mean, over `l`, of `Φ` of the real rank-one rows `(t_l², 2s_l t_l, s_l²)`, with `s_l = Re(aᵢω_l)` and `t_l = Re(bᵢω_l)`. If `aᵢ, bᵢ ≠ 0`, then `s_l t_l ≠ 0` for some `l`, because each real part vanishes at no more than two of the `M ≥ 5` phases. It therefore suffices that, for real `s, t`, the real-row `Φ` is nonincreasing, and strictly decreasing when `st ≠ 0`. At `st = 0` it is identically 0.
3. *Real rows with `st > 0`.* Write `s = ρe^{μ/2}` and `t = ρe^{−μ/2}`. The numerator of `Φ` is `ρ^{2r}[2C(2r, r) + 4 Σ_{k=1}^{r−1} C(2r, r−k) cosh(kμ) cosh(kτ)]`. Every coefficient is positive, and each `cosh(kτ)/cosh(nτ)` with `k < n` is strictly decreasing on `τ > 0`. So `Φ` is strictly decreasing. This is the nonnegative-coefficient case of Jameson's ratio lemma (§13.A).
4. *Real rows with `st < 0`.* Write `s = ρe^{μ/2}` and `t = −ρe^{−μ/2}`, with `μ ≥ 0` by the swap symmetry. The numerator separates as `ρ^{2r}[f(α) + f(β)]`, with `f(w) = (2 sinh w)^{2r} − 2cosh(2rw)`, `α = (τ + μ)/2` and `β = (τ − μ)/2`. With `g = f/cosh(2nw)`, `Φ / (2ρ^{2r} cosh(nμ))` is the mean of `g(α)` and `g(|β|)` with weights `cosh(2nα)` and `cosh(2nβ)`. Differentiating in `τ` gives the following:
   - where `τ ≥ μ`, `Φ` decreases provided `g` is nonincreasing on `w ≥ 0` (not proved for general `r`; it follows from Lemma L);
   - where `τ < μ`, `|β|` decreases as `τ` grows, and `Φ` decreases provided `h(w) = −g′(w) cosh(2nw)` is nondecreasing on `w ≥ 0` (strictly increasing for the strict clause). Since `h(0) = 0`, this also gives the first condition.
5. *The remaining step (Lemma L).* With `z = 2w`, `C = cosh z`, `f_r(C) = 2^r (C − 1)^r − 2T_r(C)` and Chebyshev polynomials `T`, `U`, the condition of step 4 is that, for every `r ≥ 2`,
   `L_r(C) = n f_r′(C)(C² − 1) U_{n−1}(C) T_n(C) + n² f_r(C) − (f_r″(C)(C² − 1) + f_r′(C) C) T_n(C)²`
   is nonnegative on `C ≥ 1`, and positive on `C > 1`. Here `L_r(cosh z)` is `cosh²(nz)` times the derivative of `h` in `z`, up to a positive factor. Lemma L is not proved for general `r`. It is sufficient for G-row, not necessary: a failure of Lemma L at some `r` would close this route, not refute G-row.

Partial uniform facts (paper):
- `L_r(1) = 4r − 2`.
- In the Taylor expansion of `L_r(cosh z)` in `z`, the coefficients of order below `2r − 2` come from the `cosh(rz)` term alone. They are positive for every `r`, by Jensen's inequality for the two-point law on `{3r − 2, r − 2}` with weights `1/(2r)` and `(2r − 1)/(2r)`, whose second moment is `r²`.
- The coefficients of order `2r − 2` and above involve the binomial part, and no uniform bound for them was found.
- Two certificates that would have closed the lemma termwise fail at `r ≥ 3`. Some coefficients of the `cosh(mz)` expansion of `L_r(cosh z)` are negative, and so is a residue in the partial-fraction expansion of `Φ` over the roots of `T_n`.

### C. Guidance computation (not evidence)

An exploratory computation, not committed, was run as GENEXP-PLAN §6 allows. No label below rests on it.
- *Screen of G-row.* For `r = 2, …, 16`, it sampled rows (including rank-one rows at the worst sign `c₁ = −2√(c₀c₂)`) and points `τ ∈ (0, 10]`, in 50- and 60-digit arithmetic. It found no point at which `Φ` increases, so it found no violating row.
- *Identities.* The identities of steps 2 and 4 agreed to working precision on random rows.
- *Lemma L.* For `r = 2, …, 16`, exact integer arithmetic gave `L_r(1 + t)` with every coefficient in `t` nonnegative. The Taylor coefficients of `L_r(cosh z)` up to order 158 were nonnegative.

These are finitely many `r` and say nothing about general `r`. Because no violating row was found, the witness stop of GENEXP-PLAN §6 does not apply, and G-row-alt, G-alt and G-alt-T were not attempted.

### D. Controls (kernel)

Appended to `BornExpThreshold.lean` as a new section after line 2060; the diff from `702d012e` adds 147 lines and removes none. The recipe of GENEXP-PLAN §9 exits with no error, no warning, and no `sorry`, `admit` or `native_decide`. All 26 `#print axioms` lines read `[propext, Classical.choice, Quot.sound]`.

| Control | Kernel object | Status |
|-|-|-|
| C-fid, row form | `pairWr_four : pairWr 4 c0 c1 c2 x = pairW c0 c1 c2 x` | green; axioms `[propext, Classical.choice, Quot.sound]` |
| C-fid, cells | six `example`s: the G4 or G5 statement at `r = 2, 3, 4`, as an `Iff` against the propositions of `disjoint_of_admissible_face 2 4`, `… 2 5`, `_p6_N4`, `_p6_N5`, `_p8_N4`, `_p8_N5`, each side written out and proved by `norm_num` alone | green |
| C-fid, GT at `N = 4` | `example (r : ℕ)`: GT at `N = 4` against G4 | green |
| C-fid, GT at `r = 4` | `example (N) (hN6 : 6 ≤ N)`: GT at `r = 4` against `disjoint_of_admissible_face_p8_of_six_le` | green |
| C-fid, mutation | the `_p6_N4` example with its right side changed to the `N = 5` grid fails to compile (checked outside the module) | green: `norm_num` does not close a non-identical pair |
| K-face | `face_norm_left`, `face_norm_right` (existing, every `r ≠ 0`, `N ≠ 0`) | green; axioms `[propext, Classical.choice, Quot.sound]` |
| K-mono | `permPhase_face_admissible` (existing, every `r ≠ 0`, `N ≠ 0`) | green; axioms `[propext, Classical.choice, Quot.sound]` |
| K-axioms | `#print axioms` on `pairWr`, `pairWr_four`, `pairWr_cross_r1` | green: each `[propext, Classical.choice, Quot.sound]` |
| CC-quad | `example : ¬ (…)`: the G4 statement at `r = 1`, from `hadamard_face_admissible 4` and `hadamard_columns_overlap` | green |
| CC-row1 | `pairWr_cross_r1`: the cross combination is identically 0 at `r = 1` | green; axioms `[propext, Classical.choice, Quot.sound]` |
| CC-one-pair | `exists_nondisjoint_admissible_N3` (existing, every `r ≥ 2`) | green; axioms `[propext, Classical.choice, Quot.sound]` |

The registered targets of GENEXP-PLAN §3 are stated and proved in the final section of the module (§16).

### E. Labels (GENEXP-PLAN §4, over the green controls of §13.D)

| Statement | Label | Step that failed |
|-|-|-|
| G-row `pairWr_cross_pos` | PROVED (kernel), §16 | — |
| G-row-alt `exists_pairWr_cross_violation` | not attempted | no violating row (§13.C); witness stop not triggered |
| G-pairs `disjoint_of_admissible_face_of_pairs` | PROVED (kernel), §16 | — |
| G4 `disjoint_of_admissible_face_N4`, G5 `…_N5` | PROVED (kernel), §16 | — |
| GT `disjoint_of_admissible_face_four_le` | PROVED (kernel), §16 | — |
| G-alt, G-alt-T | not attempted | witness stop not triggered |
| S-orb `disjoint_of_two_swap_orbits` | not attempted | outside the A3 scope (AMENDMENT-1 §5; §16.D) |

The grid forcing threshold is 4 for every even `p ≥ 4` (§16.D), in agreement with the data of GENEXP-PLAN §1 (threshold 4 at `p = 4, 6, 8`). No statement about growth in `r` is made.

**Productivity test (§A.31, as fixed in GENEXP-PLAN §4).** Not a gem: neither G4 ∧ G5 nor GT, nor G-alt or G-alt-T, is proved. The controls are CONFIRMING.

The paper route of §13.B is not a kernel result, so it takes no label of the test. As an observation, it localizes the obstacle of GENEXP-PLAN §2 step 4 to one single-variable inequality in `r`, Lemma L. The `st > 0` rows are settled on paper by a nonnegative-coefficient argument. For the `st < 0` rows, both regions reduce to monotonicity of `g` or `h`, which follows from Lemma L and is not proved for general `r`. The exact checks of Lemma L for `r ≤ 16` are finitely many cases, and favourable cases at small `r` were also the situation of §12 before this session. They are not taken as evidence for general `r`.

### F. Stop, budget and checkpoints

**G-stop reached.** No uniform paper bound was found in session 1. G4, G5 and GT are reported OPEN with the gap named (Lemma L), and no kernel work on G-row, G-pairs, G4, G5 or GT starts. Session 2 is not entered: its gating condition, a uniform paper bound, is not met. Session 1 ends at the commit that adds this subsection. Its extent, by commit times, is 10:20:40 (the accepted plan's commit) to 10:37:50 on 2026-12-06. Reaching the G-stop is not evidence against G-row.

**Departure.** The controls were built in session 1, not session 2 as GENEXP-PLAN §6 lists them, because session 1 issued labels (OPEN) and the decision rule requires green controls first; the G-stop bars kernel work toward the targets, not target-independent controls.

| Property (GENEXP-PLAN §7) | Checkpoint result |
|-|-|
| Registered statements unchanged | no registered statement is added to the module; GENEXP-PLAN.md is not changed |
| No existing declaration changed | `git diff 702d012e` of the module: 147 lines added, 0 removed |
| Kernel results sound | recipe: no error, no `sorry`, every axiom line `[propext, Classical.choice, Quot.sound]` |
| Controls green before any label | §13.D precedes §13.E in this record and in the commit order |
| Guidance computation not cited as evidence | no label of §13.E cites §13.C |
| Budget respected | one session, 10:20:40 to 10:37:50 by commit times, ended at the G-stop (above) |
| Literature queries before any closure attempt | §13.A committed at `a1d4352ad`, before the paper route and before the module commit `d94972e4f` |
| At most one helper agent | no helper agent was used |
| S4 per statement | see below |
| S-orb only after GT | not attempted |
| Statuses unchanged | no diff under `papers/`, `book/` or other threads' files |

**S4 measurements.** These are wall-clock time and peak resident memory of `lake env lean` on the whole file.
- The module at `702d012e`: 1 min 17 s, 6.87 GB.
- The module with the new section: 49 s, 6.97 GB.
- A file containing only the module's two imports: 6 s, 6.31 GB.

Every check is far below 20 minutes. Read as raw peak resident memory, every check exceeds the 4 GB threshold, including the import-only file and the accepted base module. The excess is the memory-mapped Mathlib import. The memory attributable to the file, above the import-only baseline, is 0.56 GB for the base module and 0.66 GB with the new section. A separate measurement in another environment found the Mathlib import alone at about 3.3 GB resident, so the import baseline depends on the environment. Both measurements are recorded as measured. Read literally, the 4 GB limit cannot be met by any check of the recipe, the accepted base module included; independent review classes it as a defect of the plan. Before any further Lean work under GENEXP-PLAN or PLAN, the limit needs an owner-approved amendment (§A.50 item 5), and until then S4 read literally stops any further Lean work. This record does not settle the reading. No result of this session turns on it: under either reading the unit stopped at the G-stop.

H0–H3 and P6 stay open. Obligation (a) and its status are unchanged. Exclusion is kept distinct from derivation (§6), and no Born-rule or `p = 2` derivation is claimed. The deferrals and suspensions of PLAN §8 are preserved.

## 14. Lemma L, stage A1 (AMENDMENT-1.md)

This section records stage A1 of AMENDMENT-1.md, accepted at `e927e3b2` (#1797 comment 7456486077). It is written in the order the amendment fixes. Labels are generated by the decision rule of AMENDMENT-1 §6 over the controls of AMENDMENT-1 §4.

Scope is unchanged from AMENDMENT-1 §7:
- H0–H3 and P6 stay open.
- Obligation (a) is unchanged.
- The deferrals and suspensions of PLAN §8 are preserved.
- Of the three separate obligations (#914 comment 7456448380), only mathematical exclusion at even `p = 2r ≥ 4` is addressed. Nothing here bears on physical applicability or physical selection.

### A. L-lit (AMENDMENT-1 §3, recorded before any proof attempt)

There were nine web searches. Where a full text was reached, the depth read is stated.
1. *Anderson–Vamanamurthy–Vuorinen; Biernacki–Krzyż.*
   - **Query:** "monotone l'Hôpital rule, ratio of power series, monotonicity, Biernacki–Krzyż lemma".
   - **Sources reached:** the surveys of Anderson, Vamanamurthy and Vuorinen ("Topics in special functions", arXiv:0712.3856, arXiv:1209.1696; abstracts), which introduce the monotone l'Hôpital rule (1993); Pinelis's l'Hôpital-type rules (abstract).
   - **Mao–Tian, arXiv:2404.18168, read at the level of its statements.**
     - *Biernacki–Krzyż lemma:* if `b_k ≥ 0` (not all zero) and `a_k/b_k` increases, then `Σ a_k x^k / Σ b_k x^k` increases on `(0, R)`. No sign condition is placed on `a_k`.
     - *Yang's rule:* with `b_k > 0` and `a_k/b_k` changing monotonicity once, the ratio is monotone if and only if `H_{A,B}(R⁻) = (A′/B′)B − A` at `R⁻` has the right sign.
     - *Mao–Tian's rule:* the same question for two changes.
   - **What they do and do not decide:** these rules decide monotonicity of a quotient of power series. None states L-coef, L, L-tay or G-row.
2. *Z.-H. Yang and coauthors.*
   - **Query:** "monotonicity ratio of two power series, coefficient ratio changes monotonicity once, criterion".
   - **Sources reached:**
     - Yang–Chu–Wang, J. Math. Anal. Appl. 2015, "Monotonicity criterion for the quotient of power series with applications" (abstract: a necessary and sufficient condition through `H_{A,B}`);
     - Yang–Qian–Chu–Zhang (2017, abstract);
     - the rules as restated by Mao–Tian (item 1).
   - **Result:** none states the target statements.
3. *Askey–Gasper-type positivity.*
   - **Query:** "Askey Gasper positive sums of Jacobi polynomials, nonnegative coefficients, Chebyshev expansion positivity".
   - **Sources reached:** Askey, "Positive Jacobi polynomial sums" (Tôhoku 1972); Askey–Gasper, "Positive Jacobi polynomial sums II" (1976); results on the region of validity (Dimitrov–Merlo; Brown–Koumandos–Wang). All were read at abstract level.
   - **Result:** these give positivity of sums `Σ c_k P_k^{(α,β)}(x)` on `[−1, 1]`. The target concerns monomial coefficients of a polynomial in `t = C − 1` on `C ≥ 1`, outside `[−1, 1]`. No stated result implies L-coef.
   - **Follow-up query:** "nonnegative coefficients in t of a polynomial built from Chebyshev polynomials `T_n(1 + t)`". It returned Guyker (JIPAM, nonnegative Chebyshev expansions of orthogonal polynomials; abstract), Szwarc's recurrence criterion (as cited there), and work on the coefficients of `T_n` and gamma-positivity (arXiv:2106.12176, abstract). None treats a polynomial of the form of `L_r`.
4. *Reznick.*
   - **Query:** "Reznick, sums of even powers, binary forms, circle cubature, equally spaced points, Hilbert identity".
   - **Sources reached:** the memoir (Mem. AMS 96, no. 463, 1992; bibliographic record and contents), Nozaki–Sawa, "Remarks on Hilbert identities, isometric embeddings, and invariant cubature" (arXiv:1204.1779, abstract), and Reznick, "Linearly dependent powers of binary quadratic forms" (arXiv:1903.11569).
   - **Result:** the circle cubature used in §13.B step 2 is the classical one (§13.A). The memoir's binary-forms chapter was not reached in full text. No source states a sign property of the cross combination or of `L_r`.
5. *Lyubich–Vaserstein.*
   - **Query:** "Lyubich Vaserstein, finite dimensional ℓ_p isometry, even p, number of points".
   - **Sources reached:** Lyubich–Vaserstein (Geom. Dedicata 47, 1993; abstract): an isometric embedding `ℓ_p^m → ℓ_q^n` with finite `p, q > 1` forces `p = 2` and `q` even, and exists exactly for `n ≥ N(m, q)`. Lyubich, Proc. AMS 136 (2008), was reached as a record only. A further hit, "Restricted isometries in finite-dimensional ℓ^p-spaces" (arXiv:2610.32615; abstract), gives a Lamperti-type description of maps preserving the norm on all of a space, not on a finite set.
   - **Result:** no finite-sample forcing theorem was found.
6. *Monotone ratios with sign-changing coefficients (cosh form).*
   - **Query:** "monotonicity of ratio of hyperbolic cosine polynomial sum, alternating coefficients".
   - **Sources reached:** Chen–Yang–Zhou on ratio monotonicity of polynomials (nonnegative coefficients), and the Abel-summation reduction to partial-sum ratios (Jameson, §13.A).
   - **Result:** no sign-changing result was found.

Outcome:
- No source reached states, or evidently implies, L-coef, L, L-tay or G-row. Lemma L is not recorded as known.
- The applicable tool found is the Biernacki–Krzyż lemma, together with its refinements by Yang and coauthors and by Mao–Tian. They decide the monotonicity of a quotient of power series with positive denominator coefficients and numerator coefficients of either sign. This is the tool route R-ratio names.
- The S6 survey and the sources owed under §8 and §13.A stay owed. In particular, the full text of Reznick's memoir and of Lyubich–Vaserstein was not reached.

### B. L-coef: a paper proof

This is a paper proof, written for independent checking. It is not kernel-checked. Notation is that of AMENDMENT-1 §2: `r ≥ 2`, `n = r − 1`, `C = cosh z`, and `σ = 2 sinh(z/2)`. The proof works in `s = σ² = 2(C − 1) = 2t`. A coefficient in `s` is `2^i` times the coefficient in `t`, so nonnegativity in `s` is L-coef.

**Coefficients of `T_k` at `1 + s/2`.** By the standard expansion of `T_k(1 + x)`, `T_k(1 + s/2) = Σ_i γ_k(i) s^i`, where:
- `γ_k(0) = 1`;
- for `i ≥ 1`, `γ_k(i) = (k/(k + i)) C(k + i, 2i) = k² ∏_{l=1}^{i−1} (k² − l²) / (2i)!`;
- `γ_k(i)` is 0 for integers `0 ≤ k < i`;
- consecutive terms satisfy `γ_k(i + 1)/γ_k(i) = (k² − i²)/((2i + 1)(2i + 2))`.

**Step 1 (closed form).** Write `A(z) = cosh(nz) H_r(z)`, so that `L_r(cosh z) = A′(z) cosh(nz) − n A(z) sinh(nz)`.
1. From `f_r = σ^{2r} − 2cosh(rz) = Σ_{|m|≤n} (−1)^{r+m} C(2r, r+m) e^{mz}`, `A(z) = Σ_{s=1}^{2n−1} (−1)^{s+1} (2n − s) C(2r, s + 1) sinh(sz)`.
2. Summing that series by the binomial theorem gives `A = sinh((2n+1)z) + (2n+1) sinh z − σ^{2n+1} [cosh((n+½)z) + (2n+1) cosh((n−½)z)]`.
3. Product-to-sum formulas then give `L_r = D_P − σ^{2n} Q`, where:
   - `D_P = ((n+1)/2) T_{3n+1} + (1 + 2n − n²) T_{n+1} + ((2n+1)(n+1)/2) T_{n−1}`;
   - `Q = ((n+1)/2) T_{2n+1} + n(n+1) T_{2n} + ((2n+1)(n+1)/2) T_{2n−1} + (1 + 2n − n²) T_1 + (3n² + n)`;
   - all `T_k` are evaluated at `C`.

**Step 2 (coefficients).** Because `σ^{2n} = s^n`, the coefficient of `s^i` in `L_r` is `ℓ_i = Σ_k d_k γ_k(i) − Σ_k q_k γ_{k}(i − n)`. Here `d_k` and `q_k` are the coefficients of `T_k` in `D_P` and `Q`, and the second sum is absent for `i < n`.

**Step 3 (`i ≤ n − 1`).**
- The case `i = 0` is `ℓ_0 = L_r(1) = 4r − 2 > 0` (C-L1). For `1 ≤ i ≤ n − 1`:
- Write `p_i(x) = x ∏_{l=1}^{i−1} (x − l²)`, so that `γ_k(i) = p_i(k²)/(2i)!`.
- `p_i` is real-rooted with largest root `(i − 1)²`. All its derivatives are therefore positive beyond that root, and it is convex on `[(i−1)², ∞)`.
- For `n ≥ 3` the middle weight `1 + 2n − n²` is negative, and the node `(n+1)²` is a convex combination of `(3n+1)²` and `(n−1)²`, with weight `λ = 1/(2(n+1))` on the first. By convexity, `ℓ_i ≥ [(n+1)/2 − λ(n² − 2n − 1)] p_i((3n+1)²) + [(2n+1)(n+1)/2 − (1 − λ)(n² − 2n − 1)] p_i((n−1)²)` (up to the positive factor `1/(2i)!`).
- Both brackets are nonnegative. The first is, because `n² − 2n − 1 ≤ (n+1)²`. The second is, because `n² − 2n − 1 ≤ (2n+1)(n+1)/2`, with difference `(7n + 3)/2`. So `ℓ_i ≥ 0`.
- For `n ≤ 2` every weight is nonnegative.

**Step 4 (`i = n`).**
- `ℓ_n = (n + 1)[γ_{3n+1}(n)/2 − (n + 1)²]`.
- Let `G(n) = γ_{3n+1}(n) = (3n+1) C(4n+1, 2n)/(4n+1)`. Then `G(1) = 8 = 2·2²`, and `G(n+1)/G(n) = [(3n+4)(4n+1)/((4n+5)(3n+1))] · 2(4n+5)(4n+3)/((n+1)(2n+3))`. The first factor is at least `5/9`, because `(3n+4)/(3n+1) > 1` and `(4n+1)/(4n+5) ≥ 5/9` for `n ≥ 1`. So `G(n+1)/G(n) ≥ (5/9) · 2(4n+5)(4n+3)/((n+1)(2n+3)) > 9/4 ≥ (n+2)²/(n+1)²` for `n ≥ 1`.
- So `G(n) ≥ 2(n + 1)²` by induction, and `ℓ_n ≥ 0`, with equality only at `n = 1`.

**Step 5 (`i = n + j`, `1 ≤ j ≤ 2n + 1`).**
- For these `j`, the terms in `T_{n+1}` and `T_1` cancel at `j = 1`, and vanish at `j ≥ 2`. The terms in `T_{n−1}` and the constant vanish.
- So `ℓ_{n+j} = ((n+1)/2) γ_{3n+1}(n + j) (1 − F(j))`, with `F(j) = Φ_j B(j)`, where:
  - `Φ_j = (2n + j − 2)! (2n + 2j)! / ((3n + 1)(2j)! (4n + j)!)`;
  - `B(j) = (2n+1)(2n+j)(2n+j−1) + 4n²(2n+j−1)(2n+1−j) + (4n²−1)(2n+1−j)(2n−j)`.
- `F(2n) = 1` exactly, since `B(2n) = 4n(3n+1)(4n−1)`.
- `F(j + 1) ≥ F(j)` is equivalent to `M(n, j) = (2n+j−1)(2n+2j+1)(2n+2j+2) B(j+1) − (2j+1)(2j+2)(4n+j+1) B(j) ≥ 0`.
- With `j = 1 + a` and `2n = j + 1 + b`, which cover exactly `1 ≤ j ≤ 2n − 1`, `M` is a polynomial in `a, b` with every coefficient nonnegative. This is an identity of polynomials, expanded symbolically for indeterminate `a, b`.
- So `F` is nondecreasing on `1 ≤ j ≤ 2n`, `F(j) ≤ 1`, and `ℓ_{n+j} ≥ 0`.
- At `j = 2n` and `j = 2n + 1`, `ℓ_{n+j} = 0`, so `deg L_r = 3n − 1`.

**Step 6.** For `i ≥ 3n + 2`, every `γ` in Step 2 vanishes.

**Conclusion (paper).** Every coefficient of `L_r(1 + t)` is nonnegative for every `r ≥ 2`, so L-coef holds. With `L_r(1) = 4r − 2 > 0`, L follows.

**Checks made of this proof (guidance, not evidence for a label).**
- The coefficient formula of Step 2, including the Step 4 identity, was compared with the direct expansion of `L_r(1 + s/2)` in exact rational arithmetic for `r = 2, …, 13`, and agreed at every coefficient.
- The closed form of Step 1 was compared with the definition symbolically for `r = 2, …, 9`. The independent review (#1797 comment 7456769805) verified it for general `n`: the series for `A` by its generating function, `D_P` by product-to-sum, and `Q` by an expansion in exponentials of `z/2` with `n` indeterminate, whose residual is identically 0; it also checked the identity exactly, as polynomials over ℚ, for `r` up to 30.
- The Step 5 certificate, nonnegative coefficients in `a, b`, is a single symbolic computation, valid for all `n`.

**Skepticism (§A.31).** The favourable outcome invites three specific doubts.
1. *Step 1 for general `r`* is a hand derivation. The independent review checked it for general `n` (see the checks above). This is a paper and computer-algebra check, not a kernel result; it is the step a kernel proof must carry first.
2. *Step 3's convexity argument* needs the weights in their exact form. It uses `n² − 2n − 1 ≤ (n + 1)²` for the first bracket and `n² − 2n − 1 ≤ (2n+1)(n+1)/2` for the second, both of which hold for all `n`.
3. *Step 5's polynomial `M`* was expanded by a computer algebra system, not by hand. The independent review re-expanded it: total degree 7, 34 terms, every coefficient a positive integer. This too is a computer-algebra check, not a kernel result.

Neither the proof nor L-lit shows that the result is known. Novelty stays provisional (AMENDMENT-1 §6).

### C. Controls (AMENDMENT-1 §4, kernel)

The definitions `lemF`, `lemLOf` and `lemL` of AMENDMENT-1 §2 and the controls of §4 are added to `BornExpThreshold.lean` in a new section, `LemmaL`, after every existing declaration; no existing line changes. All are green:
- *C-L1:* `lemL_eval_one`, `(lemL r).eval 1 = 4 * r - 2` for every `r ≥ 2`, from `lemF_eval_one` (`f_r(1) = −2`) and `lemF_derivative_eval_one` (`f_r′(1) = −2r²`, through Mathlib's `derivative_T_eval_one`).
- *C-L2:* `lemL_two`, `lemL 2 = Polynomial.C 6`.
- *C-L3:* `lemL_three_comp`, the six coefficients stated in advance, through `lemL_three_poly` (`L_3` written in powers of `X − 1`) and `chebT_three` (`T_3 = 4X³ − 3X`, from Mathlib's `T_add_two`).
- *CC-dom:* `lemL_three_eval_neg_one`, `(lemL 3).eval (-1) = -170`.
- *CC-sign:* the two `example`s of §4 at `r = 2, 3`, through `lemLOf_neg` (`lemLOf r (-f) = -lemLOf r f`, for every `r` and `f`) and C-L1.
- *K-axioms:* every new `#print axioms` line lists exactly `propext`, `Classical.choice` and `Quot.sound`. The definitions `lemF`, `lemLOf`, `lemL` and the lemma `lemL_eq` carry axiom lines too; with them the module has 40 axiom lines, all within K-axioms (6.62 GB peak, 57 s). The file contains no `sorry`, `admit` or `native_decide`.
- *Inherited controls:* the controls of §13.D are unchanged.

**Elaboration-only change (AMENDMENT-1 §2).** With `open Polynomial Polynomial.Chebyshev`, the name `C` is ambiguous between the constant embedding `Polynomial.C` and Mathlib's Chebyshev family `Polynomial.Chebyshev.C`. The statements of C-L2 and C-L3 therefore write `Polynomial.C`, which is the constant polynomial the amendment means; and the section opens `Polynomial.Chebyshev` locally, inside `LemmaL`, rather than for the whole namespace. The mathematical content is unchanged.

**Resources (S4 as amended).** Baseline in this session, on this machine: the import-only file reached 6.48 GB in 4.5 s. The module with this section reached 7.13 GB in 43 s, 0.65 GB above the baseline. 35 axiom lines, all within K-axioms.

**End of stage A1.** A1 runs from `1616c53e` (L-lit, 11:20:16 UTC) to this commit. It ends with a paper proof of L-coef written in RESULT at `eaaffa37` (§14.B), which is the first entry condition of session A2 (AMENDMENT-1 §5). No refutation was found, so no refutation stop applies. R-ratio, R-tay and R-dual were not pursued: the L-coef route, first in the registered order, gave a paper proof, so the R-dual stop does not apply. The P-stop does not apply.

### D. Session A2 (kernel, Lemma L): partial

**Entry.** A2 is entered at the commit after `203764fb`, on the condition that A1 ended with a paper proof of L-coef written in RESULT at `eaaffa37` (AMENDMENT-1 §5). No citation and no refutation was the basis of entry.

**Proved in the kernel.** `lemL_pos_of_comp_coeff_nonneg`: for `r ≥ 2`, if every coefficient of `(lemL r).comp (X + 1)` is nonnegative, then `0 < (lemL r).eval c` for every real `c ≥ 1`. This is the implication from L-coef to L stated in AMENDMENT-1 §3, with C-L1 supplying `L_r(1) = 4r − 2`. It assumes L-coef as a hypothesis and proves neither L-coef nor L. Its axiom line is within K-axioms. The module with it reached 7.13 GB in 44 s, 0.65 GB above the baseline of §14.C; 36 axiom lines, all within K-axioms.

**Not proved in the kernel in A2; proved in §15.B.** `lemL_comp_coeff_nonneg`, and with it `lemL_pos`. In A2, the first step that is not formalized is Step 1 of §14.B, the closed form `L_r = D_P − (2(C − 1))^n Q` as an identity of polynomials for every `n`. What a kernel proof still needs, in order:
1. Step 1, for indeterminate `n`: for instance through `T_real_cosh` and `U_real_cosh`, the hyperbolic identity of §14.B Step 1 for every real `z`, and equality of polynomials that agree on `[1, ∞)`.
2. Step 2: the coefficients of `T_k(1 + t)`. Mathlib's `iterate_derivative_T_eval_one_eq_div` gives the derivatives of `T_k` at 1, from which `γ_k(i)` follows through Taylor's formula.
3. Steps 3–5: the convexity bound for `i ≤ n − 1`, the induction for `G(n)`, and the monotonicity of `F` through the certificate `M(a, b)`.

None of these was attempted in the kernel in this session. A2 pauses here with this partial state.

### E. Labels (AMENDMENT-1 §6, over the green controls of §14.C)

| Target | Status |
|-|-|
| L-lit | recorded (§14.A); no source states or implies L-coef, L, L-tay or G-row |
| L-coef (`lemL_comp_coeff_nonneg`) | proved on paper (§14.B); PROVED (kernel), §15 |
| L (`lemL_pos`) | proved on paper, from L-coef and C-L1; PROVED (kernel), §15 |
| L-tay | not attempted |
| `exists_lemL_neg`, `exists_lemL_lt_zero`, `exists_lemL_comp_coeff_neg` | not proved |
| G-row, G-pairs, G4, G5, GT | PROVED (kernel), §16, labelled by GENEXP-PLAN §4 unchanged |

No label cites a computation outside the kernel. The guidance computations of §14.B are not evidence for any of them.

**Productivity (§A.31).** L-coef proved on paper for every `r ≥ 2`, with L-lit finding no prior statement that implies it, meets the gem criterion of AMENDMENT-1 §6. The paper proof has had an independent review, which found it valid for every `r ≥ 2` (#1797 comment 7456769805). The classification stays provisional because the queries that L-lit could not complete (§14.A: Reznick's memoir and the Lyubich–Vaserstein paper read only in part) stay owed. The kernel reduction `lemL_pos_of_comp_coeff_nonneg` is ELABORATING. The controls of §14.C are CONFIRMING.

**Skepticism applied to the favourable outcome.** The paper result is the favourable branch, so it is held to the doubts of §14.B: Step 1 for general `r`, the exact weights of Step 3, and the machine expansion of `M`. The kernel status records only what is kernel-checked: the controls and the reduction. Lemma L remains a paper result until `lemL_pos` is proved.

### F. Stop and scope

**Stop reached.** The coordinator's instruction for this continuation is to stop at the Lemma L verdict. The verdict reached is: proved on paper, OPEN in the kernel. Session A3 is not entered: its condition, `lemL_pos` proved in the kernel, is not met, and the owner has not been told that A3 is reached. No kernel work toward G-row, G-pairs, G4, G5 or GT was done. Of the budget of three sessions, A1 and A2 have been used. Continuing A2 in the remaining session, the kernel steps listed in §14.D, is a decision for the owner.

**Commits.** A1: `1616c53e` (11:20:16 UTC), `eaaffa37` (11:25:47 UTC), `203764fb` (11:33:12 UTC). A2: this commit.

**Scope.** The results of this section are polynomial statements and a conditional reduction. They are conditional, finite-model mathematics only:
- H0–H3 and P6 stay open.
- No growth-in-`r` claim is made beyond the registered polynomial statements.
- Exclusion is kept distinct from derivation.
- No physical derivation of the Born rule is claimed.
- Physical applicability and physical selection (#914 comment 7456448380) are not addressed.

**Assumptions of the statements.** The Lemma L statements of this section (`lemF`, `lemLOf`, `lemL`, the controls and `lemL_pos_of_comp_coeff_nonneg`) are statements about `ℝ[X]` alone: they assume no amplitude representation, no linear action, no normalization and no nonmonomial mixing. The registered statements G4, G5 and GT assume complex amplitude columns `a b : Fin m → ℂ`, a linear action through the face form `encW r N k * a i + encW r N (N - k) * b i`, and the normalization hypothesis `h`. They also assume the even power readout `‖·‖ ^ (2 * r)` (H0) and the counting-grid inputs `encW r N k` (H2 and H3, through the grid). They do not assume nonmonomial mixing; their conclusion excludes it. The bridge from Lemma L to G-row (§13.B) uses the positive-semidefinite row structure that amplitudes give.

## 15. Lemma L, session 3 (A2 continued)

This section records the third and last budgeted session of AMENDMENT-1. The owner approved it after the independent review of §14 (#1797 comment 7456769805) accepted the paper proof of L-coef for every `r ≥ 2`. Its object is to prove `lemL_comp_coeff_nonneg`, and with it `lemL_pos`, in the kernel. The scope and stops of AMENDMENT-1 apply unchanged:
- session A3 is not entered;
- no kernel work toward G-row, G-pairs, G4, G5 or GT is done.

### A. Owed literature (recorded before any novelty claim)

There were five web searches and three fetches.
1. *Reznick's memoir* (Mem. AMS 96, no. 463, 1992).
   - **Full text:** not reached. The search found only the bibliographic record (doi 10.1090/memo/0463) and library records.
   - **Read in full:** Reznick's 2011 lecture "Some non-minimal canonical representations of forms as a sum of powers". It concerns canonical representations of forms as sums of powers of linear forms, and states nothing about Chebyshev coefficient signs.
2. *Lyubich–Vaserstein* (Geom. Dedicata 47, 1993, 327–362).
   - **Full text:** not reached. The publisher page requires authentication.
   - **Read in full:** Nozaki–Sawa, arXiv:1204.1779. It restates the equivalence of isometric embeddings `ℓ_2^m → ℓ_q^n`, Hilbert identities and cubature (its Theorem 2.1), with the Sobolev theorem, Bajnok's theorem and constructions of index-4 and index-6 cubature.
   - **Result:** neither source states a finite-sample forcing theorem, or a sign property of a Chebyshev combination.
3. *S6 survey* (PLAN §9 S6): finite-sample and design-type versions of the Banach–Lamperti and Aaronson arguments.
   - **Queries:**
     - "linear map preserving p-norm of finitely many vectors implies isometry, even p, disjoint supports, finite set, Lamperti theorem finite version";
     - "Aaronson 'Is quantum mechanics an island in theoryspace' p-norm generalization, finite number of states".
   - **Sources reached:**
     - Aaronson, quant-ph/0401062 (already cited);
     - arXiv:2610.32615 (restricted isometries for `p ≠ 2`, on all vectors; abstract, as in §14.A);
     - Li–Tsai–Wang–Wong, arXiv:2407.19276 (preservers of parallel pairs; abstract);
     - surveys of Lamperti-type theorems (abstracts).
   - **Result:** none states that norm preservation on a finite set of nonnegative inputs forces disjoint supports.
4. *Chebyshev Taylor positivity.*
   - **Query:** "Taylor coefficients of polynomial in Chebyshev polynomials `T_n(1+t)` nonnegative".
   - **Sources reached:**
     - Guyker, JIPAM (nonnegative Chebyshev connection coefficients; abstract);
     - Rivin, math/9911076 and math/0301241 (nonnegative coefficients of symmetrized Chebyshev Laurent polynomials; abstracts);
     - Taylor positivity of Ehrhart polynomials, arXiv:2609.03327 (abstract).
   - **Result:** none treats a polynomial of the form of `L_r`.

**Outcome.** No source reached states, or evidently implies, L-coef, L, L-tay or G-row. The full texts of Reznick's memoir and of Lyubich–Vaserstein were not reached in this search. The later independent check of §16.G read part of the memoir; its coverage bounds every novelty statement.

**Precedents for the threshold theorems (statement level).** Two classical results are precedents for G4, G5 and GT, not for Lemma L. Neither states or implies L-coef, L or G-row: those are sign statements about one polynomial in one variable, and neither source contains a polynomial of that form.
1. *Banach; Lamperti (Pacific J. Math. 8, 1958).* Read at statement level, as restated by Cambern (Pacific J. Math. 55, 1974, full text).
   - **What it proves:** on a finite measure space, for `1 ≤ p < ∞` with `p ≠ 2`, a linear isometry of `L^p` onto itself has the form `f ↦ h · Φ(f)`, with `Φ` induced by a regular set isomorphism. Such a map sends functions of disjoint support to functions of disjoint support. Lamperti also describes the isometries into `L^p`.
   - **Hypotheses:** the norm is preserved on every vector of the space.
   - **How G4, G5 and GT differ:** they assume normalization only on the finite counting-grid inputs (H2, H3) at even `p = 2r`. They conclude disjoint supports of the two columns from those finitely many conditions.
2. *Aaronson, quant-ph/0401062, "Is quantum mechanics an island in theoryspace?"* Abstract read, and §2 read first-hand at plan stage (PLAN §2).
   - **What it proves:** for `p ≠ 1, 2`, a linear map preserving the `p`-norm on all vectors is a generalized permutation (monomial) matrix. So `p`-norms with `p ≠ 2` admit no nontrivial norm-preserving linear maps in that setting.
   - **Proof structure:** for even `p` the proof is a formal polynomial identity, and finitely many inputs determine it; T1 records this as known.
   - **Hypotheses:** preservation on every vector.
   - **How G4, G5 and GT differ:** as for item 1, they assume normalization only on the finite grid preparations at even `p = 2r`, with a stated bound on the grid size.

Reznick's memoir and Lyubich–Vaserstein concern cubature formulas, designs and isometric embeddings `ℓ_2^m → ℓ_q^n`. Their full texts were not read. Their published statements, as restated by Nozaki–Sawa, do not state or imply L-coef, L or G-row. Novelty is claimed only as §16.G allows.

### B. Kernel proof of L-coef and Lemma L

A new section, `LemmaLKernel`, is added to `BornExpThreshold.lean` after every existing declaration; no existing line changes. It proves the two registered statements of AMENDMENT-1 §3, unchanged:
- `lemL_comp_coeff_nonneg (r : ℕ) (hr : 2 ≤ r) (j : ℕ) : 0 ≤ ((lemL r).comp (X + 1)).coeff j`;
- `lemL_pos (r : ℕ) (hr : 2 ≤ r) (c : ℝ) (hc : 1 ≤ c) : 0 < (lemL r).eval c`, from the first through `lemL_pos_of_comp_coeff_nonneg` (§14.D).

**How each step of §14.B is carried.** Throughout, `r = m + 2` and `n = m + 1`.
- *Step 1.* `lemL_closed` proves `2 L_r = 2 D_P − (2(X − 1))^n · 2Q` for every `m`, with `lemDP` and `lemQ` the doubled `D_P` and `Q`. Its inputs are:
  - the derivatives of `f_r` (`lemF_derivative`), and Mathlib's Chebyshev differential equation `one_sub_X_sq_mul_derivative_derivative_T_eq_poly_in_T` (`lemF_ode`);
  - Mathlib's `T_mul_T`;
  - the product formula `sq_sub_one_mul_U_mul_U`, `2(X² − 1) U_a U_b = T_{a+b+2} − T_{a−b}`, proved here by induction on `b`.

  The proof is one linear combination of nine product identities. It uses no hyperbolic functions.
- *Step 2.* `coeff_T_comp` proves that the coefficient of `t^i` in `T_k(1 + t)` is `pd (k²) i = ∏_{l<i} (k² − l²)/((2l + 1)(l + 1))`. It uses Taylor's formula and Mathlib's `iterate_derivative_T_eval_one_eq_div`. `lemL_coeff` writes every coefficient of `2 L_r(1 + t)` in these terms.
- *Step 3* (`i ≤ n − 1`).
  - `pd_conv` proves, by induction on `i`, three-point convexity, monotonicity and nonnegativity of `x ↦ pd x i` to the right of its roots.
  - This replaces the real-rootedness argument of §14.B by a direct induction. The bound it gives is the same, `2(n + 1) p_i((n+1)²) ≤ p_i((3n+1)²) + (2n + 1) p_i((n−1)²)`.
- *Step 4* (`i = n`).
  - `pd_step4` proves `pd ((3n+1)²) n ≥ 2^(n+1) (n + 1)²`. Each factor with `l ≥ 1` is at least 2, and the factor with `l = 0` is `(3n+1)² ≥ 4(n+1)²`.
  - This is a shorter route than the ratio induction for `G(n)` in §14.B, to the same inequality.
  - The value `pd ((n+1)²) n = (n + 1) 2^n` (`pd_self_pred`) comes from Mathlib's `leadingCoeff_T`.
- *Step 5* (`i = n + j`).
  - `pd_cross` relates the coefficients of `T_{k+1}` and `T_k`. It gives `c(2n+1, j)` and `c(2n−1, j)` in terms of `c(2n, j)`, which yields `B(j)`.
  - `lemM_nonneg` proves the certificate. With `j = a + 1` and `2n = a + b + 2`, `M/2` expands (`ring_nf`) into a polynomial in `a, b ≥ 0` whose coefficients `positivity` certifies nonnegative. The computer-algebra step of §14.B is thus kernel-checked.
  - `lemK_step` and `lemK` prove `2^n B(j) c(2n, j) ≤ 2n(2n + 1 − j)(2n + j − 1) c(3n+1, n+j)` for `1 ≤ j ≤ 2n`, by downward induction from the equality at `j = 2n`. This is the form `F(j) ≤ F(2n) = 1` of §14.B, without division.
  - The endpoint values `c(k, k) = 2^(k−1)` and `c(k, k − 1) = k 2^(k−1)` come from `leadingCoeff_T`.
- *Steps 5 (`j = 2n + 1`) and 6.* These are the exact vanishing `pd_nat_eq_zero` and the endpoint values.

**Checks.** The recipe of GENEXP-PLAN §9 was run on the module.
- Exit 0, with no error and no warning.
- There is no `sorry`, `admit` or `native_decide` in the file.
- There are 74 `#print axioms` lines, every one exactly `[propext, Classical.choice, Quot.sound]`. They include `lemL_closed`, `lemL_comp_coeff_nonneg` and `lemL_pos`.
- Resources (S4 as amended), on the same machine in this session:
  - the import-only baseline reached 6.43 GB in 4.9 s;
  - the module reached 7.22 GB in 60 s, which is 0.78 GB above the baseline.
- The controls of §14.C and §13.D are unchanged and green.

### C. Labels (AMENDMENT-1 §6, over the green controls of §14.C)

| Target | Status |
|-|-|
| L-coef (`lemL_comp_coeff_nonneg`) | PROVED (kernel), for every `r ≥ 2` |
| L (`lemL_pos`) | PROVED (kernel), for every `r ≥ 2` and real `C ≥ 1` |
| L-tay | not attempted |
| `exists_lemL_neg`, `exists_lemL_lt_zero`, `exists_lemL_comp_coeff_neg` | not proved; each contradicts a kernel theorem above |
| G-row, G-pairs, G4, G5, GT | PROVED (kernel), §16, labelled by GENEXP-PLAN §4 unchanged |

**Productivity (§A.31).** L-coef and L are proved in the kernel for every `r ≥ 2`, and no source reached states or implies them (§15.A). This meets the gem criterion of AMENDMENT-1 §6. Novelty of L-coef is provisional, within the coverage of §16.G.

**Skepticism applied to the favourable outcome.**
- The kernel statements are the registered ones, verbatim.
- `lemL` is the definition of AMENDMENT-1 §2, already pinned by C-L1, C-L2, C-L3 and CC-dom.
- CC-sign shows that the conclusion depends on the sign of `f_r`, so it is not vacuous.
- The closed form, the coefficient formula and the certificate, the three steps §14.B flagged, are now kernel-checked rather than checked by computer algebra.
- Lemma L alone does not give G-row, G4, G5 or GT: they need the reduction of §13.B, formalized in §16.A.

### D. Stop and scope

**Stop reached.** `lemL_pos` is proved in the kernel with K-axioms green. As AMENDMENT-1 §5 and the coordinator's instruction require, the unit stops here. Session A3 is not entered, and the owner is to be told that its entry condition is met. No kernel work toward G-row, G-pairs, G4, G5 or GT was done. All three budgeted sessions are now used.

**Scope.** These are polynomial statements about `ℝ[X]`. They are conditional, finite-model mathematics only:
- H0–H3 and P6 stay open.
- No growth-in-`r` claim is made beyond Lemma L itself.
- Exclusion is kept distinct from derivation.
- No physical derivation of the Born rule is claimed.
- Physical applicability and physical selection (#914 comment 7456448380) are not addressed.

## 16. Stage A3: G-row, G-pairs, G4, G5 and GT (AMENDMENT-1 §5)

The owner authorized stage A3 at #914 comment 7457117734, after its entry condition was met at `677275b4a` (`lemL_pos` proved in the kernel, K-axioms green). The scope is that of AMENDMENT-1 §5: the reduction of §13.B toward `pairWr_cross_pos`, then G-pairs, G4, G5 and GT, in that order, with the statements of GENEXP-PLAN §3 unchanged. This section records the first session of A3, one writer and no helper agent.

### A. Kernel proof of G-row (`pairWr_cross_pos`)

A new section is appended to `BornExpThreshold.lean` after every existing declaration; no existing line changes. Throughout, `r = m + 2` and `n = r − 1`. The steps of §13.B are carried as follows.
1. *Real rank-one rows.* `pairWr_real` writes the row `(t², 2st, s²)` as `(sx + t)^{2r} + (tx + s)^{2r} − (1 + x^{2r})(t^{2r} + s^{2r})`.
2. *Rows with `st ≥ 0`* (§13.B step 3). `realRow_expand` expands the row binomially, with coefficients `rowB`; the terms `x` and `x^{2r−1}` cancel in the cross combination. `realRow_cross` pairs the coefficient of `x^{i+1}` with that of `x^{2r−1−i}`, which is equal (`rowB_reflect`). The cross combination becomes `½ Σ_i rowB_i · xy · [(x^i − y^i)(1 − (xy)^{c}) + (x^c − y^c)(1 − (xy)^i)]`, with `c = 2r − 2 − i` (`pair_ident`). Every factor is nonnegative for `0 < y < x ≤ 1` and `s, t ≥ 0`, and the term `i = 1` is positive when `st > 0` and `r ≥ 2` (`realRow_cross_of_nonneg`). This is an algebraic identity in place of the ratio monotonicity of §13.B step 3; the two give the same conclusion.
3. *Rows with `st < 0`* (§13.B step 4). The hyperbolic functions are those of §13.B:
   - `hypF m w = f_r(cosh 2w)`, `hypD m w = T_n(cosh 2w) = cosh(2nw)`, `hypG = hypF / hypD`;
   - `hypH m w = 2 sinh(2w) P_r(cosh 2w) / hypD m w`, with `lemP m = n f_r U_{n−1} − f_r′ T_n`.

   `hasDerivAt_hypG` gives `hypG′ = −hypH / hypD`. `lemL_eq_P` proves the polynomial identity `L_r = X P_r T_n + (X² − 1)(P_r′ T_n − n P_r U_{n−1})`, from Mathlib's Chebyshev differential equation and the identity `T_n² − (X² − 1) U_{n−1}² = 1` (`T_pell`). With it, `hasDerivAt_hypH` gives `hypH′(w) = 4 L_r(cosh 2w) / cosh²(2nw)`. Since `cosh 2w ≥ 1`, `lemL_pos` makes `hypH` strictly increasing on all of ℝ (`hypH_strictMono`). `hypH` is odd and vanishes at 0, so `hypG` is even and nonincreasing on `w ≥ 0` (`hypG_antitoneOn`, `hypG_le_of_abs_le`).

   `hypPsi m μ τ = (hypF m α + hypF m β) / cosh(nτ)`, with `α = (τ + μ)/2` and `β = (τ − μ)/2`. `hasDerivAt_hypPsi` computes its derivative in `τ` as `[n sinh(nμ)(hypG α − hypG β) − ½ cosh(nτ)(hypH α + hypH β)] / cosh²(nτ)`. For `τ > 0` the first term is at most 0 whatever the sign of `μ`, and the second is negative because `α > −β`. So `hypPsi` is strictly decreasing on `τ ≥ 0` (`hypPsi_strictAntiOn`). This differentiates `Φ` directly, in place of the weighted-mean form of §13.B step 4, and needs no reduction to `μ ≥ 0`.

   `realRow_neg_phi` identifies the row with this function. For `s = ρp`, `t = −ρ/p` and `0 < x`, the row value equals `(ρ^{2r}/2) · hypPsi m (2 log p) (−log x) · (x + x^{2r−1})`. Its proof writes everything in `q = exp(−log x / 2)`, `p` and `ρ` (`hypF_exp`, `bridge_alg`). `realRow_cross_neg` concludes that the cross combination is positive for `s > 0 > t`, and `realRow_cross_pos` assembles all real rows: nonnegative always, positive when `st ≠ 0`.
4. *Phase averaging* (§13.B step 2). `cubature` proves `Σ_{l ≤ 2r} (Re(w ζ^l))^{2r} = (2r + 1) C(2r, r) 4^{−r} |w|^{2r}` for every primitive `(2r + 1)`-th root of unity `ζ`. It is the known cubature on the circle (§13.A). `exists_amp` writes a row with `c₀, c₂ ≥ 0` and `c₁² ≤ 4c₀c₂` as `(|b|², 2 Re(a b̄), |a|²)`. `pairWr_phase_avg` then makes `pairWr` of that row a positive multiple of the sum of `pairWr` over the real rows `(t_l², 2 s_l t_l, s_l²)`, with `s_l = Re(a ζ^l)` and `t_l = Re(b ζ^l)`. For the strict clause, `re_zero_unique` shows that `Re(a ζ^l)` vanishes for at most one `l` when `a ≠ 0`, because `2r + 1` is odd. `exists_good_node` then finds an `l` with `s_l t_l ≠ 0` when `a, b ≠ 0`.
5. `pairWr_cross_pos` combines steps 1–4.

### B. G-pairs, GT, G4 and G5

- `disjoint_of_admissible_face_of_pairs` (G-pairs) follows the proof of `disjoint_of_admissible_face_p8_of_pairs` with `2r` in place of 8. Each grid root and its reciprocal give `Σ_i pairWr r (c₀ᵢ, c₁ᵢ, c₂ᵢ) (x_j) = 0`, by `faceP_root`, `faceX_mul_symm`, `face_norm_left` and `face_norm_right`. The cross combination of two such roots is then a sum of terms that G-row makes nonnegative and that add to zero. The strict clause of G-row gives `c₀ᵢ c₂ᵢ = 0` on every row.
- `disjoint_of_admissible_face_four_le` (GT) applies G-pairs to the grid points `k = ⌊N/2⌋` and `l = k − 1`. They are interior points for `N ≥ 4`, `faceX` increases along the grid (`faceX_lt_faceX`), and `faceX r N k ≤ 1` since `2k ≤ N` (`faceX_le_one`).
- `disjoint_of_admissible_face_N4` and `_N5` (G4, G5) are GT at `N = 4` and `N = 5`.

### C. Checks

- **Statement fidelity.** The text of each of `pairWr_cross_pos`, `disjoint_of_admissible_face_of_pairs`, `disjoint_of_admissible_face_N4`, `_N5` and `disjoint_of_admissible_face_four_le` in the module, from `theorem` to `:=`, is byte-identical to its block in GENEXP-PLAN §3. For `_N5` the block is that of `_N4` with 5 in place of 4, as §3 states.
- **Recipe.** The recipe of GENEXP-PLAN §9 was run on the module. It exits with no error and no warning. The only message is an existing information line from a `ring` in the T1 section, which this stage does not touch. There is no `sorry`, `admit` or `native_decide` in the file.
- **Axioms.** There are 129 `#print axioms` lines: the 74 earlier ones and 55 for the new declarations. Every one is exactly `[propext, Classical.choice, Quot.sound]`.
- **Diff.** The diff of `BornExpThreshold.lean` from `677275b4a` adds 946 lines and removes none. One later edit departs from the added-lines-only checkpoint of GENEXP-PLAN §7: the doc comment that opens the general-exponent section is corrected in place to give the current status, with no declaration changed. The departure is by owner decision, recorded on #914 by the coordinator.
- **Resources** (S4 as amended), on the same machine in this session:
  - the import-only baseline reached 6.43 GB in 5.2 s;
  - the module reached 7.31 GB in 63 s, which is 0.88 GB above the baseline.
- **Controls.** The controls and countercontrols of §13.D and §14.C are unchanged and green: C-fid, K-face, K-mono, K-axioms, CC-quad, CC-row1 and CC-one-pair.

### D. Labels (GENEXP-PLAN §4, over the green controls of §13.D)

| Statement | Label |
|-|-|
| G-row `pairWr_cross_pos` | PROVED (kernel), every `r ≥ 2` |
| G-row-alt `exists_pairWr_cross_violation` | not proved; it contradicts G-row |
| G-pairs `disjoint_of_admissible_face_of_pairs` | PROVED (kernel), every `r ≥ 2` |
| G4 `disjoint_of_admissible_face_N4`, G5 `…_N5` | PROVED (kernel), every `r ≥ 2` |
| GT `disjoint_of_admissible_face_four_le` | PROVED (kernel), every `r ≥ 2` and `N ≥ 4` |
| G-alt, G-alt-T | not proved; each contradicts G4, G5 or GT |
| S-orb `disjoint_of_two_swap_orbits` | not attempted; outside the A3 scope |

**Reported statement (GENEXP-PLAN §4).** Under H0–H3, at every even `p = 2r ≥ 4`, the face condition on the counting grid of any `N ≥ 4` forces disjoint column supports. This is GT. With `exists_nondisjoint_admissible_N2` and `_N3` (non-disjoint admissible pairs at `N = 2, 3` for every `r ≥ 2`), and `N = 1` by the containment rule, which is not a kernel theorem, the grid forcing threshold at even `p ≥ 4` is 4. Per §A.34 this is reported as two directions, the forcing direction (GT) and the existence direction (T2 (i)), not as one theorem. It answers T2 (iii) for even `p`. G4 and G5 settle the §12 target: for every `r ≥ 2` the cells `N = 4, 5`, and their multiples, are forced.

**Productivity (§A.31).** GT and G4 ∧ G5 are proved for every `r ≥ 2`. This meets the gem criterion of GENEXP-PLAN §4 and AMENDMENT-1 §6. Novelty is claimed only as §16.G allows: provisionally, within its coverage, for G-row and for the forcing at `4 ≤ N < 2r` when `r ≥ 3`, together with the non-disjoint solutions at `N = 2, 3`. The continuum form of GT, forcing at `N ≥ 2r`, and the whole threshold at `p = 4` follow from known theorems (§16.G).

**Skepticism applied to the favourable outcome.**
- The statements are the registered ones, verbatim (§16.C). C-fid ties G4, G5 and GT at `r = 2, 3, 4` to the reviewed cells, and these were proved there by separate routes.
- The hypotheses are used where the countercontrols say they must be:
  - `r ≥ 2` enters through `lemL_pos` and the strict term `i = 1` of step 2 (CC-row1 and CC-quad show `r = 1` fails);
  - GT uses `N ≥ 4` to place two interior grid points on the lower half of the grid (CC-one-pair shows `N = 3` fails).
- The phase-averaging step uses only the even power readout and the complex amplitudes; it is exact, not an approximation.
- The kernel check covers every step of §13.B, including those the paper route left as sketches: the hyperbolic identity of step 4 and the link between `h′` and `L_r`.

### E. Assumptions of the proved statements

The four conditions are: (1) an amplitude representation, (2) a linear action, (3) normalization, and (4) nonmonomial mixing.

| Theorem | (1) | (2) | (3) | (4) |
|-|-|-|-|-|
| `pairWr_cross_pos` (G-row) | no: real numbers `c₀, c₁, c₂` with `c₁² ≤ 4c₀c₂`; its proof introduces complex `a, b` as a device (`exists_amp`) | no | no | no |
| `disjoint_of_admissible_face_of_pairs` (G-pairs) | yes: columns `a b : Fin m → ℂ` | yes: the face form `encW r N k · aᵢ + encW r N (N − k) · bᵢ` | yes: `h` on the grid inputs, and two interior grid roots with their reciprocals | no: the conclusion excludes it |
| `disjoint_of_admissible_face_four_le` (GT) | yes | yes | yes: `h` on every grid input, `N ≥ 4` | no: the conclusion excludes it |
| `disjoint_of_admissible_face_N4`, `_N5` (G4, G5) | yes | yes | yes: `h` at `N = 4` or `5` | no: the conclusion excludes it |

- **H0** (power readout) enters G-pairs, GT, G4 and G5 as `‖·‖ ^ (2 * r)` in `h`; G-row is the row form of that readout.
- **H2 and H3** enter only through `h`: the phase-free counting inputs `encW r N k = (k/N)^{1/(2r)}`, and normalization to 1 on each of them.

None of these hypotheses is adopted as a physical premise.

### F. Stop and scope of stage A3

**Stop reached.** The order of AMENDMENT-1 §5 is complete within the first session of A3. The work fit, so no partial state is recorded. S-orb is outside the A3 scope and was not attempted. No further kernel work follows without a new owner decision.

**Scope.**
- The theorems are conditional, finite-model mathematics, at even `p = 2r ≥ 4` only.
- H0–H3 and P6 stay open.
- No growth-in-`r` claim is made: the threshold is the same, 4, at every even `p ≥ 4`.
- Exclusion is kept distinct from derivation (§6). GT excludes overlapping column supports under H0–H3; it derives neither the Born rule nor `p = 2`.
- The result addresses only the first of the three obligations of #914 comment 7456448380, mathematical exclusion, and only for even exponents. Physical applicability and physical selection are not addressed.
- No manuscript, ledger or status surface is changed. A bearing on Main goes to the coordinator for §A.25 handling.

### G. Literature, independent check

An independent, non-author literature check was posted on #1797 (comment 7458056027). It read the sources below and derived what they imply for L-coef, G-row and GT.

**Coverage.**
- Reznick, *Sums of even powers of real linear forms* (Mem. AMS 463, 1992): chapter 1 (pp. 1–12), and chapters 5, 7 and 8 in full. Chapters 2, 3, 4, 6, 9 and 10 were not read.
- Lyubich–Shatalova (St. Petersburg Math. J. 16, 2005): §1, the statements. The proof sections were not read.
- Lyubich–Vaserstein (Geom. Dedicata 47, 1993): the abstract, and its theorems as restated by Lyubich–Shatalova. The full text was not read.
- Gardella (arXiv:1909.12096), §2, for Lamperti's lemma (Lemma 2.11 and Theorem 2.12). Lamperti's 1958 paper itself was not read.

**Verdicts.**
1. *L-coef:* not found in the sources read. Only the expansion of `T_n(1 + t)` in powers of `t` is classical.
2. *G-row:* not found in the sources read.
3. *GT:*
   - The continuum form, with normalization on the whole arc rather than on the grid, is implied by Reznick's Theorem 5.1(i) together with the circle Hilbert identity (8.29). This is the binary, even-exponent case of the Banach–Lamperti disjointness result.
   - Forcing for `N ≥ 2r` is implied by the same theorems: a binary form of degree `2r` that vanishes at `N + 1` pairwise non-proportional directions vanishes identically.
   - At `p = 4` the whole threshold, forcing for every `N ≥ 4`, therefore follows from classical results.
   - Not found in the sources read: forcing at `4 ≤ N < 2r` for `r ≥ 3`, that is, uniformity in `r` with five inputs; and the non-disjoint solutions at `N = 2, 3`.
   - Lamperti's four-sample test needs the input `ξ − η`, which the nonnegative grid does not contain.
   - Lyubich–Shatalova's Theorem A and Lyubich–Vaserstein assume `p ≠ q`, so they say nothing on `p = q = 2r`.

**Bearing on this record.** Novelty is claimed, provisionally and within the coverage above, only for L-coef, G-row and the forcing at `4 ≤ N < 2r` for `r ≥ 3`, together with the non-disjoint solutions at `N = 2, 3`. No label changes, and the kernel results stand as proved.
