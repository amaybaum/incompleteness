# The Incompleteness of Observation

### A Unified Framework from Quantum Mechanics to Computational Biology

**Author:** Alex Maybaum  
**Date:** December 2026  
**Classification:** Theoretical Physics / Foundations of Physics / Mathematical Biology / Philosophy of Science

This directory contains the book-length presentation of the framework developed in the companion research papers at [`../papers/`](../papers/). The complete manuscript is at [`The-Incompleteness-of-Observation-FULL.pdf`](The-Incompleteness-of-Observation-FULL.pdf); individual chapters are also provided as separate Markdown files.

***

## Overview

The book develops Observational Incompleteness (OI). It asks what an observer inside a deterministic world can infer from a limited record. Over a finite number of steps, every stochastic law on a finite alphabet has both a finite reversible deterministic realization and a fixed-basis unitary representation with Born probabilities. Because every such law has them, they do not single out quantum statistics. If two histories with the same visible present lead to different predictions, the underlying system must retain information about the past. This history readback (C4) is an additional condition; the other hidden-sector conditions do not imply it.

With quantum probabilities supplied, one finite response table covers a fixed initial state, a finite menu of instruments and a finite horizon. A finite net of instruments gives any prescribed accuracy for bounded families at fixed initial state. Which experiments an observer can actually perform under the underlying dynamics is a separate question.

