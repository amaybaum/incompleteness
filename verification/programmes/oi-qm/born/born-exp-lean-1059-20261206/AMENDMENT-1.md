# BORN-EXP-LEAN, general exponent, amendment 1: Lemma L (plan amendment)

**Standing.** This is a draft, awaiting independent review. It amends GENEXP-PLAN.md, which it leaves unchanged; where the two differ, this file governs the continuation it registers, and only that continuation. It authorizes nothing until independent acceptance (§A.45 rule 3). It adopts no premise and changes no manuscript, ledger or status surface. It fixes no expected outcome. Until this amendment is accepted, the G-stop of GENEXP-PLAN §6, reached in session 1 (RESULT §13.F), stays in force, and no Lean or proof work under it starts.

**Base.** The base is `7dc372e8` on branch `born-nits`, where RESULT §13 records session 1 and its independent review ACCEPT, with D1–D5 applied.

**Authorization.** By `amaybaum`, at #914 comment 7456405760 (created 2026-12-06T11:10:56Z), "Record of owner decisions, `amaybaum`, 2026-12-06, about 11:08Z, given in the coordinating session and quoted from it (§A.42 item 7)". Under the heading "Born-law continuation (#1059, #1797)", quoted verbatim:

> "I authorize one additional bounded investigation targeting Lemma L." Priorities:
> - "Checking whether the required positivity or monotonicity theorem already exists in the literature."
> - "Establishing a general proof of the nonnegative coefficient pattern observed for r = 2 through 40."
> - "Seeking alternative proofs or explicit counterexamples."
> - "Connecting a successful Lemma L proof to the registered general Born-exponent targets."
>
> "Register the exact mathematical targets and productivity criteria before execution. I approve correcting the defective resource limit to 4 GB above the measured import-only baseline on the same machine, through the applicable reviewed plan amendment. Do not bypass the existing G-stop. Resume through the approved continuation plan. If no viable general proof route emerges within the bounded investigation, preserve the findings and pause. All existing Born-law hypothesis statuses, deferrals and scientific evidence boundaries remain unchanged."

The same record states: "No merge or premise adoption is authorized by this record, and it changes no status, label or deferral beyond the quoted text." The authorizations quoted in GENEXP-PLAN.md, and the thread's conditions (#1059 comment 7453643987, quoted in PLAN.md §8), apply unchanged.

**Goal link (§A.47).** The item served is #1059 (Foundational), part (a), the exponent, and #914 row 1e. The unit decides whether Lemma L, the remaining step of the paper route to G-row (RESULT §13.B), holds for every `r ≥ 2`, is known, or fails at some `r`. If Lemma L holds, the unit then decides whether the G-row, G4, G5 and GT targets of GENEXP-PLAN §3 can be carried to the kernel. It does not decide (a), which stays open with its status unchanged.

**Accountable Issue.** #1059. The guiding draft pull request is #1797.

***

## 1. Correction of S4

GENEXP-PLAN §6 applies PLAN §9 S4 per statement, with a stop at one file check above 20 minutes or 4 GB. Session 1 showed that the 4 GB limit cannot be met by any check of the recipe: the Mathlib import alone exceeds it (RESULT §13.F). As the owner approved, the memory clause of S4 is replaced for this continuation, and for any later check under GENEXP-PLAN, by the following:

> **S4 (memory, amended).** One file check whose peak resident memory exceeds the measured import-only baseline on the same machine by more than 4 GB stops.

The time clause (20 minutes per file check) and PLAN §9 S4's clause on days of Lean work are unchanged.

**How the baseline is measured.**
- The baseline is the peak resident set size that `/usr/bin/time -v` reports ("Maximum resident set size") for `lake env lean` on a file whose only content is the module's import lines (`import Mathlib`, `import OIBridge.C5Discovery`) and one trivial `example`.
- It is run from the same Lean environment, on the same machine, in the same session as the checks it bounds, before the first of them.
- Every file check records its wall-clock time, its peak resident memory and the difference from the baseline.
- If the session moves to another machine or environment, the baseline is measured again there.

