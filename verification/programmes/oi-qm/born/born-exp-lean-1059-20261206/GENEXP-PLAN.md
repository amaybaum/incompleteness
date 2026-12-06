# BORN-EXP-LEAN, general exponent: the face condition at every even p ≥ 4 on the grids N = 4, 5 (plan)

**Standing.** Draft, awaiting independent review. A bounded plan for Lean-driven discovery under #1059, built from the feasibility proposal of RESULT.md §12 at `5c98f95a9dd1648276e74881a2d530f88eb377ac`. It authorizes nothing (§A.45 rule 3), adopts no premise, changes no manuscript, ledger or status surface, and fixes no expected outcome. PLAN.md and RESULT.md of this directory are not changed by it.

**Authorization.** By `amaybaum`, quoted verbatim:
- **#914 comment 7455557074, decisions of 2026-12-06T10:00Z** (recorded 2026-12-06T10:02:29Z): "**General Born exponent**, covering every relevant even exponent within the proposed bounded resource allocation." and "Prepare short bounded research plans, using existing Lean groundwork. I authorize Lean-driven discovery within those scopes following independent plan acceptance. Existing freeze and other reserved-action gates remain unchanged." and "Preserve all existing premise statuses, deferrals, suspensions and physical sourcing requirements."
- **#914 comment 7455080431, decision of 2026-12-06T09:19Z**: "Prioritize a genuinely general theorem over further individual exponent cases. No new proof investigation is authorized yet." and "Keep the novelty classification provisional and all existing physical hypotheses, obligation statuses and deferrals unchanged." and "The programme should now prioritize generalization and physical derivation over accumulating special-case mathematical results."
- The thread's conditions, #1059 comment 7453643987 (2026-12-06T07:23:48Z), quoted in PLAN.md §8, apply unchanged.

No proof work starts before independent acceptance of this plan.

**Goal link (§A.47).** #1059 (Foundational), part (a), the exponent; #914 row 1e. Within the finite model of PLAN §3 the unit decides whether the grid forcing threshold, the least `N₀` such that every cell `N ≥ N₀` is FORCED, is 4 at every even `p = 2r ≥ 4` (T2(iii) for even `p`), or exhibits an `r` at which it is not. It does not decide (a), which stays open with its status unchanged.

**Accountable Issue.** #1059. Guiding draft pull request #1797.

***

## 1. Question, and what it is not

**Q-gen.** For every integer `r ≥ 2`, does normalization of the power readout at `p = 2r` on the `N = 4` and `N = 5` face grids (and on every `N ≥ 4`) force a linear map's two columns to have disjoint supports?

Three things are kept apart:
- *Mathematical discovery.* A theorem for all `r`, or an exact counterexample at one `r`, about a finite model. This is the whole target.
- *Physical applicability.* The model's hypotheses H0–H3 and P6 (PLAN §3) are all open; T5 (RESULT §5) labels each STAYS-OPEN. A result here moves none of them.
- *Foundational derivation.* The result would be an exclusion at even exponents under H0–H3, not a derivation of the Born rule or of `p = 2`; it says nothing about odd or non-integer `p`, and does not separate `p = 2` from `p = 1` (K-lin) (RESULT §6).

**Data, not inference.** Cells `N = 4, 5` are FORCED at `r = 2` (T1), `r = 3` (T2(ii)) and `r = 4` (§10.B), and cells `N ≤ 3` are WITNESS at every `r ≥ 2` (T2(i)).

**A correction to §12 found in drafting.** §12 says that the target at `N = 4` "would answer T2(iii)". It does not on its own. A forced cell `N` forces every multiple of `N` (the `N`-grid lies in the `kN`-grid), but the cells `6 ≤ N < 2r` that are not multiples of 4 or 5 (for example `N = 7` at `r ≥ 5`; at `r = 4` it is a §10.B cell) are not implied, and T1 covers only `N ≥ 2r`. The threshold statement needs every `N ≥ 4`. The pair route of §12 gives that at no extra cost in the hard step, because every grid with `N ≥ 4` has the two reciprocal pairs `k = 1, 2` with `x₁ < x₂ ≤ 1` (RESULT §10, Outcome of B, already notes this at `r = 4`). So both forms are registered: the §12 target at `N = 4, 5` (G4, G5) and the threshold form for every `N ≥ 4` (GT).

