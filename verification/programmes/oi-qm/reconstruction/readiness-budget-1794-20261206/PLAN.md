# READINESS BUDGET: bounded plan (#1794)

**Status.** Draft, awaiting independent review. Planning only: no proof, Lean file or computation
exists under this plan. Sources read at `be73d0a375e223d4f21f4d29d4775145e2614ca6` (main plus the
observer-foundations Q1 record), and the R3 record at `e192c23a` on
`research/obsfound-r3-1794-20261206` (under review; cited for orientation only, no statement here
uses it as a premise).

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

**Goal link (§A.47).** #914 (OI–QM reconstruction), through #1794's H-prep and OF-4 questions. The
work decides, at the stated scope, which logical relations hold between three requirements the
corpus states separately (H-prep, a past hypothesis, and the record-conditioning clause of posit
(iv)): which implications hold, with what cost, and which fail by counterexample. It decides this
whichever way the directions come out.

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

Posit (iv)'s clause reads as (C) or as (S) depending on whether "invariant" or "compatible with
records" governs when the record event is not invariant. The plan treats that as an open reading
question and proves what each reading supplies.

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
| `relEnt`, `unif`, `push`, `evolve` | `OIBridge/PrepRegressBudget.lean`, namespace `OIBridge.PrepRegressBudget` | sum-form `D(p‖μ)`, uniform law, pushforward |
| `relEnt_evolve`, `relEnt_evolve_unif`, `relEnt_unif` | same | conservation; `D(p‖u) = log|S| − H(p)` |
| `transfer_identity`, `transfer_identity_evolve`, `multi_record_bound` | same | exact transfer; record cost |
| `marg`, `entropy`, `sum_mul_log_le`, `entropy_le_log_card` | `OIBridge/FiniteEntropy.lean`, `OIBridge.FiniteEntropy` | pushforward law; Gibbs |
| `DependsOnlyOn`, `CouplingGraph`, `ball`, `iterate_dependsOnlyOn_ball` | `OIBridge/RegionTower.lean`, `OIBridge.RegionTower` | the causal cone (Main §3.3) |
| `Conf`, `glob`, `patch` | `OIBridge/RegionTower.lean`, `OIBridge/QuasilocalAlgebra.lean` | region configurations |
| `leap`, `swapLayer`, `leapEquiv`, `leapEquiv_symm_apply` | `OIBridge/SecondOrderCircuit.lean` | the update of (xiii), any `F` |
| `Rule`, `gateRegion`, `leapFiniteRange` | `OIBridge/SecondOrderLayer.lean`, `OIBridge/SecondOrderDrive.lean` | finite-range data of `leap`; `gateRegion R i` contains `i` |
| `reciprocal_flux` | `OIBridge/MeasuredReciprocity.lean` | reversal pattern `φ.symm x = Θ (φ (Θ x))` |
| `waveS_time_reversal_invariant` | `verification/lean/OI_Time_Reversal.lean` | trajectory-level reversal (no law) |
| `lin_prep`, `lin_prep_proj`, `wave_noslice`, `HoldsRecord` | Q1 record `lean/ObsFoundRecord.lean`, `ObsFound` | dynamical layer; not reused as premises |
| `InformationTheory.klDiv_map_le` | Mathlib | data processing, measure form (a possible bridge; not required) |

Not available: Pinsker's inequality (not in Mathlib at the pinned version); a law-level Loschmidt
statement; a cone-localized departure bound.

## 3. Registered statements

New definitions, in the plan's own file `lean/ReadinessBudget.lean`, namespace `ReadinessBudget`
(nothing is added to `OIBridge`):

