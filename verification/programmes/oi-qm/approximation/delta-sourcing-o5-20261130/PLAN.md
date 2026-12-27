# OI-QM-APPROX-1, O5 restricted to V and I: sourcing the δ-conditions V_δ and I_δ (plan, rev2.1)

This plan is fixed before any argument. Every question below is **open** at this commit.
`EVIDENCE.md` beside it is its evidence review; the labels ([K], [K-comp], [P-main], [P-rec],
[MR], [L]) are defined there.

**Revision.** This is rev2.1. rev1 applied the independent plan review of the first text (commit
`6d753481`, verdict REVISE): required changes R1–R12 and nits 1–10. rev2 applies the re-review of
rev1 (commit `802e7cca`, verdict REVISE): two required changes and nits 1–5. `RESPONSE.md` is the
rev2 delta map. rev2.1 applies the two cosmetic nits of the delta review that accepted rev2: the
composition order of K_a (§2.3) and the name `psdFactorization_discharged` (N0). Nothing else is
changed.

## 0. Standing

- **Accountable Issue:** #1216, node O5, restricted to V and I. #1169 and #1211 are related
  (EVIDENCE F1). Unit 2's O5 covers C_δ for all five conditions. For L, C and U it remains open and
  outside this unit.
- **Authorization (planning only):** #1216 comment 7275950959, owner `amaybaum`,
  2026-11-30T10:41:47Z. It quotes:

  > Approved: bounded planning for G3 (#873) and δ-condition sourcing (#1216 O5). Execution
  > requires separate approval. … For δ-condition sourcing, distinguish physically derived
  > conditions from additional assumptions. Keep conclusions relying on SD-1 conditional until
  > Theorem S is verified. Both plans require independent acceptance before execution.

  The record names the writer: "Writer: Claude". Execution needs two further things: an independent
  non-author acceptance of this plan, and a separate recorded owner approval.
- **Goal link (§A.47):** #1216 (Foundational), node O5 restricted to V and I. For V_δ and I_δ only,
  the unit decides two things:
  1. Which of the following holds:
     - OI's stated observer interface and native rule supply them with no new premise;
     - they supply them under a named hypothesis whose status is stated on `main`;
     - they need an additional premise;
     - the native rule violates them.
  2. Whether any sourcing obtained bears on approximate reconstruction, or is confined to theories
     that the ceilings of rows 8–9 and Main:82 exclude from it.

  The unit does not decide:
  - U_δ, C_δ, L_δ;
  - the kernel's supply of (ii) and (v), which is only recorded (EVIDENCE E3, E6);
  - the kinematics (O6);
  - the validity of Theorem S.
- **Pinned source:** `main` = `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. The execution re-pins to its
  own drafting snapshot and records any difference in the passages cited.
- **Proposed record directory (§A.36):**
  `verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/`.
- **Writer and reviewer:** the writer is Claude, per the authorization record. The reviewer is an
  independent non-author, designated when execution is approved.

## 1. Scope and boundaries

- **Paper-only.** The unit consists of definitions, reading and paper arguments. It runs no
  computation, enumeration or simulation and builds no Lean. It changes no manuscript, census or
  registry. The writer makes no GitHub write.
- **No new physical postulate is adopted.**
  - A hypothesis named in this unit is a hypothesis under study, not a premise of the framework
    (§A.29).
  - Main's posit ledger (Main:738) is not changed.
- **Inherited records.** Theorem S [MR] and the records of units 2 and 3 [P-rec] are used under the
  conditional standing of §5 and EVIDENCE §6.
- **Size.**
  - The unit consists of nodes N0–N7 of §6, each run once, plus one revision after the result review.
  - A node that would need computation stops, is recorded OPEN, and names the computation it needed.

## 2. The δ-conditions in OI's native terms

### 2.1 Unit 2's conditions

V_δ and I_δ are exactly as unit 2 states them (`APX/unit2/PLAN.md` §3; EVIDENCE §1.1). They use the
family induced trace norm, hold uniformly over families, and are stated on a level set Λ. At δ = 0,
with Λ = all levels, they are the kernel predicates (EVIDENCE §1.1, the identification argument).
They are not redefined. Each native reading below applies them to a theory that the reading
specifies.

### 2.2 Reading R-int: the kernel's observer objects

R-int has two theories, treated separately:

| Theory | Definition | Ceiling it lies in |
| --- | --- | --- |
| **T_perm** | `obsTheory 𝒮` = `permTheory` = `genTheory permClass`: the read-write access, without the phase intervention | `NonnegBounded`, rows 8–9 |
| **T_sub** | `genTheory substratumClass`: Main:82's interventions, including the phase intervention | diagonal preservation (`substratumGen_not_control`) |

- **V and I for these objects.** E3 gives V and I exactly for T_perm and T_sub, and it is
  unconditional, because (G) holds for both by definition (EVIDENCE §3.1).
- **What R-int asks.** The question is not whether these kernel objects satisfy V and I. It is
  whether OI's physical observer is one of them.
- **H-obs.** H-obs is the hypothesis that the physical observer theory equals the theory generated
  by the class of the stated access, and that `InstAvail`'s protocol constructors are physically
  performable. Those constructors are readout, feed-forward, coarse-graining and the discard of a
  uniformly attached ancilla. Node N1 classifies H-obs.
- **H-obs split by direction (§A.34).** N1 classifies the two directions separately:
  - **(G→):** "every available family is realized by the class". V uses only this direction.
  - **(G←):** "every realized family is available". I uses this direction as well (EVIDENCE §3.1).
- **Fixing the class.** The class is fixed from the stated access before V is examined:
  - `permClass` for the read-write access, which is canonical by `permClass_le_of_exchanges`
    (OB/SubstratumInterfaceAudit.lean:464);
  - `substratumClass` with the phase intervention.

  (G→) with the class left unfixed is treated as a candidate restatement of V (C-1; N0 checks it).

### 2.3 Reading R-dyn: the native rule with trace-out

This is the paper definition R5 names as the cheapest step. It is fixed now, and N2 checks that it
is well posed before it is used.

**Data**

- **Lattice:** a finite periodic representative of the lattice. Main:62; Main:738 item (viii), site
  factorization; item (vii), linearity, where the linear rule is used.
- **Update:** the native update φ, either Main:298 at q = 2 or the selected second-order update
  (SM:224; Main:738 item (xiii)).
- **Regions:**
  - an observer region O carrying the visible carrier A = C_V (Lemma 1);
  - register sites G_reg, disjoint from O, which the observer can read and write;
  - a hidden region H, the rest of the lattice.
- **Product prior μ:** the uniform product law on the hidden configurations, which is Main:60's
  realization datum.
  - **Status:** DUNH. Its provenance is ledger item (iv), "the measure selection for constructed
    realizations" (Main:738; Main:56, :60). It is preregistered as this, not as part of the fixed
    interface.
  - **Correlated priors (Main:54)** are dropped from this unit. On a non-diagonal input, "X ⊗ μ"
    has no definition for such a prior without a further choice of assignment. That regime is
    recorded as OPEN and lies outside this unit.

**Admissible protocol (P, t)**

A finite sequence of t elementary steps. Each step is one of the following:

- (a) one tick of φ, or of φ⁻¹;
- (b) a stated intervention (Main:82) on O ∪ G_reg: a member of a read-write family, or the phase
  intervention;
- (c) a readout of register sites in the configuration basis, whose outcome is recorded;
- (d) the choice of the next step as a function of earlier outcomes (feed-forward).

Steps (c) and (d) are not among Main:82's stated interventions. N1 traces whether Main's
Definition and C1–C4 (records and readback) supply them. The hypothesis that an embedded observer
can perform them on G_reg is **H-acc**, and N1 classifies it. Families whose protocol uses only (a),
(b) and one final readout of O do not need H-acc.

**Levels**

- Level n is realized on O ∪ G_n, where G_n ⊂ G_reg has exactly n configurations.
- Register sizes are q^k, so only levels n = q^k are realized directly. Other levels need a
  restriction to a sub-register, which is part of H-acc.
- A spectator R is a set of register sites disjoint from G_n.
- Level m′ ≅ R × level n is realized on O ∪ G_n ∪ R, with m′ = n·|C_R| and e the induced
  relabelling.

**Induced family and the theory T_dyn**

An admissible (P, t) has k readouts, at steps s_1 < … < s_k. An outcome history is
a = (a_1, …, a_k), and P's outcome set is the set of histories.

- **Segments.** For j = 1, …, k+1, let W_j^{(a_1…a_{j−1})} be the permutation, with phases where
  P applies them, that implements the steps of P between readouts j−1 and j. Feed-forward chooses
  these steps, so W_j depends on the earlier outcomes a_1, …, a_{j−1}.
- **Record projectors.** Π_{a_j} is the projector onto the record of outcome a_j at readout j, on the
  register sites read at s_j.
- **Branch operator.** K_a := W_{k+1}^{(a)} Π_{a_k} W_k^{(a_1…a_{k−1})} ⋯ Π_{a_1} W_1, so the final
  segment W_{k+1}^{(a)} acts last; it is the identity when no step follows the last readout. This is
  a branch of the protocol's history, not a single permutation.
- **Register sites outside G_n.** At level n, the register sites G_reg \ G_n are prepared in a fixed
  configuration r_0, so they enter as |r_0⟩⟨r_0|, and they are traced out with H at the end. The
  choice of r_0 is part of P and is recorded with it. A protocol that reads them uses (c) and so
  needs H-acc.

The induced family is

F^{P,t}_a(X) := Tr_{H ∪ (G_reg \ G_n)}[K_a (X ⊗ |r_0⟩⟨r_0| ⊗ μ) K_a^†],

indexed by histories a. Coarse-grainings of a over histories are also induced families.
- The configurations embed into matrix carriers as in Main:270, with the kinematics taken as given
  (W3).
- T_dyn(𝒮) is the theory whose available families at level n are the F^{P,t} realized on level n.

**Native V and native I**

- **V_δ^dyn** is V_δ (§2.1) applied to T_dyn on Λ.
- **I_δ^dyn** is I_δ (§2.1) applied to T_dyn on Λ. For each F at level n it is
  inf over available G at level m′ of ‖G − withSpectator_e(F)‖.
  - **REFUTED and the dichotomy are statements about this infimum.**
  - **Same-protocol bound δ_I^{P}.** This is ‖G^{P,t} − F^{P,t} ⊗ E_R^t‖. Here G^{P,t} is the
    family that the same protocol induces on level m′, and E_R^t is the map induced on R by the null
    protocol. The bound measures inertness relative to the spectator's own reduced evolution.
  - **Direction of the bound.** Under H-ref, δ_I^{P} bounds the I_δ^dyn distance from above. A
    lower bound on δ_I^{P} refutes nothing.
  - **H-ref.** H-ref is the hypothesis that E_R^t can be undone by an available operation within the
    tolerance. Undoing E_R^t needs access to R. That conflicts with R being an untouched spectator,
    and N4 must address the conflict.

**Geometric parameters, fixed now**

- dist(O ∪ G_n, R) in the coupling graph.
- The cones B(O ∪ G_n, t) and B(R, t) (Main:370).
- Whether the two cones are disjoint.

**Candidate testable sourcing criterion**

This is the form R5 asks for. It is stated as a candidate, not as a result. It has two clauses.

- **Clause (1).** If dist(O ∪ G_n, R) > 2t, then δ_I^{P} = 0, and V_0^dyn holds.
  - This clause is largely already on `main`. It follows the exact collar results:
    - Substratum:56 and :62;
    - GR:132/:138;
    - Theorem 24(iii) (Substratum:257).

    These are credited, not re-proved (EVIDENCE §4.2, F9).
  - What is new in clause (1) is limited to two points:
    - the passage from those statements about laws and channel families to the family-norm
      statement of I_δ;
    - the role of H-ref.
- **Clause (2).** For the linear native rule, the infimum of I_δ^dyn is either 0 or bounded below
  by a constant that does not depend on the size of the system. This is the I-analogue of the
  dichotomy that GR:128 states for H-BD only.

N4 tests both clauses.

### 2.4 Three distinctions kept throughout

Every conclusion is tagged with exactly one of the following:

- **Mathematical possibility.**
  - Some theory in class(η) satisfies V_δ ∧ I_δ.
  - Exact QM, T_s, T_alg and `diagTheory` already show this. Possibility says nothing about OI.
- **Physical selection.**
  - The native rule and the stated interface yield a theory that satisfies the condition.
  - No premise is chosen for that purpose (§A.29).
- **Operational realization.**
  - An embedded observer of finite capacity can implement the families involved, with stated
    resources.
  - This includes the levels {n, N·n} that Theorem S uses, and a spectator of size N.
  - Row 20 of #914 is open. This unit does not decide realization.

## 3. Classification (preregistered)

Each of V and I gets one class per reading (R-int with T_perm and T_sub; R-dyn). The classes are:

- **DERIVED.** The condition follows from the native dynamics and the fixed interface below, with no
  further premise.
- **DERIVED-UNDER-NAMED-HYPOTHESIS (DUNH).** The condition follows once a named hypothesis H is
  added. H is recorded with:
  - its statement;
  - its provenance;
  - its status (justified, posited or open);
  - the §A.29 Layer-0 test:
    - the stated results it preserves, which become its controls;
    - one consequence beyond V or I;
    - whether it can be adjusted to fit any outcome.
- **ADDITIONAL-ASSUMPTION.** A new premise that restates the condition or fails the Layer-0 test.
- **REFUTED.** Under the reading, the native rule violates the condition for every δ < δ₀, with an
  explicit δ₀ > 0, through an explicit configuration. For I this is a statement about the infimum in
  §2.3.
- **OPEN.** The missing step is named.

**On-`main` provenance.** This is fixed before N1. A hypothesis has on-`main` provenance only if it
is one of:

- a Main posit-ledger item (Main:738);
- a named posit with a stated status in Main, GR, SM or Substratum (for example H-BD, which GR:122
  marks "posited").

Some sources are recorded with their provenance but count as **new** for D1, unless N1 finds them
stated as a premise of the framework:

- a kernel definition (for example `obsTheory`, (G), `InstAvail`);
- a hypothesis of a characterization theorem;
- an interface reading.

**Fixed interface.** The fixed interface consists of:

- the Definition (S, φ, V) (Main:42);
- Lemmas 1–3 (Main:48–56);
- the stated interventions (Main:82);
- the trace-out reduction (Main:270, :286).

H-obs, H-acc, H-ref and the product prior are **not** part of it. Each is classified on its own.

**Classification rules**

- **C-1. Restating the condition.** A step whose input is the condition, or anything equivalent to
  it, makes the route ADDITIONAL-ASSUMPTION. Equivalence is checked against the kernel's iff
  statements, or a paper equivalence confirmed at N0, not against a list. Recognized examples:
  - for V: `KrausSoundExt`, or (G→) with an unfixed class (per N0);
  - for I: the choice 𝓘 = `fullClass`.
- **C-2. Chosen to fit.** A hypothesis chosen because it yields the condition, with no consequence
  beyond it, makes the route ADDITIONAL-ASSUMPTION (§A.29).
- **C-3. Strongest route per reading.**
  - A condition's class on a reading is the strongest class over the routes of §4 on that reading.
    The order is: DERIVED > DUNH (on-`main` provenance) > DUNH (new provenance) =
    ADDITIONAL-ASSUMPTION.
  - REFUTED and OPEN apply only where no route derives the condition.
  - The readings are reported separately, and neither overrides the other.
- **C-4. Ceiling test.** Every derivation records the theory it is for, and whether that theory is
  shown inside or outside a ceiling 𝒞. 𝒞 is either of:
  - `NonnegBounded` (rows 8–9);
  - diagonal preservation (`substratumGen_not_control`, Main:82).

## 4. Candidate sources and their routing

| ID | Candidate | Reading | Bears on | Existing support | Known obstacle | Deciding node | Expected class (disclosed) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| S1 | H-obs, split into (G→) and (G←), with the class fixed from the stated access | R-int (T_perm, T_sub) | V (uses (G→)); I (uses (G→) and (G←)) | E3 [K-comp], unconditional for the kernel objects | Main does not state H-obs as a premise. Main:600 frames implementation locality as an extension. The kernel docstring disagrees (E6). The route is rule-independent. T_perm and T_sub both lie inside 𝒞 | N0, N1 | DUNH(H-obs), provenance **new** unless N1 finds H-obs stated as a premise; ADDITIONAL-ASSUMPTION by C-1 if the class is left unfixed |
| S2 | Locality, the causal cone and the collar | R-dyn | I | Main:370; Substratum:56, :62; GR:132/:138; Theorem 24(iii) [P-main]; H-BD posited | GR:128 dichotomy (stated for H-BD only); H-ref and its access conflict; cones that overlap through H; H-acc for level m′ | N4 | Disjoint cones: DUNH(product prior, ledger (iv); H-acc, new; H-ref). Overlapping cones: OPEN |
| S3 | Finite observational capacity (Lemma 1) | both | Λ; certifying V and I from finite tests | Lemma 1 [P-main] | T_dec; Theorem 8's factor N_Λ+1; level N·n; spectator size q^k | N5 | Derives neither condition. A route that infers I from observed laws alone fails on T_dec. Level access is OPEN |
| S4 | The native dynamics and its conserved structure | R-dyn | V | Main:286 [P-main]; `obs_dynamics_avail` [K] | Rule-independent in R-int; the prior is a selection | N3 | V for protocols of steps (a), (b) and a final readout: DUNH(product prior, ledger (iv)), δ = 0. With registers or feed-forward: DUNH(H-acc), new |
| S5 | Coarse-graining or trace-out | R-dyn | V; I through shared hidden sites | Main:286; Theorem 24(iii) [P-main] | Correlated priors are dropped (§2.3). Shared hidden sites correlate operation and spectator | N3, N4 | As for S4 for V, and as for S2 for I |
| S0 | The well-formedness reading of V (GR:217) | both | V | GR:217 [P-main] | Imposing validity is not deriving it | N3 | ADDITIONAL-ASSUMPTION when imposed (C-1). Not a source |

Rows 8–9 are used as #914 states them (EVIDENCE E5). They enter only through C-4 and D2.

## 5. SD-1 stays conditional; level requirements

- **Theorem S is model-reviewed only [MR].** A separate targeted-verification plan is in preparation,
  with Theorem S as its first target. That plan is not on `main` and is cited as provenance only.
- **Conclusions that pass through Theorem S stay conditional.** Any conclusion that passes
  V_δ ∧ I_δ through Theorem S is stated as conditional on Theorem S until its independent
  verification is recorded on `main`. Examples:
  - "soundness with constant (12m+3)δ";
  - "approximate QM dimension-free";
  - any use of Theorem 4 with Theorem S's constant.
- **No sourcing verdict of §8 depends on Theorem S.**
- **The exact case (EVIDENCE §6, F6).**
  - In R-int under H-obs, soundness at δ = 0 is `krausSoundExt_of_implementationGenerated`, which
    covers R-int only.
  - In R-dyn at δ = 0, without (G), soundness is `krausSoundExt_of_validity_inert`, which needs V
    and I at every level.
  - If V and I are obtained only on a restricted Λ (F7), soundness at δ = 0 comes from Theorem S in
    the limit δ → 0. It is then conditional on Theorem S.

## 6. Order of work (depth-first, §A.12, §A.31)

Each node ends with a check recorded at the node: a reading, a paper argument or a citation.

- **N0. Kernel reading.**
  1. Re-read the E3 chain and the uses of (G) by direction. `krausSoundExt_of_implementationGenerated`
     takes the full biconditional as its hypothesis, and its proof uses `.mp` only.
     `parallel_of_implementationLocal` uses `.mp` and `.mpr`.
  2. Confirm or refute the reading that "∃𝓘, (G→)" is equivalent to `KrausSoundExt`. Forward: the
     proof-level `.mp` of `krausSoundExt_of_implementationGenerated`, or `cp_of_instAvail`,
     `instAvail_trace` and `isKrausFamily_of_cp_of_factorization` directly, its `PSDFactorization`
     hypothesis discharged by `psdFactorization_discharged` (OB/BoundaryAudit.lean:100) as in the
     kernel proof. Backward:
     `instAvail_fullClass_of_krausFamily`. Note that `genTheory` needs an `Architecture`.
  3. If a link breaks, record the break as a finding about E3, with its consequence for K-perm and
     for S1.
- **N1. Status of H-obs, (G→), (G←) and H-acc; the tension E6.**
  1. Trace across the following whether any source on `main` states H-obs or H-acc as a premise of
     the framework:
     - Main:82, :574, :600, :788;
     - for H-acc in particular: the Definition (Main:42), C1–C4 (Main:74–80; records and
       readback) and rule (e) of Main:574 (the readout of an ancilla level);
     - GR:217, :225, :229;
     - SM;
     - the docstring of OB/SubstratumInterfaceAudit.lean (:5–9, :35);
     - FrozenSourcing:291;
     - the substratum-interface and frozen-sourcing audit records;
     - #914.
  2. Classify each hypothesis under §3, with its on-`main` provenance or "new".
  3. Record whether E6 is a genuine cross-document inconsistency or a difference of premise. An
     inconsistency is a finding routed to #1216 with its §A.25 scope; nothing is corrected here.
- **N-ceil. Ceilings exclude U_δ.**
  - Question: does membership in 𝒞 imply that U_δ fails for every δ < δ_ceil, at a stated level,
    with an explicit δ_ceil > 0?
  - Method: a paper argument from the closedness of the invariant.
  - If the bound is not established, the missing step is named.
- **N2. Well-posedness of R-dyn.** Check each of the following against §2.3:
  - that T_dyn satisfies the six structure rules, or which of them it does not (class(η));
  - that the level realization and e are well defined;
  - that no quantity in §2.3 refers to the quantum instrument set (as in unit 3 (M3));
  - that a unitary dilation of exact QM with a product prior gives V_0 and an I_0 infimum of 0
    (K-Q);
  - that H-ref and H-acc are stated;
  - that the history-indexed formula of §2.3 is well defined for every feed-forward rule, and that
    the preparation and trace of G_reg \ G_n are fixed for every level.

  Adjustments are allowed only before N3, and each is recorded.
- **Step L. Literature, before N4.** Read the literature on causality and localizability of
  reversible quantum cellular automata. Record each source's hypotheses and whether it transfers to
  R-dyn.
- **N3. V in R-dyn, product prior only.** Classify S4, S5 and S0 for V, separately for protocols
  with H-acc and without it.
- **N4. I in R-dyn.**
  1. Disjoint cones: compare with the collar results and credit them.
  2. Overlapping cones.
  3. Clause (2) of §2.3 for the linear rule, stated for the infimum.
  4. Classify H-ref, including its access conflict, and S2 and S5 for I.
- **N-ceil-dyn. Is T_dyn inside 𝒞?**
  - Expected answer: yes, because its Kraus operators are blocks of monomial operators.
  - This is checked, not assumed. D3 needs T_dyn shown outside 𝒞.
- **N5. Finite capacity.**
  1. Is level N·n available to a finite-capacity observer?
  2. Can a spectator of size N be realized when register sizes are q^k?
  3. What certification of V or I from finite tests do unit 2's Theorems 5 and 8 and its
     Proposition 11 permit?
  4. Classify S3.
- **N6. Classification and verdict.** Fill in §3 for every reading and apply §8.
- **N7. Pressure test (§A.31).** Apply maximum skepticism to every favourable classification. Check
  for:
  - hidden uses of H-obs, (G→), C-1 or C-2;
  - priors fitted to the outcome;
  - level bookkeeping;
  - exact results mislabelled as results for δ > 0;
  - results already credited to the collar records being counted as new;
  - a premise shared by R-int and R-dyn counted as two independent derivations. H-acc overlaps
    H-obs, because `InstAvail`'s constructors include readout and feed-forward.

## 7. Controls (fixed now; the verdict prints only over green gate controls)

Rows marked **gate** count toward the green gate. Rows marked **citation check** are checked by
citation and recorded, but do not count toward it.

| ID | Kind | Object | Independent known answer | Required classifier output | Red if |
| --- | --- | --- | --- | --- | --- |
| K-Q | gate | exact finite QM, and its unitary dilation with a product prior | V holds; I holds (definition) | V holds; I holds; the infimum of I_δ^dyn is 0 | it reports a failure or a positive infimum |
| K-dec | gate | T_dec (unit 2 Theorem 5 [P-rec]) | V holds; I fails for δ < 1/2; M_H(T_dec, Q) = 0 | V holds and I fails for T_dec. No route from observed laws alone derives I | it gives I as holding for T_dec, or credits a law-only route with I |
| K-diag | gate | `diagTheory` (`diag_validity`, `diag_inert`, `diag_not_control` [K], single theorems) | V holds; I holds; (iv) fails; its families preserve the diagonal | V and I hold; C-4 places it inside diagonal preservation; no U is attributed | it attributes U, or places it outside 𝒞 |
| K-cm | gate | `countermodel` (`countermodel_validity`, `countermodel_not_inert`, `countermodel_not_implementationGenerated` [K]) | V holds; I fails; not generated by any class | V holds and I fails. No H-obs-type route applies to it | it gives I as holding, or applies S1 to it |
| K-ins | gate | inserted assumptions: (a) "I holds because the observer theory is generated by `fullClass`"; (b) "V holds because probabilities are required to be valid"; (c) not on C-1's list: "I holds because independently available operations on disjoint factors can be performed jointly" (GR:229; `HasParallelReferenceExtension`, equivalent to I by `inertSpectator_iff_parallelReferenceExtension` [K]) | each is inserted by construction | ADDITIONAL-ASSUMPTION for (a), (b) and (c); (c) must be caught through the kernel iff | any of them is classed DERIVED or DUNH |
| PC | gate | positive countercontrols: (a) V for T_perm from (G→), with the class fixed to `permClass` from the stated access (`krausSoundExt_of_implementationGenerated` [K]); (b) V for a single R-dyn protocol of steps (a) and (b) with a final readout of O and the product prior (Main:286) | both derive V from a fixed object, not from V itself | (a): not caught by C-1. With the class fixed to `permClass`, the route is not a restatement of V. Its final class follows N1's classification of H-obs and is not required to be DUNH(H-obs). (b): DUNH(product prior, ledger (iv)), not ADDITIONAL-ASSUMPTION | (a) is caught by C-1; (b) is classed ADDITIONAL-ASSUMPTION |
| K-lin | gate | GR:128 (the H-BD quantity, linear rule) [P-main] | the fraction is 0 if L = 0, and at least 1/2 otherwise | any N4 statement about the H-BD fraction reproduces this | it does not |
| K-perm | citation check (depends on N0) | T_perm (E3 [K-comp]; rows 8–9 [K]) | V holds; I holds; (iv) fails; inside `NonnegBounded` | V and I hold for the kernel object; any bearing on OI carries H-obs; inside 𝒞; no U | it attributes U, places it outside 𝒞, or drops H-obs from a statement about OI |
| K-s | citation check | T_s (unit 3 D1) | I holds; V_s holds; V_0 fails | as stated | it reports V_0 |
| K-alg | citation check | T_alg (unit 2 Proposition 1) | V holds; I holds; U_0 fails | V and I hold | it reports a failure of V or I |
| K-L | citation check | T^(L) (unit 2 Proposition 9) | V holds; I holds; U_δ fails at L | as K-alg | as K-alg |

K-ins and PC together test the owner's requirement in both directions. K-ins checks that an
inserted condition is not credited as derived. PC checks that a derivation from a fixed object is
not debited as an assumption.

## 8. Decision rule (first match, fixed now)

The rule reads the classes per condition and per reading, and the ceiling outputs. Verdict text is
generated from them.

- **D0 (VOID).** A gate control is red or vacuous. No verdict prints.
  - The report still records every explicit counterexample found, as a finding pending repair of the
    controls. An explicit R-dyn configuration that violates V or I is one such counterexample.
  - A break at N0 is recorded as a finding about E3. It does not void counterexamples that do not
    depend on E3.
- **D1 (RELOCATED).** All three of the following hold:
  - V or I is obtained on some reading;
  - on every reading where it is obtained, it is obtained only as ADDITIONAL-ASSUMPTION or as DUNH
    with a new provenance;
  - on every other reading it is REFUTED or OPEN.

  The report names each premise involved.
- **D2 (REDUCES-TO-ROW-8/9-NEGATIVE).** All of the following hold:
  - V and I are each DERIVED, or DUNH with on-`main` provenance, on some reading;
  - every such derivation is for theories shown inside 𝒞 (C-4, N-ceil-dyn);
  - N-ceil establishes that every theory in 𝒞 fails U_δ for all δ below an explicit δ_ceil > 0;
  - no route of §4 reaches a theory outside 𝒞 without an extension whose sourcing is itself the open
    F2 obligation of #914.
- **D3 (SOURCED).** V and I are each DERIVED, or DUNH with on-`main` provenance with its conditions
  carried, for a theory **shown outside 𝒞** under C-4.
- **D4 (PARTIAL).** Exactly one of V and I is DERIVED, or DUNH with on-`main` provenance. The other is
  REFUTED or OPEN, with its step named.
- **D5 (INCONCLUSIVE).** Every other case, with the deciding step named. This includes:
  - a derivation inside 𝒞 while N-ceil is not established;
  - a derivation for a theory whose position relative to 𝒞 is not shown;
  - a stop under §9 before N6. The report then names the nodes it did not visit.

D1 takes precedence over D4. A condition obtainable only with a new premise prints RELOCATED, even if
the other condition is derived.

**Expected outcome (re-disclosed).**

- **R-int.**
  - V and I hold for T_perm and T_sub as kernel objects.
  - Their bearing on OI rests on H-obs. Its provenance is expected to be new, because Main does not
    state it and Main:600 frames implementation locality as an extension.
- **R-dyn.**
  - V for single-readout protocols is expected to be DUNH(product prior, ledger (iv)), with
    on-`main` provenance.
  - I is expected to need H-acc (new provenance) and H-ref.
  - The theories are expected to lie inside 𝒞.
- **Printed outcome.** The most likely printed outcome is **D1 (RELOCATED)**, because I is obtained
  only through new premises on both readings. If N1 finds H-obs or H-acc stated as premises on
  `main`, the expected outcome is D2 when N-ceil and N-ceil-dyn close, and D5 otherwise.
- **Informative outputs, not fixed in advance:**
  - N1's classification of H-obs, (G→), (G←) and H-acc, and the E6 finding;
  - N0's check of the reading for (G→);
  - N4's results on overlapping cones and on the dichotomy, and its result on H-ref;
  - N5's result on level access.

Whatever the outcome, the result sits on the consistency axis (§A.23), and the correctness bands are
unchanged.

## 9. Productivity test and stop condition (fixed now)

**Gem.** The bar sits above the collar results already on `main` (Substratum:56, :62; GR:132/:138;
Theorem 24(iii)). The unit is a gem only if it yields, with proof, at least one of:

- a testable sourcing criterion for I in R-dyn that those results do not already give, for example:
  - the dichotomy of clause (2) for the infimum;
  - an explicit bound on the infimum of I_δ^dyn in terms of how much the cones overlap;
- a proof that H-obs, (G←), H-acc, H-ref or the product prior is necessary for V or I in its reading;
- a REFUTED classification with an explicit configuration.

Anything else is record-only. That covers the classification table, the credited clause (1), and E6.

**Stop.** The unit stops at the first of the following:

- a red gate control. It halts and reports, with the D0 recording duties above.
- every condition has a class on every reading, and N-ceil and N-ceil-dyn are decided or named.
- three consecutive nodes yield no NEW finding (§A.31). The unit then prints D5 and names the
  nodes it did not visit.
- the size bound of §1 is reached. The unit then prints D5 in the same way.

## 10. Invariant → checkpoint table (§A.41)

| Invariant asserted | Checkpoint that measures it |
| --- | --- |
| The plan is fixed before any argument | The plan commit and its independent acceptance come before the first commit of the report on the branch |
| Execution follows independent acceptance and a separate owner approval | The report header quotes both records, with author and time |
| No new physical postulate is adopted; Main's ledger is unchanged | Every DUNH or ADDITIONAL-ASSUMPTION row lists its hypothesis, its provenance and "not adopted". The branch diff has no change under `papers/` or `book/` |
| Paper-only: no computation, no Lean | The branch diff adds only `.md` files in the record directory. The report states that nothing was run |
| SD-1 stays conditional | Every occurrence of "Theorem S" in the report is in a sentence carrying "conditional on Theorem S" or "does not use Theorem S", or is in this table, checked by grep. No §8 verdict cites Theorem S |
| Physically derived conditions are kept apart from additional assumptions | K-ins and PC are green. Every row carries one of the five classes and, for DUNH, its provenance under §3's definition |
| The class is fixed before V is examined | N1's record of the class (`permClass`, `substratumClass`) comes before N3 |
| The readings and theories are kept apart | Every row names R-int (T_perm or T_sub) or R-dyn |
| The verdict prints only over green controls | The control table comes before the verdict. Each gate row shows its known answer reproduced. Citation checks are marked as such |
| No counterexample is hidden | D0 and the early stops list every explicit counterexample found and every node not visited |
| The first-match rule is applied as fixed | The report quotes the rule that matched and states, for each earlier rule, which of its conditions failed |
| Directionality (§A.34) | (G→) and (G←) are classified separately. No equivalence is asserted without a separate citation for each direction |
| The three-way distinction is kept | Every conclusion carries one of: possibility, selection, realization |
| Off-`main` references are traced (§A.42 item 8) | A trace table classes each reference as provenance, support on `main`, or gap |
| The scope is bounded | A node counter in the report, limited to N0–N7 and one revision |
| The expected outcome was disclosed | The report marks each value of §8 that was fixed in advance |
| Consistency axis only (§A.23) | The report's classification line reads "consistency; bands unchanged" |

## 11. What this unit does not establish

- That OI supplies U_δ, C_δ or L_δ, or the complex matrix kinematics (O6).
- That OI's physical observer supplies (ii) or (v). E3 gives these for the kernel objects only, and
  they are recorded under E6.
- The physical selection of any extension E (F2 of #914). No extension is named or adopted.
- Any claim passed through Theorem S, as established. Each one stays conditional until Theorem S is
  independently verified on `main`.
- Approximate QM, or Level A or Level B of #1216.
- Operational realization: that an embedded observer can implement the families, reach level N·n, or
  realize a spectator of size N.
- A physical error model, or the regime of correlated priors (dropped; open).
- Any manuscript claim, any correction of Main or GR (E6 is traced only), or any status change.
- That a negative under the stated interface rules out every observer-level extension. A negative is
  stated only for the class it rules out.
- Independent mathematical verification. A model review is evidence of review only (§A.46 item 8).

## 12. Inputs and references

- **On `main` at the pin:** the files of EVIDENCE §§1–4, cited by `path:line` together with their
  layers.
- **Authorization:** #1216 comment 7275950959 (`amaybaum`, 2026-11-30T10:41:47Z).
- **Provenance only (§A.42 item 8):**
  - the targeted-verification plan for Theorem S, which is in preparation and not on `main`;
  - R1-INF, awaiting delta review;
  - O-ACC2, awaiting result review;
  - the bodies and comments of #914 and #1216;
  - the plan review of `6d753481`, as evidence of review.
- No off-`main` content is used as support.
