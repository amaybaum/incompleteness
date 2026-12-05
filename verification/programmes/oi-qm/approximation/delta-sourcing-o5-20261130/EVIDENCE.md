# OI-QM-APPROX-1, O5 restricted to V and I (δ-condition sourcing): evidence review, rev2.1

This is the evidence review for a bounded planning unit. It records what the corpus on `main`
already says about the physical source of the δ-conditions V_δ and I_δ. `PLAN.md` beside it
uses this record to fix its questions, classification, controls and decision rule before any
argument is made.

The unit is scoped to O5 restricted to V and I. Unit 2's O5 covers C_δ, that is, all five
conditions, and it remains open for L, C and U (§8 F2).

This review contains no new argument, derivation or computation. The one exception is the δ = 0
identification argument in §1.1, which the plan review supplied and which is recorded with that
attribution. Nothing here is adopted, promoted or proposed for the manuscripts.

**Revision.** rev2.1. rev1 applied the independent plan review of the first text (commit `6d753481`,
verdict REVISE, required changes R1–R12 and nits 1–10). rev2 applies the re-review of rev1 (commit
`802e7cca`, verdict REVISE, two required changes and five nits). `RESPONSE.md` is the rev2 delta
map. rev2.1 applies the cosmetic nit of the delta review that accepted rev2 which concerns this file:
`psdFactorization_discharged` is named beside `isKrausFamily_of_cp_of_factorization` in §3.1. No
other change is made.

**Accountable Issue and authorization**

