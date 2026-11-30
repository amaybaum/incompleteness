# OI-AOP-1 (#1641), unit AOP-QDIST-1: bounded plan (rev3)

## Status

- **Revision.** rev3. It revises rev2, reviewed at `75a96996` (REVISE, required change Q-1 and nits (a)–(e)), which revised rev1 (`d883464cebb1cd1697df000f2d68ec73eefedbe4`) and the plan reviewed at `b1910d5ad89b2d324479dc48ad61b88a7771f6cb`. RESPONSE.md (same directory) maps the rev3 changes.
- **Authorization of this plan.** Planning only. The record is [#1641 c.7275952467](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7275952467) (`amaybaum`, 2026-11-30T10:41:51Z). The owner's words as quoted there, verbatim:

  > Approved: bounded planning for OI-AOP-1 (#1641) and OI-STRING (#1556). Execution requires separate approval.
  >
  > For OI-AOP-1, build on AOP-COUNT-1 and investigate what physically justified condition distinguishes quantum non-additivity from classical incomplete access. Keep the E3-VOL interpretation open.
  >
  > For OI-STRING, independently assess the existing confinement obstruction and investigate its finite-time extension T_max(r,q). Distinguish native excitations from emergent effective strings.
  >
  > Use separate branches, obtain independent plan acceptance and respect the applicable concurrency limits. Do not introduce new physical premises or modify manuscripts.

  The record scopes the work to "an evidence review and plan, its independent plan review and revisions, on its own research branch", and states "Writer: Claude".
- **Writer.** The planning writer is recorded: Claude, scoped to planning. Several sessions may answer to that name, so the execution request should identify the writer session.
- **What executing it would need.** Execution needs all of the following (§A.45 rule 3):
  - a separate recorded owner approval, which confirms or designates the execution writer;
  - independent non-author acceptance of this exact committed plan;
  - the owner's answer to OQ-1 (§1);
  - no conflicting writer on the unit's files;
  - compliance with the applicable concurrency limits.

  Until all of these hold, nothing in §§4–8 starts.
- **Evidence.** EVIDENCE.md (same directory). Pin and drafting snapshot `D`: `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`.
- **Register.** No new physical premise is adopted, proposed for adoption or used as a premise. Every condition examined below is a candidate under test, not a posit. A principle that a candidate's justification rests on (§4, J2 route (c)) is named and not adopted. A candidate found to need adoption is reported as a §A.29 Layer-0 question for the owner, and the unit stops there (§9).

## Goal link (§A.47)

- **Item served.** #1641 (tier "High (proposed)", provisional).
- **#1169 (Foundational), Gate B.** Gate B has five candidate categories: Coh-1, Dyn-1, Prep-1, Meas-1 and Comp-1. This unit bears on:
  - Prep-1 and Comp-1, through M-PI, C-E and C-D2;
  - Meas-1, through M-KS and M-LG;
  - Dyn-1, only through the classification of C-F.

  It does not address Coh-1.
- **#914.** The unit serves row 5 (K2: local tomography for pairs) and row 7 (Kₙ: subsystem principle) through C-E, and rows 8 and 9 (control from the stated access) through C-F.
- **What the work would decide for it.** For each condition on a closed list, operational or model-level, it decides two things and reads a third:
  - whether the condition separates finite quantum systems from classical systems with incomplete access whose effective counts are non-additive;
  - whether the condition is physically justified, or is a relocated quantum axiom;
  - whether it holds for the native substratum as stated, which is read from records on `main` and not decided.

  The link names no expected outcome and is not revised once results are in.

## Scope and boundaries

- **Files.** One paper-only unit. Its files are `verification/audits/foundations/aop-qdist-1641-20261130/` EVIDENCE.md, PLAN.md, RESPONSE.md and REPORT.md (§A.36: an audit directory, not the `verification/` root).
- **Branch.** The files go on `research/aop-qdist-1641-20261130`, branched from `D`, with one guiding draft PR linked to #1641 (§A.43).
- **AOP-COUNT-1.** Nothing is written to `research/aop-count-1641-20261129`, to PR #1642, or to `verification/audits/foundations/aop-count-1641-20261129/`, all of which belong to AOP-COUNT-1's exclusive writer.
- **Excluded actions.** No change to `papers/`, `book/`, Lean modules, the census registry, tools or workflows. No CI dispatch, merge, Issue creation or board mutation.
- **Method limits.** No computation beyond hand-checkable arithmetic. No Lean build. No script is added. Kernel results are cited by name at the pin, not rebuilt.
- **Native status.** Native status is read from records on `main` only. No native construction is attempted; that is O-INS, Prep-1 and Meas-1 work.

## Three distinctions kept throughout

- **Mathematical possibility.** Whether a condition holds or fails in a stated model. Examples: whether `diagTheory` satisfies condition (iv), and whether a finite classical carrier admits a continuous reversible path between distinct pure states.
- **Physical selection.** Whether a principle that the corpus states and justifies, an observation independent of accepting the quantum formalism as a whole, or a named principle outside that formalism selects the condition. The question is not whether QM satisfies it.
- **Operational realization.** Whether an embedded observer at a fixed accessible interface can realize or test the condition: which preparations, protocols and retained records it needs, as in AOP-COUNT-1's $K_m(r\mid p)$.

Each finding records which of the three it concerns. A finding of one kind is never reported as one of another. In particular, a condition being mathematically possible in a model is not a finding that it is physically selected.

## The owner's three levels (binding)

Every question of §4 and every outcome text of §7 is tagged with one of these levels. A result at one level is never reported at another.

- **[MR] Mathematical reproduction.** A stated model, whether K-IA member, quantum comparator or OI's stated substratum, reproduces given statistics or satisfies or violates a condition.
- **[PE] Physical explanation.** A stated physical mechanism or principle explains why a condition holds, or why it is violated.
- **[D] Discrimination.** A condition separates one class of systems from another on a stated menu.

**Mapping.**
- Q1 and Q2 are [D].
- Q3 is [PE] for the condition only: it asks whether a principle justifies the condition, not whether OI explains anything.
- Q4 is [MR]: it reads whether OI's stated model satisfies or violates the condition.

No question of this plan is a [PE] finding that OI explains a quantum-side violation of a classical condition.

***

## 1. The question, the comparison classes and the composition rule

**Question (fixed).** Which condition on the closed list of §3, if any, is physically justified and separates quantum non-additivity from classical incomplete access? The list holds operational and model-level conditions, all scored by the same rule.

**Definitions (restated in full; AOP-COUNT-1's notation, provenance only).**

- **Interface.** An interface fixes a preparation domain $P$ and an accessible protocol family $M$, with a finite retained-record alphabet for each protocol $m\in M$. Each protocol has a complete record law $K_m(r\mid p)$, which includes failures and accessible setting tags. For a finite $U\subseteq P$ with a stated prior:
  - $N_R(m)=\exp H(R_m)$;
  - $N_I(m)=\exp I(L;R_m)$;
  - $D_M(U)$ is the maximal size of a subset that one protocol and one decoder identify with probability one.

  Natural logarithms are used throughout.
- **Quantum non-additivity.** The comparator count on finite sets of pure states of $\mathbb C^d$, $d\ge2$, is $Q(U)=\exp S_{\rm vN}(\rho_U)$ with the uniform mixture (Carcassi and Aidala 2023, Eq. 2). Hilbert space, the Born rule and von Neumann entropy occur only in this comparator.
- **Comparator menu.** Each candidate and control states its menu in §3 or §5. Two menus are used:
  - **F:** a stated finite set of preparations, transformations and measurements;
  - **Cont:** the full continuum, meaning every pure and mixed state of $\mathbb C^d$, every finite-outcome POVM and every unitary.

  The menu is fixed before Q1 and Q2 are answered. For every finite menu, a finite-$\Omega$ ψ-complete model, whose ontic state is the preparation label, reproduces the quantum table exactly (EVIDENCE E-9). So a separation that needs to exclude classical reproduction is meaningful only on the menu stated for it.
- **Classical incomplete access (class K-IA).**
  - An ontic carrier $\Omega$ of any cardinality: no total finiteness is assumed, Main:62, and A1 is retired.
  - Preparations are probability laws on $\Omega$.
  - **Transformations** are Markov kernels on $\Omega$; reversible transformations are the measurable bijections among them.
  - Accessible protocols are fixed Markov kernels from $\Omega$ to finite record alphabets. A sequential protocol composes transformation kernels with readout kernels.
  - The effective count is a functional of the induced record laws.
  - A member counts as exhibiting non-additivity when its effective count is non-additive on some pair of disjoint preparation sets under one fixed interface and weighting rule.
  - **Frozen scope.** K-IA is the only class on which candidates are scored. Restrictions of the classical model (finite carrier, noncontextuality, preparation independence, macrorealism, ψ-epistemicity) are model-level candidates in §3, scored like the operational ones. They are not unscored subclasses. EVIDENCE E-7 records why the scope is load-bearing.
- **Composition rule: two branches, both frozen; OQ-1 selects one.**
  - **R-PROD.** The composite of K-IA members with carriers $\Omega_1$ and $\Omega_2$ has carrier $\Omega_1\times\Omega_2$. Joint preparations are any laws on the product, so classical correlation is allowed. A local transformation or readout is the product of its kernel with the identity on the other component. Joint transformations and joint readouts are any kernels on the product.
  - **R-FREE.** The composite carrier is any measurable space with marginalization maps to the components' operational descriptions. It need not be a product.
  - **Consequences of R-PROD** (listed without recommendation):
    - Preparation independence is defined, so M-PI is evaluated as stated.
    - For local readouts with a setting choice on each component, Bell's theorem excludes classical reproduction of entangled statistics. Joint readout kernels on the product can reproduce any single fixed joint measurement table. So a Q2 answer for C-E, C-D2 or C-FG may rest on Bell's theorem, and when it does, it names that dependence.
    - Node 0's composite part does not apply (§8).
    - The framework's adopted Bell branch requires ontic parameter dependence (Main:574). Its native composite realization is therefore not a member of K-IA with local readouts: at the composite level the native substratum lies outside the classical class. This is read from Main, not decided.
    - Composites carry a structural restriction (product carrier) that single systems do not, unlike K-IA's unrestricted-$\Omega$ stance for single systems.
  - **Consequences of R-FREE** (listed without recommendation):
    - Preparation independence is undefined for non-product composites, so M-PI is **not applicable** under R-FREE. It is removed from that branch's scored list and takes no class. The §7 outcomes are then computed over the remaining candidates, so every outcome stays reachable. The REPORT states the removal.
    - The Beltrametti–Bugajski joint pure-state space and models with parameter dependence are members. Node 0 extends to composites with that member, and Q2 for C-E, C-D2 and C-FG has no Bell dependence.
    - The native substratum, with its ontic parameter dependence, lies inside the classical class at the composite level.
    - Composites are unrestricted, consistent with K-IA's unrestricted-$\Omega$ stance.
  - **Candidates whose verdict the choice can decide:** C-E, C-D2, C-FG, M-PI (scored under R-PROD, not applicable under R-FREE) and node 0's composite part. Every other candidate is evaluated identically under both branches. Bell locality as a candidate stays out of scope (#914 row 16).
  - **OQ-1 (owner question, before execution).** Which branch, R-PROD or R-FREE, is the composition rule of K-IA for this unit? Both branches are frozen here, so the answer selects one without amending the plan. Execution does not start without the answer (§9).
- **Native substratum (N).** The architecture stated in Main at the pin: finite visible configuration space (Lemma 1), the stated access whose generated theory is `permTheory` (FrozenSourcing), the passive record-fibre interface (Substratum Proposition 24.5), and the classical intervention dilation (Main:364, :496). Native status is HOLDS, FAILS or OPEN, read from records on `main`.

## 2. Dependence on AOP-COUNT-1

AOP-COUNT-1 is not on `main` (EVIDENCE §1), so any premise taken from it is support off `main` (§A.42 item 8).

**Handling: statement-level reuse, named as conditional. The plan does not wait for AOP-COUNT-1 to land.** The premise is named **P-COUNT**:

> P-COUNT (conditional; off `main` at `cf6b2a0c`, report blob `e4e0d0c1`). In a fixed classical incomplete readout with uniform weights on listed sets, the effective count $\exp H(R)$ is 1 on singletons, additive on a jointly distinguishable pair, non-additive on disjoint sets sharing a record, and falls from $2$ to $3/2^{2/3}$ from the nested pair to the triple while $D_M$ stays at $2$. The same pair and triple values occur in AoP's qubit example. Non-additivity of such a count therefore does not by itself imply nonclassical event probability.

Rules for its use:

1. **No verdict rests on P-COUNT.** The classical controls K1 and K2 (§5) have known answers that follow from elementary Shannon identities stated in this plan. The REPORT derives them by hand under its own trail and cites AOP-COUNT-1 for priority only.
2. **Where P-COUNT appears in REPORT, it appears as a named conditional premise.** It is never presented as established. Its transitive off-`main` citations (EVIDENCE R5) are not used. Native status for C-A is read from Substratum Proposition 24.5 on `main`, not from P-COUNT.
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

Every candidate has a **polarity**:
- **O (operational):** a condition on the operational theory. Quantum systems are to satisfy it and classical members are to fail it.
- **ML (model-level):** a condition $X$ on classical models. It separates when the K-IA models obeying $X$ include no non-additive member reproducing the comparator, while the classical non-additive controls keep models that obey $X$.

| ID | Pol. | Condition | Menu | Source | Concerns |
|---|---|---|---|---|---|
| C-A | O | AoP count properties: unit singleton count, additivity on jointly distinguishable families, failure of unrestricted additivity, and a decrease of the uniform-set count from a nested pair to a triple | F (AoP §7 sets; $z$, $x$ readouts) | Carcassi and Aidala 2023, §§3, 7 | Count |
| C-J | O | Information gap: $N_I<N_R$ for some ensemble at a fixed protocol | F | Holevo 1973 (comparator) | Count |
| C-B | O | A finite count on finite continuous regions of pure states, with each state counting as one | Cont | Carcassi and Aidala 2023, §5 and abstract | Continuum |
| C-C | O | Non-simplex ensemble space (non-unique decomposition of mixtures into extremal ensembles), in AoP's definition | Cont | Reverse Physics v2, arXiv:2608.27543 | Ensemble geometry |
| C-D1 | ML | Maximal ψ-epistemicity: indistinguishability of pure preparations fully accounted for by overlap of ontic distributions, stated for $d\ge3$ | Cont, $d\ge3$ | Barrett et al. 2014; Leifer 2014 | Distinguishability |
| C-D2 | O | Purification | Cont, composites under the OQ-1 branch | Chiribella et al. 2011 | Purity |
| C-E | O | Local tomography and composition | Cont, composites under the OQ-1 branch | Hardy 2001; Barrett 2007; Masanes and Müller 2011; #914 rows 5, 7 | Composition |
| C-F | O | Continuous reversibility or full reversible control | Cont | Hardy 2001 (axiom 5); GeneralCarrier condition (iv) | Transformations |
| C-G | O | Each of completion conditions (i), (ii), (iii), (v), alone | Cont (kernel setting: all Kraus instruments) | Main:574; `five_way_minimality` | Well-formedness, composition |
| C-FG | O | Completion conditions (i)–(v) jointly, within complex matrix kinematics | Cont | Main:364, :574; `exactAll_iff_physical_general` | All |
| M-FIN | ML | Bounded (finite) ontic carrier | Cont (every finite menu is reproducible with finite $\Omega$, EVIDENCE E-9) | Hardy 2004 (ontological excess baggage); Montina 2008; Main:574 classical-dimension obstruction | Ontic size |
| M-GNC | ML | Generalized (Spekkens) noncontextuality for preparations and measurements, with the Leibniz justification stated by Spekkens | F (the finite preparation set of Spekkens 2005; the Mazurek et al. 2016 protocol) | Spekkens 2005; Spekkens 2019 (arXiv:1909.04628); Schmid et al. 2021 | Operational equivalence |
| M-KS | ML | Kochen–Specker noncontextuality: outcome-deterministic and measurement-noncontextual for projective measurements, stated for $d\ge3$ | F (a finite Kochen–Specker set), $d\ge3$ | Kochen and Specker 1967 | Measurement |
| M-PI | ML | ψ-epistemic with preparation independence on product preparations (ontic separability) | F (the PBR menu), composites under R-PROD; not applicable under R-FREE (§1) | Pusey et al. 2012; Leifer 2014 | Preparation |
| M-LG | ML | Leggett–Garg macrorealism with noninvasive measurability | F (a three-time protocol on a qubit) | Leggett–Garg; Main:496 | Sequential measurement |

**Dimension restrictions.** C-D1 and M-KS are stated for $d\ge3$ from the start, and the qubit is a known exception recorded in EVIDENCE §6:
- the Kochen–Specker qubit model is maximally ψ-epistemic;
- Bell (1966) and Kochen and Specker (1967) give KS-noncontextual qubit models.

AoP's benchmark is a qubit. A separation by C-D1 or M-KS therefore does not reach that benchmark, and the REPORT says so.

The Kochen–Specker qubit model covers projective measurements only, while the Cont menu includes POVMs. Ray, Chaturvedi and Saha (arXiv:2509.10437) give a qubit no-go for maximally ψ-epistemic models with non-projective measurements. This is recorded beside the qubit exception, and the $d\ge3$ restriction of C-D1 is kept as the conservative statement.

**Nesting (Leifer and Maroney 2013).** For ontological models of quantum statistics, preparation noncontextuality implies maximal ψ-epistemicity, which implies Kochen–Specker noncontextuality. M-GNC (its preparation part), C-D1 and M-KS are therefore nested, and their Q1 answers must respect the chain. For example, Q1 = YES for M-KS at $d\ge3$ entails Q1 = YES for C-D1 and for the preparation part of M-GNC at $d\ge3$. The REPORT checks this consistency before printing classes.

**M-FIN and A1.**
- M-FIN is per-system finiteness of the ontic carrier of a classical model. A1, total finiteness of the substratum, implies M-FIN for every subsystem, but M-FIN does not imply A1.
- A1 is retired, so M-FIN's Q3 cannot reach YES, nor the conditional value of §4, by any route that amounts to positing a finite ontic carrier. That includes a finitism principle under route (c), a cardinality reading of E3, or a reading of Lemma 1 (visible finiteness) as total finiteness.
- A result of that kind fires the stop of §9. M-FIN is then OPEN at "owner", and the matter goes to the owner as a §A.29 / A1 question. If the stop does not fire, M-FIN is classified by §4, where its Q3 cannot be YES or COND through such a route, so its class is at most DISTINGUISHES-BUT-ASSUMED.

**Status at the pin and provisional reading.** These are listed in EVIDENCE §6. They are not verdicts, and §4 re-decides each one.

## 4. Per-candidate questions and classification rule (fixed before any candidate is classified)

For each candidate $X$, in the order of §8, the REPORT answers four questions on $X$'s stated menu. Each answer is YES, NO or UNDETERMINED, with Q3 also allowing COND. Each answer states its support layer (kernel, exact algebra, paper derivation, published theorem, numerical), its conditions and its level tag.

**Q1 (quantum side) [D].**
- **O:** does every finite quantum system in the stated dimension range satisfy $X$?
- **ML:** is it the case that no K-IA member obeying $X$ reproduces the comparator's statistics at the stated menu and dimension? In other words, are the quantum statistics excluded by $X$?

**Q2 (classical side) [D].**
- **O:** does every K-IA member that exhibits non-additivity fail $X$? A single non-additive member that satisfies $X$ makes Q2 NO. A YES needs a theorem or paper argument over the class. Agreement with the controls alone is not a YES.
- **ML:** do the classical non-additive controls K1, K2, K3 and K4 each admit a K-IA model that obeys $X$ and keeps their stated record laws? A YES is shown control by control. A control may be re-modelled by another K-IA model with the same record laws, and the REPORT names the model it uses. For example, K1 as drawn is ψ-ontic, since $a$ and $c$ are distinct ontic points. Where only a re-model obeys $X$, as may be the case for C-D1 or M-PI, the REPORT says so.

**Q3 (justified) [PE, for the condition only].** Q3 takes one of four values: YES, COND, NO or UNDETERMINED.
- **J1.** $X$ is stated without Hilbert space, complex amplitudes or the Born rule.
- **J2.** One of three routes supports $X$:
  - **(a)** a cited argument derives $X$ from items of Main's posit ledger with no new posit;
  - **(b)** an observation forces $X$ independently of accepting the quantum formalism as a whole;
  - **(c)** a published argument **derives** $X$ from a named principle $P$, in the sense that $X$ follows from $P$ together with premises that are themselves stated. Three further conditions apply:
    - $P$ is stated without quantum vocabulary and is not $X$ or equivalent to it.
    - $P$ has support beyond $X$, fixed in advance as follows: $P$ is a premise of at least one published derivation of a physical result that is not $X$, not a statement of the quantum formalism, and confirmed by observation. That result and its derivation from $P$ must be named in the cited source for $P$ (or a source it cites for the purpose), not found by the executor. The REPORT quotes the passage.
    - A stated motivation, an argument that $X$ is natural given $P$, or a description of $X$ as "reasonable" is not route (c).
- **J3.** Within the comparison setting, $X$ is not equivalent to a postulate of Hardy 2001, Chiribella et al. 2011 or Masanes and Müller 2011, or to a GeneralCarrier condition together with its kinematics. The exception is that J2 route (a) or (b) reaches $X$ from premises outside that list. **A route (c) principle does not by itself meet this exception:** when $X$ is a listed postulate, route (c) alone leaves J3 failed.

**Values.**
- **YES** iff J1 holds, J2 holds through route (a) or (b), and J3 holds.
- **COND** iff J1 holds, J2 holds through route (c) only, and J3 holds without its exception. The principle $P$ is named and not adopted; it is a hypothesis in the sense of §A.29.
- **NO** iff J1 fails, or J3 fails and no route (a) or (b) derivation meets its exception.
- **UNDETERMINED** otherwise.
- **M-FIN limit:** M-FIN cannot take YES or COND through a route that amounts to positing a finite ontic carrier (§3, "M-FIN and A1").

**Q4 (native) [MR].** Does $X$ hold for the native substratum? The answer is HOLDS, FAILS or OPEN, read from records on `main` only. Q4 is reported with every classification but does not enter it. Its reading depends on polarity:
- **O candidates.**
  - HOLDS: OI's stated model satisfies the condition that quantum systems satisfy, so it lies on the quantum side of $X$.
  - FAILS: OI's stated model lies on the classical side of $X$.
  - OPEN: it is not yet placed.
- **ML candidates.**
  - HOLDS: OI's stated model obeys the classical restriction $X$. Where Q1 = YES, it therefore cannot reproduce the comparator on $X$'s menu, and it lies on the classical side. Where Q1 is not YES, HOLDS places nothing.
  - FAILS: OI's stated model violates $X$, so it lies on the quantum side of $X$. For example, Main:582 gives Kochen–Specker contextuality of the constructed realization for $d\ge3$.
  - OPEN: it is not yet placed.

For either polarity, a Q4 answer is [MR]. A FAILS for an ML candidate shows that OI's stated model reproduces a violation. It does not show that OI physically explains the violation.

**Classification (precedence in this order).**

1. **DOES-NOT-DISTINGUISH** iff Q1 = NO or Q2 = NO. One established counterexample decides it, whatever Q3 is. [D]
2. **DISTINGUISHES-AND-JUSTIFIED** iff Q1 = YES, Q2 = YES and Q3 = YES. [D; PE for the condition]
3. **DISTINGUISHES-CONDITIONALLY** iff Q1 = YES, Q2 = YES and Q3 = COND. The class names the principle $P$ and states that it is not adopted. It ranks below DISTINGUISHES-AND-JUSTIFIED. [D; the justification is conditional on a hypothesis]
4. **DISTINGUISHES-BUT-ASSUMED** (a relocation) iff Q1 = YES, Q2 = YES and Q3 = NO. [D]
5. **OPEN** otherwise. The REPORT names the undetermined question and the step at which it stopped.

A class is generated from the four recorded answers. It is not drafted in advance. Any branch reaching DISTINGUISHES-AND-JUSTIFIED or DISTINGUISHES-CONDITIONALLY is pressure-tested before it is accepted (§A.31):
- its J2 support is re-read for an imported quantum premise, and for a route (c) argument that is a motivation rather than a derivation;
- for O candidates, Q2 is checked against an infinite-carrier member of K-IA, such as the node 0 member;
- for ML candidates, Q1 is checked against the qubit exceptions and the nesting of §3.

**Calibration.**
- Q3 has a positive control, J-POS (§5), which reaches YES. J-POS is a near-tautology (normalized record frequencies). It shows that J1–J3 can be passed, not that any substantive condition can pass them.
- Q3 has a route (c) countercontrol, A-5 (§5), which must not reach YES or COND.
- The plan names no candidate route to YES through (a) or (b). The plausible non-NO outcomes are COND, possibly for M-GNC, and UNDETERMINED.

## 5. Controls (answers known independently of this unit)

A verdict is void if any control fails or is vacuous (§A.29; code-review rules on controls). The controls are evaluated and recorded before any candidate is classified.

| Control | Role | Menu | Known answer | Source of the answer |
|---|---|---|---|---|
| K1 | Classical incomplete access, deterministic (negative) | F | A visible bit with a decoupled spectator, a visible-only readout, preparations $(0,0)$, $(1,0)$, $(0,1)$ and uniform weights. Count 1 on each singleton, 2 on $\{(0,0),(1,0)\}$, 1 on $\{(0,0),(0,1)\}$ (non-additive). $\exp h(1/3)=3/2^{2/3}<2$ on the triple. $D_M=2$ on the pair and on the triple | Shannon entropy of $(1/2,1/2)$, $(1,0)$ and $(2/3,1/3)$, elementary. P-COUNT C2 cited for priority only |
| K2 | Classical incomplete access, noisy (negative) | F | A binary channel with flip probability $1/4$ and inputs 0, 1 and a fair bit. All three laws are distinct. $N_R=2$ on the uniform pair and on the uniform triple, and $I(L;R)$ falls from $t=\ln2-h(1/4)$ to $2t/3$ | Elementary mutual-information identities. P-COUNT C3 for priority only |
| K3 | Classical incomplete access, literature (negative) | F | Spekkens' toy theory, elementary system: four ontic states and knowledge-balanced epistemic states. It admits a noncontextual ontological model by construction. It satisfies purification: existence of purifications, and their equivalence up to permutations of the reference systems, which are the toy theory's reversible transformations (Disilvestro and Markham 2017, Theorem 1 and the statement preceding it, confirmed against the text). Under the fixed readout $\{1{\vee}2\mid3{\vee}4\}$ with uniform weights, $N_I$ is $1$ on each singleton, $2$ on $\{\{12\},\{34\}\}$ (additive), and $\exp\!\big(h(1/4)-\tfrac12\ln2\big)\approx1.24<1+1$ on the union of the disjoint singletons $\{\{12\}\}$ and $\{\{13\}\}$ (non-additive). Here $\{ij\}$ is the epistemic state uniform on ontic states $i$ and $j$, and the record laws of $\{12\}$, $\{34\}$ and $\{13\}$ are $(1,0)$, $(0,1)$ and $(1/2,1/2)$ | Spekkens 2007 (model); Disilvestro and Markham 2017, Theorem 1 (purification), cited as such by Barnum et al. 2017; count by elementary identities |
| K4 | Diagonal-preserving theory in the OI operational setting (negative). Paper derivation | F | `diagTheory` satisfies (i), (ii), (iii) and (v), fails (iv) and realizes the sealed OI core (kernel). It also has a non-additive interface (paper derivation). Take the level-2 carrier, with the ancilla factor as the visible bit and the system factor as an unread spectator. The readout is the available level-2 ancilla readout `readout` (`readout_avail`). The inputs are the diagonal basis states (ancilla, system) $=(0,0),(1,0),(0,1)$, stipulated as in K1. The record laws are then K1's, so the count is non-additive by K1's arithmetic. On these diagonal inputs the theory acts as a classical model. Whether an available preparation produces these inputs is not claimed. If the module's definitions do not support the readout reading, K4 serves only for the condition pattern, and Q2 for C-G is UNDETERMINED at "K4 interface" | Kernel: `five_way_minimality`, `oi_alone_not_qm`, `readout_avail` (on `main`); K1 arithmetic |
| P1 | Finite quantum system, qubit (positive) | F for counts; Cont for (i)–(v) | $Q=2$ on an orthogonal pair. Eigenvalues $(1\pm\sqrt p)/2$ for squared overlap $p$. Satisfies (i)–(v). Preparation contextual (no generalized-noncontextual model, F menu of Spekkens 2005) | AoP Eq. 2; `exactAll_iff_physical_general`; Spekkens 2005 |
| P2 | Finite quantum system, qutrit (positive) | Cont; F for the KS set | Satisfies (i)–(v). No maximally ψ-epistemic model. No KS-noncontextual model | `general_characterization`; Barrett et al. 2014; Kochen and Specker 1967 |
| A-1 | J1 check (inserted quantum axiom) | Cont | "The accessible effects on a $d$-level carrier are all positive operators on $\mathbb C^d$, with probabilities ${\rm Tr}(\rho E)$." Q3 must be NO, through J1. On the Cont menu, finite classical carriers cannot reproduce it (classical-dimension obstruction). For any F menu they can (EVIDENCE E-9). The class is never DISTINGUISHES-AND-JUSTIFIED or DISTINGUISHES-CONDITIONALLY | Main:18; Main:574; #914 row 17b |
| A-3 | J3 check (inserted axiom without quantum vocabulary) | Cont | Masanes–Müller "all measurements allowed": every mathematically well-defined measurement on the state space is physically allowed. J1 passes and J3 fails (it is a Masanes–Müller postulate). By §4 J3, route (c) cannot meet the exception, and no route (a) or (b) derivation of this postulate is among the sources of EVIDENCE §5. Q3 must be NO, reached through J3. If the REPORT finds a route (a) or (b) derivation, the control is reported as failed and the verdict is void | Masanes and Müller 2011; §4 J3 |
| A-4 | J3 check (inserted axiom without quantum vocabulary) | Cont | Hardy's subspace axiom: a system whose state is constrained to an $M$-dimensional subspace behaves like a system of dimension $M$. J1 passes and J3 fails (Hardy axiom 3). Route (c) cannot meet the exception, and no route (a) or (b) derivation is among the sources of EVIDENCE §5. Q3 must be NO, reached through J3, with the same failure clause as A-3 | Hardy 2001; §4 J3 |
| A-5 | Route (c) countercontrol | Cont, composites under the OQ-1 branch | Chiribella–D'Ariano–Perinotti purification (Postulate 1: every state has a purification, and for a fixed purifying system any two purifications of the same state are connected by a reversible transformation on the purifying system), together with the authors' own motivating principle, frozen verbatim from the Introduction of arXiv:1011.6451v3: "The purification principle expresses a law of conservation of information, stating that at least in principle, irreversibility can always be reduced to the lack of control over an environment." J1 passes and J3 fails (a CDP postulate). The motivating principle, offered as route (c), may at most supply COND-type support, and by §4 J3 it cannot meet the exception. Q3 must be NO, never YES or COND. If the rule yields YES or COND, route (c) is defective, the verdict is void, and the unit stops | Chiribella et al. 2011; §4 J2, J3 |
| J-POS | Q3 positive calibration | F | "The record law of each accessible protocol is a normalized probability law on its record alphabet." J1 passes. J2 route (b) holds, since recorded relative frequencies are normalized whatever theory explains them. J3 holds through its exception: the condition is comparable to Hardy's axiom 1, but J2 route (b) reaches it from observation. Q3 must be YES. Both classical and quantum satisfy it, so its class is DOES-NOT-DISTINGUISH. It is a near-tautology and calibrates only that Q3 can be passed | Elementary; Hardy 2001 axiom 1 for comparison |

**Control requirements.**
- K1, K2, K3 and K4 must show non-additivity of their count.
- For O candidates classified as distinguishing, K1–K4 must fail the candidate: Q2 = YES requires it. For ML candidates classified as distinguishing, K1–K4 must each admit an $X$-obeying model.
- P1 and P2 must satisfy every O candidate classified as distinguishing within their dimension range, and must be excluded by every ML candidate classified as distinguishing.
- A-1, A-3, A-4 and A-5 must have Q3 = NO, with A-3, A-4 and A-5 reaching NO through J3 while passing J1. Otherwise J3 is not exercised and the control is vacuous. A-5 must in addition show that a route (c) principle offered for a listed postulate does not yield YES or COND.
- J-POS must have Q3 = YES. If it does not, J1–J3 cannot be passed at all, the rule is defective, the verdict is void, and the unit stops.
- A control whose answer the REPORT can only reproduce by restating it, without an independent route, is vacuous and recorded as such.

## 6. E3 and E3-VOL: kept open

The interpretation of E3 stays open and owner-deferred (#1245 comment 7272956920). This unit chooses no reading among R-C, R-E, R-E′, R-I, R-M or N, and assumes none.

- **Adjacencies.** The unit's counts are defined on declared finite interfaces only. $D_M$ is adjacent to R-E′, $N_R$ and $N_I$ to R-E, and carrier cardinality (M-FIN) to R-C. No adjacency is an identification. The REPORT defines no "effectively distinguishable states" for E3, and transfers no finding to Q-E3.
- **Native status touching E3.** Where a candidate's native status would need a bound on the count, entropy or dimension of a physical region, Q4 is OPEN with the input named "E3 (reading open; E3-VOL deferred)". This applies to C-B and to M-FIN in particular. The candidate's classification does not use it.
- **Verdicts touching E3.** If a candidate's Q1, Q2 or Q3 answer would depend on a reading of E3, that answer is UNDETERMINED at the step "E3 reading". The candidate is OPEN, and the outcome is INCONCLUSIVE if no other rule fires first. For M-FIN this means that E3 cannot be cited under J2 for a finite total carrier. The same applies to route (c) (§3, "M-FIN and A1").
- **Visibility in REPORT.** Every occurrence of E3, holographic or area-law language in REPORT carries the open-input marker (§10, checkpoint I5).

## 7. Decision rule (first match, fixed in advance)

1. **INCONCLUSIVE at a control step.** Any control of §5 fails or is vacuous. The failed control is named. No candidate verdict is printed.
2. **JUSTIFIED-DISTINGUISHER-FOUND** [D; PE for the condition]. At least one candidate, operational or model-level, is DISTINGUISHES-AND-JUSTIFIED. Each such candidate is reported with:
   - its polarity, menu, dimension range and composition branch;
   - its route, (a) or (b);
   - its Q4 native status [MR], read by polarity (§4).
3. **CONDITIONAL-DISTINGUISHER-FOUND** [D; justification conditional on a hypothesis]. No candidate is DISTINGUISHES-AND-JUSTIFIED, and at least one is DISTINGUISHES-CONDITIONALLY. The outcome line itself names each principle $P$ and states "not adopted". Each candidate is reported as in rule 2. The OPEN candidates are listed as able to outrank it.
4. **ONLY-ASSUMED-DISTINGUISHERS** (relocation) [D]. No candidate is DISTINGUISHES-AND-JUSTIFIED or DISTINGUISHES-CONDITIONALLY, at least one is DISTINGUISHES-BUT-ASSUMED, and none is OPEN.
5. **NONE-DISTINGUISHES** [D]. Every candidate is DOES-NOT-DISTINGUISH.
6. **INCONCLUSIVE.** Otherwise. The REPORT names the first OPEN candidate in the order of §8 and its undetermined question and step. It also lists the candidates already classified.

**Native status, by polarity [MR].**
- For an O candidate, FAILS or OPEN means OI as stated lies on the classical side of that condition, or is not yet placed.
- For an ML candidate, HOLDS means OI's stated model obeys the classical restriction, which is the classical side where Q1 = YES and places nothing otherwise. FAILS means it violates the restriction, which is the quantum side. OPEN means it is not yet placed.
- In neither case does a native status show that OI supplies, or physically explains, the condition or its violation.

**The answer to the owner's question.** The owner asked "what physically justified condition distinguishes quantum non-additivity from classical incomplete access". The answer is the outcome of this rule over the whole closed list, operational and model-level together, under the composition branch OQ-1 selects. It is a [D] answer with a Q3 justification status, not a [PE] answer about OI.
- Under JUSTIFIED-DISTINGUISHER-FOUND, the answer is the set of DISTINGUISHES-AND-JUSTIFIED candidates, each with its polarity, menu, dimension range, route and native status.
- Under CONDITIONAL-DISTINGUISHER-FOUND, the answer is that the listed candidates distinguish if the named principles hold. The principles are not adopted, and no physically justified distinguisher was found on routes (a) or (b).
- Under ONLY-ASSUMED-DISTINGUISHERS, the answer is that every separating condition on the list is a relocation, with the list.
- Under NONE-DISTINGUISHES, the answer is that no condition on the list separates.
- Under INCONCLUSIVE, the answer is the named open step.

No report on a subclass of K-IA, and no unscored diagnostic, substitutes for this answer. Every outcome is relative to the closed list of §3 (less M-PI under R-FREE), to the class K-IA of §1 and to the selected composition branch. NONE-DISTINGUISHES and ONLY-ASSUMED-DISTINGUISHERS are not impossibility results for conditions outside the list or for extended architectures.

**Expected outcome.** Not known.
- **Operational candidates.** The records at the pin (EVIDENCE §6) give readings of DOES-NOT-DISTINGUISH for C-A, C-J, C-E and C-G. C-F and C-FG read as assumed if the classical carrier is finite (M-FIN's restriction), and as DOES-NOT-DISTINGUISH on K-IA if node 0 is YES. C-B, C-C and C-D2 read as open; C-D2 leans to DOES-NOT-DISTINGUISH through K3.
- **Model-level candidates.** They carry the substantive possibilities: M-FIN (Q3 limited by §3, "M-FIN and A1"), M-GNC (route (c) through the Leibniz principle, if met as a derivation), M-KS, M-PI, M-LG and C-D1, each open at the pin.
- **Leading possibilities.** CONDITIONAL-DISTINGUISHER-FOUND (for example through Leibniz's principle, if route (c) is met as a derivation), ONLY-ASSUMED-DISTINGUISHERS, and INCONCLUSIVE at a model-level candidate.

This statement is for transparency only and does not enter the rule.

## 8. Method and order (depth-first, §A.12 and §A.31)

**Productivity test (fixed).** The unit counts as a gem iff it yields a classification strictly stronger than the restatement in EVIDENCE §6 and that classification either constrains a #1169 Gate B category or a #914 row, or exposes a hidden assumption. Otherwise it is recorded as coherence-only and propagates nothing.

**Order.** Node 0, then the controls, then the candidates with decisive branches first:

0. **Node 0: K-IA and quantum reproduction (decided first, from the literature of EVIDENCE E-7).**
   - **Question.** On the Cont menu for single-system prepare, transform and measure statistics, does K-IA contain a member that reproduces P1 (or P2) with the ontic state inaccessible, and whose count exhibits non-additivity under §1's definition? The non-additivity is checked by hand on a stated pair and triple. The candidate member is a Beltrametti–Bugajski-type ψ-complete model, read through Harrigan and Spekkens (2010). Composite statistics are outside node 0 under R-PROD. Under R-FREE, node 0 also asks the question for composites, with the Beltrametti–Bugajski joint pure-state space as the candidate member.
   - **If YES.**
     - The member is a named counterexample.
     - Q2 is NO for every O candidate whose statement depends only on single-system statistics that the member reproduces.
     - Under R-PROD, O candidates that need composites (C-E, C-D2, and C-FG at its ancilla levels) are not decided by node 0. Under R-FREE they are decided by node 0's composite part where it is YES.
     - No ML candidate is decided by node 0.
   - **If NO or UNDETERMINED.** The candidates proceed in the order below with no inherited answer.

   This consequence is fixed here, before the node is evaluated.
1. K1–K4, P1, P2, A-1, A-3, A-4, A-5 and J-POS (§5).
2. **M-GNC.** The Leibniz justification (Spekkens 2019) is assessed under J2 route (c) and J3. Q1 comes from Spekkens 2005. Q2 checks K1–K4 for noncontextual models, using Schmid et al. 2021 and Selby et al. 2023 for accessible fragments. Q4 is read from Main:582, which does not claim it.
3. **M-FIN.** Q1 on the Cont menu comes from Hardy 2004, Montina 2008 and Main:574. Q2: K1–K4 are finite. Q3 reads J2 against Main:48 and :62, where total cardinality is open and A1 retired. E3 is handled under §6.
4. **M-PI (under R-PROD only), then C-D1, then M-KS, then M-LG.**
   - For C-D1 the translation from ontological models of full QM to a fixed accessible interface is stated first. If no translation preserves the theorem's hypotheses, the result is UNDETERMINED at the step "translation".
   - Q4 for M-KS is read from Main:582, and for M-LG from Main:496 and :364.
5. **C-C (ensemble space).** It is AoP's own stated distinguisher. First read Reverse Physics v2: its definitions, which state whether the ensemble space is operational or ontic, and the hypotheses of its classical-versus-quantum theorem. Then K3, and Q2 over K-IA via Selby et al. 2023.
6. **C-D2, then C-B.** For C-B, first read AoP §5's regions, measure and finiteness hypotheses. E3 handling follows §6.
7. **C-F and C-FG.** Kernel answers, plus the node 0 check of Q2 (EVIDENCE E-4, E-7).
8. **C-E.** Literature answer for classical local tomography under the selected composition branch. Then map it to #914 rows 5 and 7, stating only what the classification decides for them.
9. **C-A, C-J and C-G.** Decided by K1, K2 and K4. C-A's Q4 is read from Substratum Proposition 24.5 on `main`.

For each candidate, the steps are:
- the literature check (audit Step 4) against the confirmed records of EVIDENCE §5;
- a trace of each OI-side input to its record on `main` (§A.19), with layer and conditions;
- the four answers of §4 on the stated menu;
- the class;
- the kind of finding among the three distinctions, and its level tag ([MR], [PE] or [D]);
- a §A.42 item 8 entry for every reference.

## 9. Stop conditions

- No recorded owner execution approval with writer confirmation, no independent acceptance of this exact plan, or no answer to OQ-1: nothing in §§4–8 starts.
- A control fails or is vacuous: stop and report INCONCLUSIVE at that control.
- A step would need a new physical premise, a Layer-0 revision, or the adoption of a candidate or of a route (c) principle as a posit: stop, record the step, and return it to the owner (§A.29).
- A step would need a reading of E3: mark it as in §6, and do not choose a reading.
- A step would need computation beyond hand-checkable arithmetic, a Lean build or a new tool: stop, and record it as needing separate authorization.
- A verdict is found to rest on P-COUNT, or AOP-COUNT-1 is withdrawn with its result changed: stop and report (§2 rule 4).
- Another writer is active on the unit's files, or a concurrency limit would be exceeded: stop.
- A provenance anomaly is found: sweep, then halt (§A.26).
- A step would yield YES or COND for M-FIN by a route that amounts to positing a finite ontic carrier (a finitism principle, a cardinality reading of E3, or Lemma 1 read as total finiteness): stop, record M-FIN as OPEN at "owner", and return it to the owner as a §A.29 / A1 question. The stop is scoped to M-FIN: the other candidates continue in the order of §8.
- A route (c) argument turns out to be a motivation rather than a derivation: Q3 is not COND. Record the argument and continue under §4.
- **Bound.** One REPORT. If every candidate is classified or stopped with a named step, the unit ends. A candidate whose literature check cannot be completed from the records of EVIDENCE §5 plus at most one further confirmed source per candidate is OPEN at "literature".

## 10. Invariant → checkpoint table (§A.41)

| # | Invariant | Checkpoint that measures it |
|---|---|---|
| I1 | No write to AOP-COUNT-1's branch, PR or files | `git diff --name-only $(git merge-base main HEAD) HEAD` on `research/aop-qdist-1641-20261130` lists only paths under `verification/audits/foundations/aop-qdist-1641-20261130/`. The merge-base is `D` before any reconciliation and the reconciled base after one, so later history entering by reconciliation does not trip the check. The reviewer re-runs it at the exact head |
| I2 | No manuscript, Lean, tool or workflow change | Same merge-base diff: no path outside the unit directory |
| I3 | Candidate list, polarities, menus, rule, classes, controls, both composition branches and decision rule frozen before any classification | REPORT cites this PLAN's accepted commit and blob. The reviewer checks that the PLAN blob is unchanged at the REPORT head and that the accepted-plan commit precedes the first REPORT commit |
| I4 | No new physical premise adopted | REPORT carries a premise ledger listing every premise with its source and status (on `main`, literature, named conditional, route (c) principle not adopted). The reviewer checks that no entry is marked adopted and that every candidate is described as under test |
| I5 | E3 reading kept open | A grep of REPORT for `E3`, `holograph`, `area`, `Bekenstein` and `effectively distinguishable`. Each hit carries the open-input marker of §6. The reviewer checks that no hit states a reading |
| I6 | Controls green before verdicts | REPORT's control table precedes all candidate classifications, and each control carries its known answer, the obtained answer and pass/fail. The outcome line is generated after the table. On any fail, no class is printed |
| I7 | P-COUNT never used as support | REPORT's §A.42 item 8 table lists every AOP-COUNT-1 reference with its class. The reviewer checks that no classification cites P-COUNT as its support, including C-A's Q4 |
| I8 | Quantum mathematics only in the comparator | Each use of Hilbert space, Born probabilities or von Neumann entropy in REPORT is tagged "comparator". The reviewer checks that none appears as a premise of a Q3 or Q4 answer |
| I9 | Off-`main` references traced | A §A.42 item 8 table covers every commit, branch, PR, Issue or comment cited in REPORT. The reviewer checks it against a grep for 40-hex ids, `#[0-9]+` and URLs |
| I10 | No computation beyond hand arithmetic | The diff adds no script or data file. Every number in REPORT has a hand derivation or a cited source |
| I11 | Classification generated from recorded answers | Each candidate row shows its polarity, menu, composition branch, Q1–Q4 with level tags and support layer, the J2 route (a, b or c) with the principle $P$ and its named support result where the route is (c), and the J3 exception status, before its class. The reviewer re-derives each class from §4 (including DISTINGUISHES-CONDITIONALLY from Q3 = COND) and the outcome from §7 (including CONDITIONAL-DISTINGUISHER-FOUND, whose line names each $P$ as not adopted) |
| I12 | Closed candidate list | Under R-PROD, REPORT's candidate set equals §3's. Under R-FREE, it equals §3's less M-PI, which is listed as not applicable with the reason of §1. Additions appear only under "leads" |
| I13 | Source bound per candidate | Each candidate row in REPORT lists the sources it consulted beyond EVIDENCE §5, at most one, with a confirmed bibliographic record. The reviewer checks the count |
| I14 | OQ-1 answered before execution | REPORT quotes the owner's answer to OQ-1 with its author, time and link, and that record precedes the first REPORT commit |
| I15 | Level tags kept apart | Every Q answer and outcome sentence in REPORT carries [MR], [PE] or [D]. The reviewer checks that no [MR] or [D] result is stated as [PE], and that no sentence states that OI physically explains a violation |

## 11. Deliverable and review sequence

1. Independent non-author review of this PLAN and EVIDENCE at their exact commit on the guiding draft PR. Revisions are made before acceptance. Once accepted, the plan is not changed.
2. A recorded owner execution approval that confirms or designates the writer (§A.45 rule 3), and the owner's answer to OQ-1.
3. REPORT.md, containing:
   - node 0's answer;
   - the control table;
   - one row per candidate with its polarity, menu, Q1–Q4, support layer and conditions, class, and kind of finding;
   - the outcome under §7, stated as the answer to the owner's question;
   - a premise ledger;
   - the §A.42 item 8 table;
   - leads.
4. Independent non-author review of the REPORT at its exact commit.
5. Any landing on `main` is a separate owner decision (§A.45 rule 7; §A.46 item 8).

## 12. What this plan and its execution do not establish

- That quantum mechanics follows from observational incompleteness, or that any listed condition holds in nature, except where an observation is cited for it.
- A derivation of complex matrix kinematics, the Born rule, purification, local tomography or continuous reversibility from OI.
- The truth or adoption of any route (c) principle, such as Leibniz's principle.
- That OI's native substratum supplies any candidate. Q4 reads records on `main` and constructs nothing.
- That OI physically explains any violation of a classical condition. Showing that QM, or OI's realization, violates a condition is discrimination or mathematical reproduction, not explanation.
- A finite ontic carrier, or any A1-type premise, under any route.
- Any reading of E3, any count of a physical region, or any answer to Q-E3.
- An impossibility result beyond the closed list, class K-IA and the selected composition branch. NONE-DISTINGUISHES is not a universal no-go.
- That AOP-COUNT-1 is established. P-COUNT stays conditional until that unit lands.
- Any change in correctness (§A.23). The work is on the consistency axis, and a relocation finding can hold or lower correctness, never raise it.
- Any authorization, priority change or manuscript change.
