# OI-AOP-1 (#1641), unit AOP-QDIST-1: evidence review for the bounded plan

## Status

- **Authorization.** Planning only. Owner `amaybaum`, 2026-11-30, verbatim (excerpt as supplied by the coordinating session): "Approved: bounded planning for OI-AOP-1 (#1641) and OI-STRING (#1556). Execution requires separate approval. For OI-AOP-1, build on AOP-COUNT-1 and investigate what physically justified condition distinguishes quantum non-additivity from classical incomplete access. Keep the E3-VOL interpretation open. … Use separate branches, obtain independent plan acceptance … Do not introduce new physical premises or modify manuscripts." Where it is recorded: when this file was drafted, the comments on #1641 ran up to 7258820586 (2026-11-29) and did not include it. §A.45 rule 3 requires the Authorization entry to link the owner's recorded comment, so the coordinating session records it on #1641 before any push (finding E-1, section 7).
- **What this file is.** It is the evidence that PLAN.md (same directory) rests on: what AOP-COUNT-1 reports and where it is held, how each dependence on it is classified, the OI-side inputs at the pin, the E3 and E3-VOL status, the literature records, and the evidence at the pin for each candidate condition. It makes no argument, performs no computation, classifies no candidate by verdict and proposes no manuscript text.
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102` (2026-11-30). This is the drafting snapshot `D`. Line numbers refer to the pin unless another commit is named.
- **Method.** Read-only reading of git objects (`git show <ref>:<path>`) and of GitHub Issues and pull requests through the REST API. Ancestry was checked with the REST compare endpoint, because the local store is shallow. Bibliographic records were confirmed through the arXiv API and Crossref.
- **Register.** This file introduces no physical postulate and adopts no premise.
- **Writer.** No designated writer is recorded for AOP-QDIST-1. The exclusive designation in #1641 comment 7258820586 covers AOP-COUNT-1 only. Under §A.45 rule 3, execution needs a recorded owner designation for this unit.

## Goal link (§A.47)

- **Item served.** #1641 (OI-AOP-1). Its planning block reads "Tier: High (proposed)". A proposed tier is not an owner ranking under §A.45 and §A.47. The work also serves #1169 (Foundational, owner-ranked), Gate B, whose candidate categories are Coh-1, Prep-1, Meas-1 and Comp-1, and #914 rows 5 (K2), 7 (Kₙ), 8 and 9.
- **What the planned work would decide for it.** It would decide whether some condition on a fixed list is physically justified and separates finite quantum systems from classical systems with incomplete access, among the systems whose effective state counts are non-additive. It would also decide whether each such condition holds for the native substratum as stated, or is a relocation of a quantum axiom. This link names no expected outcome and is not revised once results are in.

***

## 1. AOP-COUNT-1: its report and where it is held

**Where it is held.** The unit is on branch `research/aop-count-1641-20261129` at `cf6b2a0c3c8e31d0a1a0a17b17e8abd9c0c1044d` (2026-11-29). Draft PR #1642 is open and unmerged. Compared with `main` through the REST compare endpoint, the branch has diverged, so the unit is **not on `main`**. Its files are `verification/audits/foundations/aop-count-1641-20261129/PLAN.md` and `REPORT.md`. Its source snapshot is `feca0cd4368d8845ea9570f77844df19098b81d8`, which is on `main`. Its writer is the investigator designated in #1641 comment 7258820586, who is its exclusive author. AOP-QDIST-1 writes nothing to that branch or to those files.

**Review history (PR #1642 comments).**
- The plan received REVISE at `458073203151777b7f7e4f347f7184820e0fffd0` (7259312167).
- The plan received ACCEPT at `d65f79c4602ad4fae894f5c4d9237fe4ff72e24f`, plan blob `c1e1e13fd6c2d4ca916a5e62d052fbc88259b660` (7259349893).
- The report received ACCEPT at `cf6b2a0c`, report blob `e4e0d0c1d321d9a460dd26a10544e80e3d7267ee` (7259430829), with one wording nit: the hidden sender command may be correlated with the chosen preparation even when the decoder cannot see it.

All three reviews are recorded by the investigator as reviews by a separate read-only reviewer. None has been verified on `main`.

**Reported result, stated accurately.** The scope is paper argument, at declared finite interfaces with stipulated mechanisms. Throughout, $N_R=\exp H(R_m)$, $N_I=\exp I(L;R_m)$, $D_M$ is the maximal perfectly distinguishable subset, and $Q(U)=\exp S_{\rm vN}(\rho_U)$. Natural logarithms are used.

- **C1 (fully readable register).** With uniform preparations, $D_M=N_R=N_I=k$. The count is ordinary additive cardinality.
- **C2 (one fixed incomplete readout).** The model has a visible bit and a spectator bit, with preparations $a=(0,0)$, $b=(1,0)$ and $c=(0,1)$, identity evolution and a visible-only readout. Within it, the count $N_R$ is
  - $1$ on singletons;
  - additive on the distinguishable pair $\{a,b\}$, where it is $2$;
  - non-additive on the disjoint singletons $\{a\}$ and $\{c\}$, which share a record: $N_R(\{a,c\})=1<1+1$;
  - $3/2^{2/3}\approx1.890$ on the triple $\{a,b,c\}$, while $D_M$ stays at $2$.

  The nested pair-and-triple values coincide with AoP's qubit values for $\{z^+,z^-\}$ and $\{z^+,z^-,x^+\}$.
- **C3 (noisy classical readout).** All three record laws are distinct, and the effective input count $N_I$ still falls when a preparation is added. So the fall survives passing to operational-equivalence classes.
- **C4 (quantum benchmark).** It reproduces AoP Eq. (2) and the §7 values. It states Holevo bounds and $D_M$ for the quantum menu (all finite-outcome qubit POVMs).
- **C5 (repeated and joint records).** A second identical read adds no label information. Under a joint readout, independent and shared preparations give $4$ and $2$.
- **Negative result.** The report states: "These are conditional examples and a counterexample to an implication from count non-additivity alone to nonclassical event probability." Non-additive effective counts therefore arise in classical systems with incomplete access, in a model with a single ordinary probability space. AoP's §§4–5 contextuality and continuous-region premises are not tested.
- **Physical source.** The first unsourced physical input of the selected OI source (Substratum Proposition 24.5) is "a physically selectable loader for the stipulated $(v,s)$ configurations under one apparatus and resource contract".
- **What it does not establish.** No continuous-region quantification. No characterization of which condition would make a count quantum-specific: the plan's §2 states that this "would require an operational constraint that rules out the classical control and a native derivation of that constraint". AOP-QDIST-1 takes up that question.

## 2. Classification of every dependence (§A.42 item 8)

Each reference is classified by the claim it would be attached to in AOP-QDIST-1.

| Ref | Content | Location | Use in AOP-QDIST-1 | Class | Handling |
|---|---|---|---|---|---|
| R1 | AOP-COUNT-1 REPORT result (non-additive counts in classical incomplete access; the negative implication) | `cf6b2a0c`, off `main` | Background statement motivating the question. Named premise **P-COUNT** at statement level | **Support off `main`** if any conclusion used it as support | Statement-level reuse, named conditional (PLAN §2). No verdict of AOP-QDIST-1 rests on P-COUNT. Controls K1 and K2 have known answers that follow from elementary Shannon identities, independently of P-COUNT. If AOP-COUNT-1 lands first, R1 is reclassified as support on `main` after a blob comparison with `e4e0d0c1` |
| R2 | AOP-COUNT-1 PLAN notation ($K_m$, $D_M$, $N_R$, $N_I$, $Q$) | `d65f79c4`, off `main` | Notation only | **Provenance** | PLAN.md restates each definition in full. No claim uses the cited text |
| R3 | AOP-COUNT-1 "first unsourced input" (the loader) | `cf6b2a0c`, off `main` | Context for native status of candidate C-A | **Provenance** | Native status is read from records on `main` (Substratum Prop. 24.5, the endpoint ledger), not from R3 |
| R4 | PR #1642 review comments | GitHub comments | History of R1 | **Provenance** | None |
| R5 | AOP-COUNT-1's own off-`main` citations: geometry report `fa6eac76` and epistemic report `8ca39a0f` (both diverged from `main`) | off `main` | Not used | **Provenance** (transitive) | They would become a transitive gap only if R1 were used as support, which PLAN §2 excludes |
| R6 | E3-VOL plan and evidence | `20857efd`, branch `research/e3-vol-1245-20261130`, a descendant of `main` and not on it | Labels R-C, R-E, R-E′, R-I, R-M for the readings of E3 | **Provenance** | The readings are named only to keep each one open. The deferral is the owner's decision (#1245 comment 7272956920, quoted in section 4). The E3-VOL marker itself is on `main` (REPORT-r5) |
| R7 | #914 rows 5, 7, 8, 9 | Issue (planning record, §A.45 rule 1) | Locating obligations | **Provenance** for status. Status is read from its sources | Status sources: ROADMAP at `3a73cf64` (ancestor of `main`) RM:1011–1019 and RM:1071–1082, and the kernel modules `EqvK2MaxCone`, `FrozenSourcing` on `main` |
| R8 | #1169 Gate B categories | Issue | Mapping targets | **Provenance** | No status is drawn from the Issue |
| R9 | Main, Substratum, GeneralCarrier, RankGapTheory, DiagonalTheory, FrozenSourcing, REPORT-r5, h-bd-derive REPORT | `main` at the pin | Status at the pin of candidates and controls | **Support on `main`** | Cited by path and line at the pin |

## 3. OI-side inputs at the pin

- **Main:48, Lemma 1.** "The finite-capacity clause of the observer definition makes the visible configuration space $\mathcal{C}_V$ finite." A physical cell volume or boundary-mode count "requires a separate physical cutoff or counting hypothesis".
- **Main:62, Remark.** "The two axioms and the Definition leave the cardinality of the total configuration space open." A1 is retired, so no candidate or control may assume a finite total carrier. A classical incomplete-access model may have a hidden sector of any cardinality.
- **Main:364.** The finite intervention side is "a characterization rather than a derivation", with "complex matrix kinematics taken as given". The route is "a classification conditional on the five completion conditions, not an independent derivation". "The purification, continuous-transitivity, and tomographic-locality axioms of the cited reconstructions are hypotheses of their continuum endpoint, which the classical-dimension obstruction places beyond any fixed finite carrier".
- **Main:574, the five completion conditions.**
  - The conditions: (i) valid probabilities, (ii) trivial-ancilla consistency, (iii) inert spectators, (iv) full reversible control, (v) iterated composition.
  - Kernel witnesses: `exactAll_iff_physical_general` and `oi_alone_not_qm` (GeneralCarrier.lean), `physical_of_exactAll` (PhysicalCharacterization.lean), and `five_way_minimality` (RankGapTheory.lean:702).
  - Further statements at the same line: "What no fixed finite carrier can do is reproduce the entire exact continuum operational theory of even a qubit". Local tomography and all-level purification "are sufficient reconstruction routes only after their hypotheses are actually established for that completion".
- **The classical cell of the five-way minimality.**
  - `five_way_minimality` names `diagTheory` (DiagonalTheory.lean:246), a diagonal-preserving theory on `Fin 2`, as the theory that satisfies (i), (ii), (iii) and (v), realizes the sealed OI core, and fails (iv) (RankGapTheory.lean, docstring of `five_way_minimality`).
  - The per-condition witnesses are `diag_validity`, `diag_inert`, `diag_iteratedAncillaClosure` and `diag_systemToLevelOne`, and `oi_alone_not_qm` uses `diag_not_exactAll`.
  - This is a kernel-checked classical theory within the complex-matrix setting.
- **The stated access (#914 rows 8, 9).** `permTheory_phase_ceiling` (FrozenSourcing.lean:106) shows that the theory the stated access generates has no quarter phase. `permTheory_dense_ceiling` (:187) shows it has no dense unitary control. `frozen_sourcing_verdict` (:318) is the third witness. #914 classifies rows 8 and 9 as "I" (settled independent; kernel negative for the present architecture).
- **Main:582.** Context-independent implementation "is implementation-fixedness of labelled instruments, not Spekkens noncontextuality, which concerns operationally equivalent procedures and is not claimed." Main:496 and :364 place the Leggett–Garg reproduction in the intervention dilation.
- **#914 row 5 (K2).** Status O (conditional theorem `pairCone_eq_Q3_of_drive_maxCone`, EqvK2MaxCone.lean:153). RM:1011–1019 at `3a73cf64` says: "Local tomography, the physical state/test identification and cone realization, the sources of compatible local actions, composition beyond two tokens, … remain open." #914 §4 states the question for rows 7 and 5: "A subsystem principle lifting `d = 3` to every carrier; local tomography for pairs."
- **#914 row 7 (Kₙ).** Status O. RM:1071–1082: "No current theorem supplies the lift". Kₙ "may be discharged either by K2 plus a suitable subsystem or subspace principle … or by another carrier-general construction."
- **#914 row 17b.** "Exact qubit theory on one fixed finite carrier", refuted (Pp), M:560.
- **#914 row 18 (H-∞).** Continuum completion, O.
- **#1169 Gate B.** Coh-1, Dyn-1, Prep-1, Meas-1 and Comp-1 are "candidate requirement names, not established native OI properties". "If an extension posits Hilbert space, unitaries, or the Born rule outright, label the result a reconstruction/embedding with limited explanatory value".
- **Substratum:348, Proposition 24.5** (passive record fibres and state identification), on `main`.

## 4. E3 and E3-VOL at the pin

- **Text of E3.** E3 is stated at `papers/Substratum.md:82`: "The entropy of any bounded region is finite and scales as the area of its boundary". It is cited to Bousso (2002) and to Bao, Carroll and Singh (2017).
- **The E3-VOL marker (on `main`).** The marker is `verification/programmes/gravity/h-bd-1245-20261125/REPORT-r5.md:203–207`. It records the cardinality reading at Sub:268(i), ch18:178 and GR:589, and the entropy reading at appendix-c:106. It records Main:226 (cited as Main:224 at its pin), which equates a count of positions with the cardinality of the configuration space. It classifies E3-VOL as "an existing cross-corpus inconsistency".
- **The deferral.** Owner `amaybaum`, #1245 comment 7272956920, 2026-11-30T08:28:44Z: "Keep E3-VOL deferred." The h-bd-derive REPORT on `main` records its GAP as "conditional on the E3 cardinality reading", and records that E3-VOL "stays deferred".
- **The readings (named in the E3-VOL plan, off `main`, provenance only).**
  - R-C: a cap on configurations or on dimension.
  - R-E: the entropy of a named law.
  - R-E′: the number of "effectively distinguishable" states. "appendix-c:106 uses the term without a definition".
  - R-I: a correlation bound.
  - R-M: the boundary mode count.
  - N: no reading is sufficient.

  The owner question Q-E3 is unanswered.
- **Where state counting in this unit touches E3.**
  - $D_M$ is a candidate operational sense of "distinguishable states" and so is adjacent to R-E′.
  - $N_R$ and $N_I$ are entropies of named laws and so are adjacent to R-E.
  - Cardinality of the underlying carrier is adjacent to R-C.
  - Candidate C-B, a finite count on finite continuous regions, has the form of a finiteness-of-region statement.

  None of these adjacencies is an identification. PLAN §6 keeps each one an open input.

## 5. Literature records (confirmed; leads, not adopted premises)

| Source | Record confirmed | Use |
|---|---|---|
| G. Carcassi, C. A. Aidala, "How Quantum Mechanics Requires Non-Additive Measures", *Entropy* **25**(12), 1670 (2023-12-18), DOI 10.3390/e25121670; arXiv:2311.01951v1 | Crossref and arXiv | Primary. Abstract: "requiring that state quantification is finite for finite continuous regions and that each state counts as one already implies non-additivity, which in turn implies the failure of classical theory" (candidate C-B) |
| G. Carcassi, T. Thrien, C. A. Aidala, "Reverse Physics for Quantum Mechanics", arXiv:2608.27543v2 (updated 2026-09-20) | arXiv | Follow-up source named in #1641 comment 7258647005. AOP-COUNT-1 could not retrieve it. Abstract: "The ensemble space, rather than the pure-state space, distinguishes classical from quantum systems"; "The Born rule is an additional assumption linking orthogonality, mutual exclusivity and information entropy" (candidate C-C). Unrefereed; its theorem hypotheses are to be read before reliance |
| G. Carcassi, C. A. Aidala, "Non-additive measures for quantum probability?", arXiv:2507.11735v1, IPMU2024 short papers, DOI 10.5281/zenodo.15149423 | arXiv | Background on the non-additive "quantum measure" and open characterization problems |
| G. Carcassi, M. Landini, C. A. Aidala, "Classical mechanics as the high-entropy limit of quantum mechanics", *Phys. Scr.* **101**, 065105 (2026), DOI 10.1088/1402-4896/ae3a20; arXiv:2411.00972 | Crossref and arXiv | Background for C-B and C-C (relation of the classical count to the quantum count) |
| G. Carcassi, F. Calderón, C. A. Aidala, "The unphysicality of Hilbert spaces", *Quantum Stud.: Math. Found.* **12**, 13 (2025); arXiv:2308.06669; and the criticism N. A. Lemos, *Found. Phys.* **55**, 46 (2025); arXiv:2501.03294 | arXiv | Out of scope (#1641 comment 7258647005 keeps the Hilbert-space critique separate). Listed so that it is not imported silently |
| L. Hardy, "Quantum theory from five reasonable axioms", arXiv:quant-ph/0101012 | arXiv | C-F (continuity axiom) and C-E (composition). Hardy records that dropping "continuous" from the fifth axiom yields classical probability theory; to be confirmed against the text at execution |
| G. Chiribella, G. M. D'Ariano, P. Perinotti, *Phys. Rev. A* **84**, 012311 (2011); arXiv:1011.6451 | arXiv | C-D2 (purification) |
| L. Masanes, M. P. Müller, *New J. Phys.* **13**, 063001 (2011); arXiv:1004.1483 | arXiv | C-E, C-F |
| J. Barrett, "Information processing in generalized probabilistic theories", *Phys. Rev. A* **75**, 032304 (2007); arXiv:quant-ph/0508211 | Crossref and arXiv | C-E (local tomography in classical and quantum theories) |
| R. W. Spekkens, "Contextuality for preparations, transformations, and unsharp measurements", *Phys. Rev. A* **71**, 052108 (2005); arXiv:quant-ph/0406166 | Crossref and arXiv | Diagnostic D-NC; qubit preparation contextuality |
| R. W. Spekkens, "In defense of the epistemic view of quantum states: a toy theory", *Phys. Rev. A* **75**, 032110 (2007); arXiv:quant-ph/0401052 | arXiv | Control K3 (a classical incomplete-access theory with a knowledge-balance restriction) |
| D. Schmid, J. H. Selby, E. Wolfe, R. Kunjwal, R. W. Spekkens, *PRX Quantum* **2**, 010331 (2021); arXiv:1911.10386 | arXiv | D-NC (noncontextuality as simplex-embeddability); control A-2 |
| J. H. Selby, D. Schmid, E. Wolfe, A. B. Sainz, R. Kunjwal, R. W. Spekkens, "Accessible fragments of generalized probabilistic theories, cone equivalence, and applications to witnessing nonclassicality", *Phys. Rev. A* **107**, 062203 (2023); arXiv:2112.04521 | arXiv | D-NC on accessible fragments of a classical theory |
| M. F. Pusey, J. Barrett, T. Rudolph, *Nature Phys.* **8**, 475 (2012); arXiv:1111.3328 | Crossref and arXiv | C-D1 |
| J. Barrett, E. G. Cavalcanti, R. Lal, O. J. E. Maroney, *Phys. Rev. Lett.* **112**, 250403 (2014); arXiv:1310.8302 | arXiv | C-D1 (no maximally ψ-epistemic model for $d\ge3$) |
| N. Harrigan, R. W. Spekkens, *Found. Phys.* **40**, 125 (2010); arXiv:0706.2661; M. S. Leifer, *Quanta* **3**, 67 (2014); arXiv:1409.1570 | arXiv | Framework for C-D1 (ontological models; ψ-epistemic and ψ-ontic) |
| G. Carcassi, A. Oldofredi, C. A. Aidala, *Found. Phys.* **54**, 14 (2024); arXiv:2201.11842 | arXiv | AoP's position on ψ-ontic models; context for C-D1 |
| A. Montina, *Phys. Rev. A* **77**, 022104 (2008); arXiv:0711.4770 | arXiv | Context for the finite-carrier scope of C-D1 and C-F (ontological Markovian models need at least $2N-2$ continuous variables) |
| M. D. Mazurek, M. F. Pusey, R. Kunjwal, K. J. Resch, R. W. Spekkens, *Nat. Commun.* **7**, 11780 (2016) | Crossref | The observational status of D-NC (experimental violation of a noncontextuality inequality) |
| E. G. Beltrametti, S. Bugajski, "A classical extension of quantum mechanics", *J. Phys. A* **28**, 3329 (1995); J. S. Bell, *Rev. Mod. Phys.* **38**, 447 (1966); S. Kochen, E. P. Specker, *J. Math. Mech.* **17**, 59 (1967) | Crossref | The scope of class K-IA (finding E-7): classical ontological models with an unrestricted ontic space that reproduce finite quantum statistics (all of finite-$d$ QM in the first; qubit projective measurements in the other two) |
| A. S. Holevo (1973), as cited in AOP-COUNT-1 | Not re-checked | C-J |

## 6. Candidate conditions: evidence at the pin

The table records evidence only. The provisional reading is this review's reading at the pin. It is not a verdict, and PLAN §4 re-decides every candidate under the frozen rule. "Q" stands for finite-dimensional quantum systems under the comparator. "K-IA" stands for classical systems with incomplete access whose effective count is non-additive. "N" stands for the native substratum as stated at the pin.

| ID | Condition | Q at the pin | K-IA at the pin | N at the pin | Restatement risk | Provisional reading |
|---|---|---|---|---|---|---|
| C-A | AoP count properties: unit singleton count, additivity on jointly distinguishable families, failure of unrestricted additivity, uniform-set decrease | Holds (AoP Eq. 2, §7) | Holds in a deterministic incomplete readout (elementary; P-COUNT C2) | Conditional at the Prop. 24.5 interface with a stipulated loader (P-COUNT) | None | Does not distinguish; decided by K1 |
| C-J | Information gap: effective input information strictly below the count | Holds for non-orthogonal ensembles (Holevo) | Holds for a noisy readout (elementary; P-COUNT C3) | Not traced | None | Does not distinguish; decided by K2 |
| C-B | Finite count on finite continuous regions of pure states, with unit singleton count (AoP §5) | To verify from §5 | Finite K-IA: no continuous region. Classical continuum: AoP's own contrast | Finite carriers have no continuum of pure preparations; continuum completion open (#914 row 18). Adjacent to E3 | It may presuppose a continuum of pure states, a feature of quantum kinematics | Open |
| C-C | Ensemble-space structure: non-simplex ensemble space, non-unique decomposition of mixtures (Reverse Physics v2) | Holds (Bloch ball) | Spekkens (2007) lists non-unique decomposition among the features the toy theory reproduces; to confirm, and to fix whether AoP's ensemble space is operational or ontic | Not characterized on `main` | Depends on AoP's definitions | Open |
| C-D1 | Distinguishability: indistinguishability of pure preparations not accounted for by overlap of underlying distributions (PBR; BCLM) | No maximally ψ-epistemic model for $d\ge3$ (BCLM); no ψ-epistemic model under preparation independence (PBR) | Defined for ontological models of full QM. Its translation to a restricted classical fragment is to be stated | Open. PBR's preparation-independence premise is to be compared with the Bell branch's ontic parameter dependence (Main:574) | Defined relative to QM | Open |
| C-D2 | Purity: purification (CDP 2011) | Holds | Classical probability theory fails it (CDP; to confirm) | Main:364 places it beyond any fixed finite carrier. Native status open | Reconstruction axiom | Open; leans to assumed |
| C-E | Local tomography and composition (Hardy; Barrett; Masanes–Müller) | Holds for complex QM | Classical probability theory also satisfies it (Barrett 2007; to confirm) | K2 open (RM:1011–1019); Main:364 places it beyond a fixed finite carrier | Reconstruction axiom | Does not distinguish (single-system and LT both hold classically); to confirm |
| C-F | Continuous reversibility or full reversible control (Hardy axiom 5; GeneralCarrier (iv)) | Holds (`exactAll_iff_physical_general`) | `diagTheory` fails (iv) and satisfies (i), (ii), (iii), (v) (kernel). A finite classical carrier has finitely many reversible maps. A classical carrier with an infinite hidden sector is not settled by either fact | Fails for the stated access (`permTheory_dense_ceiling`, `permTheory_phase_ceiling`; #914 rows 8, 9 "I") | A reconstruction axiom and a GeneralCarrier condition within kinematics taken as given | Distinguishes but assumed, for finite comparison; open for an infinite hidden carrier |
| C-G | Each of (i), (ii), (iii), (v) alone | Holds | `diagTheory` satisfies each (kernel) | Not traced | Well-formedness and composition | Does not distinguish (kernel) |
| C-FG | (i)–(v) jointly, within complex matrix kinematics | Holds (characterization) | `diagTheory` fails | Fails for the stated access (rows 8, 9) | Kinematics "taken as given" (Main:364, :574) | Distinguishes but assumed |
| D-NC | Diagnostic: the accessible operational fragment admits no generalized-noncontextual model (is not simplex-embeddable) | Fails noncontextuality, qubit included (Spekkens 2005) | Classical theories are noncontextual. For accessible fragments of a classical theory, Selby et al. (2023) is to be read | Not claimed (Main:582); #914 O-CTX blocked on O-INS | Equivalent to the definition of nonclassicality (Schmid et al. 2021) | A diagnostic, not a candidate (PLAN §3) |

Out of scope, with reasons:
- Bell, no-signalling and Tsirelson concern composite systems (#914 row 16).
- Selection of the Born exponent is #914 row 1e (#1059).
- Interference and coherent carriers (Coh-1) and controllable dynamics (Dyn-1) belong to #1169 Gate B units.
- The Hilbert-space critique is kept separate (#1641 comment 7258647005).

## 7. Findings of the evidence review (planning only)

- **E-1. Authorization record.** The owner approval of 2026-11-30 is not yet posted on #1641. §A.45 rule 3 requires the planning block's Authorization entry to link it. The #1641 block still reads "Planning placeholder only".
- **E-2. Tier.** #1641's tier is "High (proposed)". Under §A.47 it is not an owner ranking. The unit is owner-authorized for planning by name, so no displacement reason is needed for planning. Execution needs its own authorization (§A.45 rule 3).
- **E-3. Scalar counts do not carry the distinction.** AOP-COUNT-1 (off `main`) reports equal nested-set count values for a classical incomplete readout and for AoP's qubit example. If that holds, the question cannot be posed on the scalar count, and a distinguishing condition must concern structure beyond it: cross-setting laws, ensemble geometry, transformations or composition. PLAN §3 is organized accordingly.
- **E-4. The finite-comparison assumption.** Several literature separations (Hardy's continuity; finite permutation groups) compare finite-dimensional classical theories with QM. A1 is retired (Main:62), so a classical comparator may carry an infinite hidden sector. Each separation that rests on finiteness of the classical carrier must state that condition. This is recorded as an assumption-watch marker (§A.31).
- **E-5. A circular distinguisher is available and is excluded by rule.** Failure of simplex-embeddability is the definition of operational nonclassicality (Schmid et al. 2021), and violations have been observed (Mazurek et al. 2016). As a condition it would separate quantum from classical by restating the target, so PLAN treats it as diagnostic D-NC and as control A-2.
- **E-6. A transitive gap in AOP-COUNT-1.** AOP-COUNT-1 cites two reports held off `main` (`fa6eac76`, `8ca39a0f`). If R1 were used as support, its landing would carry that gap. PLAN §2 excludes that use.
- **E-7. The scope of "classical incomplete access" is load-bearing.**
  - If the class admits classical ontological models with an ontic space of any cardinality, it contains models that reproduce the operational statistics of finite quantum systems with the ontic state inaccessible. Beltrametti and Bugajski (1995) do so for every finite $d$; Bell (1966) and Kochen and Specker (1967) do so for qubit projective measurements.
  - A1 is retired, so the class cannot be restricted to finite carriers by posit.
  - If the class is read this way, no condition stated on operational statistics alone can fail every member. The separation would then lie in properties of the classical model: finiteness, generalized noncontextuality (D-NC), or ψ-epistemicity with preparation independence (PBR).
  - Whether those models exhibit the count non-additivity of PLAN §1 is to be checked; this review does not assert it.
  - PLAN §8 places this question first, as node 0, and fixes in advance how its answer is used.
- **E-8. A source now retrievable.** Reverse Physics v2 (arXiv:2608.27543) can now be retrieved. Its abstract names the ensemble space as the classical/quantum distinguisher. It enters as candidate C-C at the level of its stated theorems, after its hypotheses are read.

## 8. What this evidence review does not establish

- Any classification verdict. Provisional readings are not verdicts.
- Any property of AOP-COUNT-1 beyond what its report states and its recorded reviews accept. Its result is not on `main`.
- Any reading of E3, or any statement about the count of a physical region.
- That any literature theorem applies to the native substratum. Applicability is a step of the plan.
- Any correctness gain (§A.23). This is consistency-axis planning.
