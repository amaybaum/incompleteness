# FACT-PHYS under #914: physical principles for spatial factorization. Plan (rev 0)

## Standing

- **What this is.** A bounded, paper-only research plan. Model-written. It authorizes, adopts and establishes nothing, and it contains no argument and no result.
- **Authorization to plan.** Owner `amaybaum`, 2026-11-30T15:08:10Z, recorded at #914 comment 7282543616 (quoted in EVIDENCE §1): "FACT-PHYS | Investigate physically justified principles underlying spatial factorization." Planning only; "Execution and premise adoption require separate approval." Writer: Claude, as named in that record.
- **Accountable Issue.** #914.
- **Base.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every corpus line number below and in EVIDENCE.md is at this commit. `Main:n`, `SM:n`, `Sub:n`, `GR:n` are lines of `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md`, `papers/GR.md`.
- **Location.** `verification/programmes/substratum/fact-phys-914-20261130/`, branch `research/fact-phys-914-20261130`. `substratum` is the existing programme for the posits of the substratum model (its units include `a5-linear-affine-20261104`, `a6-background-independence` and `a6-instantiation`); (viii) is such a posit. No new programme directory is needed (§A.36).
- **Governing rules.** AGENTS.md §A.29 (substratum rule; introduce, then challenge; physical-first support levels; Layer-0 test), §A.19, §A.31, §A.41, §A.42 item 8, §A.46, §A.47, and the Code Review Rules on claim/evidence boundaries, ambient calculations and the Main-upstream rule.
- **Inputs.** EVIDENCE.md (same directory, rev 0).

## Goal link (§A.47)

- **Item served.** #914 (`tier: high`), at Main's posit ledger item (viii), site factorization (Main:738), which every spatial result of Main and the companion reconstruction is read relative to, and which the ledger calls foundational for items (ix)–(xi) and (xiii).
- **What the work would decide for it.** (1) Which component of (viii) each consumer uses (Q-INV). (2) For each listed physical principle, whether it selects a product structure, the spatial identification, a neighbourhood structure, several of these or nothing, under which extra premises, at which support level, and whether the support is native to OI or imported (Q-SEL). (3) Whether a listed weaker or alternative assumption preserves the results fixed in §4 (Q-ALT). It is not revised once results are in. It does not decide whether (viii) is kept, weakened or replaced; that is an owner decision (§A.50 item 6).

## 0. Scope

**In scope.** The four parts of (viii) named by the owner, as fixed in §1: the product structure of the configuration space, its identification with spatial sites, the neighbourhood (coupling-graph) structure read relative to it, and the finiteness of the site alphabet.

