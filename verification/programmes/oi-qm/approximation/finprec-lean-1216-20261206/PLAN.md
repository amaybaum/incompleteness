# FINPREC-LEAN-1 (#1216): carrier growth of finite step-local realizations of a quantum gate, plan r2

- **Accountable Issue:** #1216 (OI-QM-APPROX-1). Parent programme #1169.
- **Authorization:** owner `amaybaum`, 2026-12-06, #914 comment 7453478218, item 2: "I authorize all
  five parallel research threads: ... #1216 — Finite-precision operational equivalence." Item 3:
  "I explicitly authorize writing and building Lean modules within each thread's independently
  accepted bounded plan." Owner direction for this thread, recorded verbatim at #914 comment
  7453648060: "investigate exact mathematical bounds, equivalence conditions and separating
  counterexamples." No Lean development before this plan is accepted.
- **Drafting snapshot `D`:** `origin/main` = `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`. `Main:n` is
  line n of `papers/Main.md` at `D`; "OB/" is `verification/lean-mathlib/OIBridge/`.
- **Branch:** `research/finprec-lean-1216-20261206`. Record directory, when landed:
  `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/`.
- **Status:** accepted after independent review (REVISE, then CONFIRMED WITH NITS, nits applied).
  Revision r2 applied REVIEW-1 (B1–B4, N1–N9); r2a applies REVIEW-2's nits n1–n4. r1 is kept as
  `PLAN-r1.md`. Nothing here is adopted, promoted or proposed for the manuscripts.
  No premise is introduced.

***

## 1. Question

Level B of #1216 asks for one reusable mechanism that approximates a whole class of experiments,
adaptive choices and repeated composition included, to arbitrary finite precision. Any dependence of
resources on ε and on the horizon is to be declared. Level B therefore permits horizon-dependent
resources, and a result showing that growth is forced does not refute Level B: it fixes the growth
that must be declared.

Main's realizations, with supplied quantum data, meet the finite-horizon simulation form: one finite
reversible realization with one fixed map per instrument for fixed (d, m, K, ε) (Main:578–:588,
:610). Unit 1 §0 classifies this as Level A, met in three forms, none OI-derived; it is not
OI-derived Level B.

This thread asks how a finite realization's carrier must grow with the horizon and the precision when
it reproduces one quantum gate applied repeatedly, under step-locality (§4):

- **Q2 (main target, finite-horizon carrier law).** At horizon K and precision ε, what is the least
  carrier N*(K, ε) of a finite step-local realization of the gate? Exact bounds at ε = 0, then the
  dependence on ε and on the Diophantine type of the gate angle.
- **Q1 (base case, horizon-uniform gap).** What is the least error, uniform over all horizons, that
  such a realization can attain, and when is it zero?
- **Q3 (stochastic finite models).** Do the Q1 and Q2 answers hold for finite stochastic models with a
  fixed transition matrix per gate?

Q2 is the finite-precision counterpart of Main:572 (no fixed finite realization is exactly equivalent
to a qubit) and of Main:588 clause (5) (capacity of the constructed realization).

## 2. What exists (§A.19 search at `D`)

Searched: `papers/`, `book/`, `verification/` and the Lean modules, for approximation, epsilon,
Realization, Stability, D14, telescoping, recurrence, periodic, irrational rotation, horizon-uniform.

