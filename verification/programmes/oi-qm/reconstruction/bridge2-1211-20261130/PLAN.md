# OI-QM-BRIDGE-2: a conditional reconstruction of quantum mechanics from the substratum. Plan (rev 2.2)

## Standing

- **What this is.** A bounded, paper-only research plan, model-written. It contains no argument and no result. It adopts, establishes and authorizes nothing.
- **Revision.**
  - rev 1 answers the independent review of rev 0 at `4146c6b6` (PR #1681; verdict REVISE): required changes R1–R9, the link fixes, the nits and the trims.
  - rev 2 answers the delta review of rev 1 at `e6c0f651` (minor REVISE): R-a, R-b and nits 1–3.
  - rev 2.1 applies nits N1–N4 of the delta review of rev 2 at `d16ade38` (ACCEPT-WITH-NITS).
  - rev 2.2 re-pins the I-2 definition and the I-APPROX mapping to APPROX-2's accepted plan rev1.1 at `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d`.
  - Text outside those items is unchanged.
- **Authorization to plan.** Owner `amaybaum`, recorded at #914 comment 7284869131 (2026-11-30T16:33:47Z), quoted: "Approve lightweight planning for all three units, with AOP-KIN-2 and OI-INTERFACE-2 combined into one investigation." and "Planning is authorized immediately. Execution and premise adoption require separate approval." The record names this unit's objective: "Establish the strongest possible conditional reconstruction of quantum mechanics from the substratum." Its accountable Issue is #1211.
- **Owner's scope text for this unit**, recorded at #914 comment 7285179493 (`amaybaum`, 2026-11-30T16:45:27Z), quoted:
  - "This should become the central reconstruction investigation, integrating results from the other research threads. Distinguish established derivations, provisional physical hypotheses, imported quantum assumptions and unresolved mathematical steps. Do not require every additional assumption to be eliminated before constructing a useful conditional theory. Establish explanatory power first, then investigate assumption reduction."
  - "Our next major scientific milestone should be a coherent conditional reconstruction of quantum mechanics, with a transparent account of exactly which additional physical assumptions it requires."
- **Base.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Location.** `verification/programmes/oi-qm/reconstruction/bridge2-1211-20261130/`, on the branch `research/bridge2-1211-20261130`, with guiding draft PR #1681.
- **Governing rules.** AGENTS.md §A.29 at `D`, including "introduce, then challenge" and the three support levels (mathematical, physical, empirical). Also §A.19, §A.22, §A.31, §A.34, §A.41, §A.42 item 8, §A.46, §A.47 and the Code Review Rules.
- **Coordination.** Owner, #914 comment 7285179493: "BRIDGE-2 integrates conditional results. INTERFACE-2 investigates physical operations. COMPLEX-PHYS investigates the physical origin of complex structure."
  - The members that §5 names are owned by AOP-INTERFACE-2 (#914, PR #1682), COMPLEX-PHYS (#1217, PR #1683) and APPROX-2 (#1216, PR #1686).
  - This unit consumes their outcomes as the named open inputs I-FP4, I-CX and I-APPROX (§3).
  - It does no new work in their scopes.

## Goal link (§A.47)

- **Item served.** #1211 (Foundational): the forward bridge from the substratum to quantum mechanics. Through it, #914 endpoint F2 (OI plus a named extension E implies finite operational QM; extension, sufficiency and necessity all open).
- **What the work would decide.**
  - Which assembly of named assumptions closes the chain from the substratum to each target structure, and at which interface.
  - For each assumption, which category it falls in.
  - After the reduction stage, which assumptions are eliminable, weakenable, derivable or necessary relative to stated countermodels.
- It does not presuppose that any route closes. It is not revised once results are in.

## 1. Target and interface (fixed now)

**Target structures.** The reconstruction aims at finite-dimensional operational quantum theory. The eight structures marked "closure" decide closure (§4 step 1). T-B(sub) is printed beside every label and is not a closure condition.

| Id | Structure | Content of the target | Role |
|---|---|---|---|
| T-SS | state space | convex state space; pure states a single orbit of a compact connected group; for N=2 the Bloch ball | closure |
| T-F | field | complex (not real, quaternionic or other) | closure |
| T-C | composition | local tomography; tensor-product composite; entanglement present | closure |
| T-CD | composite dimension | d=3 for the elementary system (the K chain's KF-D) | closure |
| T-U | dynamics | reversible dynamics form the full projective unitary group, and a continuous one-parameter evolution exists | closure |
| T-M | measurement | every effect in the dual cone is available; instruments are the normalized finite Kraus instruments, with noncommuting composition and composites | closure |
| T-B(op) | operational Born rule | outcome probabilities across settings are tr(ρE), obtained as a consequence, not as a definition | closure |
| T-B(sub) | substratum probability law | the substratum dynamics, or a stated principle, selects the probability law that the observer's statistics sample (Main §3.1; BSM-1, BSM-2) | reported |
| T-O | observer-level emergence | the operations of T-M are realized by embedded observer–system interactions of the substratum, on a site factorization the dynamics or the observer selects | closure |

**Interface levels.**
- **I-1, finite-horizon observable law.** A fixed instrument menu, a finite horizon and a fixed basis. This is the level of `finite_horizon_equivalence` (Main:562–566).
- **I-2, finite operational at accuracy ε.** The definition matches APPROX-2 §1, in that unit's accepted plan rev1.1 at `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d`.
  - **Setting.** Bounded data (d, ρ₀, 𝓕, m, K), and an admissible class 𝒜(H) of finite reversible embedded realizations (Main:576, with the interface of Main:42).
  - **(A) Coverage.** The realization's record law is within ε in total variation of the quantum record law, for every adaptive protocol through K.
  - **(B) Soundness.** Two parts:
    - (B1) H implies the δ-forms for the realization's observer-accessible theory T_R on the level set used, with an explicit δ(η), where η are H's physical constants.
    - (B2) M_C(T_R, Q) ≤ ε at (d, m, K), conditional on structure rules for T_R.
  - **When I-2 holds.** For every ε > 0 there is one R_ε ∈ 𝒜(H) satisfying both (A) and (B) at ε, with H's physical constants held fixed. "Arbitrary finite precision" means exactly this.
  - **Stability.** BRIDGE-2 adopts APPROX-2's stability requirement: (A) and (B) must be stable at fixed (d, m, K), in APPROX-2 §1's sense.
  - **(A) alone.** (A) alone is the level of the ε-gluing theorem (Main:576–594), and is REPRESENTED-ONLY under C-4.
- **I-3, exact operational theory of a completion.** The exact finite-dimensional theory, with every preparation, effect and composite. By the classical-dimension obstruction (Main:570), I-3 lies beyond any fixed finite carrier.

**Claim level.** The reconstruction claims equivalence at **I-3**. Results reached only at I-2 or I-1 are reported with their level and never restated at I-3 (Main:570). The interface is the observer's operational record: preparations, interventions and readouts that an embedded observer performs on a visible sector (Main's Definition, Main:42).

## 2. Support categories and standing rules (fixed now)

Every link and every assumption receives exactly one category.

- **E — established derivation.**
  - The link has a proof on `main` at its stated layer: a kernel theorem, exact algebra, or a paper proof on `main`.
  - The proof must have the verification standing its record states (§A.46 item 1), and the link's location is cited.
  - A record on `main` supports only U* if it states itself WIP/UNVERIFIED, or if its own status or preservation record says that verification is outstanding for established-claim use.
  - E may be conditional (E|h). The conditions are then carried as named assumptions.
- **E-PUB — published theorem.**
  - A theorem published in the literature and confirmed first-hand at execution, with its location.
  - Each of its hypotheses is matched one to one to a named member or an E link, and carried as a condition.
  - It counts as E in the outcome rules and in §4, and is printed separately from E.
  - A hypothesis that matches no member or link leaves the link U.
- **H — provisional physical hypothesis.**
  - A named assumption stated from a physical property before its mathematical form, with a dossier.
  - The dossier gives support at the mathematical, physical and empirical levels; the results it preserves (its controls); one independent prediction or postdiction, or a statement that there is none; and its rejection criterion (§A.29).
  - **Physical support scale:**
    - **SUPPORTED:** the motivation names a physical principle or mechanism, located in a source, with a consequence confirmed independently of the target.
    - **PARTIAL:** a physical motivation is named and located, but no consequence independent of the target is named.
    - **ABSENT-AT-BOUND:** no physical motivation is located within the literature bound (§5), or the only motivation fails I-5 below.
    - **UNDETERMINED:** the motivation's source cannot be confirmed within the bound.
- **IQ — imported quantum assumption.** Decided by the test below, on the member's statement and on its motivation as frozen at CK-2b(i).
- **U — unresolved step.** A needed implication with no proof on `main` and no E-PUB theorem.
  - **U*** marks a candidate proof off `main`, or one on `main` at the standing that the first bullet of E excludes. U* counts as U for every outcome rule. It is never upgraded by citation.
  - **REPRESENTED-ONLY** marks a link closed only by exhibiting a representation of quantum statistics, not a derivation (PT-2). It counts as U and is printed separately.
  - **OPEN** marks a link or member whose question is open. This includes "OPEN (owned by <unit>)" for owned members (§5) and "OPEN (lead on <Issue>)". It counts as U in §4 and §8, and is printed with its owner or lead.

**Import test (decidable).**
- **Vocabulary guard (closed list).**
  - Hilbert space, complex amplitude, density operator, unitary operator, the trace rule, Kraus operator or instrument, Born dictionary, the tensor product of Hilbert spaces, and quantum mechanics or quantum theory as a named theory.
  - "Entangling", "pure" and "reversible" are read in their GPT-generic meaning only.
  - The GPT tensor product (the locally tomographic composite of real state spaces) is not on the list. The Hilbert tensor product is.
- **Independence clauses** (restated from the AOP-KIN plan, as this plan's own rule):
  - I-1: the motivation names no target as a reason: complex numbers, tensor products of Hilbert spaces, Hilbert space, unitarity, quantum statistics, interference, the Born rule or reproduction of quantum mechanics.
  - I-2: its content is stated in a located source, or it is a physical property statable without reference to the selection outcome.
  - I-3: the motivation is the one frozen at CK-2b(i).
  - I-4: it does not fix a feature's value by reference to which value yields quantum mechanics.
  - I-5: it does not rest on mathematical naturalness, simplicity, symmetry or well-definedness for their own sake.
  - I-6: its source does not state it as equivalent to the postulate it motivates.
- **Rule.**
  - A member is **IQ** iff its statement fails the vocabulary guard, or its only motivation fails I-1 or I-4.
  - A member failing only I-5 is H at ABSENT-AT-BOUND.
  - A member failing I-2 is H at UNDETERMINED.
  - Under I-6, a motivation stated as equivalent to the member is discarded, and physical support is scored without it.
  - A member failing I-3 is re-scored on its frozen motivation.
  - Nothing else makes a member IQ.

**Gap-filling rule (§A.29, "introduce, then challenge").**
- During construction, a U link whose missing content is a *physical* premise may be closed by introducing a named H, with a full dossier, except at links owned by a sibling unit (§5).
- A U link whose missing content is a *mathematical* implication from stated premises is never assumed. It stays U.
- An introduced H that, given the route's E links, is equivalent to the missing conclusion leaves the link U.
- An introduced hypothesis that meets the import test is classified IQ, whatever its name.
- No hypothesis is introduced unless its statement, conjuncts, dossier and category are committed at CK-2b(i), before the link it closes is evaluated.

**Conjuncts.** At CK-2b(i), every member is written as a list of conjuncts: the top-level clauses of its frozen statement that can each be stated separately. Each conjunct is categorized and scored on its own. The list is not changed after CK-2b(i).

**Weakest link.**
- A link takes the weakest category among the supports it uses, in the order E = E-PUB > H > IQ > U (U*, REPRESENTED-ONLY and OPEN included).
- A route takes its weakest link.
- Every H, IQ and E-PUB condition is carried into the conclusion (Code Review Rules, "Claim/evidence boundary").

**Deciding link.** A deciding link is either:
- a link of the strongest route that carries the route's weakest category, or
- a link whose category decides the §4 comparison at the step where that comparison is decided.

**Inputs with a voided formal line.** A sibling record whose formal verdict is void (FACT-PHYS: L0 VOID under its D-1) contributes only its separately stated lemmas, at U*. Its computed line is not used.

## 3. The reconstruction chain (classification at plan time, from EVIDENCE §2)

These labels are the plan-time reading. Execution re-derives each one (Stage 1) and records any change with its reason. The identifier L4 is not used.

| # | Link | Plan-time category | T-* served | Support and location |
|---|---|---|---|---|
| L1 | Substratum: a deterministic bijection; Axioms 1–2; posits (i)–(xvi) | H (ledger posits). Classifying Axiom 1 as H is a conservative choice; Main calls it indubitable. | all (upstream) | Main:738. A5 (vii): no independent physical justification of fundamental linearity identified (A5-PHYS, U*). Measure selection (iv) and mixing (v): open (BSM-1, U*: constrains, does not select). |
| L2 | Observer with finite capacity (xv) ⇒ finite visible alphabet | E (Lemma 1, Main:48), given H (xv) | T-O | CAP-PHYS: no route justifies K-IND(0), L4 INCONCLUSIVE (U*) |
| L3 | Trace-out ⇒ finite laws; S ⇔ D ⇔ Q_fb | E (K) at I-1 | none at I-3; not T-B(op) | `finite_horizon_equivalence`, Main:562–566. The Born dictionary is part of Q_fb's definition. |
| L5 | Operational access: the stated access generates operations outside both invariants | U; kernel negatives at bare access (owned: AOP-INTERFACE-2) | T-M, T-O | `permTheory_phase_ceiling` (every nonempty carrier); `permTheory_dense_ceiling` and `frozen_sourcing_verdict` (`Fin 2` only). FI-1 (#1211 unit 1), #1380 and #1392 (accepted assessments, physical sourcing UNSOURCED): provenance. Needs an extension E (#914 F2). |
| L6 | Preparation, control, measurement realized physically (FP-4 or its replacement) | FP-4: H at ABSENT-AT-BOUND (I-5), or open input **I-FP4** (owned: AOP-INTERFACE-2) | T-M | Masanes–Müller's own motivation for Requirement 5 (E-PUB source text); AOP-KIN provenance |
| L7 | Convex mixing of preparations (FP-1) | H; physical scored at Stage 1 | T-SS | Hardy Axiom 1; Barrett (published) |
| L8 | Finite dimension of the completion (FP-2 at I-3) | U at I-3; E at I-1 (Lemma 1) | T-SS | Main:364; CAP-PHYS (U*) |
| L9 | Composition: product structure (FP-3), local tomography (PK-LOC), site factorization (viii) | H (FP-3); H (PK-LOC); H (viii) | T-C | FACT-PHYS Lemma A (U*): no relabelling-covariant invariant criterion selects (viii) |
| L10 | No-signalling between subsystems (member NS of R-MM) | U (lead on #914); Main:420 states it as an additional requirement | T-C | AOP-KIN DV-6: provenance |
| L11 | Continuous reversible transitivity (PK-CONT) and boundary transitivity | H plus U (boundary) | T-SS, T-U | `not_boundaryTransitive_flow` (Drive ⇏ Trans); `relStrictConvex_of_supporting_singleton` (KINF-2 singleton faces) |
| L12 | Subspace equivalence (CP-SUBS) | H | T-SS | Hardy Axiom 3; Masanes–Müller Requirement 3 (published) |
| L13 | Field: complex | IQ in R-CH. In R-MM, E-PUB (Masanes–Müller) given every member of Σ_MM, including FP-4 and NS (Masanes–Müller §II), so R-MM stays U through L10 while L10 is U. Open input **I-CX** (owned: COMPLEX-PHYS). | T-F | COMPLEX-CARRIER-1 (U*): J unique given the lift and A5; nonlocal; bridge H-PF |
| L14 | Composite dimension d=3 | E\|h (K) | T-CD | `three_of_nativeGate`, whose hypotheses are listed below the table; `three_of_nativeGateOf` (`maxCone` traded for OG-1's four hypotheses; owned: AOP-INTERFACE-2) |
| L15 | Pair cone and extension to every finite carrier (K2, Kₙ) | E\|h for K2 (#914 row 5 open); U for Kₙ (row 7) | T-C, T-SS | `pairCone_eq_Q3_of_drive_maxCone`, whose hypotheses are listed below the table. The import test is run on hH2 at Stage 1. |
| L16 | Dynamics: the full unitary group and a continuous generator | REPRESENTED-ONLY at I-1 (Main:228: the interpolation U(t) = e^{-iĤt} is chosen); U at I-3; E\|h in R-CH through K3 | T-U | `genTheory_qm_of_quantumArchitecture` (C) |
| L17 | Operational completion: the five conditions ⇔ exact Kraus instruments | E (K) given IQ (complex matrix kinematics) | T-M, T-B(op) | `exactAll_iff_physical_general` (both directions); condition (iv), full reversible control, not supplied (Main:360) |
| L18 | Born statistics across settings | T-B(op): U (#914 row 17c), or E\|h through GPT-AFF and the kinematics. T-B(sub): U | T-B(op), T-B(sub) | Main §3.1 (exponent not selected); BSM-1 (U*); BSM-2 (U*): P4's physical support ABSENT |
| L19 | Composites, Bell, Tsirelson | U (#914 row 16; the finite construction also realizes PR) | T-C | Main §3.3; posit (xiv) |
| L20 | Completion beyond a fixed finite carrier (H-∞) and observer-level lift | U (#914 rows 12 and 18; the L3 lift is underdetermined). At I-2: (A) REPRESENTED-ONLY; (B) open input **I-APPROX** (owned: APPROX-2). | T-O, T-SS | Main:570: factorization half on `main`, unboundedness E-PUB [55]. LIFT (U*): exact-contract obstruction for full product Haar at (q,α,d)=(2,1,3) with raw readout u₀. LAW-LIFT (U*): the obstruction depends on the law; no alternative law is independently justified. |

**Hypotheses of the cited kernel theorems.**
- **L14, `three_of_nativeGate`.**
  - `IsNot`: a unit z, a linear involution N preserving the ball, and N z = −z.
  - `NativeGate`: the frame relation (classical action on the corners); posFwd and posInv (G and G⁻¹ carry product states into `maxCone`); relT and relC.
  - `Entangling`.
  - The state space `eball d`, so the ball shape of T-SS is assumed, not derived.
  - The carrier `W d`, which encodes local tomography.
- **L15, `pairCone_eq_Q3_of_drive_maxCone`.**
  - hH1: products of ball states lie in K.
  - hadd and hsmul: K is a cone.
  - hmax: K ⊆ `maxCone`.
  - hH2: exact CNOT invariance.
  - hA: invariance under the rotation flow and the cyclic map.

**Named open inputs.**
- **I-FP4** (AOP-INTERFACE-2), **I-CX** (COMPLEX-PHYS) and **I-APPROX** (APPROX-2) are consumed at the standing their records reach when Stage 2 starts. If they have reached none, their links take the plan-time category above.
- **I-MIX** (MIX-PHYS, E6 MODIFICATION-NEEDED) and **I-A5** (A5-PHYS) bear on L1 only.
- **I-APPROX mapping to I-2 link categories.** The mapping uses APPROX-2's first-match labels (its PLAN §6, rev1.1 at `c89853f3f5ab0b4c2f3b60a66afffe89998c9c9d`).
  - **ROBUST-SUPPORTED, ROBUST-PROVISIONAL and ROBUST-MODULO-IQ** supply (A) and (B), with (A) counted only together with (B). Their premises are carried as members, each re-tested under this plan's §2 import test and support scale. IQ members are carried as IQ.
  - **A rate-scaling premise** (a physical constant that must shrink with ε, η(ε) → 0), admitted by APPROX-2's ROBUST-PROVISIONAL, does not meet I-2 as §1 defines it, since H's physical constants are held fixed there. It is carried as a named member, and the link holds at I-2 only modulo that member, which the label prints.
  - **ONE-DIRECTION with only (B)** leaves the link U.
    - Beside the label, the report prints a "(B)-only" result: the soundness statement, with its premises carried.
    - It states that whether any admissible realization meets the conditions is open.
    - The "(B)-only" result does not enter §4 or §8.
  - **ONE-DIRECTION with only (A)** is REPRESENTED-ONLY.
  - **Every other label** is U.
  - **PROVISIONAL-ON-INPUTS carries over** (§8). It does so in two ways:
    - a premise carried from APPROX-2 at U* stays U*, and so brings in PROVISIONAL-ON-INPUTS;
    - APPROX-2's own PROVISIONAL-ON-INPUTS carries over to the link it supplies.
  - A link reaches I-2 only with both (A) and (B).

## 4. Candidate assemblies and T_cond (fixed now)

**Closed list of assemblies.** Each assembly is a route through the links of §3 with its set of added members.

| Id | Assembly | Source of the closing theorem |
|---|---|---|
| R-MM | Σ_MM = {PK-LOC, CP-SUBS, PK-CONT, FP-1, FP-2, FP-3, FP-5} + FP-4 + NS + GPT-AFF | Masanes–Müller (E-PUB, hypotheses matched at Stage 1) |
| R-K | the K chain: DIM-1 hypotheses (L14); K2 hypotheses (L15); K∞-Drive/Trans; Kₙ; GPT-AFF | kernel (CompositeDimension, K1Bridge, EqvK2MaxCone) |
| R-CH | complex matrix kinematics + the five completion conditions; the OI⁺-min repertoire; K3 | `exactAll_iff_physical_general`; `qm_of_oiPlusMin`, `oiPlusMin_of_qm`; `genTheory_qm_of_quantumArchitecture` |
| R-TRIV | the single member "finite-dimensional complex QM holds at the observer interface", IQ by the vocabulary guard | countercontrol only (C-8); never eligible for §8 |

- **GPT-AFF** is the member "outcome probabilities are affine in states, and effects are affine functionals". It is classified under §2 at CK-2b(i).
- **NS** is the member "no-signalling between subsystems", which Masanes–Müller's framework includes (§II). It is classified at L10.
- Every assembly shares L1–L3.
- Each assembly must add an extension E at L5 (#914 F2) and a completion at L20. Those enter as H or U by §2's gap-filling rule, subject to §5's ownership rule.

**T_cond.**
- For each assembly, T_cond(R) is a minimal set of named members under which every link of R closes at the highest interface R reaches.
- "Minimal" means that no member can be removed while the existing proofs still close the route. Minimality is checked one member at a time; this is not the reduction stage.
- If several minimal sets exist, each is a variant R/v1, R/v2, …, and variants are ranked by this section like assemblies.
- The unit's T_cond is the T_cond of the strongest eligible route or variant.

**Closure.** A route closes at I-k only if every closure structure of §1 is reached at I-k. An unreached closure structure counts as a U link.

**"Strongest" (fixed before any argument).** Compare eligible routes lexicographically, in this order:
1. **Reach of interface.** Closes at I-3 > I-2 > I-1, under the closure rule. Among routes that do not close, fewer U links (including unreached closure structures) is stronger.
2. **Unsupported set.** U(R) is the set of conjuncts that are IQ, or H at ABSENT-AT-BOUND or UNDETERMINED.
   - **Strength first.** R1 is stronger than R2 at this step iff ∧U(R2) ⇒ ∧U(R1) is proved (E or E-PUB) over a named class, and a separating witness in that class satisfies ∧U(R1) and fails ∧U(R2).
   - **Count second.** If the implication is proved in both directions, fewer conjuncts is stronger.
   - **Otherwise tie.** In every other case, including incomparable or unproved comparisons, the two routes tie at this step.
3. **Physical-first.**
   - Among the H conjuncts not in U(R), fewer at PARTIAL is stronger.
   - Ties are broken by more conjuncts whose dossier carries an independent prediction or postdiction.
   - Ability to produce the target is not physical support (§A.29).
4. **Explanatory reach.**
   - More closure structures reached is stronger, not counting a structure reached only through an IQ member that names it.
   - Ties are broken by the count of consequences beyond the target, each with its location. Candidates: d=3 for the composite; derived no-signalling; a Tsirelson-type bound; the C4 hidden-memory sector (Main §3.4).
   - A consequence that is an input of the same route does not count.

Remaining ties are reported jointly. The ordering is applied once, to the Stage 2 table.

## 5. Stages and non-duplication

**Owned members (non-duplication).** Members owned by a sibling unit take that unit's outcome, or "OPEN (owned by <unit>)", which counts as U (§2). Neither the gap-filling rule nor the reduction stage acts on them, and no H is introduced at L5, L6 or L13.
- **AOP-INTERFACE-2** (PR #1682) owns:
  - FP-4 and its weakenings;
  - the OG-1 / W-CONE trade (the K1-BRIDGE relative form);
  - operation sets beyond the stated access (L5).

  Spatial no-signalling (L10, member NS) is recorded as U, lead on #914.
- **COMPLEX-PHYS** (PR #1683) owns the complex structure and H-PF (L13).
- **APPROX-2** (#1216, PR #1686) owns I-APPROX, at L20's I-2 entry: I-2 soundness (B) and the robustness of I-2 coverage (A). Its outcome enters through the mapping of §3.

**Stages.**
- **Stage 0 (CK-1).** This plan's labels, categories, criterion, rules and control expectations are committed before any classification is revised.
- **Stage 1.**
  - **CK-2a, controls.** C-1, C-2 (with C-2n), C-3, C-4, C-7 and C-8 (§7) are run and committed before any link is re-classified.
  - **CK-2b(i), dossiers.** Every member's conjuncts, dossier, import test and physical score are committed. Literature is bounded to EVIDENCE §5's list plus at most one further source per link, each confirmed first-hand before use.
  - **CK-2b(ii), link evaluation.** Every link is re-derived from the CK-2b(i) commit: its location, its category under §2, its T-* served and its interface level.
- **Stage 2 (CK-2c).** T_cond for each route and variant. The strongest eligible route is chosen by §4. The outcome is generated by §8.
- **Stage 3 (CK-3).** Reduction: §6 applied to each non-owned member of the chosen T_cond, and to the runner-up where the ordering was decided at step 2 or 3.
- **Stage 4 (CK-4).** Verdict, findings and propagation flags. No text is changed.

## 6. Assumption reduction (decision rules fixed now)

Owned members (§5) are not reduced. Each takes its unit's outcome, or OPEN (owned by <unit>). For every other member a of T_cond, in this order: IQ, then H at ABSENT-AT-BOUND, UNDETERMINED, PARTIAL and SUPPORTED. The first matching label applies.

1. **DERIVABLE.** A proof (E, E-PUB, or U* with its layer stated) of a from T_cond \ {a} together with E links. If only U* exists, the label is DERIVABLE-CANDIDATE and counts as OPEN for the outcome.
2. **ELIMINABLE.** The route closes at the same interface without a, by a proof that does not use a.
3. **WEAKENABLE.** A named a′ is strictly weaker than a: a ⇒ a′ is proved, and a separating witness shows a′ ⇏ a. The route closes with a′ in place of a. a′ then passes §2's import test and receives its own dossier.
4. **NECESSARY-RELATIVE.**
   - A countermodel satisfies T_cond \ {a} and every E link it uses, and fails the target at a named closure structure.
   - The countermodel comes from published sources, exact algebra or a kernel theorem.
   - The label is relative to the stated class and is not impossibility (Code Review Rules, "Bridge and no-go scope").
5. **OPEN.** Otherwise, with the missing step named.

Further rules:
- "The framework needs a" is never a reason for any label (§A.29).
- A label at rule 1, 2 or 3 that rests on a favourable reading is pressure-tested (PT-3) before it is entered.
- No reduction re-scores physical support.

## 7. Controls (known answers; run first)

Known answers come from published sources or records on `main`. AOP-KIN is provenance only for them.

| Id | Control | Known answer | A failure |
|---|---|---|---|
| C-1 | Standing reproduction: §2 applied to links whose standing is recorded on `main` | L3 → E (K) at I-1, not T-B(op). L17 → E (K) given IQ complex matrix kinematics. L5 at bare access → kernel negatives (phase ceiling on every nonempty carrier; dense ceiling and verdict on `Fin 2`), and no route closes L5 without an extension E. L14 → E\|h, with h including `W d`, `eball d` and `maxCone`. L16 at I-1 → REPRESENTED-ONLY. | voids the outcome |
| C-2 | Import detection, positive | X1 "complex matrix kinematics taken as given" → IQ. X2 the Q_fb Born dictionary p=\|U\|² used for T-B(op) → IQ. X3 FP-4 → H at physical ABSENT-AT-BOUND; not IQ (satisfied by the classical bit and by boxworld). X4 a hypothesis "the extension supplies all Kraus instruments" → IQ. X5 "composites are the Hilbert tensor product" → IQ. | voids the outcome |
| C-2n | Import detection, negative | FP-1 (mixing; satisfied by classical and boxworld theories) → not IQ. Posit (xvi), composition of the update → not IQ. PK-LOC → not IQ. | voids the outcome |
| C-3 | Countermodel panel, cells from published sources or exact algebra | Classical bit: locally tomographic (Barrett); fails continuous reversible transitivity (Hardy). Boxworld: locally tomographic (Barrett); no entangling reversible dynamics (Gross et al.). Real QM: not locally tomographic (Hardy–Wootters). Quaternionic QM: no locally tomographic composite, with the source confirmed first-hand at Stage 1, or else the cell is unmarked and unused. D×D: transitive on pure states, not boundary transitive (exact algebra, re-derived). PR box: realized by the finite construction (Main §3.3; #914 row 16), so no-signalling does not select Tsirelson's bound. A T_cond claimed to select QM at a structure must exclude every panel member failing that structure. | removes the affected assembly; voids the outcome if that assembly would rank strongest |
| C-4 | Representation is not derivation | The ε-gluing realization (density register in the hidden sector; Main:576, :594), I-2 coverage (A) alone, and the Q_fb construction reproduce quantum statistics. Each is classified REPRESENTED-ONLY and closes no closure structure. | voids the outcome |
| C-7 | Assembly control | R-CH has at least one IQ member (complex matrix kinematics; Main:364, :574). R-CH reaches T-B(op) only through IQ, because Kraus probabilities are defined by the trace. R-MM has FP-4 at H ABSENT-AT-BOUND or I-FP4, by the import test applied to Masanes–Müller's stated motivation for Requirement 5. | voids the outcome |
| C-8 | R-TRIV countercontrol | R-TRIV ranks below every closing route whose unsupported set is strictly weaker (§4 step 2), and reaches no closure structure for §4 step 4. | voids the outcome |

**Failure handling.** A failed known answer is first checked against its source.
- If the plan's expected value is wrong, the failure is a plan defect. It is disclosed, and it still has the effect stated in the table (§A.41).
- No expected value is amended after Stage 1 starts.

## 8. Outcome labels (first match, generated from the Stage 2 table)

R-TRIV is never eligible. Rules 3–5 apply §4's closure rule. OPEN counts as U (§2).

1. **VOID.** A control whose failure voids the outcome failed, or CK-1 was not committed before Stage 1.
2. **CIRCULAR.** Pressure test PT-1 or PT-2 fires on a load-bearing link or member that is not classified IQ or REPRESENTED-ONLY.
3. **CONDITIONAL-RECONSTRUCTION-CLOSES.** The strongest route closes at I-3, and every link is E, E-PUB or H: no IQ, no U, no U*, no REPRESENTED-ONLY, no OPEN. The label prints, in this order:
   - under its own heading "Unsupported set U(R)", the conjuncts at ABSENT-AT-BOUND or UNDETERMINED;
   - T_cond, with each H's three support levels;
   - the E-PUB conditions, separately.
4. **CLOSES-MODULO-IMPORTED-QM.** The strongest route closes at I-3, every link is E, E-PUB, H or IQ, and at least one is IQ. The label prints the IQ members and their status as open inputs (I-FP4, I-CX) where these apply.
5. **CLOSES-AT-LOWER-INTERFACE.** Rules 3–4 fail at I-3 but hold at I-2 or I-1.
   - The label prints the level, and for each route the first U link or unreached closure structure at I-3.
   - A claim at I-2 needs both (A) and (B), stable as §1 requires.
6. **GAP.** Otherwise. The label prints the U links and unreached closure structures for each route, in chain order. It separates physical gaps (fillable by a future H, owned links excepted) from mathematical gaps.

Further rules:
- **PROVISIONAL-ON-INPUTS** is appended to any label whose deciding link rests on a U*, or on an input record not on `main`.
- Every label prints the following beside it:
  - the reached status of T-B(op) and of T-B(sub);
  - the REPRESENTED-ONLY links, the E-PUB theorems used, and the owned members with their status;
  - the "(B)-only" result of §3, where APPROX-2 returns one;
  - the outcomes of the reduction stage.
- **Reporting rule (§A.34).** Any equivalence the report displays names a kernel or published witness for each direction.
  - Examples: `exactAll_iff_physical_general` (necessity `physical_of_exactAll`, sufficiency `exactAll_of_physical_general`); `finite_horizon_equivalence` (`S_imp_D`, `D_imp_Qfb`, `Qfb_imp_S`); `oiPlusMin_of_qm` / `qm_of_oiPlusMin`.
  - Where only one direction is proved, the display states only that direction.
- The label is generated from the measurements; no expected outcome is stated here.

## 9. Pressure tests and circularity flags (§A.31)

- **PT-1 Target quoting.** The import test is run on each member's statement *and* on its motivation (C-2).
- **PT-2 Representing vs deriving.** "Representing quantum statistics is not deriving them" (AGENTS.md §A.29).
  - The following are representations: the permutation unitary of L3, the Q_fb Born dictionary, the chosen interpolation of L16, the gluing density register, and I-2 coverage without soundness.
  - A link closed only by exhibiting a representation is REPRESENTED-ONLY.
  - An operation that the corpus can represent is not thereby sourced (FI-1; `obsTheory_rule_independent`).
  - Quantum rules are not inserted to fill a failed derivation. Such a failure is a finding.
- **PT-3 Favourable branch.** Any classification above U that rests on an off-`main` record, or on a favourable reading of a record, is re-read at its source's stated standing. If the source says "awaiting review", the link is U*.
- **PT-5 Hidden import through the framework.** The GPT framework takes probabilities as affine in states and effects as affine functionals. That content is the named member GPT-AFF.
  - The report states whether T-B(op) follows from GPT-AFF together with the kinematics.
  - T-B(sub) (BSM-1, BSM-2) is reported separately.
- **PT-8 Upstream premises.**
  - Composition (L9) reads site factorization (viii) and A5 (vii) upstream.
  - The field route through COMPLEX-CARRIER-1 rests on the lift and A5.
  - These dependencies are carried as named members, not hidden.
- **PT-9 Self-justified hypotheses.** An introduced H whose only support is that it closes this chain is scored ABSENT-AT-BOUND (§A.29).

Assumption-watch markers found here are recorded for cross-propagation (§A.31). They are not local fixes.

## 10. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint that measures it |
|---|---|
| Categories, criterion, reduction rules, outcome labels and control expectations fixed before construction | CK-1: the coordinator commits this plan's accepted text, and Stage 1 starts from that commit |
| Controls evaluated before any link is re-classified | CK-2a: control table committed before any dossier or link table |
| Conjuncts, dossiers, import tests and physical scores fixed before the links they serve are evaluated | CK-2b(i): committed before CK-2b(ii) |
| Links evaluated from the frozen dossiers | CK-2b(ii): a diff that touches no CK-2b(i) entry |
| Strongest route chosen by §4 only | CK-2c: assembly table, with the comparison step that decided each pair, committed before reduction |
| Reduction uses §6 only, leaves owned members to their units, and does not re-score support | CK-3: committed after CK-2c, as a diff that touches no CK-2 label |
| No input upgraded | Each checkpoint's input table lists the standing of every input at commit time |
| Verdict generated from the tables | CK-4: verdict line, with the rule that fired and the inputs that rule used |

Each checkpoint is a separate commit, pushed before the next stage begins. A missing checkpoint is disclosed. If it is CK-1, rule 1 of §8 applies.

## 11. Proportionality, writer, review and limits

- **Paper-only.** Corpus and kernel reading, published sources within the bound, and derivations on paper. No computation, enumeration, Lean build, manuscript, census or Issue edit. No premise adopted.
- **Writer.** Designated by the owner at execution approval.
- **Reviews.**
  - One independent non-author plan review before execution.
  - One independent non-author result review, with a delta check if needed.
  - Nothing beyond these.
- **Budget.** One execution pass and one revision. If construction exceeds that, the unit stops at the furthest checkpoint and reports.
- **Stop conditions.**
  - Any provenance anomaly (§A.26).
  - A sibling result review that reverses an input this unit's deciding link uses.
  - A step outside the paper-only scope, or into an owned member's scope.

## 12. Owner questions

- **Q-O1.** #1211's planning block reads "blocked", with unit 2 deferred. Default: BRIDGE-2 is a new unit under #1211, and the unit-2 deferral is unchanged. The planning-status update is the owner's.
- **Q-O3.** The sibling inputs are off `main` and awaiting or completing result review. Default: execute with them at U*, with PROVISIONAL-ON-INPUTS. The alternative is to wait for their reviews.

## 13. What this plan does not do

- It does not decide FP-4, the complex structure, the Born exponent, A5, site factorization or I-2 robustness.
- It does not edit any manuscript or Issue.
- It does not promote any record off `main`.
- It does not present a conditional reconstruction as emergence from bare OI (#1169 Purpose item 4).
