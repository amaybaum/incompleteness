# Sources for FEASIBILITY-R1.md

Repository: `amaybaum/incompleteness`. Unless stated otherwise, every path is read at commit
`9deb69568d8231210c7f39cb65be943dea566371` (`main`, cited `9deb6956`). `RC/` is
`verification/programmes/oi-qm/reconstruction/`. Lean paths are under `verification/lean-mathlib/`.
Issue and comment ids are GitHub ids, read through `gh api --method GET` on 2026-11-24.

## 1. Governance

| Source | Location | Used for |
|---|---|---|
| AGENTS.md | `AGENTS.md` (§A.19, §A.29, Code Review Rules, §A.31, §A.42, §A.46 item 7, §A.49–§A.51 at lines 1534–1640) | method, labels, boundaries |
| Owner work package for #1555 Round 1 | #1555 comment 7128230578 (amaybaum, 2026-11-24T10:02:26Z) | authorization, scope, goal link, stop rule |
| #1555 body | Issue #1555 (title "OI-COMP-BENCH ...") | research question, outcome labels, staged plan |
| #1220 body | Issue #1220, sections "Separate claims", "Definitions to fix before any test or theorem", "Guardrails" | eligibility criteria E1–E5; owner-reported assessment (AW-B8) |
| #1220 comments | 6748153622, 6748266395, 6748674546, 6775040569, 6880248808 | COMP-IFACE-1 scope; owner-reported ACCEPT/OPEN; interface gate as first physical obligation; queueing; writer reset |

## 2. Manuscripts

| Cite | Path and lines | Content used |
|---|---|---|
| Main:14, :20 | `papers/Main.md` 14, 20 | abstract: `S ⇔ D ⇔ Q_fb`; Bell accounting; "one finite OI construction reproduces the whole corresponding quantum experimental envelope" (AW-B2) |
| Main:60, :66 | `papers/Main.md` 60, 66 | status of early commitments; five completion conditions "none supplied by bare finite OI" |
| Main:366, :368 | `papers/Main.md` 366, 368 | Bell content level; coupling-graph causal cone |
| Main:418, :420, :424 | `papers/Main.md` 418, 420, 424 | option (a) ontic parameter dependence; Bell–lattice obstruction corollary; reference graph cannot supply option (a) |
| Main:492 | `papers/Main.md` 492 | intervention response-table construction |
| Main:564, :566, :572 | `papers/Main.md` 564, 566, 572 | scope of the equivalence; comb obstruction; operational-extension boundary and five completion conditions |
| Main:574–592 | `papers/Main.md` 574, 576, 584, 586, 588, 590, 592 | ε-realization and gluing theorem; finite-`b` bound open; capacity `O(K d² b + K log₂ G)`; step map applies supplied CP maps to the density register; "Quantum mechanics enters as the instrument data and as the state held in the hidden register" |
| Main:610, :612 | `papers/Main.md` 610, 612 | finite-test density corollary; summary of proved strength |
| Main:666 | `papers/Main.md` 666 | interference and entanglement need the operational bridge, sourcing open |
| Main:694 | `papers/Main.md` 694 | two-slit derivation from substratum dynamics open |
| Main:736 | `papers/Main.md` 736 | posit ledger |
| Main:256, :340 | `papers/Main.md` 256, 340 | `Hadamard` hits in search (counterexample remarks) |
| GR:265, :267, :269 | `papers/GR.md` 265, 267, 269 | layer-flow equivalence box; phase intervention assumed; executability not derived; box "stated substratum dynamics with observer access ⇏ one nontrivial layer flow executable" |
| Comp:92–110 | `papers/Computation.md` 92, 98, 100, 106, 110 | conditional BQP model; hypotheses; "CPTP representability ... implies none of the model hypotheses" |
| Comp:118–136 | `papers/Computation.md` 122, 126, 134 | trilemma and forced position (I); conditions (AW-B7) |
| book ch14 | `book/ch14-quantum-computing.md` 54, 64 | search hits: standard gate set; conditional lower bound with model-supplied gates |