- **Accountable Issue:** #1216 (OI-QM-APPROX-1), node O5. #1169 and #1211 are related (§8 F1).
- **Authorization:** #1216 comment 7275950959, owner `amaybaum`, 2026-11-30T10:41:47Z. It quotes the
  owner verbatim:

  > Approved: bounded planning for G3 (#873) and δ-condition sourcing (#1216 O5). Execution
  > requires separate approval. … For δ-condition sourcing, distinguish physically derived
  > conditions from additional assumptions. Keep conclusions relying on SD-1 conditional until
  > Theorem S is verified. Both plans require independent acceptance before execution.

  The same record states the scope: "Planning only: an evidence review and plan, its independent
  plan review and revisions, on its own research branch. No argument, computation, manuscript
  change or premise adoption; execution needs a separate owner approval. Writer: Claude."

**Owner-accepted guidance (R5, in substance)**

> Approximate reconstruction: the physical source of the δ-conditions. It would decide whether OI
> supplies V_δ and I_δ (O5). … Cheapest step: a paper definition of what approximate inert
> spectators would mean for the native rule. Success: a stated, testable sourcing criterion.
> Failure: O5 reduces to the row 8/9 negatives. Risk: progress on the consistency axis only
> (§A.23).

The owner also asked whether any of the following provide the conditions: locality, finite
observational capacity, the native dynamics, or coarse-graining.

**Pinned source**

`main` is `73341899b6b1d65c7ca9b60b763b18e5c9c93102`, the merge of #1659. Every `path:line` below
is at this commit and was re-verified for rev1 and rev2. Abbreviations:

| Abbreviation | File | SHA-256 prefix |
| --- | --- | --- |
| Main | `papers/Main.md` | `4271f6424526f4ff` |
| GR | `papers/GR.md` | `141818e5ebf9aa6b` |
| SM | `papers/SM.md` | `24054deddb2b46f3` |
| Substratum | `papers/Substratum.md` | |
| OB/ | `verification/lean-mathlib/OIBridge/` | |
| APX/ | `verification/programmes/oi-qm/approximation/` | |

**Method.** Read-only: `git show` and `git grep` at the pin, and GitHub REST reads of #1216, #914
and #1659. No Lean was built and nothing was run. Kernel declarations were confirmed by name and
by reading their statements. Where several kernel statements are composed below, the composition
is a reading of those statements; no single kernel theorem states it (label [K-comp]). A non-author
model review of the plan also checked the E3 chain step by step; that is evidence of review, not
verification (§A.46 item 8).

**Labels**

- [K]: a kernel declaration on `main`, confirmed by reading its statement.
- [K-comp]: a composition of [K] statements, read here, not stated as one theorem.
- [P-main]: a statement of Main, GR, SM or Substratum.
- [P-rec]: a preserved approximation record (units 2 and 3, UN-1). These are reviewed paper
  derivations, partially verified (§A.46 item 8).
- [MR]: model-reviewed only. SD-1's Lemma C and Theorem S carry this label. Independent
  verification beyond model review is outstanding
  (`APX/soundness-dimension-20261130/PRESERVATION.md`, "Verification status and remediation").
- [L]: standard literature, recalled. No step relies on it.

***

## 1. The objects

### 1.1 V_δ and I_δ (unit 2, `APX/unit2/PLAN.md` §3)

The norm on families is ‖F‖ = sup_{X ≠ 0} Σ_a ‖F_a(X)‖₁ / ‖X‖₁ over all complex matrices, the
family induced trace norm. For a single map it is ‖·‖_{1→1}. Levels are ancilla levels n ≥ 1 with
carrier A × Fin n and N = d·n. Λ is a set of levels.

- **V_δ (validity).** Two clauses:
  - For every available family at a level in Λ, every branch a and every positive semidefinite X
    with tr X = 1: dist₁(F_a(X), PSD) ≤ δ.
  - For every X: |Σ_a tr F_a(X) − tr X| ≤ δ‖X‖₁.
- **I_δ (inert spectators).** For every family F available at level n, every finite spectator R and
  every relabelling e : R × (A × Fin n) ≃ A × Fin m′ with n, m′ in Λ, there is a G available at
  level m′ with ‖G − withSpectator_e(F)‖ ≤ δ.

**Identification at δ = 0.** The plan review supplied this argument, and it is recorded here with
that attribution. Unit 2 PLAN states the identification only for the conjunction of all five
conditions. Per condition, with Λ = all levels, it runs as follows:

- **I_0 is `InertSpectatorCompositionality`** (OB/SpectatorBridge.lean:223).
  - A family norm of zero forces G = withSpectator_e(F).
  - `isSpectatorExtension_iff` (OB/SpectatorBridge.lean:188) fixes the form of any spectator
    extension to be withSpectator_e(F).
- **V_0 is `CompositeOperationalValidity`** (OB/OperationalValidity.lean:88).
  - dist₁(F_a(X), PSD) = 0 for density matrices X gives positive semidefinite outputs on every
    positive semidefinite input, by scaling.
  - The trace clause at δ = 0 is the aggregate trace condition.
  - Level 0 is vacuous.

This identification is the plan review's paper argument. It is not a kernel statement.

Unit 2 Q0 (`APX/unit2/REPORT-r3.md` §1.2) records that neither δ-form refers to the quantum
instrument set. Both are stated inside the complex matrix kinematics, which is taken as given
(W3). The kinematic maps they use (`withSpectator`, the PSD cone, the trace) stay exact, as unit 3
also keeps them (`APX/unit3/PLAN.md` §1).

### 1.2 The consumer: SD-1 Theorem S [MR]

Theorem S is stated in `APX/soundness-dimension-20261130/REPORT.md` §2:

- **Hypotheses.** m ≥ 1, n ≥ 1, N = d·n and 0 < δ ≤ 1/(6m+2). T is a theory on the inherited
  kinematics, either a `FiniteOperationalTheory` or in any class(η). T satisfies V_δ and I_δ for
  families with at most m outcomes on the levels {n, N·n}.
- **Conclusion.** Every available family F at level n with at most m outcomes has a quantum
  instrument F̃ with ‖F − F̃‖ ≤ (12m+3)δ.
- **Uses.**
  - V_δ at levels n and N·n.
  - I_δ from level n into level N·n, with a spectator of size N, a copy of the level-n carrier.
  - No structure rule.
- **Conditionality.** The report states that Theorem S is conditional on the norm lemma N1 [P-rec]
  and on Sion's minimax theorem [L]. Its preservation record classes it model-reviewed only.
- **Its own §8 ("does not establish")** includes:
  - "That OI, or any finite mechanism, supplies V_δ, I_δ or any δ-form (O5)";
  - "A physical error model, or any selection or realization claim: the δ-forms put one δ on
    every family at every size and are not a local-gate error model".

Theorem S bears on soundness only. Theorem 4's coverage half (unit 2 Theorem 3) needs U_δ, C_δ,
and I_δ of the two-outcome readout, and it keeps the factor log₂(mN²) (SD-1-C, open).

### 1.3 Theories with known answers [P-rec], [K]

| Theory | Source | V | I | Other |
| --- | --- | --- | --- | --- |
| exact finite QM | definition | holds | holds | all five hold |
| T_dec (decomposable maps) | unit 2 Theorem 5 [P-rec] | holds | fails for every δ < 1/2, at every level with N ≥ 2 | U, C, L hold; M_H(T_dec, Q) = 0 at every level |
| T_s (rescaled QM, s > 0) | unit 3 `PRESERVATION.md` §7, item D1 [P-rec], partially verified | V_s holds, V_0 fails | holds | dist_Q = s; in class(η) with η_r ≤ s(1+s) |
| T_alg | unit 2 Proposition 1 [P-rec] | holds | holds | U_δ holds for every δ > 0; U_0 fails |
| T^(L) | unit 2 Proposition 9 [P-rec] | holds | holds | U_δ fails at level L for every δ < 1 |
| `diagTheory` | `diag_validity`, `diag_inert` (OB/DiagonalTheory.lean:307, :319) [K]; `diag_not_control` (:390) [K] | holds | holds | fails (iv). Its families preserve the diagonal |
| `countermodel` | `countermodel_validity` (OB/OperationalValidity.lean:167) [K]; `countermodel_not_inert` (OB/SpectatorBridge.lean:257) [K]; `countermodel_not_implementationGenerated` (OB/ImplementationLocality.lean:1023) [K] | holds | fails | not generated by any implementation class |

class(η) is unit 3's class of theories that satisfy the six structure rules of Main:574 (a)–(f) to
accuracy η (`APX/unit3/PLAN.md` §2). SD-1's check K3 records why Theorem S does not apply to
T_dec: "step 2 of Theorem S needs the available G of I_δ at level N·n and does not run for T_dec".

### 1.4 Open nodes

Unit 2 §8 states the open nodes:

- O4: "A converse under M_C uniform in the level". Open.
- O5: "Whether any OI-derived theory satisfies C_δ for small δ". Marked "outside this unit (#1169,
  #1211)".
- O6: "Derivation of the complex matrix kinematics (Main:572)". Open and outside unit 2. The
  passage is Main:574 at the pin.
- O7: "Histories with preparations other than the inputs". Open.

SD-1 `PRESERVATION.md` lists "OI supply of the δ-conditions (O5); a physical error model" as
"Open", with accountable Issue #1216 and the note "Separately authorized work (§A.29)".

***

## 2. What Main and GR say about supply of the conditions [P-main]

- **Main:574.** This is the operational-extension boundary. Within complex matrix kinematics taken
  as given, exact finite operational QM on a finite carrier is equivalent to (i)–(v). Each
  condition is independent of the others and of the C1–C4 process: `five_way_minimality`
  (OB/RankGapTheory.lean:702) and `oi_alone_not_qm` (OB/GeneralCarrier.lean:160) [K]. The passage
  goes on: "so that what the OI architecture must supply is named condition by condition".
- **Main:82, :360, :594 and :788.** The conditions are "none supplied by bare finite OI". Main:82
  adds: "Under the substratum's stated interventions (its finite bijective read-write dynamics and
  the phase intervention), (iv), full reversible control, is not supplied (kernel:
  `substratumGen_not_control` …, on the two-state carrier); whether an extended OI mechanism
  supplies it, and which of the other conditions the substratum supplies, are open".
