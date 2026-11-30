# OI-QM-APPROX-1, O5 (δ-condition sourcing): evidence review

Evidence review for a bounded planning unit. It records what the corpus on `main` already says
about the physical source of the δ-conditions V_δ and I_δ, so that `PLAN.md` beside it can fix its
questions, classification, controls and decision rule before any argument. It contains no new
argument, derivation or computation. Nothing here is adopted, promoted or proposed for the
manuscripts.

- **Accountable Issue:** #1216 (OI-QM-APPROX-1), open node O5. Parent programme #1169. §8 item F1
  records a routing question about this.
- **Authorization.** Owner `amaybaum`, 2026-11-30, quoted verbatim in the coordinating brief:
  "Approved: bounded planning for G3 (#873) and δ-condition sourcing (#1216 O5). Execution
  requires separate approval. … For δ-condition sourcing, distinguish physically derived
  conditions from additional assumptions. Keep conclusions relying on SD-1 conditional until
  Theorem S is verified. Both plans require independent acceptance before execution." No GitHub
  record of this decision was found when this review was written. The record that lands must cite
  one, with its author and time (§A.42 item 7).
- **Owner-accepted guidance (in substance), R5.** "Approximate reconstruction: the physical source
  of the δ-conditions. It would decide whether OI supplies V_δ and I_δ (O5). … Cheapest step: a
  paper definition of what approximate inert spectators would mean for the native rule. Success:
  a stated, testable sourcing criterion. Failure: O5 reduces to the row 8/9 negatives. Risk:
  progress on the consistency axis only (§A.23)." The owner also asked whether locality, finite
  observational capacity, the native dynamics or coarse-graining provide the conditions.