| Item | Where | Layer | Bearing |
| --- | --- | --- | --- |
| Gluing realization, ε-form, adaptive, one fixed map per instrument | Main:578–:584 | paper | Finite-horizon simulation; clause (3), :584, is step-locality |
| Capacity of the constructed realization; universal floor Ω(K) on memory-chain families | Main:588 | paper | Q2's comparison (§3, T2 note) |
| Adaptive diamond telescoping | Main:608 | paper | Not in the kernel |
| Uniform continuum realization (π̂ exists; the net rounding is step-local by construction) | Main:610, :614 | paper | Fixed (d, m, K, ε) |
| Classical-dimension obstruction | Main:572 | paper, unboundedness imported [55] | Exact, prepare-measure; Q2's anchor |
| Per-horizon qualifier load-bearing | Main:510 | paper | Context only: d = d(K) there is the dimension of the quantum representation of the intervened process. Q2 is the converse question, finite classical carriers reproducing a quantum gate |
| Zero entropy rate of the visible factor | `papers/Structure.md`:1214 | paper | Related; information, not ε-tracking |
| No finite carrier, stochastic Γ included, induces `rot` with exact statistics | `reconstruction/apparatus-1-20261107/DESIGN.md`:955–:977 | paper, Perron–Frobenius imported | Covers Q1's and Q3's exact case; T1 is its deterministic case |
| Horizon-uniform apparatus open (Option T1-U) | `reconstruction/drafts/tune-1-20261111/TUNE-1-STEP3A-r3.md`:826–:829 | record | Answered by T1 for `rot` under step-locality |
| Whether a finite bijection meets unbounded horizons (AW-OA2-2) | `reconstruction/oa-2-20261112/OA-2-REPORT-r3.md`:150, :715, :883 | record | Same |
| Units 1–3 | `approximation/unit1/`, `unit2/REPORT-r3.md`, `unit3/REPORT-r3.md` | paper [A]/[W] | Different object: δ-forms in `FiniteOperationalTheory` at fixed horizon |
| Two-state composing interfaces, K = 3 | `approximation/finite-precision-equivalence-914-20261202/` | paper | Different class: two ontic states, one menu |
| `dense_angles`, `rot_pow`, `rot_add_int_mul_two_pi` | OB/DiscreteCompletion.lean:518, :355, :359 (namespace `DiscreteCompletion`) | kernel | Reused |
| `rot`, `rot_mul`, `rot_zero` | OB/StateMixingCoupling.lean:45, :114, :119 | kernel | The benchmark is defined from these |
| `ChanWithin`, `KrausDense`, `krausDense_of_denseControl` | OB/DiscreteCompletion.lean:39, :52; OB/DenseInstrumentBridge.lean | kernel | Instrument density without rate; context |
| `RevReal`, `S_imp_D`, `finite_horizon_equivalence` | OB/Equivalence.lean:157, :422, :462 | kernel | Per-horizon existence |
| Permutation-order periodicity | OB/RootedRecurrenceBridge.lean:47, :60; OB/CycleFibreHull.lean:105, :128 | kernel | Pattern reused |

**Literature (Step 4).**
- The exact obstruction for finite nonnegative or stochastic realizations is standard in
  positive-systems theory, by Perron–Frobenius: Benvenuti and Farina, "A tutorial on the positive
  realization problem", IEEE TAC 49 (2004).
- That a finite deterministic autonomous system has eventually periodic output is standard.
- Memory against sequence length for temporal correlations frames Q2 and is cited with any Q2 result:
  Budroni, Fagundes and Kleinmann (arXiv:1902.06517); Spee et al. (arXiv:2004.14854); Vieira and
  Budroni (arXiv:2104.02467; arXiv:2402.16789). Budroni, Vitagliano and Woods (arXiv:2005.04241)
  record that unbounded classical memory simulates every temporal correlation, the direction of T1e.
- No source found states T1's constant 1/2 or the bound K − 1 ≤ N*(K, 0). Both are claimed only as
  results of this thread, not as new mechanisms.

**Difference from unit B (unit 3) and the #914 two-state line.** Unit 3, landed through PR #1596
(closed; its branch no longer exists), studies δ-forms of the structure rules inside the
complex-matrix kinematics at fixed horizon, on paper. The two-state line studies one menu at K = 3
with two ontic states. This thread studies finite carriers of every size, over all horizons, with
exact bounds in the kernel. It duplicates and overwrites neither.

## 3. Lean propositions

New module `FinPrecHorizon.lean` in the record directory: `import OIBridge.DiscreteCompletion`, with
`open OIBridge.StateMixingCoupling OIBridge.DiscreteCompletion`. Checked with `lake env lean`.
Nothing under OB/ changes. Mathlib names marked "to confirm" are checked at the first build.

```lean
namespace OIBridge.FinPrecHorizon

/-- The quantum benchmark, from the kernel's rotation: prepare `|0⟩`, apply `rot θ` `k` times,
read in the fixed basis; the probability of outcome `0`. -/
noncomputable def gateLaw (θ : ℝ) (k : ℕ) : ℝ := ‖((rot θ) ^ k) 0 0‖ ^ 2

/-- A finite step-local realization: carrier `C`, one bijection `g` for the gate, applied once
per gate step (a clock, a counter or any hidden register is part of `C`), initial weight `μ`,
response `ξ`. -/
noncomputable def realizedLaw {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    (k : ℕ) : ℝ :=
  ∑ c, μ c * ξ ((g ^ k) c)

/-- Control C3: the benchmark is the rotation's Born weight (via `rot_pow`). -/
theorem gateLaw_eq (θ : ℝ) (k : ℕ) : gateLaw θ k = Real.cos (k * θ) ^ 2
```