## 2. Route (paper, not a result)

Notation of RESULT §10.B, at general `r`: a row `q = c₀ + c₁x + c₂x²` with `c₀ = ‖bᵢ‖²`, `c₁ = 2 Re(aᵢ conj bᵢ)`, `c₂ = ‖aᵢ‖²`, so `c₁² ≤ 4c₀c₂`; `q̃` the reversed quadratic; `a_j` the coefficients of `q^r`; `F_k = a_{r−k} + a_{r+k}` (`F₀ = a_r`); `T_k(u) = x^k + x^{−k}`, `u = x + x⁻¹`.

1. *Row form.* `W_r(x) = q(x)^r + q̃(x)^r − (1 + x^{2r})(c₀^r + c₂^r)`. A reciprocal pair of grid roots and the two axis normalizations give `Σ_rows W_r(x) = 0`, and `W_r(x) = x^r Σ_{k<r} F_k T_k(u)`.
2. *Elimination.* For grid points `0 < y < x ≤ 1`, the combination `W_r(x)(y + y^{2r−1}) − W_r(y)(x + x^{2r−1})` eliminates `F_{r−1}` and equals `x^r y^r T_{r−1}(u) T_{r−1}(v) (G(u) − G(v))`, where `v = y + y⁻¹ > u` and `G = Σ_{k<r−1} F_k T_k / T_{r−1}`. At `r = 4` this is `pairW_cross`.
3. *Forcing.* If, for every positive-semidefinite row, the combination is `≥ 0`, and `> 0` when `c₀c₂ > 0`, then summing over rows forces `c₀c₂ = 0` row by row: disjoint supports.
4. *The obstacle (§12).* `F_k` with `r − k` odd changes sign with `c₁`. A uniform-in-`r` bound is needed.
5. *A reformulation to try first* (a paper identity checked by hand at `r = 2` only). With `x = e^{τ}`, `S = c₀ + c₂`, `D = c₂ − c₀`: `q/x = A + B` and `q̃/x = A − B` with `A = c₁ + S cosh τ ≥ 0` and `B = D sinh τ`. Then `G = Φ/2 − F_{r−1}` with
   `Φ(τ) = [(A + B)^r + (A − B)^r − 2(c₀^r + c₂^r) cosh(rτ)] / cosh((r − 1)τ)`.
   `F_{r−1}` is constant in `τ`, so step 3 reduces to strict decrease of the single function `Φ` on `τ ≥ 0`, and `(A + B)^r + (A − B)^r = 2Σ_{j even} C(r, j) A^{r−j} B^j` has only nonnegative terms. Whether this removes the sign obstacle is the first question of session 1; it is not claimed.

**Mathlib groundwork (pinned `db584cd6`).** `Polynomial.Chebyshev.C` (`C_add_two`, `C_mul_C`, `C_eval_two`) is the `T_k` above: `Polynomial.dickson_one_one_eval_add_inv` and `Polynomial.dickson_one_one_eq_chebyshev_C` give `(C ℝ k).eval (x + y) = x^k + y^k` when `xy = 1`, and `Polynomial.Chebyshev.C_two_mul_real_cosh` gives `(C ℝ n).eval (2 cosh θ) = 2 cosh(nθ)`. `Real.cosh_strictMonoOn`, `Real.cosh_lt_cosh`. These are proof tools; the registered statements below need none of them.