- **Main:600.** It presents OI⁺'s added principles, including implementation locality in the
  primitive-source refinement, as "a characterization of a quantum-complete extension of OI, not a
  claim that bare OI entails the added principles".
- **GR:217.** "Conditions (i) and (ii) are well-formedness requirements of any operational theory;
  (iii)–(v) are the substantive selection principles".
- **GR:225.** "whether the substratum supplies (iii) and (v), are open".
- **GR:229.** Observational independence, the physical reading of (iii), is: "an available
  operation remains the same operation when an untouched system is adjoined"
  (`observationalIndependence_iff_inert` [K]).

So Main and GR record the supply of I, and of (ii) and (v), as open. They treat V as a
well-formedness requirement whose supply is not discussed separately.

***

## 3. What the kernel says about V and I for the kernel's observer objects

### 3.1 The implementation-generation route

Each statement below was read at the pin. A non-author model review also checked each step; that is
evidence of review, not verification (§A.46 item 8).

- **`ImplementationLocality T`** (OB/ImplementationLocality.lean:370) [K] asks for a class 𝓘 with
  three properties:
  - (G) `ImplementationGenerated T 𝓘`. At every positive level, a family is available exactly when
    𝓘 instrument-realizes it. Instrument realization means a protocol of admissible isometric
    steps, native readouts, coarse-graining, feed-forward and the discard of a uniformly attached
    ancilla.
  - (C) `ContextStable 𝓘`, that is, 𝓘 S K → 𝓘 (R × S) (1_R ⊗ K).
  - (L) `LabelInvariant 𝓘`.
