# FACT-PHYS under #914: evidence review for the plan (rev 1.2)

## Status

- **What this is.** The source reading behind PLAN.md (rev 1.2). rev 1.1 changed only the literature table's reference to the dropped bounded-range equivalence; rev 1.2 changes only this status line. rev 1 adds the consumers and kernel modules named by the independent review of rev 0 (commit `ace95e66`) and corrects the classification of two references in §6. Model-written, paper-only. It classifies nothing and contains no argument or result; where it lists components or consumers, that is a starting reading for Stage 1, not a classification.
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Line numbers are at this commit.
- **Method.** Corpus search of `papers/`, `book/`, `verification/` (including `lean-mathlib`) and `tools/` for "site factori", "(viii)", "product of local", "site set", "tensor product structure", "factorization", "identification", and for the external names of §5; reading of the hits listed below; reading of #914 comments 7279708462 and 7282543616, #903, and the description of the merged #851. No computation, build, edit or write.

## Goal link (§A.47)

As PLAN.md: #914 (`tier: high`), ledger item (viii). This file decides nothing.

## 1. Authorization

Owner `amaybaum`, in the coordinating session, 2026-11-30T15:08:10Z, recorded at #914 comment 7282543616 (relayed; quoted verbatim there). The parts that govern this unit:

> Confirmed. Approve lightweight planning for COMP-2, STRING-2, FACT-PHYS, AOP-KIN and MIX-PHYS, with the following scope restrictions.
>
> | FACT-PHYS | Investigate physically justified principles underlying spatial factorization. |
>
> Every proposed physical posit must satisfy the amended §A.29 requirements, including independent physical motivation, preservation of established results, independent predictions and rejection criteria.
>
> Planning is explicitly authorized for all five new investigations. Execution and premise adoption require separate approval.

The same record names #914 as the accountable Issue for FACT-PHYS and Claude as writer.

Background (not an owner record): an earlier assessment text pasted into the coordinating session framed site factorization as supporting essentially every spatial construction in OI. The owner confirmed only the authorization quoted above; this background shapes no rule of the plan.

## 2. What Main states

### 2.1 Quotations

- **(viii)**, Main:738: "the configuration space is identified with a product of local configuration spaces over a set of sites; given that identification the dynamics determines its coupling graph, the dynamics alone has not been shown to select the identification, and the coupling graph, its causal cone and the regions of §3.3 and §4.6 are read relative to it".
- **Scope of the spatial constitution**, Main:738: "for the spatial results — the causal cone and Bell ceiling of §3.3, the observer selection of §4.6 and the companion reconstruction — the spatial constitution, which the characterization theorem of §3.4 does not use".
- **Dependencies on (viii)**, Main:738: "(viii) is foundational and (ix)–(xi) and (xiii) are stated relative to it; ... the second clause of (xi) depends on the identification of (viii) as well as on the rule".
- **(xiii)**, Main:738: "each site of (viii) carries a previous and a current value in a finite abelian group".
- **Cone**, Main:370: "Write the spatial substratum as $S=\prod_{i\in V}S_i$, with $V$ and each $S_i$ finite"; "This result uses the full spatial OI constitution — site factorization plus the graph read from the actual dynamics"; and the second form, "On a site set $V$ of any cardinality the same induction holds when each output component is given as a function of the components in a finite reading set".
- **Visible–hidden product**, Main:662: "The visible–hidden tensor product is therefore given by the construction, not postulated."
- **Visible-sector subsystems**, Main:664: the dependency graph gives "an exact dynamical causal separation"; "It does not alone establish statistical product structure after conditioning, local tomography, or one common tensor-product instrument category."
- **Koopman operator**, Main:758: "a permutation operator: unitary, with modulus-one spectrum and exact recurrence".

### 2.2 Consumers in Main (starting reading for Stage 1)