**Module groundwork (this directory, namespace `OIBorn.ExpThreshold`, at `5c98f95a`).** `encW`, `faceP`, `faceX`, `quad`, `face_norm_left`, `face_norm_right`, `faceX_pow`, `faceX_pos`, `faceX_mul_symm`, `pairW`, `pairW_cross`, `pairV_nonneg`, `add_inv_lt_of_lt`, `two_le_add_inv`, `disjoint_of_admissible_face_p8_of_pairs` (whose proof skeleton G-pairs generalizes), the cells `disjoint_of_admissible_face`, `disjoint_of_admissible_face_p6_N4`, `_p6_N5`, `disjoint_of_admissible_face_p8_N4`, `_p8_N5`, and the controls `permPhase_face_admissible`, `hadamard_face_admissible`, `hadamard_columns_overlap`, `exists_nondisjoint_admissible_N3`. All exist at the base commit.

## 3. Registered statements

Fixed before any proof is attempted. New declarations are appended as a new section of `BornExpThreshold.lean`; no existing declaration is changed. Every target carries H0 and H1 and its normalization hypothesis `h` (H2, H3 fix its form), and only `hr : 2 ≤ r` besides: the targets are hypothesis-free in the sense that no route assumption (no bound on `F_k`, no monotonicity) appears in a statement.

**New definition.**
```lean
/-- Row form at exponent 2r; at r = 4 it is `pairW`. -/
noncomputable def pairWr (r : ℕ) (c0 c1 c2 x : ℝ) : ℝ :=
  (c0 + c1 * x + c2 * x ^ 2) ^ r + (c2 + c1 * x + c0 * x ^ 2) ^ r
    - (1 + x ^ (2 * r)) * (c0 ^ r + c2 ^ r)
```

**G-row (target; the uniform bound).**
```lean
theorem pairWr_cross_pos (r : ℕ) (hr : 2 ≤ r) (c0 c1 c2 x y : ℝ)
    (h0 : 0 ≤ c0) (h2 : 0 ≤ c2) (h1 : c1 ^ 2 ≤ 4 * c0 * c2)
    (hy : 0 < y) (hyx : y < x) (hx1 : x ≤ 1) :
    0 ≤ pairWr r c0 c1 c2 x * (y + y ^ (2 * r - 1)) - pairWr r c0 c1 c2 y * (x + x ^ (2 * r - 1)) ∧
    (0 < c0 * c2 →
      0 < pairWr r c0 c1 c2 x * (y + y ^ (2 * r - 1)) - pairWr r c0 c1 c2 y * (x + x ^ (2 * r - 1)))
```

**G-row-alt (refutation form of G-row).**
```lean
theorem exists_pairWr_cross_violation :
    ∃ (r : ℕ) (c0 c1 c2 x y : ℝ), 2 ≤ r ∧ 0 ≤ c0 ∧ 0 ≤ c2 ∧ c1 ^ 2 ≤ 4 * c0 * c2 ∧
      0 < y ∧ y < x ∧ x ≤ 1 ∧
      (pairWr r c0 c1 c2 x * (y + y ^ (2 * r - 1)) - pairWr r c0 c1 c2 y * (x + x ^ (2 * r - 1)) < 0 ∨
        (0 < c0 * c2 ∧
          pairWr r c0 c1 c2 x * (y + y ^ (2 * r - 1)) - pairWr r c0 c1 c2 y * (x + x ^ (2 * r - 1)) ≤ 0))
```
A proof names `r` and the row and points as explicit rationals, checked by `norm_num` on exact values.

**G-pairs (target; general-`r` form of `disjoint_of_admissible_face_p8_of_pairs`).**
```lean
theorem disjoint_of_admissible_face_of_pairs {m : ℕ} (r : ℕ) (hr : 2 ≤ r) (N : ℕ) (hN : 0 < N)
    (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1)
    (k l : ℕ) (hk0 : 0 < k) (hkN : k < N) (hl0 : 0 < l) (hlN : l < N)
    (hlk : faceX r N l < faceX r N k) (hk1 : faceX r N k ≤ 1) :
    ∀ i, a i = 0 ∨ b i = 0
```