- **(G) holds for the kernel's observer objects by definition.**
  - `permTheory A` is an `abbrev` for `genTheory permClass permClass_arch A`
    (OB/SubstratumInterfaceAudit.lean:606).
  - `genTheory_generated` (OB/ImplementationLocality.lean:926) is `Iff.rfl`.
  - `obsTheory_eq_permTheory` (OB/SubstratumInterfaceAudit.lean:775) is `rfl`.
- **The chain to V and I:**
  - `permTheory_sourcedOI` (:660) [K] gives `SourcedOI (permTheory A)`. Its first conjunct is
    `ReversibleImplementationLocality`.
  - `implementationLocality_of_reversible` (OB/MicroscopicReversibility.lean:227) [K] turns that
    into `ImplementationLocality`.
  - `validity_of_implementationLocality` (OB/ImplementationLocality.lean:971) [K] gives
    `CompositeOperationalValidity` and needs `[Nonempty A]`. It goes through
    `krausSoundExt_of_implementationGenerated` (:963). That theorem takes the full biconditional (G)
    as its hypothesis, but its proof uses only `.mp`. A statement from (G→) alone is therefore a
    proof-level reading, or is assembled directly from `cp_of_instAvail` (:541), `instAvail_trace`
    (:317) and `isKrausFamily_of_cp_of_factorization` (OB/DimensionalCountermodel.lean:473), whose
    `PSDFactorization` hypothesis `psdFactorization_discharged` (OB/BoundaryAudit.lean:100)
    discharges, as the kernel proof does. `genTheory` needs an `Architecture` (:506).
  - `observationalIndependence_of_implementationLocality` (:957) [K] gives observational
    independence through `parallel_of_implementationLocal` (:943). That proof uses (G) in both
    directions: `.mp` at level n and `.mpr` at level m, together with (C) and (L).
  - `observationalIndependence_iff_inert` (OB/CarrierGeneralOIPlus.lean:75) [K] turns observational
    independence into `InertSpectatorCompositionality`. Its definition at :73 is the one the chain
    produces. `CompletedOI.lean:129` is a separate qubit definition with the same body. Only `.mp`
    is used.
- **The classes involved.**
  - `permClass_contextStable` and `permClass_labelInvariant` (OB/SubstratumInterfaceAudit.lean:358,
    :362) [K]. `permClass` is the class of scaled partial permutation matrices.
  - `substratumClass_contextStable` and `substratumClass_labelInvariant`
    (OB/StructuralClosure.lean:243, :257) [K]. `substratumClass` is the monomial class, which
    includes the stated phase intervention.

**[K-comp] E3.** The composition gives `CompositeOperationalValidity` and
`InertSpectatorCompositionality`, exactly (δ = 0, every level, every nonempty carrier), for:

- the kernel's `obsTheory 𝒮` = `permTheory 𝒮.Conf`;
- `genTheory 𝓘 arch` whenever 𝓘 is context-stable and label-invariant
  (`genTheory_implementationLocality`, :929 [K]). This includes the theory generated by
  `substratumClass`, which is the theory of Main:82's interventions.