**T2: the main target, registered now.**

```lean
/-- T2-exact (registered): an exact finite step-local realization to horizon `K` of an
irrational gate needs at least `K - 1` carrier states. No normalization of `μ`, `ξ`. -/
theorem card_ge_of_exact_to_horizon {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K ≤ Fintype.card C + 1

/-- T2-table (registered): `K + 1` states suffice exactly, with a valid law (a `(K+1)`-cycle
and a table response). -/
theorem exact_to_horizon_table (θ : ℝ) (K : ℕ) :
    ∃ (g : Equiv.Perm (Fin (K + 1))) (μ ξ : Fin (K + 1) → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k

/-- T2-sharp (registered): the lower bound improves to `K`. Route: as T2-exact, with
`charpoly P` vanishing at 1 (P fixes the all-ones vector), so the equations at k = 0, 1 give a
2×2 Vandermonde system on z, z̄. -/
theorem card_ge_of_exact_to_horizon' {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K ≤ Fintype.card C

/-- T2-exact+ (registered): the exact value; with T2-table, `N*(K, 0) = K + 1`. Status: paper
argument in REVIEW-2 (the cycle-root count and the single-cycle periodicity case); kernel route
not fixed. -/
theorem card_ge_succ_of_exact_to_horizon {C : Type*} [Fintype C] (g : Equiv.Perm C)
    (μ ξ : C → ℝ) {θ : ℝ} (hθ : Irrational (θ / Real.pi)) (K : ℕ)
    (h : ∀ k ≤ K, realizedLaw g μ ξ k = gateLaw θ k) : K + 1 ≤ Fintype.card C

/-- T2a (registered): a `q`-cycle tracks to horizon `K` within the rational-approximation error. -/
theorem tracks_of_approx (θ : ℝ) (K q : ℕ) (hq : 0 < q) (p : ℤ) :
    ∃ (g : Equiv.Perm (Fin q)) (μ ξ : Fin q → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k ≤ K, |realizedLaw g μ ξ k - gateLaw θ k| ≤ K * |θ - p * Real.pi / q|
```

T2-exact and T2-table together give K − 1 ≤ N*(K, 0) ≤ K + 1 for irrational θ/π, and with
T2-exact+ N*(K, 0) = K + 1. Route for
T2-exact: with P the permutation matrix of `g` and a_k = μᵀPᵏξ, Cayley–Hamilton
(`Matrix.aeval_self_charpoly`, to confirm) gives Σⱼ χⱼ a_{k+j} = 0 for χ = charpoly P, of degree N.
The benchmark is b_k = 1/2 + zᵏ/4 + z̄ᵏ/4 with z = e^{2iθ}. If a = b on 0..K and K − N ≥ 2, then
χ(1)/2 + χ(z)zᵏ/4 + χ(z̄)z̄ᵏ/4 = 0 for k = 0, 1, 2. The nodes 1, z, z̄ are distinct, so a 3×3
Vandermonde (`Matrix.det_vandermonde`, to confirm) forces χ(z) = 0. Then z is an eigenvalue of P over ℂ (charpoly mapped to ℂ; a nonzero kernel
vector of z·1 − P, lemma name to confirm),
P^{orderOf g} = 1 makes z a root of unity, and θ/π is rational, a contradiction.

The T2 note for RESULT.md states the comparison with Main:588: an exact single gate to horizon K
needs about log₂ K bits of carrier, against clause (5)'s O(K·…) upper bound for the general
construction and its Ω(K) floor on memory-chain families. The result does not strengthen that floor.

T2c, the ε-dependent and Diophantine-dependent law, is not registered here. By T2a, convergents give
N*(K, ε) ≲ √(K/ε) for badly approximable θ/π, and Liouville angles can need far fewer states.
Mixtures over several cycles are not settled by continued fractions alone. T2c is registered by an
amendment to this plan, reviewed for that change alone, before its proof is attempted.

**T1: the base case.**