**G4, G5 (main target, the §12 statement).**
```lean
theorem disjoint_of_admissible_face_N4 {m : ℕ} (r : ℕ) (hr : 2 ≤ r) (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ 4 →
      ∑ i, ‖((encW r 4 k : ℝ) : ℂ) * a i + ((encW r 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∀ i, a i = 0 ∨ b i = 0
```
`disjoint_of_admissible_face_N5` is the same with 5 in place of 4.

**GT (target; the threshold form).**
```lean
theorem disjoint_of_admissible_face_four_le {m : ℕ} (r N : ℕ) (hr : 2 ≤ r) (hN : 4 ≤ N)
    (a b : Fin m → ℂ)
    (h : ∀ k : ℕ, k ≤ N →
      ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∀ i, a i = 0 ∨ b i = 0
```
GT implies G4 and G5. GT is the forcing direction of the reported classification "at `p = 2r`, non-disjoint admissible pairs exist exactly for `N ≤ 3`". The other direction is a separate statement, already proved for `N = 2, 3` at every `r ≥ 2` (`exists_nondisjoint_admissible_N2`, `_N3`), with `N = 1` by the containment rule (not a kernel theorem). Per §A.34 the classification is reported as those two directions, never as one theorem.

**G-alt (refutation form, per cell `N ∈ {4, 5}`).**
```lean
theorem exists_nondisjoint_admissible_face_N4_some_r :
    ∃ r : ℕ, 2 ≤ r ∧ ∃ (m : ℕ) (a b : Fin m → ℂ), (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
      ∀ k : ℕ, k ≤ 4 →
        ∑ i, ‖((encW r 4 k : ℝ) : ℂ) * a i + ((encW r 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1
```
and `…_N5_some_r`. A proof names the `r` and the configuration explicitly.

**G-alt-T (refutation form of GT, any cell `N ≥ 4`).**
```lean
theorem exists_nondisjoint_admissible_face_some_r_N :
    ∃ r N : ℕ, 2 ≤ r ∧ 4 ≤ N ∧ ∃ (m : ℕ) (a b : Fin m → ℂ), (∃ i, a i ≠ 0 ∧ b i ≠ 0) ∧
      ∀ k : ℕ, k ≤ N →
        ∑ i, ‖((encW r N k : ℝ) : ℂ) * a i + ((encW r N (N - k) : ℝ) : ℂ) * b i‖ ^ (2 * r) = 1
```
A proof names `r`, `N` and the configuration explicitly. At `N = 4, 5` it is G-alt; it is needed for a cell `N ≥ 6` that is not a multiple of 4 or 5.