```lean
open OIBridge.PrepRegressBudget OIBridge.FiniteEntropy OIBridge.RegionTower

/-- `g` is balanced: it pushes the uniform law to the uniform law. -/
def Balanced {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (g : α → β) : Prop :=
  marg (unif α) g = unif β

/-- The uniform law on a nonempty finset `E`: `U(· | E)`. -/
def condUnif {α : Type*} [DecidableEq α] (E : Finset α) (a : α) : ℝ :=
  if a ∈ E then (E.card : ℝ)⁻¹ else 0

/-- A law: nonnegative, total mass one. -/
def IsLaw {α : Type*} [Fintype α] (p : α → ℝ) : Prop := (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1

/-- The cone map: `R`'s configuration at `t` as a function of the configuration on
`ball G R t` at `0`, read through any completion `s₀` (independent of `s₀` by
`iterate_dependsOnlyOn_ball`). -/
def coneMap {ι Q : Type} [DecidableEq ι] (φ : (ι → Q) → (ι → Q)) (G : CouplingGraph φ)
    (R : Finset ι) (t : ℕ) (s₀ : ι → Q) : Conf (ball G R t) Q → Conf R Q :=
  fun y => glob R (φ^[t] (patch (ball G R t) s₀ y))
```

Tags: **T** target, **C** control, **X** countercontrol. Each of `RB-*` is a separate question with
its own status.

**RB-1 (C), conservation and data processing.**
- `RB-1a` (C): reuse `relEnt_evolve_unif`; no new statement.
- `RB-1b` (C): `relEnt_nonneg : IsLaw p → 0 ≤ relEnt p (unif α)` (from `relEnt_unif`,
  `entropy_le_log_card`).
- `RB-1c` (C): `relEnt_marg_le (hp : IsLaw p) (hg : Balanced g) :
  relEnt (marg p g) (unif β) ≤ relEnt p (unif α)`. Route: `sum_mul_log_le` against
  `q a = marg p g (g a) · unif α a / unif β (g a)`, a law by `hg` (the pattern of
  `comparison_bound`).
- `RB-1d` (C): `balanced_comp`, `balanced_proj` (composition; restriction of coordinates
  `glob A` from `Conf B` for `A ⊆ B`).

**RB-2 (T), light-cone readiness budget.**
- `RB-2a` (T, finite carrier, any finite-range bijection):
  `cone_budget [Fintype ι] [Fintype Q] (φ : Equiv.Perm (ι → Q)) (G : CouplingGraph ⇑φ)
  (R : Finset ι) (t : ℕ) (s₀ : ι → Q) (p : Conf (ball G R t) Q → ℝ) (hp : IsLaw p) :
  relEnt (marg p (coneMap ⇑φ G R t s₀)) (unif (Conf R Q)) ≤ relEnt p (unif (Conf (ball G R t) Q))`.
  Balancedness of `coneMap` follows from `φ` preserving `U` and `RB-1d`.
- `RB-2b` (T, any site set, the update of (xiii) with any `F`): the same conclusion for
  `φ = leap R.F`, `G = (leapFiniteRange R).toCouplingGraph`, `R : Rule ι V`, `[Fintype V]`,
  `[AddCommGroup V]`, with **no** `Fintype ι`. Route: prove `Balanced (coneMap …)` directly by
  induction on `t`: one step from `ball G R (k+1)` to `ball G R k` is
  `(p, c) ↦ (c, F c − p)` with `c` on the larger set, so every fibre has
  `|V|^(2·|ball (k+1) \ ball k|)` points (uses `i ∈ gateRegion R i`).
- `RB-2c` (T, tightness): for `RB-2a`'s data and every `r : Conf R Q`, the law
  `condUnif (Finset.univ.filter (fun y => coneMap ⇑φ G R t s₀ y = r))` has relative entropy exactly
  `Real.log (Fintype.card (Conf R Q))` and pushes to the point mass at `r`.
- Corollaries stated, not separate questions: exact readiness of `R` at `t` needs cone departure
  `≥ |R|·log|Q|`; for disjoint `R₁`, `R₂` both exactly ready at `t`, `RB-2a` on `R₁ ∪ R₂` gives
  `≥ (|R₁| + |R₂|)·log|Q|` in `ball G (R₁ ∪ R₂) t` (no reuse of one deficit for two ready regions).

**RB-3 (T), the three explanations.**
- `RB-3a` (T, (C) ⇒ (N) in the cone): for `RB-2a`'s data and nonempty `E : Finset (Conf R Q)`,
  with `P := condUnif (Finset.univ.filter (fun x => glob R (φ^[t] x) ∈ E))` on `ι → Q`:
  (i) `relEnt P (unif _) = Real.log (Fintype.card (Conf R Q) / E.card)`;
  (ii) `relEnt (marg P (glob (ball G R t))) (unif _) = relEnt P (unif _)`.
  Conditioning a uniform law on a later record is an initial departure of exactly `log(1/U(E))`,
  all of it in the record's backward cone.