For these kernel objects E3 is unconditional, because (G) holds for them by definition. No single
kernel theorem states the composition. The only single-theorem statements of V and I for a named
theory are `diag_validity` and `diag_inert`.

**E3 also covers (ii) and (v).** For a label-invariant class:

- `genTheory_embeddedObservation` (OB/ImplementationLocality.lean:904) [K] gives
  `EmbeddedObservation`.
- From that, `systemToLevelOne_of_embeddedObservation` (OB/EmbeddedObservation.lean:223) [K] gives
  (ii).
- And `closure_of_embeddedObservation` (:211) [K] gives (v).

The kernel composition therefore gives (i), (ii), (iii) and (v) for `permTheory` and for the
theory generated by `substratumClass`. It gives every condition except (iv).

**The real premise: H-obs.** E3 is a statement about the kernel objects. Two further steps are
needed before it says anything about OI's physical observer.

- **H-obs** identifies the physical observer theory with the theory generated by the class of the
  stated access, and asserts that `InstAvail`'s protocol constructors are physically performable.
  The constructors are readout, feed-forward, coarse-graining and the discard of a uniformly
  attached ancilla. H-obs is not a kernel statement.
- **The forward direction (G→) with an unfixed class.** The plan review (a model review) offers a
  paper reading: "∃𝓘, every available family is realized by 𝓘" is equivalent to `KrausSoundExt`.
  The forward half is the `.mp` part of the proof of `krausSoundExt_of_implementationGenerated`,
  or `cp_of_instAvail`, `instAvail_trace` and `isKrausFamily_of_cp_of_factorization` directly, with
  `psdFactorization_discharged` discharging its `PSDFactorization` hypothesis. The backward half
  runs through `fullClass`
  and `instAvail_fullClass_of_krausFamily` (:988). If this reading holds, (G→) with an unfixed
  class is a restatement of V. PLAN N0 confirms or refutes the reading.

**Rule independence.** E3 does not use the native rule.

- `obsTheory_rule_independent` [K]: "configuration-level sourcing consumes nothing of A3–A6".
- FrozenSourcing:291 (the docstring of `sourcing_rule_independent`): "Changing the microscopic
  dynamics while holding the configuration space fixed cannot move either ceiling under the
  present interface."

In this reading a spectator is an abstract tensor factor, adjoined as 1_R ⊗ K.

### 3.2 The ceilings in rows 8 and 9 of #914

#914 §2 (body last updated 2026-11-30T07:45:32Z, read 2026-11-30) has:

| Row | Obligation | Dir | Status | Witness |
| --- | --- | --- | --- | --- |
| 8 | "Phase source from the stated access" | →Q | I | `permTheory_phase_ceiling` (FrozenSourcing) |
| 9 | "Dense/nonclassical control from the stated architecture" | →Q | I | `permTheory_dense_ceiling` (FrozenSourcing), `obsTheory_rule_independent` (SubstratumInterfaceAudit) |

- **The mechanism of both rows** is the invariant `NonnegBounded` (OB/FrozenSourcing.lean:65) [K]:
  every available composite one-outcome operation preserves nonnegative entries.
- `permTheory` and `obsTheory` have this invariant: `permTheory_nonnegBounded` and
  `obsTheory_nonnegBounded` (OB/FrozenSourcing.lean:79, :84) [K].
- **The theory generated by `substratumClass`**, the interventions of Main:82 including the phase
  intervention, is not inside `NonnegBounded`. It is inside a sibling invariant, diagonal
  preservation, which `substratumGen_not_control` (OB/StructuralClosure.lean:330) [K] uses.
- **#914's leverage note** says rows 8 and 9 fail through `NonnegBounded`.

**E5 (what rows 8 and 9 are about).** The brief describes rows 8 and 9 as "the negative results on
sourcing instruments and inert spectators". On #914 they are the phase-source and dense-control
negatives. They bear on condition (iv), U, and not on V or I. By E3, the theory they concern
satisfies V and I exactly. The native measurement instrument is row 20, which is "O (research)".
The plan uses rows 8 and 9 as #914 states them. A non-author model review agreed with this reading;
that is evidence of review, not verification (§A.46 item 8).

