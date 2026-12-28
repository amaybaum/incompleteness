# Embedded Computation in the Incompleteness of Observation Framework
### From Evolution to BQP and the P vs NP Question

**Author:** Alex Maybaum
**Date:** December 2026
**Status:** DRAFT PRE-PRINT
**Classification:** Theoretical Physics / Foundations / Computational Complexity

---

## Abstract

The Observational Incompleteness (OI) framework reproduces the Standard Model's gauge structure conditionally on a cubic-lattice commitment and the hypotheses stated in [2] — its dimension selected by E5–E7 within A4's periodic-lattice class subject to the continuum conditions of [2, §3.1–§3.2], its cubic structure empirically anchored by the observed SU(3) — starting from the two axioms and the definition of embedded observation [1, 2] and traces the structural chain from $(S, \varphi)$ through chemistry to biological evolution [3]. This paper continues the chain from evolution through computation. An embedded observer with general intelligence can construct universal computers given suitable semiconductor materials, controllable circuitry and scalable memory. At each observer's declared interface, a record identifies a target when its supported compatible states agree on the target. This criterion applies to biological and artificial observers.

The framework's computational content is organized by a *conditional BQP model theorem*, stated as the statement of record in §4 of this paper and developed at chapter length in [1, Ch. 14]: under an explicit computational model — a scalable, uniform family of finite implementations with efficient encoding into qubits; efficient state preparation and control; a clock model; efficient measurement; admissible evolutions with uniformly computable local descriptions, polynomial physical time and precision, and polynomial-overhead quantum circuit simulation; noise assumptions under which fault tolerance applies with polynomial overhead; and operational closure — all admissible operations available to the observer within the model are standard quantum instruments (CPTP maps for unconditioned evolution, CP trace-nonincreasing branches for conditioned outcomes), with no additional nonlinear, post-quantum, oracle, or hidden-sector-access operation, and with conditioned branches and postselected preparations charged their physical success-probability/repetition cost (no free postselection: $\mathrm{PostBQP} = \mathrm{PP}$) — the class accessible to an embedded observer satisfying C1–C4 is bounded-error quantum polynomial time, with a lower bound (BQP available in the model) and an upper bound (BQP not exceeded — given operational closure). CPTP representability of the visible dynamics supplies none of those model hypotheses by itself, so no unconditional characterization is claimed. Under a global-coverage premise — every physically realizable computation implemented by a system whose admissible operations satisfy the same operational-closure and efficiency hypotheses — the Extended Church-Turing Thesis holds in its quantum-modified form as a conditional result rather than an empirical conjecture. The paper interprets the conjectured BPP–BQP separation as the cost of marginal-statistics observation rather than as evidence of fundamental quantum-ness.