**Controls.**
- **C-fid (statement fidelity, two-sided).** `pairWr_four : pairWr 4 c0 c1 c2 x = pairW c0 c1 c2 x`, and `example`s, each an `Iff` between two propositions quantified over `m`, `a`, `b`, proved by numeral normalization alone and without invoking either side's theorem:
  - the G4 and G5 statements at `r = 2, 3, 4` (with `hr`, and the existing theorem's `hN` where present, discharged) against the propositions of `disjoint_of_admissible_face 2 4`, `disjoint_of_admissible_face 2 5`, `disjoint_of_admissible_face_p6_N4`, `_p6_N5`, `disjoint_of_admissible_face_p8_N4` and `_p8_N5`;
  - the GT statement at `N = 4` (with `hN` discharged) against the G4 statement, for every `r`;
  - the GT statement at `r = 4` against the proposition of `disjoint_of_admissible_face_p8_of_six_le`, for every `N ≥ 6`.

  These are checked against the statements and compile whether or not G4, G5 or GT is proved. They check that the general statements generalize the reviewed cells and are not different propositions; they are not evidence for the general case.
- **K-face.** `face_norm_left r N` and `face_norm_right r N` at every `r ≠ 0`, `N ≠ 0`: the inputs `k = N` and `k = 0` of every target's hypothesis `h` are the two column normalizations that G-pairs' proof uses.
- **K-mono.** `permPhase_face_admissible r N` at every `r`, `N`: the hypothesis of every target is satisfiable, so FORCED is not vacuous.
- **K-axioms.** `#print axioms` on every new declaration.

**Countercontrols (the target hypotheses must exclude these).**
- **CC-quad (`r = 1`).** An `example : ¬ (∀ (m : ℕ) (a b : Fin m → ℂ), (∀ k : ℕ, k ≤ 4 → ∑ i, ‖((encW 1 4 k : ℝ) : ℂ) * a i + ((encW 1 4 (4 - k) : ℝ) : ℂ) * b i‖ ^ (2 * 1) = 1) → ∀ i, a i = 0 ∨ b i = 0)`, the G4 statement at `r = 1`, built from `hadamard_face_admissible 4` and `hadamard_columns_overlap` (which write `^ 2` for `^ (2 * 1)`): at `p = 2` the `N = 4` face is normalized by an overlapping pair, so `hr` cannot be dropped from G4, G5, GT.
- **CC-row1 (new).** `pairWr_cross_r1 : ∀ c0 c1 c2 x y, pairWr 1 c0 c1 c2 x * (y + y ^ (2 * 1 - 1)) - pairWr 1 c0 c1 c2 y * (x + x ^ (2 * 1 - 1)) = 0`: at `r = 1` the strict clause of G-row fails (for example at the row `(1, 0, 1)`), so G-row's proof must use `r ≥ 2`.
- **CC-one-pair (`N = 3`).** `exists_nondisjoint_admissible_N3 r` for every `r ≥ 2`: one reciprocal pair does not force, so `hN : 4 ≤ N` cannot be lowered, and G-pairs' hypothesis of two pairs with distinct `faceX` cannot be dropped.

**Secondary target S-orb (only if cheap; §6).** The weakest-sufficient-condition form of §12: two axis normalizations and two swap orbits of positive points on `s^{2r} + t^{2r} = 1` with distinct `u`; equal spacing is not assumed.
```lean
theorem disjoint_of_two_swap_orbits {m : ℕ} (r : ℕ) (hr : 2 ≤ r) (a b : Fin m → ℂ)
    (ha : ∑ i, ‖a i‖ ^ (2 * r) = 1) (hb : ∑ i, ‖b i‖ ^ (2 * r) = 1)
    (s t s' t' : ℝ) (hs : 0 < s) (ht : 0 < t) (hs' : 0 < s') (ht' : 0 < t')
    (hon : s ^ (2 * r) + t ^ (2 * r) = 1) (hon' : s' ^ (2 * r) + t' ^ (2 * r) = 1)
    (hu : s / t + t / s ≠ s' / t' + t' / s')
    (h1 : ∑ i, ‖(s : ℂ) * a i + (t : ℂ) * b i‖ ^ (2 * r) = 1)
    (h2 : ∑ i, ‖(t : ℂ) * a i + (s : ℂ) * b i‖ ^ (2 * r) = 1)
    (h3 : ∑ i, ‖(s' : ℂ) * a i + (t' : ℂ) * b i‖ ^ (2 * r) = 1)
    (h4 : ∑ i, ‖(t' : ℂ) * a i + (s' : ℂ) * b i‖ ^ (2 * r) = 1) :
    ∀ i, a i = 0 ∨ b i = 0
```
CC-one-pair is its countercontrol too: one orbit (with the axis inputs) does not force at `N = 3`. S-orb carries H0, H1 and its own point-normalization hypotheses; it is a different condition from H3, not a subset of it (as T3(i), RESULT §5).

## 4. Decision rule and productivity test

Labels are generated from kernel outcomes, over green K-mono, K-face, K-axioms and C-fid, with the registered statements unchanged.
- **G4 ∧ G5 PROVED:** the §12 target is PROVED: for every `r ≥ 2`, cells `N = 4, 5` (and their multiples) are FORCED.
- **GT PROVED:** reported statement, a combination of kernel theorems: "for every even `p ≥ 4` the grid forcing threshold is 4; non-disjoint admissible pairs exist exactly for `N ≤ 3`", T2(iii) answered for even `p`.
- **G-alt PROVED at some `r`, `N`:** the target is REFUTED, reported with `r` and the configuration; the threshold at that `p` exceeds `N`.
- **G-alt-T PROVED at some `r` and a cell `N ≥ 6`:** GT is REFUTED, reported with `r`, `N` and the configuration; the threshold at that `p` exceeds `N`. G4 and G5 are labelled by their own statements.
- **G-row REFUTED** (G-row-alt proved: a kernel-checked explicit `r`, row and `x, y`, by `norm_num` on exact values): the route of §2 is closed in that form; this is not a refutation of G4, G5 or GT, which then stay OPEN unless G-alt or G-alt-T is proved.
- **Otherwise OPEN**, with the step that failed named.
- A proof for one or more further individual `r` is not reported as a result of this target.

**Productivity test (§A.31), fixed now.** The unit is a gem iff G4 ∧ G5, or GT, is proved for all `r` (a threshold statement for all `r`, PLAN §7's second clause), or G-alt or G-alt-T is proved (the threshold exceeds 4 at that `p`). G-row alone proved, without G-pairs, is ELABORATING. A G-row refutation without a witness is a closed route, recorded with the same care (§A.29), and BORDERLINE. C-fid, the instances at `r = 2, 3, 4` and the countercontrols are CONFIRMING. S-orb proved is ELABORATING on the main result (it is the same proof on a weaker point set). Novelty stays provisional under the S6 survey still owed (RESULT §8), whatever the outcome.

## 5. Scope

- Model: PLAN §3, unchanged. Even `p = 2r`, `r ≥ 2`, only. Odd and non-integer `p` are out of reach and not targeted (§12).
- Hypotheses: H0–H3 and P6 of PLAN §3, all open, none adopted. They are thread hypotheses, not items of the posit ledger of `papers/Main.md` (§4.5); no ledger item is adopted, changed or invoked.
- Not claimed: no derivation of the Born rule or of `p = 2`; no statement about growth in `r` beyond what a G-alt witness itself shows; no O1 decision and no comparison with O1 options; no target for (d); (a) open and unchanged; exclusion kept distinct from derivation (RESULT §6). The deferral and suspension table of PLAN §8 is preserved unchanged, and S7 of PLAN §9 applies to any sentence that would bear on (a) or (d).
- No manuscript, ledger or status surface is changed; a bearing on Main goes to the coordinator for §A.25 handling.

## 6. Resources and stops

- **Budget.** About two sessions, one writer, at most one helper agent, within §A.40.
  - *Session 1.* The literature queries of §8; a paper route to a uniform bound (G-row), starting from the reformulation of §2 step 5; an exact rational screen of G-row at bounded `r` (up to `r = 16`), as guidance only, not committed and not evidence for any label.
  - *Session 2.* The kernel proof of G-row, G-pairs, G4, G5, GT and the controls; or, if the screen found a violating row, the exact-witness question for G-alt or G-alt-T.
- **G-stop.** If no uniform paper bound is found by the end of session 1, stop: G4, G5 and GT are reported OPEN with the gap named, and no kernel work on them starts.
- **Witness stop.** A violating row found by the screen is kernel-checked as a G-row refutation (G-row-alt); a G-alt or G-alt-T witness is attempted only within session 2, and only in exact form. When the screen finds a violating row, the witness stop governs: the G-stop bars kernel work toward G4, G5 and GT, not the kernel check of G-row-alt or the exact-witness attempt.
- **S-orb** is attempted only after GT is proved and within a quarter of a session; otherwise it is reported "not attempted", not OPEN.
- PLAN §9 S1–S7 apply, S4 per statement (one file check above 20 minutes or 4 GB stops). Stops of every automated text write and suspended operations stand as recorded (§A.49, §A.51 item 5).

## 7. Invariant → checkpoint

| Property asserted of the execution | Checkpoint that measures it |
|-|-|
| Registered statements unchanged | Diff of each statement's text in the module against §3 of this file at its accepted commit |
| No existing declaration changed | `git diff` of `BornExpThreshold.lean` from the accepted plan's commit shows added lines only |
| Kernel results sound | The recipe of §9: no error, no `sorry`, axiom lines within K-axioms |
| Controls green before any label | C-fid, K-face, K-mono, K-axioms, CC-quad, CC-row1, CC-one-pair each compiled, recorded in RESULT before the label |
| Guidance computation not cited as evidence | RESULT text review: no label cites the screen |
| Budget respected | Session count and the G-stop recorded in RESULT with the commit at which session 1 ended |
| Literature queries before any closure attempt | The queries of §8 and their results recorded in RESULT at a commit that precedes the first commit of a closure attempt (paper route or kernel work) |
| At most one helper agent | Each helper agent recorded in RESULT with its start and end commits; no two intervals overlap |
| S4 per statement | Elapsed time and peak memory of each file check recorded in RESULT; a check above 20 minutes or 4 GB recorded as a stop |
| S-orb only after GT, within a quarter session | RESULT records the first and last commits of S-orb work with their commit times; the first descends from the commit at which GT is proved, and the interval between their commit times is at most a quarter of session 1's, measured the same way |
| Statuses unchanged | No diff under `papers/`, `book/`, or other threads' files; review of RESULT against §5 |

## 8. Literature

Plan-stage check (two web searches): "linear map preserving ℓ_p norm on finitely many nonnegative vectors, even p, disjoint supports" returned only parallel-pair and triangle-equality preservers (Li–Tsai–Wang–Wong, arXiv:2407.19276) and disjointness preservers on matrix spaces; "ratio cosh(kt)/cosh(nt) decreasing, Chebyshev, sums of even powers of binary quadratic forms" returned general monotone-ratio results (arXiv:2112.10197) and no statement of the target. Neither is a survey.

Owed in session 1, before any closure attempt (Step 4): finite-sample and carrier-size forms of the even-`p` isometry theorem for all exponents; Reznick's memoir and the Lyubich–Vaserstein cubature literature for identities of sums of `2r`-th powers of binary quadratic forms with reciprocal zeros; monotonicity of ratios of Chebyshev or hyperbolic polynomials (`Φ` of §2). If the uniform bound or the threshold is found in the literature, it is recorded as known and only its kernel form is claimed (S6). The sources still owed under RESULT §8 stay owed.

## 9. Recipe

From `verification/lean-mathlib`, with the pinned Mathlib and `OIBridge.C5Discovery` built:
```
lake env lean ../programmes/oi-qm/born/born-exp-lean-1059-20261206/BornExpThreshold.lean
```
Expected: no error; no `sorry`, `admit` or `native_decide` in the file; every `#print axioms` line, existing and new, lists only `propext`, `Classical.choice` and `Quot.sound`, or a subset.

## 10. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #914 comments 7455557074, 7455080431; #1059 comment 7453643987 | authorization, conditions | provenance; quoted |
| RESULT.md §10, §12 and `BornExpThreshold.lean` at `5c98f95a` (branch) | route, groundwork, controls | branch content of this thread; lands with the thread's record, not before it |
| Mathlib at `db584cd6` | proof tools | pinned dependency |
| arXiv:2407.19276, arXiv:2112.10197; sources of §8 | literature | external, independently checkable |

No off-`main` content supports a claim of this plan; it makes none.
