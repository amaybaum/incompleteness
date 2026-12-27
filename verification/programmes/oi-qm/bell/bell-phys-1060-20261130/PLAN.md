# BELL-PHYS under #1060: physical principles for the Tsirelson bound and the quantum correlation set. Plan (rev 1.2)

## Standing

- **What this is.** A bounded, lightweight research plan, model-written. It contains no argument and no result. It adopts, establishes and authorizes nothing. Every candidate principle below is a named hypothesis under test, not a premise (AGENTS.md §A.29, "Introduce, then challenge"; §A.50 item 6).
- **Revision.** rev 1 answers the independent plan review of rev 0 at `96d32947e61459edc7713bac53bcb7a96f210968` (draft PR #1689; verdict REVISE): required changes R1–R9 and nits N1–N15, and applies the owner's emphases relayed for rev 1 (the question ladder, §1.7; partial exclusion as progress, §1.8). rev 1.1 answers the delta check of rev 1 at `7cf49f5a86cf96c7ce8233fa7f38aa02a3923516` (REVISE): D1 (§1.8, §§4.1–4.2, §4.4), D2 (§4.7, K-EMP), D3 (productivity test, §4.4) and nits E1 (§1.7), E2 (§4.7) and E3 (ACC-RI), and states the three conditions of the owner's decision at #914 c.7288634897 in §1.8. rev 1.2 builds on rev 1.1 at `d6fcbf84` and applies the owner's decision at #1060 c.7288953103 (option (a)): §1.8 (ii) narrowed, the owner's three-level outcome table in §1.8, the second level reported separately under headline rule 5; and nits N1 (§4.7, CK-2 candidates) and N2 (ACC-RI wording). Text outside those items is unchanged.
- **Authorization to plan.** Owner `amaybaum`, recorded at #1060 comment 7287465039 (2026-11-30T18:10:47Z), quoted:
  - "Confirmed: authorize BELL-PHYS planning under #1060, coordinated with #868 and BRIDGE-2."
  - "The investigation should seek independently physically justified principles that explain both the Tsirelson bound and the full quantum correlation set. Apply the amended §A.29 methodology, preserve the existing O-K2 dependency and keep the frozen H-Bell round untouched."
  - "Give BELL-PHYS high priority for execution once its plan passes independent review. Execution requires separate approval."
  - The same record lists the five candidate families as "candidate hypotheses, not adopted premises", the five milestones, "H-Bell's geometric reconstruction obligations stay separate", and "No claim is made that native physical Bell experiments are realized."
- **Relayed scope text not yet on a record.** The coordinating session relayed, as part of the confirmed scope: "Bell should be a central component of the conditional quantum reconstruction. Explaining why OI permits nonlocal correlations is insufficient unless we also explain why physically realizable correlations obey the specifically quantum limits." This sentence is not in c.7287465039. It is used here as orientation only, until it is recorded (OQ-1).
- **Owner emphases for rev 1, relayed by the coordinating session (2026-11-30), not yet on a record (OQ-1).** They narrow how the existing scope is stated and add no scope:
  - "BELL-PHYS should investigate three increasingly demanding questions: Why do physically realizable correlations exceed the classical Bell limit? Why do they obey the Tsirelson bound? Why do they belong to the full quantum correlation set? Answering the second question does not automatically answer the third."
  - "A physically justified principle that excludes some superquantum correlations would still constitute useful progress, even if it does not uniquely select quantum mechanics."
- **What executing it needs** (§A.45 rule 3, §A.50). Nothing in §§4–9 starts before all three hold:
  - an independent non-author acceptance of this exact committed plan;
  - a separate recorded owner execution approval naming the writer and a lane;
  - no conflicting writer on the unit's files.
- **Base.** `D` = `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Location.** `verification/programmes/oi-qm/bell/bell-phys-1060-20261130/` (PLAN.md, EVIDENCE.md, later REPORT.md), on the branch `research/bell-phys-1060-20261130` with guiding draft PR #1689 (§A.36, §A.43). This directory is outside the closed H-Bell namespace `verification/programmes/oi-qm/h-bell/`.
- **Governing rules.** AGENTS.md at `D`: §A.19, §A.22, §A.24, §A.29 (including the most-basic-rules criterion and "Introduce, then challenge"), §A.31, §A.34, §A.41, §A.42 item 8, §A.45–§A.47, §A.50, and the Code Review Rules ("Claim/evidence boundary"; "Exactness and controls"; "Bridge and no-go scope").
- **Register.** Paper-only and model-written. Mathematical (Q2), physical (Q3) and empirical support are kept apart; none is inferred from another. Representing quantum correlations is not deriving them (§A.29).

## Goal link (§A.47)

- **Item served.** #1060 (BELL-SEL, tier High): sub-question 2, "Does OI select the Tsirelson bound among no-signalling correlations?", and sub-question 3, BELL-QSET as restated at #1060 c.6891369786. Through #914 it bears on row 16 ("Composites, Bell, Tsirelson (the finite construction also realizes PR, so Tsirelson is not selected)", status O) and on matrix row O-BELL ("OP; PR also realized", prerequisite O-K2). Through BRIDGE-2 it bears on that plan's links L10 (no-signalling) and L19 (composites, Bell, Tsirelson).
- **What the work would decide.**
  - Which of the named device-independent candidate principles, each stated and motivated without the target, exclude the PR box, imply the Tsirelson bound, and coincide with or contain the quantum set, in which scenarios and in which direction.
  - For each, whether OI's native construction, or a named restricted sector of it, could supply it, and on which conditions, O-K2 among them.
  - For any principle that succeeds, whether it can be weakened, derived or eliminated.
- **The question ladder (§1.7).** Rung I: why physically realizable correlations exceed the classical Bell limit. Rung II: why they obey the Tsirelson bound. Rung III: why they belong to the full quantum correlation set. Each rung is reported separately; an answer at rung II is not an answer at rung III. A physically justified principle that excludes some superquantum correlations is progress at rung II or III even if it selects nothing (§1.8).
- **The full quantum set, two routes.** Device-independent principles are this unit's. Theory-level reconstructions, which yield the quantum set from axioms on states, transformations and composition (for example Masanes–Müller, BRIDGE-2's route R-MM), are evaluated by BRIDGE-2 (§7, "No duplication"); this unit takes BRIDGE-2's L19 result through §8 and reports both routes side by side.
- No expected outcome is named. The link is not revised once results are in.

## 1. Definitions (fixed now)

### 1.1 Scenarios

A **Bell scenario** Γ = (n; m_1, …, m_n; k_1, …, k_n) has n parties, party i with m_i settings and k_i outcomes per setting. A **behaviour** is a family p(a_1 … a_n | x_1 … x_n) of probability distributions. The scenarios named in this plan are:

| Id | Scenario | Data |
|---|---|---|
| Γ1 | (2; 2, 2; 2, 2) correlator slice | the four correlators E_xy = P(a = b ∣ x, y) − P(a ≠ b ∣ x, y), marginals unrestricted and ignored |
| Γ2 | (2; 2, 2; 2, 2) full | all joint probabilities, marginals included |
| Γ3 | bipartite, finite (m_A, m_B, k_A, k_B) | all joint probabilities |
| Γ4 | (3; 2, 2, 2; 2, 2, 2) | all joint probabilities |
| Γ∞ | every finite scenario, every n | all joint probabilities |

Γ2, Γ3 and Γ4 are the **full-probability scenarios**.

### 1.2 Correlation sets

For each Γ:

- **L_Γ (local).** Behaviours with a local hidden-variable model: the convex hull of deterministic local response tables.
- **Q_Γ (quantum, tensor).** Behaviours p = tr(ρ ⊗_i M^{(i)}_{a_i|x_i}) with finite-dimensional Hilbert spaces, a density operator ρ and local POVMs. Its closure is cl Q_Γ. Q_Γ is not closed in general (Slofstra, arXiv:1703.08618).
- **Q^c_Γ (quantum, commuting).** One Hilbert space, pairwise commuting local measurement operators. The NPA hierarchy converges to it (Navascués–Pironio–Acín 2008, NJP 10, 073013). cl Q_Γ ⊆ Q^c_Γ, and the inclusion is strict in some scenario (Ji et al., arXiv:2001.04383, "MIP*=RE", negative answer to Tsirelson's problem). "Q" in a label always names which of cl Q_Γ or Q^c_Γ is meant; where only one is proved, only that one is printed. At CK-3 the execution checks, from a published source, whether cl Q and Q^c coincide in the two-setting two-outcome scenarios Γ1, Γ2 and Γ4 (Jordan's lemma reduces each party's two dichotomic observables to qubit blocks); where they coincide, the split is reported only in Γ3 and Γ∞.
- **Q^k_Γ.** Level k of the NPA hierarchy (Navascués–Pironio–Acín 2007, PRL 98, 010401); Q^1 is the first level.
- **Q̃_Γ (almost quantum).** The set Q^{1+AB} of Navascués–Guryanova–Hoban–Acín (Nat. Commun. 6, 6288, 2015). Q ⊆ Q̃ ⊆ Q^1, and Q ⊊ Q̃ "even in the simplest nonlocality scenario" (that source, Introduction and Section 3).
- **NS_Γ (no-signalling).** Behaviours whose marginal for every subset of parties is independent of the other parties' settings.

Inclusions used as known facts (EVIDENCE §4): L ⊊ Q ⊆ Q^c ⊆ Q̃ ⊆ Q^1 ⊊ NS in Γ2. The **PR box** is P(a, b ∣ x, y) = 1/2 if a ⊕ b = xy and 0 otherwise; equivalently P(a ⊕ b = xy ∣ x, y) = 1 with uniform marginals. It lies in NS \ Q^1. The Tsirelson box, the isotropic behaviour with E_xy = (−1)^{xy}/√2, lies in Q (it is attained with qubits) and has CHSH = 2√2.

### 1.3 What "selects the Tsirelson bound" means

For a candidate principle P, let P_Γ ⊆ NS_Γ be the behaviours in Γ that satisfy P (§1.6) together with no-signalling. Three statements are tested separately, each with its own witness (§A.34):

- **T0 (PR exclusion).** The PR box is not in P_Γ2.
- **T1 (upper bound).** Every behaviour in P_Γ2 has |CHSH| ≤ 2√2, for each of the eight CHSH expressions obtained by relabelling.
- **T2 (attainment).** The Tsirelson box is in P_Γ2.

**P selects the Tsirelson bound** iff T1 and T2 both hold. T1 implies T0; T0 does not imply T1. A principle that satisfies T1 and fails T2 excludes quantum behaviours and is reported as too strong, not as selecting.

### 1.4 What "selects the quantum set" means

For each scenario Γ and each choice of Q ∈ {cl Q_Γ, Q^c_Γ}, two directions are tested separately:

- **S_Γ (soundness, Q ⊆ P_Γ).** Every quantum behaviour satisfies P.
- **X_Γ (exclusion, P_Γ ⊆ Q).** Every behaviour satisfying P with no-signalling is quantum.

- **Equality in Γ** is S_Γ and X_Γ together, each with its own witness. A display "P_Γ = Q" cites both.
- **Inclusion** is one direction only, and is printed as that inclusion, never as an equality.
- **"Selects the full quantum set"** means equality in Γ∞. Equality in a named list of scenarios is printed with the list.
- **Correlator-level equality.** Equality in Γ1 is a statement about correlators only. It is named EQ-CORR, never EQ, and is never restated for any full-probability scenario. Q̃ and Q have the same Γ1 correlators (EVIDENCE §4), so K-AQ cannot separate them there.
- None of the following is a converse (§A.34): a closure result (P_Γ is closed under wirings), a containment of Q in P_Γ, a recovery of part of the quantum boundary, or equality in a lower-dimensional slice.

### 1.5 OI sets

- **OI_resp (the finite response-construction class).** The behaviours of finite bijective realizations (S, φ, μ_H, {I_a}) of the intervention-dilation theorem (Main:492), with the settings as action labels and setting-dependent coupling across wings admitted (Main:368, :439). It is a class of constructed realizations of supplied laws, not a native experiment. Plan-time reading: it contains the PR box (EVIDENCE §2).
- **OI_screen.** The behaviours of the screened local completions of the Bell ceiling theorem (Main:372 onward). Main proves OI_screen ⊆ L in Γ2 (Main:372 and the Corollary at Main:422), conditional on posit (xiv).
- **OI_md (measurement-dependent completions).** Main:428, option (b), "recorded, not adopted": the pre-setting ensemble depends on the settings, with CHSH ≤ min{4, 2 + 4√(2 ln 2 · I_ont)}. Out of scope as a supply class: no Q4 cell is evaluated for it, and no result here concerns it.
- **OI_C.** The behaviours of a sector C of OI, specified independently of the correlations it yields (#1060, BELL-QSET as restated). No such C is specified on `main`.

### 1.6 What "satisfies P" means for protocol-level principles

IC, IC-ENT, REP-NTCC, ACC-NANLC, REP-ML and ACC-RI are stated about tasks or limits that use a behaviour as a resource. For each, the source's **resource model** R_P is recorded at CK-3: which of many copies, wirings, local pre- and post-processing, shared randomness and the classical communication of P's protocol it admits. A behaviour p **satisfies P** iff every behaviour and protocol in the closure of {p} under R_P satisfies P's stated condition. A cell that uses a closure model other than the source's records the difference as a named conjunct. For correlation-set principles (REP-LO, REP-WIR, OBS-LOC) "satisfies" is membership in the stated set.

### 1.7 The question ladder (fixed now)

The owner's three questions map onto the tests of §§1.3–1.4 as follows. Each rung has its own objective and its own label line in the report (§4.4); no rung's label is restated at another rung.

| Rung | Question | For a candidate principle P | For an OI class | Objective |
|---|---|---|---|---|
| I | Why do physically realizable correlations exceed the classical Bell limit? | **TL:** P_Γ2 contains a behaviour with CHSH > 2 (P does not forbid nonlocality; implied by T2) | the class realizes a behaviour with CHSH > 2 (Q1.2); OI_resp does (K-OIPR), OI_screen does not (Main:372), a native SM/GR graph is open (H-Bell) | CHSH |
| II | Why do they obey the Tsirelson bound? | T0 (partial), T1 and T2 in Γ2 | Q4 of a principle that gives T1 and T2 | CHSH |
| III | Why do they belong to the full quantum correlation set? | S_Γ and X_Γ in the full-probability scenarios Γ2–Γ4, and Γ∞ | Q4 of a principle that gives EQ-Γ | the full set, separate from CHSH |

**Rung II does not answer rung III.** T1 and T2 together do not imply X_Γ in any full-probability scenario: Q̃ and the macroscopic-locality set Q^1 have quantum Γ1 correlators, so CHSH ≤ 2√2 on them, and both strictly contain Q in Γ2 (EVIDENCE §4). The witness carries over to Γ3 and Γ4 by embedding the bipartite scenario (extra settings repeating an existing one, extra outcomes that never occur, and for Γ4 a third party with a fixed outcome); that the embedding preserves membership in Q, Q̃ and Q^1 is checked from the definitions at CK-3. EQ-CORR in Γ1 is a rung II result, not rung III.

### 1.8 Partial exclusion as progress (fixed now)

- A **partial exclusion** by P in Γ is a witnessed non-empty set of behaviours in NS_Γ \ Q that P excludes. The exclusion results are: at rung II, PR-EXCLUDED-ONLY and TB-TOO-STRONG (T1 implies T0); at rung III, SOUND-SURPLUS with a witnessed excluded region, EXCL-ONLY and INCOMPARABLE.
- **Owner decision** (`amaybaum`, #914 c.7288634897, 2026-11-30T18:57:55Z), quoted: "A candidate that excludes superquantum correlations by also excluding observed quantum correlations is not a successful explanation of quantum behaviour. A productive partial result must distinguish between: Preserving the relevant quantum correlations. Excluding at least some superquantum correlations. Selecting the full quantum correlation set."
- The three conditions are recorded separately for every exclusion result:
  - **C-PRES (preserves the relevant quantum correlations).** Full form: T2 at rung II, S_Γ at rung III. Observed-only form: P excludes some quantum behaviours but no observed quantum correlation, that is, TL holds and §4.7 prints NOT-REJECTED.
  - **C-EXCL (excludes at least some superquantum correlations).** A witnessed non-empty subset of NS_Γ \ Q lies outside P_Γ (T0 or a stronger exclusion at rung II; a witnessed excluded region at rung III).
  - **C-SEL (selects the full quantum correlation set).** EQ-Γ in a full-probability scenario (rung III, §1.4). It is the separate objective of rung III and is not required for an exclusion to qualify.
- An exclusion result **qualifies as progress** only if C-EXCL holds and C-PRES holds in one of these forms:
  - (i) it is sound at its rung (C-PRES full form): T2 holds at rung II, S_Γ holds at rung III;
  - (ii) it is unsound, P admits CHSH > 2 (TL holds), §4.7 prints NOT-REJECTED for it, and S_P is at least every CHSH value in the supplementary records of §4.7 (C-PRES observed-only form). Such a cell is printed with the flag "observed-only", since it excludes quantum behaviours not yet tested, and is reported on its own line under headline rule 5, after the qualifying exclusions in form (i).
- A candidate that excludes an observed quantum correlation (§4.7 REJECTED-EMPIRICAL) fails C-PRES and never qualifies, whatever it excludes.
- **Owner decision, option (a)** (`amaybaum`, #1060 c.7288953103, 2026-11-30T19:10:16Z), quoted: "Select option (a) for BELL-PHYS. Empirically compatible candidates that exclude some theoretically allowed quantum correlations must be reported separately from sound partial quantum-selection results." The owner's three levels, quoted verbatim, with the plan's conditions:

| Outcome (owner) | Scientific interpretation (owner) | Plan conditions |
|---|---|---|
| Preserves the full quantum correlation set while excluding some superquantum correlations | Sound partial explanation | level 1: C-EXCL with S_Γ holding in the same scenario (form (i) at rung III; at rung II, T2 together with S_Γ2). A rung II result with T2 but without S_Γ2, and EQ-CORR, are printed as rung II progress ("Tsirelson bound preserved" or "quantum correlators preserved"), not as level 1 |
| Preserves all relevant observed correlations but excludes some theoretically allowed quantum correlations | Empirically compatible candidate, not quantum reconstruction | level 2: C-EXCL with C-PRES observed-only form, (ii) as narrowed above |
| Selects exactly the full quantum correlation set | Complete selection at the correlation level | level 3: C-SEL, printed with its scenario list (§1.4); the owner's wording "full quantum correlation set" without a scenario list only for EQ-Γ∞ |

- The owner's text continues: "The second outcome must be reported separately and must account for experimental uncertainty using the predetermined empirical criteria. Compatibility with existing observations is not proof of physical correctness." Level 2 accounts for experimental uncertainty only through the criteria of §4.7, fixed before execution, and is never reported as a level 1 or level 3 result.
- A qualifying exclusion by an eligible principle is a positive outcome. It is reported as progress at its rung, with its C-PRES form, never as a failure to select Q.
- Every other exclusion result (an unsound EXCL-ONLY, INCOMPARABLE or TB-TOO-STRONG cell failing (ii), or PR-EXCLUDED-ONLY with T2 failing and (ii) failing) is printed as an exclusion result with its §4.7 status, not as progress. For example, a principle with P_Γ = L has X_Γ (L ⊆ Q) and fails S_Γ and TL; it is a classical principle and does not qualify.

## 2. Milestone 1: what the corpus establishes, and the missing principles

At execution, M1 re-derives EVIDENCE §§1–3 from `D` under §A.19 and answers:

- **Q1.1 (trace).** For every corpus result bearing on Bell, its location, layer (kernel, exact algebra, exhaustive finite computation, paper derivation, numerical, conjecture), hypotheses and status.
- **Q1.2 (the over-Tsirelson claim).** Where and how the corpus shows that OI realizes behaviours beyond the Tsirelson bound. Label: VERIFIED-AT-<layer> for each realization, with the class it holds in (OI_resp, OI_screen, a native SM/GR graph); PROSE-ONLY where a statement has no proof or computation behind it; NOT-LOCATED otherwise.
- **Q1.3 (missing principles).** A gap table. Each gap G-n names what a principle would have to supply, the corpus search behind the claim that it is missing (§A.19), and the candidate families that address it. A gap is recorded only after that search is written down.

Plan-time gaps (EVIDENCE §3), re-derived at execution:

- **G-NS.** Operational no-signalling for a native realization is not derived. Main:420 and :439 state it as an additional requirement; for the SM/GR graphs it is part of H-Bell.
- **G-BOUND.** No principle in the corpus excludes OI_resp's PR behaviour other than the screening hypotheses, which exclude every CHSH > 2 behaviour.
- **G-SET.** No result on `main` places any OI sector's behaviours inside Q in any scenario beyond CHSH, and none characterizes the behaviours outside Q (BELL-QSET, item 2).
- **G-COMP.** The composite and joint-test structure the cone theorems consume is not physically sourced (O-K2, P side).

## 3. Milestone 2: candidate dossiers (statements fixed now; dossiers completed at CK-3)

### 3.1 Scoring (fixed now; restated from the AOP-KIN scheme as used by AOP-INTERFACE-2 and BRIDGE-2)

Applied clause by clause; the weakest clause governs.

- **Q1 INDEPENDENT** iff all of I-1 to I-6 hold:
  - I-1: the motivation names no target as a reason: the Tsirelson bound, the quantum set or any NPA level, quantum correlations as such, or reproduction of quantum mechanics;
  - I-2: it has a located source, or is a physical property statable without the outcome;
  - I-3: it is the motivation frozen at CK-3;
  - I-4: it fixes no value or constant by reference to which value yields the Tsirelson bound or Q;
  - I-5: it does not rest on mathematical naturalness, simplicity or symmetry for their own sake;
  - I-6: its source does not state it as equivalent to the bound or set it is used to explain. A source's statement of what the principle implies (for example "up to, but not beyond, the Tsirelson bound") is a consequence claim, discarded from the motivation and tested as T1 and T2; it does not count as motivation.
- **Q2 (mathematical).** E (proof on `main` or exact algebra in the record), E-PUB (published theorem confirmed first-hand, hypotheses matched one to one), U* (candidate proof off `main`), U (none).
- **Q3 (physical):**
  - SUPPORTED: the motivation names a physical principle or mechanism, located in a source, with a consequence confirmed independently of the Tsirelson bound and Q;
  - PARTIAL: a located physical motivation, no independent consequence named;
  - ABSENT-AT-BOUND: no physical motivation located within the literature bound, or the only motivation fails I-5;
  - UNDETERMINED: the motivation's source cannot be confirmed within the bound.
- **Q4 (OI supply, from records on `main`):** NATIVE-K (kernel theorem), NATIVE-P (paper proof), NATIVE-COND{named conditions}, NOT-SUPPLIED{class}, or OPEN. A Q4 entry always names the OI class (OI_resp, OI_screen or a named OI_C), and is printed at the layer of the record it rests on. A record showing that a class realizes a behaviour P excludes makes P NOT-SUPPLIED for that class (control K-OIPR).
- **Eligible.** Q1 INDEPENDENT and Q3 at least PARTIAL, in every clause, and D-IMP silent. An ineligible candidate is still evaluated mathematically; its results are printed as "ineligible" and never enter a selecting label.

### 3.2 D-IMP-B, the import detector (fixed now)

- **Target list T.** The Tsirelson bound or the value 2√2; the quantum set Q, Q^c or any NPA level; the TLM (Tsirelson–Landau–Masanes) or Uffink inequality used as a target; "quantum correlations"; reproduction of quantum mechanics.
- **Kinematics list K.** Hilbert space; the tensor product of Hilbert spaces; operator algebras, commuting observables or projectors; POVMs, Kraus operators or instruments; density operators; the Born or trace rule; von Neumann entropy; a positive-semidefinite or maximal cone taken by definition (the #914 circularity flag of O-K2); quantum mechanics named as a theory holding locally or globally. GPT-generic notions are not on the list: convex state spaces, effects, local tomography of real state spaces, classical communication, and a mutual information defined by stated axioms.
- **When it fires.**
  - (a) A T item appears as a reason in the motivation (I-1, I-4), or a constant is tuned to a T item.
  - (b) A K item is imported into a derivation: it enters P's statement, its formalization or its motivation, a premise that bounds P_Γ in a T0, T1 or X cell, or a premise of a Q4 or M5 cell that places P in an OI class. Quantum mathematics used only to establish a benchmark does not fire: on the quantum side of a T2 or S proof it defines the quantum behaviour being tested (for example von Neumann entropy in the proof that quantum theory satisfies IC), and in a control it fixes a known answer (K-TSI, K-TLM, K-AQ).
  - (c) Process: the candidate's dossier was committed after any commit that evaluates it against T0–T2, S or X.
- **Effect.** A flagged candidate is classified IQ. Its results are printed "modulo imported quantum structure" and never enter a selecting label.
- **Planted controls (must fire).** P-TUNE: "correlations obey the Uffink inequality because it reproduces the quantum CHSH maximum" fires (a). P-LQM: "local quantum mechanics holds on each wing" (the premise of Barnum et al., PRL 104, 140401, 2010) fires (b). P-LATE: a test dossier with a timestamp after its own M3 commit fires (c).
- **Clean controls (must stay silent).** No-signalling; local orthogonality as stated by Fritz et al. (Nat. Commun. 4, 2263, 2013); the quantum-side proof of K-TSI (it uses quantum structure only to define the Tsirelson box).
- If any planted or clean control fails, every verdict is VOID.

### 3.3 The candidates

Statements are fixed now. Formalizations and resource models (§1.6) are fixed at CK-3 from the cited source, before any milestone 3 or 4 evaluation. A candidate is added after this plan only under §A.29's introduce-then-challenge rule, with its full dossier committed before its first evaluation, and it is never added because it reproduces the Tsirelson bound.

| Id | Family | Statement (source) | Motivation to be scored | Q4 at plan time (class named) | Literature status relative to Q and Q̃ (EVIDENCE §4) |
|---|---|---|---|---|---|
| IC | information causality | Alice holds N independent uniform bits and sends m classical bits; Bob, using any shared resource, outputs a guess β of the bit a_K for his chosen K; then Σ_K I(a_K : β ∣ K) ≤ m (Pawłowski et al., Nature 461, 1101, 2009) | "information that Bob can gain … is bounded by the information volume of the communication"; reduces to no-signalling for m = 0 (source abstract) | NOT-SUPPLIED{OI_resp} by K-OIPR; OPEN{OI_C} | IC with NS gives CHSH ≤ 2√2 for every NS box in Γ2 (main text, by depolarization); gives Uffink's inequality on correlators (Supplementary Information); recovers part of the quantum boundary (Allcock et al., PRA 80, 040103, 2009). Whether Q̃ satisfies IC is open, with numerical evidence that it does (Navascués et al. 2015, section "Evidence that Q̃ satisfies Information Causality"). In Γ1, ML and Q̃ appear to constrain more strictly than IC (same source) |
| IC-ENT | information causality, sufficient route | a mutual information on the theory's systems obeying consistency, data processing and a chain rule (Pawłowski et al., properties (1)–(3)) | that information is an accountable quantity under local processing | NOT-SUPPLIED{OI_resp} by K-OIPR (it implies IC); OPEN{OI_C}: whether accessible records carry such a quantity across the hidden resource | sufficient for IC (same source); the quantum proof uses it; not established for Q̃ (Navascués et al. 2015) |
| COMP-LT | composition | a composite's state is fixed by local measurements on its parts and their correlations (local tomography, GPT form) | reused by reference from the PK-LOC dossier as scored in COMPLEX-PHYS's accepted result (Q3 PARTIAL); not re-scored here | OPEN{OI_resp}; OPEN{OI_C}, relative to (viii) as in COMPLEX-PHYS's CX-COMP; carries H-K2 | boxworld is locally tomographic and contains the PR box (Barrett, PRA 75, 032304, 2007; first-hand check at CK-3), so COMP-LT with NS does not give T0 |
| COMP-DYN | composition | two systems admit a reversible joint transformation that takes some product state to a correlated state | physical systems interact reversibly; OI's update is a bijection whose coupling graph joins sites (posit (viii) and the one-step dependency graph of Main §3.3) | NATIVE-COND{OI_C; (viii), a cross-site dependence of the update, and a map from the substratum's reversible update to the theory's transformations, which is open} | in boxworld every reversible transformation is local operations and permutations of systems (Gross–Müller–Colbeck–Dahlsten, PRL 104, 080402, 2010); a relation to T1, S or X is not located |
| REP-WIR | repeated and combined experiments | the set of realizable behaviours is closed under wirings, classical pre- and post-processing and many copies (Allcock et al., PRA 80, 062107, 2009) | consistent physical theories compose experiments | OPEN{OI_resp}; OPEN{OI_C} | L, Q, Q̃ and NS are closed; selects nothing alone; amplifies other principles (nonlocality distillation) |
| REP-ML | repeated and combined experiments | macroscopic locality: coarse-grained intensities of many independent copies admit a local model (Navascués–Wunderlich, Proc. R. Soc. A 466, 881, 2010) | macroscopic physics is classical | NOT-SUPPLIED{OI_resp} by K-OIPR (PR ∉ Q^1); OPEN{OI_C}; candidate hook: OI's visible-sector records are classical configurations | ML behaviours are exactly Q^1 (source, Appendix A); Q̃ ⊆ Q^1, so ML ⊋ Q in Γ2; ML correlators in Γ1 are quantum (Navascués et al. 2015, citing that source), hence CHSH ≤ 2√2 |
| REP-LO | repeated and combined experiments | local orthogonality: events with different outcomes of one local measurement are exclusive (Fritz et al., Nat. Commun. 4, 2263, 2013) | exclusivity of a measurement's outcomes | for two parties LO = NS, so the PR box satisfies LO in Γ2 and OI_resp is not excluded there; OPEN{OI_resp, Γ4}; OPEN{OI_C} | equivalent to NS for two parties; stricter for more (some bipartite supra-quantum boxes violate LO when distributed among several parties, source abstract); Q̃ satisfies LO (Navascués et al. 2015) |
| REP-NTCC | repeated and combined experiments | communication complexity is not trivial (van Dam, arXiv:quant-ph/0501159; Brassard et al., PRL 96, 250401, 2006) | distributed computation has no "free lunch" (van Dam) | NOT-SUPPLIED{OI_resp} by K-OIPR; OPEN{OI_C} | the PR box makes it trivial; Brassard et al. exclude boxes beyond a threshold above Tsirelson; Q̃ satisfies NTCC (Navascués et al. 2015) |
| OBS-LOC | observer–system interaction | each wing's setting and readout are physical interactions that read and write only that wing's region, on a setting-independent pre-setting ensemble (Main:372, (ii)–(iv)) | the exact causal cone of the dynamics (Main §3.3) | NATIVE-P{OI_screen; (xiv)} | gives L (Main:372, :422); used as control K-OBS, not as a selecting candidate |
| OBS-BHK | observer–system interaction | causal locality of indivisible stochastic processes (Barandes–Hasan–Kagan, arXiv:2512.18105; PRA 114, 022208, 2026) | causal locality: a local operation on one subsystem does not change the marginal dynamics of a causally separated subsystem (the source's causal-independence condition, read at CK-3). The source's statement that its postulates allow violations "up to, but not beyond, the Tsirelson bound" is a consequence claim under I-6, tested as T1 and T2 | OPEN{OI_resp}; OPEN{OI_C}; Main:402–407 relates it to OI's deterministic completion | the source claims T1 and T2 in Γ2; D-IMP risk (b): an on-`main` author assessment reads its proof as using a common prepared vector and a tensor-factorized setting operation (EVIDENCE §4); decided at CK-3 from the source |
| ACC-UNC | information transfer and accessibility | the strength of nonlocality is fixed by the fine-grained uncertainty relations of the local systems and by steering (Oppenheim–Wehner, Science 330, 1072, 2010) | joint inaccessibility of complementary records | OPEN{OI_resp}; OPEN{OI_C} | the source links the quantum bound to the quantum uncertainty relations; D-IMP risk (b) if the relation is the quantum one; whether a non-quantum statement gives T1 is read at CK-3 |
| ACC-RI | information transfer and accessibility | relativistic independence: the generalized uncertainty relations of one party cannot be influenced by another party's choice of measuring instrument (Carmi–Cohen, Sci. Adv. 5, eaav8370, 2019) | locality of uncertainty relations | OPEN{OI_resp}; OPEN{OI_C} | the source states that theories with correlations stronger than quantum ones fail it; its relation to Q̃ and the scenarios it covers are read at CK-3; D-IMP risk (b) through the form of its uncertainty relations, checked at CK-3 against the K entry "a positive-semidefinite or maximal cone taken by definition", on the reading that the source's characterization uses moment-matrix positivity, a reading of the source to be confirmed in its text at CK-3 |
| ACC-NANLC | information transfer and accessibility | no advantage for nonlocal computation (Linden–Popescu–Short–Winter, PRL 99, 180502, 2007) | separated parties learning nothing individually cannot compute a function better than classically | NOT-SUPPLIED{OI_resp} by K-OIPR; OPEN{OI_C} | quantum gives no advantage, the PR box gives a perfect one; Q̃ satisfies NANLC (Navascués et al. 2015) |
| ACC-CAP | information transfer and accessibility | a system with N perfectly distinguishable states yields at most log N bits of accessible information, under any shared resource | finite capacity of an embedded observer (posit (xv)) | OPEN{OI_resp}; NATIVE-COND{OI_C; (xv), a map from records to systems}; never via E3 | source to be located at CK-3 within the bound; otherwise Q3 UNDETERMINED or ABSENT-AT-BOUND |

**Considered and excluded.** No-hypersignaling (Dall'Arno et al., PRL 119, 020401, 2017) constrains time-like correlations in a communication game, and its source states that it is not found "in space-like correlations alone". It is not a principle on Bell correlation sets, so it is outside this unit; it is recorded for BRIDGE-2.

Each dossier at CK-3 gives, in order: the physical property; its formalization, resource model (§1.6) and the level it is stated at (correlation set, or theory with an explicit map to correlation sets); conjuncts; Q1 to Q4; the results it preserves; one independent prediction or postdiction, or "none located"; rejection criteria; D-IMP outcome; E3 contact. A principle stated at the theory level (COMP-DYN, IC-ENT, ACC-UNC, ACC-RI, ACC-CAP) reaches a correlation-set label only through a stated map; without one its correlation-set cells are U (Code Review Rules, "Bridge and no-go scope").

## 4. Milestones 3 to 5: questions and decision rules (fixed now)

Labels are generated from the committed findings tables by first match. No expected outcome is stated. A negative is stated for the candidate as formalized, the scenario and the OI class tested, never as a general impossibility.

### 4.1 Milestone 3: the Tsirelson bound with no-signalling

For each candidate P, answer T0, T1 and T2 (§1.3) in Γ2, each with its layer (Q2) and its witness. Then the label, first match:

1. **FLAGGED-IMPORT.** D-IMP fires. The T-cells are still printed, "modulo imported quantum structure".
2. **TB-SELECTS.** T1 and T2 both hold at E or E-PUB.
3. **TB-TOO-STRONG.** T1 holds and T2 fails by a witness. The empirical rule of §4.7 then applies and prints REJECTED-EMPIRICAL, NOT-REJECTED or EMPIRICAL-UNDECIDED beside the label.
4. **PR-EXCLUDED-ONLY.** T0 holds, and a behaviour in P_Γ2 with CHSH > 2√2 is exhibited. This is a partial exclusion at rung II; it qualifies as progress only under §1.8.
5. **NO-BOUND.** The PR box satisfies P.
6. **OPEN.** Otherwise, with the missing step named.

Each label prints Q1, Q3, Q4, eligibility and the rung I cell TL beside it.

### 4.2 Milestone 4: the full quantum correlation set

For each candidate with label 2, 3 or 4 at M3, and for COMP-DYN, ACC-RI and ACC-CAP whatever their M3 label, answer S_Γ and X_Γ (§1.4) in Γ1, Γ2, Γ3 and Γ4, and in Γ∞ where a general argument exists, separately for cl Q and Q^c where §1.2 requires the split. Label per candidate and scenario, first match:

1. **FLAGGED-IMPORT.** As in §4.1.
2. **EQ-Γ** (Γ a full-probability scenario or Γ∞). S_Γ and X_Γ both hold at E or E-PUB, each with its own witness, and K-AQ is passed in Γ.
3. **EQ-CORR** (Γ1 only). S_Γ1 and X_Γ1 both hold at E or E-PUB, each with its own witness.
4. **SOUND-SURPLUS.** S_Γ holds, and a behaviour in P_Γ outside Q is exhibited. The surplus P_Γ \ Q is characterized as far as the bound allows, and recorded as a candidate prediction of P for experiments not yet performed (BELL-QSET as restated, item 2), not as a defect. It is an OI prediction only where Q4 places P in a named OI_C. The witnessed region P excludes, if any, is a sound partial exclusion at rung III, which qualifies under §1.8 (i).
5. **EXCL-ONLY.** X_Γ holds and S_Γ fails by a witness. Every superquantum behaviour in Γ is excluded, together with some quantum ones. The quantum behaviours it excludes are listed, and the empirical rule of §4.7 applies; the cell qualifies as progress only under §1.8 (ii).
6. **INCOMPARABLE.** S_Γ fails by a witness and P_Γ ⊄ Q by a witness. The empirical rule of §4.7 applies to the quantum behaviours P excludes; the cell qualifies as progress only under §1.8 (ii).
7. **SOUND-ONLY.** S_Γ holds and X_Γ is open.
8. **OPEN.** Otherwise, with the missing step named.

By K-MULTI, a candidate stated only for two parties cannot take EQ-Γ∞; every other label stays available to it in Γ∞.

### 4.3 Milestone 5: weakening or elimination

Applied to every candidate with TB-SELECTS, EQ-Γ, EQ-CORR, SOUND-SURPLUS or PR-EXCLUDED-ONLY, conjunct by conjunct, first match (rules restated from BRIDGE-2 §6):

1. **DERIVABLE.** A proof (E, E-PUB, or U* with its layer) of the conjunct from OI's posits for a named class, with every condition named. Only U* gives DERIVABLE-CANDIDATE, counted as OPEN.
2. **ELIMINABLE.** The same M3 or M4 label holds without the conjunct, by a proof that does not use it.
3. **WEAKENABLE.** A named weaker conjunct, strictly weaker by a proved implication and a separating witness, gives the same label. The weaker conjunct receives its own dossier and D-IMP check.
4. **NECESSARY-RELATIVE.** A countermodel from published sources, exact algebra or a kernel theorem satisfies the other conjuncts and fails the label. This is relative to the stated class and is not impossibility.
5. **OPEN.** Otherwise.

"The framework needs this" is never a reason for any label (§A.29). No reduction re-scores physical support.

### 4.4 Unit headline

The report prints one line per rung of §1.7, each with its own label, and then the overall line below. Rung lines:
- **Rung I.** For each OI class, whether it realizes CHSH > 2 and at which layer (Q1.2), and for each candidate the TL cell.
- **Rung II.** Each candidate's M3 label.
- **Rung III.** Each candidate's M4 labels in Γ2–Γ4 and Γ∞; EQ-CORR is printed under rung II, not here.

Overall line, first match:

1. **VOID.** A control of §5 failed, or CK-2 was not committed before CK-3.
2. **IMPORT-ONLY.** At least one candidate's cells meet the conditions of M3 rule 2 or of M4 rule 2 or 3, and every such candidate is FLAGGED-IMPORT.
3. **Q-SELECTED-CONDITIONAL{P; Γ list; Q choice; conditions}.** Some eligible P has EQ-Γ in at least one full-probability scenario (Γ2, Γ3 or Γ4). Printed with Q4 and every named condition, H-K2 included where Q4 is not NATIVE-K or NATIVE-P.
4. **TB-SELECTED-CONDITIONAL{P; conditions}.** Some eligible P has TB-SELECTS.
5. **EXCLUSION-PROGRESS{P; rung; excluded set; C-PRES form; conditions; literature-known flag}.** Some eligible P has EQ-CORR or an exclusion result that qualifies under §1.8 (C-EXCL with C-PRES in form (i) or (ii)); C-SEL is reported separately on the rung III line. The line prints the level 1 results (form (i), "sound partial explanation") first. Level 2 results (form (ii)) follow on their own line, worded "empirically compatible candidate, not quantum reconstruction", with their §4.7 data and the sentence "Compatibility with existing observations is not proof of physical correctness." If only level 2 results exist, the overall line reads EXCLUSION-PROGRESS (level 2 only) with that wording. A positive outcome, printed with the rung it advances and with the flag "literature-known" where the exclusion is already in EVIDENCE §4 and the unit adds no Q4 or M5 fact and no new scenario for it; it is not reported as a failure to select Q.
6. **NO-SELECTION-IN-BOUND.** Every eligible candidate is NO-BOUND or has only exclusion results that do not qualify under §1.8, as formalized and within the literature bound. Its non-qualifying exclusion results are printed with their §4.7 status.
7. **OPEN-STEP.** Otherwise, each open step named.

A selecting headline about OI requires Q4 NATIVE-K, NATIVE-P or NATIVE-COND for the same class; otherwise it is printed as a result about the principle, with "OI supply: <Q4>" beside it. Beside every headline the report prints BRIDGE-2's L19 standing as received through §8. No headline is adopted; any selecting headline goes to the owner under §A.50 item 6.

**Productivity test (§A.31, fixed now).** The unit is a gem iff it yields a fact strictly stronger than a restatement of the cited literature and either constrains OI (a Q4 or M5 cell other than OPEN, with its proof) or exposes a hidden assumption. A qualifying exclusion (§1.8) by an eligible principle is never scored as a failure to select Q. It is CONFIRMING when the exclusion is already in EVIDENCE §4, unless the unit adds a Q4 or M5 fact or a new scenario for it; with such an addition it is at least POSITIVE, and NEW when it goes beyond EVIDENCE §4 (for example when Q4 places the principle in a named OI class). A non-qualifying exclusion is recorded at its own class and not as progress. A unit whose findings only restate EVIDENCE §4 is CONFIRMING.

### 4.5 Pressure tests (§A.31)

Every favourable cell (any T1, T2, S or X that holds; any Q4 other than OPEN or NOT-SUPPLIED; any M5 label 1–3) is re-read before it enters a label:

- **PT-1.** D-IMP is rerun on the exact chain the cell uses, including the hypotheses of every E-PUB theorem, under the scope of §3.2(b): K items count where they bound P_Γ or enter an OI derivation, not where they establish a quantum benchmark.
- **PT-2.** Each direction is checked against its own witness (§A.34); a closure, extension or slice result is not accepted as the converse.
- **PT-3.** The cell is checked beyond CHSH: a T1 cell is not reported as S or X, and a Γ1 cell is not reported for a full-probability scenario.
- **PT-4.** K-AQ is applied to every X cell in a full-probability scenario.
- **PT-5.** A native-supply cell is checked against K-OIPR: if the class realizes the PR box, a principle excluding it is not supplied by that class. A representation of the behaviour is not a supply (REPRESENTED-ONLY).
- **PT-6.** A cell resting on an off-`main` record, or on a favourable reading, is re-read at its source's stated standing; a candidate proof off `main` is U*.
- **PT-7.** For a protocol-level principle, the cell is checked against the resource model recorded at CK-3 (§1.6).

Assumption-watch markers found are recorded for cross-propagation to BRIDGE-2, #868 and AOP-INTERFACE-2, not fixed locally.

### 4.6 Known results that bound what M3 and M4 can reach (not outcome predictions)

From EVIDENCE §4, confirmed first-hand at plan time from the sources' abstracts or text:

- Among the device-independent principles of §3.3, none is known to give equality with Q in Γ2, Γ3, Γ4 or Γ∞. Theory-level reconstructions do yield the quantum set under their axioms (for example Masanes–Müller, BRIDGE-2's R-MM); they are BRIDGE-2's to evaluate (§7), and this unit takes BRIDGE-2's L19 result through §8.
- NTCC, NANLC, ML and LO are each satisfied by Q̃, and Q ⊊ Q̃ already in Γ2; so none of them gives EQ-Γ2.
- Whether IC excludes Q̃ \ Q is open, with published numerical evidence that Q̃ satisfies IC.
- No principle defined for two parties can single out Q for every number of parties (Gallego–Würflinger–Acín–Navascués, PRL 107, 210403, 2011).
- Local quantum mechanics with no-signalling gives Q (Barnum et al. 2010); that route imports K by construction.

The open question that is new to this unit is therefore mainly at Q4 and M5: whether OI, or a sector of it specified independently, supplies any of these principles, and on which conditions.

### 4.7 Empirical rejection rule (fixed now; §A.24)

- **Data (selection rule fixed now).** The decisive tests are the loophole-free CHSH tests that report a CHSH value S_obs with a standard error σ, within the literature bound, taken in order of smallest σ, up to three. At plan time the smallest confirmed first-hand is Rosenfeld et al., PRL 119, 010402 (2017), S_obs = 2.221 ± 0.033 (abstract); Hensen et al., Nature 526, 682 (2015), S_obs = 2.42 ± 0.20 (abstract), is also loophole-free; alone it would not discriminate (its 5σ cut is 1.42). At CK-2, before any S_P is computed, the execution re-reads these in the text, applies the rule to the bound, and commits the resulting table. A test that reports no CHSH value with a standard error is not a decisive test. Further loophole-free candidates to be checked at CK-2, with no value asserted here: Storz et al., Nature (2023), superconducting circuits (citation and σ to be checked at CK-2); Giustina et al., PRL 115, 250401 (2015) (abstract read: it reports a probability under local realism, not a CHSH value with σ; decisive only if the text gives S ± σ); Shalm et al., PRL 115, 250402 (2015) (to be checked at CK-2).
- **Why loophole-free.** A raw-direct miss (§A.24) must be a miss of what the principle constrains. With the detection or locality loophole open, the reported statistics can be produced by behaviours outside the Bell scenario the principle is stated for (post-selected or signalling-permitting), so a value above S_P does not show that P's scenario was violated. A higher-precision test that is not loophole-free is recorded as supplementary, with its loophole status, and printed beside the label; it never decides a label. At plan time: Poh et al., PRL 115, 180408 (2015), S = 2.82759 ± 0.00051 on photon pairs (abstract; its loophole status is read in the text at CK-2).
- **Statistic.** S_P = the maximum CHSH value of P_Γ2, or, for an EXCL-ONLY or INCOMPARABLE cell, the maximum CHSH value of the behaviours P admits in the setting configuration the test reports.
- **Criterion.** REJECTED-EMPIRICAL iff, for some recorded test, S_P < S_obs − 5σ (k = 5). NOT-REJECTED iff S_P ≥ S_obs for every recorded test. EMPIRICAL-UNDECIDED otherwise, including every case where a test reports only a p-value against a bound other than S_P, or where the excluded quantum behaviours are not visible in the reported statistic.
- **Effect.** EMPIRICAL-UNDECIDED never rejects a candidate; it is printed beside the label with the deciding test named. A miss under the criterion is a miss (§A.24) and is not narrowed by re-reading the data.
- **Discrimination control.** K-EMP (§5) must pass on the CK-2 table. If it fails, the rule is non-discriminating on the recorded data: every TB-TOO-STRONG, EXCL-ONLY and INCOMPARABLE cell prints EMPIRICAL-UNDECIDED, and none qualifies as progress under §1.8 (ii).

## 5. Controls with known answers (run first, at CK-2)

Known answers come from published sources confirmed first-hand, exact algebra in the record, or records on `main`.

| Id | Control | Known answer | Source | A failure |
|---|---|---|---|---|
| K-L | Classical local behaviours satisfy every candidate as formalized | every candidate holds on L in Γ2; max CHSH on L is 2 (16 tables, exact) | exact enumeration; Main check 11(a) | the candidate's formalization is defective; it is repaired before CK-3 or dropped, the failure kept |
| K-PR | IC excludes the PR box | with one PR box and one bit of communication Bob reads either of Alice's two bits; the IC sum is 2 > m = 1 | Pawłowski et al., van Dam protocol; exact computation | voids every IC cell |
| K-PR-NTCC | NTCC excludes the PR box | with PR boxes every distributed Boolean function is computed with one bit of communication | van Dam; exact computation of the inner-product instance | voids every NTCC cell |
| K-PR-NANLC | NANLC excludes the PR box | the PR box allows perfect nonlocal computation, while classical and quantum resources do no better than the trivial linear approximation (source abstract; the function used is read in the text at CK-2) | Linden et al. 2007; exact computation | voids every NANLC cell |
| K-PR-ML | ML excludes the PR box | PR ∉ Q^1: ML correlators in Γ1 are quantum, and the PR correlators give CHSH = 4 > 2√2, violating Masanes's inequality | Navascués–Wunderlich (ML = Q^1); Navascués et al. 2015; K-TLM; exact | voids every ML cell |
| K-TSI | The Tsirelson box is quantum and satisfies IC | CHSH = 2√2 with qubits; quantum theory satisfies IC | Pawłowski et al.; exact algebra | voids every IC cell |
| K-ISO | IC on the isotropic family P(a ⊕ b = xy) = (1 + E)/2 | IC is violated iff E > 1/√2. Direction "E > 1/√2 ⇒ violated": Pawłowski et al.'s nested protocol, eqs. (7)–(8), violation for n large. Direction "E ≤ 1/√2 ⇒ satisfied": the behaviour is the Tsirelson box mixed with white noise, hence quantum, and quantum theory satisfies IC (same source) | Pawłowski et al. | voids every IC cell |
| K-TLM | Exact quantum correlators in Γ1 | Masanes's nonlinear inequality is necessary and sufficient for a correlator quadruple to be quantum (arXiv:quant-ph/0309137); its arcsine form is confirmed in the text at CK-2 | E-PUB; exact | voids every Γ1 cell |
| K-AQ | Almost-quantum countercontrol | Q̃ satisfies NTCC, NANLC, ML and LO; Q ⊊ Q̃ in Γ2; Q̃ and Q have the same Γ1 correlators | Navascués et al. 2015 | any X_Γ cell in a full-probability scenario for NTCC, NANLC, ML or LO that holds is a failed control and voids the outcome; any other X_Γ cell there must exclude a separating point located in the source, or it does not hold |
| K-MULTI | Bipartite principles and many parties | no bipartite principle singles out Q for every number of parties | Gallego et al. 2011 | voids any EQ-Γ∞ label for a bipartite candidate |
| K-OBS | Screened local completions | OI_screen behaviours have CHSH ≤ 2 under (ii)–(iv); the bound is attained | Main:372, :422; check 11(a); SC-39 K2 | voids every OI cell |
| K-OIPR | OI_resp contains the PR box (rung I for OI_resp) | an exact finite bijective instance (EVIDENCE §2): S = {c1} × {B's card} × {A's register} × {B's register}, each a bit; prior c1 uniform, B's card = c1, registers 0; setting interventions XOR-write x and y into the registers; φ flips B's card iff both registers are 1; outcomes q = c1, r = B's card. Checked exhaustively at CK-2: φ and every intervention are bijections of the 16 states; P(q, r ∣ x, y) is the PR box with uniform marginals for every (x, y). If any check fails, the realization gap is kept explicitly: OI_resp membership rests on Main:492 by instantiation at the paper layer, and every NOT-SUPPLIED{OI_resp} cell and the rung I line for OI_resp are printed at that layer | exact computation in the record; Main:492 | voids every Q4 cell |
| K-IMP | D-IMP-B planted and clean controls | §3.2 | this plan | voids the outcome |
| K-EMP | The empirical rule discriminates | on the CK-2 table, S_P = 2 (a local bound) is REJECTED-EMPIRICAL; at plan time Rosenfeld et al. gives 2.221 − 5 × 0.033 = 2.056 > 2 | §4.7; Rosenfeld et al. 2017 | §4.7 "Discrimination control": every empirical cell prints EMPIRICAL-UNDECIDED and none qualifies under §1.8 (ii) |

K-OIPR concerns the finite response-construction class OI_resp. It is not a native experiment, and it says nothing about the SM/GR graphs (H-Bell).

**Failure handling.** A failed known answer is first checked against its source. If the plan's expected value is wrong, the failure is a plan defect: it is disclosed and still has the effect stated. No expected value is amended after CK-2.

**Computation scope.** Only small exact computations of known-answer controls (exact rationals or exact algebra), with their command and expected output stated in the record (§A.42 item 1). No semidefinite-programming numerics are used; numerical evidence never certifies an exact equality or exclusion (Code Review Rules, "Exactness and controls"). K-PR-ML uses the exact argument stated in its row, not a numerical solve.

## 6. O-K2 and named hypotheses

**The dependency, preserved.** #1060's planning block lists O-K2 as its prerequisite ("Readiness: blocked: O-K2"). #914's obligation matrix (c.6563412926) has row O-BELL ("Composites; no-signalling with Tsirelson (row 16)", "OP; PR also realized"), with prerequisite O-K2 and circularity flag "must not assume": "K2 as H-Bell". Row O-K2 ★(P), "Joint-test validity and composition", reads "M: C-6 (KC, conditional); P: OP", home #868, with circularity flag "PSD/max cone by definition" (carried into D-IMP's K list). The #914 planning entry of 2026-11-09 (c.6742050590) records a mathematically sufficient route to native product-test validity, "not a physically realized OI mechanism", and that neither validity nor closure "establishes quantum compatibility". This unit leaves all of that unchanged, and treats neither K2 nor H-K2 as H-Bell.

**What conditional results may claim.**
- Results about candidate principles and correlation sets (T0–T2, S_Γ, X_Γ for P_Γ) do not use O-K2. They are statements about principles, not about OI, and are printed without OI conditions.
- Every Q4 or M5 cell that places a principle in OI, or in a sector OI_C, uses a composite, joint preparations and joint tests. It carries **H-K2** (joint-test validity and composition, the P side of O-K2; status open) as a named condition, unless the cell's proof uses no joint test, which the cell then shows.
- No result of this unit discharges O-K2, H-Bell or BELL-QSET, or moves #914 row 16 or O-BELL.

**Named hypotheses and their status.**

| Name | Content | Status | Role here |
|---|---|---|---|
| H-K2 | joint-test validity and composition for native OI composites | open (O-K2, P side) | condition on every OI-placing cell |
| (xiv) | measurement independence, p(Ω ∣ a, b) = p(Ω) | posited (Main ledger) | condition on every OI_screen cell and on every OI cell that uses a setting-independent source |
| H-NS-OP | operational no-signalling of a native realization | open (Main:420, :439; part of H-Bell for SM/GR graphs) | condition wherever an OI cell assumes no-signalling |
| (xv), (viii) | finite capacity; site factorization | posited (Main ledger) | conditions of ACC-CAP and COMP-DYN supply cells |
| CH-* | the candidates of §3.3 | introduced, under test, not adopted | §§4–5 |
| H-Bell | preparation-indexed graphs: no-signalling and the curvature condition | open; excluded from this unit | never used |
| E3 | the configuration-count bound | a named, unjustified posit (#1245 decision N) | never used |

## 7. Exclusions

- **H-Bell.** The frozen legacy round `verification/programmes/oi-qm/h-bell/round-hb-1-obligation-shape/` (blob `b27851ea6880921c70325546e45bd9773c88a024` at `D`, a closed namespace under `legacy-records`) is read only and never written or reinterpreted (§A.37, §A.39). H-Bell's geometric obligations (preparation-indexed adjacency, no-signalling of the SM/GR graphs, the curvature and metric condition) are out of scope.
- **E3.** No step uses E3, or any count, entropy or admissibility reading of it, as a premise. ACC-CAP is formalized from (xv) and its own source, never from an area or entropy bound. A step that would need E3 is recorded as E3-BLOCKED and stops there.
- **#1169's restricted scope.** #1169 c.7044998279 records "No new gravitational-mechanism unit is authorized." It does not bear on this unit, which is not a gravitational-mechanism unit and touches no gravitational mechanism.
- **OI_md.** The measurement-dependent completions (Main:428, option (b)) are out of scope (§1.5).
- **No premise adoption.** No candidate, posit, mechanism or selection principle is adopted, withdrawn, weakened or strengthened (§A.50 item 6). A selecting headline goes to the owner.
- **No native experiment.** Nothing here claims that a native physical Bell experiment has been realized in OI, or that any SM/GR graph violates a Bell inequality.
- **No duplication.** PK-LOC and FP-3 dossiers are reused by reference (AOP-KIN, BRIDGE-2, COMPLEX-PHYS). Measurement availability and FP-4 belong to AOP-INTERFACE-2; complex structure to COMPLEX-PHYS; theory-level reconstruction and assembly to BRIDGE-2; the physical pair source to #868.
- **No writes beyond the unit.** No change to `papers/`, `book/`, Lean, the census registry, tools, workflows, `verification/ROADMAP.md`, Issues or planning blocks.

## 8. Interfaces

| Unit | Standing (EVIDENCE §5) | What BELL-PHYS takes | What BELL-PHYS gives | Rule |
|---|---|---|---|---|
| #868 (composition; O-K2) | open | the open status of H-K2; the two-use prepared-pair interface obligation as the next physical source | which joint-test properties each candidate needs (a list per Q4 cell) | no physical pair is constructed here |
| BRIDGE-2 (#1211, PR #1681) | executing: plan rev 2.2 at `84b763b9`; CK-2b(ii) at `d46c3bf0`, with L10 at U, L19 at U and IQ members in its routes; waiting for APPROX-2's acceptance before CK-2c | the categories E, E-PUB, H, IQ, U, U*, REPRESENTED-ONLY and the import test's vocabulary, as coordination; its L19 result, printed beside the headline (§4.4) at the standing it has when CK-7 is written | M3/M4 labels as a candidate input for its L10 and L19; any principle with TB-SELECTS or EQ-Γ as a candidate H member with its dossier; no-hypersignaling as a recorded time-like constraint (§3.3) | BRIDGE-2 is not re-scored or amended; its L19 changes only by its own stages |
| AOP-INTERFACE-2 (#914, PR #1682) | accepted at `2b19aad1` (#914 c.7287619844); unit label INCONCLUSIVE; not merged | marker AW-AIF2-1: a claim that needs measurement mixing names it as a premise | where a candidate's formalization or resource model (REP-WIR, REP-ML, §1.6) uses mixing of measurements, it is a named conjunct | its result is used at its accepted standing, off `main` |
| COMPLEX-PHYS (#1217, PR #1683) | accepted at `b5cd7e72` (#914 c.7287788745), verdict SELECTED-MODULO; PK-LOC scored PARTIAL; CX-COMP Q4 OPEN relative to (viii) | PK-LOC / CX-COMP as COMP-LT's reused dossier, at that accepted standing | the fact that Bell behaviours in single-source scenarios do not separate real from complex quantum theory (McKague–Mosca–Gisin, PRL 102, 020505, 2009), so no candidate here is read as selecting the field; network scenarios (Renou et al., Nature 600, 625, 2021) are out of scope | no field claim |
| #1291 (QSET-EXCL, closed as duplicate) | history | history only | nothing | BELL-QSET as restated on #1060 governs |

Any label resting on a sibling result that is not on `main` is printed PROVISIONAL-ON-INPUTS until that result lands.

## 9. Checkpoints, stop rule and roles

**Invariant → checkpoint (§A.41).**

| Invariant | Checkpoint that measures it |
|---|---|
| Definitions, scoring, D-IMP, labels, empirical rule and control expectations fixed before any evaluation | CK-1: the accepted plan's commit and SHA-256 recorded; execution starts from it |
| Controls green, and empirical data recorded, before any candidate cell | CK-2: control table (K-EMP included) and the §4.7 data table committed, each control with its exact computation or quoted source, before CK-3 |
| Dossiers, formalizations and resource models fixed before evaluation | CK-3: M1 trace and gap table, the cl Q / Q^c check of §1.2, and every dossier, committed before CK-4; D-IMP process clause (c) checked by commit order |
| T-cells from the frozen dossiers | CK-4: M3 table; a diff touching no CK-3 entry |
| S/X cells from the frozen dossiers | CK-5: M4 table; a diff touching no CK-3 entry |
| Reduction by §4.3 only | CK-6: M5 table, committed after CK-5 |
| Headline generated from the tables | CK-7: REPORT.md with the rule that fired and the cells it used; §A.42 item 8 trace rerun |

Each checkpoint is a separate commit, pushed before the next stage. A missing checkpoint is disclosed; a missing CK-1 or CK-2 gives VOID.

**Stop rule.** The unit stops, preserves its state and tells the owner on:
- a provenance anomaly (§A.26);
- a failed control (VOID), after disclosure;
- a step that needs E3, H-Bell, a premise adoption, or a write that §7 excludes;
- a step outside the paper-only scope of §5;
- a sibling result review that reverses an input a deciding cell uses;
- exhaustion of the budget: one execution pass and one revision, after which the unit stops at the furthest checkpoint and reports.

**Roles.**
- Plan writer: the Claude session designated in c.7287465039 ("A Claude session writes the plan"). It writes PLAN.md and EVIDENCE.md only.
- Plan reviewer: one independent non-author review of this exact committed plan, with a delta check if needed.
- Owner: separate execution approval naming the execution writer and a lane (§A.45 rule 3); acceptance of the result.
- Execution writer: designated by the owner at execution approval.
- Result reviewer: one independent non-author review of REPORT.md before owner acceptance; nothing beyond these reviews.

## 10. Open owner questions

Each has a proposed default. No default is applied until the owner decides.

- **OQ-1. Relayed owner text.** The "central component" sentence and the two rev 1 emphases (the question ladder; partial exclusion as progress) are not in c.7287465039. Default: the owner records them on #1060. The emphases are applied here as the owner's restatement of the existing scope (§§1.7–1.8); the "central component" sentence stays orientation only.
- **OQ-2. "Full quantum correlation set" and BELL-QSET as restated.** c.7287465039 asks for principles that explain the full quantum set; c.6891369786 treats correlations outside Q as possible predictions, not defects. Default: both directions are tested (§1.4); a surplus outside Q is characterized and recorded as a candidate prediction (§4.2 rule 4); a candidate is rejected empirically only under §4.7; theory-level routes are taken from BRIDGE-2 (§4.6).
- **OQ-3. Readiness against O-K2.** #1060 reads "blocked: O-K2". Default: the correlation-set mathematics (T0–T2, S_Γ, X_Γ) proceeds while O-K2 is open, and every cell that places a principle in OI carries H-K2 (§6). The planning-block update is the owner's.
- **OQ-4. Scenarios and the choice of Q.** Default: Γ1–Γ4, and Γ∞ where a general argument exists; cl Q and Q^c reported separately except where CK-3 shows they coincide.
- **OQ-5. Literature bound.** Default: EVIDENCE §4 plus at most one further source per candidate, confirmed first-hand before use.
- **OQ-6. Computation.** Default: small exact computations of known-answer controls only, recorded with command and expected output; no semidefinite-programming numerics.
- **OQ-7. Candidate list.** Default: the fourteen entries of §3.3 as fixed, with OBS-LOC used as a control only, ACC-CAP kept although no source is located yet (it then scores UNDETERMINED or ABSENT-AT-BOUND), and no-hypersignaling excluded as time-like.
- **OQ-8. The empirical threshold.** Default: k = 5 reported standard errors (§4.7). A smaller k would reject more candidates; it is the owner's to change before CK-1.
