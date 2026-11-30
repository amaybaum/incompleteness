# OI-QM-BRIDGE-2: evidence for the plan (rev 0)

Base `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`. Every off-`main` input was read with `git show` at the commit named, on the branch named.

## 1. Authorization and coordination

- #914 comment 7284869131, `amaybaum`, 2026-11-30T16:33:47Z. Lightweight planning for three units. The comment assigns OI-QM-BRIDGE-2 priority 1, with #1211 as its accountable Issue. Quoted: "Planning is authorized immediately. Execution and premise adoption require separate approval." and "Scopes are separate: BRIDGE-2 integrates conditional results, INTERFACE-2 investigates physical operations, COMPLEX-PHYS investigates the physical origin of complex structure."
- #1211's body (read 2026-11-30) has three relevant entries:
  - Tier Foundational.
  - Readiness "blocked", with unit 2 deferred (c.6740537555).
  - Unit 1 accepted at r5, "ACCEPT WITH NITS" (c.6742071797).
- #1169 Purpose, item 4: "Retain a precise conditional theorem even if some conditions cannot be sourced; never relabel conditional equivalence as emergence from bare OI."

## 2. Inputs on `main` (support on `main`)

| Anchor | Statement used | Layer and standing |
|---|---|---|
| Main:562–566; `finite_horizon_equivalence`, `S_imp_D` (Equivalence) | S ⇔ D ⇔ Q_fb at the finite-horizon law level. The Born dictionary is part of the definition of Q_fb. | kernel |
| Main:18, §3.1 | The equivalence "does not select the quadratic exponent", which is named a frontier item | paper on `main` |
| Main §3.4; status ledger after Main:738 | C1–C4 necessity and the readback lemma; `c4r_implies_pIndivisible` | proved / kernel |
| Main:360, :364, :574; `exactAll_iff_physical_general`, `physical_of_exactAll`, `exactAll_of_physical_general`, `main_result` | Exact finite Kraus instruments ⇔ the five conditions, with complex matrix kinematics taken as given; (iv) full reversible control not supplied by the stated interventions | kernel; conditional on the kinematics |
| Main:570 | The classical-dimension obstruction: no fixed finite carrier is exactly equivalent to a qubit (factorization half proved; unboundedness imported) | paper on `main` + import |
| Main:576, :594 | ε-gluing: an operational realization theorem, not a uniqueness theorem; "the same reversible machinery can realize non-quantum finite instrument families" | paper on `main` |
| Main:420 | Operational no-signalling "is an additional requirement on the averaged outcomes" | paper on `main` |
| Main:738 | Posit ledger (i)–(xvi); (vii) A5; (viii) site factorization "the dynamics alone has not been shown to select the identification"; (xiv) measurement independence; (xv) finite capacity | paper on `main` |
| `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` (FrozenSourcing); `derivedOI_qm_iff_phaseFree` (RouteB) | The stated access sources no quarter phase and no dense control. Under `DerivedOI`, QM ⇔ phase-free richness. | kernel (negative) |
| `three_of_nativeGate`, `dim_of_nativeGate` (CompositeDimension); DIM-1 result note | d ∈ {1,3}, and d=3 with an entangling native gate. The named premises are local tomography (`W d`), `eball d`, the full effect set (`maxCone`), a common NOT and a native gate. | kernel; conditional |
| `three_of_nativeGateOf` (K1Bridge) | The relative form, with `maxConeOf avail` under OG-1's four hypotheses | kernel; conditional |
| `pairCone_eq_Q3_of_drive_maxCone` (EqvK2MaxCone) | The pair cone equals Q3, given drive and `maxCone` | kernel; #914 row 5 "O (conditional theorem)" |
| `not_boundaryTransitive_flow` (OrbitGeneration); `relStrictConvex_of_supporting_singleton` (KInfFoundations) | Drive ⇏ Trans; singleton faces give relative strict convexity | kernel |
| `qm_of_oiPlusMin`, `oiPlusMin_of_qm` (MinimalRepertoire); `genTheory_qm_of_quantumArchitecture` (SubstratumSource); `denseFiniteQM_of_denseControl` (DenseInstrumentBridge) | Assembly theorems once a resource is granted | kernel, K/C or C per #914 rows 2, 3 and 10 |
| `ensemble_underdetermined` (StochasticInterface) | (Obs, μ) is not sourced | kernel (negative bound) |
| `born-sel-measure-1059-20261130/REPORT.md` (BSM-1) | The dynamics constrains the probability law without selecting it, for d=3 and q prime | paper on `main`; preserved with non-author model review (its PRESERVATION) |
| `complex-carrier-20261126/REPORT-r2.md` | A tamed commuting J exists iff the energy is positive definite, and is then unique. It is nonlocal. Identifying it with the carrier needs H-PF. | on `main`, WIP/UNVERIFIED header; delta review ACCEPT WITH NITS recorded in PRESERVATION; treated as U* by PLAN §2 unless its record's verification status says otherwise at execution |
| `lift-914-20261128/REPORT.md` (in `feca0cd4`, an ancestor of `D`) | The exact LIFT contract is obstructed; L3 is open | paper on `main`, independent ACCEPT |
| `round-dim-1-dimension-selector/result.md` | DIM-1-SELECTOR-PROVED, with its premises named | native round record |

