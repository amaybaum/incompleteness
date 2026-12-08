# READINESS BUDGET: bounded plan (#1794)

**Status.** Independently reviewed: review 1 of `2ba549bf` (REVISE), review 2 of `f5266822`
(REVISE) and review 3 of `73067fab` (ACCEPT), each applied; review 3's optional nits are applied at
`59c28158`. Executed: the kernel file and `RESULT.md` in this directory record the outcome, whose
independent result review is ACCEPT (PR #1803 comment 7456363187). Sources read at
`be73d0a375e223d4f21f4d29d4775145e2614ca6` (main plus the observer-foundations Q1 record), and the
R3 record at `79184fa0` on `research/obsfound-r3-1794-20261206`, section 14.8 and its
readiness-budget paragraph (under review; cited for orientation only, no statement here uses it as
a premise).

**Accountable Issue.** #1794 (OI-OBS-FOUND). Related, read-only: #1147 (O-RDY), #1305 (GAMMA-1),
#1112 (ARROW-1). #1147's existing block is not lifted; this plan executes no O-RDY obligation.

**Authorization.** Owner decision (`amaybaum`, 2026-12-06T10:00Z, #914 comment 7455557074),
verbatim: "Readiness budget, hosted under #1794, without lifting #1147's existing block. ... For
the readiness budget, make the possible common origin of H-prep, the past hypothesis and the
conditioning clause of posit (iv) an explicit scientific hypothesis to investigate. Distinguish a
nonuniform global initial law, observer-relative conditioning within a uniform law, and physical
selection of configurations. Investigate conservation and redistribution of statistical departures
from uniformity, including light-cone bounds, correlations, conditioning costs, setting
independence and time-reversal constraints. Do not assume that the three existing requirements are
equivalent merely because they depend on related statistical resources. Seek derivations in both
directions where appropriate, and counterexamples where they are independent. Prepare short
bounded research plans, using existing Lean groundwork. I authorize Lean-driven discovery within
those scopes following independent plan acceptance." Execution starts only after independent
acceptance of this plan. No premise adoption, freeze, merge or `workflow_dispatch` is authorized.

**Owner check** (`amaybaum`, about 2026-12-06T10:14Z, recorded at #914 comment 7455723609),
verbatim: "Existence: Can ready configurations exist naturally within the underlying system?"
"Accessibility: Can an embedded observer locate and utilize those configurations?" "Renewability:
Can the observer repeatedly obtain readiness without exhausting its available resources?" "This
distinction also connects naturally to R3's capability ladder." Section 4 applies it.

**Goal link (§A.47).** #914 (OI–QM reconstruction), through #1794's H-prep and OF-4 questions. The
work decides, at the stated scope, which logical relations hold between three requirements the
corpus states separately (H-prep, a past hypothesis, and the record-conditioning clause of posit
(iv)): which implications hold, with what cost, and which fail by counterexample; and, for
readiness, what existence, accessibility and renewability each cost. It decides this whichever way
the directions come out.

***

## 1. Question

Observers need ready states (H-prep), the visible world shows an arrow, and posit (iv) selects "the
maximal-entropy invariant measure compatible with the observer's records". Each needs a departure
from the invariant, maximal-entropy law. **Hypothesis CO (common origin), registered as a
hypothesis, not a premise:** the three are one statistical resource, the departure
`D(μ‖U) = log|Ω| − H(μ)`, conserved by every `U`-preserving bijection and redistributed locally.

Three explanations of a departure are kept apart throughout:

- **(N) nonuniform global initial law:** the initial law `P` has `D(P‖U) > 0`.
- **(C) observer-relative conditioning within a uniform law:** the global law is `U`; the
  description law is `U(· | E)` for a record event `E` with selection probability `U(E)`.
- **(S) physical selection of configurations:** the law is uniform on a configuration set `Ω*`
  that the dynamics leaves invariant; no complement is sampled, so there is no selection
  probability.

As a law on `Ω`, (S) is an invariant (N) law with `D = log(|Ω|/|Ω*|)` (`RB-3c`(iv)). No finite
kernel statement distinguishes (S) from an invariant (N) law: whether the complement is sampled is
a matter of interpretation. The mathematical contrasts are two: invariant versus non-invariant laws
(`RB-3c` against `RB-3a`, `RB-4`), and conditioning versus a global law, which differ in cost
(`D_∞` against `D`, `RB-3b`). Posit (iv)'s clause reads as (C) or as (S) depending on whether
"invariant" or "compatible with records" governs when the record event is not invariant; the plan
treats that as an open reading question and proves what each reading supplies.

Three kinds of result are kept distinct: **mathematical discovery** (a statement about finite
bijections and the kernel's `leap`); **physical applicability** (whether OI's substratum satisfies
the hypotheses, which is conditional on ledger items (iv), (viii), (x), (xiii)); **foundational
derivation** (whether any premise is eliminable). This plan aims only at the first, and reports the
second as conditional. It derives no premise and changes no premise status.

The owner's two layers for readiness are separated. The **dynamical** layer (which rules forbid
local preparation from a fixed environment) is Q1, R3, and the pending R1 and R2; this plan does not
touch it. The **statistical** layer (preparation consumes departure present elsewhere) is this
plan's subject, and is stated for every rule in the class.

## 2. Existing groundwork (checked on the base commit)

| Identifier | Module | Use |
| --- | --- | --- |
| `relEnt`, `unif`, `push`, `evolve`, `relEnt_evolve_unif`, `relEnt_unif` | `OIBridge/PrepRegressBudget.lean`, `OIBridge.PrepRegressBudget` | sum-form `D(p‖μ)`; conservation; `D(p‖u) = log|S| − H(p)` |
| `multi_record_bound`, `mismatch`, `comparison_bound` | same | record cost; the comparison-law pattern |
| `marg`, `entropy`, `sum_mul_log_le`, `entropy_le_log_card` | `OIBridge/FiniteEntropy.lean`, `OIBridge.FiniteEntropy` | pushforward law; Gibbs |
| `CouplingGraph`, `ball`, `iterate_dependsOnlyOn_ball`, `Conf`, `confRestrict` | `OIBridge/RegionTower.lean`, `OIBridge.RegionTower` | the causal cone (Main §3.3); region configurations |
| `glob`, `patch` | `OIBridge/QuasilocalAlgebra.lean`, `OIBridge.QuasilocalAlgebra` | global ↔ region configurations |
| `leap`, `swapLayer`, `leapEquiv`, `leapEquiv_symm_apply` | `OIBridge/SecondOrderCircuit.lean` | the update of (xiii), any `F` |
| `Rule`, `gateRegion`, `leapFiniteRange` | `OIBridge/SecondOrderLayer.lean`, `OIBridge/SecondOrderDrive.lean` | finite-range data of `leap`; `gateRegion ρ i` contains `i` |
| `waveF` | `OIBridge/SubstratumInterfaceAudit.lean` | `X-6`'s instance (`waveF d L q α`) |
| `HoldsRecord` | Q1 record `lean/ObsFoundRecord.lean`, `ObsFound` | the record notion; restated verbatim in the plan file (that file is not an importable module) |

`RB-4b` follows the `reverse_pow` pattern of `OIBridge/MeasuredReciprocity.lean`. Mathlib's
`InformationTheory.klDiv_map_le` (import `KullbackLeibler.DataProcessing`) may replace `RB-1c`
through a bridge if that is shorter. Not available: Pinsker's inequality at the pinned Mathlib; a
law-level Loschmidt statement; a cone-localized departure bound.

## 3. Registered statements

New definitions, in the plan's own file `lean/ReadinessBudget.lean`, namespace `ReadinessBudget`
(nothing is added to `OIBridge`):

```lean
open OIBridge.PrepRegressBudget OIBridge.FiniteEntropy OIBridge.RegionTower
  OIBridge.QuasilocalAlgebra

/-- `g` is balanced: it pushes the uniform law to the uniform law. -/
def Balanced {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (g : α → β) : Prop :=
  marg (unif α) g = unif β

/-- The uniform law on a nonempty finset `E`: `U(· | E)`. -/
noncomputable def condUnif {α : Type*} [DecidableEq α] (E : Finset α) (a : α) : ℝ :=
  if a ∈ E then (E.card : ℝ)⁻¹ else 0

/-- A law: nonnegative, total mass one. -/
def IsLaw {α : Type*} [Fintype α] (p : α → ℝ) : Prop := (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1

/-- Readiness: the law of the readout `r` under `p` is a point mass. -/
def ExactlyReady {α β : Type*} [Fintype α] [DecidableEq β] (p : α → ℝ) (r : α → β) : Prop :=
  ∃ y, marg p r = fun z => if z = y then 1 else 0

/-- Q1's record notion (`ObsFound.HoldsRecord`), restated verbatim. -/
def HoldsRecord {S V Z : Type*} (φ : S → S) (o : S → V) (P : Set S) (t : ℕ) (q : S → Z) : Prop :=
  ∃ d : V → Z, ∀ s ∈ P, d (o (φ^[t] s)) = q s

/-- The cone map: `R`'s configuration at `t` as a function of the configuration on
`ball G R t` at `0`, read through any completion `s₀` (independent of `s₀` by
`iterate_dependsOnlyOn_ball`). -/
def coneMap {ι Q : Type} [DecidableEq ι] (φ : (ι → Q) → (ι → Q)) (G : CouplingGraph φ)
    (R : Finset ι) (t : ℕ) (s₀ : ι → Q) : Conf (ball G R t) Q → Conf R Q :=
  fun y => glob R (φ^[t] (patch (ball G R t) s₀ y))
```

**Readiness.** A region `R` is *ready* at `t` under a law when `ExactlyReady` holds for its
readout `glob R` at `t` (on `leap`'s carrier, for the pair `Q = V × V`: R3's "prepared"). Readiness
of the current slice alone (R3's "slice prepared") is `ExactlyReady` for the slice readout; it
costs `|R|·log|V|` by one more balanced projection (`RB-1d`). A *record* is `HoldsRecord`.

Tags: **T** target, **C** control, **X** countercontrol; **E**, **A**, **R** mark existence,
accessibility and renewability (section 4). Each of `RB-*` is a separate question with its own
status.

**RB-1 (C), tools.**
- `RB-1a`: reuse `relEnt_evolve_unif`.
- `RB-1b`: `relEnt_nonneg : IsLaw p → 0 ≤ relEnt p (unif α)` (from `relEnt_unif`,
  `entropy_le_log_card`).
- `RB-1c`: `relEnt_marg_le (hp : IsLaw p) (hg : Balanced g) :
  relEnt (marg p g) (unif β) ≤ relEnt p (unif α)`. Route: `sum_mul_log_le` against
  `q a = marg p g (g a) · unif α a / unif β (g a)`, a law by `hg` (the pattern of
  `comparison_bound`).
- `RB-1d`: `balanced_comp`; `balanced_restrict (hAB : A ⊆ B) : Balanced (confRestrict hAB)`.
- `RB-1e`: `relEnt_condUnif (hE : E.Nonempty) :
  relEnt (condUnif E) (unif α) = Real.log (Fintype.card α / E.card)`.

**RB-2 (T, E), light-cone readiness budget.**
- `RB-2a` (finite carrier, any finite-range bijection):
  `cone_budget [Fintype ι] [Fintype Q] [DecidableEq Q] (φ : Equiv.Perm (ι → Q))
  (G : CouplingGraph ⇑φ) (R : Finset ι) (t : ℕ) (s₀ : ι → Q) (p : Conf (ball G R t) Q → ℝ)
  (hp : IsLaw p) : relEnt (marg p (coneMap ⇑φ G R t s₀)) (unif (Conf R Q)) ≤
  relEnt p (unif (Conf (ball G R t) Q))`. Balancedness of `coneMap` follows from `φ` preserving
  `U`, the cone lemma and `RB-1d`.
- `RB-2b` (any site set, the update of (xiii) with any `F`): the same conclusion for
  `ρ : Rule ι V`, `φ = leap ρ.F`, `G = (leapFiniteRange ρ).toCouplingGraph`, with `[Fintype V]`,
  `[DecidableEq V]`, `[AddCommGroup V]` and **no** `Fintype ι`. Route: `Balanced (coneMap …)` by
  induction on `t`: one step from `ball G R (k+1)` to `ball G R k` is `(p, c) ↦ (c, F c − p)` with
  `c` on the larger set, so every fibre has `|V|^(2·|ball (k+1) \ ball k|)` points (uses
  `i ∈ gateRegion ρ i`).
- `RB-2c` (tightness): for `RB-2a`'s data and every `r : Conf R Q`, the law
  `condUnif (Finset.univ.filter (fun y => coneMap ⇑φ G R t s₀ y = r))` has relative entropy exactly
  `Real.log (Fintype.card (Conf R Q))` and pushes to the point mass at `r`.
- Corollaries stated, not separate questions: readiness of `R` at `t` needs cone departure
  `≥ |R|·log|Q|`; for disjoint `R₁`, `R₂` both ready at `t`, `RB-2a` on `R₁ ∪ R₂` gives
  `≥ (|R₁| + |R₂|)·log|Q|` in `ball G (R₁ ∪ R₂) t` (no reuse of one deficit for two
  simultaneously ready regions).

**RB-3 (T), the three explanations.**
- `RB-3a` (E, (C) ⇒ (N) in the cone): for `RB-2a`'s data and nonempty `E : Finset (Conf R Q)`,
  with `P := condUnif (Finset.univ.filter (fun x => glob R (φ^[t] x) ∈ E))` on `ι → Q`:
  (i) `relEnt P (unif _) = Real.log (Fintype.card (Conf R Q) / E.card)`;
  (ii) `relEnt (marg P (glob (ball G R t))) (unif _) = relEnt P (unif _)`.
  The describer's conditioning on a later record is an initial departure of exactly `log(1/U(E))`,
  all of it in the record's backward cone. Whether an embedded observer can hold `E` is an
  accessibility question (`RB-6`), not decided here.
- `RB-3b` (C, (N) ⇒ (C) and its cost): for `[Fintype Ω] [Fintype A]`, nonempty
  `E : Finset (Ω × A)`, `P := marg (condUnif E) Prod.fst`:
  `relEnt P (unif Ω) ≤ Real.log (Fintype.card Ω * ⨆ x, P x) ≤
  Real.log (Fintype.card Ω * Fintype.card A / E.card)`.
  Attainment `RB-3b'` (C): for `n : Ω → ℕ` with `Σ n > 0` there is `E` over
  `A = Fin (Finset.univ.sup n)` with `P x = n x / Σ n` and equality in the second inequality. The
  minimal conditioning cost is the max-divergence `D_∞(P‖U)`, not `D(P‖U)`.
- `RB-3c` (T, invariant laws): for `[Fintype S]`, `φ : Equiv.Perm S`, `μ` with
  `∀ s, μ (φ s) = μ s`, any `r : S → Y`:
  (i) (C) `marg (evolve φ t μ) r = marg μ r` for every `t : ℤ`; for a family
  `φ : σ → Equiv.Perm S` sharing `μ`, the readout law is independent of the setting `σ` and of `t`;
  (ii) (E) with `IsLaw μ`: if `marg μ r` is the point mass at `y₀`, then
  `∀ x, μ x ≠ 0 → ∀ t : ℤ, r ((φ ^ t) x) = y₀` (ready under an invariant law implies frozen on
  the support);
  (iii) (A) corollary of (ii), with `IsLaw μ` and `marg μ r` the point mass at `y₀`: for any
  `q : S → Z` and `t : ℕ`,
  `HoldsRecord ⇑φ r {x | μ x ≠ 0} t q → ∃ z, ∀ x, μ x ≠ 0 → q x = z`: a holder ready under an
  invariant law records no quantity that varies on the support (no rung (L2) of R3, hence none
  above it);
  (iv) (E) for nonempty `Ω* : Finset S` with `φ s ∈ Ω* ↔ s ∈ Ω*`: `condUnif Ω*` is a law, is
  `φ`-invariant, and has `relEnt (condUnif Ω*) (unif S) = Real.log (Fintype.card S / Ω*.card)`.
  So (S) does supply ready regions (any `r` constant on `Ω*`); it supplies none that records.

**RB-4 (T), time reversal and the arrow.**
- `RB-4a` (C): reuse `leapEquiv_symm_apply` (`leap = swapLayer ∘ shear`).
- `RB-4b` (Loschmidt, law level, any `F`): for `[Fintype ι] [Fintype V]`, a law `p` with
  `∀ x, p (swapLayer x) = p x`, `m : ℕ`, `τ : Fin m → ℤ`: the law of `k ↦ (leapEquiv F ^ τ k) x`
  under `p` equals the law of `k ↦ swapLayer ((leapEquiv F ^ (-τ k)) x)`.
- `RB-4c` (arrow budget): for `[Fintype S] [Fintype Y] [Nonempty Y] [DecidableEq Y]`,
  `φ : Equiv.Perm S`, `IsLaw p`, balanced `r : S → Y`, all `s t : ℤ`:
  `|entropy (marg (evolve φ t p) r) − entropy (marg (evolve φ s p) r)| ≤ relEnt p (unif S)`
  (from `RB-1c`, `RB-1b`, `relEnt_evolve_unif`). With `RB-2a`, the cone departure bounds the
  change for a region readout.

**RB-6 (T, A), the cost of locating readiness.** An observer register and `m` candidate regions
are read together by `g : Ω → Fin m × (Fin m → Y)`, balanced; `(g x).1` is the register,
`(g x).2 j` the readout of candidate `j`, `y j` its ready value. The ready candidate is *located*
when the register points at a candidate in its ready value.
- `RB-6a` (located): `[Fintype Y] [Nonempty Y]`, `IsLaw p`,
  `hloc : ∀ x, p x ≠ 0 → (g x).2 (g x).1 = y (g x).1` give
  `Real.log (Fintype.card Y) ≤ relEnt p (unif Ω)`, with equality for `condUnif` of the located set.
- `RB-6b` (unlocated, same carrier): for `h := Prod.snd ∘ g` (balanced, as a projection of a
  balanced map), `m > 0`, and `E := univ.filter (fun x => ∃ j, h x j = y j)`, the law
  `condUnif E` has `relEnt = −Real.log (1 − (1 − (Fintype.card Y)⁻¹) ^ m)` and is minimal among
  laws supported in `E` (some candidate ready, none located).
- `RB-6c` (the gap): for `0 < m ≤ n`,
  `log m + log(1 − (m − 1)/(2n)) ≤ log n + log(1 − (1 − 1/n)^m) ≤ log m`.
  With `n = |Y|`, the minimum located departure exceeds the minimum unlocated one by between
  `log m + log(1 − (m − 1)/(2|Y|))` and `log m`: locating which of `m` candidates is ready costs an
  extra `log m` as `|Y|` grows. With `RB-2a` applied to `g` composed with the cone map, the cost
  sits in the joint backward cone of register and candidates. The register's content is a record
  (R3's (L2), or (L3) for a copy that leaves the candidates intact). `RB-6` prices *locating* only;
  *utilizing* a located ready region rests on `RB-3c`(iii) and R3's (L2)/(L3).

**RB-7 (T, R), the cost of renewing readiness.**
- `RB-7a` (retained copies): for `φ : Equiv.Perm (A × B)`, `IsLaw p₀`, `T : ℤ`,
  `f : A → Fin N → Bool`, balanced `g : B → Fin N → Bool` and
  `∀ s, evolve φ T p₀ s ≠ 0 → f s.1 = g s.2`: `N * Real.log 2 ≤ relEnt p₀ (unif (A × B))`.
  Route: `multi_record_bound` with zero mismatch. Read with `A` the targets, `B` the record region
  and `N = k·n`: `k` nondestructive recording cycles (R3's (L3)) whose `k` records of `n` bits are
  retained at `T` beside what they record need `k·n·log 2` of departure, whatever reuse of one
  holder produced them; for `|Q| = 2^b` and full records of `|H|` sites, `k·|H|·log|Q|`.
- `RB-7b` (cone form): for disjoint regions `A`, `B`, through the identification
  `Conf (A ∪ B) Q ≃ Conf A Q × Conf B Q`, the same bound for the law on `ball G (A ∪ B) T`, from
  `RB-7a` at `φ = id` on the time-`T` region law and `RB-2a`.
- `X-7` (X, destructive cycles): on `Bool⁴` with coordinates `(h, a, w, b)` (holder,
  target 1, parking site, target 2) and the law fixing `h = false`, uniform elsewhere (departure
  `log 2`, by `RB-1e`), the schedule swap `h↔a`, swap `h↔w`, swap `h↔a`, swap `h↔b` makes the
  holder ready at `t = 0` and `t = 3`, record target 1 at `t = 1` and target 2 at `t = 4`, with
  target 1's record retained at `w` from `t = 2` on and both records retained at `t = 4`. Two
  ready-then-record cycles thus use one supply of `log 2`: destructive records, even all retained,
  evade `RB-7a`'s `k`-fold cost, which holds for copies retained beside their targets. The free site
  `w` only parks record 1 while freeing the holder; its free content goes to the emptied target
  site.
- Not registered, OPEN: the renewal cost under `leap` when every site outside holder and targets
  starts fixed (R3's (L5) setting, where each reset consumes one supplied readiness); it depends on
  R3's dynamical results, which are under review.

**Countercontrols (X), each a kernel instance; short tactic proofs (`simp`, `decide` on small
carriers, `norm_num`, `Real.log` lemmas) are allowed, `native_decide` never.**
- `X-1` (the cone is the update's own): on `ZMod 4` sites, the half-turn `x ↦ x ∘ (· + 2)` and the
  law fixing site `2` make site `0` ready at `t = 1` while its marginal on the nearest-neighbour
  ball `{3, 0, 1}` is uniform. Illustration: the nearest-neighbour graph is not a coupling graph of
  the half-turn.
- `X-2` (bijectivity): the reset `x ↦ 0` makes every region ready from `U`. Illustration: the reset
  is not a permutation.
- `X-3` (departure in the cone without readiness): for `leap (waveF 1 6 2 1)` (sites
  `Fin 1 → ZMod 6`), the law fixing site `1`'s pair at `(0, 0)` and uniform elsewhere has departure
  `log 4`, inside site `0`'s cone `{5, 0, 1}`. Site `0`'s pair at `t = 1` is `(c₀, c₅ − p₀)`
  (`leap_apply`, `waveF`, `dir`, with `c₁ = 0`), a balanced image of the free `(p₀, c₀, c₅)`, so
  its law is uniform. The departure equals CO-1's bound `|R|·log|Q| = log 4` for one pair, yet the
  site is not ready: CO-1's bound is necessary, not sufficient, even at equality.
- `X-8` (departure in correlations only): on `Fin 2 → Bool` with `φ = id` (or the swap of the two
  sites), the law `condUnif {x | x 0 = x 1}` has departure `log 2` (`RB-1e`) and, for every nonempty
  `R ⊆ {0, 1}`, `¬ ExactlyReady (condUnif {x | x 0 = x 1}) (glob R)` at every `t`: the singletons
  are uniform and the pair is not a point mass.
- `X-4` (no extension, no conditioning): the law `(2/3, 1/3)` on `Bool` is not `condUnif E` for any
  `E : Finset Bool`; with `A = Fin 2` it is the marginal of `condUnif E` for
  `E = {(true, 0), (true, 1), (false, 0)}`, cost `log(4/3)`. Proof plan for `log(4/3) > D`: expand
  `relEnt` over `Bool` to `D = log(4/3) − (log 2)/3` (`Real.log_div`, `Real.log_mul`), then
  `Real.log_pos` for `log 2 > 0`.
- `X-5` (setting dependence needs (N) or (C)): `S = Bool × Bool`, settings `id` and `Prod.swap`,
  readout `Prod.fst` after the setting. Under the point mass at `(true, false)` the readout is
  `true` under `id` and `false` under the swap. Under `U(· | E)` with
  `E = {x | (Prod.swap x).1 = true}` the readout law is uniform under `id` and the point mass at
  `true` under the swap.
- `X-6` (departure without one-sided arrow): `leap (waveF 1 4 2 1)` with the law uniform on the
  8-point set `{x | (∀ i, (x i).1 = (x i).2) ∧ (x 0).2 = 0}`, `swapLayer`-invariant, departure
  `log(256/8) = 5 log 2`. Route: parametrize the set by `c : ZMod 2 × ZMod 2 × ZMod 2`
  (`emb c` puts `(0, 0)` at site `0` and `(cⱼ, cⱼ)` at site `j = 1, 2, 3`); `simp` with
  `leap_apply`, `waveF`, `curOf`, `dir` gives site `0`'s pair as `(0, 0)` at `t = 0`,
  `(0, c₁ + c₃)` at `t = 1` and `(c₁ + c₃, 0)` at `t = −1`; two
  values of `c` then show two values at `t = ±1`. With `RB-4b` the profile is symmetric: the
  departure gives a two-sided arrow, not a one-sided one.

**RB-5, hypothesis CO by direction (§A.34).** Each row is its own question; no equivalence is
asserted under any outcome.

| Question | Statement | Decided by |
| --- | --- | --- |
| CO-1 | H-prep at `(R, t)` ⇒ initial departure `≥ |R|·log|Q|` in `ball G R t` | `RB-2a`/`RB-2b`, `RB-2c` |
| CO-2 | for every bijection, initial departure ⇒ H-prep of some nonempty region at some time | `X-8` (refutes) |
| CO-2ℓ | initial departure in the past cone of `(R, t)` ⇒ H-prep at `(R, t)` | `X-3` (refutes) |
| CO-3 | (C) ⇒ (N), cost `log(1/U(E))`, cone-localized (existence) | `RB-3a` |
| CO-4 | (N) ⇒ (C), cost `D_∞ ≥ D` | `RB-3b`, `RB-3b'`, `X-4` |
| CO-5e | (S) ⇒ some ready region (existence) | `RB-3c`(iv) |
| CO-5u | (S) ⇒ a ready holder that records (use) | `RB-3c`(ii), (iii) (refutes) |
| CO-6 | visible arrow ⇒ departure, with magnitude bound | `RB-4c` |
| CO-7 | departure ⇒ one-sided arrow | `RB-4b`, `X-6` (refutes) |

CO-2 is refuted for its quantifier over bijections only: under a CNOT (`x 1 ↦ x 1 xor x 0`), `X-8`'s
law makes site `1` ready at `t = 1`, so whether correlated departure yields readiness depends on
the dynamics.

Not registered: whether H-prep implies an arrow or the converse, and whether posit (iv)'s intended
reading is (C) or (S); both are recorded as open.

## 4. Existence, accessibility, renewability

| Target | Existence | Accessibility | Renewability |
| --- | --- | --- | --- |
| `RB-2a`/`2b`/`2c`, CO-1 | cone cost of a ready `(R, t)` | — | — |
| `RB-2` corollary | simultaneous readiness of disjoint regions | — | — |
| `RB-3a`, CO-3 | (C) as a cone departure, in the description | open, not decided here | — |
| `RB-3b`, CO-4 | cost of representing (N) by (C) | — | — |
| `RB-3c`(i) | — | settings cannot change readout laws under an invariant law | — |
| `RB-3c`(ii), (iv), CO-5e | ready regions exist under (S), frozen | — | — |
| `RB-3c`(iii), CO-5u | — | no record by a ready holder | — |
| `RB-6` | — | extra `≈ log m` to locate one of `m` | — |
| `RB-7`, `X-7` | — | — | `k` copies retained beside their targets cost `k`-fold; destructive records, even all retained, do not |
| CO-2, CO-2ℓ (`X-8`, `X-3`) | departure, even in the cone at CO-1's bound, need not give readiness | — | — |
| `RB-4`, CO-6, CO-7 | the arrow, not readiness | — | — |

`RB-6` covers *locate* only; *utilize* rests on `RB-3c`(iii) and R3's (L2)/(L3).

**R3's capability ladder** (R3 record at `79184fa0`, section 14.8, orientation only):
- **(L1) transfer** ↔ `RB-2`, `RB-2b`: R3's D5 and G say the update moves readiness and never
  creates it; `RB-2` is that statement as a law-level inequality.
- **(L2) destructive measurement** ↔ `RB-3c`(iii): a holder ready under an invariant law cannot
  measure.
- **(L3) nondestructive recording** ↔ the `RB-2` corollary and `RB-7a`: a copy needs a ready site
  (`no_copy_unready`), so each retained copy consumes cone departure.
- **(L4) persistent memory** ↔ `RB-3c`(i), `RB-4`: a stationary law gives no window that begins.
- **(L5) reuse** ↔ `RB-7`, `X-7` and the OPEN item there: R3 finds each reset consumes one supplied
  readiness when the environment starts fixed; for destructive records a free site to park the
  record removes that cost (`X-7`).

## 5. Decision rules and productivity test

Per statement, generated from the kernel output alone:
- **PROVED:** the file checks with `lake env lean`, no `sorry`, no `native_decide`, and
  `#print axioms` for the name lists only `propext`, `Classical.choice`, `Quot.sound` or a subset.
- **REFUTED:** a kernel-checked counterexample to the registered statement, same axiom rule.
- **OPEN:** neither within budget; the record names the step that failed.

A statement may be reformulated only if the registered form is false or ill-typed as written; the
record then states the change and why, and the reformulated statement carries its own status.
CO-rows take the status of their deciding statements: PROVED or REFUTED as listed, OPEN if any
deciding statement is OPEN or any control fails.

**Productivity (§A.31), fixed now.** Controls (C) and countercontrols (X) are not classified by
productivity. CONFIRMING (standard, expected): `RB-4b` (Loschmidt). ELABORATING by default (true,
near the obvious restatement of conservation, data processing, conditioning, stationarity or
counting): `RB-2a`, `RB-2b`, `RB-2c`, `RB-3a`, `RB-3c`(ii)–(iv), `RB-4c`, `RB-6`, `RB-7`. A
**gem** iff at least one of the following holds:
- a registered target whose hypotheses were checked at plan acceptance is REFUTED;
- a target registered by a later amendment whose result goes beyond counting and data processing,
  for example the OPEN (L5) renewal cost under `leap` with a fixed environment.

The plan may yield no gem.

A statement that is false only through a drafting defect (a missing hypothesis, an ill-typed term)
is reformulated, not counted. "NEW" is claimed at corpus scope only.

## 6. Controls

`RB-1` establishes the tools every target uses (conservation; data processing under a balanced map;
the departure of a conditioned law). `RB-4a` establishes the reversal symmetry `RB-4b` consumes.
`RB-2c` and `RB-6a`'s equality show the bounds are attained. `X-3`, `X-4`, `X-6`, `X-7` and `X-8`
decide the converses as listed in RB-5 and section 4; `X-5` shows setting independence fails once
the law is not invariant; `X-1` and `X-2` illustrate the locality and bijectivity hypotheses. If any
control fails, every verdict depending on it is void and the run stops.

## 7. Scope

- Model class: finite bijections of finite carriers (`RB-1`, `RB-2a`, `RB-3`, `RB-4c`, `RB-6`,
  `RB-7`); the update `leap F` of (xiii) with any `F`, finite alphabet, any site set (`RB-2b`);
  finite site sets for `RB-4b`. Read as statements about OI's substratum, they are conditional on
  (viii), (xiii), and for the cone on a coupling graph as in §3.3; nothing uses (x) except the
  `waveF` instances.
- Laws are finite, sum-form; `relEnt` equals `D` when `p ≪ μ`, which holds for `μ = U`.
- Not claimed: any statement about where an initial departure comes from; physical selection of a
  global law; quantum statistics; energy; fringe visibility bounds (Pinsker is unavailable and not
  registered); the renewal cost in R3's (L5) setting (OPEN, `RB-7`); the dynamical layer (R1, R2
  stay pending).
- H-prep, posit (iv), (xiv) measurement independence and every other premise keep their statuses.
  No posit is adopted, weakened or proposed; a suggestion would go to the owner under §A.29.

## 8. Resources and stops

- One writer agent and one independent non-author reviewer; at most two writer sessions.
- Local `lake env lean` on the single plan file only (§A.40); no CI dispatch, no `OIBridge` edits.
- **Stop:** if `RB-2a` is not PROVED after one session (or three distinct failed proof routes,
  whichever first), stop and record it OPEN with the gap; `RB-2b`, `RB-3a`, `RB-7b` and CO-1 are
  then OPEN. `RB-2b` alone may be dropped to OPEN after one route fails without stopping the rest.
- Stop on any failed control, on a disk measurement below §A.40's thresholds, or on a provenance
  anomaly (§A.26).

## 9. Invariant → checkpoint

| Property asserted of the execution | Checkpoint |
| --- | --- |
| Registered statements unchanged, or each change recorded | diff of the Lean statements against §3 in the result review |
| Verdicts as section 5 defines them | `lake env lean` exit status 0; `grep` for `sorry`, `native_decide`; `#print axioms` lines read in the record |
| Controls pass before any target verdict | file order: controls first |
| No edits outside the plan directory | `git diff --stat` against the base in the result review |
| No premise status changed; budget kept | result review checks the record's scope section against §7 and its session count |

## 10. Literature

Short web search (queries on reversible cellular automata with relative entropy and light-cone
bounds, and on rejection sampling with max-divergence). Known: conservation of `D(μ‖U)` under
bijections and data processing (standard); surjective cellular automata preserve the uniform
Bernoulli measure (Hedlund 1969), which is `RB-2b`'s balancedness in general form; entropy
redistribution by surjective automata under noise (Taati, arXiv:2105.00725); rejection sampling's
acceptance probability `1/max(P/Q)` (von Neumann 1951) and the max-relative entropy (Datta 2009),
which is `RB-3b`; Loschmidt's objection and the past hypothesis (Albert 2000; Earman 2006), which
is `RB-4b` in substance; final-boundary-condition ensembles in reversible automata (Schulman 1997)
and two-time ensembles (Aharonov, Bergmann and Lebowitz 1964), which treat `RB-3a`'s comparison
qualitatively; "no records in equilibrium" (Reichenbach's branch systems; Wolpert 1992), which is
`RB-3c`(iii) in substance. No source found states the cone-localized form of postselection
(`RB-3a`), the location gap (`RB-6`) or the copy/destructive renewal boundary (`RB-7`, `X-7`); the
search was not exhaustive.

## 11. Recipe

From `verification/lean-mathlib` at a checkout with the pinned packages:

```sh
lake env lean ../programmes/oi-qm/reconstruction/readiness-budget-1794-20261206/lean/ReadinessBudget.lean
```

Expected: exit status 0; one `#print axioms` line per registered name, each listing only
`propext`, `Classical.choice`, `Quot.sound` or a subset; no `sorry` and no `native_decide` in the
file.
