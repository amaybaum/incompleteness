# BELL-PHYS under #1060: checkpoint CK-3 (milestones 1 and 2: trace, gaps, dossiers)

## Standing

- **What this is.** CK-3 of PLAN §9 (PLAN at `55e3593f982d32201ea69435db61ceeb677b31db`): the M1 trace and gap table, the cl Q / Q^c check of §1.2, the embedding check of §1.7, and the fourteen dossiers with their formalizations, resource models and the K-L part (b) check (DV-1 of CK-2). It is committed before any T, S or X cell (CK-4, CK-5). It assigns no M3, M4 or headline label.
- **Authorization.** #1060 c.7289372840 (owner `amaybaum`, 2026-11-30T19:25:38Z), as quoted in CK-1. Lane 5. CK-1 at `f96603be`, CK-2 at `9473409e`.
- **Evidence level.** Model-written. Sources read first-hand at the level stated in each row. Exact checks: `ck3_checks.py` (command `python3 -I -B ck3_checks.py`; expected output `ck3_checks.out`, ending `ck3_checks: ALL PASS`, exit 0; identical under `-O`). Nothing here is established on `main`.
- **Rules held.** No candidate is adopted. Q4 cells that place a principle in OI carry H-K2 (PLAN §6, OQ-3). The three levels of §1.8 are not assessed here. Favourable scorings were re-read under §A.31; where a score was arguable, the lower score was taken and the argument is recorded.

## 1. Milestone 1

### 1.1 Q1.1: corpus trace, re-derived at the plan base `c862eb5a`

The Main anchors of EVIDENCE §1 were re-read at `c862eb5a` and stand: Main:368 (bare OI too broad; PR-box behaviour), :372 (causal cone; Bell ceiling theorem), :402 (Barandes–Hasan–Kagan comparison), :420 (option (a); no-signalling an additional requirement), :422 (Bell–lattice Corollary), :428 (option (b), recorded not adopted), :439 (no-signalling holds when the target law has it), :492 (intervention-dilation theorem), :738 (posit ledger, (xiv)). No Lean module at `c862eb5a` mentions CHSH, Tsirelson or a PR box.

**Records missing from the plan's EVIDENCE §1 (a §A.19 finding).** The corpus search was repeated for "information causality", "PR table", "PR countercontrol", "random access" and "Tsirelson" over `verification/programmes`. It found records on `main` that the plan-time trace did not list. They bear directly on this unit:

| Record at `c862eb5a` | Standing (its own status text) | What it establishes, as stated | Bearing here |
|---|---|---|---|
| `oi-qm/reconstruction/selection-discriminator-20261113/` (SEL-DISC-1; ASSESSMENT.md, STATUS.md) | accepted at a bounded paper-review scope; "Physical source: **NOT PASSED**. IC₂: conditional"; preserved under §A.46(8) | a two-input, one-message-bit instance of information causality (IC₂) as a conditional discriminator: the reversible PR countercontrol gives J = 2; classical-local and quantum-local comparators give J ≤ 1. "The one-bit message budget is an operational communication budget: it does not bound ontic information transfer through the globally coupled PR update." "This is not a proof … that information causality characterizes the full quantum set" | IC's PR exclusion (K-PR) is already on `main` in this conditional form. The quoted caveat is a hidden assumption for every protocol-level candidate placed in OI (AW-BP-1 below) |
| `oi-qm/reconstruction/drafts/bell-ladder-20261113/BELL-LADDER-r3.md` | "WIP / UNVERIFIED"; covered by the owner exception record `OWNER-EXCEPTION.md` in the same directory | a "fixed `φ_×` with settings as initial content" realizes PR "with complete-history NS" (its §2, author algebra); a measurement-dependent law on a separated carrier also realizes PR | prior author construction of a bijective PR realization; K-OIPR's instance (CK-2) is an independent exact check of the same kind, and its priority is credited here |
| `oi-qm/reconstruction/drafts/bell-scope-868-20261111/BELL-SCOPE-UNIT1.md` | "WIP / UNVERIFIED" | "Verdict for OI itself: (C) INDETERMINATE"; for the closed native screened class, CHSH ≤ 2 and a mean joint-output distance ε ≥ (√2−1)/4 from the Tsirelson box | agrees with OI_screen ⊆ L; not used as support |
| `oi-qm/reconstruction/correlation-recombination-20261107/NO-SIGNALLING.md` | paper-only source screen | records that a no-signalling PR table reaches 4 and that Main §3.3 records the unrestricted PR countercontrol | agrees with K-OIPR |
| `oi-qm/reconstruction/phase1-post-a1-obstructions-20261127/REPORT-r3.md` | r3 accepted with nits (its header) | row P1-30: "Tsirelson not selected (PR boxes realizable)", class **S** | agrees with #914 row 16 |