### 3.3 A tension to trace (E6)

- **What Main and GR say.** Main:82, Main:788 and GR:225 record which of (i), (ii), (iii) and (v)
  the substratum supplies as open.
- **What the kernel says.** E3 gives all four for the kernel's observer objects. The kernel audit's
  docstring states that `obsTheory` is what an observer obtains "by sourcing theorems and by
  nothing else" (OB/SubstratumInterfaceAudit.lean:5–9; see also :35).
- **A different framing in Main.** Main:600 presents implementation locality as an added principle
  of an extension of OI, "not a claim that bare OI entails the added principles".
- **One candidate reconciliation.** Main does not state H-obs as a premise of the framework. The
  physical supply of the four conditions would then rest on H-obs, and the "open" in Main and GR
  would be correct. The kernel docstring would then describe the kernel objects only.

No reconciliation is argued here. The plan traces this at N1 (§A.19). If the trace finds a
cross-document inconsistency, it is a §A.25 finding for #1216. Any manuscript consequence would be
a separate, propagated change, and none is proposed.

***

## 4. Evidence on the native dynamics and the observer interface

### 4.1 The native rule

- **Main:298, q = 2:** u′_x = Σ_{z∼x} u_z + v_x, v′_x = u_x.
- **SM:224:** the lemma on the form of the center-free isotropic linear rule, which displays
  x_i(t+1) = α Σ_{j∼i} x_j(t) − x_i(t−1).
- **Main:738, ledger item (xiii):** the second-order form is "a posit of the selected lattice model,
  not derived and not an axiom of OI".
- **Main:738, item (iv):** "the measure selection for constructed realizations".
- **Main:738, item (vii):** linearity.
- **Main:738, item (viii):** site factorization.

### 4.2 Locality, the causal cone and the collar results already on `main`

- **Main:370 and :424 (the coupling-graph causal cone) [P-main].** After k updates, each component
  depends only on initial components within graph distance k.
- **Collar results merged through #1659** (merge `73341899`, 2026-11-30T10:15:48Z) [P-main]:
  - **Substratum:56.** The finite visible sector and the finite set of hidden sites within n update
    steps of it "determine the law over the first $n$ update steps exactly".
  - **Substratum:62.** A deep sector "coupled only beyond the hidden sites within $n-1$ update
    steps" preserves the law exactly.
  - **GR:132 and GR:138, the corollary that deep-sector cardinality is gauge.** Two systems "with
    the same update on $V \cup B_{n-1}$" share T_ij(t) exactly. This uses (D1)–(D5) of GR
    Appendix B.
  - **Substratum:257, Theorem 24(iii), decoupled ancillary enlargement.** An independently
    prepared, decoupled factor with product dynamics U ⊗ W leaves the coherent channel family
    unchanged.
- **GR:122, H-BD [P-main].** H-BD is posited. It says the V × B component of φ(v, b, d) differs from
  a fixed φ^{VB}(v, b) for at most a fraction Δt/τ_BD of d.
- **GR:128, a dichotomy for linear rules [P-main].** For a linear update the fraction in H-BD is
  "0 if L = 0, and at least 1 − 1/|im L| ≥ 1/2 otherwise". The native update "has L ≠ 0 at every
  cut where a boundary site has a deep neighbour". This is stated for H-BD only, not for spectator
  inertness.
- **Main:766 (§4.6) [P-main].** Correlations between V-localized and B-localized observables
  require propagation from V to B.

The collar form named in the brief is the exact form of #1659: a sector coupled only beyond the
hidden sites within n−1 steps. Its exactness clause (Substratum:62; GR:138) is already on `main`.

### 4.3 Trace-out and coarse-graining

- **Main:286 [P-main].** The reduced map is Φ(ρ_V) = Tr_H[U_φ(ρ_V ⊗ ρ_H)U_φ^†], with U_φ a
  permutation and a general hidden state ρ_H. The Born-form theorem (Main:290) uses the uniform
  prior.
- **Main:54 [P-main].** "a joint preparation may already correlate the two sectors. The reduced law
  uses that preparation, or its corresponding conditional hidden law".
