# OI-QM-BRIDGE-2: checkpoint CK-4, integrated result and final assessment

## Standing

- **What this is.** PLAN §5 Stage 4 (CK-4), as extended by A1 §3 to §5. It covers the verdict, the integrated result, the findings and the propagation flags.
- **Evidence layer.** Model-written and paper-only. Generated from the committed tables:
  - CK-2a `4a359109`;
  - CK-2b(i) `68b60f6b`;
  - CK-2b(ii) `d46c3bf0`;
  - CK-2c `5d1e0a44`;
  - CK-3 `82707691`, with CHECKPOINT-CK3-R1.
- **Plan and amendment.** Plan `84b763b946c48a17b8552516195d17af6bf51684`; A1 `d7fa9618b239be8ee904c915d93af82608333f30`.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`.
- **Authorization and rulings.**
  - #914 c.7286622061 (execution).
  - #914 c.7288246026 (integration).
  - #914 c.7288634897 (A1).
  - #914 c.7289371615 (CK-3 rulings).
- **Register.**
  - No premise is adopted, withdrawn or reclassified (§A.50 item 6).
  - No manuscript, Issue or registry text is changed.
  - Every result is on the consistency axis. Correctness bands are unchanged (§A.23).
  - Nothing here is established on `main` (§A.46 item 1).

## Goal link (§A.47)

As frozen: #1211 (Foundational), through #914 F2. The unit decides which assembly of named assumptions closes the chain from the substratum to each quantum structure, and at which interface; what category each assumption falls in; and what the reduction stage shows about each.

## 1. Verdict (PLAN §8, generated at CK-2c; unchanged)

**GAP, PROVISIONAL-ON-INPUTS.**
- No assembly closes at any interface, because operations (T-M) and observer-level emergence (T-O) are unreached in every route:
  - L5: the stated access supplies classical measurements only.
  - L20: the completion is a mathematical step and is U; the I-2 soundness direction is not obtained.
- The label is provisional because the deciding links rest on sibling records that are accepted but not on `main`.

**Per route, U links and unreached structures (CK-2c §6).**

| Route | U links | Unreached closure structures |
|---|---|---|
| R-CH | L5, L20 | T-M, T-O |
| R-MM | L5, L10, L13, L20 | T-F, T-C, T-M, T-O |
| R-K | L5, L13, L15, L16, L18, L19, L20 | T-F, T-C, T-U, T-M, T-B(op), T-O |

**Ranking (PLAN §4; unchanged).** R-CH/a and R-CH/c rank first jointly, R-MM second and R-K third, decided at step 1.
- CK-2c finding F-B1: step 1 counts open links, and R-CH's imported quantum structures close its links.
- The owner: "filling explanatory gaps with imported quantum structures does not constitute an independent reconstruction."

**Reduction outcomes, printed beside the label** (CK-3 as corrected by CK-3-R1).

R-CH/a:
- C(i) to C(v): NECESSARY-RELATIVE (`five_way_minimality`).
- CMK: OPEN. Every other member is a CMK model by typing.
- C(iv) has a weakening candidate, phase-free richness (`control_of_phaseFree`). No separating witness was located.

R-CH/c:
- QA.drives: NECESSARY-RELATIVE. Countermodel: OI's own `substratumClass` (`substratumGen_not_qm`).
- CMK and QA.arch, context, label, dagger: OPEN.

R-MM/v1:
- NS: DERIVABLE, from FP-3(a) and GPT-AFF(b), with the normalization of reading R-3-1, i.e. causality.
- PK-LOC: NECESSARY-RELATIVE.
- PK-CONT(a): NECESSARY-RELATIVE.
- FP-4: owned outcome (ELIM as an explicit premise; DERIV by MM Lemma 9).
- GPT-AFF(a) and FP-1: OPEN, annotated UNIFICATION-CANDIDATE.
- All others: OPEN.

R-MM/v2:
- As v1.
- MEAS-MIX: OPEN (owned), annotated UNIFICATION-CANDIDATE.
- R5′: OPEN.
- R5′ and MEAS-MIX, as related to FP-4: owned outcome.

**Controls.**
- C-1 to C-8: PASS.
- C-9, C-11, C-12: PASS.
- C-10: FAIL, kept on record. Its replacement C-10′ passes (CK-3-R1 §1).

## 2. Two axes (A1 §4), kept separate

**Axis M, mathematical completeness, at I-3.** "Reached" means the structure is reached in the route (CK-2c §3), with the categories through which it is reached.

| Structure | R-CH | R-MM (v1, v2) | R-K |
|---|---|---|---|
| T-SS | IQ | H (E-PUB) | H (BALL assumed) |
| T-F | IQ | U (L13 through L10) | U |
| T-C | IQ | U (L10) | U |
| T-CD | IQ | H (E-PUB) | H (E\|h) |
| T-U | IQ | H (E-PUB) | U |
| T-M | U (L5) | U (L5) | U |
| T-B(op) | IQ | H (E-PUB, GPT-AFF, FP-4 or R5′ with MEAS-MIX) | U |
| T-O | U | U | U |
| **Reached** | **6 of 8** | **4 of 8** | **2 of 8** |

At I-2 and I-1, no structure is reached: the links serving them there are REPRESENTED-ONLY (L3, L16 at I-1, L20's (A)) or U.

**Axis X, explanatory power.** Only structures reached through no IQ member that names them count, with the support of the members on which they rest.

| Route | Structures counted | Physical support of the members they rest on | Native supply by OI (E on `main`) | Consequences beyond the target |
|---|---|---|---|---|
| R-CH | **0** | — | exchanges only (`permTheory_avail_conj`), inside the IQ setting | none |
| R-MM | **4**: T-SS, T-CD, T-U, T-B(op) | SUPPORTED: GPT-AFF, FP-1. SUPPORTED in its source's terms only (AW-1): PK-CONT(a). PARTIAL: FP-2, FP-3(a)(b), PK-LOC, CP-SUBS, PK-CONT(b), and R5′ and MEAS-MIX in v2. ABSENT-AT-BOUND: FP-4 in v1 | none at I-3. FP-2 and temporal causality are native at I-1 only (Lemma 1; Main:364) | none credited (T-CD is itself a target structure) |
| R-K | **2**: T-SS (BALL, ABSENT-AT-BOUND, assumed), T-CD | as recorded in CK-2b(i) §3.2 | none at I-3 | none |

**Reading the axes together.**
- R-CH is the most complete mathematically and has zero explanatory power. It reproduces quantum structure because it supplies it.
- R-MM reaches four structures without any import, by a published theorem. On Axis X this is the strongest result in the unit. But no member it rests on is supplied by OI at I-3. Of the members that exclude non-quantum panel theories, PK-LOC is PARTIAL, and PK-CONT(a) is SUPPORTED only in its source's terms, a support that conflicts with OI's discrete update (AW-1). So these are partially supported premises, not physically established ones.

**§A.31 pass on the favourable result "R-MM reaches four structures without import".**
1. E-PUB hypotheses are matched member by member (CK-2b(ii) §3). Continuity is now NECESSARY-RELATIVE (CK-3-R1 §3).
2. L10 is counted U, and T-C and T-F are not credited.
3. The C-3 panel exclusions pass (CK-2c §4).
4. No member is IQ.
5. The physical scores are printed, not upgraded.

Entered.

## 3. The four-way classification (owner, #914 c.7288246026)

**(1) Assumptions sufficient for mathematical reconstruction** (of the structures each route reaches at I-3).
- **R-MM/v1:** GPT-AFF(a)(b), FP-1, FP-2, FP-3(a)(b), PK-LOC, CP-SUBS, PK-CONT(a)(b), FP-4. NS is derivable (with causality), so it is not counted separately. Sufficient for T-SS, T-CD, T-U and T-B(op) only. T-F and T-C wait on L10; T-M and T-O wait on L5 and L20.
- **R-MM/v2:** as v1, with FP-4 replaced by R5′ and MEAS-MIX.
- **R-CH/a:** CMK with C(i) to C(v). **R-CH/c:** CMK with QA. Sufficient for six structures, all through imports.
- **R-K:** the DIM-1 and K2 hypotheses, including BALL and MAXC. Sufficient for T-SS (by assumption) and T-CD.

**(2) Assumptions with independent physical justification** (physical scores, CK-2b(i), CK-2c §2).
- **SUPPORTED:**
  - GPT-AFF(a)(b) and FP-1 (statistical mixing).
  - GATE(c) (consistency, R-K).
  - hadd and hsmul (R-K).
  - hH2, as consistency given GATE and ENT (R-K).
  - PK-CONT(a), in its source's terms only.
- Of the SUPPORTED members, only PK-CONT(a) excludes any non-quantum panel theory: the classical bit and boxworld fail it (C-12). The others are satisfied by classical and boxworld theories.
- PK-CONT(a)'s support (continuity of time evolution) conflicts with OI's discrete update (AW-1). Under the R-MM T_cond it is necessary (CK-3-R1).
- **PARTIAL** (not physically justified; owner: "Partially supported premises must not be mistaken for fully physically justified ones"): FP-2, FP-3(a)(b), NS, PK-LOC, CP-SUBS, PK-CONT(b), R5′, MEAS-MIX, and R-K's KW, NOT, GATE(a)(b), ENT, hH1, hA.
- **ABSENT-AT-BOUND:** FP-4, MAXC, BALL, KINF-T, and R-CH's C(ii).

**(3) Assumptions that can be weakened, unified or eliminated.**
- **Derivable:** NS, from FP-3(a) and GPT-AFF(b), together with causality (R-3-1). Causality was removed from R-MM as FP-5 only because the Masanes–Müller theorem does not name it, so the elimination moves NS's content onto causality.
- **Owned outcome:** FP-4 can be removed as an explicit premise and derived from R5′ with MEAS-MIX (MM Lemma 9). Its logical content is retained.
- **Replaced, not weakened:** continuity is equivalent to a non-classical bit given the rest of R-MM (F-R1, CONFIRMING, Masanes–Müller's own remark). The owner: "Replacing an assumption with a logically equivalent condition is not assumption reduction. Nevertheless, the replacement may be scientifically useful if it is easier to justify physically."
- **Unification candidates** (annotation only): GPT-AFF(a), FP-1 and MEAS-MIX, which share the coin-toss mixing named in their frozen dossiers. No derivation between them is proved.
- **Weakening candidate, not entered:** R-CH's C(iv), toward phase-free richness (F-R4).
- **Necessary relative to stated countermodels:** PK-LOC, PK-CONT(a), C(i) to C(v), QA.drives.
- **OPEN:** every other member.

**(4) Imported quantum structures that still prevent an independent derivation.**
- CMK, the complex-matrix setting of every R-CH statement (F-R3; OPEN by typing), and with it C(i), C(iii), C(iv), C(v), IMPL-LOC, PFR(a) and QA.
- R-TRIV.
- IQ-KIN on every I-2 soundness route (APPROX-2).

None of these is in R-MM. In R-MM, the role imports play in R-CH falls on PARTIAL and ABSENT-AT-BOUND members and on the four U links.

## 4. Improvement statement for R-MM/v2 (A1 §5; generated from the scores)

"from ABSENT-AT-BOUND to PARTIAL, logical content retained (derived by Masanes–Müller Lemma 9; owning unit's outcome: ELIM as an explicit premise, DERIV)".
- R5′ and MEAS-MIX are PARTIAL and are not physically justified.
- MEAS-MIX is unstated in Masanes–Müller (AW-AIF2-1; BORDERLINE in the owning record).

§A.31 pass: recorded at CK-3 §4. Unchanged by CK-3-R1.

## 5. Reproducing versus explaining; observable versus representational

- **Reproducing.**
  - S ⇔ D ⇔ Q_fb at I-1 (Main:562) and the ε-gluing realization at I-2 (Main:576; APPROX-2's (A)) reproduce quantum statistics. Both are REPRESENTED-ONLY.
  - R-CH reproduces the operational theory by supplying its structures.
- **Explaining.** No closure structure is explained by OI here.
  - R-MM states what would have to be explained (its T_cond, §3(1)), notably: operational separation (FP-3), causality (R-3-1), a non-classical bit, or equivalently continuity, local tomography, and the availability of measurements (FP-4, or R5′ with MEAS-MIX).
  - The owner's sharpened statement of the problem: "OI must explain operational separation, causality and continuous effective transformations, rather than merely supply mathematical representations of them."
- **Microscopic versus effective continuity.** "OI need not have continuous fundamental updates, but it must explain how the required continuous operational structure arises" (owner). In R-MM, continuity is a consequence the completion must realize (L20, U), not a premise about the substratum.
- **Observable versus representational differences.**
  - Observable within the comparison class: real and complex QT differ in network experiments under the standard tensor-product composition of independent sources (Renou et al.), which bears on T-F. The failure of local tomography in real QT (Hardy–Wootters) is a structural difference, carried by PK-LOC.
  - Representational: the permutation unitary or density register of a realization (L3, L20's (A)). In R-CH the complex-matrix setting (CMK) is supplied, not derived, so its observable content (the field) is assumed there rather than tested.
  - Between R-MM and R-K, routes to the same structure differ representationally where both reach it.

## 6. The smallest physically defensible set found (owner's objective)

The owner: "identify the smallest physically defensible set of assumptions sufficient to derive quantum mechanics, rather than the shortest mathematical route that reproduces it."

Within this unit's bound, the smallest import-free set found is R-MM/v1 or v2 with NS removed (derivable). That is the eleven conjuncts listed in §3(1) for v1, or twelve for v2 (FP-4 replaced by R5′ and MEAS-MIX), with causality carried by reading R-3-1. "Smallest" is relative to this unit's bound and to single-member reduction (CK-3 DV-2). Its physical standing:
- **Not defensible as a whole on the present evidence:**
  - The members that exclude the panel's non-quantum theories are PK-CONT(a) (the classical bit and boxworld) and PK-LOC (real and quaternionic QT, PARTIAL). D×D and the PR box are excluded only through the Masanes–Müller theorem as a whole.
  - PK-CONT(a) is SUPPORTED only in its source's terms. Its equivalent, NCB, is PARTIAL.
  - FP-4 is ABSENT-AT-BOUND (v1). In v2 it is replaced by two PARTIAL members, with logical content retained.
- **Not sufficient for all eight structures.** It reaches four. T-F and T-C need L10's source in OI. T-M and T-O need L5 and L20.
- **Not supplied by OI.** No member is native at I-3.

So the result is a named, scored, partly reduced conditional set, together with a statement of what OI must supply, not a physically defensible derivation. The owner's caution, quoted: "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility."

## 7. Findings (§A.31; consolidated)

| Id | Finding | Class | Where |
|---|---|---|---|
| F-B1 | step 1 rewards imports among non-closing routes | NEW (about the frozen criterion) | CK-2c |
| F-B2 | R-MM is the strongest import-free assembly; its unsupported set is {FP-4} (v1), or none (v2, with MEAS-MIX's BORDERLINE status) | CONFIRMING | CK-2c, corrected here |
| F-1 (CK-2b(ii)) | R-K's frozen KINF members do not match the kernel; the ball enters R-K only as an assumption | NEW | CK-2b(ii) |
| F-R1 | given R-MM, continuity is equivalent to a non-classical bit (Masanes–Müller) | CONFIRMING | CK-3-R1 |
| F-R2 | NS is derivable; OI lacks sources for operational separation and causality | CONFIRMING | CK-3-R1 |
| F-R3 | R-CH's import is its setting (CMK, taken as given at Main:574), so §6 cannot test it; in R-CH/c, OI's monomial class lacks only the elementary drives | CONFIRMING (kernel on `main`: `quantumArchitecture_iff_drives_of_closed`, `substratumClass_structurallyClosed`) | CK-3 |
| F-R4 | phase-free richness as a weakening candidate for full control | ELABORATING | CK-3 |
| F-R5 | the sharp-family ball satisfies R5′ and fails MEAS-MIX (bears on Q-RED R-3) | ELABORATING, owned | CK-3-R1 |
| AW-1 | continuity premises versus the discrete update: in R-MM, moved from premise to consequence | marker | CK-2b(i), CK-3-R1 |
| AW-APX2-2, AW-APX2-5 | instantaneous interventions; a prepared hidden prior in tension with posit (iv)'s wording | markers routed from APPROX-2 | CK-2c |

**Productivity (PLAN; §A.31).**
- Gem on F-B1 and F-1, each stronger than a restatement and each exposing a hidden assumption: of the ranking and of the K chain's register. F-R3 confirms a kernel result already on `main`.
- F-R1 is CONFIRMING (a literature result), not NEW.
- Correctness bands are unchanged.

## 8. Propagation flags (for owner decision; no text changed)

- **#914 row 4 and F2's extension clause.** The R-MM requirement list in §3(1), and its four U links, as a candidate statement of what an extension E must supply.
- **Main §3.2, the operational-reconstruction paragraph (Main:364).**
  - The sentence naming purification, continuous transitivity and tomographic locality as hypotheses of the cited reconstructions could add that, in the Masanes–Müller route, continuity is equivalent to a non-classical bit given the other requirements.
  - In the GPT framework, operational no-signalling follows from operational separation (FP-3(a)) together with causality (Barrett, Corollary 1). For Main:420, the requirement would then relocate to FP-3(a), which OI does not supply.
  - Each would need its own scoped correction unit.
- **#1211's planning block.** Record BRIDGE-2's result as a new unit. The unit-2 deferral is unchanged (Q-O1 default).

## 9. Open questions

**Common principles that would need new statements** (not introduced here; A1 §2):
1. **Classical randomness available to the observer.** One statement from which mixing of preparations (FP-1, GPT-AFF(a)) and of measurements (MEAS-MIX) would both follow.
2. **Operational separation and causality from OI's causal cones.** Whether the finite-range update's exact causal cones (Main §3.3) source FP-3(a) and R-3-1's normalization at I-3, rather than at I-1 only (Main:364).
3. **Perfect distinguishability (R5′) from record formation.** Whether OI's readback and record mechanism supplies R5′ (AOP-INTERFACE-2's next physical question, per the owner).
4. **Observability of energy (COMPLEX-PHYS's Σ_EOBS)** as one principle tying the field to the dynamics. Its OI supply is open (L-3 of COMPLEX-PHYS: whether OI's induced theories admit a non-trivial continuous reversible group).
5. **A non-classical bit, or continuity of effective transformations, from the completion** (L20). The microscopic versus effective distinction applies.

**Other open items.**
- L5: a source of non-classical operations under the stated access (#914 F2's extension). The phase ambiguity between `permTheory` and `substratumClass` (#914 c.7286848840).
- L10 and L13 in R-MM.
- L20's completion: finite predictive dimension (Main:574). Kₙ (#914 row 7).
- Q-RED R-2 and R-3 and I-9 (owned).
- C(iv)'s separating witness.
- QA.arch, context, label, dagger.
- T-B(sub): the substratum's probability law (BSM-1, BSM-2; AW-APX2-5).
- APPROX-2's owner question, recorded only: can prepared registers be explained by the record-forming mechanism?

## 10. What this checkpoint does not establish

- It does not derive quantum mechanics from OI, and does not reconstruct it independently.
- It adopts no premise and declares no premise physically established.
- It gives no no-go for principles, sources or interfaces outside the bound.
- It upgrades no input. Results resting on accepted, unlanded sibling records carry PROVISIONAL-ON-INPUTS.
- It changes no manuscript, Issue, frozen record or earlier checkpoint.

## 11. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| This unit's plan, A1 and checkpoints (PR #1681) | every table | this unit's own record; lands with this unit |
| AOP-INTERFACE-2 `2b19aad1`; COMPLEX-PHYS `b5cd7e72`; APPROX-2 `4d8a7126` | L5, L6, L13, L20; FP-4's owned outcome; R5′, MEAS-MIX; IQ-KIN | support off `main` (accepted, unlanded): a gap for any established claim; PROVISIONAL-ON-INPUTS. Closed when those records land no later than this one, or by narrowing. |
| FACT-PHYS, AOP-KIN, A5-PHYS, BSM-2, CAP-PHYS | U* entries | support at U* only |
| #914 c.7286622061, c.7288246026, c.7288634897, c.7289371615 | authorization, owner text | provenance (owner records) |
| arXiv texts (CK-2a §2, CK-2b(i) §1) | E-PUB, controls, countermodels | external published support |

## 12. Result-review corrections

The independent result review of this checkpoint and CHECKPOINT-CK3-R1 at `2a86c79a` returned REVISE (text only). It confirmed the verdict, the axis counts, the R-MM/v2 labels, C-10′ and the owner quotes. The corrections below are made in place in this file:
- **E1, E2 (§2, §3(2)).** PK-CONT(a) is the SUPPORTED member that excludes non-quantum panel theories (the classical bit and boxworld fail it, C-12). Its support is in its source's terms only and conflicts with AW-1.
- **E3 (§6).** The excluders are PK-CONT(a) and PK-LOC. D×D and the PR box are excluded only through the Masanes–Müller theorem as a whole.
- **E4 (§6).** Eleven conjuncts for v1, twelve for v2. "Smallest" is relative to the bound and to single-member reduction.
- **E5 (§5).** The real-versus-complex difference is observable under the standard tensor-product composition of independent sources (Renou et al.). Hardy–Wootters is structural. In R-CH, CMK's observable content is assumed, not tested.
- **E6 (§8).** The reference is Main §3.2. The no-signalling flag is scoped to the GPT framework; for Main:420 the requirement relocates to FP-3(a).
- **E7 (§2).** At I-2 and I-1 no structure is reached.
- **F-R3 (§7).** CONFIRMING, not NEW: its R-CH/c half is a kernel result on `main` (`quantumArchitecture_iff_drives_of_closed`, `substratumClass_structurallyClosed`). The productivity test is met through F-B1 and F-1.
- **n3 (§5).** R-MM's list of what would have to be explained refers to its T_cond.

CHECKPOINT-CK3-R1 takes nits n1 (the superseded clause quoted verbatim) and n2 (the support argument for R5′ in real QT). The verdict and every label are unchanged.

