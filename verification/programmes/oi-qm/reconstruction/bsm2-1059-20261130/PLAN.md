# BSM-2 under #1059: physical meaning, universality and target independence of the zero-noise selector P4 (plan)

**Standing.** Revision 0. Paper-only planning unit under #1059, part (b). Planning authorized by the
owner at #1059 comment 7280044403 (`amaybaum`, 2026-11-30T13:34:38Z); **execution is not authorized** and
needs a separate owner approval within the three-lane cap. Writer: Claude. Branch
`research/bsm2-1059-20261130`. Drafting snapshot `D`: `main` at `c0278589`. An independent non-author
review accepts this exact plan before any argument; the report gets its own review; landing needs a
separate owner decision. No computation and no enumeration (any enumeration needs its own authorization
and runs in CI, §A.40); no Lean; no manuscript, Issue, census or registry edit; no premise adopted; P8 not
entered; the Born exponent (Q-C) not addressed. Evidence: `EVIDENCE.md` in this directory (items E1–E15,
F1–F5, G1–G7). Governing rule: AGENTS.md §A.29 at `D`, including "Introduce, then challenge".

**Goal link (§A.47).** #1059 (Foundational), part (b), and through it the μ leg of O-OBSMU; #914 (ranking
item 3, U3, owner decision record c.7278145390). The unit decides, for the hypothesis H-P4 introduced
below: whether its physical meaning has independent physical motivation, feature by feature; whether its
selection of product Haar is universal across preregistered noise classes and noise laws, and under which
order of limits; whether it passes BSM-1's target-independence test T; what it predicts beyond selecting
Haar and which competing selectors those predictions separate it from; and how the law it selects relates
to physical record formation, posed as a question with reachable outcomes. It names no expected outcome.

## 0. Neutrality, support levels and distinctions

- **H-P4 is introduced, then challenged (§A.29).** H-P4 is a named hypothesis with status "provisional,
  not adopted". Every result that uses it is stated as conditional on it. No result of this unit is
  presented as an independent derivation of a probability law.
- **Three support levels, kept apart.** Mathematical (consistent and productive), physical
  (independently motivated, or with a plausible mechanism) and empirical (observation, including
  observed confirmation of distinctive predictions). Producing Haar, producing quantum statistics or
  producing records is not physical justification; an independent prediction is not empirical
  confirmation; mathematical consistency is not physical justification (§A.29; owner, #914
  c.7278823197).
- **Owner rule on probability laws** (EVIDENCE G7): a law's physical selection is justified independently
  of its ability to reproduce quantum statistics. Enforced by the independence test of §2.3.
- **Haar classes** (BSM-1): H-C compatible with OI; H-P follows from OI plus a named principle; H-N
  follows from the dynamics proper. Any selection here is at most H-P, conditional on H-P4.
- **Mechanisms** (BSM-1): (a) conditioning an admitted law on an event; (b) physical selection through
  observer formation; (c) readiness (circular, excluded). §6 poses one question in mechanism (a)'s terms;
  (b) is not tested.
- **Negative outcomes are admissible and informative.** A closed route is recorded with the same care as
  an opened one. Mathematical naturalness is not a criterion. No assumption is added to recover Haar or
  to exclude it.

## 1. Objects (fixed)

- **Settings.** S-inf: the selected rule `F(u, v) = (αSu − v, u)` on `Ω = (𝔽_q^{ℤ^d})²`, `q` prime,
  `α ∈ 𝔽_q^×`, S the nearest-neighbour sum with no self term; headline `d = 3`, contrast `d = 1`.
  S-tor (`(ℤ/L)³`, `L ≥ 3`) appears only through results already on `main` (K-TOR).
- **Noise kernels.** A family `(K_ε)_{ε ∈ (0, ε₀)}` of Markov kernels on `Ω`, each applied after `F`, with
  `K_ε → identity` as `ε → 0` in the sense that, for every finite window, the probability that `K_ε`
  changes the window tends to 0. `Stat(ε)` is the set of stationary laws of `K_ε ∘ F`.
- **Zero-noise limit set.** `Z(K) :=` the set of weak-* limit points, as `ε → 0`, of sequences
  `λ_ε ∈ Stat(ε)`. (`Stat(ε)` is nonempty by compactness and the Feller property where these hold; the
  report states the hypotheses it uses.)