| Location | Consumer | Components it appears to use (V-ids of PLAN §1) |
|---|---|---|
| Main:370 | Coupling-graph causal cone, both forms; state-class graphs $G_\varphi^K$ | V1, V3; V4 and V6 in the finite form; V6 relaxed in the second form |
| Main §3.3, Main:420–422, Main:664 | Bell ceiling; Bell–lattice corollary (wing and readout regions, nearest-neighbour cubic update) | V1, V2a (regions), V2b, V3; with (x) |
| Main:276, Main:600, Main:724 | Continuous path of $*$-automorphisms (resting on the site-wise circuit structure, `SecondOrderCircuit.lean`); quasilocal infinite-region completion over finite regions of the fixed-spacing lattice, and its uniqueness (`canonEquiv`, `phaseQ_ne_heisQ`, `QuasilocalCharacterization.lean`) | V1, V2b, V4, V5 (single alphabet), V6 |
| Main:600 | Typed operational interface of §3.4: "identity, composition, coarse-graining, relabelling, uniform finite attachment, discard, and factor readout"; composes carriers without a site set | Stage 1 item (R6 check, PLAN §2) |
| Main:296, Main:306–328 | The §3.2 realization on $\mathbb F_2^\Lambda \times \mathbb F_2^\Lambda$; the factorization of each cross-block through the boundary sites of the cut (Main:306), the separability threshold and its corollaries, and the bulk criterion first met at $\ell = 3$ (Main:326) | V1, V2b, V3, V4, V5; with (x), (xiii) |
| Main:264 | Genericity argument: "the spatial symmetries of an observer-centered partition are factorization-breaking" | Stage 1 item (whether the spatial symmetries are read through V1–V3) |
| Main:680–686 | Rest-frame lemma, boost/rotation corollary and converse ("selects the timelike direction $n$ but no spatial direction") | Stage 1 item (emergent geometry; whether V1–V3 enter) |
| Main:754–772 | §4.6: coupling-graph neighbourhood $\Sigma_{\rm loc}(V)$, partitions of bounded coupling-graph diameter | V1, V3; V4 and V6 (finite $(S,\varphi)$) |
| Main:226 | $\ln|\mathcal C_V| \sim 10^{183}$ from $(L_H/\epsilon)^3$ positions | V2b, V4; recorded only (PLAN §0) |
| Main:738 (ix)–(xi), (xiii) | Ledger items stated relative to (viii) | V1–V3; (xi) clause 2 uses the identification |
| Main:62 | Finite-site presentation of the cone among finite-representative uses | V4, V6 |

**Restatement sites (for Stage 5 propagation, not consumers).** Main:20 (abstract: "For spatial OI systems in which each site's update reads a finite set of sites ..."), Main:220 ("For a spatial OI constitution the coupling graph is defined by one-step dependence"), Main:740 (status ledger), Main:784 (conclusion: "The spatial theory adds an exact causal-cone result").

## 3. Companion, book and kernel statements

### 3.1 Companion papers

- **SM:68** (§2.4): "An abstract finite set S does not come with a canonical factorization. Given a product identification, φ determines its coupling graph; the dynamics alone has not been shown to select the identification, which is therefore an input — site factorization, item (viii) of the posit ledger [Main §4.5]. Coupling-degree minimization does not select it." It gives the $\beta\circ\varphi$ non-uniqueness argument and the four-site ring over $\mathbb Z/3\mathbb Z$ (maximum degree 1 in the normal-mode identification against 3 in the spatial one), and ends: "Whether the observable law, the observer's registers or the dynamics select the spatial identification within a stated class of identifications is open."
- **SM:60** (§2.3): the local spatial and gauge construction "additionally assumes a product of local state spaces (site factorization, §2.4)".
- **SM:70, SM:348** (§4.5–4.6): cubic-link and gauge-decomposition results "computed in the spatial site factorization with the nearest-neighbour coupling graph ... and hold relative to them".
- **SM:94** (§2.7): the alphabet-size hypothesis (V4, V5).
- **SM:1426**: site factorization among "definitional stipulation[s]", "coupling-degree minimization in particular failing to select the spatial one".
- **Sub:96** (A3): "Required for locality and the emergence of a coupling graph with well-defined dimension."
- **Sub:98** (A4): the coupling graph as $\mathbb Z^d$ or a finite periodic quotient.
- **Sub:131–133**: H-Bell; "the preparation-indexed graphs must (i) supply the required ontic parameter dependence".
- **Sub:157**: "The coupling graph inherited from Stage 1 has polynomial growth exponent $d$."
- **Sub:255**: change of alphabet "while preserving the coupling graph and dynamics class".
- **Sub:459**: "**Space** is the coupling structure of φ — the graph G_φ determined by which degrees of freedom affect which others ([SM, §2.4])."
- **GR:112**: Lemma (Boundary-only dependence), for an update acting "on a finite product of site configuration spaces with coupling graph $G_\varphi$"; GR:679 records that Steps 2–3 of GR §3.2 assume "a site-factorized bijective update".
- **Structure:260**: A2–A6 "restrict the class of candidate substrates".