- **Main:60 [P-main].** The realization datum: Lemma 3's canonical measure "is the uniform
  probability, with the uniform conditional law on $\mathcal{C}_H$ in each visible fibre". A
  realization carries its own fixed hidden prior μ_H. The selection is ledger item (iv). Lemma 3
  (Main:56) calls it "a selection principle, not uniqueness from invariance alone".
- **R1-INF** (`verification/audits/foundations/r1-inf-20261119/RESULT.md`), a writer's record
  awaiting delta review. Provenance only. In d ≥ 2 the selected law's uniqueness rests on
  translation invariance (G3).
- **[L], recalled and not read.** The literature on reduced dynamics with initially correlated
  environments: Pechukas 1994; Jordan, Shaji and Sudarshan 2004; Buscemi 2014. The plan drops the
  correlated-prior regime from this unit (PLAN §2.3).

### 4.4 Finite observational capacity

- **Main:48 (Lemma 1) [P-main].** "The finite-capacity clause of the observer definition makes the
  visible configuration space C_V finite." Main:62: "only finite visible resolution is a theorem".
- **Unit 2 §1 [P-rec].** "Finite dimension is finite accessible resolution, not A1."
- **What observing laws can certify [P-rec]:**
  - Unit 2 Theorem 5. M_H-closeness certifies no inert spectators, even M_H = 0 at every level
    (witness: T_dec).
  - Proposition 11. M_C certifies nothing at m = 1 or at K = 1.
  - Theorem 8. For m, K ≥ 2 and a level set containing every referenced level, M_C < ε gives
    I_{(N_Λ+1)κ} with κ = 184ε. This carries a dimension factor and presupposes a fixed
    correspondence with quantum instruments.
- **Level access.** Theorem S uses I_δ into level N·n with a spectator of size N. Two questions are
  not addressed anywhere read:
  - whether a finite-capacity observer has level N·n;
  - whether a spectator of size N can be realized at all, given that register sizes come in powers
    q^k.

### 4.5 What the native dynamics supplies, in other records

These are cited for scope and are not premises.

- **`obs_dynamics_avail` (OB/SubstratumInterfaceAudit.lean:790) and `obs_dynamics_inv_avail` [K].**
  The update and its inverse are available at every level.
- **O-ACC** (`verification/programmes/oi-qm/reconstruction/o-acc-native-record-20261117/O-ACC.md`).
  Native source: "UNSOURCED / NOT PASSED".
- **O-ACC2** (`…/o-acc2-914-20261130/REPORT.md`). NO-SOURCED-RECORD, with A3 undecided. It still
  needs an independent result review.
- **LAW-LIFT** (`…/law-lift-914-20261130/REPORT.md`). The LIFT obstruction depends on the law. No
  positive passes Q0, and every positive is fine-tuned. Preserved under §A.46 item 8.

None of these records concerns V or I.

***

## 5. Bearing of each candidate source (input to PLAN §4)

| Candidate | δ-condition it could bear on | Existing support | Known obstacle |
| --- | --- | --- | --- |
| H-obs: identifying the physical observer theory with the generated theory | V and I exactly, plus (ii) and (v) | E3 [K-comp], unconditional for the kernel objects | Main does not state H-obs as a premise; Main:600 frames implementation locality as an extension (E6). The route is rule-independent. Its theories lie inside `NonnegBounded` (`permTheory`) or inside diagonal preservation (the `substratumClass` theory). (G→) with an unfixed class may restate V (N0) |
| Locality, the causal cone and the collar | I, read dynamically | Main:370 cone; Substratum:56, :62; GR:132/:138; Substratum:257 Theorem 24(iii) [P-main]; H-BD posited | GR:128 dichotomy for linear rules, stated for H-BD only. Inertness relative to the spectator's own evolution must be defined. Cones may overlap through H |
| Finite observational capacity (Lemma 1) | the level set Λ; certification from finite tests | Lemma 1 [P-main] | T_dec; Theorem 8's factor N_Λ+1; access to level N·n and spectator size q^k |
| Native dynamics and its conserved structure | V, through a reduced map that is completely positive by construction | Main:286 [P-main]; `obs_dynamics_avail` [K] | Rule-independent in the kernel reading. The prior is selected (ledger (iv)) |
| Coarse-graining or trace-out | V exactly for a product prior; I when cones are disjoint | Main:286; Substratum:257 [P-main] | A correlated prior (Main:54) is not defined off the diagonal. Shared hidden sites correlate operation and spectator |