**Measurements already taken, recorded as measured:**
- *Writer's environment (session 1).* The import-only file reached 6.31 GB and 6.32 GB in two runs. The module at `702d012e` reached 6.87 GB in 1 min 17 s. The module at `d94972e4` reached 6.97 GB in 49 s, which is 0.66 GB above the baseline.
- *Independent reviewer's environment, with the same Lean toolchain and pinned Mathlib* (review of this amendment, #1797). The import-only file (`import Mathlib`, `import OIBridge.C5Discovery`, one trivial `example`) reached 6.34 GB in 5.9 s. The module at `4f79cd14` reached 6.97 GB in 49 s.
- *Another thread's record, with a different import set.* RESULT.md §9 of the finite-capacity thread, on branch `research/fincap-1070-20261206` at `6fb192ab`, reports about 3.17 GiB for a file importing only `OIBridge.DiscreteCompletion`. That import set differs from the Born module's (`Mathlib` and `OIBridge.C5Discovery`), so the figure is not a baseline for this module.

The baseline depends on the import set and may depend on the environment. That is why the limit is stated relative to a baseline measured for the module's own imports on the same machine.

## 2. Definitions

Throughout, `r ≥ 2` is an integer, `n = r − 1`, `T_k` and `U_k` are the Chebyshev polynomials of the first and second kind (`T_k(cos θ) = cos kθ`, `U_k(cos θ) sin θ = sin((k + 1)θ)`), and a prime denotes the derivative in `C`.

- `f_r(C) = 2^r (C − 1)^r − 2 T_r(C)`, a polynomial of degree at most `r − 1`, because the leading terms cancel.
- `L_r(C) = n f_r′(C) (C² − 1) U_{n−1}(C) T_n(C) + n² f_r(C) − (f_r″(C) (C² − 1) + f_r′(C) C) T_n(C)²`.

`L_r(cosh z) = cosh²(nz) · H_r′(z)`, with `H_r(z) = n tanh(nz) f_r(cosh z) − (d/dz) f_r(cosh z)` (RESULT §13.B step 5; derivation checked by the independent review).

In Lean, within the namespace `OIBorn.ExpThreshold`, with `open Polynomial Polynomial.Chebyshev`, where Mathlib's `T ℝ` and `U ℝ` take an integer index:
```lean
/-- `f_r(C) = 2^r (C − 1)^r − 2 T_r(C)`. -/
noncomputable def lemF (r : ℕ) : ℝ[X] :=
  (2 : ℝ[X]) ^ r * (X - 1) ^ r - 2 * T ℝ (r : ℤ)

/-- The construction `L` applied to a polynomial `f`; here `n = r − 1`, so `U_{n−1} = U_{r−2}`
and `T_n = T_{r−1}`. -/
noncomputable def lemLOf (r : ℕ) (f : ℝ[X]) : ℝ[X] :=
  ((r - 1 : ℕ) : ℝ[X]) * derivative f * (X ^ 2 - 1) * U ℝ ((r : ℤ) - 2) * T ℝ ((r : ℤ) - 1)
    + ((r - 1 : ℕ) : ℝ[X]) ^ 2 * f
    - (derivative (derivative f) * (X ^ 2 - 1) + derivative f * X) * T ℝ ((r : ℤ) - 1) ^ 2

/-- `L_r`. -/
noncomputable def lemL (r : ℕ) : ℝ[X] := lemLOf r (lemF r)
```
The definitions, the statements of §3 and the CC-sign examples of §4 elaborate against the pinned Mathlib, checked outside the module with placeholder proofs that are not committed; `lemL r = lemLOf r (lemF r)` holds by `rfl`. The independent review elaborated the other statements of §§3–4 in the same way. At the start of execution, before any proof attempt, the definitions and statements are elaborated against the pinned Mathlib. A change needed only for them to elaborate (syntax, coercions, names) is made once, recorded in RESULT with the reason, and must leave the mathematical content of the paper statement unchanged. The paper statements of §§2–3 are authoritative. Any other change is a new registration, made before work on it.

## 3. Registered targets

