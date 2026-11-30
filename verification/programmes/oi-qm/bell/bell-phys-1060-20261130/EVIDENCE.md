# BELL-PHYS under #1060: plan-time evidence (rev 0)

## Standing

- **What this is.** The plan-time reading behind PLAN.md: the corpus trace, the over-Tsirelson claim located, the planning records quoted, the literature read, the sibling interfaces and the §A.42 item 8 trace. It establishes nothing. Milestone 1 re-derives §§1–3 at execution.
- **Pins at `D`** = `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`:
  - `papers/Main.md`, blob `de0013f4391b9af4cf0288ae8acfee25c20a2fb2`;
  - `AGENTS.md`, blob `900af3c4f06ac06ff13167e08a1ed5ad40b08a7a` (§A.29 with "Introduce, then challenge");
  - `verification/ROADMAP.md`, blob `d7d6536ea9331d669f705fadb67c7f322059c3b3` (frozen record);
  - `papers/oi_lattice_code/foundations/equivalence_recovery_probes.py`, blob `1abd3496cd70599988eaf32f07c6d08f3edd0193`;
  - `verification/audits/manuscript/intro-corpus-audit-20261026/tracks/SC39-card-bell/card_bell_check.py`, blob `42920e9091fb943e36ca11437c5ec35d848dab65`;
  - `verification/audits/manuscript/bell-operational-reconciliation-20261029/README.md`, blob `03be571bf363d50fb33846506c552832fc233f97`;
  - `verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/composition-source-map.md`, blob `c4eeb4670b281e3d18ee3ca69c57d823d6eeb045`;
  - `verification/programmes/oi-qm/h-bell/round-hb-1-obligation-shape/preregistration.md`, blob `b27851ea6880921c70325546e45bd9773c88a024` (read only; closed namespace).
- **Search.** Corpus-wide search at `D` for "Tsirelson", "CHSH", "PR box", "PR-box", "PR law", "Popescu", "no-signal", "H-Bell" and "measurement independence" over `papers/`, `book/`, `verification/` and the Python and Lean sources (§A.19). No Lean module states a CHSH, Tsirelson or PR-box result; the Bell content is in Main §3.3, two computational checks and the audit records listed below.

## 1. Corpus trace: Bell results at `D`