## 3. Lean declarations (all modules imported by `verification/lean-mathlib/OIBridge.lean`)

| Declaration | Path:line |
|---|---|
| `obsTheory` (abbrev, `:= permTheory 𝒮.Conf`), `obsTheory_eq_permTheory` | `OIBridge/SubstratumInterfaceAudit.lean:768–775` |
| `NonnegBounded`, `permTheory_nonnegBounded`, `obsTheory_nonnegBounded` | `OIBridge/FrozenSourcing.lean:61–88` (theorem at :84) |
| `nonnegBounded_not_denseUnitaryControl` | `OIBridge/FrozenSourcing.lean:173` |
| `gateFlow_half_not_preservesDiag` | `OIBridge/LiftAudit.lean:155` |
| `configurationLevel_not_layerFlowExecutable` | `OIBridge/LiftAudit.lean:183` |
| `substratumTheory_not_layerFlowExecutable` | `OIBridge/LiftAudit.lean:200` |
| `substratumGen_not_control` | `OIBridge/StructuralClosure.lean:330` |
| `qm_of_derivedOI_layerFlowExecutable` | `OIBridge/DerivedQ3.lean:214` |
| `derivedOI_qm_iff_layerFlowExecutable'` | `OIBridge/DerivedQ3.lean:222` |
| `onesFixing_not_phasesAvailable`, `permClass_onesFixing` | `OIBridge/PhaseSource.lean:55`, `:82` |
| `depth_two_circuit`, `quasilocal_drive` | `OIBridge/SecondOrderCircuit.lean:313`, `:800` |
| `substratumTheory_derivedOI` | `OIBridge/RouteB.lean:297` |
| `exactAll_iff_physical_general` | `OIBridge/GeneralCarrier.lean:100` |
| `interference_exposes_badOp` | `OIBridge/AncillaInterference.lean:302` |
| `nb1_kernel_core` | `OIBridge/NativeGateBall.lean:255` |

## 4. Research records on `main`