These records are read only. None is used as support for a later cell except as the comparison stated. The plan's EVIDENCE is not edited (frozen); the omission is recorded here.

### 1.2 Q1.2: the over-Tsirelson claim, labelled

| Class | Realization | Label |
|---|---|---|
| OI_resp | the general construction: Main:368, :420, :439 resting on Main:492 | VERIFIED-AT-paper derivation (instantiation of Main:492; the instantiation is not written out in Main) |
| OI_resp | the bijective instance of K-OIPR (CK-2): PR box, uniform marginals, φ and interventions bijective | VERIFIED-AT-exhaustive finite computation |
| OI_resp | card-table X1 (`card_bell_check.py`) | VERIFIED-AT-exhaustive finite computation, as a card-table response function; not itself an OI realization |
| OI_screen | none: Main:372 and :422 give CHSH ≤ 2 under (xiv) | no realization beyond 2 |
| native SM/GR graph | none located | NOT-LOCATED (H-Bell) |

Rung I for OI classes (PLAN §1.7): OI_resp realizes CHSH > 2 (exact); OI_screen does not; a native SM/GR graph is open.

### 1.3 Q1.3: gap table

The searches behind each gap: the plan-time search (EVIDENCE §0) repeated at `c862eb5a` (file counts: "Tsirelson" 64, "CHSH" 95, "PR box" 17, "PR-box" 31, "PR law" 16, "no-signal" 112, "H-Bell" 134, "measurement independence" 94, over `papers`, `book`, `verification`, Python and Lean), and the further search of §1.1.