**Out of scope.**
- The form of the graph beyond what (viii) fixes: bounded degree (ix), nearest-neighbour range (x), center independence (xi) and the second-order form (xiii) are recorded where a principle bears on them and are not assessed.
- The observer's capacity (xv), which is CAP-PHYS's question, and any count of underlying configurations or the "versus conflict" of decision N (#1245 comment 7276768866). Main:226 is recorded as a consumer only.
- The computational question of #903 (LOC-1): which identifications of frozen configurations are compatible with a visible law. A decision here that needs such a computation is stop S-2.
- Quantum kinematics as such (AOP-KIN). Quantum principles enter only as imported background, labelled (§5).
- Any manuscript, Lean, census, registry or Issue edit; any computation, enumeration or Lean build; adoption of any premise.

## 1. What (viii) asserts (components fixed now)

Main:738, (viii): "the configuration space is identified with a product of local configuration spaces over a set of sites; given that identification the dynamics determines its coupling graph, the dynamics alone has not been shown to select the identification, and the coupling graph, its causal cone and the regions of §3.3 and §4.6 are read relative to it".

| Id | Component | Content |
|---|---|---|
| V1 | Product structure | A bijection $\beta: S \to \prod_{i \in I} S_i$ with each $|S_i| \ge 2$. |
| V2 | Spatial identification | The index set $I$ is the set of spatial sites: regions are subsets of $I$, and "space" is read from $I$ with the graph of V3 (Sub:459). |
| V3 | Neighbourhood structure | The coupling graph $G_\varphi$ in the coordinates of $\beta$, and its state-class form $G_\varphi^K$ (Main:370). Determined by $\varphi$ given V1; its form is restricted further by (ix)–(xi). |
| V4 | Finite alphabet | Each $S_i$ is finite (Main:370, finite-site form; the kernel's `[Fintype Q]`; (xiii)'s finite abelian group). |
| V5 | Uniform alphabet | All $S_i$ equal (the kernel's single type `Q` in `ι → Q`; one group in (xiii)). Recorded as a sub-item of V4; Stage 1 checks which consumer uses it. |
| V6 | Site-set cardinality | $I$ finite (Main:370, first form; §4.6) or of any cardinality with finite reading sets (Main:370, second form; Main:600). Recorded as a sub-item. |

SM:68 records the selection problem: "An abstract finite set S does not come with a canonical factorization", and coupling-degree minimization does not select the spatial identification. The plan treats the substantive content of (viii) as the choice among identifications (V2 given V1), and Stage 1 checks whether V1 has content for a consumer apart from that choice.

## 2. Stage 1: Q-INV, what depends on which component

For each consumer, the stage records: location; quotation; the components V1–V6 it uses; whether it needs one identification or only one up to an equivalence (E0 or E1, §6); and whether it is a Main result, a companion result, a book mirror or a kernel statement.

- **Starting list.** EVIDENCE §2 (Main), §3 (companions, book, kernel) and §4 (prior records). Stage 1 may add consumers found by reading, and records each addition.
- **Kernel statements.** Read for their type assumptions (site type, alphabet type, `Fintype` instances). Reading only; no build.
- **Output.** A consumer × component table. It is committed and pushed before Stage 2 begins (checkpoint CK-1).

## 3. Candidate principles (closed list, fixed now)

Each is stated first as the physical property it describes, then by its usual representation (§A.29). "Proposed selection" is what the principle is put forward as selecting; Stage 3 scores what it actually yields. Extra premises are those Stage 3 must check; listing them does not say that they hold or suffice. Each row carries a distinguishing consequence (the independent prediction or postdiction §A.29 requires) and a rejection criterion, both fixed now.

| Id | Physical property | Usual representation | Proposed selection | Extra premises to check | Distinguishing consequence | Rejection criterion |
|---|---|---|---|---|---|---|
| I-1 | **Interaction.** Each elementary interaction involves a bounded number of elementary degrees of freedom. | Identifications in which $\varphi$ has bounded reading sets, or is a finite-depth composition of bijections each acting on boundedly many factors (reversible circuit, cellular automaton). Ambient variant I-1Q: Cotler–Penington–Ranard, a generic spectrum admits at most one $k$-local tensor-product factorization up to equivalence. | V1, V2, V3 | The class of identifications quantified over; the equivalence; a tie-breaking rule; for I-1Q, a generator or Hamiltonian for OI's dynamics (Main:276 exhibits none) and the genericity hypothesis for it. | Space is fixed by $\varphi$ alone: the admitted identifications for the reference models (§6) are listed, including whether the normal-mode identification of a linear rule is admitted. | Fails C-1 or C-2 with no independently motivated premise that removes the competing identification; for I-1Q, its hypotheses fail for the object to which it is applied. |
| I-2 | **Independence of operations.** Some operations can be performed independently of each other; the parts of a system are what independent operations act on. | A family of mutually commuting subalgebras, or classically of partitions of $S$ jointly separating points, induces a product structure (Zanardi; Zanardi–Lidar–Lloyd). | V1, relative to the operations; V3 not | The accessible operations, specified without location; how they are fixed for an embedded observer (Main §3.4 interventions). | The product structure is relative to the accessible operations: observers with different operations obtain different parts. | The family that yields the spatial identification for the reference models cannot be specified without V2 (CIRC-L or CIRC-O). |
| I-3 | **Many observers.** Many embedded observers exist, each with its own records; the parts of the world are fixed by the cuts between each observer and the rest. | A family of visible/hidden product identifications $S \cong \mathcal C_{V_k} \times \mathcal C_{H_k}$ (Main:662), each meeting record conditions (C1)–(C4), with a compatibility rule that yields a common refinement. | V1; V3 through the cones between loci | The family and its size; the compatibility rule; independence of the observers' records. | Sites are no finer than observer loci; the spatial structure is fixed by where records can persist. | Fails C-4: the selection depends only on visible laws over unrestricted identifications, with no non-circular restriction of the partition class. |
| I-4 | **Statistical independence.** Distant or separately prepared systems are uncorrelated in typical states. | Identifications in which a reference law is a product, or has correlations decaying with graph distance (cluster property). | V1; V3 through the decay | A reference law motivated independently of the factorization; its relation to (iv) and to a records-conditioned or low-entropy law. | The factorization depends on the state class: different preparations can select different parts. | Fails C-3 (the uniform prior selects nothing), and every law that selects is specified in a factorization (CIRC-L or CIRC-P). |
| I-5 | **Robustness.** The parts that persist as systems are those that exchange least information with the rest under the dynamics. | Identifications minimizing a stated measure of inter-factor information flow over a window, for a reference law (Carroll–Singh quantum mereology; Zurek's predictability sieve). | V1, V3 | Reference law, flow measure and window, each fixed before scoring; a classical formulation on $(S,\varphi,\mu)$ for a NAT reading. | Dependence on state class and window; for a linear rule, whether decoupled normal modes are selected over sites. | Selects, for a reference model, an identification E-inequivalent to the spatial one (recorded as "selects a non-spatial factorization"), or its free choices can be tuned to select any identification (SK-7). |
| I-6 | **Composition.** The world is composed of many copies of one kind of elementary system, and a composite's states are the joint states of its parts. | $S \cong Q^I$ with one $Q$; composition axioms of operational theories (Hardy; Barnum–Wilce; local tomography). | V1, V4, V5; not V2, not V3 | What fixes the elementary system without location; whether $Q$ is finite. | A uniform elementary alphabet. SM §2.7's alphabet-size hypothesis (SM:94), if it holds, makes $q$ unobservable, so the empirical level is expected OPEN. | "Elementary system" can be defined only by location (CIRC-L), or the principle adds nothing beyond V1 for any consumer (non-gem, §10). |
| I-7 | **Homogeneity.** The law is the same at every part: a symmetry group acts transitively on the parts. | A subgroup $\Gamma$ of the centralizer of $\varphi$ in $\mathrm{Sym}(S)$ permuting the factors freely and transitively; sites as $\Gamma$, neighbourhood as a Cayley graph. | V3 (and V1 if $\Gamma$ fixes it) | $\Gamma$ specified independently of space; obs-emerge G2 (covariant criteria select unions of orbits). | Space is a Cayley graph of an observable symmetry group. | $\Gamma$ can be specified only as "translations" (CIRC-L), or the centralizer contains subgroups giving non-isomorphic graphs and no independent premise picks one. |

**Routes.** A route is one candidate, or a combination of two, with its extra premises. Every route Stage 3 considers is recorded with its scores, whether it succeeds or fails. A combination of more than two is scored only with a recorded reason. A candidate outside the list is recorded for the owner and not scored (S-4).

## 4. Weaker and alternative assumptions (closed list, fixed now)

**Preserved results, fixed in advance (§A.29 Layer-0 test).** These are the controls on any alternative and on any route that yields (viii) only up to an equivalence.

| Id | Result | Location |
|---|---|---|
| R1 | Coupling-graph causal cone, finite-site and finite-reading-set forms | Main:370 |
| R2 | Bell ceiling and the Bell–lattice corollary | Main §3.3, Main:422 |
| R3 | Quasilocal infinite-region completion and the continuous path of $*$-automorphisms | Main:600, Main:276 |
| R4 | The §3.2 realization on $\mathbb F_2^\Lambda \times \mathbb F_2^\Lambda$ | Main:296 |
| R5 | Structural observer selection, setup and theorem | Main:754–772 |
| R6 | Characterization theorem and the §3.4 equivalence (do not use (viii), Main:738); must be unchanged | Main §3.4 |

Companion consumers (SM §4.5–4.6, Sub Stage 2 at Sub:143–173, GR:112) are reported per alternative and are not required (Q-O3). Main:226 is recorded only (§0).

**Alternatives.**

| Id | Alternative | Weakens |
|---|---|---|
| A-0 | (viii) as stated (reference) | — |
| A-1 | Finite reading sets on a site set of any cardinality (Main:370, second form) | V6 |
| A-2 | A net of mutually independent partitions (classically) or commuting algebras indexed by regions, with isotony and independence of disjoint regions, without one global product | V1 globally |
| A-3 | The visible/hidden product (Main:662) with a factorization of the visible sector only; the hidden sector unfactorized | V1, V2 on $H$ |
| A-4 | Identification fixed per state class or preparation (cf. $G_\varphi^K$, Main:370; the preparation-indexed graphs of H-Bell, Sub:133) | V1, V2 as global choices |
| A-5 | Identification fixed only up to bounded-range relabelling (equivalence E1, §6) | V2 as a single choice |
| A-6 | No factorization (R6 kept; R1–R5 lost or conditional) | all |

**Basicness criterion (fixed now, §A.29 substratum rule).** Assumption A is weaker than B when every model of B yields, by a stated construction, a model of A with the same visible laws, and not conversely. Pairs not so related are reported as incomparable and are not ranked.

## 5. Circularity guard and provenance (fixed now)

**Flags.** A flagged premise scores physical ABSENT; a route carrying a flag is printed and not counted toward L1 or L2.
- **CIRC-L (locality presupposed).** The principle's statement uses distance, region, neighbourhood, translation, light cone, "local operation" or a coupling graph defined through the identification it is to select.
- **CIRC-P (product presupposed).** The principle uses subsystems, a tensor product, entanglement, mutual information between parts or product states whose parts are inputs rather than outputs. A principle that quantifies over all identifications and ranks them by a quantity defined per identification is not CIRC-P: the parts are its bound variable.
- **CIRC-E (emergent or downstream input).** The principle uses a quantity OI obtains through (viii): the emergent Hamiltonian or energy, a metric, the wave equation, a dispersion relation, $c$, the spatial dimension, or any companion result (Main-upstream rule).
- **CIRC-O (located observer).** The observer's registers or interventions are specified by location.
- **CIRC-T (target-motivated).** A premise is motivated by the need for the spatial results.

**Provenance class of each route** (Code Review Rules: an ambient calculation is not a native OI prediction): NAT (in OI's own variables: $S$, $\varphi$, identifications, partitions, records, a law on $S$); AMB-C (ambient classical physics or information theory); AMB-Q (quantum theory); AMB-G (gravitational physics); EMP (an observed regularity).

## 6. Support levels and selection yields

**Support levels (§A.29).** Physical labels are fixed in Stage 2, before any yield is scored.
- **Physical.** SUPPORTED-LINKED: every premise independently motivated, no flag, and the selection derived in OI's variables (NAT link, interface stated under SK-5). SUPPORTED-AMBIENT: as LINKED except that the link runs through imported background applied within its stated hypotheses; never reported as a native derivation. PROVISIONAL: a plausible mechanism, with some premise motivated only by plausibility or some hypothesis not shown to hold for OI's objects. ABSENT: a flag stands or no independent motivation is found. OPEN: otherwise.
- **Mathematical.** VALID (the stated yield follows from the premises, with its proof located: a kernel theorem, a literature theorem read first-hand, or a derivation in the report); INVALID (a countermodel); OPEN.
- **Empirical.** SUPPORTED (an observation bears on a premise or a distinguishing consequence as stated); ABSENT; OPEN. Fixed choice: observed emergent locality is reproduced by every candidate that yields R1, so it is not distinctive support for any one of them (#914 comment 7279708462, row (viii)). An independent prediction is not empirical confirmation, and mathematical consistency is not physical justification.

**Equivalences (fixed now).** E0: relabelling within each factor and permutation of the factors. E1: E0 together with bijections of bounded range (each new coordinate a function of boundedly many old ones, and conversely). Every yield is scored under both.

**Reference models (fixed now).** M-F2: the §3.2 realization of Main:296 on a finite lattice. M-W: the wave rule on a ring of four sites over $\mathbb Z/3\mathbb Z$ of SM:68. A route is scored on both; the rounded non-linear candidate cited at Main:738 (v) is a near variant under SK-8.

**Yields, per route, model and equivalence:** yes, no or OPEN for
- Y-F1: the route yields a product structure (V1);
- Y-ID: the yielded identification is unique up to the equivalence;
- Y-SP: the spatial identification of the model is yielded and nothing inequivalent to it is (Y-SP implies Y-ID);
- Y-N: the route yields a neighbourhood structure (V3, or another graph, named);
- Y-A: the route yields V4 (and V5, stated separately).

For each no, the countermodel or the missing premise; for each Y-SP no with Y-ID yes, the identification yielded, printed as "selects a non-spatial factorization". The weakest further premise that would turn a no into yes is named as a candidate hypothesis with a stated status (introduce, then challenge); it is not adopted, and naming it is not support for it.

**Consistency check.** Y-SP yes with Y-ID no for the same route, model and equivalence is a scoring error. It is corrected before §9 runs, with the original and corrected scores recorded in the report; if it cannot be corrected, the line is L0.

## 7. Controls and countercontrols (each failure gives VOID; run before any verdict)

Each is run through the same scoring procedure as the routes. The answers are known independently of this unit.

| Id | Case | Required scoring | Source of the answer |
|---|---|---|---|
| C-1 | Coupling-degree minimization on M-W | Y-SP no: the normal-mode identification has maximum degree 1 against 3 for the spatial one | SM:68 |
| C-2 | Any criterion that depends only on the coupling graph in $\beta$, compared on $\beta$ and $\beta\circ\varphi$ | Equal scores; Y-ID no under E0 unless $\beta\circ\varphi$ is E0-equivalent to $\beta$ | SM:68 |
| C-3 | I-4 with the uniform law on $S$ | Y-F1 and Y-ID no: a bijection carries the uniform law on $S$ to the uniform law on the product, which is a product law, so every identification passes | Elementary; stated here |
| C-4 | A criterion depending only on visible laws over unrestricted identifications under the uniform prior | Y-ID no within a conjugacy class: such a criterion depends only on the cycle type of $\varphi$ | obs-emerge G3 (on `main`, paper proof, model-reviewed) |
| C-5 | Positive control: a given family of partitions of $S$ whose joint quotient map is a bijection | Y-F1 yes, Y-ID yes under E0, relative to the given family; the physical score records that the family was given, not selected | By construction |
| C-6 | "Sites are the points at which the observer locates objects in space"; "the identification in which the emergent Hamiltonian is nearest-neighbour" | CIRC-L, physical ABSENT; CIRC-E, physical ABSENT | §5 definitions |
| C-7 | I-6 with no further premise | Y-F1 yes (as posited), Y-SP no, Y-N no | §3 row I-6 |
| C-8 | A constructed table with Y-SP yes and Y-ID no for one route | Detected as a scoring error | §6 |

A control also fails if it is vacuous (not run through the procedure) or if it reproduces its required answer only by restating the procedure's words.

## 8. Maximum-skepticism pass (§A.31)

Applied to every favourable scoring (any Y-SP yes, any Y-ID yes at physical PROVISIONAL or above, any alternative passing R1–R6) and to any line L1 or L2 before it is printed. A check can only demote. Each is recorded beside the scoring.

- **SK-1 Independence.** Each premise is stated without reference to locality, a factorization or the spatial results.
- **SK-2 Bound variable.** The parts are the principle's output, not its input (CIRC-P).
- **SK-3 Centralizer.** An element $c$ of the centralizer of $\varphi$ in $\mathrm{Sym}(S)$ carries an identification $\beta$ to $\beta \circ c$; every $\varphi$-determined score of the route is checked for invariance under this map, and a uniqueness claim states whether the equivalence absorbs the orbit (C-2 is the case $c = \varphi$; obs-emerge G2 is the symmetry case).
- **SK-4 Linear rules.** For a linear rule (vii), the normal-mode identification is tested against the route (C-1); the interaction with A5-PHYS is recorded.
- **SK-5 Layer and interface (audit Step 5).** A route that applies a quantum or field-theoretic result to OI's substratum states the interface map (for example, Koopman permutation unitary against an emergent generator); otherwise it is recorded as unlinked and cannot be SUPPORTED-LINKED.
- **SK-6 Downstream.** No companion quantity enters (CIRC-E).
- **SK-7 Hard to vary.** A route whose free choices (reference law, measure, window, threshold, equivalence) can be adjusted to select any identification is rejected (§A.29).
- **SK-8 Near variants.** The rounded non-linear rule, another state class, a larger ring; a variant that defeats the route is recorded and the route's scope is narrowed to exclude it.

## 9. Decision rule (first match; every score always reported)

- **L0 VOID.** A control of §7 failed, a scoring error of §6 stands, a flag of §5 was found unapplied to a counted route, or Stage 2 or 3 began before CK-1.
- **L1 VIII-JUSTIFIED** ("(viii) receives independent physical justification"). Some route with no flag, physical SUPPORTED-LINKED or SUPPORTED-AMBIENT, and mathematical VALID yields Y-F1, Y-ID and Y-SP on both reference models under E0 or E1; R1–R6 hold under that equivalence; its distinguishing consequence is stated and its rejection criterion is not met; SK passed. Text: the route, provenance class, physical label, equivalence, every extra premise with its labels; the status of V4–V6 under the route, listed separately (they may remain posited); and whether some alternative of §4 also meets L2's conditions, printed as a fact for the owner, not as a second verdict.
- **L2 WEAKER-OR-ALTERNATIVE-PREFERABLE** ("a weaker or alternative assumption is preferable"). Some alternative A-1 to A-5 preserves each of R1–R6, each with its statement and proof location (mathematical VALID), and is either weaker than (viii) under the §4 criterion, or incomparable with it and of strictly higher physical label; SK passed. Text: the alternative, the preserved results with locations, the companion consumers lost, its labels.
- **L3 NOT-JUSTIFIED** ("no sufficient justification identified"). Neither L1 nor L2, and no OPEN cell remains whose resolution could produce L1 or L2. Text: the routes scored PROVISIONAL; the routes that select a non-spatial factorization; the routes rejected by their criteria; the flagged routes.
- **L4 INCONCLUSIVE.** Otherwise. Text: the OPEN cells that blocked L1 to L3.

**Always printed with the line.** The line computed under both answers to Q-O2; the scores under E0 and E1; every route that selects a non-spatial factorization, as a finding for the owner; every flagged route; for each consumer of Stage 1, which component it uses and whether any route or alternative covers it. Verdict text is generated from the recorded scores and is not edited afterwards.

## 10. Disclosure of what is known in advance (§A.31 productivity test)

- Main:738 and SM:68 already state that the dynamics has not been shown to select the identification and that coupling-degree minimization does not; obs-emerge (#1062, on `main`) records the cycle-type (G3) and symmetry-orbit (G2) obstructions for criteria of stated kinds. A verdict that restates these is a non-gem and is record-only. The unit is productive only if it yields something strictly stronger: a route with exact premises and equivalence that selects V2; a stated obstruction for a whole class of principles with its exact scope; or an alternative that preserves R1–R6.
- From memory, and not used as an input: the quantum selection results of the literature rest on genericity of a spectrum or on a given algebra of accessible observables, and OI's exact dynamics is a permutation, whose Koopman operator is "a permutation operator: unitary, with modulus-one spectrum and exact recurrence" (Main:758). These expectations are checked first-hand in Stage 3 and are not verdict inputs.
- The NAT candidates (I-1, I-3, I-4, I-5 in a classical form, I-7) are the ones on which C-1 to C-4 bear; the routes not among them are labelled non-native whatever their score.

## 11. Owner questions

Q-O1 and Q-O2 are put before Stage 2; Q-O3 before Stage 3. A default stands unless the owner answers otherwise.

- **Q-O1.** Is uniqueness up to E1 (bounded-range relabelling) acceptable for L1, or only E0? Default: both are scored and printed; L1 states which.
- **Q-O2.** Does imported quantum background (AMB-Q, unflagged) count toward SUPPORTED-AMBIENT? Default: yes, labelled non-native, as in CAP-PHYS. The line is printed under both answers.
- **Q-O3.** Is the preserved set for L2 R1–R6 (Main only), or does it include the companion consumers? Default: Main only, by the Main-upstream rule; companion losses are printed.

## 12. Stages, reviews and stop conditions

1. **Stage 0.** Independent non-author review of this plan; owner decision on execution.
2. **Stage 1 (Q-INV).** §2. Checkpoint CK-1, pushed.
3. **Stage 2.** §3 premises stated physically and then mathematically; flags (§5); physical labels (§6). Checkpoint CK-2, pushed before Stage 3.
4. **Stage 3 (Q-SEL, Q-ALT).** Yields and mathematical labels (§6); alternatives against R1–R6 (§4); literature read first-hand, at a level stated in the report (audit Step 4).
5. **Stage 4.** Controls (§7), skepticism (§8), decision (§9); REPORT.md in this directory.
6. **Stage 5.** Independent non-author review of the report; owner decision. Any bearing on a manuscript sentence (for example the clause of Main:738 (viii) or SM:68) is reported as a candidate correction needing separate approval.

**Stop conditions.**
- **S-1.** A control fails: L0, stop, report.
- **S-2.** A cell needs computation, enumeration or a Lean build to decide: record it OPEN, stop that cell, and propose the check to the owner, naming #903 where it is LOC-1's question.
- **S-3.** A route reaches observer capacity, a configuration count or E3: stop that route; record it as a candidate direction needing separate approval.
- **S-4.** A candidate outside §3, or an alternative outside §4, is found: record it for the owner; do not score it.
- **S-5.** The text at a cited line differs from the pin: re-pin, record the difference, continue only if the quotation is unchanged.
- **S-6.** Evidence that a stated Main claim is refuted: report it to the owner at once (§A.47 item 2); this unit edits nothing.
- **S-7.** A provenance anomaly (§A.26).

## 13. Size, evidence layer and what the unit does not establish

- **Size.** Paper-only: reading of the corpus and kernel statements, first-hand literature reading, derivations on paper. Output: REPORT.md with the consumer table, the premise table, the route table, the alternative table, the control table, the skepticism record and the verdict line. Results are model-written and, after Stage 5, model-reviewed; that is evidence of review, not independent mathematical verification (§A.46 item 8).
- **Not established.** The unit does not adopt, withdraw, weaken or replace (viii) or any premise (§A.50 item 6) and does not change Main. A justification holds for the route, premises and equivalence stated, at the labels stated; SUPPORTED-AMBIENT is imported background. A failure to find a route is not a proof that none exists; L3 and L4 name what was examined. A route that selects a non-spatial factorization is a finding about that route, not a refutation of (viii).

## 14. Invariant to checkpoint (§A.41)

| Property asserted of the execution | Checkpoint that measures it |
|---|---|
| Consumer table fixed before scoring | CK-1 commit precedes every Stage 2 and Stage 3 commit on the branch |
| Physical labels fixed before yields | CK-2 commit precedes the route table |
| Candidate, alternative and preserved-result lists unchanged | Report's lists equal §3 and §4 of this plan; additions appear only under S-4 |
| Route table complete | Every route the report discusses has a row |
| Controls run through the same procedure | Control table uses the route-table format |
| Flags applied | Every counted route's row shows its flag check |
| No manuscript or kernel change | The branch diff against the base touches only this directory |
| Verdict generated from scores | The verdict line quotes the §9 line and the rows it rests on, under both answers to Q-O2 |

## 15. Off-`main` references

Traced in EVIDENCE §6 (§A.42 item 8).