On the P vs NP question the framework is silent, and for a finite substratum *structurally silent*. We develop this position in detail: the model's conditional BQP ceiling is consistent with either answer; for a finite substratum, the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail asymptotic statements about algorithmic complexity classes without a bridging premise that the candidate axioms do not provide; whether a principled bridging axiom exists is an open question (§6). Section 5.5 compares the distinct limits on proof, computation and inference from records. The OI framework's position is stronger than Aaronson's NP-completeness physical-principle approach [4] at the BQP boundary (where the model specifies a conditional ceiling) and weaker at the P vs NP boundary (where the framework declines to stipulate). We propose three condition-based research directions where the framework's specific substratum structure does provide content for complexity-theoretic refinements *within* the BQP ceiling: geometric structure on the substratum lattice, task-specific quantum advantage and problem globality (with a refined conjecture that BQP advantage is maximized for problems whose hidden structure matches the framework's gauge group), and gauge equivalence as a possible physical account of polynomial-time reducibility. These are framework-relative conjectures inviting investigation, not framework predictions.

---

> **Status — conditional model and conjectural application.** Section 4 gives a BQP characterization under a scalable computational model with efficient quantum control and simulation. Whether OI dynamics supplies that model is open. The computational application depends on this additional physical bridge.

## 1. Introduction

The structural chain from $(S, \varphi)$ through chemistry to biological evolution is developed in the companion paper [3]. The thermal window, organic chemistry, autocatalytic networks within Kauffman's random-catalysis model, template replication, heredity in a template replicator as molecular C1–C4 memory, and Darwinian evolution are traced there in the framework's material-structural mode; whether a template replicator arises is a chemical premise of that chain, and Darwinian evolution requires in addition that its heritable variants differ in reproductive success. The chain has a natural terminus at biological evolution: from there, the next link (information processing → general intelligence → artificial computation) introduces a qualitatively different kind of consequence, in the framework's *informational-structural* mode.

This paper develops that next link. Selection can favor information processing when its fitness benefits exceed its costs. The conditional chemistry of [3] supplies candidate materials for neural signaling. Given suitable materials, techniques and resources, a generally intelligent observer can implement universal computation. An artificial observer embedded in the same substratum has its own observation and control interface. The supported states compatible with its records determine what it can infer from them.

The framework's content on embedded computation is then organized by the conditional BQP model theorem stated in §4 below (with its extended development in [1, Ch. 14]): under the model hypotheses stated there, bounded-error quantum polynomial-time is the computational class accessible to an embedded observer. This is a conditional statement about the *ceiling* of embedded computation, not about its internal structure. On the internal structure — including the P vs NP question — the framework is silent in a precise sense developed here.

The paper's structure: §2 carries the structural chain from evolution to general intelligence, and gives conditions for realizing universal computation. §3 examines what an artificial observer's records identify. §4 states the BQP characterization theorem and its consequences for the Extended Church-Turing Thesis and the conjectured BPP–BQP separation. §5 considers P vs NP, compares the different limits on provability, computability and inference from records, and discusses Aaronson's physical-principle approach. §6 examines why no obvious bridging axiom is available. §7 proposes three condition-based research directions for complexity-theoretic refinements within the BQP ceiling. §8 summarizes what the framework establishes and what it does not.

---

## 2. From Evolution to Intelligence

**Information processing can improve fitness.** In an environment with useful gradients and cycling, selection can favor organisms whose responses improve net reproductive success. A cell that detects and follows a nutrient gradient can gain more resources if the gains offset the costs of sensing and movement. The gradients and costs are environmental and organismal inputs [3, §2.7].

**Neural computation is materially possible.** Known electrochemical signaling uses ions such as Na⁺, K⁺ and Ca²⁺ and channels in lipid membranes. Given the chemistry and molecular organization discussed in [3], amphiphilic molecules can assemble into bilayers. The estimated scale separation [3, §2.5] permits signaling energies small compared with chemical bond energies in suitable systems.

**General intelligence depends on evolutionary history.** The materials and energy regimes permit complex neural circuits. Whether evolution produces general-purpose reasoning depends on the fitness landscape, the costs of the required structures and the available heritable variation. The framework leaves the frequency of that outcome open.

---

## 3. From Intelligence to AI and the Self-Referential Limit

**The structural chain to universal computation.** Given suitable materials, fabrication and control, a generally intelligent observer can build computers using the following physical and mathematical links.

*Band theory.* Standard quantum mechanics applied to electrons in a periodic crystal potential gives Bloch states and energy bands. The periodic diamond-cubic structure of silicon is a material input. Bloch's theorem permits gaps without guaranteeing a suitable one. Applying this description in OI uses the physical correspondence assumed in [2, 3].

*Semiconductors.* In the standard description of crystalline silicon, the valence band is filled and the conduction band is empty at zero temperature. Silicon's approximately 1.1 eV gap gives $E_{\text{gap}} / kT \sim 40$ at room temperature and permits controlled conduction with suitable doping and device geometry. The gap and operating temperature are material and device inputs. The atomic scale $\alpha^2 m_e c^2 \approx 27$ eV sets an electronic energy scale using the coupling and mass values [3, §2.5].

*Doping.* In silicon, substitutional phosphorus is a donor and boron is an acceptor. Controlled doping can produce n-type and p-type regions. These properties reflect the valence structure and the particular material.

*From transistors to universal computation.* A p-n junction can rectify current. Suitable transistor circuits can amplify, switch and implement logic gates. NAND is functionally complete for Boolean logic. With memory and resources that can scale with input size, circuits based on NAND can implement universal computation.

| Step | Content | Status |
|------|---------|--------|
| Band theory | Standard QM with a supplied periodic crystal potential | Bloch theorem |
| Band gap | Filled valence band and a gap in crystalline silicon | Material-specific band structure |
| Semiconductor behavior | Suitable gap and carrier control at the operating temperature | Material and device inputs |
| Doping | Donor and acceptor substitution in silicon | Material-specific mechanism |
| p-n junctions | Interface between p-type and n-type | Structural consequence |
| Transistors | Voltage-controlled p-n junctions | Structural |
| Logic gates | Transistors in series / parallel | Structural |
| Universal computation | NAND is functionally complete, with scalable memory for sequential computation | Mathematical realizability |

The chain from the selected physics to a universal computer uses a suitable semiconductor at its operating temperature, usable fabrication and controls, and scalable memory. The reconstruction theorem [5, §3] identifies the local lattice/gauge invariants fixed by Theorem 23 under its premises. Device design uses the relevant local physics and the material inputs of this section.

**The self-referential loop.** An artificial observer constructed within $(S, \varphi)$ and its designers each have a declared observation and control interface. The exact fixed-basis representation in [Main §3.4] applies to a supplied observable law on a finite alphabet and horizon. Conditional memory requires a C4 readback witness with two positive-probability histories that share the current visible state and have different next-step laws. A shared record law requires an established correspondence between the admitted preparations and controls that preserves the probabilities of corresponding records. Applications to the action scale, the Standard Model and the gravitational and dark sectors use the separate physical premises in [1, Chs. 5–8] and [2]. Direct observation is bounded by the causal structure in a model with a cosmological causal horizon.

A record identifies a target when all supported states compatible with the record agree on its value. With known finite reversible dynamics and specified preparation support, even a proper observer can identify the current state or a future quantity on some passive records [5, Proposition 24.5]. Breuer's self-measurement bound concerns distinguishability when the system includes the observer's own records [13]. At each stage of recursive construction, the attainable inferences depend on the new observer's available records, preparations and controls.

Gödel's incompleteness theorems concern sufficiently strong, consistent, effectively axiomatized theories under their respective hypotheses. Turing's undecidability result concerns the general family of programs and inputs. Given an explicit finite deterministic update and initial state, one can decide halting on that orbit by iterating until it halts or a state repeats. Observational identifiability concerns a target and the records at the declared interface.

**What AI can and cannot do.**

| Capability | Status |
|-----------|--------|
| Reconstruct the local lattice/gauge invariants from observations | Structurally possible under Theorem 23's conditions |
| Build better models of the visible sector | Depends on available records, controls and resources |
| Identify the complete state from retained records | In the passive finite reversible model, requires a single supported compatible state [5, Proposition 24.5] |
| Receive a signal from beyond a cosmological causal horizon | Excluded by the assumed causal partition |
| Build faster computers | Possible given suitable implementations and resources |
| Replace a visible process with nonzero conditional memory by a faithful memoryless (Markov) model at the same horizon | Provably impossible ([Main §3.4]) |
| Recursive self-improvement | Depends on design and resources |

More computation on a fixed record leaves disagreement among its compatible states unresolved. New records and controls can change which states remain compatible.

---

## 4. A Conditional BQP Model Theorem

Section 3 gives conditions under which embedded observers can construct universal computers. The next question is whether there is a structural bound on the *complexity* of computation those constructed devices can achieve. The conditional BQP model theorem — stated here as the statement of record, with its extended development in [1, Ch. 14] — answers this *relative to an explicit computational model*, whose hypotheses are: a scalable, uniform family of finite implementations with efficient encoding into qubits; efficient state preparation and control; a clock model; efficient measurement; admissible evolutions with uniformly computable local descriptions, polynomial physical time and precision, and polynomial-overhead quantum circuit simulation; noise assumptions under which fault tolerance applies with polynomial overhead; and operational closure — all admissible operations available to the observer within the model are standard quantum instruments (CPTP maps for unconditioned evolution, CP trace-nonincreasing branches for conditioned outcomes), with no additional nonlinear, post-quantum, oracle, or hidden-sector-access operation, and with conditioned branches and postselected preparations charged their physical success-probability/repetition cost (no free postselection: $\mathrm{PostBQP} = \mathrm{PP}$). Under these hypotheses, bounded-error quantum polynomial-time is the computational class accessible to an embedded observer satisfying C1–C4; none of the hypotheses follows from CPTP representability of the visible dynamics alone, and each is a modelling commitment, not a consequence of C1–C4. The theorem combines a lower bound (BQP is available to any embedded observer satisfying C1–C4 under these hypotheses; the quantum-computing toolkit can be physically instantiated on the framework's substratum) with an upper bound (BQP cannot be exceeded under the same hypotheses; any super-BQP capability would falsify the conjunction of the framework's commitments with this model, sharpest at the model bridge).

### 4.1 The lower bound

Quantum computation in the standard model is defined through uniform polynomial-size circuit families: every BQP computation, by definition, is specified by such a family over a finite universal gate set — Hadamard, a non-Clifford phase gate such as $T$, and CNOT — with the Solovay–Kitaev theorem supplying efficient approximation of any fixed gate over that set. Generic $n$-qubit unitaries, by contrast, require circuits of size $\Theta(4^n)$ [11] and play no role in the definition. The lower-bound task is therefore to show that the framework's explicit computational model can realize the gates of a uniform polynomial-size family. Main supplies the transition-statistics layer — every finite law admits the fixed-basis unitary representation, and every finite adaptive experiment has a deterministic finite-test shadow [1, Part I] — while the controllability needed to realize chosen gates is the model's contribution: the gauge structure permits the qubit decomposition (a single SU(2) doublet provides the qubit basis), the lattice geometry permits the spatial layout, and §4's control hypotheses supply preparation and gating. Under those hypotheses, any BQP algorithm has a physical implementation on the substratum, and embedded observers can in principle access any problem in BQP.

### 4.2 The upper bound

The upper bound applies to the model's efficient operations. Bounded coupling degree and a finite encoding describe the local system and available registers. The complexity bound uses the additional premise that admissible evolutions have uniformly computable local descriptions, run in polynomial physical time at polynomial precision, and admit polynomial-overhead circuit simulation. Operational closure excludes nonlinear, post-quantum, oracle and direct hidden-sector-access operations. A finite permutation can iterate indefinitely. Completing infinitely many steps in finite physical time would require a separate clock mechanism beyond the stated model.

### 4.3 The combined result

**Theorem (conditional BQP model).** *Assume the computational model of §4: a uniform efficient encoding of substratum configurations into qubits; efficient state preparation and control; a clock model; efficient measurement; explicit precision accounting; noise assumptions under which fault tolerance applies with polynomial overhead; and operational closure — all admissible operations available to the observer within the model are standard quantum instruments (CPTP maps for unconditioned evolution, CP trace-nonincreasing branches for conditioned outcomes), with no additional nonlinear, post-quantum, oracle, or hidden-sector-access operation, and with conditioned branches and postselected preparations charged their physical success-probability/repetition cost (no free postselection: $\mathrm{PostBQP} = \mathrm{PP}$). Then for an embedded observer satisfying C1–C4, every computation the model can host lies in BQP (upper bound, §4.2), and every BQP computation can be hosted (lower bound, §4.1). CPTP representability of the visible dynamics implies none of the model hypotheses.*

BQP is exact for the scalable model. A particular finite realization has a finite resource envelope and implements circuits that fit those resources.

### 4.4 The quantum (BQP-form) Extended Church-Turing Thesis as conditional theorem

The Extended Church-Turing Thesis (ECT) — that any physically realizable computation can be simulated by a probabilistic Turing machine with at most polynomial overhead — has long been treated as an empirical conjecture about the physical universe. The framework's conditional BQP model theorem yields the quantum (BQP-form) ECT — the BQP counterpart of the classical thesis — under the additional global-coverage premise — every physically realizable computation falling under the same operational-closure and efficiency hypotheses — as a conditional result rather than a theorem about unconditioned physical reality, in a modified form: the appropriate computational class is BQP rather than BPP, reflecting the quantum nature of the visible-sector marginal.

This modification has empirical consequences. The conjectured BPP–BQP separation — task-specific quantum advantage for problems like factoring, discrete log, and certain simulation problems — is reframed as the cost of partial observation rather than as evidence that the universe is fundamentally quantum. Under the standard separation conjecture, a BPP-limited classical implementation cannot reproduce all BQP computations efficiently; on the framework's reading, the hidden-sector correlations that enable the conjectured advantage are accessible only through measurement protocols that exploit the substratum's actual structure — quantum hardware exploits these correlations, while classical sampling does not. The observed task-specific quantum advantage — with the strict BPP–BQP separation conjectured, not proved — is read by the framework as evidence about the substratum's structure, not evidence against the framework.

---

### 4.5 The finite-substratum refinement: a ceiling above BQP's floor

The characterization of §4.3 concerns scalable uniform families of finite implementations. For a fixed physical realization, finiteness of the total configuration space is not assumed ([Main] §1.2). Extending the holographic bound on the observed patch to all computationally relevant resources is the additional *patch-budget hypothesis*. The proposed width limit also needs a rate budget, a bridge from elementary substratum updates to classical sampling cost at the specified fidelity, and the hardness assumptions below.

**The forced position.** Any interpretation with a finite classical substratum faces a standard trilemma [7]: either (I) quantum computation encounters a scale ceiling; or (II) the tasks exhibiting quantum advantage possess hidden classical algorithms; or (III) the substratum commands resources exponential in the number of emergent qubits. Option (III) is excluded for the tasks under consideration only if the patch budget and the simulation-cost bridge impose a smaller resource bound than those tasks require. The framework addresses (II) in one respect, by a posit: the substratum measure of a finite representative is taken to be the $\varphi$-invariant measure of maximal entropy ([Main], Lemma 3 and posit (iv) of the posit ledger), which excludes a planted-measure escape — though absence of planted answers is not itself a classical lower bound: the hardness of the relevant sampling rests on standard complexity-theoretic evidence (random-circuit results are assumption-dependent, e.g.\ non-collapse of the polynomial hierarchy), so (II) closes conditionally on those assumptions, while escape by conspiracy would additionally require a planted measure contradicting that posit. What remains, granted the patch-budget and rate hypotheses, the simulation-cost bridge and the complexity assumptions below, is (I): the ceiling is a conditional consequence with its assumptions stated, not an unconditional entailment.

**The scale.** With the patch-budget hypothesis and an assumed rate of at most one update per Planck time per degree of freedom, the substratum budget for a computation of wall-time $T$ is bounded by the holographic patch: $\mathrm{bits}(T) = \pi (cT)^2/l_p^2$ degrees of freedom [10]. This gives $\sim 10^{145}$ operations for a day-scale computation, $\sim 10^{157}$ for thirty years, and $\sim 2 \times 10^{183}$ at the absolute horizon scale. If each admissible substratum computation gives a classical sampling procedure within this operation budget, the same budget bounds the classical sampling resources it can realize. The ceiling therefore sits, under an explicit quantitative assumption — $C_{\mathrm{cl}}(n, \varepsilon) \geq 2^{\alpha n}$ for the chosen circuit ensemble and fidelity criterion, an assumption the cited hardness evidence supports but does not prove — at $n^* \approx \log_2(\mathrm{budget})/\alpha$: with $\alpha = 1$, approximately 480 (day), 520 (decades), 610 (absolute) *full-fidelity, sampling-hard* logical qubits — the operative quantity being fidelity-weighted classical simulation cost, not qubit count.

**What survives and what fails.** Under these premises the binding variable is the classical cost of the specific task. Factoring is subexponential classically (RSA-2048 $\sim 2^{117}$, RSA-4096 $\sim 2^{156}$, both far inside budget): Shor's algorithm at all cryptographically relevant sizes is unaffected, with the crossover near $\sim 86$-kilobit keys. Efficient classical simulation of Clifford circuits gives no exponential-cost wall of this kind. What the ceiling forbids is full-fidelity realization of genuinely exponential-cost tasks — random-circuit sampling and generic highly entangled simulation — beyond $n^* \sim 500$–$600$.

**The signature.** The prediction is qualitatively unlike any conventional noise model: fidelity should track the classical simulation cost of the circuit rather than its size, with degradation onsetting in (for example) T-count beyond the budget scale while structurally comparable Clifford-dominated circuits remain clean. Hardware, on the standard account, is blind to circuit semantics; hardness-correlated failure at fixed gate quality is therefore a discriminating signature. It is separable from the non-Markovian per-gate correction of [Complexity §8.2], which is task-independent bath physics: the two effects constitute distinct walls with distinct scalings.

**Falsification.** Current experiments sit roughly 390 doublings below the ceiling (fidelity-weighted hardness $\sim 2^{95}$ against a day-scale budget of $2^{482}$); nothing yet probes it. Fault-tolerant machines at $\sim 10^3$ logical qubits enter the test zone. Clean absence of hardness-correlated degradation on sampling-hard circuits at that scale — full-fidelity performance where the budget forbids it — falsifies, in order of exposure, the quantitative cost model (the $\alpha$-assumption below), then the complexity-resource bridge, then the patch-budget hypothesis — and only if those survive every repair does the pressure reach the finite classical substratum and [Main].

**Corollary (entanglement dimension).** Under the patch-budget hypothesis, the same budget caps the entanglement dimension available to any physical Bell-type experiment at $2^{S_{\mathrm{patch}}}$: correlations requiring strictly infinite-dimensional (commuting-operator) strategies, whose existence is implied by MIP$^*$=RE, are then physically unrealizable in-framework, and realizable correlations are those approximable by finite-dimensional strategies.

**Conditions.** The statement is conditional on: the patch-budget hypothesis (that the holographic bound caps all computationally relevant substratum resources, not only the observed patch); the assumed update-rate budget and bridge from substratum resources to classical simulation cost at the target fidelity; standard complexity conjectures (no polynomial classical algorithms for the sampling tasks; non-collapse of the polynomial hierarchy); the declared posits (iv)–(v) of the ledger ([Main]), which are what certify the absence of planted structure; the budget arithmetic at order-of-magnitude precision (the exponent is robust; prefactors are not); and the full-fidelity qualification, since the constraint binds fidelity-weighted cost, so low-fidelity demonstrations do not approach it.

---

### 4.6 The depth axis: residual dissipation, the correction fork, and the box

§4.5 proposed a conditional width limit; on the depth axis the framework supplies a residue but no derived bound. The residual dissipation $\mathcal{D}$ ([Main], §3.2 and the scope remarks of §3.5) is a deviation from exact unitarity sourced by the cosmological partition itself, recorded in [Main] as a possible residue without a lower bound. It has two parts: a bath-motion term of order $(\tau_S/\tau_B)^2 \sim 10^{-64}$ at the horizon ratio, and a frozen-bath term set by the spread of the bath-conditioned Hamiltonians, of order $\|V_{\text{int}}\|^2$ and independent of $\tau_B$, whose magnitude for the cosmological partition is not determined. An order estimate of one part is not a lower bound on $\mathcal{D}$. A cap on uncorrected coherent depth of order $1/\mathcal{D}$ would need a positive lower bound on $\mathcal{D}$ and an error model, and neither is supplied; with the bath-motion term alone, such a cap would lie near $10^{64}$ operations at the system's natural clock.

**The correction fork.** Whether quantum error correction removes any depth limit from $\mathcal{D}$ is open. The $\mathcal{D}$-channel is quasi-static — its conditioned Hamiltonian is static over the computation (correlation time $\sim\tau_B$, the Hubble-scale bath memory) — so it presents as a temporally static, largely common-mode coherent error. Such noise is correlated in time and across qubits, so the independence assumptions of the standard threshold theorem do not apply to it. Threshold theorems for correlated and Hamiltonian noise require a locality model and a bound on the coupling norm per location; neither is supplied, and the norm of the frozen-bath term is not determined. Calibration and dynamical decoupling address static coherent errors, and the bath-motion term lies some sixty orders below threshold, but no fault-tolerance verdict on $\mathcal{D}$ follows without an error model for the frozen-bath term.

**The box.** The program addresses four axes: width under the patch-budget, rate and simulation-cost assumptions (§4.5), depth via the residual dissipation considered here, and proposed rate and memory derivations related to the Margolus–Levitin and Bekenstein bounds. A Malament–Hogarth scheme would need a physical mechanism giving the observer access to an infinite computation in finite proper time. Neither a finite configuration space nor indefinite iteration provides that mechanism. Operational closure excludes an oracle from the §4 model.

**Near-term tests.** [Complexity §8.2] proposes tests for memory-bearing device noise. A reported syndrome-level analysis found an aggregate temporal trend. No individual-experiment detections survived multiple-comparison control, and carrier attribution remains open. A controlled test of the reconstructed per-round channel is needed to assess P-indivisibility.

***

### 4.7 Finite precision: carrier growth for a repeated gate

A finite realization has a finite resource envelope (§4.3). For one gate applied repeatedly, the following theorems fix how the carrier of a finite step-local realization must grow with the number of applications and the precision. The benchmark is the single-qubit rotation $R(\theta) = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix}$, prepared in $|0\rangle$ and read in that fixed basis: after $k$ applications, outcome $0$ has probability $\cos^2(k\theta)$. A *finite step-local realization* is a carrier of $n$ states with one fixed bijection $g$, applied once per gate step, a weight $\mu$ and a response $\xi$; its law after $k$ steps is $a_k = \sum_c \mu(c)\,\xi(g^k c)$. The law is *valid* when $\mu$ is a probability vector and $\xi$ takes values in $[0, 1]$. The realization *tracks the gate within $\varepsilon$ to horizon $K$* when $|a_k - \cos^2(k\theta)| \leq \varepsilon$ for every $k \leq K$. The theorems are proved in Lean in one research record, compiled by the record's recipe, not built by CI; each depends only on the axioms `propext`, `Classical.choice` and `Quot.sound`.

