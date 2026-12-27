# OI-AOP-1 (#1641), unit AOP-QDIST-1: evidence review for the bounded plan (rev3)

## Status

- **Revision.** rev3. It revises rev2, reviewed at `75a96996` (REVISE), which revised rev1 (`d883464cebb1cd1697df000f2d68ec73eefedbe4`) and the evidence review reviewed at `b1910d5ad89b2d324479dc48ad61b88a7771f6cb`. RESPONSE.md (same directory) maps the rev3 changes.
- **Authorization.** Planning only. The record is [#1641 c.7275952467](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7275952467) (`amaybaum`, 2026-11-30T10:41:51Z). The owner's words as quoted there, verbatim:

  > Approved: bounded planning for OI-AOP-1 (#1641) and OI-STRING (#1556). Execution requires separate approval.
  >
  > For OI-AOP-1, build on AOP-COUNT-1 and investigate what physically justified condition distinguishes quantum non-additivity from classical incomplete access. Keep the E3-VOL interpretation open.
  >
  > For OI-STRING, independently assess the existing confinement obstruction and investigate its finite-time extension T_max(r,q). Distinguish native excitations from emergent effective strings.
  >
  > Use separate branches, obtain independent plan acceptance and respect the applicable concurrency limits. Do not introduce new physical premises or modify manuscripts.

  The record scopes the work to "an evidence review and plan, its independent plan review and revisions, on its own research branch", and states that "execution needs a separate owner approval".
- **What this file is.** It is the evidence that PLAN.md (same directory) rests on: what AOP-COUNT-1 reports and where it is held, how each dependence on it is classified, the OI-side inputs at the pin, the E3 and E3-VOL status, the literature records, and the evidence at the pin for each candidate condition. It makes no argument, performs no computation, classifies no candidate by verdict and proposes no manuscript text.
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102` (2026-11-30). This is the drafting snapshot `D`. Line numbers refer to the pin unless another commit is named.
- **Method.** Read-only reading of git objects (`git show <ref>:<path>`) and of GitHub Issues and pull requests through the REST API. Ancestry was checked with the REST compare endpoint, because the local store is shallow. Bibliographic records were confirmed through the arXiv API and Crossref.
- **Register.** This file introduces no physical postulate and adopts no premise.
- **Writer.** A planning writer is recorded in c.7275952467: "Writer: Claude", scoped to planning. Execution needs a separate owner approval that confirms or designates the execution writer. Several sessions may answer to that name, so the request should identify the session (§A.45 rule 3). The exclusive designation in #1641 comment 7258820586 covers AOP-COUNT-1 only.

## Goal link (§A.47)

- **Item served.** #1641 (OI-AOP-1). Its planning block reads "Tier: High (proposed)". A proposed tier is not an owner ranking under §A.45 and §A.47.
- **#1169 (Foundational, owner-ranked), Gate B.** Gate B has five candidate categories: Coh-1, Dyn-1, Prep-1, Meas-1 and Comp-1. The work bears on:
  - Prep-1, Meas-1 and Comp-1;
  - Dyn-1, only through C-F.

  It does not address Coh-1.
- **#914.** The work also serves rows 5 (K2), 7 (Kₙ), 8 and 9.
- **What the planned work would decide for it.** It would decide whether some condition on a fixed list, operational or model-level, is physically justified and separates finite quantum systems from classical systems with incomplete access, among the systems whose effective state counts are non-additive. It would also decide whether each such condition is a relocation of a quantum axiom. It would read, from records on `main`, whether each condition holds for the native substratum as stated. This link names no expected outcome and is not revised once results are in.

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
| R10 | Owner planning record #1641 c.7275952467 | GitHub comment | Authorization and planning writer | **Provenance** (authorization record, quoted with author and time, §A.42 item 7) | Execution approval is a separate record |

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
  - This is a kernel-checked diagonal-preserving theory. Reading it as classical on its available preparations is a paper reading, not a kernel result (PLAN §5, K4).
  - `readout_avail` makes the level-$n$ ancilla readout available. PLAN K4 uses it for a non-additive interface, as a paper derivation.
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
| L. Hardy, "Quantum theory from five reasonable axioms", arXiv:quant-ph/0101012 | arXiv | C-F (continuity axiom), C-E (composition) and control A-4 (subspace axiom). Hardy records that dropping "continuous" from the fifth axiom yields classical probability theory; to be confirmed against the text at execution |
| G. Chiribella, G. M. D'Ariano, P. Perinotti, *Phys. Rev. A* **84**, 012311 (2011); arXiv:1011.6451 | arXiv | C-D2 (purification); control A-5 (Postulate 1 with the authors' motivating principle from the Introduction of v3: purification "expresses a law of conservation of information, stating that at least in principle, irreversibility can always be reduced to the lack of control over an environment"; confirmed against the text) |
| L. Masanes, M. P. Müller, *New J. Phys.* **13**, 063001 (2011); arXiv:1004.1483 | arXiv | C-E, C-F and control A-3 ("all measurements allowed") |
| J. Barrett, "Information processing in generalized probabilistic theories", *Phys. Rev. A* **75**, 032304 (2007); arXiv:quant-ph/0508211 | Crossref and arXiv | C-E (local tomography in classical and quantum theories) |
| R. W. Spekkens, "Contextuality for preparations, transformations, and unsharp measurements", *Phys. Rev. A* **71**, 052108 (2005); arXiv:quant-ph/0406166 | Crossref and arXiv | M-GNC (qubit preparation contextuality on a finite preparation set) |
| R. W. Spekkens, "In defense of the epistemic view of quantum states: a toy theory", *Phys. Rev. A* **75**, 032110 (2007); arXiv:quant-ph/0401052 | arXiv | Control K3 (a classical incomplete-access theory with a knowledge-balance restriction) |
| L. Disilvestro, D. Markham, "Quantum protocols within Spekkens' toy model", *Phys. Rev. A* **95**, 052324 (2017); arXiv:1608.09012; cited for purification in the toy theory by H. Barnum, C. M. Lee, C. M. Scandolo, J. H. Selby, "Ruling out higher-order interference from purity principles", *Entropy* **19**, 253 (2017); arXiv:1704.05106 | arXiv | K3 and C-D2: Theorem 1 proves that purifications exist in the toy theory, and the text preceding it states their equivalence up to permutations of the reference systems (confirmed against arXiv:1608.09012v2) |
| R. W. Spekkens, "The ontological identity of empirical indiscernibles: Leibniz's methodological principle and its significance in the work of Einstein", arXiv:1909.04628 (2019) | arXiv | M-GNC: the stated Leibniz justification, assessed under J2 route (c) |
| D. Schmid, J. H. Selby, E. Wolfe, R. Kunjwal, R. W. Spekkens, *PRX Quantum* **2**, 010331 (2021); arXiv:1911.10386 | arXiv | M-GNC (noncontextuality is equivalent to simplex-embeddability; the equivalence is a theorem, and the proposal to treat it as the definition of classicality is not) |
| J. H. Selby, D. Schmid, E. Wolfe, A. B. Sainz, R. Kunjwal, R. W. Spekkens, "Accessible fragments of generalized probabilistic theories, cone equivalence, and applications to witnessing nonclassicality", *Phys. Rev. A* **107**, 062203 (2023); arXiv:2112.04521 | arXiv | M-GNC and C-C on accessible fragments of a classical theory |
| M. F. Pusey, J. Barrett, T. Rudolph, *Nature Phys.* **8**, 475 (2012); arXiv:1111.3328 | Crossref and arXiv | C-D1 |
| J. Barrett, E. G. Cavalcanti, R. Lal, O. J. E. Maroney, *Phys. Rev. Lett.* **112**, 250403 (2014); arXiv:1310.8302 | arXiv | C-D1 (no maximally ψ-epistemic model for $d\ge3$) |
| N. Harrigan, R. W. Spekkens, *Found. Phys.* **40**, 125 (2010); arXiv:0706.2661; M. S. Leifer, *Quanta* **3**, 67 (2014); arXiv:1409.1570 | arXiv | Framework for C-D1 and M-PI (ontological models; ψ-epistemic and ψ-ontic). Harrigan and Spekkens treat the Beltrametti–Bugajski model as ψ-complete. The Kochen–Specker qubit model is maximally ψ-epistemic for projective measurements (Leifer and Maroney 2013) |
| M. S. Leifer, O. J. E. Maroney, "Maximally epistemic interpretations of the quantum state and contextuality", *Phys. Rev. Lett.* **110**, 120401 (2013); arXiv:1208.5132 | arXiv | Nesting of M-GNC, C-D1 and M-KS: for models of quantum statistics, preparation noncontextual implies maximally ψ-epistemic, which implies Kochen–Specker noncontextual |
| S. Ray, A. Chaturvedi, D. Saha, "No-go theorem for maximally ψ-epistemic models using two pure states of a qubit", arXiv:2509.10437v2; journal reference on the arXiv record: *Phys. Rev. A* **114**, 052213 (2026) | arXiv | C-D1 qubit exception: no maximally ψ-epistemic qubit model for non-projective measurements on two pure states. Recorded only; the $d\ge3$ restriction is kept |
| G. Carcassi, A. Oldofredi, C. A. Aidala, *Found. Phys.* **54**, 14 (2024); arXiv:2201.11842 | arXiv | AoP's position on ψ-ontic models; context for C-D1 |
| A. Montina, *Phys. Rev. A* **77**, 022104 (2008); arXiv:0711.4770; L. Hardy, "Quantum ontological excess baggage", *Stud. Hist. Phil. Mod. Phys.* **35**, 267 (2004), DOI 10.1016/j.shpsb.2003.12.001 | arXiv; Crossref | M-FIN (ontological models of the full continuum menu need infinitely many ontic states, Hardy; Markovian ontological models need at least $2N-2$ continuous variables, Montina) |
| M. D. Mazurek, M. F. Pusey, R. Kunjwal, K. J. Resch, R. W. Spekkens, *Nat. Commun.* **7**, 11780 (2016) | Crossref | M-GNC: the observational status of noncontextuality (experimental violation of a noncontextuality inequality) |
| A. J. Leggett, A. Garg, "Quantum mechanics versus macroscopic realism: Is the flux there when nobody looks?", *Phys. Rev. Lett.* **54**, 857 (1985) | Crossref | M-LG |
| E. G. Beltrametti, S. Bugajski, "A classical extension of quantum mechanics", *J. Phys. A* **28**, 3329 (1995); read through G. Bacciagaluppi, arXiv:quant-ph/0403055, and P. Busch, arXiv:quant-ph/0401027; J. S. Bell, *Rev. Mod. Phys.* **38**, 447 (1966); S. Kochen, E. P. Specker, *J. Math. Mech.* **17**, 59 (1967) | Crossref; arXiv | Node 0 (finding E-7). Beltrametti–Bugajski is a prepare-and-measure classical extension: ψ-complete, with observables as fuzzy response functions on the pure-state space, and preparation contextual. Composites are modelled on the joint pure-state space, not on a product. Bell and Kochen–Specker give qubit models for projective measurements, and Kochen–Specker gives the theorem for $d\ge3$ (M-KS) |
| A. S. Holevo (1973), as cited in AOP-COUNT-1 | Not re-checked | C-J |

## 6. Candidate conditions: evidence at the pin

The table records evidence only. The provisional reading is this review's reading at the pin. It is not a verdict, and PLAN §4 re-decides every candidate under the frozen rule.

Key:
- "Q" stands for finite-dimensional quantum systems under the comparator.
- "K-IA" stands for classical systems with incomplete access whose effective count is non-additive.
- "N" stands for the native substratum as stated at the pin.
- Polarity O means quantum satisfies the condition and classical fails it.
- Polarity ML means the condition, imposed on classical models, excludes the quantum statistics but keeps the classical controls.
- The menu (F finite, Cont continuum) is the one frozen in PLAN §3.

| ID | Pol. | Condition | Menu | Q at the pin | K-IA at the pin | N at the pin | Restatement risk | Provisional reading |
|---|---|---|---|---|---|---|---|---|
| C-A | O | AoP count properties: unit singleton count, additivity on jointly distinguishable families, failure of unrestricted additivity, and a decrease of the uniform-set count from a nested pair to a triple | F | Holds (AoP Eq. 2, §7) | Holds in a deterministic incomplete readout (elementary; P-COUNT C2 for priority) | To be read from Substratum Proposition 24.5 on `main` (passive record fibres, preparation support assumed) | None | Does not distinguish; decided by K1 |
| C-J | O | Information gap: effective input information strictly below the count | F | Holds for non-orthogonal ensembles (Holevo) | Holds for a noisy readout (elementary; P-COUNT C3 for priority) | Not traced | None | Does not distinguish; decided by K2 |
| C-B | O | Finite count on finite continuous regions of pure states, with unit singleton count (AoP §5) | Cont | To verify from §5 | Finite K-IA: no continuous region. Classical continuum: AoP's own contrast. Node 0 model: to be checked | Finite carriers have no continuum of pure preparations; continuum completion open (#914 row 18). Adjacent to E3 | It may presuppose a continuum of pure states, a feature of quantum kinematics | Open |
| C-C | O | Ensemble-space structure: non-simplex ensemble space, non-unique decomposition of mixtures (Reverse Physics v2) | Cont | Holds (Bloch ball) | Spekkens (2007) lists non-unique decomposition among the features the toy theory reproduces; to confirm, and to fix whether AoP's ensemble space is operational or ontic | Not characterized on `main` | Depends on AoP's definitions | Open |
| C-D1 | ML | Maximal ψ-epistemicity, stated for $d\ge3$ | Cont, $d\ge3$ | No maximally ψ-epistemic model for $d\ge3$ (BCLM). Qubit exception: the Kochen–Specker qubit model is maximally ψ-epistemic for projective measurements (Leifer and Maroney 2013); for non-projective measurements, a qubit no-go (Ray, Chaturvedi and Saha) | K1–K4: whether their indistinguishabilities are explained by ontic overlap needs the translation step (in K1 the indistinguishable $a$ and $c$ are distinct ontic points) | Open | Defined relative to QM | Open |
| C-D2 | O | Purity: purification (CDP 2011) | Cont, composites under the OQ-1 branch | Holds | Classical probability theory fails it (CDP; to confirm). Spekkens' toy theory (K3) satisfies it (Disilvestro and Markham 2017, Theorem 1, confirmed), and K3 has a non-additive count under a fixed readout (PLAN §5) | Main:364 places it beyond any fixed finite carrier. Native status open | Reconstruction axiom | Leans to does not distinguish, through K3; to confirm |
| C-E | O | Local tomography and composition (Hardy; Barrett; Masanes–Müller) | Cont, composites under the OQ-1 branch | Holds for complex QM | Classical probability theory also satisfies it (Barrett 2007; to confirm) | K2 open (RM:1011–1019); Main:364 places it beyond a fixed finite carrier | Reconstruction axiom | Does not distinguish (single-system and LT both hold classically); to confirm |
| C-F | O | Continuous reversibility or full reversible control (Hardy axiom 5; GeneralCarrier (iv)) | Cont | Holds (`exactAll_iff_physical_general`) | `diagTheory` fails (iv) and satisfies (i), (ii), (iii), (v) (kernel). A finite classical carrier has finitely many reversible maps. A Beltrametti–Bugajski-type model represents unitaries as measurable bijections of its ontic space | Fails for the stated access (`permTheory_dense_ceiling`, `permTheory_phase_ceiling`; #914 rows 8, 9 "I") | A reconstruction axiom and a GeneralCarrier condition within kinematics taken as given | Assumed if the classical carrier is finite (M-FIN's restriction); does not distinguish on K-IA if node 0 is YES |
| C-G | O | Each of (i), (ii), (iii), (v) alone | Cont | Holds | `diagTheory` satisfies each (kernel). Its non-additive interface is a paper derivation (PLAN K4) | Not traced | Well-formedness and composition | Does not distinguish (kernel plus K4 interface) |
| C-FG | O | (i)–(v) jointly, within complex matrix kinematics | Cont | Holds (characterization) | `diagTheory` fails | Fails for the stated access (rows 8, 9) | Kinematics "taken as given" (Main:364, :574) | Assumed if the classical carrier is finite; on K-IA, as for C-F at the single-system levels |
| M-FIN | ML | Bounded (finite) ontic carrier | Cont | No finite ontological model of the full qubit menu (Hardy 2004; Montina 2008); on `main`, the classical-dimension obstruction (Main:574) | K1–K4 are finite | Total cardinality open (Main:62); A1 retired. Adjacent to E3 (R-C) | None in the quantum sense. J2 support at the pin is absent. A1 implies M-FIN but not conversely, and no route amounting to positing a finite carrier may supply Q3 (PLAN §3) | Open (Q3); at most assumed, or open at "owner" |
| M-GNC | ML | Generalized noncontextuality for preparations and measurements | F | No noncontextual model (Spekkens 2005); observed violation (Mazurek et al. 2016) | K3 noncontextual by construction. K1, K2 and K4 to be checked, using Selby et al. 2023 for accessible fragments | Not claimed (Main:582); #914 O-CTX blocked on O-INS | J1 passes; J2 route (c) through Leibniz's principle (Spekkens 2019) to be assessed | Open |
| M-KS | ML | Kochen–Specker noncontextuality, $d\ge3$ | F, $d\ge3$ | No KS-noncontextual model for $d\ge3$ (Kochen and Specker 1967). Qubit exception: Bell 1966; Kochen and Specker 1967 | K1–K4 to be checked (each deterministic readout model is a candidate) | Main:582: in the constructed realization "every deterministic account reproducing the exact statistics must assign values contextually" for $d\ge3$ | Outcome determinism is a classical assumption, not a quantum postulate. Nested under C-D1 and M-GNC (Leifer and Maroney 2013) | Open. Q4 read for ML polarity: FAILS would place OI's realization on the quantum side |
| M-PI | ML | ψ-epistemic with preparation independence on product preparations | F, composites under R-PROD; not applicable under R-FREE | No ψ-epistemic model with preparation independence (PBR) | K2, K3 under R-PROD to be checked | The Bell branch's ontic parameter dependence (Main:574) is related but distinct; open | None in the quantum sense | Open |
| M-LG | ML | Macrorealism with noninvasive measurability | F | Violated (Leggett and Garg 1985) | K1 with passive reads to be checked | Main:496: the intervention dilation reproduces $K=3/2$ with permutation instruments, an invasive classical realization | Noninvasive measurability is an idealization | Open |

Out of scope, with reasons:
- Bell, no-signalling and Tsirelson concern composite systems (#914 row 16).
- Selection of the Born exponent is #914 row 1e (#1059).
- Interference and coherent carriers (Coh-1) and controllable dynamics (Dyn-1) belong to #1169 Gate B units.
- The Hilbert-space critique is kept separate (#1641 comment 7258647005).

## 7. Findings of the evidence review (planning only)

- **E-1. Planning block.** The planning authorization and planning writer are recorded in #1641 c.7275952467. What remains open is that the #1641 planning-status block still reads "Planning placeholder only". Updating it is a §A.45 rule 3 maintenance step for the coordinating session.
- **E-2. Tier.** #1641's tier is "High (proposed)". Under §A.47 it is not an owner ranking. The unit is owner-authorized for planning by name, so no displacement reason is needed for planning. Execution needs its own authorization (§A.45 rule 3).
- **E-3. Scalar counts do not carry the distinction.** AOP-COUNT-1 (off `main`) reports equal nested-set count values for a classical incomplete readout and for AoP's qubit example. If that holds, the question cannot be posed on the scalar count, and a distinguishing condition must concern structure beyond it: cross-setting laws, ensemble geometry, transformations or composition. PLAN §3 is organized accordingly.
- **E-4. The finite-comparison assumption.** Several literature separations (Hardy's continuity; finite permutation groups) compare finite-dimensional classical theories with QM. A1 is retired (Main:62), so a classical comparator may carry an infinite hidden sector. Each separation that rests on finiteness of the classical carrier must state that condition. This is recorded as an assumption-watch marker (§A.31).
- **E-5. Noncontextuality is a candidate, not a definition.** Schmid et al. (2021) prove that generalized noncontextuality is equivalent to simplex-embeddability. Treating that as the definition of classicality is a proposal of the Spekkens programme, not a theorem. The condition has an independent stated motivation in Leibniz's methodological principle (Spekkens 2019), and violations have been observed (Mazurek et al. 2016). PLAN therefore tests it as model-level candidate M-GNC under J1–J3.
- **E-6. A transitive gap in AOP-COUNT-1.** AOP-COUNT-1 cites two reports held off `main` (`fa6eac76`, `8ca39a0f`). If R1 were used as support, its landing would carry that gap. PLAN §2 excludes that use.
- **E-7. The scope of "classical incomplete access" is load-bearing.**
  - If the class admits classical ontological models with an ontic space of any cardinality, it contains models that reproduce single-system prepare-and-measure statistics of finite quantum systems with the ontic state inaccessible.
    - The Beltrametti–Bugajski model is ψ-complete, has fuzzy response functions and is preparation contextual. Its scope is single-system prepare-and-measure statistics, with unitaries acting as bijections of the ontic space. Its composites are modelled on the joint pure-state space.
    - Bell (1966) and Kochen and Specker (1967) give such models for qubit projective measurements.
  - A1 is retired, so the class cannot be restricted to finite carriers by posit.
  - If the class is read this way, no operational condition on single-system statistics can fail every member.
  - The separation can then lie in conditions on the classical model: a finite carrier, generalized or Kochen–Specker noncontextuality, ψ-epistemicity with preparation independence, or macrorealism. It can also lie in composition, through the rule chosen.
  - PLAN §3 lists those conditions as scored model-level candidates, and PLAN §8 node 0 decides the single-system reproduction question first.
  - Whether the reproducing model's count is non-additive is checked at node 0; this review does not assert it.
- **E-8. A source now retrievable.** Reverse Physics v2 (arXiv:2608.27543) can now be retrieved. Its abstract names the ensemble space as the classical/quantum distinguisher. It enters as candidate C-C at the level of its stated theorems, after its hypotheses are read.
- **E-9. Finite menus are reproducible with finite carriers.** For any finite menu of preparations and measurements, a finite-$\Omega$ ψ-complete model reproduces the quantum table exactly: the ontic state is the preparation label, and each response function is the tabulated Born probability. Main:574's gluing theorem for bounded intervention families is an on-`main` relative of this. A separation that needs to exclude classical reproduction is therefore meaningful only on a stated menu, and the classical-dimension obstruction applies only to the full continuum menu. PLAN §§1, 3 and 5 fix the menu per candidate and control.
- **E-10. The composition rule decides some verdicts.**
  - Under a product rule (R-PROD), Bell's theorem excludes classical reproduction of entangled statistics for **local readouts**, meaning product kernels with a setting choice on each component. Joint readout kernels on the product carrier can reproduce any single fixed joint measurement table.
  - Under an unrestricted rule (R-FREE), the Beltrametti–Bugajski joint pure-state space reproduces composite statistics.
  - The framework's adopted Bell branch requires ontic parameter dependence (Main:574). Under R-PROD with local readouts, its native composite realization therefore lies outside the classical class; under R-FREE it lies inside.
  - So C-E, C-D2, C-FG, M-PI and node 0's composite part can depend on the rule. Preparation independence is undefined for non-product composites, so under R-FREE M-PI is not applicable and is removed from that branch's scored list.
  - PLAN §1 lists the consequences of both branches without recommendation and freezes both. OQ-1 asks the owner to select one before execution.
- **E-11. The owner's three levels.** Mathematical reproduction, physical explanation and discrimination are distinct. Q1 and Q2 give discrimination, Q3 the justification status of a condition, and Q4 mathematical reproduction by OI's stated model. None shows that OI physically explains a quantum-side violation. PLAN tags every question and outcome with its level.

## 8. What this evidence review does not establish

- Any classification verdict. Provisional readings are not verdicts.
- Any property of AOP-COUNT-1 beyond what its report states and its recorded reviews accept. Its result is not on `main`.
- Any reading of E3, or any statement about the count of a physical region.
- That any literature theorem applies to the native substratum. Applicability is a step of the plan.
- Any correctness gain (§A.23). This is consistency-axis planning.