```lean
/-- T1a: no finite step-local realization tracks an irrational gate within less than 1/2 at all
horizons. -/
theorem horizon_gap {C : Type*} [Fintype C] (g : Equiv.Perm C) (μ ξ : C → ℝ)
    {θ : ℝ} (hθ : Irrational (θ / Real.pi)) {η : ℝ} (hη : 0 < η) (k₀ : ℕ) :
    ∃ k : ℕ, k₀ ≤ k ∧ 1 / 2 - η < |realizedLaw g μ ξ k - gateLaw θ k|

/-- T1b: the fair coin attains error at most 1/2 at every horizon. -/
theorem coin_le_half (θ : ℝ) (k : ℕ) :
    |realizedLaw (1 : Equiv.Perm (Fin 1)) (fun _ => 1) (fun _ => 1 / 2) k - gateLaw θ k| ≤ 1 / 2

/-- T1c: rational angles are realized exactly (a cycle of length `q` with a table response). -/
theorem exact_of_not_irrational {θ : ℝ} (hθ : ¬ Irrational (θ / Real.pi)) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ), (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧
      (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧ ∀ k, realizedLaw g μ ξ k = gateLaw θ k

/-- T1d: `→` from `horizon_gap`, `←` from `exact_of_not_irrational` (§A.34). -/
theorem uniform_iff (θ : ℝ) :
    (∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ) (ε : ℝ), ε < 1 / 2 ∧
        ∀ k, |realizedLaw g μ ξ k - gateLaw θ k| ≤ ε) ↔ ¬ Irrational (θ / Real.pi)

/-- T1e, countercontrol on finiteness: an unbounded step counter tracks every gate exactly. -/
theorem counter_exact (θ : ℝ) :
    ∀ k : ℕ, (fun n : ℤ => Real.cos (n * θ) ^ 2) (((Equiv.addRight (1 : ℤ)) ^ k) 0) = gateLaw θ k

/-- T1f, countercontrol on step-locality: with a schedule, a finite carrier tracks within any ε
at every horizon. -/
theorem compiled_tracks (θ : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (g : Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ) (s : ℕ → ℕ),
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ k, |realizedLaw g μ ξ (s k) - gateLaw θ k| ≤ ε
```

Route for T1a: P = `orderOf g` > 0 (`orderOf_pos`, `pow_orderOf_eq_one`) makes the realized law
P-periodic; along k = r + Pj it is a constant c. The benchmark there is ½(1 + cos(2rθ + j·2Pθ)).
`dense_angles` is applied to β = 2Pθ, using `Irrational (2Pθ/π)` (natural-multiple lemma, name to
confirm). It gives an integer multiplier, possibly zero or negative. A forward form is derived: aim
at a target in (0, δ) to exclude the zero multiplier, take a positive return, and step beyond k₀.
The benchmark then comes within any δ′ of 1 and of 0, and max(|c − 1|, |c|) ≥ 1/2.

Route for T1f (control C5): a q-cycle with μ = δ₀ and ξ(i) = cos²(iπ/q), and s(k) = round(kθq/π)
mod q, gives error ≤ π/(2q) at every k; q ≥ π/(2ε).

**Q3** is stated in the same forms with `μ ⬝ᵥ (Γ ^ k) *ᵥ ξ` for a row-stochastic `Γ`, registered by an
amendment to this plan, reviewed for that change alone, before any attempt. Its exact case has a paper proof in apparatus-1 §5.3. The kernel gap is
exactly the peripheral-spectrum fact: the unit-modulus eigenvalues of a finite stochastic matrix are
roots of unity, which the kernel does not contain. Q3 stays open unless proved.

## 4. Hypotheses and status

| Hypothesis | Where used | Status |
| --- | --- | --- |
| Finite carrier | T1a, T1d, T2 | The class studied, not a premise of OI. It is the scope of Main's constructed realization (Main:578) and of results stated on a finite representative (posit ledger, Main:740). Main's Definition (Main:42, Lemma 1 at :48) makes only the observer finite. T1e shows finiteness is load-bearing |
| Step-locality: the k-fold gate protocol is run as k applications of the gate's fixed map | T1a, T1d, T2 | The class studied, stated for Main's realization by clause (3), Main:584. Main:610 (i) asserts only that some R-protocol π̂ exists. T1f shows step-locality is load-bearing |
| `θ/π` irrational | T1a, T1d, T2-exact, T2-sharp | Mathematical condition on the benchmark; T1c shows it is load-bearing |
| Peripheral spectrum of stochastic matrices | Q3 | Standard [L], not in the kernel; open here |

The benchmark `rot θ` is quantum data used only as the comparator (§A.29). No physical assumption is
introduced. The results bound what finite step-local realizations can do; they say nothing about
whether OI sources any gate.

## 5. Outcome labels and decision rule (fixed now)

Per proposition: **PROVED** (kernel: the file checks with `lake env lean`, no `sorry`, `#print
axioms` shows at most `propext`, `Classical.choice`, `Quot.sound`); **REFUTED** (a kernel-checked
counterexample to the statement as written); **OPEN** (neither, with the remaining gap stated).