**Uniform tracking.** Some finite step-local realization, with real $\mu$ and $\xi$, tracks the gate within some $\varepsilon < 1/2$ at every horizon if and only if $\theta/\pi$ is rational. If $\theta/\pi$ is rational, a finite step-local realization with a valid law reproduces the law exactly at every $k$. If $\theta/\pi$ is irrational, every finite step-local realization has error above $1/2 - \eta$ at arbitrarily late $k$, for every $\eta > 0$; a one-state realization with response $1/2$ has error at most $1/2$ at every $k$ (Lean, research record `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/`: `uniform_iff`, its "only if" direction from `horizon_gap` and its "if" direction from `exact_of_not_irrational`; `coin_le_half`).

**Exact tracking to a finite horizon.** For irrational $\theta/\pi$, a finite step-local realization that reproduces the law exactly for every $k \leq K$, with real $\mu$ and $\xi$, has at least $K + 1$ states, and a $(K + 1)$-state realization with a valid law attains this. The least exact carrier to horizon $K$ is $K + 1$ states, $\log_2(K + 1)$ bits (Lean, research record `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/`: `card_ge_succ_of_exact_to_horizon`, `exact_to_horizon_table`).

**The rate at fixed precision.** For irrational $\theta/\pi$, every $\varepsilon < 1/2$ and every $N$, some horizon $K$ is tracked within $\varepsilon$ by no finite step-local realization on at most $N$ states, with any real $\mu$ and $\xi$. Let $\theta/\pi$ be badly approximable, $|\theta/\pi - p/q| \geq c/q^2$ for all integers $p$ and $q > 0$, with $c > 0$. A valid law on $n$ states that tracks the gate within $\varepsilon < 1/4$ to horizon $K$ satisfies