[Main §3.4](../papers/Main.md#34-the-characterization-theorem-necessity-of-the-conditions) states five conditions that characterize the full set of finite quantum operations on a system and its composites, with complex matrix kinematics taken as given. For each condition there is a qubit example with the same finite OI process that satisfies the other four and fails that one. The two axioms, the definition of the observer and C1–C4 therefore do not select operational quantum mechanics. [Main §3.2](../papers/Main.md#32-independent-derivation-via-stinespring-dilation) derives the states of qubits and the probabilities of cell-by-cell readings, for groups of identical smallest systems, from six further hypotheses on exact questions and reversible records. These are additional to OI's own assumptions, listed in [Main §4.5](../papers/Main.md#45-assumptions-limitations-and-falsifiability), and have not been derived from them. Whether the complete physical proposal selects it is unresolved.

[Main §3.3](../papers/Main.md#33-bell-inequality-violations) gives the separate spatial constraint. Let the deterministic nearest-neighbour cubic update govern everything relevant to a Bell experiment, in every state. Let the settings act at the same step on two disjoint finite regions, each reading and changing only its own, and let them be independent of the underlying response data. If each wing records a result $\pm1$ on every run, read from a finite region outside the opposite setting's causal cone, the classical Bell bound $2$ holds. The SM/GR proposal retains measurement independence as an assumption about the starting state and proposes preparation-dependent connections in the graph $G(x)$, through which a distant setting could influence an outcome. H-Bell remains open. The connections must yield the required correlations, prevent operational signalling and preserve the metric structure needed for the Ollivier–Ricci continuum limit. The book records the alternative of relaxing measurement independence and does not adopt it.

The central open question has two sides: can the physical conditions that make embedded observation possible simultaneously enforce the information restrictions and enable the nonclassical correlations characteristic of quantum mechanics? An answer must establish why correlations can exceed the classical bound $2$ and why they remain within the quantum bound $2\sqrt2$.

## Structure of the book

The book is organized into four parts following the framework's intellectual cascade.

**Part I — Foundations** (Chapters 1–4) presents the central theorem, the substratum-level construction, the hierarchical structural-realism interpretation, and the methodological posture.

**Part II — Physics** (Chapters 5–9) develops Standard Model structure as conditional on the cubic-lattice commitment and named hypotheses, the gravitational sector, the JUNO neutrino retrodiction as a focused case study, and the framework's relationship to string theory and other universality classes.

**Part III — Emergence** (Chapters 10–12) traces the cascade from substratum to chemistry to biology to intelligence: the structural chain from $d = 3$ through orbital structure to organic chemistry, the conditions for heredity and evolution in a template replicator, and the existence question.

**Part IV — Applications** (Chapters 13–19) applies the framework to working scientific fields: quantum biology, the conditional BQP theorem for a uniform scalable model with efficient quantum controls, efficient simulation, operational closure and charged conditioning, engineered quantum systems, medicine and epigenetics, bioinformatics, conditional proposals beyond QM and GR, and a systematic inventory against the major open problems of fundamental physics.

A back matter section provides the prediction-status table, mathematical derivations, common objections, glossary, and bibliography.

***

## Contents

The full compiled manuscript:

- **[`The-Incompleteness-of-Observation-FULL.pdf`](The-Incompleteness-of-Observation-FULL.pdf)** — complete book (also available as [`.md`](The-Incompleteness-of-Observation-FULL.md) and [`.tex`](The-Incompleteness-of-Observation-FULL.tex))

### Front matter

- [`preface.md`](preface.md) — heterodox-position framing for the broader reader
- [`readers-guide.md`](readers-guide.md) — six reading paths and how to use appendices, glossary, and bibliography
- [`acknowledgments.md`](acknowledgments.md) — intellectual debts across foundations, physics, biology, medicine, computing
- [`ch00-introduction.md`](ch00-introduction.md) — introduction including the central thought experiment

### Part I — Foundations

- [`ch01-observation.md`](ch01-observation.md) — **The Incompleteness of Observation.** The book's central equivalence theorem. Develops $(S, \varphi, V)$ from the standpoint of an observer with bounded access to a deterministic system and proves the finite-horizon equivalence $S\iff D\iff Q_{\mathrm{fb}}$: finite stochastic laws, finite reversible realizations, and fixed-basis unitary/Born representations are exactly intertranslatable. C4, an additional condition, identifies the laws with predictive memory. The spatial OI constitution supplies graph causal cones. The two axioms, the definition of the observer and C1–C4 leave the set of available quantum operations on a system and its composites undetermined. Bell is treated separately and explicitly: the deterministic completion keeps measurement independence as a posit and relinquishes ontic parameter independence for Bell violation. Operational no-signaling is a further requirement, and its realization is open (H-Bell).

- [`ch02-substratum.md`](ch02-substratum.md) — **The Substratum.** Develops the cubic lattice realization and its interpretation. The reconstruction theorem fixes the local propagating lattice/gauge residue under its stated hypotheses, with $d=3$ selected in the stipulated lattice and continuum class. Bell-inclusive existence is conditional on H-Bell and uniqueness remains open. Develops the substratum gauge group $\mathcal{G}_\text{sub}$.

- [`ch03-structural-realism.md`](ch03-structural-realism.md) — **Hierarchical Structural Realism.** Develops constructive structural realism as the framework's interpretive stance: physics modulo gauge is well-posed, with the gauge group constructively generated rather than postulated. Articulates the framework's universality-class claim: OI, string compactifications, and potentially other frameworks may belong to a common universality class characterizable by shared observational invariants.

- [`ch04-methodology.md`](ch04-methodology.md) — **Methodology.** Traces derivations to the observation axioms and their separately stated premises. Develops per-theorem checks of no-go premises (Bell, Kochen–Specker, PBR, Frauchiger–Renner), the classification scheme (S/C/L/R/P/M/E) for predictions, and rigor levels (1/2/3) for derivations.

### Part II — Physics

- [`ch05-gauge-structure.md`](ch05-gauge-structure.md) — **The Emergence of Gauge Structure.** The minimal substratum, $d=3$ selected within A4's lattice/continuum branch by the stated physical inputs and consistency check, the observer-level lattice-wave branch and its staggered factorization, the exact decomposition of the six geometric link directions into $(3,2,1)$, H-link/H-cust as the named bridges from that geometry to a single physical gauge carrier, and the local gauge algebra under the single-copy H-link branch, H-cust and specified charged action, and the spin–taste grading with physical weak chirality conditional on H-χ' and the light-spectrum selection, and the six anomaly conditions forcing, on the nonzero-$Y_Q$ branch and up to normalization, $Y_Q = 1/6, Y_u = 2/3, Y_d = -1/3, Y_L = -1/2, Y_e = -1$ with $|q_p| = |q_e|$ as a theorem.

- [`ch06-matter-content.md`](ch06-matter-content.md) — **The Matter Content and Quantitative Predictions.** Three candidate generations from staggered taste structure, with H-spin', H-χ' and light-spectrum selection for the physical reading. The singlet taste accommodates the supplied Higgs doublet. The gauge-coupling comparison uses the assigned input $1/\alpha_0 = 23.36$, and the stated local algebra has no modeled GUT gauge channel. The chapter classifies the conditional or layered Cabibbo, Koide, fermion-mass, leading PMNS and Higgs comparisons with their individual inputs and precision.

- [`ch07-gravity.md`](ch07-gravity.md) — **Gravity and Cosmology.** Boundary-mode dispersion and the conditional exact de Sitter calibration of $\hbar$ and the Bekenstein–Hawking $1/4$ coefficient. GW250114's fiducial comparison of inferred Kerr areas supports the classical area increase. The $a_0=cH/6$ comparison is conditional and uses an imported factor. The descriptive cosmological-constant distinction concerns a discrepancy of order $10^{122}$. Physical gravitational decoupling requires the open native coupling. A cycle-averaged Page curve on the full product space of the black hole and radiation requires H-scramble and H-decouple, with H-scramble failing for bijections on the full configuration set acting on a definite initial configuration with the bipartition aligned to the configuration coordinates. The near-null Type II reading is compared with separate model fits, and a joint fit to DESI data in that model remains open.

- [`ch08-juno.md`](ch08-juno.md) — **JUNO and the Neutrino Sector.** Compares the leading solar value $\sin^2\theta_{12} = 1/3 - 1/(4\pi^2) \approx 0.308003$ under the stated Cabibbo input, normalization $b_{23}=1$ and Condition 2. The calculation followed the measurement, so the agreement is a retrodiction. The value lies $0.14\sigma$ from direct JUNO and $0.07\sigma$ from the overlapping global fit. The weighted sum is $7/6$ through order $\lambda^2$ under Condition 2. Future comparisons with TM1 and TM2 depend on the tested models and the higher-order remainder.

- [`ch09-universality.md`](ch09-universality.md) — **Universality Classes and External Convergence.** The framework's relationship to other unified-theory programs. Walks through the OI-string equivalence analysis at the matrix-model level and the SM-reproducing compactification catalogue. Literal equivalence fails in the stated matrix-model comparison. A common observational universality class would require separate checks of the observable algebras and channels. Includes external convergence with the Danielson-Satishchandran-Wald horizon decoherence program, and a four-axis structured comparison with conformal (Weyl) gravity as the framework's most developed gravitational-sector sibling (§9.6c): foundations, the two cosmological-constant dissolutions priced against their distinct falsifiers, dark-matter phenomenology with the $z > 1$ BTFR discriminator, and the input-versus-output contrast between the two programs' unifying symmetries.

### Part III — Emergence

- [`ch10-chemistry.md`](ch10-chemistry.md) — **From Substratum to Chemistry.** The structural cascade through orbital structure $SO(3)$, the periodic table, carbon's tetrahedral bonding, the nuclear-atomic scale hierarchy, water's solvent properties, and the thermal window for dynamic chemistry. Complexity §3.3 gives an illustrative viability fraction of about 21% for four parameters under independent log-uniform weights over the chosen ranges, with the selected branch and other parameters fixed.

- [`ch11-origin-of-life.md`](ch11-origin-of-life.md) — **The Origin of Life.** Heredity as C1–C4 memory in a replicator, and the RNA world as an empirically supported hypothesis. RNA serves as both template and catalyst in a single molecular species; in a replicator the four conditions take the forms C1 (catalytic activity, ribozymes), C2 (template stability across replication cycles), C3 (sequence space of $\sim 4^N$), and C4 (template-directed readback: the stored sequence controls subsequent catalysis and replication). Includes prebiotic chemistry pathways (Miller-Urey, hydrothermal vents, surface metabolism).

- [`ch12-evolution-intelligence.md`](ch12-evolution-intelligence.md) — **Evolution, Intelligence, and Self-Reference.** The cascade through evolution to intelligence. Protein conformations, gene regulation and modified environments are candidate records whose readback requires a matched-present contrast. Covers major evolutionary transitions (Maynard Smith-Szathmáry). Boolean universality is mathematical, and its implementation uses suitable materials, fabrication, scalable circuits and memory.

### Part IV — Applications

- [`ch13-quantum-biology.md`](ch13-quantum-biology.md) — **Quantum Biology.** Experimental and model comparisons for photosynthetic energy transfer, cryptochrome and the radical-pair hypothesis, and single-molecule enzyme kinetics. Testing history readback requires a separate matched-present contrast for the stated observable.

- [`ch14-quantum-computing.md`](ch14-quantum-computing.md) — **Quantum Computing.** BQP is identified, under the chapter's explicit model hypotheses, as the computational class accessible to embedded observers in finite deterministic systems satisfying C1–C4. The conditional BQP model theorem is proved in two directions: the lower bound establishes BQP access via the computational-control model's toolkit on Main's representation layer; the upper bound rests on the efficiency and operational-closure hypotheses, including charged conditioning. The quantum (BQP-form) Extended Church-Turing Thesis is recovered as a *conditional theorem* under a global-coverage premise — every physically realizable computation falling under the model. §14.8 develops the framework's silence on the P vs NP question, and for a finite substratum its structural silence — neutrality between both answers, axiom-type analysis of why, for a finite substratum, the silence is structural rather than stipulative, and positioning relative to Aaronson's NP-completeness physical-principle approach. Falsification: any demonstrated super-BQP computation would falsify the global-coverage premise first, the framework only through further argument.

- [`ch15-quantum-engineering.md`](ch15-quantum-engineering.md) — **Quantum Engineering: Hardware, Software, and the BEC Experiment.** Superconducting qubits coupled to two-level systems illustrate a retention model with $\tau_S/\tau_B \sim 10^{-3}$. History readback requires a matched-present history effect. The chapter proposes device- and protocol-specific tests of correlation-aware error correction, phase-sensitive coherence recovery and quantum sensing. It closes with the proposed BEC analogue-gravity experiment and matched controls.

- [`ch16-medicine.md`](ch16-medicine.md) — **Medicine.** Two-half structure. *Conventional pharmacology:* proposed mechanisms and tests in cancer pharmacology, neurodegeneration, antibiotic resistance, immunotherapy, cardiac pharmacology and autoimmune disease. *Epigenetics:* proposed reader/writer/eraser distinctions, cellular reprogramming and cancer methylome classifier comparisons. Rett rescue in adult mice establishes reversibility under that intervention. A wider therapeutic window across reader-writer disorders remains a separate hypothesis.

- [`ch17-bioinformatics.md`](ch17-bioinformatics.md) — **Bioinformatics.** Information-theoretic limits for specified transcriptome-only inputs. Proposes comparisons with multi-modal data, prior biological knowledge and explicit memory states. Molecular-clock overdispersion, fitted rate autocorrelation and the LTEE mean fitness trend are separate statistics. A stochastic Hurst exponent requires a separate analysis. Stasis and rapid change motivate tests of candidate mechanisms.

- [`ch18-beyond.md`](ch18-beyond.md) — **Beyond Quantum Mechanics and General Relativity.** The chapter examines a proposed dynamical origin of the Born rule and possible early-universe deviations. It covers the role of history readback (C4) in distinguishing processes with memory. The section on quantum gravity combines the cosmological-constant reading, the black hole information account and the non-renormalizability reading as framework-level interpretations and conditional results; covariant unification is open (G3). Other topics are the absence of an echo mechanism in the stated exterior trace-out, with ringdown recovery open; the arrow of time, given a special initial condition; cosmic spatial topology; and a conjectural position on consciousness (observation as a necessary but not sufficient condition; the hard problem proper explicitly out of scope).

- [`ch19-open-problems.md`](ch19-open-problems.md) — **Resolved and Open Problems in Fundamental Physics.** A status inventory of standard problems, each with its own status. Conditional or partial treatments cover quantum gravity, the cosmological constant, dark matter and dark energy, the measurement problem, hierarchy, gauge group origin, the generation puzzle, the dark sector budget and the Born rule. Black hole information and strong CP are not resolved. Open obligations include the fermion mass hierarchy, baryogenesis, inflation, the Hubble tension, the cosmological initial state and the selection of the relative quantum evolution.

### Back matter

- [`appendix-a-prediction-status.md`](appendix-a-prediction-status.md) — **Prediction Status Table.** Per-prediction status across the framework: classification (S/C/L/R/P/M/E), confidence level, current empirical match, open issues.

- [`appendix-b-derivations.md`](appendix-b-derivations.md) — **Mathematical Derivations.** Full Stinespring construction; bilinear lattice formalism (Jordan-Chevalley); gap equation relating $\hbar$ to the discreteness scale, $\hbar = c^3 \epsilon^2/(4G\sigma)$; anomaly cancellation calculation; cubic-group decomposition $\mathbf{6} = \mathbf{3} \oplus \mathbf{2} \oplus \mathbf{1}$; lemma chain for the characterization theorem.

- [`appendix-c-objections.md`](appendix-c-objections.md) — **Common Objections and Framework Responses.** Bell's theorem and the adopted branch (ontic parameter dependence, with measurement independence kept and operational no-signaling required); no-go theorems (PBR, Frauchiger-Renner, Colbeck-Renner, Bong-Wiseman); the stochastic-quantum bridge via Barandes correspondence + Stinespring dilation; necessity direction of the characterization theorem; the finite-representative scope; relationship to MWI, Bohmian, QBism; circularity concerns in the gap equation; substratum-emergent operator distinction; meta-objections.

- [`glossary.md`](glossary.md) — defined terms used across the framework.

- [`bibliography.md`](bibliography.md) — full references organized topically.

***

## Relationship to the research papers

This book draws on eleven technical papers in the companion [`../papers/`](../papers/) directory: **Main**, **SM**, **GR**, **Substratum**, **Structure** (core), **Juno** (focused case study), **Methodology** (foundations and philosophy of physics), **Complexity**, **Computation**, **Medicine**, **Bioinformatics** (companion documents). The papers are the primary technical record; the book integrates them into a single narrative with expanded exposition, methodology, common-objection responses, glossary, and bibliography. Each chapter integrates one or more papers — readers wanting the original technical treatment should consult the corresponding paper.

***

## Citation

The accompanying repository is archived on Zenodo with concept DOI [10.5281/zenodo.19060318](https://doi.org/10.5281/zenodo.19060318), which always resolves to the latest version. Specific per-release DOIs are minted at release time.

Please cite the relevant paper if you use the framework or its specific results, and cite this repository if you use or adapt the book or lattice utilities.

## Contact

Alex Maybaum — Independent Researcher  
[LinkedIn](https://www.linkedin.com/in/amaybaum)