All kernel identifiers above were located in `verification/lean-mathlib/OIBridge/` at `D`.

## 3. Inputs off `main` (standing as each record states it)

| Input | Commit, branch | Result used (not upgraded) | Standing |
|---|---|---|---|
| AOP-KIN r1 | `442fca84`, `research/aop-kin-914-20261130`, draft PR #1678 | Verdict QM-SELECTED-MODULO {FP-4}: Σ_MM selects complex kinematics at Λ-C modulo FP-4. FP-4 is NOT-INDEPENDENT and ABSENT-AT-BOUND. No-signalling follows from FP-5 with FP-3 (DV-6, a paper derivation). Two controls failed: K-BALL (PK-CONT's Q2 void) and the PK-REL real-QM cell. The premise scores and theory cells for the panel are also used. | model-written; r0 result review ACCEPT-WITH-NITS; r1 "awaiting independent non-author review" |
| FACT-PHYS r1.1 | `a919890e`, `research/fact-phys-914-20261130` | Lemma A (exact, paper): no relabelling-covariant criterion on (shape, βφβ⁻¹, β_*μ), μ φ-invariant, selects under E0 an identification in which the dynamics couples sites. Formal line L0 VOID (D-1); computed line L4 NOT-JUSTIFIED. Named candidates H-TT, H-PREP and H-OBS. | model-written; delta check ACCEPT-WITH-NITS of r1 |
| MIX-PHYS r1.2 | `13929ede`, `research/mix-phys-914-20261130` | Scope E: MODIFICATION-NEEDED at E6 (single-cycle ergodicity fails for the exact linear rule). No scope-E result consumes an axis-T (Haar) property. Scope P: INCONCLUSIVE, provisional. | model-written paper derivation awaiting independent review |
| A5-PHYS rev 1.1 | `5990f8fa`, `research/a5-phys-1049-20261130` | D1 INCONCLUSIVE. No independent physical justification of fundamental linearity was identified. The strongest unflagged forced property is AFF_*. Approximate linearity holds about the mid-alphabet background, for the rounded rule under flag MS3. | WIP/UNVERIFIED, awaiting result review |
| BSM-2 rev 2 | `0ff05200`, `research/bsm2-1059-20261130`, draft PR #1677 | Line 7 INCONCLUSIVE. P4's physical support ABSENT overall; Q-T T-FAIL; RC-3 fires. | model-written; delta check answered |
| CAP-PHYS rev 2.1 | `21d74d62`, `research/cap-phys-914-20261130` | L4 INCONCLUSIVE. No route justifies K-IND(0). CK-2 was not run (disclosed). | model-written; reviews of rev 1 and rev 2 recorded |
| #1211 unit 1 (BRIDGE-UNIT1 r5) | `820519cf` (handoff snapshot, not on `main`) | Findings FI-1, F4 and the phase-into-mixing folding | model-reviewed, ACCEPT WITH NITS (c.6742071797) |
| #914 dependency matrix | Issue body, read 2026-11-30 | Row statuses 1–21, endpoints F1 and F2, §4's extension requirements | planning record; scientific status per its sources (§A.45 rule 1) |