$$n^2 \;\geq\; 2c\left[\left(\tfrac14 - \varepsilon\right)(K + 1) - E\right], \qquad E = \frac{1}{2|\sin\theta|} + \frac{1}{4|\sin 2\theta|},$$

and for every $\varepsilon > 0$ a realization on at most $\sqrt{\pi K/(c\varepsilon)} + 1$ states with a valid law tracks the gate within $\varepsilon$ to horizon $K$. For fixed $\varepsilon \in (0, 1/4)$ the least carrier over valid laws is therefore of order $\sqrt{K}$. At $\theta = \pi\sqrt2$ ($c = 1/4$) and every $\varepsilon \in (0, 1/4)$, tracking to horizon $K$ with a valid law needs at least $c_0\sqrt{K}$ states for all $K \geq K_0$, with $c_0 > 0$ and $K_0$ depending on $\varepsilon$, and $\sqrt{4\pi K/\varepsilon} + 1$ states suffice. The proved upper bounds depend on the Diophantine type of $\theta/\pi$ at $\varepsilon \in (0, 1/4)$: if $\theta/\pi$ is a Liouville number, then for every $\varepsilon > 0$ and $s > 0$, realizations with a valid law on at most $K^s$ states track the gate within $\varepsilon$ to horizon $K$ along an unbounded sequence of horizons (Lean, research record `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/`: `carrier_unbounded`, `carrier_lower_rate`, `tracks_badly_approximable`, `carrier_lower_sqrt_two`, `sqrt_two_tracked`, `tracks_liouville`).

