# #1245 E3-VOL, Stage 0′: justification memo on the readings of E3

## Status

- **What this is.** The Stage 0′ memo of the accepted E3-VOL plan (PLAN.md and EVIDENCE.md, rev2, commit `20132a87094499bff857c95cfcbcae453d888c6f`, branch `research/e3-vol-1245-20261130`, directory `verification/programmes/gravity/e3-vol-1245-20261130/`). For each option of Q-E3 it sets out what the option means physically, which object of the model it would apply to, what the cited sources establish about it and under which hypotheses, its justification status, and what follows from it as a reading. It answers the plan's central question: which quantity the cited holographic bounds constrain, and whether OI defines that quantity independently.
- **What it is not.** It selects no reading and makes no recommendation. It classifies no consumer and states no consequence for any consumer site. It proposes no manuscript text. Model compatibility is not part of any reading's justification here. Where a reading's conflict with the selected model is mentioned, it is labelled a finding of mathematical possibility about a conjunction, as the plan requires.
- **Authorization.** Owner `amaybaum`, 2026-11-30, recorded at #1245 comment 7276206430, verbatim in its relevant lines: "Approved: execute Stage 0 of the E3-VOL plan at "20132a87". … Approved: prepare the Stage 0′ justification memo. Keep L10 separate from the entropy interpretation of E3. Do not select an E3 reading until the justification memo has been reviewed. Stages 1–5 remain unauthorized."
- **Owner safeguard** (owner `amaybaum`, 2026-11-30, quoted in the plan): "Do not choose between state count and entropy merely because one interpretation preserves more existing conclusions. Determine what each interpretation physically means, which is justified, and what consequences follow. Allow the possibility that neither interpretation is currently sufficient." Accordingly, the number of statements a reading would keep, the standing of any headline relation and the survival of the selected model are not weighed anywhere below.
- **Evidence level.** Model-written; unreviewed. Paper-level reading of the corpus and of the literature listed in section 8; hand arithmetic only. No computation, enumeration, Lean build or test was run. This memo needs independent non-author review before the owner relies on it (owner record above).
- **Pin.** Corpus line numbers are at `main` `73341899b6b1d65c7ca9b60b763b18e5c9c93102` (the plan's pin). The plan commit changes no file under `papers/` or `book/` relative to that pin.
- **Register.** No physical postulate is introduced and no premise is adopted.

## Goal link (§A.47)

- **Item served.** #1245 (tier High).
- **What the work would decide for it.** It informs, and does not take, the owner's answer to Q-E3: what each candidate reading of E3 physically states, for which object, and how far the cited sources justify it. It is not revised once results are in.

***

## 1. Scope and method

The plan's Stage 0′ specification (PLAN, Stage 0, "Stage 0′ (default)") asks for: what each cited source proves and under which assumptions (Bousso's review for the covariant entropy bound's light-sheet and energy conditions; Bao-Carroll-Singh for the dimension reading; Cohen-Kaplan-Nelson for the volume-versus-area tension and its admissible-state restriction; Harlow-Usatyuk-Zhao and Akers et al. on what fixes the Hilbert-space dimension); whether "effectively distinguishable" or an admissibility criterion is defined anywhere in the corpus (§A.19 search); and which object of the model each option would apply to. The authorization adds the Bekenstein bound and 't Hooft and Susskind to the list of bounds to check against their own statements.

"What follows" is stated at the level of the reading: its logical relations to the other readings, what it would and would not constrain, and what it would need. It is not stated for consumer sites; that is Stage 2's output under the reading the owner chooses.

Three distinctions are kept (PLAN, "Three distinctions"): mathematical possibility, physical selection, operational realization. Sections 3 and 4 concern physical selection (justification). Statements of mathematical possibility are marked **[possibility]**.

## 2. The text under question

`papers/Substratum.md:82`: "(E3) **Finite boundary entropy.** The entropy of any bounded region is finite and scales as the area of its boundary. This is a theoretical input — the holographic bounds [1, 2], which are not themselves observed — applied to the cosmological horizon, whose finite area makes the bound apply." [1] is Bousso, "The holographic principle", Rev. Mod. Phys. 74, 825 (2002); [2] is Bao, Carroll and Singh, "The Hilbert space of quantum gravity is locally finite-dimensional", Int. J. Mod. Phys. D 26, 1743013 (2017) (`papers/Substratum.md:567`, `:569`; the same paper is [26] at `papers/GR.md:980`, cited at GR:589).

E3 sits in a list of empirical inputs that the Substratum paper describes as "structural facts about observed physics" (`papers/Substratum.md:229`, Remark on finite observation sets, which lists "the holographic entropy bound" among them).

Two features of the sentence bear on every reading:

- **"Scales as the area" is stronger than what the sources state.** Every bound examined in section 3 is an upper bound ($\le A/4$). None states that the entropy of an arbitrary bounded region scales as its area. The bound is attained by a black hole or horizon; 't Hooft's own estimate for gravitationally stable, non-collapsed field configurations inside a surface of area $A$ is $S \lesssim A^{3/4}$ ('t Hooft 1993, eq. (8)), and Cohen-Kaplan-Nelson give $S_{\max}\simeq S_{\rm BH}^{3/4}$ for states describable by effective field theory (CKN, eq. (3)). The sources support "is bounded by $A/4$", not "scales as". This is a claim/evidence finding about Sub:82 itself; it is recorded, not corrected.
- **"Finite" holds for the sources' quantity, not for every entropy of a region.** In continuum quantum field theory the fine-grained von Neumann entropy of a region is infinite (Bao-Carroll-Singh, first sentence of the essay); the bounds concern matter or thermodynamic entropy, or a vacuum-subtracted entropy (section 3).

## 3. The central question: what do the cited bounds constrain?

Each entry states the bounded quantity, the object, the hypotheses, and the support level, from the source's own text (section 8 records what was read and at what level).

**3.1 Bekenstein (1981).** $S \le 2\pi E R/(\hbar c)$, for a complete system of total energy $E$ (rest mass included) fitting in a sphere of circumferential radius $R$, with gravity weak enough that a slicing exists in which the system is at rest and space is almost Euclidean (Bousso 2002, eq. (2.9) and §II.B). $S$ is the matter system's thermodynamic or statistical entropy. The bound is energy-conditioned; an area bound follows only after adding gravitational stability ($E$ at most the mass of a black hole of radius $R$), which gives the spherical bound $S\le A/4$ (Bousso §II.C, §III.D). Whether the generalized second law implies the Bekenstein bound is described in the review as controversial (§II.B.2). A precise quantum-field-theory form (Casini 2008) bounds a vacuum-subtracted entropy of a state reduced to a region by a vacuum-subtracted modular energy, and holds by positivity of relative entropy. Quantity: **entropy of a physical matter state, given its energy and size, in a weakly gravitating regime.**

**3.2 Spherical bound and the 't Hooft-Susskind counting.** 't Hooft (1993, pp. 4–6) asks how many mutually orthogonal states of "all possible field and metric configurations" inside a closed surface there can be, restricted to energies below the black-hole limit so that the states remain observable from outside (energy less than a quarter of the linear size). A field gas gives $S\lesssim A^{3/4}$; the maximum, $A/4$, is attained by the largest black hole that fits. Susskind (1995, §1) starts from "a 3 dimensional lattice of spin like degrees of freedom" at Planck spacing, with $\log N(V) = V\log 2/l_p^3$ (eqs. (1.1)–(1.2)), and states that "most of the states described in eq.(1.2) have energy so large that a black hole would form", so that the maximum entropy is the area (eq. (1.3)). Both then adopt a further, explicitly radical interpretation: all phenomena in the region can be described by degrees of freedom on its boundary, about one bit per Planck area. Quantity: **the number of independent quantum states of the complete (fundamental) description of the region, restricted to gravitationally admissible configurations**; and, in the holographic interpretation, a conjectured bound on the fundamental description's degrees of freedom. A volume-extensive Planck lattice of independent site variables is the sources' own example of a description that over-counts.

**3.3 Bousso's covariant entropy bound (CEB) and holographic principle (Bousso 2002).**

- *Statement.* For any codimension-2 surface $B$, the entropy on any light-sheet $L(B)$ does not exceed $A(B)/4$ (eq. (5.1)). A light-sheet is a null hypersurface generated by light rays orthogonal to $B$ with non-positive expansion everywhere, $\theta\le0$ (eq. (5.4)), terminated at caustics.
- *What "entropy" is.* The entropy of matter on the light-sheet (§V.C.1): for an isolated weakly gravitating system, its thermodynamic entropy or the logarithm of the number of accessible quantum states under macroscopic constraints; in cosmology the integral of an entropy density; long-wavelength modes not fully contained on $L$ are excluded. Black-hole entropy may be included under stated conditions.
- *Hypotheses.* Approximately classical geometry (§V.D.2); the null energy condition and the causal energy condition for every matter component (§V.D.1; the dominant energy condition is mentioned as a stronger alternative). "There is no fundamental derivation of the covariant entropy bound" (§V.A). Flanagan-Marolf-Wald proved it under either of two sets of sufficient conditions, which are "not implied by any fundamental law of physics" and assume, in the second set, an absolute entropy flux vector obeying two local inequalities (§VI.B, eqs. (6.12)–(6.13)). Bousso, Casini, Fisher and Maldacena (2014) proved a generalized form for the vacuum-subtracted von Neumann entropy on light-sheets, for free fields with small gravitational backreaction, without assuming the null energy condition (abstract level).
- *What it is not.* The spacelike bound "entropy in a spatial volume $\le$ area of its boundary" is false in general; flat FRW cosmology violates it for regions with $R \ge 3/(4\sigma)$ (Fischler-Susskind, Bousso §IV.B, eqs. (4.2)–(4.4)), as do closed universes and collapsing stars.
- *The holographic principle* (§VIII.B, eq. (8.1)) is a separate, stronger statement: an underlying unified quantum theory must produce geometries in which "the number of independent quantum states describing the light-sheets of any surface B is manifestly bounded by the exponential of the surface area", $N[L(B)]\le e^{A(B)/4}$. It is presented as a principle inferred from the bound's universality, not as a result. §VIII.C states that it exposes local field theory as "a highly redundant effective description", and that a local theory could be rendered holographic only "if an explicit gauge invariance was identified, leaving only as many physical degrees of freedom as dictated by the covariant entropy bound"; it names 't Hooft's classical, dissipative, limit-cycle approach as one such programme, in which "the emergence of an area's worth of physical degrees of freedom has yet to be demonstrated".
- *De Sitter.* In a spacetime approaching de Sitter in the future (dS+), "the entropy available to any observer cannot exceed (3π times) the inverse cosmological constant" (§IX.E.3), obtained from the generalized second law with the final horizon entropy; for positive $\Lambda$ generally, the result relies on spherical symmetry and the causal-diamond definition of the observable region, and "a fully satisfactory classification of spacetimes with finite entropy remains an outstanding problem" (§IX.E.4). Hand arithmetic: $3\pi/\Lambda = \pi R_{\rm dS}^2 = A/4$ with $R_{\rm dS}^2=3/\Lambda$, so this is the de Sitter horizon's $A/4$.

Quantity: **matter entropy crossing light-sheets of a surface in an approximately classical spacetime with energy conditions** (the CEB); and, conjecturally, **the number of independent quantum states of the fundamental description of those light-sheets** (the holographic principle).

**3.4 Cohen-Kaplan-Nelson (1999).** Not a bound on a fundamental count. A proposed range of validity for local effective field theory in a box of size $L$ with ultraviolet cutoff $\Lambda$: excluding all states that lie within their own Schwarzschild radius gives $L^3\Lambda^4 \lesssim L M_P^2$ (eq. (2)), stronger than the entropy-motivated $L^3\Lambda^3\lesssim S_{\rm BH}$ (eq. (1)), with maximal entropy $S_{\max}\simeq S_{\rm BH}^{3/4}$ (eq. (3)). Their footnote records that a lattice theory has entropy scaling as $(L\Lambda)^3$ (a free Weyl fermion on a lattice: $(L\Lambda)^3\ln 4$), i.e. the volume count that the constraint excludes. Quantity: **which states an effective field theory may admit**, by an energy (black-hole) criterion; it is an admissibility restriction, not a cap on a configuration set.

**3.5 Bao-Carroll-Singh (2017).** A Gravity Research Foundation essay ("we argue"; "even if the current state of the art prevents us from drawing definitive conclusions"). Object: the factor $\mathcal H_R$ of a fundamental quantum-gravity Hilbert space $\mathcal H_{\rm QG}=\mathcal H_{\rm sys}\otimes\mathcal H_{\rm env}$ associated with a region $R$, defined only on an individual decohered branch representing a semiclassical geometry, within a superselection sector of fixed global charges. The argument: exciting degrees of freedom in $R$ forms black holes of finite entropy, so "the upper bound from black-hole entropy on the number of ways this could happen implies an upper bound on the effective degrees of freedom", hence on $\dim\mathcal H_R$, using that "the dimensionality of Hilbert space is roughly the exponential of the number of degrees of freedom". It assumes the fundamental theory is quantum, that the region factorization exists on the branch, and that excitations counted are those reachable by moving existing energy. It states that the cosmological-constant problem becomes why the de Sitter patch factor has dimension about $\exp(10^{122})$. Quantity: **the dimension of the effective Hilbert-space factor of a region in a quantum theory of gravity, bounded through gravitational collapse.**

**3.6 What fixes a Hilbert-space dimension (abstract level).** Harlow-Usatyuk-Zhao (arXiv:2501.02359): the quantum-gravity Hilbert space of a closed universe is argued to be one-dimensional; with an observer, an effective description of dimension about $e^{S_{\rm Ob}}$ set by the observer's degrees of freedom. Abdalla-Antonini-Iliesiu-Levine (arXiv:2501.02632): with an observer the closed-universe Hilbert space is not one-dimensional and its dimension grows exponentially with $G_N^{-1}$; the two prescriptions differ. Chandrasekaran-Longo-Penington-Witten (arXiv:2206.10780): the observer-dressed algebra of a de Sitter static patch is type II$_1$, not a finite matrix algebra, with a maximal-entropy state (empty de Sitter) and entropy defined up to a state-independent constant. On this literature the dimension relevant to a cosmological region is not settled, and the leading proposals tie it to the observer rather than to the horizon area alone.

**3.7 Answer.** The cited bounds, in their stated and partly proved forms, constrain **the entropy of physically admissible matter states** — states of an approximately classical spacetime obeying energy conditions, or gravitationally stable states — given a surface or an energy and size. The count form (independent quantum states $\le e^{A/4}$, or $\dim\mathcal H_R\le e^{A/4}$) is the holographic principle and the Bao-Carroll-Singh argument: a conjectured property of a fundamental *quantum* theory of gravity, reached by taking the maximal entropy over gravitationally admissible states as the count. In every source the admissibility restriction (energy, collapse, energy conditions) is what turns a volume count into an area count, and a volume-extensive lattice of independent sites is the example of what is excluded or over-counted.

**3.8 Does OI define that quantity independently?** Searched over `papers/`, `book/` (with FULL), `verification/` and the Lean sources at the pin (section 7):

- *Matter entropy on light-sheets.* No. Light-sheets, a stress tensor and energy conditions are objects of the emergent semiclassical description; the substratum has a graph causal cone (one edge per update; the collar $B_n$ of GR §3.2) but no light-sheet expansion, stress tensor or entropy current. The only energy conditions in the corpus are the null energy condition assumed of the FRW background for monotonicity of the apparent-horizon area (e.g. `papers/Substratum.md:405`).
- *A gravitational admissibility criterion on configurations.* No. Configuration energies $e_i$ appear relative to an assumed conserved shell (`papers/GR.md:58`); the exact linear rule conserves its energy only modulo $q$ (`papers/SM.md:292`); no Schwarzschild-type or energy-condition criterion is stated for substratum configurations.
- *A fundamental Hilbert space whose dimension is not the configuration count.* No. The Hilbert spaces used are the fixed-basis embeddings $\mathcal H_V=\mathbb C^n$, $\mathcal H_H=\mathbb C^m$ of `papers/Main.md:270`, with dimension equal to the configuration counts by construction. A dimension/rank bound appears as "an independent hypothesis" in the operational reconstruction context (`papers/Substratum.md:329`) and is not tied to a region or to area.
- *"Effectively distinguishable".* Defined nowhere. The phrase occurs only at `book/appendix-c-objections.md:106` (FULL:6265 and the generated `.tex`), and in verification records that quote it (REPORT-r2 to r5 of the H-BD round; the a1exit deletion and regression records). Distinguishability notions that do exist are of other objects: the observer's finitely many distinguishable internal states (`papers/Main.md:42`, Lemma 1 at `:48`), "what is distinguishable at the locus per moment" (`:714`), the total-variation distinguishability floor of §3.4 (`:620`), and the kernel implication `card_le_prod_boundary` (`verification/lean-mathlib/OIBridge/Finiteness.lean`): an injective readout of $\mathcal C_V$ into the settings of finitely many boundary modes bounds $|\mathcal C_V|$ by the product of their setting counts, with finiteness of the modes carried as a premise.
- *A correlation across a boundary.* Yes, of a different kind: SM's area-law lemma bounds the classical mutual information $I(V;V^c)\le|\partial V|\log_2 q$ for the mod-$q$ wave equation in the uniform state class under H-$\mu(\varphi,\Theta)$ (`papers/SM.md:122`), assumed and not adopted.
- *A boundary count of order $A/4$.* Yes, by definition and hypothesis rather than from the bounds: $\epsilon^2=A/N_{\rm modes}$ (`papers/GR.md:98`) and H-count (`:58`). The corpus states that the bounds "can serve only as downstream convergence ... and never as motivation for the counting" because they are formulated with $\hbar$ already in hand (`book/ch07-gravity.md:61`), and that invoking holographic bounds at the foundational layer "would be circular" (`papers/Main.md:714`); `papers/SM.md:46` states the opposite ("This follows from the holographic entropy bound [1]"). The disagreement is recorded here as bearing on R-M's justification; it is not classified.

On this record, the quantity the cited bounds constrain has no independent definition at the substratum level of OI. Its natural home in OI is the emergent semiclassical description, to which E3, as an input about observed physics, can be read as applying (option R-Em below).

***

## 4. The options

Each option: meaning; object; mark (reading of Sub:82 as written, or content change routed to the §A.29 Layer-0 test); bearing of the sources; justification status (**justified**: the cited evidence establishes it for that object; **posited**: adopted as a named hypothesis without that evidence, which only an owner decision does; **open**); what follows as a reading.

### R-Cs. Substratum configuration count

- *Meaning.* The number of substratum configurations of the visible sector and boundary layer satisfies $|\mathcal C_V\times\mathcal C_B|\le e^{A/4}$.
- *Object.* The classical configuration sets $\mathcal C_V$, $\mathcal C_B$. Which $V$ is meant is itself unfixed: the Definition (`papers/Main.md:42`) makes $V$ the observer, "a proper subsystem with finitely many distinguishable internal states", while Main:226 and REPORT-r5's arithmetic take $V$ to be the visible sector bounded by the cosmological horizon (all sites of the Hubble ball). The two objects have different counts.
- *Mark.* Reading, under the identification of entropy with the logarithm of a number of states (plan). That identification is the step judged here.
- *Sources.* No source bounds the configuration count of a classical substratum. The count form exists only as the holographic principle (Bousso §VIII.B; 't Hooft; Susskind), for the independent quantum states of a fundamental quantum description, reached by maximizing entropy over gravitationally admissible states. The sources use a site-factorized Planck lattice as the paradigm of a description that over-counts (section 3.2, 3.4), and Bousso §VIII.C requires a local theory to carry a large gauge redundancy to be holographic. Applying the principle to OI's substratum needs two further steps neither source supplies: that the principle holds (it is conjectural), and that substratum configurations are the independent states it counts. The prior record A1-DS (`verification/audits/foundations/a1-ds-20261117/A1-DS.md`, independently reviewed and accepted) reached the same point for the complete de Sitter patch: the step from a finite horizon entropy to a finite configuration count is its hypothesis H5, "Posited stronger interpretation; not implied by a finite entropy value or finite observational capacity".
- *Status.* **Open** on the evidence; available only as **posited**.
- *What follows.* R-Cs implies R-E for every law on $\mathcal C_V\times\mathcal C_B$, since $H(X)\le\ln|X|$ for any law on a finite set. **[possibility]** For the selected model it conflicts with posits (viii), (xiii) and a scale of order $l_p$ by REPORT-r5's arithmetic ($\ln|\mathcal C_V|\approx3.55\times10^{183}$ against $A/4\approx2.26\times10^{122}$ at $q=2$, $\epsilon=l_p$; EVIDENCE §1), whatever R-Cs's status (outcome O-JV). A1-DS §2.3 quantifies the restriction a product lattice would need and lists what could supply it (a physically selected invariant subset, gravitational constraints with a proved count, a gauge quotient, a non-product holographic encoding); each changes the posits that fix the visible count or adds structure, which is the §A.29 route. 't Hooft (1993, pp. 8–11) exhibits a classical, linear mod-$p$ lattice automaton in which data on a lower-dimensional set fix all other data, so a constrained classical lattice with a reduced count is mathematically possible; it is not a site-factorized configuration space.

### R-Cd. Hilbert-space dimension

- *Meaning.* $\dim\mathcal H\le e^{A/4}$ for a named Hilbert space $\mathcal H$.
- *Object.* Either (i) the fixed-basis space $\mathcal H_V\otimes\mathcal H_B$ of Main:270, whose dimension is $|\mathcal C_V\times\mathcal C_B|$; or (ii) a Hilbert space fixed otherwise, for example the effective quantum description an embedded observer obtains. OI defines no space of kind (ii) as the factor of a region.
- *Mark.* Reading, under the same identification; the named space is part of the reading.
- *Sources.* Bao-Carroll-Singh argue (essay level) for a finite-dimensional factor of a region in a fundamental quantum theory of gravity on a decohered semiclassical branch, its dimension bounded through gravitational collapse. Their object is a factor of a fundamental quantum Hilbert space; OI's research target treats quantum mechanics as an effective description of a deeper dynamics that need not be quantum (AGENTS.md, research target), so their object corresponds at most to kind (ii). On what fixes the dimension of a cosmological region, the literature of section 3.6 is unsettled and ties it to the observer (HUZ: about $e^{S_{\rm Ob}}$; AAIL: exponential in $G_N^{-1}$), and the de Sitter static-patch algebra is type II$_1$ (CLPW).
- *Status.* (i) **open**, as R-Cs. (ii) **open**: the space is not named in the corpus, and the sources' argument for an area-sized dimension is an essay-level argument for a quantum-gravity factor.
- *What follows.* (i) has R-Cs's figure and conflict **[possibility]**. (ii): REPORT-r5's arithmetic says nothing about it (EVIDENCE §5); a cap on an effective observer-level space does not bound the ontic count (A1-DS §2.3: "if the horizon bound applies only to accessible entropy, there is no contradiction with a much larger hidden ontic space—but the bound then does not establish H5").

### R-E. Entropy of a named law

- *Meaning.* $H(\mu)\lesssim A/4$ for a named law $\mu$ on the configurations of the region, fixed by a criterion stated independently of whether the bound holds.
- *Object.* A probability law on $\mathcal C_V\times\mathcal C_B$.
- *Mark.* Reading.
- *Sources.* The bounds concern the entropy of physically realizable states: thermodynamic entropy under macroscopic constraints, entropy of matter on light-sheets, or vacuum-subtracted von Neumann entropy, with energy conditions or weak gravity (section 3). A law on substratum configurations falls under them only if it represents such a state; the corpus defines no map from substratum laws to emergent matter states with an entropy current.
- *Laws available in the corpus, fixed on their own grounds.* (a) Lemma 3's canonical law (`papers/Main.md:60`): uniform on the product bijective carrier, so under (viii) its marginal on $\mathcal C_V\times\mathcal C_B$ is uniform and its entropy equals $\ln|\mathcal C_V\times\mathcal C_B|$ (AC1). **Under a uniform law the entropy reading gives the same figure as the count reading, so R-E does not by itself resolve the contradiction.** Physically, the uniform law over a volume-extensive lattice is the maximal-entropy state that the sources' admissibility restriction excludes (section 3.2), so the sources do not bound its entropy. (b) The H-count shell law (`papers/GR.md:58`), uniform on an assumed conserved energy shell; the entropy of its marginal on $\mathcal C_V\times\mathcal C_B$ is not computed in the corpus and is not computed here. (c) Laws invariant under update and reversal, H-$\mu(\varphi,\Theta)$ (`papers/SM.md:122`), assumed and not adopted.
- *Status.* **Open**: no law in the corpus is both fixed independently and shown to be a state to which the sources apply.
- *What follows.* Directional relations (elementary): R-Cs implies R-E for every law; R-E for one law implies no bound on the count (A1-DS, Countercontrol 1.1: a law of finite entropy can have infinite support); R-E for every law on a finite set is equivalent to R-Cs, since the uniform law attains $\ln|X|$. Between "one named law" and "every law" lies the question of which laws are admissible, which is R-A. A smaller figure than R-Cs's needs a non-uniform law on $\mathcal C_V\times\mathcal C_B$ itself (EVIDENCE §5).

### L10, kept separate from R-E

L10 is "Measure-theoretic H-BD with a normalized deep law" (`verification/audits/foundations/a1-remainder-20261119/REMAINDER.md`:89, :165; open, no result on `main`). Its object is the law on the deep sector $\mathcal C_D$. A non-uniform deep law leaves the law on $\mathcal C_V\times\mathcal C_B$ unchanged, so L10 does not lower $H(V,B)$ and supplies no smaller R-E figure (EVIDENCE §5). L10 bears on the E3-coupled H-BD clauses, whose GAP verdict is stated for counting-measure H-BD; it is a deep-sector law and is not an entropy reading of E3. The owner reassessment's phrase "under the entropy reading (measure-form H-BD, L10)" therefore does not match L10's content; the plan asks the owner to restate which route it intends. This memo assigns L10 no role in any reading.

### R-E′. Effectively distinguishable states

- *Meaning.* The number of states an embedded observer can effectively distinguish is at most $e^{A/4}$.
- *Object.* An operational quantity of the observer, not a configuration set.
- *Mark.* Reading.
- *Sources.* The nearest stated quantity is Bousso's observer bound in dS+ spacetimes: the matter entropy available to any single observer is at most $3\pi/\Lambda$, the horizon's $A/4$ (§IX.E.3), under the generalized second law, the CEB and, for positive $\Lambda$ in general, spherical symmetry (§IX.E.4). That is an entropy of matter entering the observer's causal region, not a count of distinguishable states. HUZ tie an observer's effective Hilbert-space dimension to the observer's own entropy, not to the horizon area.
- *Corpus.* Not defined (section 3.8). An operational definition could be built from existing objects, for example the injective readout of `card_le_prod_boundary`; with $N$ boundary modes of at most $d$ settings that gives $|\mathcal C_V|\le d^N$ (`card_le_pow`), an area-type bound only when $N\propto A$, which is the boundary count of GR:98 and H-count.
- *Status.* **Open** (no definition fixed by an operational criterion stated independently of the bound).
- *What follows.* A bound on what an observer can distinguish does not bound the ontic count of $\mathcal C_V\times\mathcal C_B$ (A1-DS §2.3, quoted under R-Cd). If defined through boundary modes, its area scaling inherits the status of the boundary count (H-count), not of E3.

### R-A. Admissible states

- *Meaning.* A count or entropy over the gravitationally or energetically admissible states of the region is at most of order $A/4$.
- *Object.* A subset of $\mathcal C_V\times\mathcal C_B$ (or a class of laws), selected by an admissibility criterion.
- *Mark.* Reading if the criterion is taken from the sources' own hypotheses; otherwise content change (plan).
- *Sources.* This is the form in which the sources' count statements are actually made: 't Hooft restricts to energies below the black-hole limit; Susskind excludes states whose energy would form a black hole larger than the region; CKN exclude states within their own Schwarzschild radius; Bousso requires the null and causal energy conditions and approximately classical geometry. The criterion in each is gravitational and stated in terms of energy and geometry of the emergent description.
- *Corpus.* No admissibility criterion of this kind is stated (section 3.8). Importing one requires an assignment of energy and of a gravitational radius to substratum configurations, which the corpus does not make; the configuration energies of GR:58 are defined relative to an assumed shell, and the selected exact linear rule conserves its energy only modulo $q$.
- *Status.* **Open** (criterion missing).
- *What follows.* Hand arithmetic with the CKN criterion at $L=R_H\approx1.37\times10^{26}$ m ($L/l_p\approx8.5\times10^{60}$): ultraviolet scale $\Lambda\lesssim M_P(l_p/L)^{1/2}\approx4\times10^{-3}$ eV (CKN quote about $10^{-2.5}$ eV), and admissible entropy $\sim S_{\rm BH}^{3/4}\approx10^{91.8}$, far below $A/4\approx2.3\times10^{122}$. Under such a criterion the admissible entropy of a non-collapsed region does not scale as the area (section 2). **[possibility]** For an admissible subset to be a dynamical object of the model it must be invariant under $\varphi$ (A1-DS §3.3's criterion); whether any energy-defined subset is invariant under the selected update is open.

### R-I. Correlation across the boundary

- *Meaning.* $I(V;V^c)$, or an entanglement entropy, is at most of order the boundary size.
- *Object.* A joint law on $V$ and its complement.
- *Mark.* Content change (quantity), as in the plan. Qualification: for a pure global quantum state the von Neumann entropy of a region equals half its quantum mutual information with the complement, so in that setting "entropy of a region" and a correlation across its boundary coincide. OI's lemma concerns classical Shannon mutual information of a law on configurations; whether it corresponds to that quantum case is not established.
- *Sources.* The CEB's entropy is matter entropy on a light-sheet, not a mutual information; the Bekenstein bound concerns a system's entropy given its energy. Neither cited source bounds a correlation across a boundary. (The entanglement area law of quantum field theory is a separate literature, cited in the corpus at SM:122 as [3]; not checked here.)
- *Status.* **Open** as E3's justification from the cited sources. Separately, the model statement is a lemma proved under H-$\mu(\varphi,\Theta)$ in the uniform state class, conditional on that hypothesis **[possibility]**.
- *What follows.* It bounds a correlation, not $H(V)$ or $\log|\mathcal C_V|$, so it does not bear on the count conflict either way. Its coefficient is $\log_2 q$ per boundary edge in lattice units; agreement with $A/4$ in Planck units would need the calibration of GR §3.

### R-B. Boundary layer only

- *Meaning.* $\ln|\mathcal C_B|\sim A/4$.
- *Object.* The boundary layer $\mathcal C_B$.
- *Mark.* Content change (object).
- *Sources.* The bounds concern a region or the light-sheets of a surface, not a boundary layer of a bulk lattice. 't Hooft's and Susskind's "degrees of freedom on the surface" are a proposed complete encoding of everything in the region, not a statement that a bulk theory's boundary layer is what is bounded.
- *Status.* **Open** on the sources.
- *What follows.* Hand arithmetic: a layer one site thick at the Hubble sphere, $\epsilon=l_p$, $q=2$, two values per site, has $\ln|\mathcal C_B| = 2\ln2\cdot A/l_p^2 = 8\ln2\cdot A/(4l_p^2)\approx5.5\,A/4$; the figure scales with the layer's thickness, $\epsilon$, $q$ and the values per site, and equals $A/4$ only under the calibration of GR:98 and H-count. Its value is therefore supplied by the calibration, not by E3. It places no bound on $\mathcal C_V$.

### R-M. Boundary mode count with its energy slope

- *Meaning.* E3 is the boundary mode count $A/\epsilon^2$ with its energy-dependent multiplicity.
- *Object.* The boundary modes and $\partial_E\ln\Omega_H$.
- *Mark.* Content change (object and quantity).
- *Sources.* Not supplied by them. The corpus defines the count ($\epsilon^2=A/N_{\rm modes}$, GR:98), states H-count as a named hypothesis that S1–S4 do not supply (GR:58), and states that the bounds cannot motivate the count without circularity (ch07:61; Main:714), against SM:46.
- *Status.* **Open** on the sources; as a hypothesis its content is H-count's.
- *What follows.* E3 and H-count would coincide in content (plan), so E3 would add nothing to H-count; supporting it from the bounds would bring in $\hbar$ before the relation that the corpus derives for $\hbar$ (ch07:61).

### Other (named here): R-Em. Matter entropy in the emergent description

- *Meaning.* In the semiclassical description that E1–E7 describe, the entropy of matter on any light-sheet of a surface is at most a quarter of its area in Planck units; applied to the cosmological horizon, the matter entropy available to one observer is at most the horizon's $A/4$.
- *Object.* The emergent semiclassical spacetime and its matter content, not substratum configurations.
- *Mark.* Reading: Sub:82 is listed among statements about observed physics (Sub:229), and this is the object the cited sources address. "Scales as the area" is read as "is bounded by" (section 2).
- *Sources.* Bousso §V, §VI.B and §IX.E, with the hypotheses of section 3.3; Bekenstein in the weak-gravity regime.
- *Status.* **Justified** for this object to the extent the sources hold it: the CEB is a conjecture with strong evidence and proofs under stated sufficient conditions (FMW) and in the weak-gravity regime for free fields (BCFM), conditional on approximately classical geometry and the energy conditions; Sub:82 itself calls the input theoretical and unobserved.
- *What follows.* It constrains no substratum object until a map from substratum configurations or laws to emergent matter states with an entropy current is defined, and the corpus defines none. It neither bounds nor conflicts with $|\mathcal C_V\times\mathcal C_B|$ (A1-DS §2.3). Used at the substratum layer it would meet the circularity stated at ch07:61 and Main:714.

### Other (named here): R-ΔE. Entropy relative to the reference law

- *Meaning.* The entropy of a law on the region, relative to OI's reference law, is bounded, by analogy with the vacuum-subtracted forms (Casini; BCFM).
- *Object.* A law $\rho$ relative to the uniform reference $\sigma$ (Sub:131 names "the vacuum/uniform reference class").
- *Mark.* Content change (quantity).
- *Sources.* The vacuum-subtracted forms subtract the entropy of a quantum field theory vacuum, which is not a maximal-entropy state, and bound the difference by a modular energy.
- *Status.* **Open** as an identification of OI's uniform reference with the field-theory vacuum.
- *What follows.* For uniform $\sigma$ on a finite set, $S(\sigma)-S(\rho)=D(\rho\,\|\,\sigma)\ge0$, so $S(\rho)-S(\sigma)\le0$ for every $\rho$: the bound holds for every law and has no content. It cannot carry E3's role.

### N. No option currently sufficient

What each option lacks, on this record: R-Cs, R-Cd(i), a justification that the cited bounds concern a classical configuration count or the fixed-basis space (separately from the recorded conflict with the model, a finding of possibility); R-Cd(ii), a named Hilbert space and a source fixing its dimension by area; R-E, a law fixed on independent grounds that represents a state to which the bounds apply; R-E′, an operational definition; R-A, an admissibility criterion defined on substratum configurations; R-I, R-B, R-M and R-ΔE, the Layer-0 justification a content change needs, and for R-I and R-ΔE a source that bounds that quantity; R-Em, a bridge from substratum objects to the emergent quantity, without which it constrains no substratum object.

***

## 5. Summary table

| Option | Bounded quantity | Object in the model | Mark | Status on the evidence |
|---|---|---|---|---|
| R-Cs | Configuration count | $\mathcal C_V\times\mathcal C_B$ (which $V$ is unfixed) | Reading, under entropy = log count | Open (posited only by owner adoption) |
| R-Cd | Hilbert-space dimension | (i) Main:270 fixed-basis space; (ii) unnamed | Reading, under the same | Open |
| R-E | Entropy of a named law | Law on $\mathcal C_V\times\mathcal C_B$ | Reading | Open |
| R-E′ | Effectively distinguishable states | Observer, operational | Reading | Open (undefined) |
| R-A | Count or entropy of admissible states | Admissible subset or law class | Reading if the sources' criterion; else content change | Open (no criterion) |
| R-I | Mutual information across the boundary | Joint law on $V$, $V^c$ | Content change (quantity) | Open on the sources; model lemma conditional on H-$\mu$ |
| R-B | Boundary-layer count | $\mathcal C_B$ | Content change (object) | Open |
| R-M | Boundary mode count and slope | Boundary modes, $\partial_E\ln\Omega_H$ | Content change (object, quantity) | Open; content of H-count |
| R-Em (Other) | Matter entropy on light-sheets | Emergent semiclassical description | Reading | Justified to the extent the sources hold the CEB; reaches no substratum object |
| R-ΔE (Other) | Entropy relative to the reference law | Law relative to uniform reference | Content change (quantity) | Open; trivially satisfied, no content |
| N | — | — | — | Reachable; section 4 lists what each option lacks |

A combination is possible in the plan's sense (a map from each object to its reading); its parts carry the statuses above.

## 6. Findings recorded for the owner (not classified, not corrected)

1. **Sub:82's "scales as the area"** is stronger than the cited sources, which give an upper bound (section 2).
2. **Object of $V$.** The Definition (Main:42) makes $V$ the observer; Main:226 and REPORT-r5's arithmetic take $V$ to be everything inside the cosmological horizon. Every count reading depends on which is meant.
3. **Prior record not listed in EVIDENCE §6.** A1-DS (`verification/audits/foundations/a1-ds-20261117/A1-DS.md`, on `main`, independently reviewed and accepted) already separates horizon entropy, the count of admissible configurations and the observer's capacity; shows that finite entropy does not bound cardinality (Countercontrol 1.1); identifies the entropy-to-count step as its posited H5; and quantifies the restriction a product lattice would need under H5 (§2.3).
4. **Site outside the EVIDENCE §3 inventory.** The header docstring of `verification/lean-mathlib/OIBridge/Finiteness.lean` states Lemma 1 with "a discreteness scale ε providing a finite minimal cell volume" and "independent support comes from holographic entropy bounds", and calls `card_le_prod_boundary` "the quantitative form the holographic reading wants". EVIDENCE §3.1 reports no E3 consumer among the Lean modules; this docstring is active material under §A.48 and, per the plan's stop conditions, is recorded for addition to the Stage 2 inventory under the frozen rule. Its wording also differs from Main:48 and Main:714.
5. **Citation.** Main:883 cites "[39] T. Akers, R. Akhmedov, R. M. T. Iyer, M. Loyola, 'Closed universes and the entropy bound,' arXiv:2501.04305 (2025)". arXiv:2501.04305 is an unrelated paper (charged-particle beam diagnostics), and no paper with that title and author list was found. The construction Main:722 calls "AAIL" matches Abdalla, Antonini, Iliesiu and Levine, arXiv:2501.02632. The scaling "$d_{Ob}\cdot e^{2S_0}$" attributed to it (Main:722; SM:1472) was not verified at abstract level. The plan's "Akers et al." item inherits this citation.
6. **SM:46 against ch07:61 and Main:714** on whether the boundary count follows from the holographic bound (section 3.8).

## 7. §A.19 search record

At the pin, `git grep -i` over `papers/*.md` and `book/*.md` (excluding FULL, whose hits were checked to mirror chapter lines), then over the whole tree including `verification/` and the Lean sources, for: `effectively distinguishable`, `distinguishab`, `admissib`, `light[- ]sheet`, `Cohen`, `Kaplan`, `dominant energy|null energy|energy condition`, `Bousso`, `t Hooft`, `Susskind`, `covariant entropy`, `Schwarzschild radius|collapse to a black hole|would form a black hole|gravitationally stable|energy shell`, and `holograph|Bekenstein|entropy bound` in the Lean sources. Results are reported in section 3.8 and section 6. Every `admissib` hit in `papers/` and `book/` is in an operational, computational, gauge or chemistry sense; none is a criterion on states of a region. In `verification/`, the hits that pair admissibility with entropy are A1-DS (H5) and the physical-source ledger row D04 that records the same hypothesis.

## 8. Literature record

| Source | Locator read | Level |
|---|---|---|
| R. Bousso, "The holographic principle", Rev. Mod. Phys. 74, 825 (2002), arXiv:hep-th/0203101v2 | §II.B (eq. (2.9), Geroch process, empirical status), §III.A–G (eqs. (3.1)–(3.8), the counting argument), §IV.A–B (spacelike bound and counterexamples), §V.A, C, D, E (CEB statement, entropy definition, energy conditions, quantum limitations), §VI.B (FMW sufficient conditions), §VIII.B–C (holographic principle), §IX.E (de Sitter, dS+) | Full text, these sections read first-hand |
| N. Bao, S. M. Carroll, A. Singh, arXiv:1704.00066v2 (2017) | Entire essay | Full text |
| A. G. Cohen, D. B. Kaplan, A. E. Nelson, arXiv:hep-th/9803132v2 | Abstract, argument and eqs. (1)–(3), footnotes, cosmological-constant paragraph | Full text of the argument |
| G. 't Hooft, "Dimensional reduction in quantum gravity", arXiv:gr-qc/9310026v2 | pp. 1–11: counting argument (eqs. (1)–(11)), cellular-automaton section (eqs. (12)–(20)) | Full text of these pages |
| L. Susskind, "The world as a hologram", arXiv:hep-th/9409089v2 | Abstract, §1 (eqs. (1.1)–(1.3)) | Full text of §1 |
| J. D. Bekenstein, Phys. Rev. D 23, 287 (1981) | Not retrieved (publisher page refused; index page empty) | Abstract content via search snippet; statement and hypotheses via Bousso §II.B (secondary) |
| H. Casini, arXiv:0804.2182 | Abstract | Abstract only |
| R. Bousso, H. Casini, Z. Fisher, J. Maldacena, arXiv:1404.5635 | Abstract | Abstract only |
| D. Harlow, M. Usatyuk, Y. Zhao, arXiv:2501.02359 | Abstract | Abstract only |
| A. I. Abdalla, S. Antonini, L. V. Iliesiu, A. Levine, arXiv:2501.02632 | Abstract | Abstract only |
| arXiv:2501.04305 (cited at Main:883) | Abstract page | Checked; unrelated paper (section 6, item 5) |
| V. Chandrasekaran, R. Longo, G. Penington, E. Witten, arXiv:2206.10780 | Abstract | Abstract only |
| Flanagan-Marolf-Wald (2000); Bousso, "Positive vacuum energy and the N-bound" (2000); the quantum-field-theory entanglement area law | Not retrieved | Known here only through Bousso (2002) and A1-DS, which read the N-bound paper first-hand |

## 9. Off-`main` trace (§A.42 item 8)

| Reference | Classification |
|---|---|
| Plan and evidence at `20132a87094499bff857c95cfcbcae453d888c6f`, branch `research/e3-vol-1245-20261130` (not reachable from `main` at the pin) | Provenance and governing specification: the memo follows its Stage 0′ specification. The memo's scientific content is cited from `main` at the pin or from external literature, and it uses the plan's quotations of REPORT-r5 only where REPORT-r5 on `main` states them. If this memo lands, it lands with or after the plan. |
| #1245 comment 7276206430 (owner authorization) | Provenance: authorization. No scientific claim uses it. |
| Owner safeguard (coordinating conversation, quoted in the plan) | Provenance: it governs how the options are assessed; it supports no scientific claim. |
| Owner reassessment §7.1 M1 (quoted in EVIDENCE §4; not in the repository) | Provenance: the phrase about L10 is discussed only as wording to be restated by the owner. |
| A1-DS's links to PR #1354 review comments | Provenance within that record; this memo cites A1-DS as it stands on `main`, where its review status is recorded. |
| External literature (section 8) | External sources, cited by arXiv identifier or journal reference; not repository content. |
| This memo | Held outside the repository; not on `main`. Landing would need its own owner decision. |

## 10. What this memo does not establish

- Which reading is physically correct, or which the corpus should use. The owner chooses; this memo makes no recommendation.
- The holographic bounds or the holographic principle. Their status is the status their sources give them.
- That any law, admissibility criterion or operational definition exists in OI that would make a reading justified; only that none was found at the pin.
- The posits (viii), (xiii) or a discreteness scale of order $l_p$. Conflicts with them are findings about a conjunction.
- Any result of L10 or of a measure-form H-BD.
- Whether H-count is true, or the entropy of the H-count shell law's marginal on $\mathcal C_V\times\mathcal C_B$.
- Any status for any consumer site, and any consequence for the ħ and $S_{\rm BH}$ calibration.
- The literature beyond the level recorded in section 8; abstract-level entries are not first-hand readings of the papers' arguments.
- Any correctness gain (§A.23): this is consistency work.
