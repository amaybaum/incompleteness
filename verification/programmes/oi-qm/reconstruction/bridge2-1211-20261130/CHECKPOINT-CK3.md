# OI-QM-BRIDGE-2: checkpoint CK-3, assumption reduction

## Standing

- **What this is.** PLAN §5 Stage 3, as extended by amendment A1 (`d7fa9618b239be8ee904c915d93af82608333f30`, confirmed at PR #1681 comment 7288868968).
  - Controls C-9 to C-12 are run first.
  - PLAN §6 is then applied to every non-owned member of R-CH/a, R-CH/c, R-MM/v1 and R-MM/v2.
  - A §A.31 skepticism pass is recorded beside every favourable outcome.
  - Model-written and paper-only: kernel source at `D`, published texts read first-hand (CK-2a §2, CK-2b(i) §1), and derivations on paper marked [P-here].
  - No premise is adopted. No member is introduced.
- **Plan and amendment.** Plan frozen at `84b763b946c48a17b8552516195d17af6bf51684`; A1 as committed. "A1 §n" refers to A1.
- **Previous checkpoints.** CK-2a `4a359109`, CK-2b(i) `68b60f6b`, CK-2b(ii) `d46c3bf0`, CK-2c `5d1e0a44`. None is changed here.
- **Authorization.** #914 comment 7288634897 (`amaybaum`, 2026-11-30T18:57:55Z), quoted in A1.
- **Pin.** `D` = `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.

## Goal link (§A.47)

As frozen: #1211 (Foundational), through #914 F2. This checkpoint decides, for each member of the four reduced T_conds, whether it is necessary, redundant, derivable, weakenable or a unification candidate, in A1 §2's terms.

## R-CH's rank (A1 §3)

R-CH/a and R-CH/c rank first jointly under PLAN §4, decided at step 1 (CK-2c). CK-2c finding F-B1 holds: step 1 counts open links, and R-CH's imported quantum structures close its links. The owner's words: "filling explanatory gaps with imported quantum structures does not constitute an independent reconstruction."

## 1. Controls (A1 §6), run before any label

| Id | Known answer (A1, frozen) | Obtained | Result |
|---|---|---|---|
| C-9 | NS DERIVABLE from FP-3(a), every hypothesis of Barrett's Corollary 1 matched to T_cond \ {NS} or an E link | See the C-9 note below the table. | PASS |
| C-10 | Not derivable from {FP-1, GPT-AFF(a)(b)} alone, by the ball with the sharp family and the unit, which consists of effects and is not mixing-closed; "the countermodel fails R5′" | **Decisive part: obtained.** `not_fullEffects_of_orbit` (EffectSpace): `EffectsOn (eball d) (sharpUnitFamily d)` and `¬ MixingClosed (sharpUnitFamily d)`; the ball satisfies FP-1, and the family's effects are affine (GPT-AFF). **Clause "the countermodel fails R5′": not obtained.** See the C-10 note below the table. | **FAIL** (the R5′ clause). Under A1 §6 this voids the reduction labels of R-MM/v2 only. |
| C-11 | For each of C(i) to C(v) in R-CH/a: rules 1 and 2 do not fire; rule 4's countermodel exists | `five_way_minimality` (RankGapTheory) gives, for each condition, a `FiniteOperationalTheory (Fin 2)` satisfying the other four and `RealizesSealedOICore` and failing that condition. The witnesses are `validity_independent`, `inert_independent`, `control_independent`, `closure_cell_closed` and `levelOne_independent'`. By `physical_of_exactAll` each fails `ExactAllFiniteEndomorphicQuantumOps`, so T-M fails. A theory satisfying the other four and failing the condition refutes rule 1 (derivation) and rule 2 (redundancy). | PASS |
| C-12 | PK-CONT(a) in R-MM/v1 and v2: rules 1 and 2 do not fire; rule 4's countermodel exists | Classical probability theory satisfies the rest of Σ_MM and R5′ and MEAS-MIX, and fails PK-CONT(a), T-U and T-F. The justification is below the table. | PASS |

**C-9 note.**
- Corollary 1 is proved inside Barrett's framework. Its proof uses Assumption 4 and a further step: "the probability of oB is thus independent of the operation on system A". That step is the temporal step: an outcome's probability is fixed by the state at the time of the outcome, so a later operation does not affect it.
- **Matching:**
  - Assumption 4 ↔ FP-3(a), as frozen (CK-2b(i) §3.1).
  - The temporal step ↔ GPT-AFF(b) ("every outcome probability is an affine function of the state").
  - Summation over an operation's complete set of outcomes giving 1 is read as part of the meaning of "outcome probability" (reading R-3-1, §6), not as a separate premise.
- **FP-5 is not needed.** Its content, that preparation statistics do not depend on later observation choices, is carried here by GPT-AFF(b). This is consistent with its removal at CK-2c.

**C-10 note.**
- **[P-here] the countermodel satisfies R5′.** R5′: "If a state is not completely mixed, then there exists at least one state that can be perfectly distinguished from it" (Masanes–Müller 1004.1483v4).
  - On the ball, each interior state is completely mixed.
  - Each boundary state b is perfectly distinguished from −b by the measurement {sharpEff(b), u − sharpEff(b)}, and u − sharpEff(b) = sharpEff(−b) lies in the family.
- **Agreement with the source.** This matches Masanes–Müller's Lemma 9 proof, in which R5′ yields exactly the tight (sharp) effects, and the full effect set needs "since they generate the set of all effects", i.e. mixing.

**C-12 justification.** Masanes–Müller: the characterization concludes "the only possibilities are CPT and QT", without continuity. CPT satisfies Requirements 1–5. Chiribella et al.: Axiom 2 (= R5′) "is satisfied also by classical" theory. Classical measurement mixing holds. CPT's capacity-2 reversible group is finite, so not connected.

**C-10 failure handling (A1 §6).**
- Checked against its source: the R5′ clause is A1's own explanatory clause, not drawn from a source. The kernel theorem does not state it, and the [P-here] argument above refutes it. It is a defect in the frozen expected value.
- The failure voids the reduction labels of R-MM/v2 only. CK-2c is untouched. R-MM/v1 is not affected, since C-10's row names v2 only.
- R-MM/v2 is reported in §3 as a **computed line for the owner's decision, not as the outcome**, following the FACT-PHYS precedent.
- **The finding** that MEAS-MIX is not derivable from R5′ with FP-1 and GPT-AFF on the ball bears on Q-RED R-3 (closure of the measurement set), which AOP-INTERFACE-2 owns. Under A1 §1 it is passed to AOP-INTERFACE-2 as an input and recorded here as **OPEN (owned)**.

## 2. Formal reduction labels (PLAN §6, first match; A1 §2 mapping)

Order within each route: IQ, then H at ABSENT-AT-BOUND, UNDETERMINED, PARTIAL and SUPPORTED. Each label is relative to its own T_cond (A1 §1). Owned members take the owning unit's outcome.

### 2.1 R-CH/a (CMK, C(i)–C(v))

| Member | Category | Label | A1 term | Basis |
|---|---|---|---|---|
| CMK | IQ | OPEN | — | Every other member is stated over `Matrix A A ℂ` (CK-2b(i) §3.3), so no model of T_cond \ {CMK} is definable and rule 4 cannot be witnessed. No derivation of CMK from the others exists, since they presuppose it. Missing step: a statement of C(i)–C(v) independent of the complex-matrix setting. |
| C(i) | IQ | NECESSARY-RELATIVE | necessary | C-11 (`validity_independent`) |
| C(iii) | IQ | NECESSARY-RELATIVE | necessary | C-11 (`inert_independent`) |
| C(iv) | IQ | NECESSARY-RELATIVE | necessary | C-11 (`control_independent`). Rule 3 did not fire. See the C(iv) note below the table. |
| C(v) | IQ | NECESSARY-RELATIVE | necessary | C-11 (`closure_cell_closed`) |
| C(ii) | H, ABSENT-AT-BOUND | NECESSARY-RELATIVE | necessary | C-11 (`levelOne_independent'`) |

**C(iv) note: a weakening candidate that did not meet rule 3.**
- **Candidate.** a′ = PhaseFreeRichness: at every level some pair is continuously driven, and every exchange is available.
- **Implication from C(iv).** C(iv) implies it in the kernel (`elementary_of_control`, then `phaseFree_of_elementary`, used in `oiPlusMin_of_qm`).
- **The route still closes with a′.** With C(v), the route closes by `control_of_phaseFree`.
- **What is missing.** A separating witness (a′ without C(iv)) was not located at `D`. Such a witness must also fail C(v), because `control_of_phaseFree` would otherwise restore C(iv), and it must lie at a carrier with fewer than three states per level (`control_at_level`).

### 2.2 R-CH/c (CMK, QA)

| Member | Category | Label | A1 term | Basis |
|---|---|---|---|---|
| CMK | IQ | OPEN | — | as in R-CH/a |
| QA.drives | IQ | NECESSARY-RELATIVE | necessary | Countermodel: OI's own monomial class `substratumClass` (details below the table) |
| QA.arch | IQ | OPEN | — | no derivation or countermodel located at `D` |
| QA.context | IQ | OPEN | — | as above |
| QA.label | IQ | OPEN | — | as above |
| QA.dagger | IQ | OPEN | — | as above |

**The QA.drives countermodel, `substratumClass`.**
- `substratumClass_arch`, `substratumClass_contextStable`, `substratumClass_labelInvariant` and `substratumClass_daggerStable` hold (StructuralClosure).
- `substratumClass_not_drivesElementary` holds.
- Its generated theory `substratumTheory (Fin 2)` is not phase-free (`substratumTheory_not_phaseFree`, RouteB). Exact QM implies phase-free richness (`oiPlusMin_of_qm`), so it is not QM, and it fails T-M and T-U.

### 2.3 R-MM/v1 (formal; C-9 and C-12 pass)

| Member | Physical score | Label | A1 term | Basis |
|---|---|---|---|---|
| FP-4 | ABSENT-AT-BOUND | owned: AOP-INTERFACE-2 F-1 | — | ELIM as an explicit premise of Σ_MM; DERIV from R5′ with MEAS-MIX and Requirements 1–4 (MM Lemma 9), logical content retained; unit INCONCLUSIVE; PROVISIONAL-ON-INPUTS |
| FP-2 | PARTIAL | OPEN | — | no infinite-dimensional countermodel satisfying the rest, and no derivation, located within the bound |
| FP-3(a) | PARTIAL | OPEN | — | no countermodel or derivation located |
| FP-3(b) | PARTIAL | OPEN | — | The quaternionic-composite lead (COMPLEX-PHYS, BGW arXiv:1606.09331) fails PK-LOC, so it is not a countermodel to T_cond \ {FP-3(b)} |
| NS | PARTIAL | **DERIVABLE** | derivable | C-9: from FP-3(a) and GPT-AFF(b), by Barrett's Corollary 1 (E-PUB) |
| PK-LOC | PARTIAL | NECESSARY-RELATIVE | necessary | Countermodel [P-here, on published cells]: see the PK-LOC note below the table |
| CP-SUBS | PARTIAL | OPEN | — | no countermodel or derivation located |
| PK-CONT(b) | PARTIAL | OPEN | — | no countermodel or derivation located |
| PK-CONT(a) | SUPPORTED in its source's terms (AW-1) | **WEAKENABLE** | weakenable | a′ = **NCB**; see the PK-CONT(a) note below the table |
| GPT-AFF(a) | SUPPORTED | OPEN; annotation UNIFICATION-CANDIDATE (with FP-1) | potentially a common principle | no derivation either way. Common property quoted from both frozen dossiers: Barrett's "biased coin" (CK-2b(i) §3.1, GPT-AFF and FP-1) |
| GPT-AFF(b) | SUPPORTED | OPEN | — | It carries the temporal step of C-9; no countermodel or derivation located |
| FP-1 | SUPPORTED | OPEN; annotation UNIFICATION-CANDIDATE (with GPT-AFF(a)) | potentially a common principle | Rule 3 was considered and fails skepticism check 2; see the FP-1 note below the table |

**PK-LOC note.** The countermodel is real-vector-space QT with its reversible transformations restricted to the identity component SO(n).
- It keeps every member of T_cond \ {PK-LOC}: FP-1, GPT-AFF, FP-2, FP-3(a)(b) (real composites are real), NS, CP-SUBS, PK-CONT(a) (connected), PK-CONT(b) (SO(n) is transitive on real rays for n ≥ 2), and FP-4 (all effects).
- It fails PK-LOC (Hardy–Wootters) and T-F.
- Full real QT with O(n) is not used: it fails PK-CONT(a) as frozen.

**PK-CONT(a) note: the weakening.**
- **a′ = NCB.** "Some system of capacity 2 has more than two pure states."
- **Implication (reading R-3-2).** a ⇒ a′ relative to T_cond \ {a}: with PK-CONT(b), a capacity-2 system's pure states form one orbit of a connected group, and that orbit has at least two points. So it is a connected infinite set [P-here].
- **Separating witness.** a′ ⇏ a: the square gbit, with four pure states and the finite dihedral group transitive on them.
- **The route still closes with a′.** Masanes–Müller characterize all theories satisfying Requirements 1–5 without continuity: "the only possibilities are CPT and QT". By their Theorem 4, the only GPT with d₂ = 1 satisfying the requirements is CPT, and CPT's capacity-2 system has two pure states. So a′ excludes CPT, leaving QT (E-PUB, hypotheses matched in CK-2b(ii) §3, continuity aside).
- **Import test on a′.** Guard pass. The motivation is frozen from Müller–Masanes 1206.0630v4, Postulate 1 ("Alice can encode any spatial direction x ∈ Rd into some state"). That names no quantum target and fixes no value by reference to QM (I-1 to I-6 pass). Physical score: PARTIAL. Empirical: CONSISTENT.

**FP-1 note.**
- **Candidate.** a′ = "the state set is closed", with convexity recovered from GPT-AFF(a).
- **Why it fails.** That recovery needs the premise that a mixed preparation's state is the convex combination of the component states, i.e. that states are their statistics. That premise is not among the frozen conjuncts, so it fails skepticism check 2 and the outcome is entered as OPEN (A1 §7).

## 3. R-MM/v2: computed line (not the outcome; C-10 voids the formal labels)

These are computed as if C-10 had passed, for the owner's decision on Q-B3-1. They are not reduction labels.

| Member | Computed | Basis |
|---|---|---|
| R5′, MEAS-MIX (relation to FP-4) | owned | AOP-INTERFACE-2 F-1; I-9 OPEN at Q-RED R-2 and R-3 |
| MEAS-MIX (against the rest of T_cond) | OPEN (owned) | The ball countermodel satisfies R5′, FP-1 and GPT-AFF and fails MEAS-MIX, and so fails T-M through FP-4's content. Whether this decides Q-RED R-3 is AOP-INTERFACE-2's question (A1 §1). Annotation UNIFICATION-CANDIDATE with FP-1 and GPT-AFF(a): the frozen MEAS-MIX statement ("a coin-toss mixture of two available measurements, coarse-grained, is an available measurement", CK-2c §2) and FP-1's dossier both name Barrett's coin toss. |
| R5′ | OPEN | no countermodel to T_cond \ {R5′} or derivation located outside the owned relation |
| NS, PK-LOC, PK-CONT(a), GPT-AFF, FP-1, FP-2, FP-3, CP-SUBS, PK-CONT(b) | as in v1 | Each argument in §2.3 uses no member that differs between v1 and v2. The exception is PK-CONT(a)'s closing step, which in v2 uses MM Lemma 9 (with MEAS-MIX) in place of Requirement 5. |

## 4. Skepticism passes (A1 §7), one per favourable outcome

Checks: (1) hidden premises; (2) premises in T_cond or E links; (3) the C-3 panel; (4) import leakage.

| Outcome | (1) | (2) | (3) | (4) | Entered |
|---|---|---|---|---|---|
| NS DERIVABLE (v1) | The temporal step and normalization were found. Temporal step matched to GPT-AFF(b); normalization read as definitional (R-3-1) | FP-3(a), GPT-AFF(b) | NS's content is retained, so the panel's exclusions are unchanged | none | DERIVABLE, with R-3-1 disclosed |
| PK-CONT(a) WEAKENABLE to NCB (v1) | MM's characterization is stated without continuity ("all the analysis in this work is done without imposing continuity"). It uses Requirements 1–5 and the framework, all in T_cond. Theorem 4 is located. | yes, together with a′'s dossier | Classical bit: excluded by a′. Boxworld and D×D: they satisfy a′ but are excluded by the characterization (E-PUB: only CPT or QT). Real and quaternionic QT: excluded by PK-LOC. PR box: excluded with boxworld. | none; a′ passes the import test | WEAKENABLE, with R-3-2 disclosed |
| UNIFICATION-CANDIDATE, GPT-AFF(a) with FP-1 (v1) | none (an annotation, not a derivation) | both are members; the quotes come from frozen dossiers | not applicable (nothing removed) | none | entered |
| FP-1 WEAKENABLE to closedness (v1) | needs "state = statistics" | **fails check (2)** | — | — | OPEN |
| A1 §5 statement (v2: FP-4 replaced by R5′ and MEAS-MIX) | MEAS-MIX is unstated in MM (AW-AIF2-1, BORDERLINE), printed with it | scores from CK-2a X3 and CK-2c §2 | not applicable | none | **"from ABSENT-AT-BOUND to PARTIAL, logical content retained (derived by Masanes–Müller Lemma 9; owning unit's outcome: ELIM as an explicit premise, DERIV)"**. It is generated from the scores, not from v2's void labels. R5′ and MEAS-MIX are PARTIAL and are not physically justified. |

No DERIVABLE-CANDIDATE outcome arose.

## 5. Findings (§A.31; reported to CK-4, no earlier record changed)

- **F-R1. R-MM needs no continuity, only a non-classical bit (NEW).**
  - Masanes–Müller's characterization (CPT or QT, without continuity) lets PK-CONT(a) weaken to NCB.
  - In OI the substratum update is discrete (posit (xvi); Main:276), and AW-1 confined every continuity member to the completion. NCB is a statement about the number of pure states, not about continuity in time, so that conflict is removed for R-MM.
  - The continuity of the reconstructed theory's evolution (T-U) follows from the characterization, not from a premise. The completion clause of L20 stays U.
- **F-R2. NS is derivable within R-MM/v1 (CONFIRMING; C-9).** It follows from FP-3(a) and GPT-AFF(b). CK-4 reports that this bears on L10's CK-2c category (U, lead on #914) without revising CK-2c. What OI lacks is a source for FP-3(a) (the operational separation of subsystems), not NS itself.
- **F-R3. R-CH's import is its setting (NEW for this unit).** Every R-CH condition is stated inside the complex-matrix setting, so CMK cannot be reduced or tested for necessity by a countermodel (OPEN).
  - In R-CH/c, OI's own `substratumClass` satisfies every QuantumArchitecture field except the elementary drives (kernel).
  - So, given CMK, the gap between OI's stated class and quantum theory in that variant is exactly the continuous transition flows, the "drives" (#914 rows 8 and 9).
- **F-R4. A weakening candidate for full reversible control (ELABORATING).** Given C(v), the kernel's `control_of_phaseFree` recovers C(iv) from phase-free richness. Rule 3 needs a separating witness, which is not located, so the label stays NECESSARY-RELATIVE.
- **F-R5. MEAS-MIX against R5′ (ELABORATING, passed to AOP-INTERFACE-2).** The ball with the sharp family satisfies R5′ and not MEAS-MIX. Recorded as OPEN (owned), for Q-RED R-3.
- **F-R6. A1 C-10 defect.** The clause "the countermodel fails R5′" is false (§1). Disclosed. It voids R-MM/v2's formal labels only.

## 6. Readings and deviations (disclosed)

- **R-3-1.** Normalization over an operation's complete set of outcomes is part of the meaning of "outcome probability" in GPT-AFF(b) and FP-3(a). It is not a separate premise. C-9 and NS's label depend on this reading.
- **R-3-2.** PLAN §6 rule 3's "a ⇒ a′ is proved" is read relative to T_cond \ {a}. Without that reading, PK-CONT(a)'s weakening to NCB would not qualify, because a connected group alone does not imply more than two pure states.
- **DV-1.** R-MM/v2 is reported as a computed line under C-10's failure (§3). This follows the frozen failure rule; no label is entered for v2.
- **DV-2.** Each member is reduced singly against the full T_cond (PLAN §6). Joint removals, for example NS together with PK-CONT(a)'s weakening, are not assessed.

## 7. Owner questions

- **Q-B3-1.** C-10 failed only on its explanatory R5′ clause. Should a replacement control C-10′ be approved under §A.41? It would consist of the decisive clause alone, with the corrected note that the countermodel satisfies R5′. If approved, R-MM/v2's labels would be entered from §3. If not, CK-4 reports v2 through its computed line only.
- **Q-B3-2.** Confirm or reject readings R-3-1 and R-3-2. Under rejection:
  - NS becomes DERIVABLE-CANDIDATE (OPEN) under R-3-1's rejection;
  - PK-CONT(a) becomes NECESSARY-RELATIVE under R-3-2's rejection (by C-12).

## 8. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| A1 `d7fa9618`; PR #1681 c.7288868968 | scope, controls, guard | this unit's own record (confirmed amendment) |
| #914 c.7288634897 | authorization | provenance (owner record) |
| AOP-INTERFACE-2 `2b19aad1` | FP-4's owned outcome; R5′; MEAS-MIX; Q-RED R-3 | support off `main` (accepted, unlanded): PROVISIONAL-ON-INPUTS |
| COMPLEX-PHYS `b5cd7e72` | the FP-3(b) lead | provenance (not used for a label) |
| arXiv 1004.1483v4, quant-ph/0508211v3, 1011.6451v3, 1206.0630v4, 1005.4870v1 | E-PUB, countermodels, a′'s motivation | external published support |

## 9. Not done here

- No CK-4 verdict text.
- No change to the ranking, CK-2c, controls C-1 to C-8, any score or any category.
- No premise adopted.
- No reduction of R-CH/b, R-K or R-TRIV, or of members owned by sibling units.