Each target is fixed before execution. None carries a route assumption: no target assumes a bound, a monotonicity property or the reduction of RESULT §13.B.

**L-lit (literature, first).** Before any proof attempt on L-coef, L, L-tay or an alternative route, these queries are run and recorded in RESULT at a commit that precedes the first commit of any proof attempt:
1. Anderson–Vamanamurthy–Vuorinen: the monotone l'Hôpital rule and the Biernacki–Krzyż lemma, for the monotonicity of `g = f/cosh(2nw)`, a quotient of power series in `w²` whose numerator coefficients alternate in sign.
2. Z.-H. Yang and coauthors: monotonicity criteria for quotients of power series whose coefficient ratio changes monotonicity.
3. Positivity of Chebyshev or Jacobi coefficient sums of Askey–Gasper type, for the coefficient signs of `L_r(1 + t)`.
4. Reznick, Mem. AMS 96 no. 463 (1992): the chapters on binary forms and Hilbert identities.
5. Lyubich–Vaserstein, Geom. Dedicata 47 (1993): the cubature–embedding equivalence and any finite-sample form of the even-`p` isometry theorem.

For each query, RESULT records the query, the sources reached, how far each was read (abstract, statement or full proof), and whether it states L-coef, L, L-tay, G-row or a result that implies one of them. If such a result is found, it is recorded as known, with its exact statement and hypotheses, and only its kernel form, or its application to the targets below, can be claimed (PLAN §9 S6). Queries owed under RESULT §8 and §13.A that are not on this list stay owed.

**L-coef (main target, the coefficient pattern).** For every integer `r ≥ 2`, every coefficient of the polynomial `t ↦ L_r(1 + t)` is nonnegative.
```lean
theorem lemL_comp_coeff_nonneg (r : ℕ) (hr : 2 ≤ r) (j : ℕ) :
    0 ≤ ((lemL r).comp (X + 1)).coeff j
```

**L (Lemma L).** For every integer `r ≥ 2` and every real `C ≥ 1`, `L_r(C) > 0`.
```lean
theorem lemL_pos (r : ℕ) (hr : 2 ≤ r) (c : ℝ) (hc : 1 ≤ c) : 0 < (lemL r).eval c
```
L-coef implies L. Write `C = 1 + t` with `t ≥ 0`; then `L_r(C) ≥ L_r(1) = 4r − 2 > 0`. The value `L_r(1) = 4r − 2` is control C-L1 below. L is the form that the reduction of RESULT §13.B uses, in its strict version. (RESULT §13.B step 5 states nonnegativity on `C ≥ 1` and positivity on `C > 1`; since `L_r(1) > 0`, L as registered here is the same requirement.)

**L-tay (registered alternative form).** For every integer `r ≥ 2`, every Taylor coefficient in `z` of `L_r(cosh z)` is nonnegative. L-tay implies L on `C ≥ 1`. It is registered as a paper statement only; a kernel form is registered before any kernel work on it.

**Refutation forms.**
```lean
theorem exists_lemL_neg :
    ∃ (r : ℕ) (c : ℝ), 2 ≤ r ∧ 1 ≤ c ∧ (lemL r).eval c ≤ 0

theorem exists_lemL_lt_zero :
    ∃ (r : ℕ) (c : ℝ), 2 ≤ r ∧ 1 ≤ c ∧ (lemL r).eval c < 0

theorem exists_lemL_comp_coeff_neg :
    ∃ (r j : ℕ), 2 ≤ r ∧ ((lemL r).comp (X + 1)).coeff j < 0
```
A proof names `r`, and `c` or `j`, explicitly, with `c` rational, checked on exact values.
- `exists_lemL_neg` refutes L as registered (the strict form). A witness with `L_r(c) = 0` only does not close the route: `L_r ≥ 0` on `C ≥ 1` with isolated zeros still makes `h` strictly increasing.
- `exists_lemL_lt_zero` closes the route of RESULT §13.B in that form. It does **not** refute G-row: Lemma L is sufficient for G-row, not necessary. G-row, G4, G5 and GT then stay OPEN unless the refutation forms of GENEXP-PLAN §3 are proved.
- `exists_lemL_comp_coeff_neg` refutes L-coef only; L may still hold.