| Result | Location | Layer | Hypotheses | Status |
|---|---|---|---|---|
| Coupling-graph causal cone | Main:372 (finite sites; finite reading sets on any cardinality) | paper derivation | site factorization; one-step dependency graph | proved on paper |
| Bell ceiling for a screened local completion: \|CHSH\| ≤ 2 | Main:372 (Theorem), proof following | paper derivation; pointwise step by exhaustive enumeration of the 16 deterministic tables (`equivalence_recovery_probes.py`, check at line 355, "Bell ceiling for a screened deterministic local completion") | (i) determinism; (ii) one-step setting interventions on disjoint wings, each reading and writing its own region; (iii) readouts outside the other wing's cone; (iv) measurement independence; an outcome in every run | conditional on (iv), posit (xiv) |
| Bell–lattice Corollary | Main:422 | paper derivation | nearest-neighbour cubic update, ledger (xiii); finite regions for the any-cardinality case; (iv) | conditional on (iv) |
| Measurement-dependence bound S ≤ min{4, 2 + 4√(2 ln 2 · I_ont)} | Main:428 | paper derivation; constant checked in the same probe (part (d)) | response-complete Ω, uniform settings | necessary, not tight (Main:428) |
| Setting-dependent ensembles reach 4 | probe part (b), `Edep` at line 386 | exact finite computation | measurement dependence | control |
| Bare finite OI realizes PR-box behaviour | Main:368; Main:420 ("the composite realizing the no-signaling PR law explicitly carries the joint history in each wing"); Main:439 ("It holds when the finite response construction realizes a target law with that property, such as the PR law") | prose, resting on the intervention-dilation theorem (Main:492, paper proof); kernel coverage of that theorem not located at plan time | setting-dependent global coupling admitted | see §2 |
| Operational no-signalling for the SM/GR prepared graphs | Main:420, :439 | none | — | open, part of H-Bell |
| Card-table instance: shared post-setting move, CHSH = 4 | `card_bell_check.py` lines 106–113 (X1) | exact computation (Fractions) | a move acting on both hands after the settings | control on `main` |
| Card-table admissible local play: CHSH ≤ 2, attained | same file, K1, K2, P1 | exact enumeration | the book's local-play conditions | control on `main` |
| Barandes–Hasan–Kagan bound "not contradicted" | Main:402–407 | prose comparison | — | the source's causal-independence condition is weaker than factorization (Main) |
| Posit (xiv), measurement independence | Main:738 ledger | posit | — | "a posit about the initial condition, not derived" |
| Bell and operational-completion integration | `bell-operational-reconciliation-20261029/README.md` | audit record | — | "Native instrument construction and physical H-Bell remain open" |
| Composition and Bell source map (#868) | `oi-qm-ext-1/composition-source-map.md` | author assessment, independently accepted on #1173 | — | "does not supply the physical pair"; "Not concluded: a Bell violation, the complete quantum correlation set, … or OI–QM equivalence" |

## 2. The over-Tsirelson claim: where and how

The owner's scope says the OI construction "is reported to reproduce correlations exceeding Tsirelson". At `D`:

- **General statement (prose).** Main:368: "if the two wings are allowed to share globally coupled setting-dependent hidden dynamics, the same reversible response-table construction that realizes arbitrary finite stochastic laws also realizes PR-box behavior." Main:420 and :439 state that the realized PR law is no-signalling. The construction is the intervention-dilation theorem (Main:492): for any finite action-labelled family of conditional laws there is a bijection, a prior and bijective interventions reproducing it. Applied with the settings (x, y) as actions and the PR law as target, it gives a finite bijective realization. Plan-time classification: paper derivation, by instantiation of a general theorem; the instantiation itself is not written out in Main.
- **Exact instance on `main`.** `card_bell_check.py` X1: a uniform card c1 is dealt to both hands; after both settings, one move flips B's card iff x = y = 1; q = c1, r = ±c1. The check asserts CHSH = 4 exactly.
- **No-signalling of that instance (plan-time computation, not on `main`).** Recomputed exactly over the four equiprobable deals: for every (x, y), P(q = 1) = 1/2 and P(r = 1) = 1/2, and E_00 = E_01 = E_10 = 1, E_11 = −1. So X1 is the no-signalling PR box. The check on `main` does not assert the marginals; control K-OIPR recomputes them at CK-2 with its command and output stated.
- **Scope of the claim, as located.**
  - It holds for OI_bare, where a post-setting operation acts on both wings.
  - It does not hold for OI_screen, which is inside L (Main:372, :422).
  - No SM/GR graph is shown to realize any behaviour with CHSH > 2; that is H-Bell (Main:420–427).
  - The realization is a representation of a supplied target law. It does not derive the PR law, or any law, from a physical principle (§A.29; BRIDGE-2 PT-2).
- **Consequence used in the plan.** Every principle that excludes the PR box is NOT-SUPPLIED by OI_bare (K-OIPR). A principle can only be supplied by a restricted sector OI_C, which must be specified independently of the correlations (BELL-QSET as restated).

## 3. Planning records quoted

- **#1060 planning block (Issue body).** "Tier: High"; "Prerequisites: O-K2"; "Readiness: blocked: O-K2"; "Authorization: not authorized". Sub-question 2: "Does OI select the Tsirelson bound among no-signalling correlations?"
- **#1060 c.6891369786** (owner, 2026-11-15, "Proceed as suggested"): BELL-QSET restated as two obligations: "Reproduce the established Bell statistics" (raw-direct; "a miss counts as a miss") and "Characterize correlations outside Q … Such correlations, in experiments not yet performed, would be testable predictions, not defects." Also: "C must be specified independently, from the dynamics and the limits of embedded observation", and "Tsirelson selection (sub-question 2) remains a separate open mathematical question. It is not a restriction imposed in advance."
- **#1060 c.7287465039** (owner, 2026-11-30T18:10:47Z): BELL-PHYS planning authorization, quoted in PLAN.md.
- **#1060 c.6818611319** (read-only trace, 2026-11-12): "(xiv) is stated as a posit, not derived … and no corpus source derives it", and "That no-signalling is an ensemble (spanning) condition under branch (a): open." Its full trace is stated there to be session working material, not on `main`; it is provenance only here.
- **#914 Issue body, row 16:** "Composites, Bell, Tsirelson (the finite construction also realizes PR, so Tsirelson is not selected)", status "O".
- **#914 c.6563412926** (master dependency matrix r2): row O-BELL, "Composites; no-signalling with Tsirelson (row 16) | OP; PR also realized | #914 | O-K2"; row O-K2 ★(P), "Joint-test validity and composition | M: C-6 (KC, conditional); P: OP | #868 | P side: none (D-02)".
- **#914 c.6742050590** (owner-approved planning entry, 2026-11-09): for O-K2(P), a "Sufficient route … This is mathematical sufficiency. It is not a physically realized OI mechanism"; "Not necessary"; "Neither validity nor closure establishes quantum compatibility."
- **#1291** (QSET-EXCL): closed 2026-11-14 as a duplicate; its exclusion requirement "is kept as history" (last comment, 2026-11-15).
- **#873 c.7285834372** (owner, 2026-11-30): "Approve a scoped lift of the #1169 restriction for GRAV-PHYS only … This lift does not … reopen E3, adopt any physical premise or remove the general restriction on other gravitational-mechanism investigations."
- **#1245 c.7276768866** (owner decision N, 2026-11-30): "E3 remains a named, unjustified posit, not an established consequence of OI", and "No count, entropy or admissibility reading is privileged."

**Plan-time gaps (PLAN §2).** G-NS from Main:420, :439. G-BOUND from §2 and the Bell ceiling's hypotheses. G-SET from the search above: no record on `main` places an OI sector's behaviours inside Q beyond CHSH; the composition source map's "Not concluded" list agrees. G-COMP from O-K2's P side.

## 4. Literature (read first-hand)

"Abstract" means the arXiv abstract and bibliographic record were read; "text" means the cited passage of the arXiv full text was read. Every cell PLAN.md uses is re-confirmed at CK-2 or CK-3 at the level stated, and a cell confirmed only from an abstract is upgraded to "text" before a label rests on it.

| Source | Read | What it establishes, as used here |
|---|---|---|
| M. Pawłowski, T. Paterek, D. Kaszlikowski, V. Scarani, A. Winter, M. Żukowski, "Information causality as a physical principle", Nature 461, 1101 (2009), arXiv:0905.2292 | abstract; text (main text eqs. (7)–(8); properties (1)–(3); Supplementary Information) | IC is respected by classical and quantum theory and "violated by all the no-signaling correlations which are stronger than the strongest quantum correlations". Every NS box can be brought, by local randomization that preserves the CHSH value, to the isotropic form with parameter E; IC is violated for n large as soon as 2E² > 1. Sufficient route: a mutual information obeying consistency, data processing and a chain rule. The Supplementary Information gives the condition E_I² + E_II² ≤ 1 and states that correlations satisfying it are quantum-realizable |
| J. Allcock, N. Brunner, M. Pawłowski, V. Scarani, PRA 80, 040103(R) (2009), arXiv:0906.3464 | abstract | "part of the boundary of quantum correlations actually emerges from information causality" |
| M. Navascués, Y. Guryanova, M. J. Hoban, A. Acín, "Almost quantum correlations", Nat. Commun. 6, 6288 (2015), arXiv:1403.4621 | abstract; text (Introduction; section "Evidence that Q̃ satisfies Information Causality") | Q ⊊ Q̃ "even in the simplest nonlocality scenario"; Q̃ is closed under wirings and post-selection; Q̃ satisfies NTCC, NANLC, ML and LO; numerical evidence, not a proof, that Q̃ satisfies IC ("we were not able to prove that Q̃ satisfies Information Causality"); IC gives Uffink's inequality on Γ1 correlators, ML correlators in that scenario are quantum, and "Q̃ (or just ML) thus seems to enforce strictly stronger constraints on nonlocality than the principle of IC" |
| M. Navascués, H. Wunderlich, "A glance beyond the quantum model", Proc. R. Soc. A 466, 881 (2010), arXiv:0907.0372 | abstract; text (the characterization and Appendix A reference) | macroscopic locality; the microscopic correlations compatible with it are the NPA set Q1 ("As shown in the Appendix A"); Q ⊂ Q1; Q1 is closed under wirings |
| M. Navascués, S. Pironio, A. Acín, PRL 98, 010401 (2007), arXiv:quant-ph/0607119; NJP 10, 073013 (2008), arXiv:0803.4290 | abstracts | the NPA hierarchy of semidefinite necessary conditions; it is complete for correlations with a commuting-measurement representation |
| T. Fritz, A. B. Sainz, R. Augusiak, J. B. Brask, R. Chaves, A. Leverrier, A. Acín, "Local orthogonality as a multipartite principle for quantum correlations", Nat. Commun. 4, 2263 (2013), arXiv:1210.3018 | abstract | LO is equivalent to NS for two parties and more restrictive for more |
| R. Gallego, L. E. Würflinger, A. Acín, M. Navascués, PRL 107, 210403 (2011), arXiv:1107.3738 | abstract | "no principle based on bipartite information concepts is able to single out the set of quantum correlations for an arbitrary number of parties" |
| W. van Dam, "Implausible consequences of superstrong nonlocality", arXiv:quant-ph/0501159 | abstract | maximally superstrong correlations make communication complexity trivial |
| G. Brassard, H. Buhrman, N. Linden, A. A. Méthot, A. Tapp, F. Unger, PRL 96, 250401 (2006), arXiv:quant-ph/0508042 | abstract | "slightly stronger correlations" than quantum would make communication complexity trivial (a partial answer; the threshold is read in the text at CK-3) |
| N. Linden, S. Popescu, A. J. Short, A. Winter, PRL 99, 180502 (2007), arXiv:quant-ph/0610097 | abstract | no quantum advantage for nonlocal computation; super-quantum correlations allow perfect nonlocal computation |
| D. Gross, M. Müller, R. Colbeck, O. C. O. Dahlsten, PRL 104, 080402 (2010), arXiv:0910.1840 | abstract | in theories with maximally nonlocal states, reversible dynamics are generated by local operations and permutations of systems; "no correlations can ever be created" |
| J. Barrett, "Information processing in generalized probabilistic theories", PRA 75, 032304 (2007), arXiv:quant-ph/0508211 | abstract | a framework in which a tensor product rule is derived from two assumptions; one investigated theory "includes states that can give rise to arbitrary non-signalling correlations", PR boxes included. Local tomography of that theory is read in the text at CK-3 |
| H. Barnum, S. Beigi, S. Boixo, M. B. Elliott, S. Wehner, PRL 104, 140401 (2010), arXiv:0910.3952 | abstract | local quantum mechanics (Hilbert space and all local POVMs per party, no tensor product assumed) with no-signalling gives quantum correlations. Used as D-IMP planted control P-LQM |
| J. Oppenheim, S. Wehner, Science 330, 1072 (2010), arXiv:1004.2507 | abstract | "the degree of non-locality of any theory is determined by … the strength of the uncertainty principle, and the strength of … steering" |
| J. A. Barandes, M. Hasan, D. Kagan, "The CHSH game, Tsirelson's bound, and causal locality", PRA 114, 022208 (2026), arXiv:2512.18105 | abstract | causally local indivisible stochastic processes allow CHSH violations "up to, but not beyond, the Tsirelson bound", using Barandes's stochastic-quantum correspondence. The on-`main` composition source map (§3.1, an author assessment) reads its proof as using a common prepared vector and a tensor-factorized setting operation; D-IMP decides at CK-3 from the source |
| Ll. Masanes, arXiv:quant-ph/0309137 | abstract | a nonlinear inequality that completely characterizes bipartite two-setting dichotomic quantum correlation functions |
| W. Slofstra, arXiv:1703.08618 | abstract | the set of tensor-product quantum correlations is not closed |
| Z. Ji, A. Natarajan, T. Vidick, J. Wright, H. Yuen, "MIP*=RE", arXiv:2001.04383 | abstract | a negative answer to Tsirelson's problem: tensor and commuting-operator correlation sets differ in some scenario |
| S. Popescu, D. Rohrlich, "Nonlocality as an axiom", Found. Phys. 24, 379 (1994), arXiv:quant-ph/9508009 | abstract | no-signalling correlations can violate CHSH beyond the quantum value |
| J. Allcock, N. Brunner, N. Linden, S. Popescu, P. Skrzypczyk, T. Vértesi, "Closed sets of non-local correlations", PRA 80, 062107 (2009), arXiv:0908.1496 | abstract | sets of correlations of consistent theories "must be closed under a natural set of operations" |
| M. McKague, M. Mosca, N. Gisin, PRL 102, 020505 (2009), arXiv:0810.1923 | abstract | real-Hilbert-space simulation of multipartite quantum systems with local operations, with applications to Bell inequalities |
| M.-O. Renou et al., "Quantum theory based on real numbers can be experimentally falsified", Nature 600, 625 (2021), arXiv:2101.10873 | abstract | real quantum theory reproduces standard multipartite experiments; a network scenario separates it |
| B. Hensen et al., Nature 526, 682 (2015), arXiv:1508.05949 | abstract | a loophole-free CHSH violation; the reported value and uncertainty are read in the text before any REJECTED-EMPIRICAL label uses them |
| B. S. Cirel'son, Lett. Math. Phys. 4, 93 (1980) | cited through Pawłowski et al. [30] | the Tsirelson bound 2√2; not used as a premise |

**Literature bound.** This table, plus at most one further source per candidate, each confirmed first-hand before use and recorded at CK-3 (OQ-5).

## 5. Sibling interfaces read

| Record | Version read | Standing | Used for |
|---|---|---|---|
| BRIDGE-2 PLAN (#1211, PR #1681) | `84b763b946c48a17b8552516195d17af6bf51684`, blob `d5f147f25ebffae9f8d71219f6c6b89ca6268889` (rev 2.2) | plan, not executed | category names, import-test vocabulary, the reduction rules restated in PLAN §4.3, links L10 and L19 as the interface |
| AOP-INTERFACE-2 REPORT (#914, PR #1682) | `2b19aad19f3856c5d806ebcc952636399799a1eb`, blob `06ffcc2fbc6b3d9d50e891365a723852de091a6b` (r1) | model-written, under review; "Nothing here is established on `main`" | marker AW-AIF2-1 (measurement mixing named as a premise); the Q1/Q3/Q4 scheme as restated in its PLAN |
| COMPLEX-PHYS PLAN (#1217, PR #1683) | `dde8b336008c2e02d18bd84236393730f5e0024f`, blob `c187316771f9c087df1b9c05e3a8505b2bc20767` (rev2) | plan | CX-COMP and PK-LOC as reused dossiers; field claims left to that unit |
| GRAV-PHYS PLAN (#873) | branch `research/grav-phys-873-20261130` | plan | the D-IMP pattern (target list, planted and clean countercontrols) |

## 6. §A.42 item 8 trace

Every reference in PLAN.md and this file to content not on `main`, classified by reading the claim it is attached to. Neither file states an established claim; each classification is for the plan's own statements.

| Reference | Attached to | Class |
|---|---|---|
| #1060 c.7287465039 | authorization and scope | provenance (owner record; quoted) |
| Relayed "central component" sentence | orientation only | provenance; not on a record (OQ-1) |
| #1060 body and c.6891369786 | goal link; BELL-QSET definitions of the M4 labels | provenance (planning records) |
| #1060 c.6818611319 | the (xiv) status statement | provenance; the statement used is on `main` at Main:738 |
| #914 body row 16; c.6563412926; c.6742050590 | goal link; O-K2 dependency | provenance (planning records; scientific status rests on Main §3.3 and the cited records) |
| #873 c.7285834372; #1245 c.7276768866 | exclusions (#1169 restriction, E3) | provenance (owner decisions that constrain scope; no claim uses their content) |
| #1291 | interface table | provenance |
| BRIDGE-2 PLAN at `84b763b9` | interfaces; restated rules | provenance: the rules are restated in PLAN.md as this plan's own; no claim rests on BRIDGE-2 |
| AOP-INTERFACE-2 REPORT at `2b19aad1` | AW-AIF2-1 | provenance; the marker is adopted as this plan's own rule, not as a result |
| COMPLEX-PHYS PLAN at `dde8b336` | reuse of dossiers by reference | provenance; reused dossiers are re-read at their standing at CK-3 |
| GRAV-PHYS PLAN branch | D-IMP pattern | provenance |
| PRs #1173, #1681, #1682, #1683 | coordination | provenance |
| Plan-time X1 marginal computation (§2) | K-OIPR known answer | support off `main` at plan time: a gap, closed by K-OIPR's recomputation at CK-2 with its command and output in the record, landing with the record no later than any claim that uses it |
| External literature (§4) | definitions, controls, literature status | external published sources, confirmed first-hand at the level stated; not repository content |

Rerun at CK-7 before the report lands, and again before landing.