### 3.2 Book mirror

`book/ch04-methodology.md`:10, :192, :194 ("the site factorization ... decisions about what is to count as physical structure"); `book/ch05-gauge-structure.md`:27 ("The factorization itself is an input ... and the dynamics alone has not been shown to select it"), :33, :110; `book/ch06-matter-content.md`:40–42 (tensor product of a link's two endpoints); the mirrors in `book/The-Incompleteness-of-Observation-FULL.md` (:1116, :1132, :1134, :1298, :1300, :1344, :1350, :1427). Recorded; the unit edits none of them.

### 3.3 Kernel (on `main`)

- `verification/lean-mathlib/OIBridge/RegionTower.lean`: states are `ι → Q` with `[Fintype Q]` (line 83); `structure CouplingGraph` (:254); `iterate_dependsOnlyOn_ball` (:283), `readout_unaffected_outside_ball` (:304); `card_conf` (:404).
- `verification/lean-mathlib/OIBridge/QuasilocalAlgebra.lean`: `Quasilocal ι Q` (:625), `FiniteRange` (:919), `ReversibleDynamics` (:956), `heis_iterate_emb` (:1330).
- `verification/lean-mathlib/OIBridge/SecondOrderDrive.lean`: `ruleDynamics : ReversibleDynamics ι (V × V)` (:339).
- `verification/lean-mathlib/OIBridge/Finiteness.lean`: `card_le_pow` (:83).
- `verification/lean-mathlib/OIBridge/QuasilocalCharacterization.lean`: `canonEquiv : Quasilocal ι Q ≃⋆ₐ[ℂ] S.A` (:350), the uniqueness of the quasilocal system carrying the stages, cited at Main:600 (R3); `phaseQ_ne_heisQ` (:792).
- `verification/lean-mathlib/OIBridge/SecondOrderCircuit.lean`: `depth_two_circuit` (:313), on the site-wise alphabet `ι → Q × Q`: the one-step map of a reversible second-order update is two layers of commuting single-site involutive gates, for an arbitrary `F`. Main:276's circuit structure rests on it; it bears on I-1's finite-depth composition.
- `verification/lean-mathlib/OIBridge/InstrumentAvailability.lean`: `availFS_dyn` (:218); `q3_countermodel` (:335), with `[Infinite ι]` (V6).

In each, the site type and one alphabet type are parameters: the kernel proves its statements relative to a given product $\iota \to Q$ (V1, V4, V5 as typing), which is how (viii) enters it. Stage 1 confirms this from the signatures.

## 4. Prior record and novelty check (§A.19)

- **#851** (merged 2026-10-16, merge `b6695f6f`): introduced (viii)–(xii) and withdrew an earlier SM §2.4 factorization-uniqueness theorem as false, for the two reasons now at SM:68. Its pull-request description (off `main`, provenance only) states the defensible claim: "given a product identification and the other stated hypotheses, OI derives its observer-level, coupling-graph and gauge relationships. Whether the observable law and the dynamics select that identification is open."
- **POSIT-MIN** (`verification/audits/foundations/posit-min-20261120/AUDIT.md`:240–252, model-reviewed): (viii) `RES`; "(c) `NOT FORCED` in the ontic form"; "(d) None traced: the quasilocal completion takes an arbitrary site set but still a product structure"; verdict KEEP-RES. DV-2 (:595–598): the non-affinity clause of R_obs is stated relative to site-factorized representatives.
- **Retrospective posit review** (#914 comment 7279708462): (viii) M/P/E = S / Pa / A; "No selection mechanism is stated in the corpus"; candidate question "Can any dynamical criterion select a factorization".
- **OBS-EMERGE** (`verification/programmes/oi-qm/interface/obs-emerge-1062-20261125/REPORT-r5.md`, model-reviewed): Layer 0 (:128): "Any region criterion inherits site factorization (viii), and the dynamics does not select it"; G2 (:129–133), relabelling-covariant criteria select unions of translation orbits; G3 (:134–138), over unrestricted identifications the selection condition of Main:34 is cycle-type information; row 6 of its table (:177).
- **A1-01** (`verification/audits/foundations/a1-free-p12b-observer/TRACE.md`:11–30; `verification/audits/foundations/a1-09-dependency-census/CENSUS.md`:82): "Stage 1 existence leaves the identification with Stage 2's lattice and observation open." A different gap (Stage 1 witness to the A4 carrier) touching V2.
- **A1-REMAINDER** C5 (`verification/audits/foundations/a1-remainder-20261119/REMAINDER.md`:90): the quasilocal completion takes an arbitrary site set with finite local stages.
- **H-BD-DERIVE** (`verification/programmes/gravity/h-bd-derive-1245-20261130/EVIDENCE.md`:51–56): consumers E2, E4, E7 use (viii)–(xi).
- **LOC-1** (#903, open, `tier: supporting`, provisional, not authorized). As #903's body describes it: a round on frozen configurations asking which product identifications are compatible with the visible law (I0), preserve the observer's registers (I1), and meet a dynamical compatibility condition (I2); no F designated, and nothing run on a target configuration. Its preregistration is a draft control plane off `main` (§6).
- **Not found.** No corpus document treats observable-induced tensor-product structures, locality from the spectrum, or quantum mereology (search terms of §Status; the only Carroll–Singh hits are Bao–Carroll–Singh on local finite-dimensionality, Main:809, a different result). No corpus document proposes a physical principle that selects V2.

## 5. Literature for Stage 3 (from memory; to be read first-hand)

Bibliographic details are from memory and are checked in Stage 3. Every item is ambient background relative to OI; none is a native OI result.

| Reference | Content relevant here (from memory) | Class | Candidate |
|---|---|---|---|
| P. Zanardi, "Virtual quantum subsystems," PRL 87, 077901 (2001); P. Zanardi, D. A. Lidar, S. Lloyd, "Quantum tensor product structures are observable-induced," PRL 92, 060402 (2004) | A tensor-product structure is fixed by a choice of commuting subalgebras of accessible observables; different choices give different structures | AMB-Q | I-2 |
| J. S. Cotler, G. R. Penington, D. H. Ranard, "Locality from the spectrum," Commun. Math. Phys. 368, 1267 (2019), arXiv:1702.06142 | For generic spectra, a $k$-local tensor-product factorization is unique up to equivalence when it exists, and generic spectra admit none | AMB-Q | I-1Q |
| S. M. Carroll, A. Singh, "Quantum mereology: factorizing Hilbert space into subsystems with quasiclassical dynamics," PRD 103, 022213 (2021), arXiv:2005.12938 | Selects a factorization by quasi-classical robustness of subsystems | AMB-Q | I-4 |
| W. H. Zurek, predictability sieve, Prog. Theor. Phys. 89, 281 (1993) | Preferred states as those least entangling with the environment | AMB-Q | I-4 |
| C. Cao, S. M. Carroll, S. Michalakis, "Space from Hilbert space," PRD 95, 024031 (2017) | Geometry from entanglement across a given factorization | AMB-Q | CIRC-P example (parts given) |
| M. Tegmark, "Consciousness as a state of matter," Chaos Solitons Fractals 76, 238 (2015) | States the factorization problem for a Hamiltonian and a state | AMB-Q | context |
| L. Hardy, "Quantum theory from five reasonable axioms," arXiv:quant-ph/0101012 (2001); H. Barnum, A. Wilce, operational composition and local tomography (2011) | Composition of systems as a product of state spaces | AMB-Q / AMB-C | context (composition; not a scored candidate) |
| R. Haag, D. Kastler, nets of local algebras (1964) | Region-indexed algebras with isotony and locality | AMB-Q | A-2 |
| B. Schumacher, R. F. Werner, reversible quantum cellular automata (2004); D. Gross, V. Nesme, H. Vogts, R. F. Werner, index of one-dimensional QCA (2012); G. A. Hedlund, cellular automata as shift-commuting continuous maps (1969) | Locality-preserving reversible maps, their structure and equivalence | AMB-Q; AMB-C (mathematics) | I-1 |
| E. H. Lieb, D. W. Robinson, finite group velocity (1972) | Bounded propagation for local interactions | AMB-Q | I-1, R1 comparison |
| T. Konopka, F. Markopoulou, S. Severini, "Quantum graphity" (2008) | Graph structure as a dynamical variable | AMB-Q | context for A-4 |

## 6. Off-`main` references (§A.42 item 8)

| Reference | Kind | Claim it is attached to | Classification |
|---|---|---|---|
| #914 comment 7282543616 | Issue comment | The authorization (§1) | Provenance; quoted with author and time (§A.42 item 7) |
| #914 comment 7279708462 | Issue comment | The posit review's labels for (viii) (§4) | Provenance; the load of (viii) is quoted from Main:738, and no plan rule uses the labels |
| #903 (Issue body) and the LOC-1 preregistration, commit `c4fbffeddfbf2bca37f1105282011d1b833e96a2` on `draft/loc-1-identification-dependence-20261016` | Issue; commit off `main` | (a) Scoping LOC-1's computational question away from this unit (PLAN §0, S-2); (b) the description of LOC-1 in §4 and §7 | (a) Provenance. (b) Support off `main` for a descriptive statement that no plan rule, score or verdict depends on; it is narrowed to what #903's body states |
| #851 (merge `b6695f6f2e3cce4f1554c7f832961844fbffa2cf`) | Merged pull request | (a) The withdrawal of the SM §2.4 theorem (§4); (b) the "defensible claim" quoted from its description | (a) Support on `main`: the merge is on `main`, and the two reasons are stated at SM:68. (b) Provenance: the pull-request description is off `main`, and no plan claim uses the quotation |
| CAP-PHYS plan, commit `e8c7634315bdd6b7a1ccb36e38ea2a06245b99ca` on `research/cap-phys-914-20261130` | Commit off `main` | The format of the support levels and provenance classes; scope boundary with (xv) | Provenance; PLAN §5–§6 state the scales in full |
| A5-PHYS plan, commit `952d5ef1dc650680be90b8f54db57fe71e95f9c7` on `research/a5-phys-1049-20261130` | Commit off `main` | Overlap note on linear rules (PLAN SK-2) | Provenance |
| #1245 comment 7276768866 | Issue comment | Decision N, which fixes the E3 exclusion (PLAN §0) | Provenance for scope; no plan claim rests on it |
| #1062, #1321 | Issues | Accountable Issues of OBS-EMERGE and A1-01 | Provenance; their records are cited from `main` (§4) |

No rule, score or verdict of the plan rests on content off `main`; the one descriptive use, (b) of #903, is narrowed to the Issue body. The execution's report repeats this trace for its own references.

## 7. Overlaps with other units

| Unit | Overlap | Boundary |
|---|---|---|
| LOC-1 (#903) | Which identifications are compatible with a visible law and with registers (I0–I2) | LOC-1 is computational on frozen configurations; FACT-PHYS is paper-only on physical principles and proposes LOC-1-type checks only under S-2 |
| CAP-PHYS (#914) | Its route CP-0 rests on (viii) and (xiii): finitely many values per site (V4) | FACT-PHYS does not assess observer capacity; CAP-PHYS does not assess the identification |
| AOP-KIN (#914) | Tensor-product composition in quantum kinematics | FACT-PHYS uses quantum results only as labelled AMB-Q background and answers no kinematics question |
| A5-PHYS (#1049) | Linearity makes normal-mode identifications available (SM:68) | Recorded under SK-2; FACT-PHYS does not assess (vii) |
| MIX-PHYS (#914) | (EM) is stated on regions $\Sigma_{\rm loc}(V)$ read relative to (viii) | FACT-PHYS does not assess mixing |
| OBS-EMERGE (#1062), A1-01 (#1321) | Region criteria inherit (viii); Stage 1 to Stage 2 lattice identification | Cited as prior records at their stated standing; not re-assessed |

## 8. Observations recorded, not assessed

- Main:738 (viii) and SM:68 state the selection problem in the same terms; `book/ch05-gauge-structure.md`:27 mirrors it. No discrepancy was found among them at the pin.
- Sub:459 states that "Space is the coupling structure of φ", with the identification supplied by (viii); its relation to V2a and V2b is a Stage 1 item.
- The kernel fixes one alphabet type for all sites (V5), while Main:370 writes $S=\prod_{i\in V}S_i$ with site-dependent $S_i$. Whether any consumer needs V5 is a Stage 1 item.
