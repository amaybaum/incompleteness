# BELL-PHYS under #1060: physical principles for the Tsirelson bound and the quantum correlation set. Plan (rev 0)

## Standing

- **What this is.** A bounded, lightweight research plan, model-written. It contains no argument and no result. It adopts, establishes and authorizes nothing. Every candidate principle below is a named hypothesis under test, not a premise (AGENTS.md §A.29, "Introduce, then challenge"; §A.50 item 6).
- **Authorization to plan.** Owner `amaybaum`, recorded at #1060 comment 7287465039 (2026-11-30T18:10:47Z), quoted:
  - "Confirmed: authorize BELL-PHYS planning under #1060, coordinated with #868 and BRIDGE-2."
  - "The investigation should seek independently physically justified principles that explain both the Tsirelson bound and the full quantum correlation set. Apply the amended §A.29 methodology, preserve the existing O-K2 dependency and keep the frozen H-Bell round untouched."
  - "Give BELL-PHYS high priority for execution once its plan passes independent review. Execution requires separate approval."
  - The same record lists the five candidate families as "candidate hypotheses, not adopted premises", the five milestones, "H-Bell's geometric reconstruction obligations stay separate", and "No claim is made that native physical Bell experiments are realized."
- **Relayed scope text not yet on a record.** The coordinating session relayed, as part of the confirmed scope: "Bell should be a central component of the conditional quantum reconstruction. Explaining why OI permits nonlocal correlations is insufficient unless we also explain why physically realizable correlations obey the specifically quantum limits." This sentence is not in c.7287465039. It is used here as orientation only, until it is recorded (OQ-1).
- **What executing it needs** (§A.45 rule 3, §A.50). Nothing in §§4–9 starts before all three hold:
  - an independent non-author acceptance of this exact committed plan;
  - a separate recorded owner execution approval naming the writer and a lane;
  - no conflicting writer on the unit's files.
- **Base.** `D` = `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`. `Main:n` is a line of `papers/Main.md` at `D`.
- **Location.** `verification/programmes/oi-qm/bell/bell-phys-1060-20261130/` (PLAN.md, EVIDENCE.md, later REPORT.md), on the proposed branch `research/bell-phys-1060-20261130` with a guiding draft pull request (§A.36, §A.43). This directory is outside the closed H-Bell namespace `verification/programmes/oi-qm/h-bell/`.
- **Governing rules.** AGENTS.md at `D`: §A.19, §A.22, §A.29 (including the most-basic-rules criterion and "Introduce, then challenge"), §A.31, §A.34, §A.41, §A.42 item 8, §A.45–§A.47, §A.50, and the Code Review Rules ("Claim/evidence boundary"; "Bridge and no-go scope").
- **Register.** Paper-only and model-written. Mathematical (Q2), physical (Q3) and empirical support are kept apart; none is inferred from another. Representing quantum correlations is not deriving them (§A.29).

## Goal link (§A.47)

- **Item served.** #1060 (BELL-SEL, tier High): sub-question 2, "Does OI select the Tsirelson bound among no-signalling correlations?", and sub-question 3, BELL-QSET as restated at #1060 c.6891369786. Through #914 it bears on row 16 ("Composites, Bell, Tsirelson (the finite construction also realizes PR, so Tsirelson is not selected)", status O) and on matrix row O-BELL ("OP; PR also realized", prerequisite O-K2). Through BRIDGE-2 it bears on that plan's links L10 (no-signalling) and L19 (composites, Bell, Tsirelson).
- **What the work would decide.**
  - Which of the named candidate principles, each stated and motivated without the target, exclude the PR box, imply the Tsirelson bound, and coincide with or contain the quantum set, in which scenarios and in which direction.
  - For each, whether OI's native construction, or a named restricted sector of it, could supply it, and on which conditions, O-K2 among them.
  - For any principle that succeeds, whether it can be weakened, derived or eliminated.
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

### 1.2 Correlation sets

For each Γ:

- **L_Γ (local).** Behaviours with a local hidden-variable model: the convex hull of deterministic local response tables.
- **Q_Γ (quantum, tensor).** Behaviours p = tr(ρ ⊗_i M^{(i)}_{a_i|x_i}) with finite-dimensional Hilbert spaces, a density operator ρ and local POVMs. Its closure is cl Q_Γ. Q_Γ is not closed in general (Slofstra, arXiv:1703.08618).
- **Q^c_Γ (quantum, commuting).** One Hilbert space, pairwise commuting local measurement operators. The NPA hierarchy converges to it (Navascués–Pironio–Acín 2008, NJP 10, 073013). cl Q_Γ ⊆ Q^c_Γ, and the inclusion is strict in some scenario (Ji et al., arXiv:2001.04383, "MIP*=RE", negative answer to Tsirelson's problem). "Q" in a label always names which of cl Q_Γ or Q^c_Γ is meant; where only one is proved, only that one is printed.
- **Q^k_Γ.** Level k of the NPA hierarchy (Navascués–Pironio–Acín 2007, PRL 98, 010401); Q^1 is the first level.
- **Q̃_Γ (almost quantum).** The set Q^{1+AB} of Navascués–Guryanova–Hoban–Acín (Nat. Commun. 6, 6288, 2015). Q ⊆ Q̃ ⊆ Q^1, and Q ⊊ Q̃ "even in the simplest nonlocality scenario" (that source, Introduction and Section 3).
- **NS_Γ (no-signalling).** Behaviours whose marginal for every subset of parties is independent of the other parties' settings.

Inclusions used as known facts (EVIDENCE §4): L ⊊ Q ⊆ Q^c ⊆ Q̃ ⊆ Q^1 ⊊ NS in Γ2. The PR box, P(a ⊕ b = xy | x, y) = 1/2 with uniform marginals, lies in NS \ Q^1. The Tsirelson box, the isotropic behaviour with E_xy = (−1)^{xy}/√2, lies in Q (it is attained with qubits) and has CHSH = 2√2.

### 1.3 What "selects the Tsirelson bound" means

For a candidate principle P, let P_Γ ⊆ NS_Γ be the behaviours in Γ that satisfy P together with no-signalling. Three statements are tested separately, each with its own witness (§A.34):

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
- **"Selects the full quantum set"** means equality in Γ∞. Equality in a named list of scenarios is printed with the list. Equality in Γ1 is a statement about correlators only and is never restated for Γ2.
- None of the following is a converse (§A.34): a closure result (P_Γ is closed under wirings), a containment of Q in P_Γ, a recovery of part of the quantum boundary, or equality in a lower-dimensional slice.

### 1.5 OI sets

- **OI_bare.** The behaviours realized by bare finite OI with setting-dependent coupling admitted (Main:368, :439). Plan-time reading: it contains the no-signalling PR box (EVIDENCE §2).
- **OI_screen.** The behaviours of the screened local completions of the Bell ceiling theorem (Main:372 onward). Main proves OI_screen ⊆ L in Γ2 (Main:372 and the Corollary at Main:422), conditional on posit (xiv).
- **OI_C.** The behaviours of a sector C of OI, specified independently of the correlations it yields (#1060, BELL-QSET as restated). No such C is specified on `main`.

## 2. Milestone 1: what the corpus establishes, and the missing principles

At execution, M1 re-derives EVIDENCE §§1–3 from `D` under §A.19 and answers:

- **Q1.1 (trace).** For every corpus result bearing on Bell, its location, layer (kernel, exact algebra, exhaustive finite computation, paper derivation, numerical, conjecture), hypotheses and status.
- **Q1.2 (the over-Tsirelson claim).** Where and how the corpus shows that OI realizes behaviours beyond the Tsirelson bound. Label: VERIFIED-AT-<layer> for each realization, with the class it holds in (OI_bare, OI_screen, a native SM/GR graph); PROSE-ONLY where a statement has no proof or computation behind it; NOT-LOCATED otherwise.
- **Q1.3 (missing principles).** A gap table. Each gap G-n names what a principle would have to supply, the corpus search behind the claim that it is missing (§A.19), and the candidate families that address it. A gap is recorded only after that search is written down.

Plan-time gaps (EVIDENCE §3), re-derived at execution:

- **G-NS.** Operational no-signalling for a native realization is not derived. Main:420 and :439 state it as an additional requirement; for the SM/GR graphs it is part of H-Bell.
- **G-BOUND.** No principle in the corpus excludes OI_bare's PR behaviour other than the screening hypotheses, which exclude every CHSH > 2 behaviour.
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
  - I-6: its source does not state it as equivalent to the bound or set it is used to explain.
- **Q2 (mathematical).** E (proof on `main` or exact algebra in the record), E-PUB (published theorem confirmed first-hand, hypotheses matched one to one), U* (candidate proof off `main`), U (none).
- **Q3 (physical):**
  - SUPPORTED: the motivation names a physical principle or mechanism, located in a source, with a consequence confirmed independently of the Tsirelson bound and Q;
  - PARTIAL: a located physical motivation, no independent consequence named;
  - ABSENT-AT-BOUND: no physical motivation located within the literature bound, or the only motivation fails I-5;
  - UNDETERMINED: the motivation's source cannot be confirmed within the bound.
- **Q4 (OI supply, from records on `main`):** NATIVE-K (kernel theorem), NATIVE-P (paper proof), NATIVE-COND{named conditions}, NOT-SUPPLIED{class}, or OPEN. A Q4 entry always names the OI class (OI_bare, OI_screen or a named OI_C). A record showing that a class realizes a behaviour P excludes makes P NOT-SUPPLIED for that class (control K-OIPR).
- **Eligible.** Q1 INDEPENDENT and Q3 at least PARTIAL, in every clause, and D-IMP silent. An ineligible candidate is still evaluated mathematically; its results are printed as "ineligible" and never enter a selecting label.

### 3.2 D-IMP-B, the import detector (fixed now)

- **Target list T.** The Tsirelson bound or the value 2√2; the quantum set Q, Q^c or any NPA level; the TLM (Tsirelson–Landau–Masanes) or Uffink inequality used as a target; "quantum correlations"; reproduction of quantum mechanics.
- **Kinematics list K.** Hilbert space; the tensor product of Hilbert spaces; operator algebras, commuting observables or projectors; POVMs, Kraus operators or instruments; density operators; the Born or trace rule; von Neumann entropy; quantum mechanics named as a theory holding locally or globally. GPT-generic notions are not on the list: convex state spaces, effects, local tomography of real state spaces, classical communication, and a mutual information defined by stated axioms.
- **When it fires.**
  - (a) A T item appears as a reason in the motivation (I-1, I-4), or a constant is tuned to a T item.
  - (b) A K item appears in the statement, the formalization or the motivation.
  - (c) Process: the candidate's dossier was committed after any commit that evaluates it against T0–T2, S or X.
- **Effect.** A flagged candidate is classified IQ. Its results are printed "modulo imported quantum structure" and never enter a selecting label.
- **Planted controls (must fire).** P-TUNE: "correlations obey the Uffink inequality because it reproduces the quantum CHSH maximum" fires (a). P-LQM: "local quantum mechanics holds on each wing" (the premise of Barnum et al., PRL 104, 140401, 2010) fires (b). P-LATE: a test dossier with a timestamp after its own M3 commit fires (c).
- **Clean controls (must stay silent).** No-signalling; local orthogonality as stated by Fritz et al. (Nat. Commun. 4, 2263, 2013).
- If any planted or clean control fails, every verdict is VOID.

### 3.3 The candidates

Statements are fixed now. Formalizations are fixed at CK-3 from the cited source, before any milestone 3 or 4 evaluation. A candidate is added after this plan only under §A.29's introduce-then-challenge rule, with its full dossier committed before its first evaluation, and it is never added because it reproduces the Tsirelson bound.

| Id | Family | Statement (source) | Motivation to be scored | Q4 at plan time | Literature status relative to Q and Q̃ (EVIDENCE §4) |
|---|---|---|---|---|---|
| IC | information causality | Alice holds N independent uniform bits and sends m classical bits; Bob, using any shared resource, outputs a guess β of the bit a_K for his chosen K; then Σ_K I(a_K : β ∣ K) ≤ m (Pawłowski et al., Nature 461, 1101, 2009) | "information that Bob can gain … is bounded by the information volume of the communication"; reduces to no-signalling for m = 0 (source abstract) | NOT-SUPPLIED{OI_bare} if K-OIPR holds; OPEN{OI_C} | IC with NS gives CHSH ≤ 2√2 for every NS box in Γ2 (main text, by depolarization); gives Uffink's inequality on correlators (Supplementary Information); recovers part of the quantum boundary (Allcock et al., PRA 80, 040103, 2009). Whether Q̃ satisfies IC is open, with numerical evidence that it does (Navascués et al. 2015, section "Evidence that Q̃ satisfies Information Causality"). In Γ1, ML and Q̃ appear to constrain more strictly than IC (same source) |
| IC-ENT | information causality, sufficient route | a mutual information on the theory's systems obeying consistency, data processing and a chain rule (Pawłowski et al., properties (1)–(3)) | that information is an accountable quantity under local processing | OPEN: whether OI's accessible records carry such a quantity across the hidden resource | sufficient for IC (same source); the quantum proof uses it; not established for Q̃ (Navascués et al. 2015) |
| COMP-LT | composition | a composite's state is fixed by local measurements on its parts and their correlations (local tomography, GPT form) | reused by reference from the PK-LOC dossier of AOP-KIN, BRIDGE-2 and COMPLEX-PHYS; not re-scored here | OPEN; depends on H-K2 | boxworld is locally tomographic and contains the PR box (Barrett, PRA 75, 032304, 2007; first-hand check at CK-3), so COMP-LT with NS does not give T0 |
| COMP-DYN | composition | two systems admit a reversible joint transformation that takes some product state to a correlated state | physical systems interact reversibly; OI's update is a bijection that couples sites (posits (viii), (xvi)) | NATIVE-COND{(viii), (xvi), and a map from the substratum's reversible update to the theory's transformations, which is open} | in boxworld every reversible transformation is local operations and permutations of systems (Gross–Müller–Colbeck–Dahlsten, PRL 104, 080402, 2010); a relation to T1, S or X is not located |
| REP-WIR | repeated and combined experiments | the set of realizable behaviours is closed under wirings, classical pre- and post-processing and many copies (Allcock et al., PRA 80, 062107, 2009) | consistent physical theories compose experiments | OPEN | L, Q, Q̃ and NS are closed; selects nothing alone; amplifies other principles (nonlocality distillation) |
| REP-ML | repeated and combined experiments | macroscopic locality: coarse-grained intensities of many independent copies admit a local model (Navascués–Wunderlich, Proc. R. Soc. A 466, 881, 2010) | macroscopic physics is classical | OPEN; candidate hook: OI's visible-sector records are classical configurations | ML behaviours are exactly Q^1 (source, Appendix A); Q̃ ⊆ Q^1, so ML ⊋ Q in Γ2; ML correlators in Γ1 are quantum (Navascués et al. 2015, citing that source), hence CHSH ≤ 2√2 |
| REP-LO | repeated and combined experiments | local orthogonality: events with different outcomes of one local measurement are exclusive (Fritz et al., Nat. Commun. 4, 2263, 2013) | exclusivity of a measurement's outcomes | OPEN | equivalent to NS for two parties; stricter for more; Q̃ satisfies LO (Navascués et al. 2015) |
| REP-NTCC | repeated and combined experiments | communication complexity is not trivial (van Dam, arXiv:quant-ph/0501159; Brassard et al., PRL 96, 250401, 2006) | distributed computation has no "free lunch" (van Dam) | OPEN | the PR box makes it trivial; Brassard et al. exclude boxes beyond a threshold above Tsirelson; Q̃ satisfies NTCC (Navascués et al. 2015) |
| OBS-LOC | observer–system interaction | each wing's setting and readout are physical interactions that read and write only that wing's region, on a setting-independent pre-setting ensemble (Main:372, (ii)–(iv)) | the exact causal cone of the dynamics (Main §3.3) | NATIVE-P{OI_screen, (xiv)} | gives L (Main:372, :422); used as control K-OBS, not as a selecting candidate |
| OBS-BHK | observer–system interaction | causal locality of indivisible stochastic processes (Barandes–Hasan–Kagan, arXiv:2512.18105; PRA 114, 022208, 2026) | the source states its postulates are "precisely strong enough to allow for violations … up to, but not beyond, the Tsirelson bound" | OPEN; Main:402–407 relates it to OI's deterministic completion | the source claims T1 and T2 in Γ2; D-IMP risk (b): an on-`main` author assessment reads its proof as using a common prepared vector and a tensor-factorized setting operation (EVIDENCE §4); decided at CK-3 from the source |
| ACC-UNC | information transfer and accessibility | the strength of nonlocality is fixed by the fine-grained uncertainty relations of the local systems and by steering (Oppenheim–Wehner, Science 330, 1072, 2010) | joint inaccessibility of complementary records | OPEN | the source links the quantum bound to the quantum uncertainty relations; D-IMP risk (b) if the relation is the quantum one; whether a non-quantum statement gives T1 is read at CK-3 |
| ACC-NANLC | information transfer and accessibility | no advantage for nonlocal computation (Linden–Popescu–Short–Winter, PRL 99, 180502, 2007) | separated parties learning nothing individually cannot compute a function better than classically | OPEN | quantum gives no advantage, the PR box gives a perfect one; Q̃ satisfies NANLC (Navascués et al. 2015) |
| ACC-CAP | information transfer and accessibility | a system with N perfectly distinguishable states yields at most log N bits of accessible information, under any shared resource | finite capacity of an embedded observer (posit (xv)) | NATIVE-COND{(xv), a map from records to systems}; never via E3 | source to be located at CK-3 within the bound; otherwise Q3 UNDETERMINED or ABSENT-AT-BOUND |

Each dossier at CK-3 gives, in order: the physical property; its formalization and the level it is stated at (correlation set, or theory with an explicit map to correlation sets); conjuncts; Q1 to Q4; the results it preserves; one independent prediction or postdiction, or "none located"; rejection criteria; D-IMP outcome; E3 contact. A principle stated at the theory level (COMP-DYN, IC-ENT, ACC-UNC, ACC-CAP) reaches a correlation-set label only through a stated map; without one its correlation-set cells are U (Code Review Rules, "Bridge and no-go scope").

## 4. Milestones 3 to 5: questions and decision rules (fixed now)

Labels are generated from the committed findings tables by first match. No expected outcome is stated. A negative is stated for the candidate as formalized, the scenario and the OI class tested, never as a general impossibility.

### 4.1 Milestone 3: the Tsirelson bound with no-signalling

For each candidate P, answer T0, T1 and T2 (§1.3) in Γ2, each with its layer (Q2) and its witness. Then the label, first match:

1. **FLAGGED-IMPORT.** D-IMP fires. The T-cells are still printed, "modulo imported quantum structure".
2. **TB-SELECTS.** T1 and T2 both hold at E or E-PUB.
3. **TB-TOO-STRONG.** T1 holds and T2 fails by a witness. The empirical step then applies: if P excludes CHSH values reported by a published Bell test (raw-direct under §A.24, located at execution), the label is **REJECTED-EMPIRICAL**.
4. **PR-EXCLUDED-ONLY.** T0 holds, and a behaviour in P_Γ2 with CHSH > 2√2 is exhibited.
5. **NO-BOUND.** The PR box satisfies P.
6. **OPEN.** Otherwise, with the missing step named.

Each label prints Q1, Q3, Q4 and eligibility beside it.

### 4.2 Milestone 4: the full quantum correlation set

For each candidate with label 2, 3 or 4 at M3, and for COMP-DYN and ACC-CAP whatever their M3 label, answer S_Γ and X_Γ (§1.4) in Γ1, Γ2, Γ3 and Γ4, and in Γ∞ where a general argument exists, separately for cl Q and Q^c. Label per candidate and scenario, first match:

1. **FLAGGED-IMPORT.** As in §4.1.
2. **EQ-Γ.** S_Γ and X_Γ both hold at E or E-PUB, each with its own witness, and K-AQ is passed in Γ.
3. **SOUND-SURPLUS.** S_Γ holds, and a behaviour in P_Γ outside Q is exhibited. The surplus P_Γ \ Q is characterized as far as the bound allows, and recorded as a candidate prediction for experiments not yet performed (BELL-QSET as restated, item 2), not as a defect.
4. **EXCL-ONLY.** X_Γ holds and S_Γ fails by a witness. The empirical step of §4.1 rule 3 applies.
5. **SOUND-ONLY.** S_Γ holds and X_Γ is open.
6. **OPEN.** Otherwise, with the missing step named.

A candidate stated only for two parties takes no label in Γ∞ other than OPEN or SOUND-SURPLUS, by K-MULTI.

### 4.3 Milestone 5: weakening or elimination

Applied to every candidate with TB-SELECTS, EQ-Γ, SOUND-SURPLUS or PR-EXCLUDED-ONLY, conjunct by conjunct, first match (rules restated from BRIDGE-2 §6):

1. **DERIVABLE.** A proof (E, E-PUB, or U* with its layer) of the conjunct from OI's posits for a named class, with every condition named. Only U* gives DERIVABLE-CANDIDATE, counted as OPEN.
2. **ELIMINABLE.** The same M3 or M4 label holds without the conjunct, by a proof that does not use it.
3. **WEAKENABLE.** A named weaker conjunct, strictly weaker by a proved implication and a separating witness, gives the same label. The weaker conjunct receives its own dossier and D-IMP check.
4. **NECESSARY-RELATIVE.** A countermodel from published sources, exact algebra or a kernel theorem satisfies the other conjuncts and fails the label. This is relative to the stated class and is not impossibility.
5. **OPEN.** Otherwise.

"The framework needs this" is never a reason for any label (§A.29). No reduction re-scores physical support.

### 4.4 Unit headline (first match)

1. **VOID.** A control of §5 failed, or CK-2 was not committed before CK-3.
2. **IMPORT-ONLY.** Every candidate that reaches M3 label 2 or an M4 label 2 or 3 is flagged by D-IMP.
3. **Q-SELECTED-CONDITIONAL{P; Γ list; Q choice; conditions}.** Some eligible P has EQ-Γ. Printed with Q4 and every named condition, H-K2 included where Q4 is not NATIVE-K or NATIVE-P.
4. **TB-SELECTED-CONDITIONAL{P; conditions}.** Some eligible P has TB-SELECTS.
5. **PARTIAL{…}.** Some eligible P has PR-EXCLUDED-ONLY or SOUND-SURPLUS.
6. **NO-SELECTION-IN-BOUND.** Every eligible candidate is NO-BOUND, TB-TOO-STRONG or REJECTED-EMPIRICAL, as formalized and within the literature bound.
7. **OPEN-STEP.** Otherwise, each open step named.

A selecting headline about OI requires Q4 NATIVE-K, NATIVE-P or NATIVE-COND for the same class; otherwise it is printed as a result about the principle, with "OI supply: <Q4>" beside it. No headline is adopted; any selecting headline goes to the owner under §A.50 item 6.

**Productivity test (§A.31, fixed now).** The unit is a gem iff it yields a fact strictly stronger than a restatement of the cited literature and either constrains OI (a Q4 or M5 cell other than OPEN, with its proof) or exposes a hidden assumption. A unit whose findings only restate EVIDENCE §4 is CONFIRMING.

### 4.5 Pressure tests (§A.31)

Every favourable cell (any T1, T2, S or X that holds; any Q4 other than OPEN or NOT-SUPPLIED; any M5 label 1–3) is re-read before it enters a label:

- **PT-1.** D-IMP is rerun on the exact chain the cell uses, including the hypotheses of every E-PUB theorem.
- **PT-2.** Each direction is checked against its own witness (§A.34); a closure, extension or slice result is not accepted as the converse.
- **PT-3.** The cell is checked beyond CHSH: a T1 cell is not reported as S or X.
- **PT-4.** K-AQ is applied to every X cell.
- **PT-5.** A native-supply cell is checked against K-OIPR: if the class realizes the PR box, a principle excluding it is not supplied by that class. A representation of the behaviour is not a supply (REPRESENTED-ONLY).
- **PT-6.** A cell resting on an off-`main` record, or on a favourable reading, is re-read at its source's stated standing; a candidate proof off `main` is U*.

Assumption-watch markers found are recorded for cross-propagation to BRIDGE-2, #868 and AOP-INTERFACE-2, not fixed locally.

### 4.6 Known results that bound what M3 and M4 can reach (not outcome predictions)

From EVIDENCE §4, confirmed first-hand at plan time from the sources' abstracts or text:

- No principle in the literature bound is known to give equality with Q in Γ2, Γ3, Γ4 or Γ∞.
- NTCC, NANLC, ML and LO are each satisfied by Q̃, and Q ⊊ Q̃ already in Γ2; so none of them gives EQ-Γ2.
- Whether IC excludes Q̃ \ Q is open, with published numerical evidence that Q̃ satisfies IC.
- No principle defined for two parties can single out Q for every number of parties (Gallego–Würflinger–Acín–Navascués, PRL 107, 210403, 2011).
- Local quantum mechanics with no-signalling gives Q (Barnum et al. 2010); that route imports K by construction.

The open question that is new to this unit is therefore mainly at Q4 and M5: whether OI, or a sector of it specified independently, supplies any of these principles, and on which conditions.

## 5. Controls with known answers (run first, at CK-2)

Known answers come from published sources confirmed first-hand, exact algebra in the record, or records on `main`.

| Id | Control | Known answer | Source | A failure |
|---|---|---|---|---|
| K-L | Classical local behaviours satisfy every candidate as formalized | every candidate holds on L in Γ2; max CHSH on L is 2 (16 tables, exact) | exact enumeration; Main check 11(a) | the candidate's formalization is defective; it is repaired before CK-3 or dropped, the failure kept |
| K-PR | IC excludes the PR box | with one PR box and one bit of communication Bob reads either of Alice's two bits; the IC sum is 2 > m = 1 | Pawłowski et al., van Dam protocol; exact computation | voids every IC cell |
| K-TSI | The Tsirelson box is quantum and satisfies IC | CHSH = 2√2 with qubits; quantum theory satisfies IC | Pawłowski et al.; exact algebra | voids every IC cell |
| K-ISO | IC on the isotropic family | IC is violated iff E > 1/√2 for the family P(a ⊕ b = xy) = (1 + E)/2 | Pawłowski et al., eqs. (7)–(8) | voids every IC cell |
| K-TLM | Exact quantum correlators in Γ1 | Masanes's nonlinear inequality is necessary and sufficient for a correlator quadruple to be quantum (arXiv:quant-ph/0309137); its arcsine form is confirmed in the text at CK-2 | E-PUB; exact | voids every Γ1 cell |
| K-AQ | Almost-quantum countercontrol | Q̃ satisfies NTCC, NANLC, ML and LO; Q ⊊ Q̃ in Γ2 | Navascués et al. 2015 | any X_Γ2 cell for NTCC, NANLC, ML or LO that holds is a failed control and voids the outcome; any other X_Γ cell must exclude a separating point located in the source, or it does not hold |
| K-MULTI | Bipartite principles and many parties | no bipartite principle singles out Q for every number of parties | Gallego et al. 2011 | voids any Γ∞ EQ label for a bipartite candidate |
| K-OBS | Screened local completions | OI_screen behaviours have CHSH ≤ 2 under (ii)–(iv); the bound is attained | Main:372, :422; check 11(a); SC-39 K2 | voids every OI cell |
| K-OIPR | OI_bare realizes a no-signalling PR box | the card-table instance X1 has uniform marginals and CHSH = 4 (exact, EVIDENCE §2); Main:368 and :420 state the general construction | exact computation on a record on `main`; Main | voids every Q4 cell |
| K-IMP | D-IMP-B planted and clean controls | §3.2 | this plan | voids the outcome |

**Failure handling.** A failed known answer is first checked against its source. If the plan's expected value is wrong, the failure is a plan defect: it is disclosed and still has the effect stated. No expected value is amended after CK-2.

**Computation scope.** Only small exact computations of known-answer controls (exact rationals or exact algebra), with their command and expected output stated in the record (§A.42 item 1). No semidefinite-programming numerics are used; numerical evidence never certifies an exact equality or exclusion (Code Review Rules, "Exactness and controls").

## 6. O-K2 and named hypotheses

**The dependency, preserved.** #1060's planning block lists O-K2 as its prerequisite ("Readiness: blocked: O-K2"). #914's matrix row O-BELL ("Composites; no-signalling with Tsirelson (row 16)", "OP; PR also realized") has prerequisite O-K2. Row O-K2 ★(P), "Joint-test validity and composition", reads "M: C-6 (KC, conditional); P: OP", home #868. The #914 planning entry of 2026-11-09 (c.6742050590) records a mathematically sufficient route to native product-test validity, "not a physically realized OI mechanism", and that neither validity nor closure "establishes quantum compatibility". This unit leaves all of that unchanged.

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
| (xv), (viii), (xvi) | finite capacity; site factorization; composition of the update | posited (Main ledger) | conditions of ACC-CAP and COMP-DYN supply cells |
| CH-* | the candidates of §3.3 | introduced, under test, not adopted | §§4–5 |
| H-Bell | preparation-indexed graphs: no-signalling and the curvature condition | open; excluded from this unit | never used |
| E3 | the configuration-count bound | a named, unjustified posit (#1245 decision N) | never used |

## 7. Exclusions

- **H-Bell.** The frozen legacy round `verification/programmes/oi-qm/h-bell/round-hb-1-obligation-shape/` (blob `b27851ea6880921c70325546e45bd9773c88a024` at `D`, a closed namespace under `legacy-records`) is read only and never written or reinterpreted (§A.37, §A.39). H-Bell's geometric obligations (preparation-indexed adjacency, no-signalling of the SM/GR graphs, the curvature and metric condition) are out of scope.
- **E3.** No step uses E3, or any count, entropy or admissibility reading of it, as a premise. ACC-CAP is formalized from (xv) and its own source, never from an area or entropy bound. A step that would need E3 is recorded as E3-BLOCKED and stops there.
- **#1169's restricted scope.** The general restriction on gravitational-mechanism investigations stands (#873 c.7285834372, which lifted it for GRAV-PHYS only). This unit touches no gravitational mechanism and acts under no #1169 scoped lift.
- **No premise adoption.** No candidate, posit, mechanism or selection principle is adopted, withdrawn, weakened or strengthened (§A.50 item 6). A selecting headline goes to the owner.
- **No native experiment.** Nothing here claims that a native physical Bell experiment has been realized in OI, or that any SM/GR graph violates a Bell inequality.
- **No duplication.** PK-LOC and FP-3 dossiers are reused by reference (AOP-KIN, BRIDGE-2, COMPLEX-PHYS). Measurement availability and FP-4 belong to AOP-INTERFACE-2; complex structure to COMPLEX-PHYS; assembly to BRIDGE-2; the physical pair source to #868.
- **No writes beyond the unit.** No change to `papers/`, `book/`, Lean, the census registry, tools, workflows, `verification/ROADMAP.md`, Issues or planning blocks.

## 8. Interfaces

| Unit | What BELL-PHYS takes | What BELL-PHYS gives | Rule |
|---|---|---|---|
| #868 (composition; O-K2) | the open status of H-K2; the two-use prepared-pair interface obligation as the next physical source | which joint-test properties each candidate needs (a list per Q4 cell) | no physical pair is constructed here |
| BRIDGE-2 (#1211, PR #1681; plan frozen at `84b763b9`) | the categories E, E-PUB, H, IQ, U, U*, REPRESENTED-ONLY and the import test's vocabulary, as coordination | M3/M4 labels as a candidate input for its L10 and L19; any principle with TB-SELECTS or EQ-Γ as a candidate H member with its dossier | BRIDGE-2 is not re-scored or amended; its L19 stays U unless its own stage reclassifies it |
| AOP-INTERFACE-2 (#914, PR #1682; report unaccepted) | marker AW-AIF2-1: a claim that needs measurement mixing names it as a premise | where a candidate's formalization (REP-WIR, REP-ML) uses mixing of measurements, it is a named conjunct | its report is provenance only |
| COMPLEX-PHYS (#1217, PR #1683) | PK-LOC / CX-COMP (local tomography) as reused dossiers | the fact that Bell behaviours in single-source scenarios do not separate real from complex quantum theory (McKague–Mosca–Gisin, PRL 102, 020505, 2009), so no candidate here is read as selecting the field; network scenarios (Renou et al., Nature 600, 625, 2021) are out of scope | no field claim |
| #1291 (QSET-EXCL, closed as duplicate) | history only | nothing | BELL-QSET as restated on #1060 governs |

## 9. Checkpoints, stop rule and roles

**Invariant → checkpoint (§A.41).**

| Invariant | Checkpoint that measures it |
|---|---|
| Definitions, scoring, D-IMP, labels and control expectations fixed before any evaluation | CK-1: the accepted plan's commit and SHA-256 recorded; execution starts from it |
| Controls green before any candidate cell | CK-2: control table committed, each with its exact computation or quoted source, before CK-3 |
| Dossiers and formalizations fixed before evaluation | CK-3: M1 trace and gap table, and every dossier, committed before CK-4; D-IMP process clause (c) checked by commit order |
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

- **OQ-1. The relayed scope sentence.** "Bell should be a central component of the conditional quantum reconstruction …" is not in c.7287465039. Default: the owner records it on #1060; until then it is orientation only and no rule of this plan depends on it.
- **OQ-2. "Full quantum correlation set" and BELL-QSET as restated.** c.7287465039 asks for principles that explain the full quantum set; c.6891369786 treats correlations outside Q as possible predictions, not defects. Default: both directions are tested (§1.4); a surplus outside Q is characterized and recorded as a candidate prediction (§4.2 rule 3); a candidate is rejected empirically only on a raw-direct miss.
- **OQ-3. Readiness against O-K2.** #1060 reads "blocked: O-K2". Default: the correlation-set mathematics (T0–T2, S_Γ, X_Γ) proceeds while O-K2 is open, and every cell that places a principle in OI carries H-K2 (§6). The planning-block update is the owner's.
- **OQ-4. Scenarios and the choice of Q.** Default: Γ1–Γ4, and Γ∞ where a general argument exists; cl Q and Q^c reported separately.
- **OQ-5. Literature bound.** Default: EVIDENCE §4 plus at most one further source per candidate, confirmed first-hand before use.
- **OQ-6. Computation.** Default: small exact computations of known-answer controls only, recorded with command and expected output; no semidefinite-programming numerics.
- **OQ-7. Location.** Default: a new programme directory `verification/programmes/oi-qm/bell/`, branch `research/bell-phys-1060-20261130`, guiding draft pull request linked to #1060; the coordinator makes those writes.
- **OQ-8. Candidate list.** Default: the thirteen entries of §3.3 as fixed, with OBS-LOC used as a control only and ACC-CAP kept although no source is located yet (it then scores UNDETERMINED or ABSENT-AT-BOUND).