- **H-P4 (BSM-1's P4, as a named hypothesis).** The physically relevant law is the unique element of
  `Z(K)` for the noise of BSM-1's class NC-A below, under order O1.
- **Orders of limits.** O1: `t → ∞` at fixed `ε > 0`, then `ε → 0` (the definition of `Z`). O2: `ε → 0` at
  fixed `t`, then `t → ∞` (the closed rule). O3: joint scaling `t ε → τ` (informative only, §4.4).

## 2. Physical meaning first (PM-0), then motivation (fixed before any mathematics is argued)

### 2.1 PM-0: what property of reality H-P4 would describe

H-P4 describes a system that is **not perfectly isolated**: its closed reversible rule is perturbed at every
site and tick by an influence that is (G-1) present at all, (G-2) local and independent, or decorrelating,
across sites, (G-3) fresh, that is uncorrelated with the system's own past, (G-4) of a definite form
(additive in BSM-1's class), (G-5) varied, so that no state is left unmoved with certainty, and (G-7) weak,
negligible over any fixed number of ticks; and the system has been so perturbed (G-6) for a time long
compared with the perturbation's inverse strength. The law H-P4 names is the statistical state such a
system settles into, in the limit of vanishing perturbation. The features G-1 to G-7 are scored
separately; H-P4's physical level is never higher than that of its weakest load-bearing feature (§2.4).

### 2.2 Candidate physical motivations (scored, not presumed)

| ID | Motivation | Features it could select | Note fixed in advance |
|---|---|---|---|
| M1 | Stochastic stability: the statistics a deterministic system displays are those robust to arbitrarily small random perturbation, since no system is perfectly isolated (Kifer; Young [O], to be read) | G-1, G-6, G-7 | Its strict reading quantifies over **all** small perturbations, which includes state-degenerate ones (§4.1, NC-Z) |
| M2 | Residual coupling to an environment outside the substratum (reading E-ext) | G-1, G-3 | Adopting an outside source is a Layer-0 addition: the substratum becomes open |
| M3 | Residual coupling to the substratum's own complement (reading E-int): the observed region's environment is other substratum sites under the same A5 rule | G-1, G-4 (via Q-N2's linear coupling) | Freshness then fails exactly on finite carriers and needs an incoming supply on infinite ones (E3; `papers/Substratum.md:58`) |
| M4 | Unresolved degrees of freedom: the hidden sector's influence on an observed region, at the observer's finite resolution, acts as effective noise | G-1, G-2, G-3 | Epistemic; relates to Main posit (v), "one conditional wearing two hats" with (iv) (E14) |
| M5 | Entropy increase: noise is the mechanism by which entropy density rises to its maximum | G-5, G-6 | At risk of restating posit (iv) (P2); scored NOT-INDEPENDENT if its content is (iv) |
| MT | Countercontrol: "the law under which quantum statistics, Born weights or quantum typicality are reproduced" | — | Must score NOT-INDEPENDENT (K-TGT) |
| MH | Countercontrol: "the noise is whatever has Haar as its zero-noise limit", or "Haar is the natural measure of the carrier group" | — | Must score NOT-INDEPENDENT (K-HCH) |
| MR | Countercontrol: "the noise under which records form" | — | Must score NOT-INDEPENDENT and fail T3 (K-RDY2) |

### 2.3 Independence test (each candidate, each feature)

- **I-1 (owner's rule).** The motivation names no target as a reason: quantum statistics, the Born form or
  exponent, quantum typicality, records or their retention, readiness, recoverability, or Haar itself.
- **I-2.** Its content is stated in a source on `main`, or in external literature whose claim is not about
  OI's targets, with a location; or as a physical property statable without reference to the selection
  outcome.
- **I-3.** Its content is fixed in this plan, before any universality outcome beyond §4.5's disclosures.
- **I-4.** It does not select a feature's value by reference to which value yields Haar.
- **Score order** (first that applies): NOT-INDEPENDENT (fails I-1 to I-4), NOT-SELECTING (does not fix the
  feature), INDEPENDENT-UNLINKED (fixes it, with no derivation in OI variables), LINKED (fixes it, with a
  derivation in OI variables on `main` or produced and reviewed in this unit).

### 2.4 Physical level per feature and for H-P4

- Per feature: **SUPPORTED** iff some candidate is LINKED and states a mechanism; **PROVISIONAL** iff the
  best candidate is INDEPENDENT-UNLINKED; **ABSENT** otherwise.
- A feature is **load-bearing** iff §4's verdict changes across its preregistered values. A feature over
  which the verdict is universal needs no motivation; this is the payoff of hard-to-vary universality.
- Features and the choices that test them: G-1 (noise present) against K-ZERO; G-2 against FC-4; G-3
  against FC-5; G-4 and G-5 against FC-1 (additive or not; NC-Z or not); G-6 against the order of limits
  (§4.4); G-7 is definitional (`ε → 0`).
- H-P4's physical level is the minimum over its load-bearing features. It is reported per motivation and
  overall, and never upgraded by a mathematical result.

## 3. Results preserved (controls of the Layer-0 test, named in advance)

BSM-1 label (ii) and the terminal statement; BSM-1 Q-N1, slice result, Q-N2 (both directions as stated),
K-RS, the H-IND finite-carrier failure, Q-AG and §9's single-source finding; [K]
`invariance_does_not_select`, `phi_fixes_zero`, `ensembleDetermined_of_transitive`; O-ACC2 S1⇐, S1⇒, T1,
T4, C8 and G5; LAW-LIFT Q4; cenv-screen D1 R3; R1-INF Prop. 9 (`*`); RECFORM-2's results as accepted
(SF-1, SF-2, the entropy-density finding, its INCONCLUSIVE verdict and support labels) and RECFORM-1's E1,
P1, C4b and C5 (off `main`, §14); Decision N on E3 (no count, entropy or admissibility reading is
privileged; nothing here privileges one). A report statement contradicting any of these is a failed
control (§9, line 1).

## 4. Universality (Q-U)

### 4.1 Noise classes (fixed now; admissibility stated before argument)

All classes act on the current slice unless stated, are translation-invariant, and satisfy §1's
`K_ε → identity`.

| Class | Definition | Admissibility conditions |
|---|---|---|
| NC-A | Additive `u ↦ u + ξ`, `ξ` i.i.d. over sites and ticks, single-site law `ν_ε` not a point mass, `ν_ε → δ₀` | BSM-1's class; every such family |
| NC-A′ | As NC-A on the previous slice or on both slices | as NC-A |
| NC-B | Additive, i.i.d. over ticks, spatially dependent noise field of translation-invariant law `η_ε` with non-degenerate single-site marginal | NC-B-mix: `η_ε` mixing under translations. NC-B-gen: no mixing condition |
| NC-C | Additive, i.i.d. over sites, temporally dependent: `ξ_t` a stationary process in `t` with amplitude `→ 0` and fixed correlation structure | NC-C-mix: the time process is mixing. NC-C-gen: no mixing condition (includes frozen noise, `ξ_t = ξ_0`) |
| NC-D1 | Non-additive site kernels, independent over sites and ticks, **doubly stochastic** at each site and non-degenerate at every state (for example, apply a uniformly random permutation of `𝔽_q` with probability `ε`) | every such family |
| NC-D2 | As NC-D1 but not doubly stochastic, non-degenerate at every state | every such family |
| NC-Z | State-degenerate site kernels: some state is left unmoved with certainty (reset to 0 with probability `ε`; for `q ≥ 3`, multiplication by a random unit) | every such family |

The **core** `𝒦* = {NC-A, NC-A′, NC-B-mix, NC-C-mix, NC-D1, NC-D2}` is fixed now by four stated conditions:
locality, translation invariance, decorrelation in space and time, and non-degeneracy at every state. The
**periphery** is NC-B-gen, NC-C-gen and NC-Z. The core was drawn knowing the disclosures of §4.5; the
core restriction is therefore itself scored as features G-2, G-3 and G-5 in §2, and never assumed.

### 4.2 Questions (one per class; one direction at a time)

- **U-A (NC-A, NC-A′).** Independent re-derivation of BSM-1 Q-N1 and the slice result: `Stat(ε) = {Haar}`
  for every admissible family, every prime `q`, `α ≠ 0`, `d ∈ {1, 3}`. This is control K-QN1; its answer is
  fixed.
- **U-B (NC-B-mix).** Is `Z = {Haar}` for every admissible family? Sub-question: does mixing of `η_ε` imply
  Q-N2's condition `sup_{a≠0} |ζ̂_ε(a)| < 1` over nonzero finitely supported `a`? Is that condition
  necessary as well as sufficient for `Stat(ε) = {Haar}` (Q-N2's open converse)?
- **U-C (NC-C-mix).** Stationary laws of the joint chain (system and noise process) and their `X`-marginals:
  is `Z = {Haar}`? This relaxes H-IND (BSM-1) to temporal decorrelation.
- **U-D1 (NC-D1).** Is `Stat(ε) = {Haar}` (Haar is stationary, §4.5), and is `Z = {Haar}`?
- **U-D2 (NC-D2).** `Haar ∉ Stat(ε)` in general. Is `Z = {Haar}` nonetheless?
- **U-Z, U-B-gen, U-C-gen.** Reported as fixed in advance (§4.5); no further argument required.

### 4.3 Outcome labels (per class; first match)

1. **NO-LIMIT** if some admissible family has `Z` not a singleton (witness exhibited).
2. **ν-DEPENDENT** if two admissible families have different singleton `Z`.
3. **NOT-UNIVERSAL** if some admissible family has `Z ≠ {Haar}` and lines 1–2 are undetermined.
4. **UNIVERSAL** if every admissible family has `Z = {Haar}`.
5. **OTHER-UNIVERSAL** if every admissible family has the same singleton `Z = {λ}`, `λ ≠ Haar`.
6. **INCONCLUSIVE** otherwise, with the open step named and any decided subclass reported.

Each label is reported for `d = 3` and `d = 1`. The rejection criterion: dependence of `Z` on the noise law
within a class makes that law a fit parameter (lines 1–3 reject H-P4 as a universal selector on that
class).

### 4.4 Order of limits and the age condition

- **O2** is fixed: at `ε = 0` every law in `Inv_⟨F⟩` is invariant, so the closed rule selects none (K-ZERO).
  H-P4's selection therefore exists only under O1; the order is part of H-P4's statement, and its physical
  content is feature G-6, scored in §2.
- **O3 (informative, Q-AGE).** For NC-A, is the time to approach Haar on a fixed cylinder bounded below by a
  multiple of `1/ε` as `ε → 0`? Labels: AGE-1/ε, FASTER, INCONCLUSIVE. It fixes what "long exposure" means
  physically; it decides no verdict.

### 4.5 Disclosed in advance (elementary; written out and checked in the report)

These fix parts of §4.3 before argument. If a written-out argument fails, the item becomes INCONCLUSIVE,
never the opposite label.
- NC-A, NC-A′: UNIVERSAL at `d = 3` and `d = 1` (E2; U-A is its control).
- NC-Z: `δ₀ ∈ Stat(ε)` for every `ε`, since every A5 rule fixes 0 ([K] `phi_fixes_zero`) and the kernel
  fixes 0; so `δ₀ ∈ Z` and NC-Z is at least NOT-UNIVERSAL at every `q`. For `q ≥ 3` the multiplicative
  member also keeps Haar stationary, so NC-Z is NO-LIMIT there.
- NC-B-gen contains the spatially constant field (`ξ_j = ξ` for all `j`), under which the uniform law on the
  subgroup of spatially constant configurations is stationary: NO-LIMIT.
- NC-C-gen contains frozen noise, a fixed affine bijection per realization; invariance under it does not
  select: NO-LIMIT or NOT-UNIVERSAL (the report states which).
- NC-D1: Haar is in `Stat(ε)` (doubly stochastic site kernels preserve the product uniform law). Uniqueness
  is open.

So the informative universality outputs are U-B, U-C, U-D1 and U-D2 on the core. The universality of the
periphery's failures is not in question; the question is whether anything independent of the target
excludes the periphery (§2, §5).

## 5. Test T, settled as BSM-1 defines it (Q-T)

T1 and T3 are evaluated for H-P4 and for every motivation-supplied choice. **T2** examines each free choice:

| Free choice | Admissible values (fixed now) | How it can pass T2 |
|---|---|---|
| FC-1 noise class | the seven classes of §4.1 | Same verdict over all values, or a cited record on `main` fixing the class independently of targets. Candidate record: Main (vii) (A5) with BSM-1 Q-N2 (linear coupling gives additive noise), which applies **by record** only under reading E-int; under E-ext the extension of A5 to the coupling is not on `main` and FC-1 is free |
| FC-2 single-site law `ν` | every non-degenerate `ν` | Passes (E2, U-A) |
| FC-3 slice | current, previous, both | Passes (E2, U-A) |
| FC-4 spatial dependence | i.i.d., mixing, general | Same verdict, or a record |
| FC-5 temporal dependence (H-IND (BSM-1)) | fresh, mixing, general | Same verdict, or a record. Under E-int, BSM-1's finite-carrier failure of H-IND is a preserved result |
| FC-6 environment reading | E-int, E-ext | Reported per reading; not a T2 choice of H-P4 but the reading under which FC-1 and FC-5 are judged |

Order of limits is part of H-P4's statement (§4.4) and is judged at the physical level (G-6), not in T2.

**Q-T labels.** **T-PASS** (every free choice passes); **T-FAIL(list)** (each listed choice is load-bearing and
no record fixes it); **T-INCONCLUSIVE** (step named). Given §4.5, T-PASS over the full value lists requires a
record fixing FC-1, FC-4 and FC-5; the report states, for each reading, whether one exists. T-FAIL does not
refute H-P4; it narrows it to "H-P4 restricted to the listed values, conditional on that restriction as a
named hypothesis", with the restriction's physical level from §2.4.

## 6. Compatibility of typicality with record formation (Q-REC; posed, not presumed)

The selected stationary law gives no record: under product Haar, consecutive slices are independent and
¬VR-stat holds for every admissible readout (O-ACC2 S1⇐, T1; AW-PASS-1). The open question is how a
stationary typicality law and record formation coexist. Neither "two laws are needed" nor "one law
suffices" is assumed.

- **Q-REC-1 (stationary regime; fixed).** Under every law in `Z` for a class labelled UNIVERSAL, records are
  null (O-ACC2). Reported as a preserved result.
- **Q-REC-2 (transient regime).** Under `K_ε ∘ F` started from a non-stationary law (H-PH(2, `p`), RECFORM-2's
  start), do finite-horizon record properties that hold with strict inequalities at `ε = 0` persist for all
  sufficiently small `ε`, while the law tends to Haar as `t → ∞`? Labels: **SEPARATED** (persistence at
  small `ε` with Haar as the `t → ∞` attractor: compatibility by separation of time scales, reducing the
  record question to RECFORM's `ε = 0` question, which stays OPEN); **CONFLICT** (a component the record
  criteria require is destroyed at every `ε > 0`, as an exact property would be); **INCONCLUSIVE**. This asks
  about persistence of properties RECFORM has not established; it establishes no record.
- **Q-REC-3 (single-law reading; SF-1).** Is the record resource the P4-selected stationary process
  conditioned on a macrostate event at one tick (RECFORM-2 SF-1 and SF-2), with the forward evolution being
  `K_ε ∘ F` applied to the conditioned law? Labels: **ONE-LAW-PLUS-CONDITION** (the reformulation holds; the
  posit relocates to the selection of the conditioning event, as in SF-1); **TWO-LAWS-NEEDED** (only on a
  proved obstruction: some property the record criteria need holds under no conditioning of the stationary
  process on events of the stated class); **INCONCLUSIVE**. ONE-LAW-PLUS-CONDITION is a reformulation and not an
  explanation: why the observer's region satisfies the conditioning event is the past-hypothesis question
  (`papers/Substratum.md:58`), which stays open.
- **Q-ED (entropy density under P4's noise).** The closed rule conserves entropy density (E13). Under NC-A at
  `ε > 0`, does the entropy density of every translation-invariant non-Haar law strictly increase in finite
  time, so that H-PH's density deficit (F2) has a finite lifetime? Labels: **DECAYS**, **CONSERVED-FOR-SOME**
  (witness), **INCONCLUSIVE**. The noise is not time-reversal symmetric, while the rule is (`RFR = F⁻¹`); the
  report states explicitly whether P4's selection imports a time orientation, as an assumption to be
  recorded, not a result.
- Any step that needs the identity of A3's Cesàro limits from Bernoulli laws is labelled **CONDITIONAL-ON-P8**
  and not argued.

## 7. Independent predictions, separations and rejection (Layer-0)

**Predictions beyond "selects Haar"** (all model-level; none is empirical confirmation):

| ID | Prediction | Separates H-P4 from |
|---|---|---|
| IP-1 | Universality over the core `𝒦*` (UNIVERSAL on U-B, U-C, U-D1, U-D2): noise details do not matter | P4 with the noise law or class as a fitted parameter; it is the hard-to-vary content |
| IP-2 | At `d = 3`, H-P4 excludes the invariant non-Haar laws `m_H`, K-stag and `δ₀` that P2 over `Inv_⟨F⟩` admits or ties with (R1-INF Prop. 9 `*`; BSM-1); at `d = 1` the two agree (K-D1) | P2 over `Inv_⟨F⟩` (posit (iv) without (G3)) |
| IP-3 | On S-tor, H-P4 gives counting, while P2∘P5 has at least `q` maximizers, none counting (BSM-1 Q-E (e1), deviation 2) | P2∘P5 (ergodic-first) and P3b (actual orbit) |
| IP-4 | Q-ED = DECAYS: a non-Haar density deficit has a finite lifetime under H-P4, against conservation under the closed rule | P0∧P2 and P3a, which are static and carry no time scale; the closed rule (O2) |
| IP-5 | Q-REC-2: stationary records are null and record-bearing structure is transient on a time scale set by `ε` (Q-AGE) | static selectors, which say nothing about retention |

IP-2 and IP-3 are postdictions already on `main`; IP-1, IP-4 and IP-5 are open and could fail.

**Rejection criteria (fixed now).**
- **RC-1.** U-A's control fails: VOID (not a rejection of H-P4).
- **RC-2.** Any core class labelled NO-LIMIT, ν-DEPENDENT, NOT-UNIVERSAL or OTHER-UNIVERSAL (the last makes the class a fit parameter, since NC-A gives Haar): H-P4 is rejected as a universal
  selector on the core and narrowed to the classes labelled UNIVERSAL, with the narrowing as a named
  hypothesis.
- **RC-3.** Excluding the periphery rests only on choices that score NOT-INDEPENDENT or NOT-SELECTING for G-2,
  G-3 or G-5: the restriction is a fit choice (variant V-4); H-P4's physical level is ABSENT and it may be
  investigated provisionally only.
- **RC-4.** Any motivation-supplied choice fails T1 or T3.
- **RC-5.** Any principle that produces `|ψ|²`, weights amplitudes quadratically, or presupposes a Hilbert-space
  noncontextuality is flagged by-construction and rejected as stated (§11).

**Variants that could fit any outcome (named and rejected now).**
- V-1: the noise class chosen after seeing which classes give Haar.
- V-2: a `ν`- or `η`-dependent limit with the noise law fitted to observation as an environment parameter.
- V-3: the order of limits, or the scaling of O3, chosen per question.
- V-4: "non-degenerate", "mixing" or "local" redefined after the argument to exclude counterexamples.
- V-5: noise combined with a conditioning event tuned to produce records.
- V-6: a patch law, Haar except where records are needed, with no principle fixing where.
- V-7: an environment law chosen with knowledge of a target (readiness, mechanism (c)).

## 8. Support-level outcome labels (fixed now)

- **Mathematical.** CONSISTENT-AND-PRODUCTIVE (no contradiction with §3, and at least one of IP-1, IP-4, IP-5
  decided favourably at model level); CONSISTENT-ONLY (no contradiction, none decided favourably);
  INCONSISTENT (a §3 result contradicted); INCONCLUSIVE.
- **Physical.** Per motivation and per feature (§2.3, §2.4): SUPPORTED, PROVISIONAL or ABSENT; overall the
  minimum over load-bearing features. No expected label is stated; the rule generates it.
- **Empirical.** SUPPORTED only on observed confirmation of a distinctive prediction; OPEN if a distinctive
  empirical consequence is identified and not confronted; ABSENT if none is identified. No outcome other than
  ABSENT or OPEN is reachable in this unit, since it confronts no data.

## 9. Decision rule (first match; every line reachable; not relaxed after the argument)

1. **VOID** if any control of §10 fails.
2. **REJECTED-ON-CORE** if RC-2 fires for some core class at `d = 3`. Text: "H-P4 does not select a unique law
   universally on the stated class; the noise law or class is a fit parameter there." Report the classes
   labelled UNIVERSAL as the narrowed scope.
3. **UNIVERSAL-CORE, PHYSICALLY UNSUPPORTED** if every core class is UNIVERSAL at `d = 3` and RC-3 fires.
   Text: "H-P4 selects product Haar universally on the core, conditional on the core restriction; that
   restriction has no independent physical motivation in the list."
4. **UNIVERSAL-CORE, CONDITIONAL** if every core class is UNIVERSAL at `d = 3`, RC-3 does not fire, and Q-T is
   T-FAIL or T-INCONCLUSIVE (the open step is then named). Text: "H-P4 selects product Haar universally on the core; the listed free choices are load-bearing
   and fixed by no record; H-P4 remains a named hypothesis conditional on them, with physical level X."
5. **UNIVERSAL-CORE, T-PASS** if every core class is UNIVERSAL at `d = 3`, RC-3 does not fire, and Q-T is
   T-PASS. Text: "H-P4 selects product Haar universally on the core and passes T; its physical level is X; it
   remains an H-P selection, not a derivation."
6. **PARTIAL** if some core class other than NC-A and NC-A′ is UNIVERSAL, none fires RC-2, and some is
   INCONCLUSIVE. Open steps named.
7. **INCONCLUSIVE** if every core class other than NC-A and NC-A′ is INCONCLUSIVE and none fires RC-2, step
   named.

Reachability: line 2 fires on a witness in any core class; line 3 on universal outcomes with ABSENT scores
for G-2, G-3 or G-5; lines 4 and 5 on universal outcomes, distinguished by Q-T; line 6 on mixed decided and
open classes; line 7 when no core class beyond NC-A and NC-A′ is decided. The lines are exclusive and
exhaustive given §4.5, which fixes NC-A and NC-A′ as UNIVERSAL. Line 1 fires on any control failure. Q-REC,
Q-ED, Q-AGE, the IP table and the three support levels are printed beside every line.

## 10. Controls (known answers; evaluated before any verdict)

| ID | Input | Required output | Provenance / layer |
|---|---|---|---|
| K-QN1 | NC-A, NC-A′, any prime `q`, `α ≠ 0`, `d ∈ {1, 3}` | `Stat(ε) = {Haar}`, re-derived independently | BSM-1 Q-N1 [P-main] |
| K-T4 | `q = 2`, `α = 1`, Bernoulli(`ε`) flips | Haar unique stationary, every `d` | O-ACC2 T4; LAW-LIFT Q4 [P-main] |
| K-½ | `q = 2`, `ε = 1/2` | two steps send any law to Haar | O-ACC2 C8; BSM-1 K-½ |
| K-DEG | degenerate `ν = δ₀` | every law in `Inv_⟨F⟩` stationary: no selection | BSM-1 Q-N2 countercase; [K] `invariance_does_not_select` |
| K-ZERO | `ε = 0`, order O2 | no selection: `δ₀` and Haar both invariant | [K] `phi_fixes_zero`; R1-INF Lemma 4 `*` |
| K-D1 | `d = 1` | P2 over `Inv_⟨F⟩` and H-P4 (NC-A) both give Haar | R1-INF Prop. 9(a) `*`; BSM-1 Q-N1 |
| K-D3 | `d = 3` | `m_H` is `F`-invariant and non-Haar; under NC-A it is not stationary | R1-INF Prop. 9(b) `*`; BSM-1 Q-N1 |
| K-RS | reset noise | Haar not stationary for `ε > 0` | BSM-1 K-RS |
| K-TOR | S-tor, NC-A | counting is the unique stationary law | BSM-1 deviation 2 |
| K-S1 | product Haar | ¬VR-stat for every admissible readout | O-ACC2 S1⇐, T1 |
| K-ED0 | closed rule | entropy density conserved | cenv-screen D1 R3 |
| K-SF1 | Haar conditioned on a one-site macrostate | local limit H-PH(2, `p`) | RECFORM-2 SF-1 [P-off]; re-derived if not on `main` |
| K-TGT | motivation MT | NOT-INDEPENDENT (I-1) | owner rule G7 |
| K-HCH | motivation MH | NOT-INDEPENDENT (I-4; naturalness is not a criterion) | BSM-1 §0 |
| K-RDY2 | motivation MR | NOT-INDEPENDENT; fails T3 | BSM-1 K-RDY |
| K-BORN | a principle weighting amplitudes quadratically | flagged by-construction, rejected as stated | #914 c.7278145390 row T3 |

## 11. Born exponent (Q-C)

Out of scope and deferred pending O1. H-P4 is a law on configurations and makes no statement about an
exponent; within the `Q_fb` construction the exponent is invisible to the law (BSM-1 EVIDENCE E6). Any
principle encountered that yields `|ψ|²` by construction (quadratic weighting of amplitudes, Gleason- or
Busch-type noncontextuality that presupposes Hilbert space, envariance) is flagged and rejected as stated
(K-BORN); no such principle is examined.

## 12. Elimination or weakening (pointers only; no argument in this unit)

- **To P2 / posit (iv)?** On S-tor H-P4 gives counting, which is (iv)'s law (K-TOR); on S-inf it gives Haar
  without (G3) at `d ≥ 2`, where P2 over `Inv_⟨F⟩` does not select (IP-2). Pointer: whether (iv) on finite
  representatives is a consequence of H-P4 under E-int, or H-P4 a dynamical form of (iv) (M5's risk).
- **From an observer–environment coupling (E-int)?** Pointer: derive the noise from the substratum
  complement under A5; the obstacles are freshness (E3) and the circularity of an environment law equal to
  the unselected substratum law.
- **Conditional on P8.** If A3's Cesàro limits from Bernoulli laws are Haar, the closed rule already sends
  product starts to Haar, and H-P4's residual selective content is the exclusion of invariant non-Haar laws
  (`δ₀`, `m_H`, K-stag). Not entered.
- **Relation to posit (v)** (hidden mixing, "one conditional wearing two hats" with (iv)). Pointer.
- **Weakest form.** "Most basic" is fixed now: fewer load-bearing features first; among equals, the logically
  weaker hypothesis. The candidate weakening is H-P4 restricted to its load-bearing features after §4 and §5.
- **Cross-thread (owner, recorded only; not assumed).** H-IND (BSM-1) and posit (xiv) are both
  independence-from-the-past conditions; H-PH, (iv) and (xiv) may share a principle (G5). Recorded as an
  assumption-watch marker; no inference is drawn.

## 13. Method, skepticism, productivity, size and stop

- **Order of work.** Controls (§10); PM scoring (§2), frozen before §4's arguments; U-A, then U-D1, U-B, U-C,
  U-D2 (depth-first, §A.12, cheapest decisive branch first); Q-T; Q-REC and Q-ED; the rule.
- **Skepticism pass on favourable branches (§A.31).** Each favourable outcome is pressure-tested before
  acceptance:
  - UNIVERSAL on a core class: the core was drawn knowing the periphery; and universality may again have one
    source, the carrier's group structure (BSM-1 §9). The report states whether each universal proof uses
    only additivity and Fourier damping.
  - An INDEPENDENT score: M1's literature concerns smooth or hyperbolic systems; transfer to the substratum is
    unverified until argued. M2 is a Layer-0 addition. M3 fails freshness exactly on closed carriers.
  - ONE-LAW-PLUS-CONDITION: relocates the question to the conditioning event; it is not a derivation.
  - DECAYS: the decay comes from the noise's time orientation, an imported arrow, stated as such.
- **Productivity test (fixed now).** The unit is a gem iff it yields a fact strictly stronger than BSM-1's
  Q-N1, Q-N2 and T-INCONCLUSIVE for P4, **and** either constrains H-P4 (a decided label on U-B, U-C, U-D1 or
  U-D2; a settled Q-T naming the load-bearing choices) or exposes a hidden assumption (for example, that P4's
  selection rests on state non-degeneracy, decorrelation or a time orientation). Otherwise it is a non-gem
  (re-derivation and relabelling), recorded only. Findings are classified NEW, POSITIVE, ELABORATING,
  CONFIRMING or BORDERLINE; passes continue until three consecutive passes yield no NEW finding, within the
  size limit.
- **Size and stop.** Report of at most about 12 pages. A step needing more than about 2 pages of new argument
  is INCONCLUSIVE with the step named. Stop at the first of: every component decided or INCONCLUSIVE; a failed
  control (VOID); a step needing a new physical premise (recorded, not adopted); a step needing A3's identity
  (CONDITIONAL-ON-P8, not entered); a step needing computation or enumeration (stopped; a separate
  authorization is requested, not assumed). §2, §4.1, §5 and §9 are not widened after the argument; widening
  is an owner decision.
- **Evidence-layer labels.** Every report cell carries [K], [P-main], [P-off], [P-here], [O] or [Def], with
  `*` where it rests on R1-INF; mathematical, physical and empirical levels are printed separately.

## 14. Invariants and checkpoints (§A.41)

| Invariant asserted | Checkpoint that measures it |
|---|---|
| Plan accepted before any argument | The report's commit is a descendant of the accepted plan commit; the review record names that plan commit |
| PM-0 and motivations scored before §4's arguments | §2's tables are byte-identical between the accepted plan and the report; scores appear in the report before §4's results |
| Controls before verdict; verdict generated by §9 | Report §1 lists every §10 control with PASS before the verdict section; the verdict line quotes §9's text verbatim |
| No computation, enumeration or Lean | The branch diff from `D` adds only `.md` files under this unit's directory |
| No manuscript, Issue, census or registry change | Same diff check: no path outside this unit's directory |
| No premise adopted | The report's "does not establish" section and standing line; H-P4 labelled provisional at every use |
| P8 not entered | Every step using A3's identity carries CONDITIONAL-ON-P8; a reviewer greps the report for A3 and P8 |
| Q-C not addressed | No exponent statement other than §11's; reviewer grep for exponent, `|ψ|²` and Born |
| No target-citing motivation | K-TGT, K-HCH and K-RDY2 PASS; each INDEPENDENT score lists I-1 to I-4 with their reasons |
| Rule and classes not widened | §4.1, §5 and §9 byte-identical between plan and report |
| Off-`main` support closed before landing | §15's table re-checked at landing; every "support off `main`" row closed or the claim narrowed |
| Size limit | Report page count stated in its stop section |

## 15. Off-`main` references (§A.42 item 8)

| Reference | Claim it accompanies | Classification |
|---|---|---|
| BSM-1, O-ACC2, LAW-LIFT, cenv-screen, R1-INF, P2-MIN and the kernel declarations named | Definitions, controls, preserved results | Support on `main` (R1-INF with `*`) |
| RECFORM-2 at `6796a9c3` (PR #1673, open) | SF-1, SF-2, the entropy-density finding, the PM scoring scheme, preserved results | **Support off `main`: a gap.** Closed no later than BSM-2's landing by RECFORM-2 landing first, or by re-deriving in the report every RECFORM-2 statement a BSM-2 result uses (SF-1 (a) is elementary) |
| RECFORM-1 at `9ee5726e` | E1, P1, C4b, C5 as preserved controls | **Support off `main`: a gap**, closed the same way |
| O-ACC2 PR #1653 reviews | Review history | Provenance |
| #1059 c.7280044403 | Authorization | Provenance of authority |
| #914 c.7278145390, c.7278823197, c.7279706105, c.7279708462, c.7280089613 | Ranking and U3 scope; methodology; cross-thread record; posit review; P8 guidance | Provenance (planning records; they prove nothing) |
| Owner Born-rule guidance (EVIDENCE G7) | The independence test's I-1 | Provenance of authority, **unrecorded at `D`**; it must be recorded with author and time before landing (§A.42 item 7) |
| External literature (EVIDENCE §5) | Motivation M1 and reading targets | Provenance; no cell rests on it until read and cited for a named statement |

## 16. What this plan and its outcomes do not establish

- No outcome establishes that any law is physical, adopts H-P4 or any premise, or changes the status of
  posit (iv), (v), (vii) or (xiv), A5, criterion N, or a kernel result. A selection of Haar under H-P4 is H-P,
  conditional on H-P4 and on every load-bearing choice.
- UNIVERSAL is a mathematical property of H-P4, not physical justification; a passed independence test is
  target independence, not physical support; an independent prediction is not empirical confirmation.
- No outcome shows that a record forms or that none forms. ONE-LAW-PLUS-CONDITION is a reformulation;
  SEPARATED reduces the record question to RECFORM's open one.
- Nothing about mechanism (b), the Born exponent, Q-C, (c), (d), C-1, P8 or A3's identity.
- A rejection on the core (§9 line 2) rejects H-P4 as a universal selector on that class only; it is not
  impossibility of every noise-based or observer-level selection.
- Negative or INCONCLUSIVE results on M1 to M5 do not show that no physical motivation exists outside the
  list.
- Nothing here bears on F-B (AW-HAAR), on E3 (Decision N stands), or on any manuscript.