**Several gates.** Each gate has one fixed bijection, and a word of gates applies them in order. If some word $v$ of a gate set, repeated $m$ times, has outcome-$0$ probability $a + b\cos(2m\theta)$ with $b > 0$ and $\theta/\pi$ irrational, then for every $\varepsilon < b$ and every $N$ there is a length $K$ such that no realization on at most $N$ states tracks every word of length at most $K$ within $\varepsilon$. For the noncommuting pair of $R(\pi\sqrt2)$ and the bit flip $X$, tracking every word of length at most $K$ within $\varepsilon \in (0, 1/4)$ with a valid law needs at least $c_0\sqrt{K}$ states for all $K \geq K_0$, and for badly approximable $\theta/\pi$ the pair of $R(\theta)$ and $X$ is tracked within any $\varepsilon > 0$ by $2(\sqrt{\pi K/(c\varepsilon)} + 1)$ states with a valid law. Noncommutativity of the gates does not by itself (the pair of $R(\theta)$ and $X$) force growth faster than order $\sqrt{K}$ (Lean, research record `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/`: `words_unbounded`, `flipPair_lower`, `flipPair_tracks`).

**Scope.** These are mathematical results about finite carriers with one fixed bijection per gate, applied once per step, and one read in a fixed basis. Finiteness and step-locality are both used: an unbounded counter on $\mathbb{Z}$ with response $\cos^2(n\theta)$ reproduces the law exactly at every $k$, and a finite realization with a valid law, read at a scheduled step $s(k)$ in place of step $k$, tracks the gate within any $\varepsilon > 0$ at every $k$ (Lean, research record `verification/programmes/oi-qm/approximation/finprec-lean-1216-20261206/`: `counter_exact`, `compiled_tracks`). A class of finite realizations whose carrier may grow with the horizon, with the growth declared, is consistent with these theorems; for an irrational gate realized in this way they fix the growth it must declare: carrier growth unbounded in $K$ at every accuracy below $1/2$, which horizon-dependent weights or responses alone do not supply, and, with valid laws, at least of order $\sqrt{K}$ at $\varepsilon \in (0, 1/4)$ for a badly approximable gate. The theorems concern step-local tracking of single gates and gate words; the capacity bounds of the finite operational realization of [Main §3.4] are unchanged by them, the exact bound of $\log_2(K + 1)$ bits lying below the $\Omega(K)$-bit floor stated there for memory-chain families. Open: a power lower bound for $1/4 \leq \varepsilon < 1/2$, where only unboundedness is proved; the growth for the pair of $R(\pi\sqrt2)$ and the phase gate $\mathrm{diag}(1, e^{i\pi\sqrt2})$; finite stochastic and non-invertible step maps; and adaptive choices, intermediate reads and composition with other instruments. Whether OI's substratum realizes a gate in this way is not addressed.

---

## 5. The Internal Structure of BQP and the P vs NP Question

The BQP characterization theorem identifies the *boundary* of computational capability for embedded observers. It is silent on the internal structure of complexity classes inside that boundary. The conventional inclusion chain $\mathrm{P} \subseteq \mathrm{NP} \subseteq \mathrm{PH} \subseteq \mathrm{PSPACE}$, with BQP positioned somewhere within PSPACE and conjectured to contain BPP strictly, is unmodified by the framework's content.

### 5.1 The location of P vs NP within the framework

The conventional inclusions $\mathrm{P} \subseteq \mathrm{BPP} \subseteq \mathrm{BQP}$ place P inside BQP. Efficient witness verification for NP gives a computation in P for the supplied witness. Whether $\mathrm{NP} \subseteq \mathrm{BQP}$ remains open. The conditional BQP ceiling leaves both this containment and P vs NP open.

### 5.2 The neutrality result

The framework's commitments do not entail either P = NP or P ≠ NP. Two cases:

*Case 1: P ≠ NP* (the conventional expectation). P is inside BQP while the NP–BQP relation remains open; no efficient general solution is known for NP-complete problems; quantum advantage (Shor's algorithm and related results) places specific NP problems inside BQP without placing all of NP inside either BQP or P, consistent with the standard conjectures.

*Case 2: P = NP* (the surprising case). A polynomial-time algorithm for an NP-complete problem operates on a classical Turing machine; its outputs are in P, and by inclusion in BQP. The framework's BQP ceiling is unchanged: the new algorithm provides additional computational reach for embedded observers but does not exceed BQP. The framework would not be falsified by this discovery.

The conditional ceiling is compatible with either answer to P vs NP. A proof of P = NP would put NP inside P and hence inside BQP, while a proof of P ≠ NP would leave NP's relation to BQP open.

### 5.3 Relation to gauge vs computational incompleteness

The framework's Methodology paper [8, §19] distinguishes *gauge incompleteness* (the question has no answer-bearing content; no observation could distinguish) from *computational incompleteness* (a definite fact exists but is unreachable through finite observation). The distinction bears on P vs NP carefully.

P vs NP is a determinate mathematical question with a definite answer — the abstract fact about whether a polynomial-time algorithm for SAT exists is either true or false, even though we do not know which. The question is not vacuous in the gauge sense (it has answer-bearing content). What the framework's content adds is that the determinate mathematical answer, whichever it is, is *physics-invariant* relative to the framework: the same empirical content (BQP as the ceiling) is consistent with both answers. This is weaker than gauge — not "no fact of the matter" but "the fact carries no consequence for the framework's empirical claims." The framework is uncommitted on P vs NP, and a mathematical proof of either answer would leave the framework's empirical predictions unchanged.

### 5.4 The silence is structural, not stipulative

The foundations describe embedded observation, the partition and the boundary of observational access. The conditional computational ceiling additionally uses §4's asymptotic model. The resulting bound leaves the relation of P and NP open.

P vs NP is a question about the existence of polynomial-time algorithms for NP-complete problem families, defined asymptotically over inputs of unbounded size. For a finite substratum, the framework's axiomatic content concerns finite physical structures (with possibly unbounded history but always finite at any moment). The bridge between these two domains has a structural gap: physical-substrate axioms about finite structures do not entail asymptotic statements about algorithmic complexity classes without an additional bridging premise that the axioms themselves do not provide.

For a finite substratum, the framework's silence on P vs NP is therefore not a chosen agnosticism nor a residual of incomplete development — it is a feature of what kind of question P vs NP is, relative to what kind of content the framework's axioms deliver. A foundational program whose axioms *did* constrain P vs NP would require axioms of a different type, bridging physical substrate to asymptotic algorithmic structure directly.

A positive complement to this silence is worth noting briefly. A finite substratum — one with finitely many tokens at any moment — sits naturally with *resource-bounded* complexity theory (specific input sizes, specific resource bounds) rather than with asymptotic complexity theory (limits as input size $n \to \infty$). Asymptotic complexity classes are mathematical idealizations defined over unbounded input families; their physical referent in a finite substratum is necessarily indirect. Resource-bounded complexity, by contrast, asks for inputs of specific bounded size what the cost of solving specific problems is — closer to actual computational practice, since real computers solve specific instances rather than asymptotic families. The framework is silent on asymptotic P vs NP because the question lives in the mathematical access mode; within the physical access mode the framework natively addresses, the relevant complexity questions may be more fruitfully posed as resource-bounded questions about specific embedded-observer architectures. This is not a refutation of asymptotic complexity theory — asymptotic theory is the natural setting for the mathematical access mode — but it identifies where the framework's own complexity content might productively engage with complexity theory: in fine-grained / parameterized / resource-bounded complexity rather than at the asymptotic P vs NP boundary.

### 5.5 Limits on proof, computation and observation

The limits compared in [1, Ch. 12 §12.8] concern different questions.

- **Gödel.** Under their respective hypotheses, the incompleteness theorems establish undecidable arithmetic statements and limits on proving consistency within sufficiently strong, consistent, effectively axiomatized theories.

- **Turing.** Undecidability concerns the general halting problem over programs and inputs. An explicit finite deterministic orbit admits the recurrence test in §3.

- **OI.** Inference fails for a target when supported states compatible with the same record disagree on that target. The record and the support are relative to the admitted interface and preparation (§3).

- **Deutsch.** The claim that explanatory knowledge can keep growing is epistemological.

P vs NP concerns the internal complexity of computable problems. Its relation to the model's BQP boundary depends on complexity-class containments outside the theorem, including the open question of whether NP is contained in BQP.

### 5.6 Position relative to Aaronson's physical-principle approach

Aaronson [4] has argued that the physical universe respects the principle that NP-complete problems are not solvable in polynomial time on physically realizable hardware — that $\mathrm{P} \neq \mathrm{NP}$ holds with the status of a physical principle. The OI framework is stronger and weaker than this position in different directions:

- **Computational ceiling:** §4 gives an exact BQP bound under its control, efficiency and operational-closure model.

- **Weaker:** the framework declines to commit to $\mathrm{P} \neq \mathrm{NP}$ itself, where Aaronson's principle entails it. Aaronson posits $\mathrm{P} \neq \mathrm{NP}$ as a physical principle rather than deriving it from physical axioms, because, for a finite substratum, the latter cannot deliver it; the OI framework's structural silence on P vs NP is the principled version of this same observation.

The two positions are complementary rather than competing. Aaronson's physical-principle approach captures an intuition about physical realizability that is consistent with the framework's BQP ceiling but goes further by stipulating the answer to P vs NP. The framework declines to stipulate, on grounds that, for a finite substratum, the stipulation is not derivable from physical-substrate axioms.

---

## 6. Bridging Axioms: Why None Are Obviously Available

It is natural to ask what additional axiom would close the gap between physical-substrate content and asymptotic complexity-class content. Several candidate forms are available, each illustrating the structural difficulty:

*A computational-irreducibility axiom* asserting that most NP-complete instances admit no shortcut faster than brute-force enumeration would force $\mathrm{P} \neq \mathrm{NP}$ if made precise. The precise version, however, tends either to reduce to a complexity-class statement (rendering the axiom circular) or to lose its bite.

*A computational-manifestation axiom* asserting that complexity classes have physical instantiations would force conclusions about P vs NP only if combined with further constraints on what is physically realizable. Those constraints are essentially the question itself in disguise.

*A direct bridging axiom* positing a bound on physically realizable computation — e.g., "all physical computation is in P" or "no physical process solves NP-complete problems in polynomial time" — would settle P vs NP by stipulation rather than derivation. This is the structure of Aaronson's physical-principle move, and it is posited as a principle rather than derived from physics axioms precisely because, for a finite substratum, the latter cannot deliver it.

The structural feature common to these candidates is that the bridge from "finite physical structure at each moment" to "asymptotic algorithmic complexity over all input sizes" requires content that the standard repertoire of physical axioms does not contain. Whether a principled bridging axiom exists — one that is independently motivated rather than question-begging, and that does not collapse to a known open conjecture — is itself an open methodological question. The framework's stance is that the BQP characterization uses the explicit model's scalability and control hypotheses, and that internal complexity-class structure (including P vs NP) is the domain of mathematical complexity theory rather than of physical foundations.

---

## 7. Beyond Axioms: Conditions and Framework-Relative Refinements

The previous section's negative result — that, for a finite substratum, physical-substrate axioms do not bridge to asymptotic complexity content — should not be read as foreclosing all framework-relative complexity-theoretic content. The framework's structural commitments suggest content not at the *universal* P vs NP boundary but at framework-relative *conditional* boundaries within the BQP ceiling. These are research directions where the framework's specific substratum structure (cubic lattice, gauge group, partition structure) does provide content.

We sketch three such directions, each of which is a framework-relative refinement rather than a universal complexity-theoretic claim. The framework predicts none of them as new theorems; each is offered as a structurally motivated conjecture inviting complexity-theoretic investigation.

### 7.1 Geometric structure on the substratum lattice

NP-complete problems vary in the extent to which their constraint structure can be embedded into the substratum's cubic lattice geometry. Problems with locally-bounded constraint structure on cubic-lattice-embeddable graphs (planar 3-SAT, lattice-Ising models, certain graph problems) admit natural substratum representations; problems whose constraints require highly nonlocal couplings do not. The framework's conjecture in this direction is that lattice-local NP-complete problems admit *physical solution protocols* whose complexity reflects the locality structure — specifically, that physical implementation of such protocols incurs no overhead beyond the local-constraint structure, while nonlocal protocols incur overhead proportional to the nonlocality. This is not P vs NP; it is a refinement of how *implementation cost* on the framework's substratum varies with problem geometry. It connects to existing complexity-theoretic work on planar variants of NP-complete problems and on local Hamiltonian complexity [9].

### 7.2 Task-specific quantum advantage, hidden group structure, and the $\mathrm{SU}(2)$-compatibility refinement

Existing complexity-theoretic evidence suggests that task-specific quantum advantage is strongest for problems with strong global structure (factoring, discrete log, hidden-subgroup problems) and smallest for problems with primarily local structure (where classical heuristics often perform well). The framework's partition architecture suggests a structural reason for this correlation: BQP advantage derives from exploiting hidden-sector correlations that are induced by nonlocal substratum couplings, and nonlocal substratum couplings are precisely what global problem structure requires. The base conjecture is that task-specific quantum advantage correlates structurally with the *globality* of the problem's hidden-sector dependence.

A sharper structural reading is available when the conjecture is restricted to its appropriate scope and tested against the catalog of known BQP advantages.

**Scope restriction.** The conjecture as stated applies to *decision and search* problems with identifiable group-theoretic hidden structure — the hidden-subgroup problem (HSP) family and its relatives. Sampling problems (boson sampling, random circuit sampling) constitute a structurally distinct class whose advantage derives from sampling-vs-decision separations rather than from extracting hidden group properties; the framework's structural reasoning does not directly engage them, and they are left outside the conjecture's scope. Within the in-scope class, the conjecture's testable content survives.

**Survey against the known advantage catalog.** The known task-specific quantum advantages with identifiable group-theoretic structure span several distinct epistemic types — proven query-model separations, polynomial-time quantum algorithms with conjectured classical hardness, BQP-complete estimation problems, and subexponential speedups — and cluster as follows: Shor's factoring (HSP on $\mathbb{Z}_n^*$, abelian; a polynomial-time quantum algorithm with classical hardness conjectured, not proved), discrete log (HSP on cyclic groups, abelian; the same status), period-finding (HSP on $\mathbb{Z}$; the same status), Simon's problem (HSP on $(\mathbb{Z}_2)^n$, abelian; a proven exponential query-model separation), Deutsch-Jozsa ($(\mathbb{Z}_2)^n$; a query-model result only — a bounded-error randomized classical algorithm needs just constantly many queries, so it witnesses no exponential bounded-error advantage), Forrelation (Fourier-correlation on $(\mathbb{Z}_2)^n$; a proven query-model separation, not an unrelativized $\mathrm{BPP} \neq \mathrm{BQP}$), and Jones polynomial estimation at roots of unity (Aharonov-Jones-Landau 2006, a BQP-complete estimation problem, with hidden structure in the braid-group representations factoring through $\mathrm{SU}(2)_q$). On the negative side, large symmetric groups $S_n$ and dihedral groups $D_n$ for large $n$ — both nonabelian with complex representation theory — have no known polynomial-time quantum algorithm despite extensive investigation — for the dihedral case Kuperberg's algorithm runs in subexponential $2^{O(\sqrt{\log N})}$ time [12], a subexponential speedup rather than an exponential advantage; this is the empirical state of the nonabelian HSP problem.

**The $\mathrm{SU}(2)$-compatibility refinement.** The structural reason behind this clustering becomes visible when one notes that the observer's gate toolkit — the framework's $\mathrm{SU}(2)$ representation structure with model-supplied controllability (Chapter 1 of [1] gives the representation; §4's hypotheses the control) — is built from $\mathrm{SU}(2)$-based operations: qubits are $\mathrm{SU}(2)$-doublet representations; the universal gate set (Hadamard, $T$, CNOT) acts on these doublets. The quantum Fourier transform — the workhorse of HSP-style algorithms — is efficiently implementable for groups whose representation theory factors through $\mathrm{SU}(2)$-compatible structure: abelian groups embedding in $\mathrm{U}(1)$ (Shor, discrete log, period-finding), elementary 2-groups via $\mathrm{SU}(2)$-derived $\mathbb{Z}_2$ structure (Simon, Deutsch-Jozsa, Forrelation), small symmetric groups via low-dimensional $\mathrm{SU}(n)$ embeddings, tractable nonabelian groups (affine, Heisenberg) with abelian-normal structure, and groups with quantum deformations of $\mathrm{SU}(2)$ representation theory (Jones polynomial via $\mathrm{SU}(2)_q$). Groups whose representation theory does not factor through $\mathrm{SU}(2)$-compatible structure — large $S_n$, large $D_n$, generic non-Lie combinatorial groups — appear to be precisely the cases where exponential quantum advantage is elusive.

**Refined conjecture (v5):** *Within the class of decision and search problems with identifiable group-theoretic hidden structure, exponential BQP advantage correlates with whether the hidden group's representation theory is $\mathrm{SU}(2)$-compatible — that is, factors through $\mathrm{SU}(2)$ representations or their quantum deformations in a way that the framework's $\mathrm{SU}(2)$-based quantum toolkit can efficiently access. The framework's broader gauge group $\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1)$ determines what physics is; the BQP-advantage correlation connects specifically to $\mathrm{SU}(2)$ via the $\mathrm{SU}(2)$ representation structure on which the model's toolkit is built.*

This is the structural reading of the task-specific-advantage pattern that the framework's content suggests. It survives the survey against known BQP advantages (twelve cases, all in-scope cases consistent), accommodates the tractable / intractable boundary in nonabelian HSP, and uses the admitted fixed-basis representation and the model-supplied control assumptions. The conjecture is silent on sampling-style advantages (boson sampling, random circuit sampling) by scope, not because the framework is inconsistent with them. The internal investigation supporting this refinement is recorded in the framework's working archive (record §B.2.191).

Three concrete checks remain testable. (1) The known exponential-BQP-advantage decision/search problems should all admit hidden structure factoring through $\mathrm{SU}(2)$-compatible representation theory. (2) The tractable-vs-intractable boundary in nonabelian HSP should correspond to whether the hidden group has $\mathrm{SU}(2)$-compatible representation theory or doesn't. (3) New BQP-advantage decision/search problems should be most discoverable by looking for hidden group structures with $\mathrm{SU}(2)$-compatible representation theory, including quantum-deformation variants. None of these is established by the framework; each is a structurally motivated conjecture inviting complexity-theoretic investigation. The framework's contribution is to suggest a specific structural reason — the $\mathrm{SU}(2)$-based, model-supplied toolkit construction — behind the empirical concentration of BQP advantage on the specific group structures it concentrates on, given the representation and control assumptions.

### 7.3 Gauge equivalence and complexity-theoretic reductions

The framework's substratum gauge group $\mathcal{G}_{\text{sub}}$ partitions the space of bijections into equivalence classes; the gauge group includes hidden-state relabeling, alphabet change (under the alphabet-size hypothesis; [5, §4, Theorem 24(ii)]), and decoupled ancillary enlargement ([5, §4, Theorem 24(iii)]). A natural question is whether $\mathcal{G}_{\text{sub}}$ has an image in the space of polynomial-time reductions among NP-complete problems. If gauge equivalence at the substratum level corresponds (in some precise sense) to mutual polynomial-time many-one reducibility at the algorithm level, the framework's gauge structure would provide a *physical* account of why NP-complete problems are reducible to each other. The proposed correspondence is open. One-way many-one reducibility is a preorder. Mutual reducibility gives an equivalence relation.

### 7.4 Conditions and the right kind of research question

The pattern across the three directions in §7.1–§7.3 is that the framework's specific structure suggests *conditional* complexity-theoretic claims — claims of the form "for problems satisfying condition $X$ (lattice-locality, global structure, gauge-equivalence to another problem), the framework's structure suggests a specific complexity-theoretic behavior." This is the appropriate level at which the framework engages complexity theory: not by attempting to bridge to universal questions like P vs NP, but by suggesting how the framework's specific substratum architecture refines the internal landscape of BQP.

These conditional refinements are not predictions of the framework in the sense of the SM observable predictions [2, §7]; they are research directions opened by the framework's substratum structure. Some may be productive, others may not. The framework's contribution is to identify them as natural questions given its structure, not to resolve them.

---

## 8. What the Framework Establishes and What It Does Not

Summarizing the paper's content:

*The framework establishes (theorems):*

- Under the explicit computational model of §4, BQP is the computational class accessible to embedded observers satisfying C1–C4 (conditional BQP model theorem, §4; extended development in [1, Ch. 14]).
- The Extended Church-Turing Thesis (in BQP form) is a conditional theorem under the global-coverage premise together with §4's computational model, the coverage carrying the universal quantifier — not an empirical conjecture, not a bare consequence of C1–C4, and not of embeddedness.
- The paper proposes an interpretation of the conjectured BPP–BQP separation as the cost of restricting access to classical stochastic computation. The query-model separations and conjectured unrelativized separation have the distinct scopes discussed in §7.2.
- In a known finite reversible model with a specified preparation, a passive record identifies a target when all supported states compatible with the record agree on the target [5, Proposition 24.5]. Some records identify a current state or a future quantity for a proper observer. Shared record laws require a record-preserving correspondence between the admitted interfaces (§3).
- For finite carriers with one fixed bijection per gate and a fixed-basis read, a single-qubit rotation $R(\theta)$ is tracked within some accuracy below $1/2$ at every horizon if and only if $\theta/\pi$ is rational; for irrational $\theta/\pi$, exact tracking to horizon $K$ needs $K + 1$ states, and for badly approximable $\theta/\pi$ the least carrier tracking within $\varepsilon \in (0, 1/4)$ with a valid law is of order $\sqrt{K}$ (§4.7; mathematical results about this carrier model).

*The framework does not establish (silences):*

- P vs NP and whether NP is contained in BQP remain open under the model.
- Universal complexity-theoretic claims that would require bridging physical-substrate axioms to asymptotic-algorithmic content. For a finite substratum, the bridge does not appear achievable from physical-substrate axioms alone.

*The framework opens (research directions):*

- Geometric refinements based on substratum lattice structure (§7.1).
- task-specific quantum-advantage structure correlating with problem globality (§7.2).
- Gauge equivalence as a possible physical account of polynomial-time reducibility (§7.3).

The division of labor is the appropriate one between the framework and complexity theory. The framework's content is a structural theorem about the computational ceiling for embedded observers and a set of research directions opened by the substratum's specific structure; standard complexity theory's content is about the internal structure of classes inside that ceiling. The two are complementary rather than competing.

---

## Acknowledgements

The author thanks the broader community of foundational thinkers in quantum computing and complexity theory whose work this paper engages — particularly Aaronson [4], whose framing of P vs NP as a physical principle clarified what the OI framework should and should not aspire to claim.

AI assistance in preparing this work is disclosed at\
<https://github.com/amaybaum/incompleteness#ai-assistance>.

## References

[1] A. Maybaum, *The Incompleteness of Observation*, (2026).

[2] A. Maybaum, "The Standard Model from a Cubic Lattice," (2026).

[3] A. Maybaum, "Structural Consequences of Observational Incompleteness: From Chemistry to Evolution," (2026).

[4] S. Aaronson, "NP-complete problems and physical reality," *ACM SIGACT News* **36**, 30 (2005); arXiv:quant-ph/0502072.

[5] A. Maybaum, "The Substratum Construction: Reconstruction, the Substratum Gauge Group, and the Synthesis of Quantum Mechanics with General Relativity," (2026).

[6] M. Davis, "The myth of hypercomputation," in *Alan Turing: Life and Legacy of a Great Thinker*, ed. C. Teuscher (Springer, 2004), pp. 195–211.

[7] S. Aaronson, *Quantum Computing Since Democritus* (Cambridge University Press, 2013).

[8] A. Maybaum, "Methodology and Foundations of the Incompleteness of Observation Framework," (2026).

[9] J. Kempe, A. Kitaev, and O. Regev, "The complexity of the local Hamiltonian problem," *SIAM Journal on Computing* **35**, 1070 (2006); arXiv:quant-ph/0406180.

[10] S. Lloyd, "Computational capacity of the universe," *Phys. Rev. Lett.* **88**, 237901 (2002); arXiv:quant-ph/0110141.

[11] V. V. Shende, S. S. Bullock, and I. L. Markov, "Synthesis of quantum-logic circuits," *IEEE Trans. Computer-Aided Design* **25**, 1000 (2006); arXiv:quant-ph/0406176.

[12] G. Kuperberg, "A subexponential-time quantum algorithm for the dihedral hidden subgroup problem," *SIAM J. Comput.* **35**, 170 (2005); arXiv:quant-ph/0302112.

[13] T. Breuer, "The impossibility of accurate state self-measurements," *Philosophy of Science* **62**, 197–214 (1995).