| Short name | Path and lines | Review standing (as stated or as recorded) |
|---|---|---|
| AP1 (apparatus-1) | `RC/apparatus-1-20261107/DESIGN.md` 18–84 (result), 405–409 (carrier source), 411–422 (hypothesis ledger; P1–P3 at 419–421), 731 (Lemma 5) | paper record on `main`; prior sources' review status in its §6.1 |
| Q-A | `RC/quarter-phase-native-20261107/DESIGN.md` 21, 26–100 (result), 443–456 (route NNB) | forward proof recovery ACCEPT at `1f992246` and delta ACCEPT at `8ca8ce30` (#1189 comments 6713700281, 6713781034) |
| Q-A proof recovery | `RC/quarter-phase-native-20261107/PROOF-RECOVERY.md` 1–40 | as above |
| MECH-1 | `RC/mechanism-1-20261107/DESIGN.md` 41–137 (result), 465–495 (Theorem W), 599–606 (Lemma G), 640–655 (verdict for O2; `q = 2` scope), 751–770 (Proposition C), 1160–1179 (checks) | PR #1191: REVISE at `d587446f` (comment 6714533475); ACCEPT WITH CHANGES at `104318af` (comment 6714822053); merged `1287748d` (comment 6716978389) |
| MECH-2 | `RC/mechanism-2-20261108/DESIGN.md` 35–131 (result), 404 (Theorem U2), 485 (Theorem NC), 1005–1019 (checks) | PR #1195 review chain and merge `9facdf03` (#1169 comment 6718610582) |
| Correlation recombination | `RC/correlation-recombination-20261107/DESIGN.md` 1–21 | paper conditional source screen (#866, #1173) |
| NB-1 | `RC/round-nb-1-native-gate-ball/result.md` 1–9, 40–48 | native round, `NB-1-CORE-PROVED` |
| UNIV-1 | `RC/univ-1-20261119/RESULT.md` 1–80 | REVISE at `e4e6c997`, ACCEPT WITH NITS at `74ab936a`, delta CONFIRMED at `ec0101ee` (PR #1432) |
| MEAS-Q | `RC/meas-q-20261120/RESULT.md` 1–15 | REVISE at `12a251b0` (PR #1455 comment 7037170075), revision answers appended |
| PREP-REGRESS-1 | `RC/prep-regress-1-20261119/RESULT.md` 1–12, 48–72 | REVISE, ACCEPT WITH NITS, CONFIRMED (PR #1417) |
| Repeatable-measurement decision | `RC/repeatable-measurement-feasibility-20261118/DECISION.md` 1–6 | paper assessment (Codex B; ChatGPT review) |

## 5. Issues and comments (planning and provenance; no scientific status)

| Issue | Read | Used for |
|---|---|---|
| #1461 NATIVE-UNIV | body | what is known on universality; constraints |
| #1490 QOPS | body; comments 7064178176, 7064932827, 7066726405, 7067350211 | record locations and heads of QOPS phases |
| #1487 BQP-AUDIT | body | record locations and heads of BQP rounds |
| #1216 APPROX-1 | body | Level A / Level B distinction |
| #945 | body | finite-`b` ε-realization bound open |
| #1210 QPHEN | body | significance ladder; "Obligation C"; all experiments NOT-RUN |
| #1211 | body | bridge audit scope; physical sourcing UNSOURCED |
| #1193 | body | wave-rule sign discrepancy at odd `q`, open (AW-B4) |
| #1169 | comments 6714136234 (MECH-1 owner review guidance), 6717222127 (sign dependence of MECH-1), 6717234497 (MECH-2 authorization), 6718610582 (MECH-2 merge), 6725037236 (OICORE-1 audit, text off `main`), 7063843557, 7064226074 | provenance of records and statuses |

## 6. Off-`main` records [RR] (read-only; never sole support)

| Record | Pull request, head | Path | Standing |
|---|---|---|---|
| QOPS scoping | #1491 (stacked chain to #1524), read at `f9e564ea6e7878ce8646f5d2c85fa73d45073f90` | `RC/qops-scoping-20261121/NOTE.md` lines 1–330 | review REVISE (minor) at `85039c3a` (#1491 comment 7064261907), answers appended |
| QOPS-P2 | #1501, read at `f9e564ea` | `RC/qops-p2-20261121/NOTE.md` lines 66–120 | WIP / UNVERIFIED per its header |
| QOPS-P3 | #1518, read at `f9e564ea` | `RC/qops-p3-20261121/NOTE.md` lines 1–40 | review REVISE at `826cb00d` (#1518 comment 7066768898), answers appended |
| QOPS-P4 | #1524, head `f9e564ea` | `RC/qops-p4-20261121/NOTE.md` lines 55–110 | review REVISE (minor) at `47148e74` (#1524 comment 7067392111), answers appended |
| BQP-P4 | #1527 head `d02be567be68a1d7ed92a36aad0ec393152b82a9`; read at `ab67a0fc` | `verification/audits/complexity/bqp-p4-20261121/NOTE.md` lines 28–80 | WIP / UNVERIFIED, awaiting review per its header |
| BQP-P5 | #1546, head `ab67a0fcc510d7221fa97b7f22fe306b886e16c3` | `verification/audits/complexity/bqp-p5-20261122/NOTE.md` lines 28–75 | WIP / UNVERIFIED, awaiting review; owner accepted as a completed paper-only record (#1487 body, citing #1169 c.7077211553) |

## 7. Literature [LIT2] (from memory, not re-read; background only)

- D. Gross, "Hudson's theorem for finite-dimensional quantum systems", J. Math. Phys. 47, 122107 (2006).
- V. Veitch, C. Ferrie, D. Gross, J. Emerson, "Negative quasi-probability as a resource for quantum computation", New J. Phys. 14, 113011 (2012).
- A. Mari, J. Eisert, "Positive Wigner functions render classical simulation of quantum computation efficient", Phys. Rev. Lett. 109, 230503 (2012).
- R. W. Spekkens, "Quasi-quantization: classical statistical theories with an epistemic restriction", arXiv:1409.5041 (cited by MECH-1 Proposition C(d); not re-read here).
