# COMP-IFACE-1 under OI-COMP-1 (#1220): evidence review for the plan (rev 3)

**Standing.** This is the evidence review beside `PLAN.md`. It is paper-only, it makes no argument and it runs no computation. It records what the plan may cite, where each source is, and how strongly that source supports what it says. It is a drafting-agent record. Nothing in it is established on `main` (§A.46 item 1).

**Revision.** Rev 1 answered the plan review of rev 0 at `202617db` (R1–R9, nits 1–7), with changes in E1, E3.1, E3.3, E3.4, E3.6, E5.2, E7 and E8, plus the new E3.8. Rev 2 answers the delta check of rev 1 at `6e3ebd77`. Its evidence changes are E3.1 (the scope of the rounded rule) and the new finding F8. Rev 3, the owner-approved minimal revision answering the delta check of rev 2 at `615368ed`, changes no evidence. `RESPONSE.md` maps each item.

- **Pin.** `main` = `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Every `file:line` below is read at this pin. The execution re-pins to its own drafting snapshot and records any difference in a cited passage.
- **Read method.** Read-only. Repository content was read with `git show` and `git grep`, and GitHub content through the REST API, on 2026-11-30.
- **Labels.**
  - [K]: a kernel theorem on `main`. Only its statement was read here. Its proof is kernel-checked.
  - [P-main]: manuscript text on `main`.
  - [R-main]: a research record on `main`, with the review standing that the record itself gives.
  - [OFF]: content that is not on `main` (§A.42 item 8).
  - [L]: literature.
  - [Iss]: a GitHub Issue or comment. This is planning only and confers no scientific status (§A.45 rule 1).

***

## E1. The unit as defined, and its authorization

- **Definition.** #1220 comment 6748153622 (owner `amaybaum`, 2026-11-09T18:32:46Z) defines the "Codex unit COMP-IFACE-1" in four items:
  1. source-pin the strongest physically justified OI preparation, controller, observer-access and complete-record mechanisms, marking each proved, conditional, modeled or absent, and keeping operator admissibility, branch availability and native executable instruments distinct;
  2. specify one common uniform scalable interface, or identify the first missing assumption and stop;
  3. a total-resource ledger;
  4. a source/dependency matrix with one prioritized proof obligation, and independent review.

  The comment states: "No quantum operation can count as OI-derived merely because encoded or mathematically allowed."
- **Later scope.** Comment 6748674546 (2026-11-09T18:58:10Z) asks the ledger to reuse #1216's reviewed precision, error-accumulation and composition obligations. It also asks the unit to keep Level A, Level B and efficient uniform classical sampling distinct. It states that "the native scalable preparation/controller/observer interface gate" is the first missing physical obligation when no source passes.
- **Earlier assessment (owner-reported).** Comments 6748153622 and 6748266395 record that "an initial paper-only assessment received independent ACCEPT", concluding OPEN. The owner adds: "Do not mislabel this as an independently verified integrated repository result absent a pinned reviewed artifact." See finding F1.
- **Scope relay.** Comment 7243907764 (2026-11-28T18:35:32Z) is the COMP-SCOPE relay. It extends #1220's scope to the physical origin of quantum computational advantage. High priority is proposed and not adopted. The relay authorizes nothing ("Planning only … no research is started or resumed").
- **Planning-status block (Issue body, read 2026-11-30).**
  - *Tier:* "Existing classification retained; High proposed (not adopted)". The labels are `tier: provisional`, `tier: exploratory` and `readiness: partly ready`. The historical portfolio decision records "supporting … Queued" (comment 6775040569).
  - *Readiness:* "blocked: current A1 retirement research pause and owner decision to resume".
  - *Authorization:* "not authorized while the A1 retirement research pause applies".
  - *Writer:* "No designated writer since the ownership reset".
- **This unit's authorization.** #1220 comment 7276162382 (owner `amaybaum`, 2026-11-30T10:50:52Z), "Planning authorization record (2026-11-30)". It quotes the owner's approval verbatim, beginning "Approved: resume bounded planning for OI-COMP-1 (#1220). Execution requires separate approval." and ending "No further research expansion is authorized for now." Its scope reads: "The COMP-IFACE-1 plan … Planning only: an evidence review and plan, its independent plan review and revisions. No argument, computation, manuscript change or premise adoption; execution needs a separate owner approval." The comment was posted before the rev 0 plan commit. See finding F2.

## E2. Locating the "existing accepted planning results"

| Candidate | Where | What it is | Classification for this unit |
|---|---|---|---|
| The earlier OI-COMP-1 assessment (owner-reported ACCEPT) | Not found. The tokens `OI-COMP-1` and `COMP-IFACE` occur in no file on `main` and in no file on any fetched remote branch (`git grep` over every `refs/remotes/origin/*` ref present in the shallow store) | Owner-reported only | [OFF], not locatable. It cannot be a premise (§A.46 item 7). The plan uses only the Issue's own recorded scope text. Finding F1 |
| `claude/comp1-dev` (`cb37b45b`), `claude/comp1-dev3` (`d8e6d384`), `claude/comp1-predicted` (`8e294cb4`) | Off `main`. None is an ancestor of the pin | Design runs, 2026-10-04/05, for **COMP-1, the weak field-neutral composite interface** (native V3 round, PR #789). This is not OI-COMP-1 | Name collision, finding F3. The landed round is on `main` at `verification/programmes/oi-qm/reconstruction/round-comp-1-composite-interface/` with receipt `verification/receipts/COMP-1.json`, outcome `COMP-1-INTERFACE-PROVED`. The branches are provenance only |
| PRs matching `OI-COMP`: #789 (closed, COMP-1 above), #1219, #1156, #885; `COMP-IFACE`: #1149 | GitHub | None carries a COMP-IFACE-1 record | Provenance only |
| BQP-AUDIT rounds 1–5 (#1487): `research/bqp-audit-20261121` `c8d87ff4`, `bqp-p2` `3269772a`, `bqp-p3` `c7a16eb1`, `bqp-p4` `d02be567` (PR #1527, open draft), `bqp-p5` `ab67a0fc` | Off `main`. #1487's status source reads "(not on `main`)" | Corpus complexity-statement audit. P5 is "accepted as a completed paper-only record" (#1169 c.7077211553, as #1487 records it) | [OFF]. Context only. Its overlap with this unit is routed to #1487, which owns it (#1220 body, "Division of responsibility") |
| QOPS phases 1–4 (#1490): `research/qops-20261121` `88b21a32`, `qops-p2` `cd3672fa`, `qops-p3` `46240053`, `qops-p4` `f9e564ea` | Off `main`. `qops-scoping-20261121/` is absent at the pin | Operation-sourcing scoping. "phases 1–4 reviewed"; the nit checkpoints have "no recorded re-check" (#1490) | [OFF]. Context only. Operation sourcing is #1490's obligation and is not repeated here |
| NATIVE-UNIV feasibility (#1461): `research/native-univ-20261121` `2572854b` | Off `main` | Draft feasibility record | [OFF]. Context only |

**Conclusion of E2.** At the pin, no OI-COMP-1 planning result is on `main` or locatable in the repository. The usable inputs are the research records on `main` (E3) and the kernel (E3), each at its own stated strength.

## E3. Sources on `main`, by protocol component

"Operator admissibility" means membership in an operator class. "Branch availability" means the family is available in a generated or observer theory. A "native executable instrument" is one executed by a sourced physical producer, controller or setting inside the dynamics. The three are kept apart in every row.

### E3.1 Anchor objects

- **Rule and carrier.** The second-order update `x(t+1) = F(x(t)) − x(t−1)` ([P-main] Main ledger item (xiii), Main:738). The linear form is at Main:298: `u'_x = Σ_{z∼x} u_z + v_x`, `v'_x = u_x`. RECFORM uses the SM form `φ(X, Y) = (Y, AY − X)` with `A = α Σ_j (T_j + T_j⁻¹)` (SM:296, :298). At `(q, α, d) = (2, 1, 3)` the two coincide: over ℤ/2, `−X = X`, so `AY − X = AY + X`, which is Main:298 with `u = Y` and `v = X`.
- **Manuscript members of the family.** UNIV-1 §Node 1 (PR #1432 summary; `univ-1-20261119/RESULT.md`) lists three members:
  - the Main §3.2 linear rule at `q = 2`;
  - the SM §4.2 exact linear rule over ℤ/q;
  - the SM §4.2 rounded rule `⌊(Σ_nn x + 1)/3⌋ − x(t−1) mod q`, measured at `q = 2^16` (UNIV-1's Q).

  **The posits limit the anchor to the linear members.**
  - Main:738 item (vii) posits "linearity of the substratum update (A5)".
  - Item (v) refers to the linear-mod-`q` class and to numerical work on emergent descriptions.
  - SM:294 uses the rounded bijection for numerical chaos diagnostics, and leaves open both which energy its orbits sample and the step that would raise the chaos result to Level 2(a).
  - SM:298 states that the floor "is a different operation, evaluated on the chosen representatives", and that whether one realized map supports both roles of the dynamics is open.

  The rounded rule is nonlinear, so it is a candidate outside posit A5, not a member of the posited model (finding F8).
- **Finite scope.** The bijective representative is defined for finite systems only (Main:62). Total finiteness is a posit (§A.29; Main ledger).
- **Causal cone.** Main:370, the coupling-graph causal cone.
- **Stated interventions.** Main:82 states them as "its finite bijective read-write dynamics and the phase intervention". [K] `bijectiveOperator_supplied`, `phaseOperator_supplied` and `readWriteOperator_supplied` (OIBridge/StructuralClosure.lean:312, :315, :318) place them in the monomial `substratumClass` (`def substratumClass`, :162: `IsMonomial K`).
- **φ and φ⁻¹.** These are not in Main:82's text. They are made available in the kernel's observer theory by [K] `obs_dynamics_avail` and `obs_dynamics_inv_avail` (OIBridge/SubstratumInterfaceAudit.lean:790, :795).
- **The observer theory.** [K] `obsTheory_eq_permTheory` (:775) gives `obsTheory 𝒮 = permTheory 𝒮.Conf`. This is the sourced permutation theory on the configuration space, and it is a different theory from `genTheory substratumClass`. [K] `obsTheory_rule_independent` (:780) states that it does not depend on the rule. [K] `obsTheory_nonnegBounded` (OIBridge/FrozenSourcing.lean:84) shows it is nonnegativity-bounded for every finite substratum.

### E3.2 Input preparation

| Source | Layer | What it supports | Status for COMP-IFACE |
|---|---|---|---|
| Main:576–578, finite operational realization and gluing (ε-form) | [P-main] | A finite reversible realization of a **given** quantum experiment. ρ₀ and the Kraus matrices are inputs, so the quantum data are supplied | Imported data. Inserted, not native (control K4b) |
| `controller-preparation-1-20261108/SELECTION.md:3` | [R-main] | "source gate NOT PASSED … no qualifying native preparation interaction was sourced" | No native preparer |
| `native-preparation-source-1-20261110/STATUS.md:25` | [R-main] | "Negative, scoped: STOPPED / UNSOURCED" for the quiescent-bank proposal | No native preparer, for that proposal |
| `native-apparatus-source-20261113/ASSESSMENT.md` §1 and `STATUS.md` | [R-main], two non-author reviews ACCEPT at `d8b74527` | First missing ingredient: "an executing native producer of a ready input resource and selectable request, together with its initial/boundary law and residual apparatus state". This is a source-assessment stop and "not a new impossibility theorem" | The strongest reviewed statement of the missing preparation/request producer |
| `deliver-1-20261119/RESULT.md`; `natprep-1-20261119/RESULT.md` | [R-main], ACCEPT WITH NITS | Delivery of a **supplied** non-equilibrium resource to a ready block. "Every conclusion of this record is for product supplies" (NATPREP-1:139) | Conditional on a supplied resource. Supplies no selectable request |
| `physical-controller-20261107/LEAD.md` §7 | [R-main] | Lead "Unsourced for the screened lead": a producer of the ready/request precursor | Controller absent for the lead |

### E3.3 Native operation set and composition

| Source | Layer | What it supports |
|---|---|---|
| `substratumGen_not_control` (StructuralClosure.lean:330) | [K] | On `Fin 2`, the theory generated by `substratumClass` lacks `HasCompositeUnitaryControl`. The rotation `rot` is not available, because monomial realizations preserve the diagonal. Main:82 and :788 carry this result |
| `preservesDiag_conj_of_monomial` (OIBridge/SubstratumInterface.lean:101); `preservesDiag_sum` (OIBridge/DiagonalTheory.lean:84); `rot_not_preservesDiag` (DiagonalTheory.lean:381) | [K] | The first two hold for every finite `S`: conjugation by a monomial matrix preserves the diagonal, and so does a sum of diagonal-preserving maps. The third holds on `Fin 2`. These are the ingredients of `substratumGen_not_control`'s proof (StructuralClosure.lean:338), and the ingredients of the transfer that PLAN K4a writes out |
| `permTheory_phase_ceiling` (FrozenSourcing.lean:106); `permTheory_dense_ceiling` (:187) | [K] | #914 rows 8 and 9, status I: no phase source from the stated access, and no dense control |
| `flow_endpoint_refuted` (FlowEndpoint.lean:149) | [K] | #914 row 11, status I |
| `not_layerFlowExecutable_of_preservesDiag` (LiftSource) | [K] | #914 row 12, status "I (L3 open)" |
| `genTheory_qm_of_quantumArchitecture` (SubstratumSource.lean:136); `three_of_nativeGateOf` (K1Bridge.lean:138) | [K], conditional | #914 rows 3 and 4, status C. All finite operations follow **given** a quantum architecture or a native entangling gate. Neither hypothesis is supplied |
| Five completion conditions (i)–(v), Main:574; `exactAll_iff_physical_general` (GeneralCarrier.lean:100); `five_way_minimality` (RankGapTheory.lean:702) | [K] / [P-main] | Exact finite operational QM holds iff (i)–(v), within complex matrix kinematics taken as given. Each condition is independent. "None supplied by bare finite OI" (Main:788). Condition (iv) is not supplied under the stated interventions. Which of the others the substratum supplies is open (Main:82) |
| Operational-reconstruction route, Main:364 | [P-main] | "a classification conditional on the five completion conditions, not an independent derivation". The classical action-labelled comb (permutation instruments) is constructed |
| `round-comp-1-composite-interface/result.md` | [R-main], V3 round | Composite laws L1–L11 over a pre-composite. Local tomography is its one premise field. This is an interface typing, not a sourced native composite operation |
| `composition-access-20261024/REPORT.md` | [R-main] | "a conditional composition statement; it does not claim that the native lattice meets its hypotheses" |
| `univ-1-20261119/RESULT.md`; `univ-2-20261120/RESULT.md`; `meas-q-20261120/RESULT.md` | [R-main], ACCEPT WITH NITS | For the linear members with `q` a prime power, "Theorem L [W]" (UNIV-1:154, a written proof, reviewed but not kernel-checked) shows they are not universal in Definition U. For the rounded `q = 2^16` rule, universality is undecided: no controlled turn was found within the bounds, and a conditional confinement theorem holds (MQ1–MQ3). MEAS-Q reports formal delivery and preparation successes under supplied resources, distinguished from physical success. Classical-computational universality of the native rule is therefore open (#1461) |

### E3.4 Adaptivity

- Main:578, item (1): "Completeness, adaptive" for adaptive protocols over a **given** instrument family. The data are supplied (E3.2).
- Main:364: the classical action-labelled comb covers finite menus of classical controls. That is a realization of supplied statistics, not a native setting writer.
- `o-acc-native-record-20261117/O-ACC.md:107` [R-main] on settings: "Labels are only test parameters until sourced; no free setting intervention is assumed". The native setting writer is unsourced (#914 lane O-ACC). #914 records the SUBSTATE-1 randomized-setting result as on a research branch, not on `main` ([OFF]).

### E3.5 Readout and records

- `o-acc-native-record-20261117/O-ACC.md:6` [R-main]: "Conditional U1 result; native source **UNSOURCED / NOT PASSED**".
- `o-acc2-914-20261130/PRESERVATION.md` [R-main], preserved under §A.46 item 8: "The committed rule gives NO-SOURCED-RECORD, with A3 undecided". Every positive "is a stationary two-time correlation of a law, not a record written, held or read".
- `measurement-record-formation/`, `record-control-20261107/DESIGN.md` [R-main]: prior design records.
- #914 row 20, "Native preparation/measurement instrument": status "O (research)".
- RECFORM, the record-formation plan, is [OFF]: E5.2.

### E3.6 Error model

- Main:578. With exact arithmetic the grid is the only error source, `K(|O_max|−1)/G` in total variation. At finite `b` bits, "the bound on the realized outcome law of the clipped and normalized simulator … remains open". Main:588 states the instrument-level Rounding Lemma for the fixed-point dyadic model.
- #945 attributes the open finite-`b` bound to a failed negativity-ledger step and gives exact counterexamples. #945 locates that step at "Main.md:556" in its own line numbering. At the pin, Main:556 is a transition sentence, so the step is cited here as #945's finding and located at the pin through Main:578 and :588.
- #1216 (Foundational). The approximation unit 1 r4b and unit 2 r3 are on `main` (`verification/programmes/oi-qm/approximation/unit1/STATUS.md`, `unit2/REPORT-r3.md`). They supply the reviewed precision, error-accumulation and composition obligations that #1220 c.6748674546 asks the ledger to reuse.
- No native noise model or fault-tolerance mechanism is sourced on `main`. RECFORM's `N_ε` is a test model in its plan ([OFF]).

### E3.7 Resource accounting already present

- `papers/Computation.md:106`, the conditional BQP model theorem. It **assumes** "a uniform efficient encoding …; efficient state preparation and control; a clock model; efficient measurement; explicit precision accounting; noise assumptions …; and operational closure", and states "CPTP representability of the visible dynamics implies none of the model hypotheses". The status line at :21 reads: "Whether OI dynamics supplies that model is open". So every component of that model is a model hypothesis. #1639 records that the abstract's P vs NP claim is stronger than the body. This unit does not touch that.
- Main:576–578: the grid size `G ≥ 2K(|O_max|−1)/ε` and the hidden-capacity terms of the realization. These are costs of realizing **supplied** data.
- NATPREP-1 node 4, UNIV-1 node 4 (light-cone base `16(|B_T|+|B_{T−1}|)` bits) and PREP-MIN (`prep-min-exact-t2-20261110`, `prep-min-robustness-1pct-20261110`; metric `D_2` in bits, #1169 c.6768774955) give preparation-cost figures for their own scoped classes.

### E3.8 Where the problem instance enters, in existing records

- **Main:576.** The experiment, including ρ₀ and the instruments, is supplied as data.
- **NATIVE-APPARATUS-SRC-1.** For the SM ring, it names the missing ingredient as a producer of both a "ready input resource" and a "selectable request". It does not separate the two.
- **RECFORM rev 2, §2 P.** It scores readiness above Haar for a write: excess, operativeness and origin label. That is the object the "ready input resource" denotes when the resource is used for writing.
- **No record on `main` fixes an instance-input criterion common to every computational model.** PLAN §2.2 fixes one now (criterion IS).

## E4. #914 rows (body read 2026-11-30)

| Row | Obligation | Status | Witness |
|---|---|---|---|
| 8 | Phase source from the stated access | I | `permTheory_phase_ceiling` |
| 9 | Dense/nonclassical control from the stated architecture | I | `permTheory_dense_ceiling`, `obsTheory_rule_independent` |
| 10 | Under `DerivedOI` and Kraus soundness, dense control ⇒ dense finite QM (`Fin 2`) | K/C | `denseFiniteQM_of_denseControl` |
| 11 | Executable intermediate layer flow | I | `flow_endpoint_refuted` |
| 12 | Observer-level lift; L3 underdetermined; no qualifying candidate | I (L3 open) | `not_layerFlowExecutable_of_preservesDiag` |
| 20 | Native preparation/measurement instrument | O (research) | research directories on `main`; #912 not landed |

#914's leverage note ranks first "A sourced operation outside both invariants (not nonnegativity-preserving, not ones-fixing)". Its lane table carries O-INS, "blocked: O-RDY, O-SET, O-REC, O-ACC", and O-ACC, "unsourced, not passed".

## E5. Parallel plans (provenance only; not on `main`)

### E5.1 DELTA-O5 (#1216), `6d753481` on `research/delta-o5-1216-20261130`

- **Kernel interface reading R-int** (PLAN §2.2; EVIDENCE §3.1). This reading makes a family available exactly when the observer's stated access instrument-realizes it. That is (G) of `ImplementationGenerated`. Under (G), the composition gives V and I exactly for `obsTheory` ([K-comp], not one kernel statement).
- **Finding E6 (tension to trace).** Main does not state (G), or the identification of the physical observer theory with `obsTheory`, as a premise.
- **Use here.** R-int bears on branch availability only. It supplies no executing controller. This unit cites it as provenance and does not use it as a source.

### E5.2 RECFORM (#914), rev 2 at `4b400a70` on `research/recform-914-20261130` (rev 0 `70dde941`, rev 1 `1c1b3e4f`)

- **Standing.** Rev 2 answers a re-review that accepted rev 1 except for three items and four nits. It awaits plan acceptance, and its execution may start soon. Its authorization record is #914 c.7275947983. Its decision lines (§7) keep rev 1's numbering, 1–9.
- **Rev 2 changes this plan relies on.**
  - R is now Rd1–Rd4, with a fixed-tick interventional test through the register.
  - N conditions on attempts `A_{c−1}`, never on success.
  - W3 declares an outside window `R_X`.
  - The `μ(¬Rdy) = 0` convention makes `Rdy` non-operative.
  - Routing row B is widened.
  - §8 discloses a bias toward NO-RECORD.
- **What it decides** (rev 2 §2). For a closed list of target-independent initial laws, the unchanged native rule is scored on:
  - P, resource production, with origin labels ABSENT, MAINTAINED, PRODUCED or INHERITED;
  - W, write;
  - H, retention, with persistence time `τ_g` and its class;
  - R, read (mathematical possibility only);
  - N, renewal (RENEW-2 and RENEW-∞; "reusable recording mechanism" is printed only with RENEW-∞);
  - R5, noise.
- **Decision rule** (§7). The lines are:
  1. VOID;
  2. SOURCED-RECORD, REUSABLE;
  3. SOURCED-RECORD, SINGLE-USE;
  4. RECORD UNDER A3 LIMIT;
  5. RELOCATION-TO-INITIAL-CONDITION;
  6. PARTIAL-RECORD;
  7. PARAMETER-SPECIFIC-WRITE;
  8. NO-RECORD;
  9. INCONCLUSIVE.

  Laws outside its admitted list go to clause 0. Scope: tuples T = (2, 1, 3) and G = (2, 1, 1) of the linear rule only.
- **Disclosed** (§8). "SOURCED is unreachable in this unit by construction". The best reachable outcome is relocation class.
- **What it does not decide** (§0, §11). Operational realization, meaning an embedded observer executing write and read with a sourced setting.
- **Use here.** That division is the basis of the coordination in PLAN §3.

## E6. Related Issues (read 2026-11-30)

| Issue | Labels | Bearing |
|---|---|---|
| #1602 OI-UNIFY-1 | tier: high, tier: provisional, readiness: ready | Owns the ontological-operational question. #1220 reuses its analysis "without importing an ontological conclusion" |
| #1555 OI-COMP-BENCH | tier: high, readiness: blocked | The experimental sub-obligation. Its first stage is the same audit; it is paused (c.7129383256) |
| #1216 OI-QM-APPROX-1 | tier: foundational, readiness: ready | Precision, composition and Level A/B. Its unit B on approximate composition is authorized and in flight |
| #1169 OI-QM-EXT-1 | tier: foundational, readiness: partly ready | Parent programme. Its matrix is not duplicated |
| #1211 OI-SM-QM-BRIDGE | tier: foundational, readiness: blocked | Quantum prerequisites through the SM chain. Context |
| #1210 QPHEN | tier: exploratory (provisional), readiness: blocked | Shared mechanism. Context |
| #945 | tier: foundational, readiness: blocked | The finite-`b` error step (E3.6) |
| #1461 NATIVE-UNIV | tier: high (provisional), readiness: partly ready | Classical universality of the native rule. Owns it |
| #1487 BQP-AUDIT | none | Corpus complexity statements. Owns them |
| #1490 QOPS | none (readiness: blocked) | Operation sourcing. Owns it |

## E7. Literature for the controls

Entries marked ✓ were confirmed online on 2026-11-30 against bibliographic catalogues. Entries marked ✓(record) were confirmed bibliographically, but the content the plan uses was not confirmed. The others are cited from memory. Every entry is re-checked as a precondition of Stage 1 (PLAN §9).

- ✓ T. Toffoli, "Computation and construction universality of reversible cellular automata", J. Comput. Syst. Sci. 15 (1977) 213–231. Every d-dimensional CA embeds in a reversible (d+1)-dimensional one, so computation-universal reversible CAs exist. The extra dimension records history that grows with time, so this embedding does **not** preserve space over long runs and is not used in K3.
- ✓ K.-J. Lange, P. McKenzie, A. Tapp, "Reversible space equals deterministic space", J. Comput. Syst. Sci. 60 (2000) 354–367 (CCC 1997). A deterministic machine is simulated reversibly in the same space, possibly in exponential time.
- ✓(record) K. Morita, M. Harao, "Computation universality of one-dimensional reversible (injective) cellular automata", Trans. IEICE E72(6) (1989) 758–762.
  - **Confirmed** from the repository record (Hiroshima University) and its abstract: through one-dimensional partitioned CAs (1-PCA), a reversible one-dimensional CA simulates any one-tape reversible Turing machine.
  - **Not confirmed:** the space and time overhead of the simulation, that is, cells per tape square and CA steps per machine step, together with a quiescent background. The full text is a scanned image and was not machine-readable here.
  - K3's linear-space requirement rests on that content. Confirming it, or substituting a confirmed linear-space RTM→RCA simulation, is a **precondition of Stage 1** (PLAN §5 K3).
- C. H. Bennett, "Logical reversibility of computation", IBM J. Res. Dev. 17 (1973) 525–532. E. Fredkin, T. Toffoli, "Conservative logic", Int. J. Theor. Phys. 21 (1982) 219–253. Reversible gates (Toffoli, Fredkin) are universal for classical computation.
- N. Margolus, "Physics-like models of computation", Physica D 10 (1984) 81–95. The billiard-ball block CA, which is UNIV-1's positive control.
- E. Bernstein, U. Vazirani, "Quantum complexity theory", SIAM J. Comput. 26 (1997) 1411–1473. Defines BQP for uniform circuit families and gives BQP ⊆ PSPACE.
- A. Barenco et al., "Elementary gates for quantum computation", Phys. Rev. A 52 (1995) 3457. C. M. Dawson, M. A. Nielsen, "The Solovay–Kitaev algorithm", Quantum Inf. Comput. 6 (2006) 81–95.
- D. Gottesman, "The Heisenberg representation of quantum computers", arXiv:quant-ph/9807006 (1998). S. Aaronson, D. Gottesman, "Improved simulation of stabilizer circuits", Phys. Rev. A 70 (2004) 052328. Stabilizer circuits are efficiently classically simulable, and simulating them is ⊕L-complete. Both facts are used in PLAN K5.
- J. Hartmanis, R. E. Stearns, "On the computational complexity of algorithms", Trans. AMS 117 (1965) 285–306. Time hierarchy.

## E8. Findings

- **F1. The accepted earlier assessment is not locatable.** The owner-reported ACCEPT of the initial OI-COMP-1 assessment has no pinned artifact on `main` or on any fetched branch. The plan treats its conclusion ("OPEN; determinism alone implies no complexity bound") as context, not as a premise (§A.46 item 7). The plan does not depend on it. The conclusion that determinism alone gives no bound is re-supported in the plan by cited literature (control K3).
- **F2. Only the #1220 planning-status block is stale.** The authorization is on GitHub: #1220 c.7276162382 (`amaybaum`, 2026-11-30T10:50:52Z), quoted in E1. The planning-status block in the Issue body still reads "Authorization: not authorized while the A1 retirement research pause applies". Reconciling the block with c.7276162382 is maintenance for the owner or the coordinator (§A.45 rule 3, Maintenance), not this unit's.
- **F3. Name collision.** The branches `claude/comp1-*` belong to COMP-1, the composite-interface V3 round, which landed on `main`. They are not OI-COMP-1 planning results. The landed COMP-1 interface is typed over an abstract carrier with local tomography as its premise field. It is a typing of composites, not a sourced native composite.
- **F4. Every component of the only scalable computational model in the corpus is posited.** `papers/Computation.md` §4 assumes preparation, control, clock, measurement, precision, noise and closure. Its own status line states that whether OI supplies the model is open. For this unit, each of those components is classed as modelled.
- **F5. The tiers are distinct, and the recorded gap is at executability.** Operator admissibility (monomial `substratumClass` membership [K]) and branch availability are proved for the stated interface. Branch availability means φ and φ⁻¹ in `obsTheory` (`obs_dynamics_avail` [K]) and the read-write families. Availability itself rests on the reading (G), which Main does not state (DELTA-O5 finding E6, provenance). The reviewed native-apparatus assessment finds no executing producer of a "ready input resource and selectable request". That scope is the **unchanged binary SM ring and its declared two-site, two-slice observer**, not this plan's anchor. The O-ACC setting writer is unsourced. Neither record proves nonexistence. In this plan ABSENT is a statement about sources on `main`, never about nonexistence. Rev 1 splits the ready resource from the instance channel (PLAN §2.2) and routes the ready resource to RECFORM's P.
- **F6. Coordination boundary.** RECFORM decides P, W, H, R and N at the level of mathematical possibility. It explicitly does not decide operational realization (rev 2 §0, §11). COMP-IFACE needs records operationally. Even a RECFORM positive therefore leaves the operational record executability open. The plan routes that gap to O-ACC and O-INS and does not investigate it. RECFORM covers only the linear rule at T and G. For the rounded member, the record components are classified from existing records on `main` (MEAS-Q, UNIV-2), and no new record-formation question is opened.
- **F8. Anchor scope.** Rev 1 added the rounded rule as an anchor member after control K8 had fixed the linear member's C2 outcome. The rounded rule lies outside posit A5 (E3.1). Using it as an anchor would add a premise after the outcome was known, which §A.29's Layer-0 test and the owner's bar on new premises exclude. Rev 2 restores the linear rule as the only anchor and keeps the rounded rule as a labelled diagnostic that gates nothing.
- **F7. Directory.** `verification/programmes/oi-qm/interface/` exists at the pin and holds `obs-emerge-1062-20261125/` and `round-l3b-orthogonal-rule-controls/`. Those are observer-interface emergence and rule-control records. COMP-IFACE-1 is the first record of #1220's complexity-interface question, a different category, so PLAN uses a new `computation/` directory (§A.36).
