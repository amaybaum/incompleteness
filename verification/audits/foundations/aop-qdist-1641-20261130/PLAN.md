# OI-AOP-1 (#1641), unit AOP-QDIST-1: bounded plan

## Status

- **Authorization of this plan.** Planning only. Owner `amaybaum`, 2026-11-30, verbatim (excerpt): "Approved: bounded planning for OI-AOP-1 (#1641) and OI-STRING (#1556). Execution requires separate approval. For OI-AOP-1, build on AOP-COUNT-1 and investigate what physically justified condition distinguishes quantum non-additivity from classical incomplete access. Keep the E3-VOL interpretation open. … Use separate branches, obtain independent plan acceptance … Do not introduce new physical premises or modify manuscripts." The record on #1641 is to be linked before any push (EVIDENCE E-1).
- **What executing it would need.** Execution needs all four of the following (§A.45 rule 3):
  - a separate recorded owner authorization;
  - a recorded designated writer for AOP-QDIST-1;
  - independent non-author acceptance of this exact committed plan;
  - no conflicting writer on the unit's files.

  Until all four hold, nothing in §§4–8 starts.
- **Evidence.** EVIDENCE.md (same directory). Pin and drafting snapshot `D`: `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`.
- **Register.** No new physical premise is adopted, proposed for adoption or used as a premise. Every condition examined below is a candidate under test, not a posit. A candidate found to need adoption is reported as a §A.29 Layer-0 question for the owner, and the unit stops there (§9).

## Goal link (§A.47)

- **Item served.** #1641 (tier "High (proposed)", provisional). It also serves #1169 (Foundational), Gate B: Coh-1, Prep-1, Meas-1 and Comp-1. It serves #914 row 5 (K2: local tomography for pairs) and row 7 (Kₙ: subsystem principle) through candidate C-E, and rows 8 and 9 (control from the stated access) through C-F.
- **What the work would decide for it.** For each condition on a closed list, it decides three things:
  - whether the condition separates finite quantum systems from classical systems with incomplete access whose effective counts are non-additive;
  - whether the condition is physically justified, or is a relocated quantum axiom;
  - whether it holds for the native substratum as stated.

  The link names no expected outcome and is not revised once results are in.

## Scope and boundaries

- **Files.** One paper-only unit. Its files are `verification/audits/foundations/aop-qdist-1641-20261130/` EVIDENCE.md, PLAN.md and REPORT.md (§A.36: an audit directory, not the `verification/` root).
- **Branch.** The files go on `research/aop-qdist-1641-20261130`, branched from `D`, with one guiding draft PR linked to #1641 (§A.43).
- **AOP-COUNT-1.** Nothing is written to `research/aop-count-1641-20261129`, to PR #1642, or to `verification/audits/foundations/aop-count-1641-20261129/`, all of which belong to AOP-COUNT-1's exclusive writer.
- **Excluded actions.** No change to `papers/`, `book/`, Lean modules, the census registry, tools or workflows. No CI dispatch, merge, Issue creation or board mutation.
- **Method limits.** No computation beyond hand-checkable arithmetic. No Lean build. No script is added. Kernel results are cited by name at the pin, not rebuilt.
- **Native status.** Native status is read from records on `main` only. No native construction is attempted; that is O-INS, Prep-1 and Meas-1 work.

## Three distinctions kept throughout

- **Mathematical possibility.** Whether a condition holds or fails in a stated model. Examples: whether `diagTheory` satisfies condition (iv), and whether a finite classical carrier admits a continuous reversible path between distinct pure states.
- **Physical selection.** Whether a principle that the corpus states and justifies, or an observation independent of accepting the quantum formalism as a whole, selects the condition. The question is not whether QM satisfies it.
- **Operational realization.** Whether an embedded observer at a fixed accessible interface can realize or test the condition: which preparations, protocols and retained records it needs, as in AOP-COUNT-1's $K_m(r\mid p)$.

Each finding records which of the three it concerns. A finding of one kind is never reported as one of another. In particular, a condition being mathematically possible in a model is not a finding that it is physically selected.

***

## 1. The question and the comparison classes

**Question (fixed).** Which condition on the closed list of §3, if any, is physically justified and separates quantum non-additivity from classical incomplete access?