## 4. §A.42 item 8 trace (every off-`main` reference, classified by the claim it serves)

| Reference | Claim in PLAN it is attached to | Classification |
|---|---|---|
| AOP-KIN `442fca84`, PR #1678 | Plan-time categories of L6, L7, L9–L13; panel cells in C-3; C-7 for R-MM | Support off `main`: a gap for any established claim. In this plan it supports only plan-time U* and H labels, which PLAN §2 keeps below E. Execution re-reads the record. No claim of this unit may be stated as established on it. |
| FACT-PHYS `a919890e` | L9's (viii) entry; PT-8 | Support off `main`, used at U* (Q-O5) |
| MIX-PHYS `13929ede` | I-MIX at L1 | Support off `main`, used at U* |
| A5-PHYS `5990f8fa` | I-A5 at L1; PT-8 | Support off `main`, used at U* |
| BSM-2 `0ff05200`, PR #1677 | L18 | Support off `main`, used at U* |
| CAP-PHYS `21d74d62` | L2, L8 | Support off `main`, used at U* |
| BRIDGE-UNIT1 `820519cf` | L5 (FI-1), PT-4 | Provenance. L5's deciding support is the kernel negatives on `main` (§2). |
| #914 c.7284869131, #1211 body and comments | Authorization; accountable Issue; Q-O1 | Provenance (planning records; §A.45 rule 1) |
| #914 body | Row statuses quoted in L14–L20 | Provenance. Each row's status is read from the kernel or the record it cites on `main` (§2). |

**Closure before landing.**
- No result of this unit lands as established while any deciding link is U*.
- An off-`main` input that a landed claim needs lands on `main` no later than that claim (§A.42 item 2). Otherwise the claim is narrowed, which PLAN §8's PROVISIONAL-ON-INPUTS marks.

## 5. Sources within the literature bound

These are the arXiv records that AOP-KIN §1 confirmed on 2026-11-30, re-confirmed at execution before use:
- Hardy (quant-ph/0101012)
- Chiribella, D'Ariano, Perinotti (arXiv:1011.6451)
- Masanes, Müller (arXiv:1004.1483)
- Barrett (quant-ph/0508211)
- Hardy, Wootters (arXiv:1005.4870)
- Gross, Müller, Colbeck, Dahlsten (arXiv:0910.1840)
- Müller, Masanes (arXiv:1206.0630)
- Garner, Müller, Dahlsten (arXiv:1412.7112)
- Barnum, Müller, Ududec (arXiv:1403.4147)
- Renou et al. (arXiv:2101.10873)
- Janotta, Hinrichsen (arXiv:1402.6562)

Main's references [55] and [56] support the classical-dimension obstruction. Each link may add at most one further source, confirmed first-hand.

## 6. Not determined at plan time

- Whether the result reviews of AOP-KIN r1, MIX-PHYS r1.2, A5-PHYS rev 1.1, BSM-2 rev 2 and CAP-PHYS rev 2.1 are final.
- The guiding PRs of FACT-PHYS, MIX-PHYS, A5-PHYS and CAP-PHYS (none located by head branch).
- The standing that I-FP4 and I-CX will have when Stage 2 starts.
- The exact hypotheses of `qm_of_oiPlusMin` and `genTheory_qm_of_quantumArchitecture` beyond #914's status keys. They are read at execution as part of C-1.