- **Pinned source.** `main` = `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Every `path:line` below
  is at this commit. "Main" = `papers/Main.md` (SHA-256 prefix `4271f6424526f4ff`); "GR" =
  `papers/GR.md` (`141818e5ebf9aa6b`); "SM" = `papers/SM.md` (`24054deddb2b46f3`); "OB/" =
  `verification/lean-mathlib/OIBridge/`; "APX/" = `verification/programmes/oi-qm/approximation/`.
- **Method.** Read-only: `git show` and `git grep` at the pin, and GitHub REST reads of #1216 and
  #914. No Lean was built and nothing was run. Kernel declarations were confirmed by name and by
  reading their statements. Where two kernel theorems are composed below, the composition is a
  reading of their statements; no single kernel theorem states it (label [K-comp]).

**Labels.**
- [K]: a kernel declaration on `main`, confirmed by reading its statement.
- [K-comp]: a composition of [K] statements read here and not stated as one theorem; it is
  unchecked by the kernel as a composition.
- [P-main]: a statement of Main, GR or SM.
- [P-rec]: a preserved approximation record (units 2 and 3, UN-1). These are reviewed paper
  derivations, partially verified (§A.46 item 8).
- [MR]: model-reviewed only. SD-1's Lemma C and Theorem S carry this label. Independent
  verification beyond model review is outstanding (`APX/soundness-dimension-20261130/PRESERVATION.md`,
  "Verification status and remediation").
- [L]: standard literature, recalled. No step relies on it.

***

## 1. The objects

### 1.1 V_δ and I_δ (unit 2, `APX/unit2/PLAN.md` §3)

The norms are as follows. ‖F‖ = sup_{X ≠ 0} Σ_a ‖F_a(X)‖₁ / ‖X‖₁ over all complex matrices, the
family induced trace norm. For a single map the norm is ‖·‖_{1→1}. Levels are ancilla levels n ≥ 1
with carrier A × Fin n and N = d·n. Λ is a set of levels.

- **V_δ (validity).** For every available family at a level in Λ, every branch a and every positive
  semidefinite X with tr X = 1: dist₁(F_a(X), PSD) ≤ δ. And for every X:
  |Σ_a tr F_a(X) − tr X| ≤ δ‖X‖₁.
- **I_δ (inert spectators).** For every family F available at level n, every finite spectator R and
  every relabelling e : R × (A × Fin n) ≃ A × Fin m′ with n, m′ in Λ, there is a G available at
  level m′ with ‖G − withSpectator_e(F)‖ ≤ δ.

At δ = 0, with Λ all levels, these are the exact conditions (i) `CompositeOperationalValidity`
(OB/OperationalValidity.lean:88) and (iii) `InertSpectatorCompositionality`
(OB/SpectatorBridge.lean:223), Main:574. Unit 2 Q0 (`APX/unit2/REPORT-r3.md` §1.2) records that
neither δ-form refers to the quantum instrument set. Both are stated inside the complex matrix
kinematics, which is taken as given (W3). The kinematic maps in them (`withSpectator`, the PSD
cone, the trace) stay exact. Unit 3 keeps them exact as well (`APX/unit3/PLAN.md` §1).

### 1.2 The consumer: SD-1 Theorem S [MR]

`APX/soundness-dimension-20261130/REPORT.md` §2 states Theorem S. Let m ≥ 1 and 0 < δ ≤ 1/(6m+2).
Let T be a theory on the inherited kinematics, either a `FiniteOperationalTheory` or in any
class(η). Suppose T satisfies V_δ and I_δ for families with at most m outcomes on the levels
{n, N·n}. Then every available family F at level n with at most m outcomes has a quantum
instrument F̃ with ‖F − F̃‖ ≤ (12m+3)δ.

- **Hypotheses used.** V_δ at levels n and N·n. I_δ from level n into level N·n, with a spectator
  of size N, a copy of the level-n carrier. No structure rule is used.
- **Conditionality.** The report states that Theorem S is conditional on the norm lemma N1 [P-rec]
  and on Sion's minimax theorem [L]. Its preservation record classes it as model-reviewed only.
- **Its own "does not establish" (§8).** It does not establish "That OI, or any finite mechanism,
  supplies V_δ, I_δ or any δ-form (O5)". It does not establish "A physical error model, or any
  selection or realization claim: the δ-forms put one δ on every family at every size and are not
  a local-gate error model".
- **What it bears on.** Theorem S bears on soundness only. Theorem 4's coverage half (unit 2
  Theorem 3) needs U_δ, C_δ and I_δ of the two-outcome readout, and keeps the factor log₂(mN²)
  (SD-1-C, open).

### 1.3 Controls with independent known answers [P-rec]

| Theory | Source | V | I | Other |
| --- | --- | --- | --- | --- |
| exact finite QM | definition | exact | exact | all five exact |
| T_dec (decomposable maps) | unit 2 Theorem 5 | exact | fails for every δ < 1/2 at every level with N ≥ 2 | U, C, L exact; M_H(T_dec, Q) = 0 at every level |
| T_s (rescaled QM, s > 0) | unit 3 `PRESERVATION.md` §7, item D1 (partially verified) | V_s, not V_0 | exact | dist_Q = s; in class(η) with η_r ≤ s(1+s) |
| T_alg (algebraic Kraus entries) | unit 2 Proposition 1 | exact | exact | U_δ for every δ > 0, U_0 fails |
| T^(L) | unit 2 Proposition 9 | exact | exact | U_δ fails at level L for every δ < 1 |

class(η) is unit 3's class of theories satisfying the six structure rules of Main:574 (a)–(f) to
accuracy η (`APX/unit3/PLAN.md` §2). SD-1's check K3 records why Theorem S does not apply to T_dec:
"step 2 of Theorem S needs the available G of I_δ at level N·n and does not run for T_dec".

### 1.4 Open nodes named in the brief

Unit 2 §8 lists the open nodes. Its wording for O5 is:

- O4: "A converse under M_C uniform in the level". Open.
- O5: "Whether any OI-derived theory satisfies C_δ for small δ". Marked "outside this unit (#1169,
  #1211)".
- O6: "Derivation of the complex matrix kinematics (Main:572)". Open and outside the unit; at the
  pin the passage is Main:574.
- O7: "Histories with preparations other than the inputs". Open.

SD-1 `PRESERVATION.md` lists "OI supply of the δ-conditions (O5); a physical error model" as
"Open", with accountable Issue #1216, and states "Separately authorized work (§A.29)".

***

## 2. What Main and GR say about supply of the conditions [P-main]

- **The characterization.** Main:574 is the operational-extension boundary. Exact finite operational
  QM on a finite carrier is equivalent to (i)–(v), within complex matrix kinematics taken as given.
  Each condition is independent of the others and of the C1–C4 process (`five_way_minimality`,
  OB/RankGapTheory.lean:702; `oi_alone_not_qm`, OB/GeneralCarrier.lean:160 [K]). The text continues: "so
  that what the OI architecture must supply is named condition by condition".
- **Main:82, :360, :594 and :788.** The conditions are "none supplied by bare finite OI". Under the
  substratum's stated interventions, "(its finite bijective read-write dynamics and the phase
  intervention), (iv), full reversible control, is not supplied (kernel: `substratumGen_not_control`
  …, on the two-state carrier); whether an extended OI mechanism supplies it, and which of the other
  conditions the substratum supplies, are open" (Main:82).
- **GR:215.** "Conditions (i) and (ii) are well-formedness requirements of any operational theory;
  (iii)–(v) are the substantive selection principles". "whether the substratum supplies (iii) and
  (v), are open."
- **GR:229.** Observational independence is the physical reading of (iii): "an available operation
  remains the same operation when an untouched system is adjoined"
  (`observationalIndependence_iff_inert` [K]).

So Main and GR record I's supply as open, and treat V as a well-formedness requirement whose
supply is not separately discussed.

***

## 3. What the kernel already says about V and I for OI's stated interface

### 3.1 The implementation-generation route

These kernel statements were read at the pin:

- `ImplementationLocality T` (OB/ImplementationLocality.lean:370) [K] asserts that some
  implementation class 𝓘 exists with three properties:
  - (G) `ImplementationGenerated T 𝓘`: at every positive level, a family is available exactly when
    it is instrument-realized by 𝓘. Instrument realization means a protocol of admissible isometric
    steps, native readouts, coarse-graining, feed-forward and the discard of a uniformly attached
    ancilla.
  - (C) `ContextStable 𝓘`: 𝓘 S K → 𝓘 (R × S) (1_R ⊗ K).
  - (L) `LabelInvariant 𝓘`.
- `observationalIndependence_of_implementationLocality` (:957) [K] derives observational
  independence from it.
- `validity_of_implementationLocality` (:971) [K] derives `CompositeOperationalValidity`
  from it. The proof uses only (G), through `krausSoundExt_of_implementationGenerated` (:963).
- `observationalIndependence_iff_inert` (OB/CarrierGeneralOIPlus.lean:75) [K] states that
  observational independence is equivalent to `InertSpectatorCompositionality`.
- `permClass_contextStable` and `permClass_labelInvariant` (OB/SubstratumInterfaceAudit.lean:358,
  :362) [K] hold. `permClass` is the class of scaled partial permutation matrices.
- `permTheory_sourcedOI` (:660) [K] states that `SourcedOI (permTheory A)` holds, and its
  first conjunct is `ReversibleImplementationLocality`.
- `implementationLocality_of_reversible` (OB/MicroscopicReversibility.lean:227) [K] derives
  `ImplementationLocality` from `ReversibleImplementationLocality`.
- `obsTheory 𝒮 = permTheory 𝒮.Conf` (`obsTheory_eq_permTheory`, :775) [K]. The observer theory of a
  substratum is the sourced theory on its configuration space.

**[K-comp] E3.** Composing these statements gives `CompositeOperationalValidity` and
`InertSpectatorCompositionality` for `obsTheory 𝒮`, exactly (δ = 0, every level), on every nonempty
carrier. The same composition holds for `genTheory 𝓘 arch` whenever 𝓘 is context-stable and
label-invariant (`genTheory_implementationLocality`, OB/ImplementationLocality.lean:929 [K]). The
four structural closures of StructuralClosure.lean show that the monomial class `substratumClass`,
which includes the stated phase intervention, is such a class (`substratumClass_contextStable`,
`substratumClass_labelInvariant`, OB/StructuralClosure.lean:243, :257 [K]). This composition has not been checked as one kernel
statement.

**What E3 rests on.** It holds for the theory the kernel generates from the observer's stated
access. It rests on (G), the reading that the observer's available families are exactly those its
access instrument-realizes. It does not rest on the native rule:

- `obsTheory_rule_independent` [K]: "The observer theory does not depend on the rule … configuration-level
  sourcing consumes nothing of A3–A6".
- In this reading a spectator is an abstract tensor factor adjoined as 1_R ⊗ K. Context stability is
  a property of the operator class. It is not a property of the coupling graph or the update.

### 3.2 The ceilings that rows 8 and 9 of #914 record

#914 §2 (body last updated 2026-11-30T07:45:32Z, read 2026-11-30) has these rows:

| Row | Obligation | Dir | Status | Witness |
| --- | --- | --- | --- | --- |
| 8 | "Phase source from the stated access" | →Q | I | `permTheory_phase_ceiling` (FrozenSourcing) |
| 9 | "Dense/nonclassical control from the stated architecture" | →Q | I | `permTheory_dense_ceiling` (FrozenSourcing), `obsTheory_rule_independent` (SubstratumInterfaceAudit) |

The mechanism of both rows is the invariant `NonnegBounded` (OB/FrozenSourcing.lean:65) [K]: every
available composite one-outcome operation preserves nonnegative entries. The sourced theory has
this invariant (`permTheory_nonnegBounded`, `obsTheory_nonnegBounded`, OB/FrozenSourcing.lean:79, :84 [K]). The theory generated
from the interventions with the phase intervention has a sibling invariant, diagonal preservation,
which is what `substratumGen_not_control` (OB/StructuralClosure.lean:330) uses (Main:82). #914's
leverage note says rows 8 and 9 fail through `NonnegBounded`.

**Finding E5 (characterization of rows 8 and 9).** The brief describes rows 8 and 9 as "the
negative results on sourcing instruments and inert spectators". On #914 they are the phase-source
and dense-control negatives. They bear on condition (iv), U, and not on V or I. By E3, the theory
they concern satisfies V and I exactly under (G). The native measurement instrument is row 20,
"O (research)". The plan uses rows 8 and 9 as #914 states them.

### 3.3 A tension to trace (finding E6)

Main:82 and GR:215 record which of (i), (ii), (iii) and (v) the substratum supplies as open. E3
reads V and I as following for the observer theory under (G). One possible reconciliation is that
Main nowhere asserts (G), or the identification of the physical observer theory with `obsTheory`,
as a premise of the framework. Then E3 is conditional on an interface reading that Main does not
state. No such reconciliation is argued here. Under §A.19 the plan treats it as a node to trace
(PLAN N1). Any manuscript consequence would be a separate, propagated change (§A.25) and is not
proposed.

***

## 4. Evidence on the native dynamics and the observer interface

### 4.1 The native rule

- Main:298 gives the reversible nearest-neighbour update at q = 2:
  u′_x = Σ_{z∼x} u_z + v_x, v′_x = u_x.
- SM:228 gives the center-free isotropic linear form x_i(t+1) = α Σ_{j∼i} x_j(t) − x_i(t−1).
- Main:738 item (xiii) records the second-order form as "a posit of the selected lattice model, not
  derived and not an axiom of OI".
- R1-INF's setting writes the selected update as F(u, v) = (αSu − v, u)
  (`verification/audits/foundations/r1-inf-20261119/RESULT.md` §2; a writer's record awaiting delta
  review, provenance only).

### 4.2 Locality and the causal cone

- **Main:370 and :424 (coupling-graph causal cone) [P-main].** After k updates each component depends
  only on initial components within graph distance k.
- **GR §3.2, H-BD (GR:122) [P-main].** H-BD is posited. It is a deep-sector influence bound: for every
  (v, b), the V × B component of φ(v, b, d) differs from a fixed map φ^{VB}(v, b) for at most a
  fraction Δt/τ_BD of d.
- **GR:128, a dichotomy for linear rules [P-main].** For a linear update the fraction in H-BD is "0
  if L = 0, and at least 1 − 1/|im L| ≥ 1/2 otherwise". "The update displayed in [Main §3.2] has
  L ≠ 0 at every cut where a boundary site has a deep neighbour." For the native linear rule,
  approximate decoupling across a cut is therefore all-or-nothing at small positive tolerance.
  This is stated for H-BD's deep-sector influence and not for spectator inertness. Whether an
  analogous dichotomy holds for I is not stated anywhere read.
- **Main:754–766 (§4.6) [P-main].** Correlations between V-localized and B-localized observables
  require propagation from V to B.

### 4.3 Trace-out and coarse-graining

- **Main:290, the Born-form representation [P-main].** The reduced map is
  Φ(ρ) = tr_H U_φ(ρ ⊗ μ_H)U_φ^†, with U_φ a permutation and the hidden prior uniform. This map is
  completely positive and trace preserving by construction.
- **Main:50 (Lemma 2) [P-main].** "a joint preparation may already correlate the two sectors".
- **Main:58, the realization datum [P-main].** A realization carries its own fixed hidden prior μ_H.
- **Main:56 (Lemma 3) [P-main].** The counting measure is "a selection principle, not uniqueness from
  invariance alone".
- **R1-INF (provenance only).** In d ≥ 2, uniqueness of the selected law rests on translation
  invariance (G3).
- **[L].** The literature on reduced dynamics with initial system–environment correlations
  (Pechukas 1994; Jordan, Shaji and Sudarshan 2004; Buscemi 2014) is recalled as bearing on
  whether trace-out maps stay completely positive when the prior is correlated. It was not read
  for this review, and no step relies on it. PLAN step L reads it.

### 4.4 Finite observational capacity

- **Main:48 (Lemma 1) [P-main].** "The finite-capacity clause of the observer definition makes the
  visible configuration space C_V finite." Main:62 adds: "only finite visible resolution is a
  theorem".
- **Unit 2 §1 [P-rec].** "Finite dimension is finite accessible resolution, not A1."
- **What observation of laws can certify [P-rec].**
  - Unit 2 Theorem 5: M_H-closeness, even M_H = 0 at every level, certifies no inert spectators. T_dec
    is the witness.
  - Proposition 11: M_C-closeness certifies nothing at m = 1 or K = 1.
  - Theorem 8: for m, K ≥ 2 and a level set containing every referenced level, M_C < ε gives
    I_{(N_Λ+1)κ} with κ = 184ε. The I tolerance there carries a carrier-dimension factor, and M_C
    presupposes a fixed correspondence with quantum instruments.
- **Level access.** Theorem S uses I_δ into level N·n with a spectator of size N. Whether a
  finite-capacity observer has level N·n available for large n is not addressed anywhere read.

### 4.5 What the native dynamics supplies in other records

These records are cited for scope. They are not premises.

- **`obs_dynamics_avail` (OB/SubstratumInterfaceAudit.lean:790) and `obs_dynamics_inv_avail` [K].** The update and its inverse are
  available at every level.
- **O-ACC** (`verification/programmes/oi-qm/reconstruction/o-acc-native-record-20261117/O-ACC.md`).
  The native source is "UNSOURCED / NOT PASSED".
- **O-ACC2** (`…/o-acc2-914-20261130/REPORT.md`). Outcome NO-SOURCED-RECORD, with A3 undecided. An
  independent result review is required.
- **LAW-LIFT** (`…/law-lift-914-20261130/REPORT.md`). The LIFT obstruction is law-dependent. No
  positive passes Q0, and every positive is fine-tuned. Preserved under §A.46 item 8.
- **R1-INF.** As in §4.3.

None of these records addresses V or I. Together they show that the native dynamics has so far
sourced no measurement record, no lift outside the invariants and no off-diagonal control.

***

## 5. Bearing of each candidate source (input to PLAN §3)

| Candidate | δ-condition it could bear on | Existing support | Known obstacle |
| --- | --- | --- | --- |
| Interface semantics (G) with a context-stable, label-invariant class | V and I, exactly | E3 [K-comp] | Rests on (G), which Main does not state (E6). Rule-independent, so it says nothing about the native rule. The theory it covers is inside the `NonnegBounded` or diagonal-preservation ceiling (rows 8–9; Main:82). |
| Locality and the causal cone (Main:370; GR §3.2, H-BD) | I, in a dynamical reading where spectators are lattice regions | Cone theorem [P-main]; H-BD posited | GR:128 dichotomy for linear rules (stated for H-BD only). Inertness relative to the spectator's own free evolution must be defined. The cones of operation and spectator may overlap through the hidden sector. |
| Finite observational capacity (Lemma 1) | the level set Λ; certification of V and I from finite tests | Lemma 1 [P-main] | T_dec: law-indistinguishable from QM under M_H and fails I. Theorem 8's factor N_Λ+1. Access to level N·n is unaddressed. |
| Native dynamics and conserved structure (bijectivity A2, linearity, the selected update) | V, through a reduced map that is completely positive by construction | Main:290 [P-main]; `obs_dynamics_avail` [K] | `obsTheory_rule_independent`: at configuration level the rule contributes nothing. The prior is a selection, not invariance-unique (Lemma 3; R1-INF provenance). |
| Coarse-graining or trace-out | V exactly under a product prior; I when the cones are disjoint | Main:290 [P-main] | A correlated preparation (Lemma 2) may break complete positivity ([L], unread). Hidden sites shared by operation and spectator correlate them. |

## 6. Conditional status of SD-1

Theorem S is [MR] (§A.46 item 8). The brief states that a separate targeted-verification plan is
being prepared with Theorem S as its leading first target. That plan is not on `main` and is
provenance only. Any conclusion that passes V_δ ∧ I_δ through Theorem S, such as soundness with
constant (12m+3)δ, remains conditional on Theorem S until that verification is recorded on `main`.

In the exact case δ = 0, Kraus soundness of an implementation-generated theory is a kernel theorem,
`krausSoundExt_of_implementationGenerated` [K], and does not use Theorem S.

## 7. Search record (§A.19)

- **Terms searched, with `git grep` at the pin, over `papers/`, `book/` and `verification/`:**
  "inert spectator", "context stab", `ContextStable`, "spectator independence", "approximate inert",
  "observational capacity", "finite capacity", "selected update", "native rule", "H-BD", "collar",
  `O-ACC`, `LAW-LIFT`, `R1-INF`, `O4`–`O7`, `T_s`, `NonnegBounded`, `ImplementationLocality`,
  `ObservationalIndependence`, `InertSpectatorCompositionality`.
- **No record on `main` defines an approximate (δ > 0) inert-spectator condition for the native rule.**
- **No record on `main` attempts to source V_δ or I_δ.**
- The only collar-type approximate decoupling bound is H-BD (GR §3.2), which is posited and whose
  linear-rule form is a dichotomy (GR:128).
- **The phrase "collar".** It does not occur in GR or Main at the pin. "The H-BD collar form" in the
  brief is read here as H-BD's boundary layer B between V and the deep sector D.

## 8. Findings for the plan

- **F1 (accountable home).** Unit 2 §8 routes O5 to #1169 and #1211. SD-1's preservation record
  and the authorization route it to #1216. Under §A.45 rule 6 one obligation has one accountable
  Issue. The plan names #1216, as authorized, and asks the reviewer and the owner to confirm the
  routing.
- **F2 (scope).** Unit 2's O5 concerns C_δ, all five conditions. R5 and SD-1 concern V_δ and I_δ.
  The plan is scoped to V_δ and I_δ. U_δ, C_δ and L_δ enter only through the ceiling test of the
  decision rule.
- **F3 (rows 8 and 9).** These are E5: they concern U and not V or I. "Reduces to the row 8/9
  negatives" is therefore given a precise meaning in the plan: V and I are obtained only for
  theories inside those ceilings.
- **F4 (two readings).** "Available family" has two readings on `main`.
  - The interface reading (R-int) is kernel-generated, rule-independent and gives V and I exactly
    under (G).
  - The dynamical reading (R-dyn) takes families as induced on the observer's registers by the
    native update with the hidden sector traced out. A spectator is then a lattice region. Only in
    R-dyn can δ > 0 arise from the physics, and only R-dyn uses the native rule.
- **F5 (tension E6).** Main and GR say I's supply is open, while E3 reads V and I for `obsTheory`
  under (G). The plan's first node traces this. No manuscript change is proposed.
- **F6 (the expected exact case bypasses Theorem S).** If V and I hold exactly, soundness is a
  kernel theorem and Theorem S is not needed. Theorem S matters only in R-dyn with δ > 0.
- **F7 (level access).** Theorem S's hypothesis needs level N·n. Finite capacity may bound
  accessible levels. This is named and not resolved.
- **F8 (SD-1 conditional).** As in §6.