**Definitions (restated in full; AOP-COUNT-1's notation, provenance only).**

- **Interface.** An interface fixes a preparation domain $P$ and an accessible protocol family $M$, with a finite retained-record alphabet for each protocol $m\in M$. Each protocol has a complete record law $K_m(r\mid p)$, which includes failures and accessible setting tags. For a finite $U\subseteq P$ with a stated prior:
  - $N_R(m)=\exp H(R_m)$;
  - $N_I(m)=\exp I(L;R_m)$;
  - $D_M(U)$ is the maximal size of a subset that one protocol and one decoder identify with probability one.

  Natural logarithms are used throughout.
- **Quantum non-additivity.** The comparator count on finite sets of pure states of $\mathbb C^d$, $d\ge2$, is $Q(U)=\exp S_{\rm vN}(\rho_U)$ with the uniform mixture (Carcassi and Aidala 2023, Eq. 2). Hilbert space, the Born rule and von Neumann entropy occur only in this comparator.
- **Classical incomplete access (class K-IA).**
  - An ontic carrier $\Omega$ of any cardinality: no total finiteness is assumed, Main:62, and A1 is retired.
  - Preparations are probability laws on $\Omega$. Accessible protocols are fixed stochastic maps from $\Omega$ to finite record alphabets.
  - The effective count is a functional of the induced record laws.
  - A member counts as exhibiting non-additivity when its effective count is non-additive on some pair of disjoint preparation sets under one fixed interface and weighting rule.
  - Any result stated for the finite-$\Omega$ subclass names that restriction (EVIDENCE E-4).
  - **Frozen scope.** The primary class is K-IA as defined, with no restriction on $\Omega$, because A1 is retired.
  - **Two named subclasses, used only where §4 and §8 (node 0) call for them.**
    - **K-IA-fin:** finite $\Omega$. Finiteness is a named hypothesis, not adopted.
    - **K-IA-nc:** members whose induced operational fragment admits a generalized-noncontextual model.
  - EVIDENCE E-7 records why the scope is load-bearing.
- **Native substratum (N).** The architecture stated in Main at the pin: finite visible configuration space (Lemma 1), the stated access whose generated theory is `permTheory` (FrozenSourcing), and the passive record-fibre interface (Substratum Proposition 24.5). Native status is HOLDS, FAILS or OPEN, read from records on `main`.

## 2. Dependence on AOP-COUNT-1

AOP-COUNT-1 is not on `main` (EVIDENCE §1), so any premise taken from it is support off `main` (§A.42 item 8).

**Handling: statement-level reuse, named as conditional. The plan does not wait for AOP-COUNT-1 to land.** The premise is named **P-COUNT**:

> P-COUNT (conditional; off `main` at `cf6b2a0c`, report blob `e4e0d0c1`). In a fixed classical incomplete readout with uniform weights on listed sets, the effective count $\exp H(R)$ is 1 on singletons, additive on a jointly distinguishable pair, non-additive on disjoint sets sharing a record, and falls from $2$ to $3/2^{2/3}$ from the nested pair to the triple while $D_M$ stays at $2$. The same pair and triple values occur in AoP's qubit example. Non-additivity of such a count therefore does not by itself imply nonclassical event probability.

Rules for its use:

1. **No verdict rests on P-COUNT.** The classical controls K1 and K2 (§5) have known answers that follow from elementary Shannon identities stated in this plan. The REPORT derives them by hand under its own trail and cites AOP-COUNT-1 for priority only.
2. **Where P-COUNT appears in REPORT, it appears as a named conditional premise.** It is never presented as established. Its transitive off-`main` citations (EVIDENCE R5) are not used.
3. **Landing gate.**
   - If AOP-COUNT-1 lands on `main` before REPORT lands, the REPORT's §A.42 item 8 table reclassifies P-COUNT as support on `main`, stating any difference between the landed blob and `e4e0d0c1`.
   - If it has not landed, every reference to it stays provenance or named conditional, and no conclusion uses it as support.
4. **Withdrawal.** If AOP-COUNT-1 is revised or withdrawn before REPORT lands, the writer re-checks every P-COUNT citation. If a verdict were found to depend on it, that would breach rule 1, and the unit stops (§9).

**Reported result, as it stands (EVIDENCE §1).**
- Non-additive effective counts arise in classical systems with incomplete access.
- The classical and qubit counts agree on the nested sets examined.
- A noisy classical readout shows a fall in effective input information with all record laws distinct.
- These are a scoped counterexample to the implication from count non-additivity alone to nonclassical event probability.
- AoP's continuous-region and contextuality premises are not tested.
- The first unsourced native input is a physically selectable loader.

## 3. Candidate conditions (closed list)

The list is fixed at plan acceptance. A further condition found during execution is recorded in REPORT as a lead for a successor unit. It is not added, and it does not change the outcome (§7).

| ID | Condition | Source | Concerns |
|---|---|---|---|
| C-A | AoP count properties: unit singleton count, additivity on jointly distinguishable families, failure of unrestricted additivity | Carcassi and Aidala 2023, §§3, 7 | Count |
| C-J | Information gap: $N_I<N_R$ for some ensemble at a fixed protocol | Holevo 1973 (comparator) | Count |
| C-B | A finite count on finite continuous regions of pure states, with each state counting as one | Carcassi and Aidala 2023, §5 and abstract | Continuum |
| C-C | Non-simplex ensemble space (non-unique decomposition of mixtures into extremal ensembles), in AoP's definition | Reverse Physics v2, arXiv:2608.27543 | Ensemble geometry |
| C-D1 | Distinguishability not accounted for by ontic overlap (failure of maximal ψ-epistemicity), translated to a fixed interface | Barrett et al. 2014; Pusey et al. 2012; Leifer 2014 | Distinguishability |
| C-D2 | Purification | Chiribella et al. 2011 | Purity |
| C-E | Local tomography and composition | Hardy 2001; Barrett 2007; Masanes and Müller 2011; #914 rows 5, 7 | Composition |
| C-F | Continuous reversibility or full reversible control | Hardy 2001 (axiom 5); GeneralCarrier condition (iv) | Transformations |
| C-G | Each of completion conditions (i), (ii), (iii), (v), alone | Main:574; `five_way_minimality` | Well-formedness, composition |
| C-FG | Completion conditions (i)–(v) jointly, within complex matrix kinematics | Main:364, :574; `exactAll_iff_physical_general` | All |

**Diagnostic D-NC (not a candidate).** D-NC asks whether the accessible operational fragment admits a generalized-noncontextual model, that is, whether it is simplex-embeddable (Spekkens 2005; Schmid et al. 2021; Selby et al. 2023). This is the definition of operational nonclassicality, so treated as a condition it would restate the target (control A-2). It is reported for each control and for the native interface where records allow, to locate the classical and quantum line. It does not enter the outcome rule. Its observational status (Mazurek et al. 2016) is recorded as a fact about nature, not as an explanation.

**Status at the pin and provisional reading.** These are listed in EVIDENCE §6. They are not verdicts, and §4 re-decides each one.

## 4. Per-candidate questions and classification rule (fixed before any candidate is classified)

For each candidate $X$, in the order of §8, the REPORT answers four questions. Each answer is YES, NO or UNDETERMINED, and each states its support layer (kernel, exact algebra, paper derivation, published theorem, numerical) and its conditions.

- **Q1 (quantum pass).** Does every finite quantum system with $d\ge2$ in the comparator satisfy $X$? A dimension restriction (for example $d\ge3$) is stated, and makes Q1 NO for the excluded dimensions unless $X$ is restated with that restriction from the start, as frozen in §3.
- **Q2 (classical fail).** Does every member of K-IA that exhibits non-additivity fail $X$? A single member that exhibits non-additivity and satisfies $X$ makes Q2 NO. A YES needs a theorem or paper argument over the class. Agreement with the controls alone is not a YES.
  - Q2 is answered for the primary class K-IA, and that answer alone enters the classification and §7.
  - Q2 is also answered for K-IA-fin and K-IA-nc. Those answers yield a conditional class labelled "relative to K-IA-fin" or "relative to K-IA-nc", which is reported beside the primary class.
  - Such a conditional class never enters §7. Its restriction is a named hypothesis and carries the hypothesis's status.
- **Q3 (justified).** Is $X$ physically justified? Q3 is YES iff all three of the following hold:
  - **J1.** $X$ is stated without Hilbert space, complex amplitudes, the Born rule, or operational nonclassicality itself (A-2).
  - **J2.** A cited argument, on `main` or published, derives $X$ from premises that are neither $X$ nor a postulate of the quantum formalism. Either it derives $X$ from items of Main's posit ledger with no new posit, or it shows that an observation forces $X$ independently of accepting the quantum formalism as a whole. A stated motivation, or a description of $X$ as "reasonable", is not a derivation.
  - **J3.** Within the comparison setting, $X$ is not equivalent to a postulate of Hardy 2001, Chiribella et al. 2011 or Masanes and Müller 2011, or to a GeneralCarrier condition together with its kinematics, unless J2's derivation reaches it from premises outside that list.

  Q3 is NO if J1 fails, or if J3 fails and J2 has not supplied such a derivation. Otherwise Q3 is UNDETERMINED.
- **Q4 (native).** Does $X$ hold for the native substratum? The answer is HOLDS, FAILS or OPEN, read from records on `main` only. Q4 is reported with every classification but does not enter it.

**Classification (precedence in this order).**

1. **DOES-NOT-DISTINGUISH** iff Q1 = NO or Q2 = NO. One established counterexample decides it, whatever Q3 is.
2. **DISTINGUISHES-AND-JUSTIFIED** iff Q1 = YES, Q2 = YES and Q3 = YES.
3. **DISTINGUISHES-BUT-ASSUMED** (a relocation) iff Q1 = YES, Q2 = YES and Q3 = NO.
4. **OPEN** otherwise. The REPORT names the undetermined question and the step at which it stopped.

A class is generated from the four recorded answers. It is not drafted in advance. When a class favourable to the framework's native sufficiency is reached (DISTINGUISHES-AND-JUSTIFIED with Q4 = HOLDS), that branch is pressure-tested before it is accepted (§A.31): its J2 derivation is re-read for an imported quantum premise, and its Q2 argument is checked against an infinite-hidden-carrier member of K-IA.

## 5. Controls (answers known independently of this unit)

A verdict is void if any control fails or is vacuous (§A.29; code-review rules on controls). The controls are evaluated and recorded before any candidate is classified.

| Control | Role | Known answer | Source of the answer |
|---|---|---|---|
| K1 | Classical incomplete access, deterministic (negative) | A visible bit with a decoupled spectator, a visible-only readout, preparations $(0,0)$, $(1,0)$, $(0,1)$ and uniform weights. Count 1 on each singleton, 2 on $\{(0,0),(1,0)\}$, 1 on $\{(0,0),(0,1)\}$ (non-additive). $\exp h(1/3)=3/2^{2/3}<2$ on the triple. $D_M=2$ on the pair and on the triple | Shannon entropy of $(1/2,1/2)$, $(1,0)$ and $(2/3,1/3)$, elementary. P-COUNT C2 cited for priority only |
| K2 | Classical incomplete access, noisy (negative) | A binary channel with flip probability $1/4$ and inputs 0, 1 and a fair bit. All three laws are distinct. $N_R=2$ on the uniform pair and on the uniform triple, and $I(L;R)$ falls from $t=\ln2-h(1/4)$ to $2t/3$ | Elementary mutual-information identities. P-COUNT C3 for priority only |
| K3 | Classical incomplete access, literature (negative) | Spekkens' toy theory, elementary system: four ontic states, knowledge-balanced epistemic states, a noncontextual ontological model by construction | Spekkens 2007; the D-NC answer for K3 is "admits a noncontextual model" |
| K4 | Classical theory in the OI operational setting (negative) | `diagTheory` satisfies (i), (ii), (iii) and (v), fails (iv) and realizes the sealed OI core | Kernel: `five_way_minimality`, `oi_alone_not_qm` (on `main`) |
| P1 | Finite quantum system, qubit (positive) | $Q=2$ on an orthogonal pair. Eigenvalues $(1\pm\sqrt p)/2$ for squared overlap $p$. Satisfies (i)–(v). Preparation contextual (D-NC: no noncontextual model) | AoP Eq. 2; `exactAll_iff_physical_general`; Spekkens 2005 |
| P2 | Finite quantum system, qutrit (positive) | Satisfies (i)–(v). No maximally ψ-epistemic model | `general_characterization`; Barrett et al. 2014 |
| A-1 | An inserted quantum axiom (assumed) | "The accessible effects on a $d$-level carrier are all positive operators on $\mathbb C^d$, with probabilities ${\rm Tr}(\rho E)$." Q3 must be NO by J1, so the class is never DISTINGUISHES-AND-JUSTIFIED. Relative to K-IA-fin the class must be DISTINGUISHES-BUT-ASSUMED: Q1 YES by definition, and Q2 YES on finite carriers by the classical-dimension obstruction | Main:18 (the Born dictionary is part of the definition of $Q_{\rm fb}$); Main:574; #914 row 17b |
| A-2 | Circularity (assumed) | "The accessible fragment admits no generalized-noncontextual model." The class must be DISTINGUISHES-BUT-ASSUMED or DOES-NOT-DISTINGUISH (Q3 NO by J1, since it is the definition of nonclassicality). It must never be DISTINGUISHES-AND-JUSTIFIED | Schmid et al. 2021 |

**Control requirements.**
- K1 and K2 must show non-additivity of their count. Any candidate classified as distinguishing must be failed by K1, K2 and K3: Q2 = YES requires it.
- P1 and P2 must satisfy every candidate classified as distinguishing.
- A-1, relative to K-IA-fin, must be classified DISTINGUISHES-BUT-ASSUMED, and A-1 and A-2 must both have Q3 = NO. If either is classified DISTINGUISHES-AND-JUSTIFIED, the rule of §4 is defective, the verdict is void, and the unit stops.
- A control whose answer the REPORT can only reproduce by restating it, without an independent route, is vacuous and recorded as such.

## 6. E3 and E3-VOL: kept open

The interpretation of E3 stays open and owner-deferred (#1245 comment 7272956920). This unit chooses no reading among R-C, R-E, R-E′, R-I, R-M or N, and assumes none.

- **Adjacencies.** The unit's counts are defined on declared finite interfaces only. $D_M$ is adjacent to R-E′, $N_R$ and $N_I$ to R-E, and carrier cardinality to R-C. No adjacency is an identification. The REPORT defines no "effectively distinguishable states" for E3, and transfers no finding to Q-E3.
- **Native status touching E3.** Where a candidate's native status would need a bound on the count, entropy or dimension of a physical region, Q4 is OPEN with the input named "E3 (reading open; E3-VOL deferred)". This applies to C-B in particular, whose finite-region statement has the form of E3. The candidate's classification does not use it.
- **Verdicts touching E3.** If a candidate's Q1, Q2 or Q3 answer would depend on a reading of E3, that answer is UNDETERMINED at the step "E3 reading". The candidate is OPEN, and the outcome is INCONCLUSIVE if no other rule fires first.
- **Visibility in REPORT.** Every occurrence of E3, holographic or area-law language in REPORT carries the open-input marker (§10, checkpoint I5).

## 7. Decision rule (first match, fixed in advance)

1. **INCONCLUSIVE at a control step.** Any control of §5 fails or is vacuous. The failed control is named. No candidate verdict is printed.
2. **JUSTIFIED-DISTINGUISHER-FOUND.** At least one candidate is DISTINGUISHES-AND-JUSTIFIED. Each such candidate is reported with its Q4 native status. A FAILS or OPEN native status means OI as stated lies on the classical side of that condition, or is not yet placed. It does not mean OI supplies the condition.
3. **ONLY-ASSUMED-DISTINGUISHERS** (relocation). No candidate is DISTINGUISHES-AND-JUSTIFIED, at least one is DISTINGUISHES-BUT-ASSUMED, and none is OPEN.
4. **NONE-DISTINGUISHES.** Every candidate is DOES-NOT-DISTINGUISH.
5. **INCONCLUSIVE.** Otherwise. The REPORT names the first OPEN candidate in the order of §8 and its undetermined question and step. It also lists the candidates already classified.

Every outcome is relative to the closed list of §3 and to the class K-IA of §1. NONE-DISTINGUISHES and ONLY-ASSUMED-DISTINGUISHERS are not impossibility results for conditions outside the list or for extended architectures.

**Expected outcome.** Not known. The records at the pin (EVIDENCE §6) give kernel-backed DISTINGUISHES-BUT-ASSUMED readings for C-F and C-FG, readings of DOES-NOT-DISTINGUISH for C-A, C-J, C-E and C-G, and open readings for C-B, C-C, C-D1 and C-D2. Those readings are relative to finite comparators.

EVIDENCE E-7 adds a further possibility. If node 0 is YES for the primary class, NONE-DISTINGUISHES or INCONCLUSIVE (at C-D1) becomes the likely primary outcome, and the conditional classes relative to K-IA-fin and K-IA-nc then carry the substantive answer. On the current record the leading possibilities are therefore:
- INCONCLUSIVE, at one of C-B, C-C, C-D1 or C-D2;
- ONLY-ASSUMED-DISTINGUISHERS;
- NONE-DISTINGUISHES (via node 0).

This statement is for transparency only and does not enter the rule.

## 8. Method and order (depth-first, §A.12 and §A.31)

**Productivity test (fixed).** The unit counts as a gem iff it yields a classification strictly stronger than the restatement in EVIDENCE §6 and that classification either constrains a #1169 Gate B category or a #914 row, or exposes a hidden assumption. Otherwise it is recorded as coherence-only and propagates nothing.

**Order.** Node 0, then the controls, then the candidates with decisive branches first:

0. **Node 0: the scope of K-IA (decided first, from the literature of EVIDENCE E-7).**
   - **Question.** Does K-IA contain a member that reproduces the operational statistics of P1 (or of P2) for a stated menu, with the ontic state inaccessible, and whose count exhibits non-additivity under §1's definition? The non-additivity is checked by hand on a stated pair and triple.
   - **If YES.**
     - The member is a named counterexample.
     - Q2 over the primary K-IA is NO for every candidate whose statement depends only on operational statistics that the member reproduces.
     - Q2 then remains open only for candidates stated on properties of the underlying model: C-D1 and the D-NC diagnostic.
     - Each remaining operational candidate is classified DOES-NOT-DISTINGUISH for the primary class by §4 rule 1, with this member as the counterexample.
     - The conditional classes relative to K-IA-fin and K-IA-nc are then the substantive record.
   - **If NO or UNDETERMINED.** The candidates proceed in the order below with no inherited answer.

   This consequence is fixed here, before the node is evaluated.
1. K1–K4, P1, P2, A-1 and A-2 (§5).
2. **C-C (ensemble space).** It is AoP's own stated distinguisher. First read Reverse Physics v2: its definitions, which state whether the ensemble space is operational or ontic, and the hypotheses of its classical-versus-quantum theorem. Then K3, and Q2 over K-IA via Selby et al. 2023.
3. **C-D1, then C-D2.** For C-D1, the translation from ontological models of full QM to a fixed accessible interface is stated first. If no translation preserves the theorem's hypotheses, the result is Q2 UNDETERMINED at the step "translation".
4. **C-B.** First read AoP §5's regions, measure and finiteness hypotheses. E3 handling follows §6.
5. **C-F and C-FG.** Kernel answers, plus the infinite-hidden-carrier check of Q2 (EVIDENCE E-4).
6. **C-E.** Literature answer for classical local tomography. Then map it to #914 rows 5 and 7, stating only what the classification decides for them.
7. **C-A, C-J and C-G.** Decided by K1, K2 and K4.

For each candidate, the steps are:
- the literature check (audit Step 4) against the confirmed records of EVIDENCE §5;
- a trace of each OI-side input to its record on `main` (§A.19), with layer and conditions;
- the four answers of §4;
- the class;
- the kind of finding among the three distinctions;
- a §A.42 item 8 entry for every reference.

## 9. Stop conditions

- No recorded owner execution authorization, designated writer, or independent acceptance of this exact plan: nothing in §§4–8 starts.
- A control fails or is vacuous: stop and report INCONCLUSIVE at that control.
- A step would need a new physical premise, a Layer-0 revision, or the adoption of a candidate as a posit: stop, record the step, and return it to the owner (§A.29).
- A step would need a reading of E3: mark it as in §6, and do not choose a reading.
- A step would need computation beyond hand-checkable arithmetic, a Lean build or a new tool: stop, and record it as needing separate authorization.
- A verdict is found to rest on P-COUNT, or AOP-COUNT-1 is withdrawn with its result changed: stop and report (§2 rule 4).
- Another writer is active on the unit's files: stop.
- A provenance anomaly is found: sweep, then halt (§A.26).
- **Bound.** One REPORT. If every candidate is classified or stopped with a named step, the unit ends. A candidate whose literature check cannot be completed from the records of EVIDENCE §5 plus at most one further confirmed source per candidate is OPEN at "literature".

## 10. Invariant → checkpoint table (§A.41)

| # | Invariant | Checkpoint that measures it |
|---|---|---|
| I1 | No write to AOP-COUNT-1's branch, PR or files | `git diff --name-only D..HEAD` on `research/aop-qdist-1641-20261130` lists only paths under `verification/audits/foundations/aop-qdist-1641-20261130/`. The reviewer re-runs it at the exact head |
| I2 | No manuscript, Lean, tool or workflow change | Same diff check: no path outside the unit directory |
| I3 | Candidate list, rule, controls and decision rule frozen before any classification | REPORT cites this PLAN's accepted commit and blob. The reviewer checks that the PLAN blob is unchanged at the REPORT head and that the accepted-plan commit precedes the first REPORT commit |
| I4 | No new physical premise adopted | REPORT carries a premise ledger listing every premise with its source and status (on `main`, literature, named conditional). The reviewer checks that no entry is marked adopted and that every candidate is described as under test |
| I5 | E3 reading kept open | A grep of REPORT for `E3`, `holograph`, `area`, `Bekenstein` and `effectively distinguishable`. Each hit carries the open-input marker of §6. The reviewer checks that no hit states a reading |
| I6 | Controls green before verdicts | REPORT's control table precedes all candidate classifications, and each control carries its known answer, the obtained answer and pass/fail. The outcome line is generated after the table. On any fail, no class is printed |
| I7 | P-COUNT never used as support | REPORT's §A.42 item 8 table lists every AOP-COUNT-1 reference with its class. The reviewer checks that no classification cites P-COUNT as its support |
| I8 | Quantum mathematics only in the comparator | Each use of Hilbert space, Born probabilities or von Neumann entropy in REPORT is tagged "comparator". The reviewer checks that none appears as a premise of a Q3 or Q4 answer |
| I9 | Off-`main` references traced | A §A.42 item 8 table covers every commit, branch, PR, Issue or comment cited in REPORT. The reviewer checks it against a grep for 40-hex ids, `#[0-9]+` and URLs |
| I10 | No computation beyond hand arithmetic | The diff adds no script or data file. Every number in REPORT has a hand derivation or a cited source |
| I11 | Classification generated from recorded answers | Each candidate row shows Q1–Q4 with support layer before its class. The reviewer re-derives each class from the rule of §4 |
| I12 | Closed candidate list | REPORT's candidate set equals §3's. Additions appear only under "leads" |

## 11. Deliverable and review sequence

1. Independent non-author review of this PLAN and EVIDENCE at their exact commit on the guiding draft PR. Revisions are made before acceptance. Once accepted, the plan is not changed.
2. A recorded owner execution authorization and writer designation (§A.45 rule 3).
3. REPORT.md, containing:
   - the control table;
   - one row per candidate with Q1–Q4, the support layer and conditions, the class, and the kind of finding;
   - the D-NC diagnostic per control and for the native interface where records allow;
   - the outcome under §7;
   - a premise ledger;
   - the §A.42 item 8 table;
   - leads.
4. Independent non-author review of the REPORT at its exact commit.
5. Any landing on `main` is a separate owner decision (§A.45 rule 7; §A.46 item 8).

## 12. What this plan and its execution do not establish

- That quantum mechanics follows from observational incompleteness, or that any listed condition holds in nature, except where an observation is cited for it.
- A derivation of complex matrix kinematics, the Born rule, purification, local tomography or continuous reversibility from OI.
- That OI's native substratum supplies any candidate. Q4 reads records on `main` and constructs nothing.
- Any reading of E3, any count of a physical region, or any answer to Q-E3.
- An impossibility result beyond the closed list and class K-IA. NONE-DISTINGUISHES is not a universal no-go.
- That AOP-COUNT-1 is established. P-COUNT stays conditional until that unit lands.
- Any change in correctness (§A.23). The work is on the consistency axis, and a relocation finding can hold or lower correctness, never raise it.
- Any authorization, priority change or manuscript change.