- `RB-3b` (C, (N) ⇒ (C) and its cost): for `[Fintype Ω] [Fintype A]`, nonempty
  `E : Finset (Ω × A)`, `P := marg (condUnif E) Prod.fst`:
  `relEnt P (unif Ω) ≤ Real.log (Fintype.card Ω * ⨆ x, P x) ≤
  Real.log (Fintype.card Ω * Fintype.card A / E.card)`.
  Attainment `RB-3b'` (C): for `n : Ω → ℕ` with `N = Σ n > 0` there are `A = Fin (sup n)` and `E`
  with `P x = n x / N` and equality in the second inequality. The minimal conditioning cost is the
  max-divergence `D_∞(P‖U)`, not `D(P‖U)`.
- `RB-3c` (T, (S) supplies no usable readiness): for `[Fintype S]`, `φ : Equiv.Perm S`, a law `μ`
  with `∀ s, μ (φ s) = μ s`, any `r : S → Y`:
  (i) `marg (evolve φ t μ) r = marg μ r` for every `t : ℤ`; for a family `φ : σ → Equiv.Perm S`
  sharing `μ`, the readout law is independent of the setting `σ` and of `t`;
  (ii) if `marg μ r` is the point mass at `y₀`, then `∀ x, μ x ≠ 0 → ∀ t : ℤ, r ((φ ^ t) x) = y₀`:
  a region ready under an invariant law is frozen on the support and holds no record;
  (iii) `condUnif Ω*` is `φ`-invariant whenever `φ` maps `Ω*` onto itself.

**RB-4 (T), time reversal and the arrow.**
- `RB-4a` (C): `leap_reversal : (leapEquiv F).symm x = swapLayer (leap F (swapLayer x))`.
- `RB-4b` (T, Loschmidt, law level, any `F`): for `[Fintype ι] [Fintype V]`, a law `p` with
  `p ∘ swapLayer = p`, `m : ℕ`, `τ : Fin m → ℤ`: the law of `k ↦ (leapEquiv F ^ τ k) x` under `p`
  equals the law of `k ↦ swapLayer ((leapEquiv F ^ (-τ k)) x)`. Route: the `reverse_pow` pattern of
  `MeasuredReciprocity`, restated without an invariant law.
- `RB-4c` (T, arrow budget): for `[Fintype S]`, `φ : Equiv.Perm S`, `IsLaw p`, balanced
  `r : S → Y`, all `s t : ℤ`:
  `|entropy (marg (evolve φ t p) r) − entropy (marg (evolve φ s p) r)| ≤ relEnt p (unif S)`
  (from `RB-1c`, `RB-1b`, `relEnt_evolve_unif`). With `RB-2a`, the cone departure bounds the
  change for a region readout.