## 6. Conditional status of SD-1, and level requirements

- **Theorem S is [MR]** (§A.46 item 8). Per the authorization, a separate targeted-verification
  plan is being prepared, with Theorem S as its first target. That plan is not on `main` and is
  provenance only. Any conclusion that passes V_δ ∧ I_δ through Theorem S stays conditional on
  Theorem S until its verification is recorded on `main`.
- **Exact case in the kernel reading.** When H-obs holds, Kraus soundness follows from
  `krausSoundExt_of_implementationGenerated` [K]. This covers the kernel reading only.
- **Exact case in the dynamical reading, without (G).** The kernel route at δ = 0 is
  `krausSoundExt_of_validity_inert` (OB/OperationalValidity.lean:124) [K]. It needs V and I at
  every level.
- **Restricted level set.** If V and I hold only on a restricted level set (F7), soundness at δ = 0
  would come from Theorem S in the limit δ → 0. It is then conditional on Theorem S.

## 7. Search record (§A.19)

- **Searched** with `git grep` at the pin, over `papers/`, `book/` and `verification/`:
  - "inert spectator", "context stab", `ContextStable`, "spectator independence", "approximate inert";
  - "observational capacity", "finite capacity", "selected update", "native rule";
  - "H-BD", "collar";
  - `O-ACC`, `LAW-LIFT`, `R1-INF`, `O4`–`O7`, `T_s`;
  - `NonnegBounded`, `ImplementationLocality`, `ObservationalIndependence`,
    `InertSpectatorCompositionality`.
- **Added in rev1:** "decoupled", "Theorem 24", "within $n$ update steps", `EmbeddedObservation`,
  `diag_inert`.
- **No record on `main`** defines an approximate (δ > 0) inert-spectator condition for the native
  rule, or attempts to source V_δ or I_δ.
- **The collar results on `main`** are those of §4.2. They are exact (δ = 0) statements about laws
  and channel families. H-BD is the only approximate one, and its linear form is a dichotomy.

## 8. Findings for the plan

- **F1 (accountable home).** Resolved. The home is #1216, as the authorization record names "#1216
  O5"; #1169 and #1211 are related. Unit 2's §8 routing of O5 to #1169 and #1211 is noted here, in
  this mutable record. Unit 2's report is not edited.
- **F2 (scope).** The unit is O5 restricted to V and I.
  - Unit 2's O5 (C_δ, all five) remains open for L, C and U. U_δ, C_δ and L_δ enter only through the
    ceiling test.
  - E3 also gives (ii) and (v) for the kernel objects. That is recorded, under E6, and not sourced
    here.
- **F3 (rows 8 and 9).** E5. "Reduces to the row 8/9 negatives" is given a precise meaning in the
  plan.
- **F4 (two readings).**
  - The kernel reading (R-int) is unconditional for the kernel objects. It bears on OI only through
    H-obs, and it is rule-independent.
  - The dynamical reading (R-dyn) uses the native rule. Only in R-dyn can δ > 0 arise from the
    physics.
- **F5 (E6).** Main, GR and the kernel docstring framing are traced at N1. No manuscript change.
- **F6 (Theorem S and the exact case).** Per §6. Kernel soundness covers R-int under H-obs. R-dyn at
  δ = 0 needs V and I at every level. On a restricted level set the exact case runs through
  Theorem S and is conditional on it.
- **F7 (level access).** Theorem S's hypothesis needs level N·n and a spectator of size N; register
  sizes are q^k. Named, not resolved.
- **F8 (SD-1 conditional).** As in §6.
- **F9 (the collar is on `main`).** The exactness of disjoint-cone decoupling is largely credited to
  Substratum:56, :62, GR:132/:138 and Theorem 24(iii). A gem must go beyond them.