**Alternative routes (registered as routes, not as targets).** A route is a proof strategy. It earns a label only by proving one of the registered statements of this file or of GENEXP-PLAN §3, with that statement unchanged.
- *R-ratio.* Monotonicity of `h` (RESULT §13.B step 4) directly, by a quotient criterion from L-lit items 1–2, applied to `g = f/cosh(2nw)`, without passing through the coefficients of `L_r(1 + t)`. If it succeeds it proves L, through `L_r(cosh z) = cosh²(nz) H_r′(z)`.
- *R-tay.* L-tay, through a closed form for the Taylor coefficients of order `2r − 2` and above. The orders below `2r − 2` are positive for every `r` (RESULT §13.B, by Jensen's inequality).
- *R-dual.* A proof of G-row, or of G-pairs, G4, G5 or GT, that does not use Lemma L: a different nonnegative functional on the two reciprocal pairs, or a direct argument for `Φ`'s monotonicity without phase averaging.
- *R-wit.* An exact search for a refutation, of L, L-coef or G-row, at bounded `r`. A violating `r` found by computation is kernel-checked only in exact form, as above or as GENEXP-PLAN's G-row-alt.

**Connection to the GENEXP-PLAN targets.** This connection is paper and is not a result.
- L, with the reduction of RESULT §13.B (steps 1–4, checked by hand by the independent review), gives `pairWr_cross_pos` for every `r ≥ 2`, both clauses:
  1. Step 1 reduces G-row, row by row, to the monotonicity of `Φ` on `τ ≥ 0`.
  2. Step 2 reduces that to real rank-one rows.
  3. Step 3 settles rows with `st > 0`.
  4. Step 4 settles rows with `st < 0`, provided `h` is nondecreasing, strictly for the strict clause; this follows from L because `L_r(cosh z) = cosh²(nz) H_r′(z)` and `h(w) = 2H_r(2w)`.
- `pairWr_cross_pos` then gives `disjoint_of_admissible_face_of_pairs` by the skeleton of `disjoint_of_admissible_face_p8_of_pairs`. `faceX_pow` and `faceX_mul_symm` are already general in `r`. What G-pairs needs is the general-`r` form of that skeleton's row-sum step, `Σ_rows pairWr r (…) (faceX r N j) = 0`, built from `faceP_root`, `face_norm_left`, `face_norm_right` and `faceX_mul_symm`. `pairW_cross` is not needed for G-pairs, because `pairWr_cross_pos` is stated on the cross combination itself; its general-`r` analogue belongs to the formalization of the reduction below. That in turn gives G4, G5 and GT, because every grid with `N ≥ 4` has the two reciprocal pairs `k = 1, 2` with `x₁ < x₂ ≤ 1` (GENEXP-PLAN §1).

**What the kernel would carry.**
- *Within this amendment's budget:* the definitions, the controls of §4, and L-coef and L, together with whichever refutation form is proved.
- *G-row and what follows* need the reduction of RESULT §13.B formalized. It is a paper argument, and its kernel form is a substantial stage in its own right:
  - an identity, for general `r`, between the cross combination and the difference quotient of `Σ F_k T_k / T_{r−1}`, which needs sums indexed by `r`;
  - the finite cubature on the circle with `2r + 1` roots of unity;
  - the nonnegative-coefficient ratio argument;
  - the weighted-mean derivative argument, which needs real analysis of `cosh`, `tanh` and derivatives.

  The estimated cost is two to four sessions, and it is not known in advance whether it fits.
- *The statements of GENEXP-PLAN §3* (`pairWr_cross_pos`, `disjoint_of_admissible_face_of_pairs`, `disjoint_of_admissible_face_N4`, `_N5`, `disjoint_of_admissible_face_four_le`) are the targets for that stage, unchanged.
- *A paper proof of L*, recorded and reviewed, meets the gating condition that GENEXP-PLAN's G-stop names: a uniform paper bound for G-row, through RESULT §13.B. Kernel work toward G-row then follows §5 below; it is never started on the strength of the guidance computation.

## 4. Controls and countercontrols

Each control compiles whether or not any target is proved, and each is recorded in RESULT before any label.
- **C-L2 (definition fidelity).** `lemL 2 = C 6`.
- **C-L3 (definition fidelity).** `(lemL 3).comp (X + 1) = C 120 * X ^ 5 + C 600 * X ^ 4 + C 960 * X ^ 3 + C 480 * X ^ 2 + C 90 * X + C 10`. This expansion is from an exact computation, made outside the kernel and stated here in advance.
- **C-L1 (value at 1, every `r`).** `∀ r, 2 ≤ r → (lemL r).eval 1 = 4 * r - 2`. On paper, the `(C² − 1)` terms vanish at `C = 1`, `f_r(1) = −2`, `f_r′(1) = −2r²` and `T_n(1) = 1`. So `L_r(1) = −2n² + 2r² = 4r − 2`.
- **CC-dom (the domain `C ≥ 1` cannot be dropped).** `(lemL 3).eval (-1) = -170`, so `L_3` is negative at `C = −1`. The value is exact and stated in advance.
- **CC-sign (the claim depends on the sign of `f_r`).** `lemLOf r` is linear in its argument, so applied to `−f_r` it has value `−(4r − 2) < 0` at `C = 1`. Kernel form, at `r = 2, 3`:
  ```lean
  example : (lemLOf 2 (-lemF 2)).eval 1 = -(4 * 2 - 2)
  example : (lemLOf 3 (-lemF 3)).eval 1 = -(4 * 3 - 2)
  ```
- **K-axioms.** `#print axioms` on every new declaration lists only `propext`, `Classical.choice` and `Quot.sound`, or a subset. There is no `sorry`, `admit` or `native_decide`.
- **Inherited controls.** The controls of RESULT §13.D (C-fid, K-face, K-mono, CC-quad, CC-row1, CC-one-pair) stay in the module unchanged. They are the controls for any G-row, G4, G5 or GT label.

## 5. Order, budget and stops

**Budget.** At most three sessions, one writer, and at most one helper agent at a time, within §A.40.
- **Session A1 (literature and paper).**
  1. L-lit first, recorded at a commit.
  2. Then the paper attempts, in this order: L-coef (the owner's second priority); R-ratio and R-tay; then R-dual.
  3. An exact computation of `L_r(1 + t)` beyond `r = 40` may be run as guidance only. It is not committed and is not evidence for any label.
  4. A refutation found by computation (R-wit) is checked exactly and recorded.
  5. The controls of §4 are kernel work independent of the targets. They may be built in A1, so that any label A1 issues, including OPEN, stands over green controls.
- **Session A2 (kernel, Lemma L).** Entered only if A1 ends with one of the following:
  - a paper proof of L-coef, L or L-tay, written in RESULT at a commit;
  - a citation of a known theorem that implies one of them, with its statement and hypotheses recorded;
  - an exact refutation.

  A2 carries L-coef or L to the kernel, or the refutation form found.
- **Session A3 (connection).** Entered only after L is proved in the kernel (`lemL_pos`, with K-axioms green), and only after the owner is told that A3 has been reached. A3 formalizes the reduction of RESULT §13.B toward `pairWr_cross_pos`, then G-pairs, G4, G5 and GT, in that order, with the statements of GENEXP-PLAN §3 unchanged. If the reduction does not fit in A3, the partial state is recorded and the unit pauses. A further session needs a new owner decision.

**Kernel work allowed, and on what.**
- No kernel work toward G-row, G-pairs, G4, G5 or GT starts before L is proved in the kernel.
- No kernel proof attempt on L-coef or L starts before a paper proof, or a citation, of one of them is recorded, as above.
- The controls of §4 may be built at any time.
- The G-stop of GENEXP-PLAN §6 is not bypassed. It is lifted only on the condition it names, a uniform bound for G-row, which here is L proved in the kernel together with the reviewed reduction of RESULT §13.B.

**Stops.**
- **P-stop (pause).** If session A1 ends with no paper proof or citation of L-coef, L or L-tay, no viable route under R-ratio, R-tay or R-dual, and no refutation, the unit stops and pauses. RESULT records the findings: what each route reached, the strongest uniform partial statement found, and the precise remaining gap. L, L-coef, G-row, G4, G5 and GT are reported OPEN. No further session follows without a new owner decision.
- **R-dual stop.** If R-dual yields a paper proof of G-row, G-pairs, G4, G5 or GT that does not use Lemma L, it is recorded in RESULT, the unit pauses, and the owner decides. §5 gives no kernel path to those statements without `lemL_pos`.
- **Refutation stop.** If `exists_lemL_lt_zero` is proved, the route of RESULT §13.B is closed and recorded with the same care (§A.29). G-row, G4, G5 and GT stay OPEN. R-dual may continue only within the remaining budget.
- **Resource stops.** PLAN §9 S1–S7 apply, with S4 as amended in §1. A check above 20 minutes, or above 4 GB over the measured baseline, stops, and the partial state is reported.
- **Write stops.** Stops of every automated text write, and suspended operations, stand as recorded (§A.49, §A.51 item 5).

## 6. Decision rule and productivity test

Labels are generated from kernel outcomes over green controls (§4), with the registered statements unchanged. Paper proofs carry the status "proved on paper" and no kernel label.
- **L-coef PROVED** (kernel): the coefficient pattern holds for every `r ≥ 2`; L follows (C-L1).
- **L PROVED** (kernel): Lemma L holds for every `r ≥ 2`.
- **L REFUTED** (`exists_lemL_neg` proved): Lemma L fails as registered. The route of RESULT §13.B is closed in that form only if `exists_lemL_lt_zero` is proved, and G-row is not refuted either way.
- **L-coef REFUTED** (`exists_lemL_comp_coeff_neg` proved): the coefficient pattern fails at the named `r`; L's label is decided separately.
- **G-row, G-pairs, G4, G5, GT:** labelled by GENEXP-PLAN §4, unchanged.
- **Otherwise OPEN,** with the step that failed named.
- A proof for further individual `r` is not reported as a result of any target. An exact computation for more `r` is guidance, not a label.

**Productivity test (§A.31), fixed now.**
- **Gem:**
  - L-coef or L proved for every `r ≥ 2`, in the kernel or on paper, when L-lit finds no prior statement that implies it;
  - an exact refutation of L with a negative value, `exists_lemL_lt_zero` (it closes the route and constrains G-row's proof strategies);
  - any outcome that GENEXP-PLAN §4 already classes as a gem (G4 ∧ G5, GT, G-alt or G-alt-T proved).
- **Not a gem (citation):** L-lit finds a known theorem that implies L-coef, L or L-tay. Lemma L is then a citation. Its kernel form and its application to G-row are ELABORATING; the application to G4, G5 and GT is classed by GENEXP-PLAN §4.
- **ELABORATING:**
  - a uniform partial statement strictly stronger than what RESULT §13.B records, for example the coefficients of `L_r(1 + t)` up to an order growing with `r`, or L on a uniform subinterval of `C ≥ 1`;
  - a kernel proof of the reduction of RESULT §13.B, or of part of it, without L.
- **BORDERLINE:**
  - a refutation of L-coef alone;
  - a route closed without a refutation.
- **CONFIRMING:** the controls of §4, and a kernel proof of a known result's instances.

Novelty stays provisional under the S6 survey still owed (RESULT §8, §13.A), whatever the outcome.

## 7. Scope (unchanged from GENEXP-PLAN §5)

- The model is PLAN §3, unchanged. The exponents are even, `p = 2r` with `r ≥ 2`, only. Lemma L is a statement about polynomials, and its bearing on the model is only through RESULT §13.B and GENEXP-PLAN §3.
- Hypotheses H0–H3 and P6 are all open, and none is adopted. They are thread hypotheses, not items of the posit ledger of `papers/Main.md`. No premise is added, changed or invoked.
- Not claimed:
  - no derivation of the Born rule or of `p = 2`;
  - no statement about growth in `r` beyond what a refutation witness itself shows;
  - no O1 decision;
  - no target for (d);
  - (a) open and unchanged;
  - exclusion kept distinct from derivation (RESULT §6).
- **Three separate obligations.** By `amaybaum`, 2026-12-06, about 11:15Z, given in the coordinating session and recorded at #914 comment 7456448380 (created 2026-12-06T11:14:19Z), quoted verbatim: "Even if the general exponent theorem succeeds, three separate obligations remain:
  - Mathematical exclusion: establish why alternative exponents prohibit nonmonomial transformations under the specified conditions.
  - Physical applicability: derive those conditions from OI foundations.
  - Physical selection: establish why the accessible dynamics must support nonmonomial transformations."

  This amendment addresses only the first, and only for even exponents `p = 2r ≥ 4`, through Lemma L. It says nothing on physical applicability or physical selection, and no outcome under it bears on either.
- The deferral and suspension table of PLAN §8 is preserved, and S7 of PLAN §9 applies to any sentence that would bear on (a) or (d).
- No manuscript, ledger or status surface is changed. A bearing on Main goes to the coordinator for §A.25 handling.

## 8. Invariant → checkpoint

| Property asserted of the execution | Checkpoint that measures it |
|-|-|
| Registered statements unchanged | Diff of each statement's text in the module against §§2–3 at the accepted commit; any elaboration-only change recorded in RESULT with its reason before any proof attempt |
| No existing declaration changed | `git diff` of `BornExpThreshold.lean` from the accepted commit shows added lines only |
| Literature before any proof attempt | L-lit recorded in RESULT at a commit that precedes the first commit of any proof attempt (paper or kernel) |
| Controls green before any label | §4 controls compiled and recorded in RESULT before the label |
| Kernel results sound | GENEXP-PLAN §9 recipe: no error, no `sorry`, `admit` or `native_decide`; axiom lines within K-axioms |
| S4 as amended | Baseline measured as in §1 and recorded; each file check's time, peak memory and excess over the baseline recorded; an excess above 4 GB or a time above 20 minutes recorded as a stop |
| Session gates | RESULT records the first and last commit of each session, with commit times, and the condition met at entry to A2 and A3 |
| G-stop not bypassed | No kernel work toward G-row, G-pairs, G4, G5 or GT in a commit that does not descend from the commit proving `lemL_pos` |
| Guidance computation not cited as evidence | RESULT text review: no label cites a computation outside the kernel |
| At most one helper agent at a time | Each helper agent recorded in RESULT with its start and end commits; no two intervals overlap |
| P-stop honoured | When the P-stop is reached, RESULT records it with the findings, and no later commit under this amendment adds proof work |
| Statuses unchanged | No diff under `papers/`, `book/`, or other threads' files; review of RESULT against §7 |

## 9. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #914 comment 7456405760 | authorization, S4 correction | provenance; quoted |
| #914 comment 7456448380 | scope: the three separate obligations (§7) | provenance; quoted |
| #914 comments 7455557074, 7455080431; #1059 comment 7453643987 | standing authorizations and conditions (via GENEXP-PLAN.md, PLAN.md) | provenance; quoted there |
| RESULT.md §13 and `BornExpThreshold.lean` at `7dc372e8` (branch) | reduction, controls, session-1 record | branch content of this thread; lands with the thread's record, not before it |
| #1797 comment 7456200220, independent review of session 1 | rulings on S4 and the reduction | provenance; its findings are applied in RESULT §13 |
| Independent review of this amendment (posted on #1797) | S4 measurements, elaboration of the statements | provenance; its findings are applied here |
| RESULT.md §9 of the finite-capacity thread at `6fb192ab` (branch `research/fincap-1070-20261206`) | an import-only measurement for a different import set (§1) | provenance; not a baseline for this module |
| Mathlib at `db584cd6` | Chebyshev polynomials, proof tools | pinned dependency |
| The sources of L-lit | literature | external, independently checkable |

No off-`main` content supports a claim of this amendment; it makes none.