- Each T2 or Q3 proposition receives a label only for a statement committed to the branch before its
  proof is attempted. A form found during an attempt is committed as a new proposition before it is
  labelled, and RESULT.md records it as found in discovery, not preregistered.
- A statement is reformulated only by weakening it, recorded beside the original.
- T1d is reported PROVED only if both directions are PROVED, each with its named witness. RESULT.md
  states it as a dichotomy: every finite step-local realization of the gate is exact (θ/π rational)
  or has asymptotic error at least 1/2.
- Controls, all green before the T1 or T2 verdict is printed:
  - C1, T1c at θ = π/2: a rational case is realized exactly, so irrationality is load-bearing.
  - C2, T1b: the constant 1/2 is attained, so it is exact.
  - C3, `gateLaw_eq`: the benchmark is computed from the kernel's `rot`, not a surrogate formula.
  - C4, T1e: finiteness is load-bearing.
  - C5, T1f: step-locality is load-bearing.
  - C6, T2-table: the T2 lower bound is within 2 of an attained value (within 0 with
    T2-exact+).
- A constant above 1/2 in T1a would contradict C2 and is a defect signal, not a result.
- **Productivity (§A.31).** T1 is a kernel proof, without imported theorems, of the deterministic case
  of apparatus-1 §5.3, with its ε-form; the ε-form is an immediate corollary of §5.3's decomposition.
  T1 answers OA-2's AW-OA2-2 and TUNE-1's Option T1-U for the `rot` gate under step-locality. It is
  the base case, not the gem. The productivity test applies to T2: a gem iff T2-exact is PROVED (a
  linear carrier law with no counterpart on `main`) and either constrains the growth Level B must
  declare or exposes a hidden assumption.

**Expected reading if T1 and T2-exact close, scoped.** Every Level-B class that contains a gate with
θ/π irrational, realized step-locally with one fixed map per gate, inherits T1a and T2-exact by
restriction. The finite-horizon form of Main:578–:610 is then the strongest form available to finite
step-local realizations, and the carrier must grow at least linearly in K for exact tracking. This
is forced growth, which Level B permits when declared; it is not a refutation of Level B. The
restriction to one gate and one read loses the adaptive, intermediate-read and composition content
of Level B: sound for these lower bounds, and nothing more. The results do not cover infinite
carriers (T1e), compiled protocols (T1f), or stochastic models unless Q3 closes.

## 6. Stops

- Lean is unavailable, or a change under OB/ is needed: stop and request it from the coordinator with
  the exact text.
- T1a or T2-exact is not PROVED after bounded effort (about two working sessions each): report OPEN
  with the gap. T2-exact does not depend on T1 and may proceed in parallel.
- A kernel or record statement already proving a registered proposition is found: stop, report,
  reuse it.
- A literature source states T1's constant or T2-exact: record it, re-scope the novelty claim and
  continue with the kernel proof only.
- No simulation is run. The only computations are Lean `decide` or `norm_num` checks inside proofs.
- Any step outside this plan's scope (manuscripts, OB/, GitHub writes, workflows): stop.

## 7. Goal link (§A.47)

Serves #1216, ranked foundational by the owner (2026-11-09). It decides, for finite step-local
realizations of one gate, whether Level B can be uniform in the horizon, and what carrier growth
with K and ε is needed: the finite-precision counterpart of Main:572 and of Main:588 clause (5)'s
capacity. It does not presuppose the answer.

## 8. §A.42 item 8 trace

| Reference not on `main` | Claim it is attached to | Classification |
| --- | --- | --- |
| #914 comments 7453478218, 7453648060 | Authorization and owner direction (header) | provenance; quoted |
| #1216 body and comments | Level definitions (§1) | provenance; restated here |
| PR #1596, PR #1738 (closed) | Scope distinction (§2) | provenance; the content used is on `main` (unit 3; `finite-precision-equivalence-914-20261202/`) |
| Benvenuti–Farina 2004; arXiv:1902.06517, 2004.14854, 2104.02467, 2402.16789, 2005.04241 | Literature (§2) | provenance; no claim rests on them |

Every result this thread reports will rest on the Lean file in the record directory, checked against
the OB/ modules at the pinned `main` commit. Its support is on the branch until landing and on
`main` after it.

## 9. Deliverables

`PLAN.md` (this file) and `PLAN-r1.md`. After acceptance: `FinPrecHorizon.lean`, with the registered
statements committed before their proofs are attempted, then `RESULT.md` with the exact statements,
labels, controls and open items. Pushed to the branch at milestones the coordinator names.