| Gap | What a principle would have to supply | Corpus evidence that it is missing | Families that address it |
|---|---|---|---|
| G-NS | operational no-signalling derived for a native realization | Main:420 and :439 state it as an additional requirement; BELL-SCOPE "(C) INDETERMINATE" | OBS-BHK-S, COMP-DYN (via a map), REP-LO (bipartite LO = NS) |
| G-BOUND | an exclusion of OI_resp's PR behaviour other than screening, which excludes every CHSH > 2 | Main:368, :372; SEL-DISC-1 "Physical source: NOT PASSED" | IC, IC-ENT, REP-ML, REP-NTCC, ACC-NANLC, ACC-RI, ACC-UNC, ACC-CAP |
| G-SET | a placement of an OI sector's behaviours inside Q beyond CHSH, or a characterization of those outside Q | no record found; book ch03:164 states that no-signalling, parameter independence, Fine's theorem, hidden memory and indivisibility are not "a derivation of the quantum correlation set"; SEL-DISC-1 "IC₂ alone is insufficient" | REP-ML, REP-LO, IC, COMP-LT, COMP-DYN (each at rung III) |
| G-COMP | the composite and joint-test structure the cone theorems consume, physically sourced | O-K2 P side open (#914 c.6563412926) | COMP-LT, COMP-DYN; every OI-placing cell carries H-K2 |

## 2. Definitions checks (§1.2, §1.7)

**cl Q / Q^c in Γ1, Γ2, Γ4 (PLAN §1.2).** Sources read:
- Ll. Masanes, "Extremal quantum correlations for N parties with two dichotomic observables per site", arXiv:quant-ph/0512100 (text): in the tensor-product framework, "all extreme points of this convex set are attainable by measuring N-qubit pure-states with projective observables". This bears on cl Q against Q (finite qubit models suffice for the extreme points in these scenarios). It is stated for tensor-product quantum models only.
- Scholz–Werner, arXiv:0812.4305 (abstract): the tensor and commuting models agree when the ambient Hilbert space is finite-dimensional; the general question is equivalent to an approximation problem.
- Junge et al., J. Math. Phys. 52, 012102 (2011), arXiv:1008.1142 (abstract): relates Tsirelson's problem to Connes' embedding problem.

No source within the bound states that Q^c equals cl Q in the two-setting two-outcome scenarios. The Jordan-lemma route in the commuting framework is not confirmed first-hand. **Result: the coincidence is not confirmed; cl Q and Q^c are reported separately in every scenario, Γ1, Γ2 and Γ4 included** (PLAN §1.2, OQ-4 default). Masanes's theorem is recorded as support for cl Q = Q in these scenarios in the tensor framework, at the paper-inference layer.

**Embedding (PLAN §1.7, E1).** Let ι embed a Γ2 behaviour into Γ3 (a third setting repeating setting 0; a third outcome that never occurs) and into Γ4 (a third party with outcome 0 for both settings), and let ρ restrict back (settings {0, 1}; outcome 2 merged into 1; the third party marginalized). Then ρ ∘ ι is the identity, and ι(p) is normalized and no-signalling (exact check on the PR box: `ck3_checks.py`, E1).
- **Q, cl Q, Q^c.** ι maps quantum models to quantum models (a repeated POVM; a zero POVM element; a one-dimensional third system with POVM {1, 0}), and ρ maps quantum models to quantum models (a subset of POVMs, a coarse-grained POVM, a partial trace). So p ∈ Q iff ι(p) ∈ Q, and likewise for cl Q (by continuity) and Q^c (the same constructions in the commuting framework). Layer: paper derivation, this record.
- **Q̃ and Q^1.** If p has an almost-quantum (or first-level) certificate, ι(p) has one: the larger moment matrix repeats rows and columns for the repeated setting, has zero rows and columns for the null outcome, and, for the third party's identity projector, rows and columns equal to existing ones. Repeating and zero-padding preserve positive semidefiniteness. ρ preserves Q̃ by its closure under classical operations (Navascués et al. 2015, E-PUB). Layer: paper derivation, this record, with E-PUB for ρ.
- **Consequence.** The Γ2 separating point of K-AQ embeds as a point of Q̃ \ Q in Γ3 and Γ4. The rung II / rung III witness of §1.7 carries over.

## 3. Milestone 2: dossiers

### 3.1 Common entries

- **D-IMP-B (§3.2)** is applied to each formalization below as written. Process clause (c): no T, S or X cell exists at this commit, so (c) is silent for every dossier.
- **E3 contact.** None of the fourteen uses E3, a configuration count or an entropy bound. ACC-CAP's capacity is the information dimension of Brunner et al., not E3.
- **K-L part (b).** For each candidate the result and its layer are in the dossier. Every candidate holds on L in Γ2; no formalization needed repair.
- **Rejection criteria common to all:** a §4.7 REJECTED-EMPIRICAL status (fixed CK-2 table), a witnessed quantum behaviour that P excludes when P claims soundness, a failed K-L part (b), or a D-IMP flag. Candidate-specific criteria are added where they exist.
- **Q4 rules.** A Q4 cell that places P in OI_C carries **H-K2** unless the cell shows that it uses no joint test. NOT-SUPPLIED{OI_resp} rests on K-OIPR at the exact-computation layer (CK-2) and on the candidate's PR exclusion at the layer stated.

### 3.2 The dossiers

**IC — information causality.**
- *Property.* Information Bob can gain about Alice's data is bounded by the communication he receives.
- *Formalization (correlation-set level, via a protocol).* Pawłowski et al., main text: Alice holds N independent uniform bits a⃗; Bob holds index K; they share any resource built from p; Alice sends m classical bits; Bob outputs β. p satisfies IC iff Σ_K I(a_K : β ∣ b = K) ≤ m for every N, m and protocol, with I the Shannon mutual information of the classical variables.
- *Resource model R_IC.* Any number of copies of p, wirings among them, local pre- and post-processing, shared randomness, and the m explicitly transmitted classical bits.
- *Conjuncts.* IC-1: the inequality on the closure of {p} under R_IC.
- *Q1.* INDEPENDENT. The motivation ("information that Bob can gain … is bounded by the information volume of the communication"; reduces to no-signalling at m = 0) names no target; the source's Tsirelson derivation is a consequence claim under I-6.
- *Q2.* E-PUB for its known consequences (main text and Supplementary Information); E for K-PR, K-ISO (CK-2).
- *Q3.* PARTIAL. A located information-theoretic generalization of no-signalling; no consequence confirmed independently of the Tsirelson bound and Q.
- *Q4.* NOT-SUPPLIED{OI_resp} (K-OIPR, exact; IC excludes PR, K-PR, exact). OPEN{OI_C}, with H-K2.
- *Preserves.* Classical and quantum behaviours (source abstract: "respected both in classical and quantum physics").
- *Independent prediction.* None located.
- *D-IMP.* Silent.
- *K-L part (b).* Holds: classical physics respects IC (source abstract). Layer: E-PUB.
- *Eligible.* Yes.

**IC-ENT — information causality, sufficient route.**
- *Property.* Information is an accountable quantity under local processing.
- *Formalization (theory level, with a stated map).* A function I(X : Y) on the theory's systems satisfying consistency, data processing and a chain rule (Pawłowski et al., properties (1)–(3)). Map to correlation sets: the source's proof that these properties imply IC.
- *Resource model.* As R_IC.
- *Conjuncts.* ENT-1 consistency; ENT-2 data processing; ENT-3 chain rule.
- *Q1.* INDEPENDENT. *Q3.* PARTIAL.
- *Q4.* NOT-SUPPLIED{OI_resp}, since IC-ENT implies IC (E-PUB) and OI_resp realizes PR. OPEN{OI_C}, with H-K2. The open question is whether accessible records carry such a quantity across the hidden resource (AW-BP-1).
- *Preserves.* Classical and quantum theory: the source defines "quantum mutual information in formal extension of Shannon's quantity, using von Neumann entropy", states that "all three of the above properties are fulfilled", and treats the classical case as "a special case of it". *Independent prediction.* None located.
- *D-IMP.* Silent: the formalization names a mutual information defined by stated axioms, which is not on the K list. Von Neumann entropy enters only as the quantum benchmark.
- *K-L part (b).* Holds: the classical case is the source's special case of the quantum mutual information that satisfies (1)–(3). Layer: E-PUB.
- *Eligible.* Yes.

**COMP-LT — local tomography.**
- *Formalization (theory level).* K_AB = K_A K_B (PK-LOC), reused by reference at COMPLEX-PHYS's accepted standing (`b5cd7e72`, #914 c.7287788745): Q1 INDEPENDENT, Q3 PARTIAL. No map to correlation sets on its own.
- *Q4.* OPEN{OI_resp}; OPEN{OI_C} relative to (viii), as in CX-COMP; with H-K2. PROVISIONAL-ON-INPUTS until COMPLEX-PHYS lands on `main`.
- *D-IMP.* Silent (GPT local tomography is excluded from the K list).
- *K-L part (b).* Holds: classical theory is locally tomographic (COMPLEX-PHYS's FIELD− control row, "classical theory also satisfies it"). Layer: E-PUB through the reused dossier.
- *Eligible.* Yes, provisional on inputs.

**COMP-DYN — reversible interaction creates correlations.**
- *Formalization (theory level).* There exist systems A, B, a reversible transformation T of AB and states s_A, s_B with T(s_A ⊗ s_B) not a product state. No map to correlation sets is located; correlation-set cells are U until one is given.
- *Motivation.* Physical systems interact reversibly; OI's update is a bijection whose coupling graph joins sites ((viii) and the one-step dependency graph of Main §3.3).
- *Q1.* INDEPENDENT. *Q3.* PARTIAL. §A.31 note: that systems interact is the content of the principle, not a consequence of it; no consequence beyond the principle is confirmed, so SUPPORTED was not given.
- *Q4.* OPEN{OI_resp}; for OI_C, the conditional form NATIVE-COND{(viii), a cross-site dependence of the update, a map M from the substratum's update to the theory's transformations}. M is open, so the cell counts as OPEN for any headline; with H-K2.
- *Preserves.* Classical and quantum theory. Boxworld fails it: its reversible dynamics are local operations and permutations (Gross et al., abstract).
- *Independent prediction.* None empirical located; the exclusion of boxworld dynamics is a theory-level consequence.
- *D-IMP.* Silent.
- *K-L part (b).* Holds: CNOT on two classical bits is reversible and correlates uniform ⊗ δ₀ (`ck3_checks.py`). Layer: exhaustive finite computation.
- *Eligible.* Yes.

**REP-WIR — closure under combined experiments.**
- *Formalization (correlation-set level).* P_Γ is closed under the operations of Allcock et al. (2009): local relabelling, wirings among copies, classical pre- and post-processing, mixing.
- *Q1.* INDEPENDENT. *Q3.* PARTIAL (consistency of composing experiments; no independent consequence).
- *Q4.* OPEN{OI_resp}; OPEN{OI_C}. *D-IMP.* Silent.
- *K-L part (b).* Holds: L is closed under these operations (source). Layer: E-PUB.
- *Note.* It selects nothing alone; it enters other candidates' resource models.
- *Eligible.* Yes.

**REP-ML — macroscopic locality.**
- *Formalization (correlation-set level, via a limit).* p satisfies ML iff the coarse-grained intensity statistics of many independent copies of p admit a local model; equivalently p ∈ Q^1 (Navascués–Wunderlich, text, "As shown in the Appendix A").
- *Resource model R_ML.* n independent copies, coarse-grained counts, the n → ∞ Gaussian limit.
- *Q1.* INDEPENDENT ("macroscopic physics is classical"). The equivalence with Q^1 is a consequence, not the motivation.
- *Q3.* PARTIAL. §A.31 note: macroscopic classicality is widely observed, which argues for SUPPORTED. The principle, though, is a specific statement about coarse-grained Bell intensities, and that consequence is not independently confirmed; PARTIAL is taken.
- *Q4.* NOT-SUPPLIED{OI_resp} (PR ∉ Q^1, K-PR-ML, exact). OPEN{OI_C}, with H-K2. Candidate hook: OI's visible-sector records are classical configurations. Whether that hook gives ML for an independently specified OI_C is open.
- *D-IMP.* Silent: the statement is about local models of coarse-grained statistics; Q^1 enters as a consequence.
- *K-L part (b).* Holds: L ⊆ Q ⊆ Q^1 (source). Layer: E-PUB.
- *Eligible.* Yes.

**REP-LO — local orthogonality.**
- *Formalization (correlation-set level).* Fritz et al.: for any set of pairwise locally orthogonal events, the sum of their probabilities is at most 1. The single-copy form is fixed; the many-copy variants are not used.
- *Q1.* INDEPENDENT. *Q3.* PARTIAL.
- *Q4.* For two parties LO = NS, so OI_resp's PR box satisfies it in Γ2 (not excluded there). OPEN{OI_resp, Γ4}; OPEN{OI_C}, with H-K2.
- *D-IMP.* Silent (K-IMP clean control).
- *K-L part (b).* Holds: in Γ2 every deterministic local table is no-signalling, hence satisfies bipartite LO (`ck3_checks.py`); L ⊆ Q̃ satisfies LO in general (Navascués et al. 2015). Layer: exhaustive finite computation and E-PUB.
- *Eligible.* Yes.

**REP-NTCC — non-trivial communication complexity.**
- *Formalization (protocol level).* p satisfies NTCC iff the closure of {p} under R_NTCC does not make communication complexity trivial, that is, does not let every distributed Boolean function be computed with one bit of communication at a success probability bounded above 1/2 uniformly (van Dam; Brassard et al.).
- *Resource model R_NTCC.* Copies of p, wirings, local processing, shared randomness, and the one transmitted bit.
- *Q1.* INDEPENDENT.
- *Q3.* PARTIAL. §A.31 note: the located motivation is van Dam's, "If one believes that Nature does not allow such a computational 'free lunch'". That is a plausibility argument, not a confirmed consequence. It counts as a located motivation, so PARTIAL and not ABSENT-AT-BOUND.
- *Q4.* NOT-SUPPLIED{OI_resp} (K-PR-NTCC, exact). OPEN{OI_C}, with H-K2; AW-BP-1 applies.
- *D-IMP.* Silent.
- *K-L part (b).* Holds: Q̃ ⊇ L satisfies NTCC (Navascués et al. 2015). Layer: E-PUB.
- *Eligible.* Yes.

**OBS-LOC — local interaction with a setting-independent ensemble (control only).**
- *Formalization.* Main:372 hypotheses (ii)–(iv). It gives L (Main:372, :422).
- *Q4.* NATIVE-P{OI_screen; (xiv)}. The cell uses no joint-test structure: Main's proof works from the response functions of the wings and the cone lemma, so H-K2 is not engaged. This is shown, not assumed.
- *Role.* K-OBS control. It takes no selecting label.

**OBS-BHK — causal locality of indivisible stochastic processes.** Two formalizations are fixed, both from the source (arXiv:2512.18105, text):
- **BHK-Q (the source's proof route).** Postulates 1–3 ("Causal locality: Physical influences … cannot propagate faster than the speed of light"), together with the stochastic-quantum correspondence as the source uses it. The probabilities are written as p_xy(q, r ∣ Ψ) = ⟨Ψ (AB)_xy† P_q ⊗ P_r (AB)_xy Ψ⟩ with a unitary representation on a Hilbert space, and "Causal locality requires Alice and Bob's joint operation to factorize: (AB)_xy = A_x ⊗ B_y". *D-IMP:* **fires (b).** The premise that bounds P_Γ2 in the source's T1 proof uses a Hilbert space and a tensor-factorized operation (K items). BHK-Q is **IQ**. Its cells are printed "modulo imported quantum structure" and never enter a selecting label.
- **BHK-S (postulates only).** Postulates 1–3 as stated (configuration sets with Cartesian product composition; time-directed stochastic dynamics; causal locality), without the correspondence. The source states "We do not assume a richer mathematical structure, such as a Hilbert space" for postulate 1. *D-IMP:* silent. *T1 status:* no proof of T1 from postulates 1–3 alone is located in the source; it is open.
- *Q1 (both).* INDEPENDENT: causal locality is relativistic causality. The source's "up to, but not beyond, the Tsirelson bound" is a consequence claim under I-6.
- *Q3 (both).* PARTIAL.
- *Q4.* OPEN{OI_resp}; OPEN{OI_C}, with H-K2. Main:402–407 records that OI's deterministic completion supplies more than the source assumes.
- *K-L part (b).* Holds: local deterministic responses are causally local in the source's sense (each configuration's dynamics depends only on its own wing's setting). Layer: paper derivation from the postulates.
- *Eligible.* BHK-S yes. BHK-Q flagged.

**ACC-UNC — uncertainty and steering.** Two formalizations are fixed, both from the source (arXiv:1004.2507, text):
- **UNC-G.** For any theory, the optimal success in a nonlocal game is fixed by the fine-grained uncertainty values ζ of Bob's measurements on the states Alice can steer to ("the uncertainty relation for Bob's measurements … acting on the states that Alice can steer to is what determines the strength"). This is a relation, not a bound: without a value of ζ it constrains no behaviour. *D-IMP:* silent. Correlation-set cells: the relation alone excludes nothing; any bound needs a ζ input.
- **UNC-Q.** The same relation with Bob's ζ fixed at the quantum value for the CHSH measurements (the source's p(x|X) + p(x|Z) ≤ ζ with the qubit value). *D-IMP:* **fires (b).** The bounding premise is the qubit uncertainty value, derived from Hilbert-space measurements (a K item). It also carries an (a) risk: ζ is fixed by reference to the quantum value. UNC-Q is **IQ**.
- *Q1.* UNC-G INDEPENDENT. *Q3.* UNC-G PARTIAL.
- *Q4.* OPEN{OI_resp}; OPEN{OI_C}, with H-K2.
- *K-L part (b).* Holds: the relation holds for every theory (source); classical theory satisfies it with its own ζ. Layer: E-PUB.
- *Eligible.* UNC-G yes, but it bounds nothing without an independently fixed ζ. UNC-Q flagged.

**ACC-RI — relativistic independence.**
- *Formalization (source, arXiv:1806.03607, text).* A theory obeys "generalized uncertainty relations" in the form of a matrix Λ built from local uncertainty blocks and cross-covariances, required to be "a positive semidefinite matrix". Relativistic independence is the requirement that one party's block cannot depend on another party's choice of measurement.
- *D-IMP.* **Fires (b).** The formalization takes a positive-semidefinite matrix by definition (K list: "a positive-semidefinite or maximal cone taken by definition"). PLAN §3.3 (E3 nit) recorded the reading that the source's characterization uses moment-matrix positivity. The text confirms it: Λ ⪰ 0 is postulated, and the source notes that its bound has also "been derived for the case of binary measurements from the first level of the NPA hierarchy". ACC-RI is **IQ**.
- *Q1.* INDEPENDENT ("locality of uncertainty relations"). §A.31 note: the source motivates Λ ⪰ 0 as "the natural generalization" of a covariance matrix. That is an I-5 risk, recorded.
- *Q3.* PARTIAL.
- *Q4.* NOT-SUPPLIED{OI_resp}: the source's section "Popescu–Rohrlich boxes violate relativistic independence" (E-PUB) and K-OIPR. OPEN{OI_C}, with H-K2.
- *K-L part (b).* Holds: in local hidden-variable theories Λ "coincides with a covariance matrix, which is by construction positive semidefinite" (source). Layer: E-PUB.
- *Eligible.* Flagged.

**ACC-NANLC — no advantage for nonlocal computation.**
- *Formalization (protocol level).* For every Boolean f and input prior, success of nonlocal computation with p as resource is at most the classical optimum (Linden et al., text: "the best they can do is just a trivial linear approximation").
- *Resource model.* Copies of p, wirings, local processing, shared randomness; no communication.
- *Q1.* INDEPENDENT, on the plan's frozen motivation.
- *Q3.* **ABSENT-AT-BOUND.** The source gives no physical reason to impose the property. It presents it as "a characterising feature of quantum nonlocality", which would fail I-1 if used as the motivation.
- *Q4.* NOT-SUPPLIED{OI_resp} (K-PR-NANLC, exact). OPEN{OI_C}.
- *D-IMP.* Silent on the frozen statement and motivation.
- *K-L part (b).* Holds: classical resources reach exactly the classical optimum, 3/4 for nonlocal AND (CK-2, exact). Layer: exhaustive finite computation.
- *Eligible.* **No** (Q3 ABSENT-AT-BOUND). It is evaluated mathematically and printed "ineligible".

**ACC-CAP — information capacity equals measurement dimension.**
- *Source located (the one further source allowed, OQ-5).* N. Brunner, M. Kaplan, A. Leverrier, P. Skrzypczyk, "Dimension of physical systems, information processing, and thermodynamics", New J. Phys. 16, 123050 (2014), arXiv:1401.4488 (abstract and text).
- *Formalization (theory level).* No dimension mismatch: for every system, the information dimension d_i ("the number of states of the system that are perfectly distinguishable pairwise") equals the measurement dimension d_m. This sharpens the plan's statement ("N perfectly distinguishable states yield at most log N bits of accessible information") into the source's definitions. Map to correlation sets: none general. The source shows that boxworld's mismatch leads to "the collapse of communication complexity and to the violation of information causality", which is a theory-level consequence.
- *Q1.* INDEPENDENT. *Q3.* PARTIAL: the source asks whether a mismatch "could break Landauer's erasure principle", which is not shown.
- *Q4.* OPEN{OI_resp} (OI_resp has no GPT state space on which d_i and d_m are defined); for OI_C, the conditional form NATIVE-COND{(xv), a map from records to systems}, which counts as OPEN, with H-K2 where composites are used.
- *D-IMP.* Silent. *E3.* No contact.
- *K-L part (b).* Holds: d_i = d_m in classical and quantum theory (source, section 3). Layer: E-PUB.
- *Eligible.* Yes.

### 3.3 Summary of the dossiers

| Candidate | Level | D-IMP | Q1 | Q3 | Q4 at CK-3 | K-L (b) | Eligible |
|---|---|---|---|---|---|---|---|
| IC | correlation set (protocol) | silent | INDEPENDENT | PARTIAL | NOT-SUPPLIED{OI_resp}; OPEN{OI_C} + H-K2 | holds | yes |
| IC-ENT | theory, mapped | silent | INDEPENDENT | PARTIAL | NOT-SUPPLIED{OI_resp}; OPEN{OI_C} + H-K2 | holds | yes |
| COMP-LT | theory | silent | INDEPENDENT (reused) | PARTIAL (reused) | OPEN; + H-K2 | holds | yes, provisional on inputs |
| COMP-DYN | theory, no map | silent | INDEPENDENT | PARTIAL | OPEN (conditional form recorded) + H-K2 | holds | yes |
| REP-WIR | correlation set | silent | INDEPENDENT | PARTIAL | OPEN | holds | yes |
| REP-ML | correlation set (limit) | silent | INDEPENDENT | PARTIAL | NOT-SUPPLIED{OI_resp}; OPEN{OI_C} + H-K2 | holds | yes |
| REP-LO | correlation set | silent | INDEPENDENT | PARTIAL | not excluded in Γ2; OPEN{OI_resp, Γ4}; OPEN{OI_C} + H-K2 | holds | yes |
| REP-NTCC | correlation set (protocol) | silent | INDEPENDENT | PARTIAL | NOT-SUPPLIED{OI_resp}; OPEN{OI_C} + H-K2 | holds | yes |
| OBS-LOC | correlation set | silent | n/a | n/a | NATIVE-P{OI_screen; (xiv)} | holds | control only |
| OBS-BHK-Q | stochastic + correspondence | **fires (b)** | INDEPENDENT | PARTIAL | OPEN + H-K2 | holds | IQ |
| OBS-BHK-S | stochastic | silent | INDEPENDENT | PARTIAL | OPEN + H-K2 | holds | yes |
| ACC-UNC-G | theory relation | silent | INDEPENDENT | PARTIAL | OPEN + H-K2 | holds | yes; bounds nothing without ζ |
| ACC-UNC-Q | theory, quantum ζ | **fires (b)** | — | — | OPEN | holds | IQ |
| ACC-RI | theory (Λ ⪰ 0) | **fires (b)** | INDEPENDENT | PARTIAL | NOT-SUPPLIED{OI_resp}; OPEN{OI_C} + H-K2 | holds | IQ |
| ACC-NANLC | correlation set (protocol) | silent | INDEPENDENT | ABSENT-AT-BOUND | NOT-SUPPLIED{OI_resp}; OPEN{OI_C} | holds | no |
| ACC-CAP | theory, no general map | silent | INDEPENDENT | PARTIAL | OPEN (conditional form recorded) + H-K2 | holds | yes |

OBS-BHK and ACC-UNC each have two formalizations fixed from their sources. The fourteen candidates are unchanged; no candidate is added.

## 4. Assumption-watch markers (§A.31, for cross-propagation)

- **AW-BP-1 (protocol budgets in OI).** SEL-DISC-1 on `main`: "The one-bit message budget is an operational communication budget: it does not bound ontic information transfer through the globally coupled PR update." Every protocol-level candidate (IC, IC-ENT, REP-NTCC, ACC-NANLC) counts only explicit classical communication. Placing one of them in an OI sector requires saying what counts as communication in that sector, and that the sector's hidden coupling carries none outside the budget. This is a hidden premise of any Q4 cell for these candidates. It is passed to #868, BRIDGE-2 and #1143.
- **AW-BP-2 (positive semidefiniteness by definition).** ACC-RI takes a positive-semidefinite matrix as its postulate. REP-ML reaches Q^1 as a theorem from a classical-limit statement. The plan's K-list entry (the O-K2 circularity flag) separates them: ACC-RI is flagged, REP-ML is not. A future principle that reaches Q^1 or an NPA level should be checked for which of the two it is.
- **AW-BP-3 (the plan's trace omission).** The plan's EVIDENCE §1 missed five Bell records on `main` (§1.1 above). A §A.19 search by principle name ("information causality") rather than by bound name would have found them. This is passed to the plan reviewers of later units.

## 5. Deviations disclosed

- **DV-4.** The plan's EVIDENCE §1 omitted the records listed in §1.1. They are recorded and used as comparisons only. EVIDENCE is frozen and not edited.
- **DV-5.** OBS-BHK and ACC-UNC receive two formalizations each, both taken from their sources, fixed here before any evaluation (PLAN §3.3: "Formalizations … are fixed at CK-3 from the cited source").
- **DV-6.** ACC-CAP's statement is sharpened to the source's definitions (d_i = d_m) using the one further source allowed by OQ-5. The plan's wording is a special case of it.

## 6. Next

CK-4: the M3 table (T0, T1, T2 and TL in Γ2) for every candidate and formalization, each cell with its layer and witness, from these frozen dossiers; then the M3 labels, the §4.7 empirical status where it applies, and the §A.31 pressure tests on favourable cells.