**Countercontrols (X), each a kernel instance checked by `decide` or `norm_num`, never
`native_decide`.**
- `X-1` (the cone is the update's own): on `ι = ZMod 4`, `Q = ZMod 2`, the half-turn
  `x ↦ x ∘ (· + 2)` is a bijection whose own coupling graph is `nbhd i = {i + 2}`. The law fixing
  site `2` and uniform elsewhere makes site `0` ready at `t = 1`, while its marginal on the
  nearest-neighbour ball `{3, 0, 1}` is uniform. So `RB-2a`'s inequality fails when `ball G R t` is
  replaced by a cone of another graph; the coupling-graph hypothesis is load-bearing.
- `X-2` (bijectivity is needed): the reset `x ↦ 0` on `ι = Fin 2`, `Q = ZMod 2` makes every
  region ready from `U` (zero departure).
- `X-3` (departure without readiness): for `leap (waveF 1 6 2 1)` (sites `Fin 1 → ZMod 6`), the
  law fixing site `3`'s pair at `(0, 0)` and uniform elsewhere has departure `log 4`, and the pair
  law of site `0` at `t = 1` is uniform (its cone `{5, 0, 1}` misses site `3`).
- `X-4` (no extension, no conditioning): the law `(2/3, 1/3)` on `Bool` is not `condUnif E` for any
  `E : Finset Bool`; with `A = Fin 2` it is (cost `log(4/3) > D`).
- `X-5` (setting dependence needs (N) or (C)): `S = Bool × Bool`, settings `id` and the swap; the
  point mass at `(true, false)` gives different laws of `Prod.fst`; `U` conditioned on the
  setting-dependent event `{fst = true}` under the swap setting does as well.
- `X-6` (departure without one-sided arrow): `leap (waveF 1 4 2 1)` (`waveF` from
  `OIBridge.SubstratumInterfaceAudit`, sites `Fin 1 → ZMod 4`) with the law uniform on
  `{x | (∀ i, (x i).1 = (x i).2) ∧ (x 0).2 = 0}`, which is `swapLayer`-invariant with departure
  `5 log 2`. The pair at site `0` takes one value at `t = 0` and two values at `t = 1` and at
  `t = −1` (support counts as `Finset.card` of images). With `RB-4b` the profile is symmetric: the
  departure gives a two-sided arrow, not a one-sided one.

**RB-5, hypothesis CO by direction (§A.34).** Each row is its own question; no equivalence is
asserted under any outcome.

| Question | Statement | Decided by |
| --- | --- | --- |
| CO-1 | H-prep at `(R, t)` ⇒ initial departure `≥ |R|·log|Q|` in `ball G R t` | `RB-2a`/`RB-2b`, `RB-2c` |
| CO-2 | initial departure ⇒ H-prep somewhere | `X-3` (refutes the local form) |
| CO-3 | (C) ⇒ (N), cost `log(1/U(E))`, cone-localized | `RB-3a` |
| CO-4 | (N) ⇒ (C), cost `D_∞ ≥ D` | `RB-3b`, `RB-3b'`, `X-4` |
| CO-5 | (S) ⇒ H-prep usable for recording | `RB-3c`(ii) (refutes) |
| CO-6 | visible arrow ⇒ departure, with magnitude bound | `RB-4c` |
| CO-7 | departure ⇒ one-sided arrow | `RB-4b`, `X-6` (refutes) |

Not registered: whether H-prep implies an arrow or the converse, and whether posit (iv)'s intended
reading is (C) or (S); both are recorded as open.

## 4. Decision rules and productivity test

Per statement, generated from the kernel output alone:
- **PROVED:** the file checks with `lake env lean`, no `sorry`, no `native_decide`, and
  `#print axioms` for the name lists only `propext`, `Classical.choice`, `Quot.sound` or a subset.
- **REFUTED:** a kernel-checked counterexample to the registered statement, same axiom rule.
- **OPEN:** neither within budget; the record names the step that failed.

A statement may be reformulated only if the registered form is false or ill-typed as written; the
record then states the change and why, and the reformulated statement carries its own status.
CO-rows take the status of their deciding statements: PROVED or REFUTED as listed, OPEN if any
deciding statement is OPEN or any control fails.

**Productivity (§A.31), fixed now.** CONFIRMING (standard, expected): `RB-1`, `RB-3b` (rejection
sampling), `RB-3c`(i) (stationarity under an invariant law), `RB-4a`, `RB-4b` (Loschmidt). A **gem**
iff at least one of the following holds, each strictly stronger than restating conservation and
each constraining H-prep, the past hypothesis or posit (iv):
- `RB-2b` proved: a cone budget for (xiii) with any `F` and no finite carrier;
- `RB-3a` and `RB-3b` both proved: (C) costs `D_∞` where (N) costs `D`, so the two explanations
  are not resource-equivalent except for laws flat on their support, while conditioning on a later
  record is exactly a cone-localized initial departure;
- `RB-3c`(ii) proved: reading (S) of posit (iv) cannot supply a holder that ever records, so H-prep
  for recording needs (N) or (C);
- any registered target REFUTED.
Everything else is ELABORATING or CONFIRMING. "NEW" is claimed at corpus scope only.

## 5. Controls

`RB-1a`–`RB-1d` establish the two tools every target uses (conservation; data processing under a
balanced map). `RB-4a` establishes the reversal symmetry `RB-4b` consumes. `RB-2c` shows `RB-2a` is
not vacuous (the bound is attained). Countercontrols `X-1` and `X-2` show that `RB-2`'s locality
and bijectivity hypotheses are each load-bearing; `X-3`, `X-4`, `X-6` show that the converses CO-2,
CO-4 (without extension) and CO-7 fail; `X-5` shows setting independence fails once the law is not
invariant. If any control fails, every verdict depending on it is void and the run stops.

## 6. Scope

- Model class: finite bijections of finite carriers (`RB-1`, `RB-2a`, `RB-3`, `RB-4c`); the update
  `leap F` of (xiii) with any `F`, finite alphabet, any site set (`RB-2b`); finite site sets for
  `RB-4b`. Read as statements about OI's substratum, they are conditional on (viii), (xiii), and for
  the cone on a coupling graph as in §3.3; nothing uses (x) except `X-6`'s instance.
- Laws are finite, sum-form; `relEnt` equals `D` when `p ≪ μ`, which holds for `μ = U`.
- Not claimed: any statement about where an initial departure comes from; physical selection of a
  global law; quantum statistics; fringe visibility bounds (Pinsker is unavailable and not
  registered); multi-time readiness reuse (a held ready state costs once; recording costs are
  `multi_record_bound`'s); the dynamical layer (R1, R2 stay pending).
- H-prep, posit (iv), (xiv) measurement independence and every other premise keep their statuses.
  No posit is adopted, weakened or proposed; a suggestion would go to the owner under §A.29.

## 7. Resources and stops

- One writer agent and one independent non-author reviewer; at most two writer sessions.
- Local `lake env lean` on the single plan file only (§A.40); no CI dispatch, no `OIBridge` edits.
- **Stop:** if `RB-2a` is not PROVED after one session (or three distinct failed proof routes,
  whichever first), stop and record it OPEN with the gap; `RB-2b`, `RB-3a` and CO-1 are then OPEN.
  `RB-2b` alone may be dropped to OPEN after one route fails without stopping the rest.
- Stop on any failed control, on a disk measurement below §A.40's thresholds, or on a provenance
  anomaly (§A.26).

## 8. Invariant → checkpoint

| Property asserted of the execution | Checkpoint |
| --- | --- |
| Registered statements unchanged, or each change recorded | diff of the Lean statements against §3 in the result review |
| No `sorry`, no `native_decide` | `grep` of the file; `lake env lean` exit status 0 |
| Axioms within the rule | `#print axioms` lines at the end of the file, read in the record |
| Controls pass before any target verdict | file order: controls first; their `#print axioms` lines |
| No edits outside the plan directory | `git diff --stat` against the base in the result review |
| No premise status changed | result review checks the record's scope section against §6 |
| Budget kept | session count stated in the record |

## 9. Literature

Queries run (standard web search): "reversible cellular automaton relative entropy light cone
bound data processing balanced local rule Hedlund uniform measure"; "rejection sampling acceptance
probability max-divergence optimal conditioning cost postselection D_max". Known: conservation of
`D(μ‖U)` under bijections and data processing (standard); surjective cellular automata preserve the
uniform Bernoulli measure (Hedlund 1969), which is `RB-2b`'s balancedness in general form;
entropy redistribution by surjective automata under noise (Taati, arXiv:2105.00725); rejection
sampling's acceptance probability `1/max(P/Q)` (von Neumann 1951) and the max-relative entropy
(Datta 2009), which is `RB-3b`; Loschmidt's reversibility objection and the past hypothesis
(Albert 2000), which is `RB-4b` in substance. No source found states the cone-localized form of
postselection (`RB-3a`) or the invariant-selection no-record statement (`RB-3c`(ii)); the search was
not exhaustive. Known mathematics is formalized only where a target consumes it (`RB-1`, `RB-3b`,
`RB-4a`) and is classified CONFIRMING; Mathlib's `klDiv_map_le` may replace `RB-1c` through a
bridge if that is shorter.

## 10. Recipe

From `verification/lean-mathlib` at a checkout with the pinned packages:

```sh
lake env lean ../programmes/oi-qm/reconstruction/readiness-budget-1794-20261206/lean/ReadinessBudget.lean
```

Expected: exit status 0; one `#print axioms` line per registered name, each listing only
`propext`, `Classical.choice`, `Quot.sound` or a subset; no `sorry` and no `native_decide` in the
file.
