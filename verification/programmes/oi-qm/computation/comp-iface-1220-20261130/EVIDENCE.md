# COMP-IFACE-1 under OI-COMP-1 (#1220): evidence review for the plan

**Standing.** This is the evidence review beside `PLAN.md`. It is paper-only, it makes no argument and it runs no computation. It records what the plan may cite, where each source is, and how strongly that source supports what it says. It is a drafting-agent record and has had no independent review. Nothing in it is established on `main` (§A.46 item 1).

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
- **This brief's authorization.** Owner `amaybaum`, 2026-11-30, quoted verbatim in the brief: "Approved: resume bounded planning for OI-COMP-1 (#1220). Execution requires separate approval. … No further research expansion is authorized for now." The brief relays it. No GitHub record with author and time was found in #1220 at the time of reading. See finding F2.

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

- **Rule and carrier.** The second-order update `x(t+1) = F(x(t)) − x(t−1)` ([P-main] Main ledger item (xiii), Main:738). The linear form is at Main:298, `u'_x = Σ_{z∼x} u_z + v_x`, `v'_x = u_x`. The SM forms are at SM:296, :298, as RECFORM's plan cites them.
- **Finite scope.** The bijective representative is defined for finite systems only (Main:62). Total finiteness is a posit (§A.29; Main ledger).
- **Causal cone.** Main:370, the coupling-graph causal cone.
- **Stated interventions.** These are "its finite bijective read-write dynamics and the phase intervention" (Main:82). [K] `bijectiveOperator_supplied`, `phaseOperator_supplied` and `readWriteOperator_supplied` (OIBridge/StructuralClosure.lean:312 ff.) place them in the monomial `substratumClass`. [K] `obs_dynamics_avail` (OIBridge/SubstratumInterfaceAudit.lean:790) and its inverse make φ and φ⁻¹ available in the observer theory. [K] `obsTheory_rule_independent` (:780) states that this observer theory does not depend on the rule.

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
| `permTheory_phase_ceiling` (FrozenSourcing.lean:106); `permTheory_dense_ceiling` (:187) | [K] | #914 rows 8 and 9, status I: no phase source from the stated access, and no dense control |
| `flow_endpoint_refuted` (FlowEndpoint.lean:149) | [K] | #914 row 11, status I |
| `not_layerFlowExecutable_of_preservesDiag` (LiftSource) | [K] | #914 row 12, status "I (L3 open)" |
| `genTheory_qm_of_quantumArchitecture` (SubstratumSource.lean:136); `three_of_nativeGateOf` (K1Bridge.lean:138) | [K], conditional | #914 rows 3 and 4, status C. All finite operations follow **given** a quantum architecture or a native entangling gate. Neither hypothesis is supplied |
| Five completion conditions (i)–(v), Main:574; `exactAll_iff_physical_general` (GeneralCarrier.lean:100); `five_way_minimality` (RankGapTheory.lean:702) | [K] / [P-main] | Exact finite operational QM holds iff (i)–(v), within complex matrix kinematics taken as given. Each condition is independent. "None supplied by bare finite OI" (Main:788). Condition (iv) is not supplied under the stated interventions. Which of the others the substratum supplies is open (Main:82) |
| Operational-reconstruction route, Main:364 | [P-main] | "a classification conditional on the five completion conditions, not an independent derivation". The classical action-labelled comb (permutation instruments) is constructed |
| `round-comp-1-composite-interface/result.md` | [R-main], V3 round | Composite laws L1–L11 over a pre-composite. Local tomography is its one premise field. This is an interface typing, not a sourced native composite operation |
| `composition-access-20261024/REPORT.md` | [R-main] | "a conditional composition statement; it does not claim that the native lattice meets its hypotheses" |
| `univ-1-20261119/RESULT.md`; `univ-2-20261120/RESULT.md`; `meas-q-20261120/RESULT.md` | [R-main], ACCEPT WITH NITS | The linear members are not universal (Theorem L). For the rounded q = 2¹⁶ rule, universality is undecided: no controlled turn was found within the bounds, and a conditional confinement theorem holds (MQ1–MQ3). Classical-computational universality of the native rule is therefore open (#1461) |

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

- Main:578. With exact arithmetic the grid is the only error source, `K(|O_max|−1)/G` in total variation. At finite `b` bits, "the bound on the realized outcome law of the clipped and normalized simulator … remains open". This is #945's finding: the negativity-ledger step at Main:556 fails, with exact counterexamples recorded in #945.
- #1216 (Foundational). The approximation unit 1 r4b and unit 2 r3 are on `main` (`verification/programmes/oi-qm/approximation/unit1/STATUS.md`, `unit2/REPORT-r3.md`). They supply the reviewed precision, error-accumulation and composition obligations that #1220 c.6748674546 asks the ledger to reuse.
- No native noise model or fault-tolerance mechanism is sourced on `main`. RECFORM's `N_ε` is a test model in its plan ([OFF]).

### E3.7 Resource accounting already present

- `papers/Computation.md:106`, the conditional BQP model theorem. It **assumes** "a uniform efficient encoding …; efficient state preparation and control; a clock model; efficient measurement; explicit precision accounting; noise assumptions …; and operational closure", and states "CPTP representability of the visible dynamics implies none of the model hypotheses". The status line at :21 reads: "Whether OI dynamics supplies that model is open". So every component of that model is a model hypothesis. #1639 records that the abstract's P vs NP claim is stronger than the body. This unit does not touch that.
- Main:576–578: the grid size `G ≥ 2K(|O_max|−1)/ε` and the hidden-capacity terms of the realization. These are costs of realizing **supplied** data.
- NATPREP-1 node 4, UNIV-1 node 4 (light-cone base `16(|B_T|+|B_{T−1}|)` bits) and PREP-MIN (`prep-min-exact-t2-20261110`, `prep-min-robustness-1pct-20261110`; metric `D_2` in bits, #1169 c.6768774955) give preparation-cost figures for their own scoped classes.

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

### E5.2 RECFORM (#914), `70dde941`, revised at `1c1b3e4f` on `research/recform-914-20261130`

- **Revision in progress.** Rev 1 answers a REVISE plan review and awaits plan acceptance.
- **What it decides** (rev 1 §2). For a closed list of target-independent initial laws, the unchanged native rule is scored on:
  - P, resource production, with origin labels ABSENT, MAINTAINED, PRODUCED or INHERITED;
  - W, write;
  - H, retention, with persistence time `τ_g` and its class;
  - R, read (mathematical possibility only);
  - N, renewal (RENEW-2 and RENEW-∞; "reusable recording mechanism" is printed only with RENEW-∞);
  - R5, noise.
- **Decision rule** (§7). The outcomes run from VOID through SOURCED-RECORD (lines 2–3), the relocation class (lines 4–5), PARTIAL-RECORD, PARAMETER-SPECIFIC-WRITE and NO-RECORD to INCONCLUSIVE.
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

Entries marked ✓ were confirmed online on 2026-11-30 against bibliographic catalogues. The others are cited from memory and are re-checked at execution (PLAN §9).

- ✓ T. Toffoli, "Computation and construction universality of reversible cellular automata", J. Comput. Syst. Sci. 15 (1977) 213–231. Every d-dimensional CA embeds in a reversible (d+1)-dimensional one, so computation-universal reversible CAs exist.
- ✓ K.-J. Lange, P. McKenzie, A. Tapp, "Reversible space equals deterministic space", J. Comput. Syst. Sci. 60 (2000) 354–367. The simulation is reversible, uses no extra space, and may take exponential time.
- K. Morita, M. Harao, "Computation universality of one-dimensional reversible (injective) cellular automata", Trans. IEICE E72 (1989) 758–762.
- C. H. Bennett, "Logical reversibility of computation", IBM J. Res. Dev. 17 (1973) 525–532. E. Fredkin, T. Toffoli, "Conservative logic", Int. J. Theor. Phys. 21 (1982) 219–253. Reversible gates (Toffoli, Fredkin) are universal for classical computation.
- N. Margolus, "Physics-like models of computation", Physica D 10 (1984) 81–95. The billiard-ball block CA, which is UNIV-1's positive control.
- E. Bernstein, U. Vazirani, "Quantum complexity theory", SIAM J. Comput. 26 (1997) 1411–1473. Defines BQP for uniform circuit families and gives BQP ⊆ PSPACE.
- A. Barenco et al., "Elementary gates for quantum computation", Phys. Rev. A 52 (1995) 3457. C. M. Dawson, M. A. Nielsen, "The Solovay–Kitaev algorithm", Quantum Inf. Comput. 6 (2006) 81–95.
- D. Gottesman, "The Heisenberg representation of quantum computers", arXiv:quant-ph/9807006 (1998). S. Aaronson, D. Gottesman, Phys. Rev. A 70 (2004) 052328. Stabilizer circuits are efficiently classically simulable.
- J. Hartmanis, R. E. Stearns, "On the computational complexity of algorithms", Trans. AMS 117 (1965) 285–306. Time hierarchy.

## E8. Findings

- **F1. The accepted earlier assessment is not locatable.** The owner-reported ACCEPT of the initial OI-COMP-1 assessment has no pinned artifact on `main` or on any fetched branch. The plan treats its conclusion ("OPEN; determinism alone implies no complexity bound") as context, not as a premise (§A.46 item 7). The plan does not depend on it. The conclusion that determinism alone gives no bound is re-supported in the plan by cited literature (control K3).
- **F2. The planning record lags the authorization.** The #1220 block reads "not authorized while the A1 retirement research pause applies". The owner's 2026-11-30 approval exists only as relayed text. A GitHub record of that approval, with its author and time, is needed before the plan lands (§A.42 item 7). Updating the block is the owner's or the coordinator's act (§A.45 rule 3, Maintenance), not this unit's.
- **F3. Name collision.** The branches `claude/comp1-*` belong to COMP-1, the composite-interface V3 round, which landed on `main`. They are not OI-COMP-1 planning results. The landed COMP-1 interface is typed over an abstract carrier with local tomography as its premise field. It is a typing of composites, not a sourced native composite.
- **F4. Every component of the only scalable computational model in the corpus is posited.** `papers/Computation.md` §4 assumes preparation, control, clock, measurement, precision, noise and closure. Its own status line states that whether OI supplies the model is open. For this unit, each of those components is classed as modelled.
- **F5. The tiers are distinct, and the gap is at executability.** Operator admissibility (monomial `substratumClass` membership [K]) and branch availability (φ and φ⁻¹ available, `obs_dynamics_avail` [K]; the read-write families) are proved for the stated interface. Native executability fails at a missing producer of a ready resource and a selectable request (native-apparatus-source, reviewed ACCEPT), and at the setting writer (O-ACC). The unit's first missing assumption is therefore expected at preparation (PLAN §7, disclosure).
- **F6. Coordination boundary.** RECFORM decides P, W, H, R and N at the level of mathematical possibility. It explicitly does not decide operational realization. COMP-IFACE needs records operationally. Even a RECFORM positive therefore leaves the operational record executability open. The plan routes that gap to O-ACC and O-INS and does not investigate it.
