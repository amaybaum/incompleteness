# OI-QM-BRIDGE-2: checkpoint CK-2c, assembly, closure and ranking

## Standing

- **What this is.** PLAN §5 Stage 2, CK-2c. It covers:
  - T_cond for each route and variant;
  - the closure check against every closure structure (PLAN §1, §4);
  - the §4 ranking, with C-3's exclusion requirement applied;
  - the §8 outcome generated from the table.

  Model-written and paper-only. No reduction label is assigned (CK-3).
- **Plan.** Frozen at `84b763b946c48a17b8552516195d17af6bf51684`, PR #1681.
- **Previous checkpoints.**
  - CK-2a `4a3591096e3601a1d6bf6231a1d86a04d5b93042` (controls, all PASS).
  - CK-2b(i) `68b60f6bddac8503cd911d4fcd8227fa9a8f1a38` (members).
  - CK-2b(ii) `d46c3bf0d7dbc1da26a4a1cfa7efda550f240777` (links).
  - No CK-2 label is changed here (PLAN §10). Link categories that depended on owned inputs are now resolved from those inputs (§1).
- **Resumption.** #914 comment 7288246026 (`amaybaum`, 2026-11-30T18:42:26Z), quoting the owner: "BRIDGE-2 — Begin final integration. All three sibling results are now accepted. Proceed with the final conditional reconstruction and assumption-reduction analysis." The owner's own requirements for the integrated report are quoted in §7.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
  - `main` has since moved to `1430568f` (#1679 and #1680).
  - Their Main change is the scoped Lemma A statement, at Main §4.5 (viii), plus the removal of the C2-mixing condition. No line this checkpoint cites changes its content.
  - Item (viii)'s strengthened statement (no invariant criterion selects the identification) agrees with CK-2b(ii)'s use of FACT-PHYS Lemma A. It becomes support on `main` for that clause.

## Goal link (§A.47)

As frozen in PLAN: #1211 (Foundational), through #914 F2. This checkpoint decides which assembly is strongest under §4, which closure structures each assembly reaches and at which interface, and the §8 label.

## 1. Accepted sibling inputs, consumed (PLAN §3, §5)

**Reading R-2c-1.** PLAN §3 fixes an explicit mapping only for I-APPROX. I-FP4 and I-CX are "consumed at the standing their records reach". Premises that a sibling record supplies for a link it owns are carried here as members and re-tested under PLAN §2, as the I-APPROX mapping does. Each sibling's own results are paper derivations off `main`, so they enter at U*. The published theorems they cite enter as E-PUB only where confirmed first-hand.

**I-FP4: AOP-INTERFACE-2**, accepted at `2b19aad19f3856c5d806ebcc952636399799a1eb` (REPORT r1; acceptance #914 comment 7287619844).
- **Unit label:** INCONCLUSIVE.
- **Stated access:** under stated access, in both kernel models, only classical measurements are available (its (α)), and no stated-access cell reaches the reconstruction (its (γ)).
- **FP-4:** FP-4 is derivable from Requirement 5′ with measurement-mixing closure (Masanes–Müller Lemma 9). This is ELIM as an explicit premise only; its logical content is not eliminated.
  - Requirement 5′ is Chiribella et al.'s Axiom 2: "Every state that is not completely mixed can be perfectly distinguished from some other state" (1011.6451v3, confirmed here first-hand).
  - Measurement mixing is unstated in Masanes–Müller (AW-AIF2-1).
- **W-CONE:** DIM-1's cone needs one-sided certainty, C-a(cone), together with a control premise (ABSENT-AT-BOUND). FP-4 needs full sharpness, C-a(sharp). Both are undetermined.
- **Ball geometry** reduces to the control premise (`eq_qBall_of_boundaryTransitive`; dense boundary orbit).
- **I-9** is OPEN at Q-RED R-2 and R-3.

Effect here:
- **L5:** U in every route; the stated access supplies classical measurements only.
- **L6:**
  - in R-MM, closed by member FP-4 (H, ABSENT-AT-BOUND, CK-2a X3);
  - in variant R-MM/v2, closed by Requirement 5′ and measurement mixing instead (§2);
  - in R-K, closed by MAXC (H, ABSENT-AT-BOUND, by the same import test as FP-4).
- **Phase ambiguity:** C-b, the open finding of #914 c.7286848840, is used by no link here.

**I-CX: COMPLEX-PHYS**, accepted at `b5cd7e721ba0913ba165770b564e3ecd6688b3a8` (#914 comment 7287788745).
- **Result:** SELECTED-MODULO at Λ-C (= this plan's I-3) by two sets.
  - Σ_EOBS = {CX-EOBS, FP-1, FP-2}, with M = ∅. Observability of energy selects complex QT within the three-fold way, by a published theorem of Barnum, Müller and Ududec.
  - Σ_COMP = {PK-LOC, FP-3, FP-1, FP-2}, with M = {SF}. Local tomography with same-theory composition excludes real and quaternionic QT at two qubits by exact counting, under the single-factor reading.
- **What it does not give:**
  - No selection at Λ-L.
  - Neither selecting principle is supplied by the present access.
  - The null-mode obstruction on OI's lift is untouched.
- **Markers:** AW-CPHYS-1 (OI's lift supplies only a dynamics-defined complex structure) and AW-CPHYS-2 (a Λ-L selection of C over H is a no-restriction premise of FP-4 type).

Effect on L13 (T-F) at I-3:
- **R-MM:** E-PUB (Masanes–Müller) given Σ_MM. By the frozen PLAN §3 it stays U through L10. Σ_COMP is contained in R-MM's members up to SF and supplies no route that avoids L10.
- **R-K:** the pair cone Q3 (K2) carries the complex two-qubit cone given its hypotheses. Beyond the pair it needs Kₙ, so U.
- **R-CH:** IQ (CMK).
- **OI supply:** none (COMPLEX-PHYS, "NOT-SUPPLIED"/"OPEN").

**I-APPROX: APPROX-2**, accepted at `4d8a7126b84d255b5b526bbaf2374f90f6190be0` (CK-4-VERDICT r1.1; #914 comment 7288246026). Verdict ONE-DIRECTION (A). Under the frozen mapping of PLAN §3:
- (A) at I-2 is REPRESENTED-ONLY.
- (B) is not obtained, so the link is U.
- IQ-KIN lies on every (B) route, consistent with CK-2a X1.
- There is no "(B)-only" result to print.

Dependencies routed to this unit:
- **AW-APX2-2, instantaneous interventions (R-TICK (I)).** An idealization unless independently justified. Carried on T-O's operations clause (L5, L20).
- **AW-APX2-5, a prepared hidden prior μ_H as part of the realization datum.** In tension with the wording of ledger item (iv), "the maximal-entropy invariant measure compatible with the observer's records". Carried on L1 (posit (iv)) and on T-B(sub).

The owner's question about record-forming preparation is recorded only (§7).

## 2. T_cond per route and variant (PLAN §4)

None of the routes closes (§3). T_cond(R) is therefore the minimal member set under which R's non-U links close at the highest interface each reaches, which is I-3. Minimality was checked one member at a time. All routes share ledger posits (L1) and (xv) (L2).

| Route or variant | T_cond (conjuncts) | Removed as non-minimal (reason) |
|---|---|---|
| R-MM/v1 | GPT-AFF(a)(b), FP-1, FP-2, FP-3(a)(b), NS, PK-LOC, CP-SUBS, PK-CONT(a)(b), FP-4 | FP-5 (no Masanes–Müller hypothesis; CK-2b(ii) F-2); H-OBS (closes no link; F-5) |
| R-MM/v2 | as v1 with FP-4 replaced by R5′ (Requirement 5′) and MEAS-MIX (measurement-mixing closure) | as v1 |
| R-K | KW, BALL, NOT, GATE(a)(b)(c), ENT, MAXC, hH1, hadd/hsmul, hH2, hA, GPT-AFF | KINF-D, KINF-T (unproductive as frozen; F-1); H-OBS |
| R-CH/a | CMK, C(i), C(ii), C(iii), C(iv), C(v) | H-OBS |
| R-CH/b | CMK, IMPL-LOC(G)(C)(L), PFR(a)(b), EMB-OBS(R)(L)(M) | H-OBS |
| R-CH/c | CMK, QA(arch, context, label, dagger, drives) | H-OBS |

**Members carried from I-FP4 (R-MM/v2), re-tested under PLAN §2.**

| Member | Statement | Import test | Physical score | Notes |
|---|---|---|---|---|
| R5′ | "Every state that is not completely mixed can be perfectly distinguished from some other state" (Chiribella et al. Axiom 2; MM Requirement 5′) | guard pass; I-1 to I-6 pass (the source notes it holds for both quantum and classical theory) | PARTIAL | The sibling scored it Q1 INDEPENDENT, Q3 PARTIAL |
| MEAS-MIX | a coin-toss mixture of two available measurements, coarse-grained, is an available measurement | guard pass | PARTIAL; same coin-toss content as FP-1, but unstated in Masanes–Müller (AW-AIF2-1, BORDERLINE) | Overlaps FP-1 and GPT-AFF(a); a unification candidate for CK-3/CK-4 |

## 3. Closure check (PLAN §4 closure rule)

**Counting rule (R-2c-2).** A closure structure is reached at I-k in a route iff every link serving it in that route (CK-2b(ii) table) is non-U at I-k. U includes U*, REPRESENTED-ONLY and OPEN.

**Link categories at I-3, with the inputs of §1 applied.**

| Link | R-MM | R-K | R-CH |
|---|---|---|---|
| L1, L2 | H | H | H |
| L3 | E (serves none) | E (serves none) | E (serves none) |
| L5 | U | U | U |
| L6 | H (FP-4, or R5′ + MEAS-MIX) | H (MAXC) | IQ |
| L7, L8, L9 | H | H | IQ |
| L10 | U (frozen, lead on #914) | — | — |
| L11 | H (PK-CONT, at I-3) | H (BALL) | IQ |
| L12 | H | — | IQ |
| L13 | U (frozen, through L10) | U (Kₙ) | IQ |
| L14 | H (E-PUB given Σ_MM) | H (E\|h, K) | IQ |
| L15 | H (E-PUB) | U (Kₙ) | IQ |
| L16 | H (E-PUB; PK-CONT(a) at I-3) | U | IQ |
| L17 | — | — | IQ (E given CMK) |
| L18 | H (E-PUB with GPT-AFF and FP-4) | U | IQ |
| L19 | H (E-PUB: QT composites) | U (Kₙ, hmax) | IQ |
| L20 | U | U | U |

**Reading R-2c-3 (NS).** The frozen PLAN §3 routes L13 through L10. This checkpoint applies that literally, to L13 only. Under the broader reading, every link that Masanes–Müller support (L13–L16, L18, L19) runs through L10. R-MM's count would then be 9 U links and 8 unreached structures (17), which ranks it below R-K (13). This changes neither the §8 label nor the first rank (§4), so the ranking is reported under the literal reading, with this alternative disclosed.

**Closure structures at I-3.**

| Structure | R-MM | R-K | R-CH |
|---|---|---|---|
| T-SS | reached (H) | reached (H; BALL assumed) | reached (IQ, named) |
| T-F | unreached (L13) | unreached (L13) | reached (IQ, named) |
| T-C | unreached (L10) | unreached (L15, L19) | reached (IQ, named) |
| T-CD | reached (H, E-PUB) | reached (H, E\|h) | reached (IQ, named) |
| T-U | reached (H) | unreached (L16) | reached (IQ, named) |
| T-M | unreached (L5) | unreached (L5) | unreached (L5) |
| T-B(op) | reached (H) | unreached (L18) | reached (IQ, named) |
| T-O | unreached (L5, L20) | unreached (L5, L20) | unreached (L5, L20) |

**At lower interfaces.**
- At I-2, L20 is U in every route: (A) is REPRESENTED-ONLY and (B) is not obtained (I-APPROX). So no route reaches T-O or T-M at I-2.
- At I-1, every closure structure is served, if at all, by REPRESENTED-ONLY links (CK-2b(ii) F-4).

**No route closes at any interface.**

## 4. C-3 exclusion requirement and the §4 ranking

**C-3 exclusion** ("a T_cond claimed to select QM at a structure must exclude every panel member failing that structure"). Applied to the structures each route reaches:
- **R-MM.** The classical bit fails PK-CONT. Boxworld fails PK-CONT (finite reversible group). Real QM fails PK-LOC. Quaternionic QM fails PK-LOC (Hardy). D×D and the PR box are excluded through the Masanes–Müller theorem (E-PUB: only classical probability theory or QT; continuity gives QT). Pass.
- **R-K.** The classical bit is excluded by ENT (`not_entangling_one`). Boxworld's gbit is excluded by BALL. The real qubit (d=2) is excluded by `not_even_of_nativeGate`. The quaternionic qubit (d=5) is excluded by `ne_five_of_nativeGate`. D×D is excluded by BALL. The PR box is excluded only through K2's Q3, given hmax: R-K reaches no T-C, so no claim is made. Pass.
- **R-CH.** Every non-complex panel member is excluded by CMK (IQ). Pass.
- **No assembly is removed.**

**Ranking** (§4; R-TRIV is ineligible).

| Step | R-CH (a, b, c) | R-MM (v1, v2) | R-K | Decision |
|---|---|---|---|---|
| 1. Reach (none closes): U links + unreached structures | 2 + 2 = 4 | 4 + 4 = 8 | 7 + 6 = 13 | R-CH > R-MM > R-K, decided at step 1 |
| 2. Unsupported set U(R), within each route's variants | a: {CMK, C(i), C(iii), C(iv), C(v), C(ii)}; b: {CMK, IMPL-LOC(G)(C)(L), PFR(a)}; c: {CMK, QA×5} | v1: {FP-4}; v2: ∅ unsupported (R5′ and MEAS-MIX are PARTIAL) | — | R-CH: no implication between the sets is proved with a separating witness, so they tie. R-MM: v2 ⇒ v1 by MM Lemma 9, but v1 ⇒ v2 is not proved, so the comparison is unproved and they tie (§5 F-B3) |
| 3. Physical-first | a: 0 PARTIAL; b: EMB-OBS ×3 and PFR(b) PARTIAL; c: 0 | v1: 9 PARTIAL conjuncts; v2: 11 | — | R-CH/a and R-CH/c ahead of R-CH/b. R-MM/v1 ahead of v2 on the PARTIAL count, with no predictions to break the tie |
| 4. Explanatory reach | 0 for every variant (each reached structure is reached only through IQ that names it) | T-SS, T-CD, T-U, T-B(op) (4) | — | within-route only |

- **Strongest eligible route:** R-CH, variants a and c jointly (step 1, then a tie at steps 2–4). Runner-up: R-MM/v1.
- **C-8.** R-TRIV leaves T-M and T-O unreached, as R-CH does, and has the strongest possible unsupported set. It ranks below every route whose unsupported set is strictly weaker. C-8 holds; its known answer was confirmed at CK-2a.

## 5. Findings (§A.31; not the label)

- **F-B1. Step 1 rewards imports among non-closing routes (NEW, about the frozen criterion).**
  - R-CH ranks first because its IQ members close every link except L5 and L20. The ranking does not show that R-CH explains more: §4 step 4 counts 0 structures reached other than through imports that name them.
  - C-8 tested this failure mode only for closing routes, so its known answer holds and no control fails.
  - Consequence for CK-3: under the frozen PLAN §5, reduction applies to the chosen T_cond (R-CH) and to the runner-up only where the ordering was decided at step 2 or 3. Here it was decided at step 1. See Q-B2-1.
- **F-B2. R-MM is the strongest import-free assembly (CONFIRMING, from the table).**
  - It has no IQ member. Its unsupported set is {FP-4} (v1), or empty in v2.
  - It reaches T-SS, T-CD, T-U and T-B(op) at I-3 by a published theorem whose hypotheses are all matched to frozen members.
  - Its four U links are L5 (stated access gives only classical measurements), L10 (spatial no-signalling, required rather than derived, Main:420), L13 (field, which needs L10, and OI supplies no selecting principle) and L20 (completion and lift).
- **F-B3. FP-4's logical content survives the R-MM/v2 replacement (ELABORATING, from I-FP4).**
  - v2 removes the only unsupported member, but MM Lemma 9 derives FP-4 from R5′ with MEAS-MIX, so the logical content is not eliminated (owner, #914 c.7287408800).
  - Whether R5′ and MEAS-MIX have stronger independent physical justification than FP-4 is the next physical question. Both are PARTIAL here.
- **F-B4. T-O and T-M are the common frontier (CONFIRMING).** L5 and L20 are U in every route.
  - The physical gap is the source of non-classical operations under the stated access (#914 F2's extension clause).
  - The mathematical gap is the finite predictive dimension of a chosen completion (Main:574).
  - APPROX-2's AW-APX2-2 (instantaneous interventions) and AW-APX2-5 (prepared hidden prior) bear on the same clauses.
- **F-B5. The field is selected only modulo, never supplied (CONFIRMING, from I-CX).**
  - At I-3, the field is reached only by assumption (R-CH), or by Masanes–Müller through L10 (R-MM), or not at all (R-K).
  - COMPLEX-PHYS's two selecting sets are not supplied by the present access, and the null-mode obstruction on OI's lift stands.
- **F-B6. Physical versus mathematical gaps, per route (for the §8 print).**
  - Physical: L5 (every route), L10 (R-MM), L13's OI supply (every route), T-O's site-factorization selection (H-OBS not productive), and L20's I-2 soundness (APPROX-2; IQ-KIN on every route).
  - Mathematical: L20's completion clause (every route); Kₙ (R-K: L13, L15, L16, L19); boundary transitivity from the frozen members (R-K, F-1); I-9 at Q-RED R-2 and R-3 (R-MM/v2's alternative to MM Lemma 9 within IM-ORB; from I-FP4).

## 6. Outcome (PLAN §8, first match)

1. **VOID:** does not fire. Every control passes (CK-2a), and CK-1 preceded Stage 1.
2. **CIRCULAR:** does not fire. Every load-bearing member that names target structure is labelled IQ. Every representation is labelled REPRESENTED-ONLY (L3, L16 at I-1, L20's (A)).
3. **CONDITIONAL-RECONSTRUCTION-CLOSES:** does not fire. No route closes at I-3 (T-M and T-O are unreached in every route).
4. **CLOSES-MODULO-IMPORTED-QM:** does not fire, for the same reason. R-CH's imports leave T-M (L5) and T-O unreached.
5. **CLOSES-AT-LOWER-INTERFACE:** does not fire. No route reaches T-M or T-O at I-2 or I-1.
6. **GAP: fires.**

**Label: GAP, PROVISIONAL-ON-INPUTS.** The deciding links L5 and L13 rest on accepted sibling records not yet on `main`. L20's completion clause is on `main` (Main:574).

**Printed per §8 rule 6 (U links and unreached structures, in chain order).**
- **R-CH:** L5 (physical, owned outcome: classical measurements only); L20 (completion: mathematical; operations: physical; I-2 soundness: physical, with IQ-KIN). Unreached: T-M, T-O.
- **R-MM/v1:** L5 (physical); L10 (physical, lead on #914); L13 (physical: OI supplies no selecting principle; through L10); L20 (as above). Unreached: T-F, T-C, T-M, T-O.
- **R-K:** L5 (physical); L13, L15, L16, L19 (mathematical: Kₙ; also hmax); L18 (needs complete kinematics); L20 (as above). Unreached: T-F, T-C, T-U, T-M, T-B(op), T-O.

**Printed beside the label.**
- **T-B(op):**
  - R-MM: reached (H), through the Masanes–Müller theorem with GPT-AFF and FP-4; under v2, R5′ and MEAS-MIX in place of FP-4.
  - R-CH: reached only through IQ (CK-2a C-7).
  - R-K: unreached.
- **T-B(sub):** U in every route. BSM-1 and BSM-2 are at U*. AW-APX2-5 is in tension with posit (iv)'s wording.
- **REPRESENTED-ONLY:** L3 (I-1); L16 at I-1 (Main:228); L20's (A) at I-2 (ε-gluing; APPROX-2).
- **E-PUB used:** Masanes–Müller (1004.1483v4), with every hypothesis matched (CK-2b(ii) §3); Lemma 9 for v2.
- **Owned members:** FP-4 and MAXC (AOP-INTERFACE-2, INCONCLUSIVE; FP-4 derivable from R5′ with MEAS-MIX); L13 (COMPLEX-PHYS, SELECTED-MODULO at I-3, not supplied); L20 at I-2 (APPROX-2, ONE-DIRECTION (A)).
- **Reduction outcomes:** none yet (CK-3).
- **Owner's caution, quoted:** "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility." GAP is relative to the three assemblies, the frozen register and the evidence on `main` and in the accepted records.

## 7. Where the owner's integration requirements fit (no amendment of the frozen plan)

The owner's requirements, quoted (#914 c.7288246026): "The integrated report should distinguish: Assumptions sufficient for mathematical quantum reconstruction. Assumptions with independent physical justification. Assumptions that can be weakened, unified or eliminated. Imported quantum structures that still prevent a genuinely independent derivation. Preserve the distinction between reproducing quantum mechanics and physically explaining it."

The frozen stages do not carry a four-way classification as a stage of their own. It fits the CK-4 final report as its structure, filled from existing tables:
1. **Sufficient for mathematical reconstruction:** each route's T_cond (§2) with its U links (§6). R-MM/v1 and v2 reach four structures at I-3 with no import.
2. **With independent physical justification:** the CK-2b(i) physical scores, and the sibling scores re-tested here. Only FP-1, GPT-AFF, GATE(c) and PK-CONT(a), in its source's terms, are SUPPORTED, and none of them selects quantum theory.
3. **Weakenable, unifiable or eliminable:** the CK-3 outcomes, and the sibling results (FP-4 DERIV; NS from FP-3(a) by Barrett's Corollary 1; MEAS-MIX's overlap with FP-1; C(ii) and C(v) from EMB-OBS). This category depends on Q-B2-1.
4. **Imported quantum structures:** the IQ members (R-CH's CMK and its conditions; R-TRIV), and APPROX-2's IQ-KIN on every I-2 soundness route.

**Reproducing versus explaining, and observable versus representational differences.** CK-4 prints both:
- R-CH and the I-1 and I-2 representations reproduce quantum statistics without explaining them.
- R-MM's members state physical properties with scored support but are not supplied by OI.
- Some differences between candidate theories are observable, such as real versus complex QT in network experiments (Renou et al.). Others are representational, such as R-K's and R-MM's routes to the same structure.

**Owner question Q-B2-1 (needs a decision before CK-3).** Under the frozen PLAN §5, CK-3 reduces R-CH only, because the ranking was decided at step 1 (F-B1). Category 3 above is most informative for R-MM's members and for R-CH's GPT-generic conjuncts. Options:
- **(a)** run CK-3 on R-CH as frozen;
- **(b)** also apply §6 to R-MM/v1 and v2, an amendment to the frozen plan that needs owner approval (§A.50 item 5);
- **(c)** run CK-3 as frozen, and in CK-4 report R-MM's candidates from the existing evidence (§7 item 3), labelled as evidence-reported rather than as §6 outcomes.

**Owner question recorded only (from APPROX-2):** can prepared registers be explained by the record-forming mechanism? It bears on AW-APX2-5 and T-B(sub).

## 8. Readings and deviations (disclosed)

- **R-2c-1.** Sibling-supplied premises are carried as members and re-tested (§1).
- **R-2c-2.** The counting rule for unreached structures (§3).
- **R-2c-3.** NS is read literally, at L13 only (§3). The alternative reading changes no label.
- **DV-1.** Reported categories of L6, L13 and L20 change from OPEN (owned) to the sibling outcomes, as PLAN §5 provides. No CK-2b(i) entry changes.

## 9. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| AOP-INTERFACE-2 `2b19aad1`, PR #1682; #914 c.7287619844, c.7287408800 | L5, L6, R-MM/v2, F-B3 | support off `main` (accepted, unlanded): PROVISIONAL-ON-INPUTS |
| COMPLEX-PHYS `b5cd7e72`, PR #1683; #914 c.7287788745 | L13, F-B5 | the same |
| APPROX-2 `4d8a7126`, PR #1686 | L20 at I-2; AW-APX2-2, AW-APX2-5 | the same |
| #914 c.7288246026 | resumption; owner requirements | provenance (owner record) |
| This unit's checkpoints CK-2a to CK-2b(ii) | rules, members, links | this unit's own record |
| arXiv 1004.1483v4, 1011.6451v3 and the CK-2a/CK-2b(i) sources | E-PUB; R5′ | external published support |

## 10. Not done here

- No reduction label (CK-3); no verdict text beyond §6 (CK-4).
- No premise adopted.
- No manuscript or Issue change.
- No claim that a gap is a physical impossibility.
