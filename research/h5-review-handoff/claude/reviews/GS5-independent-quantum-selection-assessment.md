# GS5: independent assessment of whether observational incompleteness selects quantum mechanics

**Reviewer:** Claude, independent scientific reviewer.
**Corpus base:** `main` at `74af1b8a532b0ab9ad41f3ed1b82c65f6d5ff426`. Every corpus path and kernel identifier cited below exists at that commit.
**Status:** independent paper-level assessment. All derivations were done by hand. No computation, enumeration, Lean or Lake execution, or experimental data processing was performed. The new mathematical statements (Theorem 1, Lemmas 2 and 3) await independent review and are not kernel-checked.
**Independence:** These findings were formed without reading any GS1–GS5 output of the parallel investigation. §10 separates independent findings from conclusions informed by earlier work, my own included.

***

## 0. Question, scope and conventions

**Question.** Can observational incompleteness (OI), together with independently justified physical restrictions on how an embedded observer acquires, retains and composes information, single out quantum mechanics (QM) from the wider class of possible observational theories?

The microscopic description may be classical. Throughout, I separate two descriptions:
- the *accessible theory*, meaning the operational theory available to the embedded observer;
- the *external description*, meaning the substratum and its hidden sector.

"Selection" means that the accessible theory is forced to be finite-dimensional complex QM, including its composition rule. Reproducing a finite family of quantum statistics does not count as selection.

This document gives the scientific deliverables. Programme-level recommendations are not part of it.

**Implementation levels.** These are kept distinct throughout:
- (L1) abstract mathematical possibility;
- (L2) operational representability;
- (L3) physical implementation;
- (L4) native OI generation;
- (L5) accessibility to an embedded observer;
- (L6) experimental evidence.

**Evidence labels.**
- **[K]** kernel-checked statement in the corpus.
- **[P]** paper proof in the corpus.
- **[H]** hand derivation in this assessment.
- **[Lv]** literature, checked against the primary source or its abstract.
- **[Lr]** literature from recollection only, unverified.

***

## A. Executive verdict

**Does the current OI framework uniquely select QM?** No. The corpus says the same, and this assessment sharpens where the gap lies.

The established OI principles are:
- incompleteness (P1);
- embedded observation (P2);
- self-reference (P3);
- record cost (P6);
- renewal (P7);
- stable operational equivalence (P8).

Every one of them is satisfied by classical theories, by restricted-knowledge theories and by QM alike (§B).

The corpus's own results show that representability is universal:
- the gluing theorem (Main §3.4, "operational realization theorem, not a uniqueness theorem");
- the finite-horizon Remark, under which the representation "does not select the quadratic exponent";
- `obsTheory_rule_independent` [K], under which the native observer theory is the permutation theory.

**Strongest reason it might succeed.** Every quantum feature of a *single* elementary system has an OI-compatible realization at the level of operational representability (L2, not native generation), and the conditions that would turn realization into selection are few and identifiable. They are:
- a classical continuum model of the qubit with restricted access (Kochen–Specker type; C2′ in §4);
- the duality bound and the Born rule for one bit, which follow from one geometric datum (Theorem 1).

What remains is not a long list of quantum axioms. It is two physical conditions, D1 and D2 (§D). Both have candidate OI sources: a non-recurring hidden resource for D1, and a global orientation for the complex structure in D2.

**Strongest reason it might fail.** Two things that QM needs are capabilities, not restrictions:
- a *non-torsion* accessible reversible symmetry (an operation of infinite order that moves the readout axis);
- a composition rule (local tomography together with a reversible entangling interaction).

Restricting access can make a classical theory nonclassical (Spekkens, stabilizer). It cannot by itself enlarge a finite symmetry group into a continuous one. On a fixed finite carrier, every accessible reversible operation has finite order, even with stochastic microscopic dynamics (Lemma 2). An operation of infinite order needs an unbounded, non-recurring hidden resource (Lemma 3).

A theory that meets every principle OI establishes while differing from QM exists already in the literature:
- real QM with independent per-source composition, which is disfavoured experimentally under a source-independence assumption;
- real QM with a single global orientation degree of freedom, which is empirically equivalent to complex QM.

Which of the two an OI interface produces is not decided anywhere in the corpus (§C).

**Most consequential missing principle.** The composition principle (D2), specifically whether the complex orientation of the accessible theory is global or attached to each source. D1 is needed for the single-system quantum geometry but does not distinguish quantum from classical waves.

***

## 1. Principle audit (P1–P17)

**Columns in the table:**
- **OI:** whether OI establishes the principle (E = established in the corpus; S = supplied premise or open; N = not established).
- **Cl:** classical simplex theories.
- **NQ:** the nonclassical non-quantum alternatives listed in §B.
- **QM:** standard QM.
- **Role:** necessary, sufficient, redundant, incompatible or unresolved.
- **Imports:** whether the formulation imports the conclusion.

| # | Precise formulation used | OI | Cl | NQ | QM | Role | Imports |
|---|---|---|---|---|---|---|---|
| P1 | The accessible description is a proper quotient of a fuller state | E (Main §3.4; `complete_passive_iff_commutative` [K]) | Y | Y | Y | redundant for selection; theory-neutral | no |
| P2 | The observer is a subsystem under the same dynamics; measurement is an interaction | E | Y | Y except boxworld under reversible embedding (no reversible interactions, [Lv] Gross et al.) | Y | not selecting; excludes boxworld only in reversible form | no |
| P3 | No complete self-measurement or self-prediction by an embedded observer | E (Main finite-horizon and hidden-memory results) | Y ([Lr] Breuer 1995) | Y | Y | theory-neutral | no |
| P4 | Gaining information about one readout changes the statistics of another | S (per interface) | N (ideal classical measurement is non-disturbing) | Y (Spekkens, stabilizer, Gaussian, boxworld) | Y | necessary for nonclassicality only | no |
| P5 | Some pairs of measurements are not jointly measurable | S | N (a simplex makes every pair compatible, [Lv] Plávala 2016) | Y | Y | equals "non-simplex"; not selecting | no |
| P6 | A stable record consumes a ready, low-entropy resource | E (MR-1 Lemma R [P]; `T3_destructive` [K]) | Y | Y | Y | theory-neutral | no |
| P7 | Renewal: the apparatus head returns to a history-independent state by exporting its record | E at resource level (§5) | Y | Y | Y | theory-neutral (§5) | yes, if defined through operational equivalence |
| P8 | Operational equivalence classes are preserved by every permitted continuation | E (definitional in any operational theory) | Y | Y | Y | framework assumption | imports the generalized-probabilistic-theory (GPT) framework, not QM |
| P9 | Immediate repetition gives the same outcome | S | Y | mostly Y | Y (Lüders) | not selecting | no |
| P10 | Weak form: records accessible to several observers agree. Strong form: Local Friendliness | weak E | Y / Y | Y / F | Y / **N** ([Lv] Bong et al. 2020) | weak form neutral; strong form incompatible with universal QM | strong form excludes QM |
| P11 | Local tomography (LT): composite states are fixed by local measurement statistics | S (`CompositeInterface.lean`: LT is a premise) | Y | real QM **N**, quaternionic **N**, boxworld Y | Y | needed to exclude real and quaternionic QM | no |
| P12 | An elementary system has a continuous (or dense) reversible group, transitive on pure states | **N**: observer theory is the permutation theory (`obsTheory_rule_independent`, `substratumClass_not_drivesElementary` [K]) | N (finite) | N (Spekkens, stabilizer, gbit); Y (balls, real/quaternionic QM, Gaussian) | Y | necessary within finite-dimensional GPTs; the central gap | imports a continuum if taken as an axiom |
| P13 | No universal broadcasting | S | N | Y | Y | equals "nonclassical" ([Lv] Barnum et al. 2007); not selecting | no |
| P14 | Second-order interference without third-order interference (I₂ ≠ 0, I₃ = 0) | **N** for the native additive fragment (`ds1`, `DS1Torsion.lean` [K]) | N (I₂ = 0) | classical waves Y; density cubes N | Y | part of an alternative sufficient set (Barnum–Müller–Ududec) | yes: I₃ = 0 means the measure is quadratic |
| P15 | Finite information unit: an elementary system has finitely many perfectly distinguishable states | S | Y (finite) | Y except waves and Gaussian | Y | necessary with P12 to exclude classical waves | no |
| P16 | Universal action scale (minimum phase-space cell) | S | N | Y (epistricted Liouville mechanics) | Y | yields Gaussian QM only ([Lv] Bartlett–Rudolph–Spekkens 2012) | imports ħ, not quantum structure |
| P17 | Operational no-signalling | E (Main §3.3, deterministic Bell branch) | Y | Y except nonlinear QM ([Lr] Gisin 1990) | Y | excludes nonlinear deformations only | no |

**Summary of the audit.** Three groups emerge.
- *Theory-neutral:* the principles OI establishes (P1, P2, P3, P6, P7, P8 and the weak form of P10).
- *Select "nonclassical", not "quantum":* P4, P5 and P13. They are satisfied by Spekkens-type, stabilizer and boxworld theories.
- *The selecting principles in the reconstruction literature:* P11, P12, P14 and P15, together with a reversible-interaction condition. None of them is established by OI.

The strong form of P10 is incompatible with universal QM.

**Retired assumptions.** None of the above reinstates finite total state space, fundamental microscopic reversibility or fundamental microscopic linearity. Lemmas 2 and 3 assume neither microscopic reversibility nor microscopic linearity: they allow arbitrary stochastic maps. Lemma 2 is conditional on a fixed finite *carrier* for the experiment under study. It states what follows *if* that carrier is fixed, and is used only to locate where unbounded resources become necessary.

***

## B. Counterexample matrix

**Theories (rows):**
- T1: classical, finite or Liouville.
- T2: Spekkens toy theory.
- T3: stabilizer subtheories (qubit and odd-prime).
- T4: epistricted Liouville mechanics, equivalent to Gaussian QM.
- T5: classical coherent waves with intensity detectors.
- T6: real QM with independent per-source composition.
- T6′: real QM with one global orientation rebit (McKague–Mosca–Gisin).
- T7: quaternionic QM.
- T8: ball theories B^n with n ≠ 3.
- T9: boxworld, gbits and polygon theories.
- T10: theories with higher-order interference (density cubes).
- T11: nonlinear (Weinberg-type) QM.
- T12: native OI observer theory on the configuration interface, which is the permutation theory.
- T13: standard complex QM.

**Cell codes:**
- Y: satisfies.
- N: violates.
- F: depends on formulation.
- ?: unresolved here.

| | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10w | P11 | P12 | P13 | P14 | P15 | P16 | P17 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| T1 classical | Y | Y | Y | N | N | Y | Y | Y | Y | Y | Y | N (F for Liouville) | N | N | Y (finite) | N | Y |
| T2 Spekkens | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | N | Y | ? | Y | F (knowledge balance; continuous variant is T4) | Y |
| T3 stabilizer | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | N | Y | Y (subtheory) | Y | F | Y |
| T4 Gaussian | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y (symplectic) | Y | Y | N | Y | Y |
| T5 classical waves | Y | Y | Y | N | N | Y | Y | Y | Y | Y | Y | Y | N | Y | N | F | Y |
| T6 real QM, local | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | **N** | Y | Y | Y | Y | Y | Y |
| T6′ real QM, global rebit | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | N (formally; operationally indistinguishable) | Y | Y | Y | Y | Y | Y |
| T7 quaternionic | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | **N** | Y | Y | Y | Y | Y | Y |
| T8 balls, n ≠ 3 | Y | F | Y | Y | Y | Y | F | Y | Y | Y | F (no LT composite with interaction, [Lv] MMAP 2013) | Y | Y | Y | Y | ? | Y |
| T9 boxworld | Y | N (reversible form) | Y | Y | Y | Y | N | Y | Y | Y | Y | **N** ([Lv] Gross et al. 2010) | Y | ? | Y | ? | Y |
| T10 higher order | Y | ? | Y | Y | Y | Y | ? | Y | ? | Y | ? | ? | Y | **N** | Y | ? | Y |
| T11 nonlinear | Y | F | Y | Y | Y | Y | F | F | Y | Y | F | F | Y | ? | Y | Y | **N** |
| T12 OI native | Y | Y | Y | N | N | Y | Y | Y | Y | Y | Y | **N** [K] | N | **N** (ds1 [K]) | Y | N | Y |
| T13 QM | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y | Y |

**Notes on the matrix.**
- Native-OI qualifications are kept as stated in their records. The stabilizer and symplectic identifications are over prime fields: kernel for q = 2 (`WeylLift.lean`), paper for odd primes. They do not extend to composite-modulus rings or other alphabets without further proof.
- T2 and T3 are realizable natively only under the epistemic restriction, which copy1 records as conditional on H-ISO. The native-contextuality unit expects an empty admissible set for a stronger native construction.

**Reading the matrix:**
- No combination of the principles OI establishes excludes T1.
- P12 (continuity) excludes T1, T2, T3, T9 and T12.
- P15 together with single-event structure excludes T5.
- P11 excludes T6 and T7.
- P11 together with a reversible interaction excludes T8.
- P14 excludes T10, and P17 excludes T11.
- Only T6′ survives every principle operationally. It is a formulation of QM, not a rival, but it shows that the complex structure can be carried by one global degree of freedom (§C).

***

## 2. The duality exponent (D + V ≤ 1 versus D² + V² ≤ 1)

**Matched definitions (for one system, the "path bit").**
- Predictability: P = |p₀ − p₁|, where p₀ and p₁ are the probabilities of the two paths.
- Fringe readout: a two-outcome effect pair with difference functional f₀ = x. Applying the accessible phase operation R gives the shifted fringe functional f_k = x ∘ R^{-k}.
- Visibility: V(ω) = half the peak-to-peak range of k ↦ f_k(ω), taken over the accessible phase settings.

With a marker system, Englert's distinguishability D replaces P. In QM it obeys D² + V² ≤ 1 for the same reasons, provided the marker readouts are included in the accessible theory.

**Theorem 1 (ball from one non-torsion phase step and one beam splitter) [H].** Assume the following.
- (H1) The normalized state space K is compact and convex, probabilities are affine on K, and z := p₀ − p₁ maps K onto [−1, 1].
- (H2) There is an affine functional y (the fringe quadrature) such that 1, z, x, y separate the points of K, and K is three-dimensional in these coordinates.
- (H3) There is a reversible transformation R with z ∘ R = z (it preserves the path probabilities). R acts on the fringe functionals as a first-harmonic rotation: x ∘ R^{-1} = x cos θ + y sin θ and y ∘ R^{-1} = −x sin θ + y cos θ, with θ/π irrational. R is of infinite order and *non-torsion*. The accessible fringe functionals are f_k = x ∘ R^{-k}.
- (H4) There is a reversible transformation B with z ∘ B = x (a beam splitter carrying the which-path readout into the zero-phase fringe readout).

Then, in the coordinates (x, y, z), K is the unit ball. Hence P² + V² ≤ 1 on all of K, with equality exactly on the boundary sphere, and every point of the quarter circle P² + V² = 1 is attained.

*Proof.*
1. By (H2), ω ↦ (x, y, z) is an affine embedding, so identify K with a convex body in ℝ³.
2. The affine bijections of K form a compact group. Let G be the closed subgroup generated by R and B. K is invariant under G, because the set of maps preserving a compact set is closed.
3. By (H3), the closure of ⟨R⟩ is the full circle T of rotations about the z-axis.
4. Every affine bijection of K fixes its centroid c, because it preserves volume and maps K onto itself. T fixes only points with x = y = 0, so z(c) is the only free coordinate. From z ∘ B = x and Bc = c we get z(c) = z(Bc) = x(c) = 0. So c = 0 and G acts linearly.
5. Average an inner product over G to get a G-invariant one, ⟨·,·⟩. Then G ⊂ O(⟨·,·⟩), and its identity component G₀ is a closed connected subgroup of SO(3) that contains T. Since so(3) has no two-dimensional subalgebra, either G₀ = T or G₀ = SO(3).
6. If G₀ = T, then B normalizes G₀ (the identity component is normal in G), so it preserves the fixed line of T, which is the z-axis. The centroid 0 is an interior point, so p = (0, 0, t) lies in K for some t ≠ 0. Then Bp lies on the z-axis and z(Bp) = x(p) = 0, so Bp = 0, which contradicts invertibility. Hence G₀ = SO(3).
7. An SO(3)-invariant convex body is a ball for ⟨·,·⟩. A T-invariant inner product has no cross terms between the rotated plane and the fixed axis, so the ball has the form α(x² + y²) + βz² ≤ ρ².
8. B is a bijection of K, so max_K x = max_K (z ∘ B) = max_K z. This gives α = β, and z(K) = [−1, 1] then gives ρ²/β = 1. So K = {x² + y² + z² ≤ 1}.
9. Finally, P = |z|, and the first-harmonic fringe gives V = √(x² + y²), because the phases {kθ} are dense. ∎

**Removing each assumption.**

*Without B (H4):* K can be any body of revolution. The family

> K_p = {(x² + y²)^{p/2} + |z|^p ≤ 1},  1 ≤ p ≤ ∞,

consists of unit balls of the norm ‖(‖(x, y)‖₂, z)‖_p, so each K_p is convex. Each admits the full phase circle and gives the tight bound P^p + V^p ≤ 1.
- p = 1, the double cone: a stochastic mixture of a path-marked "particle" emission and an unmarked "wave" emission. Its extreme points are the two poles and the equatorial circle.
- p = ∞, the cylinder: P = V = 1 at the same time, which is "excessive access".

Theorem 1 then gives a corollary: *for p ≠ 2, K_p admits no reversible beam splitter of type (H4).* The programme's regions correspond as follows:
- "too little interference" corresponds to p < 2;
- "excessive observational access" corresponds to p > 2, where the accessible state space is larger than the ball;
- p = 2 is the only profile with an axis-moving symmetry.

*With a torsion phase (θ/π rational):* G may be finite and K may be a polytope. Example: the octahedron with quarter-turn phases and a quarter-turn B. Here V is the maximum over the accessible phases, V = max(|x|, |y|), so P + V ≤ |x| + |y| + |z| ≤ 1. The bound is tight, for example at the equal mixture of |0⟩ and |+⟩. This is the Spekkens toy bit, and also the **stabilizer qubit, which is a subtheory of QM**.

**So the linear bound D + V ≤ 1 does not mark classicality.** It holds in the double cone, which has a continuous phase and no axis-moving symmetry. It also holds in the stabilizer octahedron, which has an axis-moving symmetry but only torsion phases. It is excluded only when both are present.

*With a reflection instead of a first-harmonic rotation:* no phase continuum, so K is constrained only by finite symmetry.

*With dim aff K > 3* (for example B^n, n > 3, or the quaternionic 5-ball): in these examples the three-functional section is still a ball, so p = 2 does not fix the ball's dimension. Fixing it needs P11 and an interaction (§D).

**Consequences.**
1. *p = 2 is selected by geometry, not by a probability rule.* With affine probabilities (H1) and the effects of the ball, the qubit Born rule p = (1 + a·r)/2 follows. So within operational theories, the "quadratic exponent" and the "quadratic duality boundary" come from one datum: a non-torsion phase step together with an axis-moving reversible operation.
   - Heuristically, in Main's power-readout setting, p = 1 corresponds to the simplex or polytope geometry, and p = 2 to the ball.
   - Main §3.1 (finite-grid exponent rigidity) excludes even p ≥ 4 under its hypotheses and does not separate p = 2 from p = 1. Theorem 1 separates them by the existence of the axis-moving non-torsion symmetry.
2. *p = 2 does not separate QM from classical waves.* Classical polarization optics satisfies (H1)–(H4) on the normalized Stokes (Poincaré) ball, with normalized intensity fractions in place of probabilities: a variable retarder supplies R, and a half-wave plate at 22.5° supplies B. The polarization coherence theorem P_pol² = V² + D² for classical light ([Lv] Eberly, Qian, Vamivakas, Optica 4, 1113 (2017)) expresses the same geometry.
3. *"Reproducing a single inequality does not establish reconstruction."* D² + V² ≤ 1 is *implied* by D + V ≤ 1, so the double cone satisfies it. The quantum content is **tightness on a continuum of pure states**, which is Theorem 1's equality case. Any investigation that tests D² + V² ≤ 1 as an inequality alone cannot distinguish p ≤ 2 theories.

***

## 3. Finite carriers and non-torsion operations

**Lemma 2 (a fixed finite carrier gives a finite accessible reversible group) [H].**
*Setting.*
- Ω_R is a finite configuration set covering everything an experiment's operations touch.
- Every physical operation is a stochastic map M on distributions over Ω_R. Bijections are a special case. Microscopic reversibility is **not** assumed.
- Accessible states are π(μ) for admissible distributions μ on Ω_R, where π is a fixed linear map.
- Admissible distributions are closed under the operations.

An accessible affine bijection g of the accessible state space K_acc is implemented by M if π(Mμ) = g(π(μ)) for all admissible μ.

*Claim.*
- (i) Every implementable g has finite order.
- (ii) Any finitely many implementable g generate a finite group.
- (iii) If all implementations are bijections, the implementable maps form a homomorphic image of a subgroup of Sym(Ω_R), of order at most |Ω_R|!.

*Proof.*
1. Closure gives that M^k implements g^k.
2. Powers of a finite stochastic matrix are asymptotically periodic ([Lr], standard finite Markov chain theory): for some period p, M^{kp} converges as k → ∞. Hence g^{kp} converges pointwise on K_acc.
3. The affine bijections of K_acc form a compact group, so the limit h is a bijection. Then g^p h = lim g^{(k+1)p} = h, so g^p = id. This proves (i).
4. For (ii): each generator has finite order, so the generated group equals the generated semigroup. Each word is implemented by a product of stochastic maps, so every element has finite order by (i). A finitely generated periodic linear group is finite ([Lr] Schur's theorem).
5. For (iii): the bijections that descend to well-defined accessible maps form a subgroup of Sym(Ω_R), and Φ ↦ g is a homomorphism. ∎

*Consequence.* On a fixed finite carrier, (H3) of Theorem 1 cannot hold. Together with the polytope argument (the image of a simplex under π is a polytope when every distribution is admissible), the tight quadratic boundary on a continuum of states is unavailable.
- This is the group-theoretic form of Main's propositions "no uniform finite realization" and "no horizon-independent intervened representation", and of the kernel's permutation-theory results.
- Per-experiment realization of finitely many quantum statistics by gluing (Main §3.4) is unaffected.
- Novelty: low. This is an elaboration.

**Lemma 3 (non-torsion accessible operations need an open, unbounded environment) [H].** Let g be an accessible reversible operation of infinite order, implemented by a global map Φ (deterministic or stochastic) on a configuration space with a finite alphabet per site.
1. Suppose some finite region R is closed under Φ, meaning Φ acts on R's configurations without input from outside, and the system's accessible state is determined by the configuration on R. Then g has finite order by Lemma 2(i), a contradiction.
2. Hence no finite region containing the system is closed under the implementing dynamics. Over repeated applications, the system exchanges with degrees of freedom outside every finite region.
3. The distribution over the system and the degrees of freedom it has drawn on never recurs under iteration, since its image under π, namely gᵏ(ψ), never recurs.

In a local substratum with finite propagation speed, the region involved after k applications grows at most like the light cone. **A non-torsion phase step therefore requires an open system that keeps drawing on environmental degrees of freedom that never return to their initial joint state.** This is the same kind of resource that renewal by export consumes (§5).

*Matched quantum counterpart.* Lemma 3 does not yield a departure from QM by itself. In QM, an exact U(1) phase family is implemented physically through an unbounded or classical reference (a large field). A finite-dimensional quantum reference frame degrades under repeated use ([Lr] Bartlett, Rudolph, Spekkens, Rev. Mod. Phys. 79, 555 (2007)). A finite-supply departure is observable only relative to a quantum model with a matched finite reference.

***

## 4. Classical continuum and wave realizations (C1, C2, C3)

**C1 (explicit classical embedded observer) [H].**
*Construction.*
- System: a classical bit S. Detector head: a bit A. Supply: ready bits E₁, E₂, ….
- Measurement is CNOT(S → A).
- Renewal is SWAP(A, E_k), followed by k → k + 1.
- Later physical use: a controller reads E_k and conditions a later operation.

*What it satisfies:*
- P1, P2, P3, P6, P7, P8, P9 and the weak form of P10;
- C1–C4 of Main's diagnostics;
- the corpus's two-use lifecycle (classical-two-use RESULT [P]).

*What is absent:* P4, P5, P13, P12 and P14. Exact renewal is achieved: the head's state after the swap is independent of history, and the record survives.

**C2 (restricted knowledge).**
- The Spekkens toy bit and the stabilizer qubit reproduce complementarity, measurement disturbance, no-cloning, renewal (via the underlying ontic export), operational equivalence and sequential statistics for their own repertoire.
- Their limitation is exactly torsion: finite reversible groups, the octahedral state space, and P + V ≤ 1 (§2).
- The strongest attainable theory of this kind with a continuous group is epistricted Liouville mechanics, which equals Gaussian QM ([Lv] Bartlett–Rudolph–Spekkens 2012). It fails P15 and lacks non-Gaussian operations.
- *Responsible assumption:* the epistemic restriction uses a symplectic structure whose group action on finitely many ontic states is finite. A continuous group requires a continuum of ontic states.

**C2′ (restricted knowledge on a continuum: the single qubit) [H, Lv/Lr].**
*Construction.*
- Hidden variable: λ on the unit sphere.
- A preparation |ψ⟩ with Bloch vector s gives λ a density proportional to s·λ on the hemisphere s·λ > 0.
- Measurement along a gives + when a·λ > 0. The resulting probability is (1 + cos α)/2.
- Reversible operations rotate λ.

*Check [H]:*
- Write max(0, s·λ) = (s·λ + |s·λ|)/2.
- ∫_{a·λ>0} (s·λ)/2 dΩ = (1/2) s·(π a) = (π/2) cos α.
- ∫_{a·λ>0} |s·λ|/2 dΩ = (1/4) ∫ |s·λ| dΩ = π/2, by λ ↦ −λ symmetry.
- The total is (π/2)(1 + cos α). The normalization is ∫_{s·λ>0} s·λ dΩ = π, so the probability is (1 + cos α)/2.

Kochen and Specker (1967) give a classical model of the spin-1/2 [Lv for existence]. I did not check that their construction has exactly this form.

*What it reproduces:* the complete single-qubit prepare–transform–measure theory, including P4, P5, P12, P13 and the tight P² + V² = 1.

*Sequential measurements* need λ to be resampled after each measurement. That requires fresh randomness, again a non-recurring resource (compare Lemma 3 and §5).

*Limitation:* it is a single-system model. It fails at contextuality for d ≥ 3 and at Bell composites. Main §3.4, clause (3), already handles these by contextual or correlated realizations. The programme already uses a construction of this type, so this is informed, not new.

**C3 (classical coherent waves).**
*Reproduces:*
- interference;
- path distinguishability with markers;
- the tight quadratic duality (Theorem 1);
- quadratic intensity detection;
- sequential polarizer statistics (Malus chains give the qubit's sequential cos² statistics in intensity);
- stable equivalence: two beams with the same Stokes vector are indistinguishable under every linear-optical continuation, the analogue of the density operator.

*Fails:* single-event exclusivity. A single quantum triggers one detector: anticorrelation below the classical bound ([Lv] Grangier, Roger, Aspect 1986). It also fails Bell violations.

*What would be needed to turn intensities into exclusive single-event probabilities:* a conserved, unsplittable carrier sampled in proportion to intensity, with exclusivity across distant detectors. For one particle this is local (a pilot-wave particle guided by its wave). For several entangled carriers the guiding wave must live on configuration space, which imports the tensor-product composition of QM. **So the failure of C3 cannot be avoided without supplying P15 together with configuration-space composition.** That is the D2 content of §D, not a feature of classical waves.

**My earlier two-carrier coincidence mechanism (scrutinized).**
- It is a classical degree-2 correlator of two independent carriers read by coincidence.
- It yields quadratic coincidence fringes and I₃ = 0 for the same reason classical intensity does.
- It needs coincidence post-selection, provides no single-event exclusivity and no sub-Poissonian statistics, and supplies none of D1 or D2.
- My earlier description of interference order as a "sharp witness" is withdrawn.
- No visibility bound is claimed, since port visibility can reach 1 in one output port.
- It is a C3-type construction, not a selection mechanism.

***

## 5. Informational renewal (questions 1–7)

**A testable, non-tautological definition.** Renewal of an apparatus with head H and log L means two things:
- (a) after the renewal operation, the head's response, established by apparatus tomography against a fixed reference set of probe preparations, is independent of the apparatus's history;
- (b) the exported record occupies degrees of freedom that no permitted continuation of the system and head couples to, including timing channels.

Clause (b) is required by the accepted #1998 finding that a sign and its timing can jointly reveal what neither reveals alone. If renewal is instead *defined* as "restoration of operational equivalence", then "renewal preserves equivalence" is a tautology.

1. **Can a classical theory renew?** Yes, exactly: see C1. The cost is one ready bit per use ([P] MR-1 Lemma R). The procedure fails once a finite supply is exhausted.
2. **Can a non-quantum theory preserve operational equivalence through every permitted continuation?** Yes. Every operational theory does so for its own equivalence classes: classical, Spekkens, stabilizer and boxworld theories. The non-trivial content is which preparations are equivalent. For a hidden-variable account of QM, preserving the quantum equivalences forces preparation contextuality ([Lr] Spekkens 2005).
3. **Does QM require complete renewal of a detector?** No. Detectors with memory (dead time, afterpulsing) are described by QM as larger systems or as quantum combs. Complete renewal is needed only for the idealization "the same instrument on every use", and that holds in every theory.
4. **Can quantum instruments keep hidden apparatus memory while preserving the relevant equivalences?** Yes. Take a dilation of an instrument on S ⊗ H, followed by SWAP(H, L) with a fresh head.
   - Every continuation acting on S alone sees the same instrument.
   - Continuations that couple to L can reveal history, as in the quantum eraser. They do the same with classical polarization markers.
   - This is consistent with the accepted #1997 finding: a detector can regain its prescribed response while still carrying useful information.
5. **Necessary, sufficient, both or neither?** Neither, for QM specifically.
   - It is necessary for repeatable identical instruments in every theory.
   - It is sufficient for nothing quantum, since C1 renews exactly.
   - Its resource content matters for departures (Lemma 3), not for selection.
6. **Must composing arbitrarily many incomplete observations expose hidden information?** Only if the hidden carrier is bounded and not refreshed. With a fixed finite carrier, yes: Main C3 necessity, I(past; future | present) ≤ log₂ m (`card_hidden_ge_two_pow_Istar` [K]), and the growth of the required dimension with horizon. With an unbounded carrier or a fresh-randomness supply, no: see C2′ with resampling. The retired finite-total-state-space assumption is what made exposure necessary.
7. **What independent restriction could prevent reconstruction?** Only a bound on the hidden *resource rate*, meaning the memory or fresh randomness available to the realization within the light cone of the experiment.
   - A local substratum with a finite alphabet offers a number of configurations exponential in the light-cone volume. At laboratory horizons such a bound therefore does not bite unless a much stronger restriction is posited, for example an area-type entropy bound, which is not adopted here.
   - The physically testable form is resource accounting: compare the memory cost of classically simulating a sequential protocol ([Lv] Budroni, Fagundes, Kleinmann, arXiv:1902.06517) with the hidden resource available, measured independently of the target statistics.

***

## C. Strongest counterexample: real QM, and where the complex structure lives

**Construction [H, using Lv sources].**
- Write a complex density operator as ρ = A + iB, with A real symmetric and B real antisymmetric. Let J = [[0, −1], [1, 0]].
- Map ρ ↦ ρ̃ = A ⊗ I/2 + B ⊗ J/2, observables O = C + iD ↦ Õ = C ⊗ I + D ⊗ J, and unitaries X + iY ↦ X ⊗ I + Y ⊗ J.

*Checks, by hand:*
- ρ̃ is real symmetric: (B ⊗ J)ᵀ = (−B) ⊗ (−J) = B ⊗ J.
- In the ±i eigenbasis of J, ρ̃ splits into blocks ρ/2 and ρ̄/2, so it is positive with unit trace.
- tr(ρ̃Õ) = tr(AC) − tr(BD) = tr(ρO).
- Products are preserved because J² = −I.

**One global J shared by all systems reproduces complex QM on every experiment** ([Lv] McKague, Mosca, Gisin, PRL 102, 020505 (2009)). This is T6′. Real QM instead composes independently prepared systems by the real tensor product, with no shared J. It violates local tomography by exactly one dimension: two rebits have a real-symmetric 4 × 4 state space of dimension 10, against 3 × 3 = 9 locally. The missing parameter is the Y ⊗ Y correlation, which equals −J ⊗ J and so is a real observable [H]. In a network with independent sources it predicts different statistics ([Lv] Renou et al., Nature 600, 625 (2021)), which experiments disfavour ([Lv] Li et al., PRL 128, 040402 (2022)), under the assumption that the sources are independent.

Later work disputes that this rules out real numbers:
- a modified real composition rule matching all multipartite experiments ([Lv] Barrios Hita et al., PRL 136 (2026));
- an analysis showing the network test relies on an assumption that cannot itself be tested ([Lv] Hoffreumon & Woods, arXiv:2504.02808 and arXiv:2603.19208);
- an analysis of partial independence ([Lv] Weilenmann, Gisin, Sekatski, arXiv:2502.20102).

**Relation to OI.**
- OI's native representation from S ⇒ D ⇒ Q_fb is real: it uses permutation matrices (Main finite-horizon theorem).
- Complex kinematics is taken as given in the completion results. The coherent-completion classification (`sameData_unitary_or_transpose` [K]) fixes completions only up to unitary gauge and *one global antiunitary orientation reversal*, within complex kinematics that it assumes.
- The corpus records that the complex field is selected only modulo energy observability or local tomography, neither of which is supplied (complex-phys REPORT).

T6′ shows what that orientation is operationally: the state of a single shared degree of freedom J. Antiunitary reversal is the map J ↦ −J. In OI terms the open question becomes concrete:

> **Is the orientation that carries the complex structure of the accessible theory a single global datum of the substratum, or a datum of each independently prepared source?**

- Global orientation gives T6′, which is operationally complex QM.
- Orientation per source gives T6, which is disfavoured by the network experiments if their source-independence assumption holds.

OI's own Bell construction uses correlated initial laws (Main §3.3, S ⇒ D). OI therefore cannot appeal to ontic source independence. It needs a statement about *operational* independence of accessible preparations, and that statement is exactly what decides global versus local orientation.

**Hypothesis (not a result).** A global antiunitary corresponds to reversing the direction of phase evolution (e^{−iHt} versus e^{+iHt}). A deterministic substratum with one global update direction is a natural candidate for a global orientation. This is an interpretation awaiting derivation. It is not evidence.

**Distinguishing prediction.**
- If an OI interface yields per-source orientation, it predicts the real-QM network bound and is disfavoured.
- If it yields a global orientation, it predicts complex QM in all network tests.

**First unresolved obligation:** derive, from an OI interface, the operational composition rule for independently prepared accessible systems, and with it whether the orientation is shared.

**Status of C5.** No decisive counterexample to "OI plus D1 plus D2 yields QM" is found. The strongest partial counterexample is the pair T6 and T6′. Both satisfy every principle OI establishes, reproduce the complete operational qubit, and support repeated measurement, renewal, interference and composition.
- T6 differs from QM only through its composition rule, which is a precisely identified domain with an experimental test.
- T6′ does not differ from QM in any experiment. It shows that the complex structure can be carried by a single global degree of freedom.

***

## D. Minimum additional principle

**D1 (non-torsion elementary symmetry).** An elementary two-outcome system has an accessible reversible operation of infinite order that preserves a sharp readout, together with an accessible reversible operation that moves that readout's axis. By Theorem 1 this gives:
- the ball;
- tight P² + V² = 1;
- the affine (Born) rule for one bit.

Together with ds1 (an effective additive amplitude group without torsion is needed for I₂ ≠ 0 with I₃ = 0), it indicates that both the accessible phase group and the effective amplitude group must avoid torsion. It does not exclude T4, T5 or T6–T8.

**D2 (finite unit, composition with interaction).** Three parts:
- a finite information unit (P15);
- local tomography for composites of independently prepared accessible systems;
- the existence of a reversible interaction that generates correlations.

Under D1, D2 selects the three-ball and complex QM (Masanes, Müller, Augusiak, Pérez-García, PNAS 110, 16373 (2013): [Lv] at abstract level for the information unit, continuous reversibility and local tomography; the interaction condition is from [Lr]). The corpus analogue is `three_of_nativeGateOf` [K], with d ∈ {1, 3}.
- D2 is the weakest condition found that excludes T5 (through P15) and T6–T8 (through local tomography and interaction) without assuming the target quantum structure.
- For the real-versus-complex alternative of §C, the accessible theory satisfies D2's local-tomography part exactly when the orientation is global (T6′ is operationally complex QM, which is locally tomographic) and fails it when the orientation is per source (T6).

**How to establish or refute.**
- D1: decide whether some OI interface implements a non-torsion accessible operation (Lemma 3 says it must draw on an open, unbounded environment). Candidate source: the continuum hidden-sub-state route of #1007.
- D2: decide whether the corpus's composite interface yields LT, or a global orientation, for operationally independent sources.

A refutation of D2 would be a native construction in which independently prepared accessible systems compose by the real tensor product.

***

## E. Dependency map

**Established:**
- Universal finite representability (Main §3.4; `finite_horizon_equivalence` [K]).
- Gluing realization, including PR-type and contextual behaviour.
- Observer theory = permutation theory on the configuration interface (`obsTheory_rule_independent` [K]).
- No elementary drivability on the monomial class (`substratumClass_not_drivesElementary` [K]).
- Hidden-memory and C3 bounds [K].
- Completion uniqueness up to orientation, within complex kinematics (`sameData_unitary_or_transpose` [K]).
- K1 dimension dichotomy d ∈ {1, 3} given its premises [K].
- K2 cone Q₃ under two-operation hypotheses (`pairCone_eq_Q3_of_drive_maxCone` [K]).
- ds1 torsion obstruction [K].
- Conditional exclusion of even p ≥ 4 (Main §3.1).

**Supplied premises (stated as such in the corpus):**
- complex matrix kinematics in `FiniteOperationalTheory`;
- local tomography (`CompositeInterface.lean`);
- continuously tunable state mixing ("the datum is a postulate", `StateMixingCoupling.lean`);
- the epistemic restriction (H-ISO);
- phase-free richness and implementation locality in the OI⁺ characterization.

**Unresolved:** D1's native source; D2, meaning the composition rule and global orientation; derivation of complex kinematics; native double-slit; native contextuality for d ≥ 3.

**Incompatible requirements:**
- The strong Local Friendliness form of P10 is incompatible with universal QM.
- A fixed finite carrier is incompatible with D1 (Lemma 2).
- Tightness of P² + V² = 1 is incompatible with a polytope state space.

**New in this assessment (hand-derived, unreviewed):** Theorem 1 and its removal analysis; Lemmas 2–3; the identification of the orientation with the global J of T6′.

***

## G. Proposed decisive question (scientific design)

**Question.** For an OI interface whose accessible preparations are operationally independent across distinct sources, is the accessible composite theory of two elementary systems:
- locally tomographic with a shared orientation (complex QM), or
- real with per-source orientation?

**Hypotheses.**
- H_glob: the orientation is a single global datum, giving T6′, which is operationally complex.
- H_loc: the orientation is carried per source, giving T6.
- H_none: no composition rule follows from the interface without a further premise.

**Discriminating comparison.** Whether the composite accessible state space has the product of the local dimensions: 16 = 4 × 4 for complex qubits, against 10 ≠ 3 × 3 for rebits. Equivalently, whether the Y ⊗ Y parameter is locally accessible. Experimentally this is the independent-source network test.

**Analytical targets.**
1. Formalize T6′ ≡ complex QM and T6 ≢ complex QM. The map C → M₂(ℝ) and one global J (exact linear algebra).
2. Theorem 1 in the simplified form with B orthogonal, where two circle subgroups with distinct axes give a ball.
3. Lemma 2, on the finite accessible group of a fixed finite carrier.
4. Within the corpus's composite interface, show which of H_glob, H_loc and H_none holds, using the existing completion classification as the uniqueness side.

**Lean candidates (for independent certification).** Targets 1–3 are finite-dimensional linear algebra and convex geometry, and are feasible in Mathlib. Target 4 connects to `JordanClassification.lean` and `CompositeInterface.lean`.

**Physical assumptions.**
- Operational independence of sources, stated at the accessible level.
- No new substratum premise.
- The orientation hypothesis remains a hypothesis until derived.

**Falsification.**
- H_glob is refuted by a native construction with per-source orientation and operational source independence.
- H_loc is refuted by a derivation of LT from the interface.
- H_none is established if both constructions are compatible with all OI principles, in which case D2 is an irreducible premise.

***

## H. Overlooked connections

1. **The residual orientation in the completion classification is the global rebit of real QM.** The uniqueness theorem leaves exactly "one global antiunitary orientation reversal". The McKague–Mosca–Gisin construction shows that complex QM is real QM with one shared orientation degree of freedom. Real QM with per-source orientation is the alternative tested by network experiments. This turns the open "derivation of complex kinematics" into a decidable composition question (§C, §G). The 2026 literature disputing whether real QM is excluded makes this composition rule, not single-system structure, the deciding question.

2. **The duality exponent, drivability and torsion-freeness come from one missing datum, and that datum does not distinguish quantum from classical waves.**
   - Theorem 1 shows that tight D² + V² = 1 follows from a non-torsion phase step and an axis-moving reversible operation. This datum is closely related to the corpus's open drivability question and to the ds1 torsion-freeness requirement: all three fail on a fixed finite carrier (Lemma 2, ds1).
   - D + V ≤ 1 is excluded only when both a non-torsion phase and an axis-moving operation are present. It is satisfied by the stabilizer qubit, a quantum subtheory.
   - Classical polarization optics satisfies the full hypotheses.
   - So an investigation of "when D² + V² ≤ 1 follows from carrier and readout physics" (#1994) reduces to the drivability question and cannot by itself separate QM from classical waves. Testing the inequality without tightness cannot separate p ≤ 2.

3. **Renewal is theory-neutral, but its resource is the resource of non-torsion operations.** Renewal by export holds exactly in classical theories (C1) and is not required by QM (§5). Lemma 3 shows that any accessible operation of infinite order on a substratum with a finite alphabet requires an open system that draws on environmental degrees of freedom outside every finite region, with no recurrence. That is the same kind of supply renewal consumes. So the resource accounting of renewal bears on D1 and on departures. Renewal itself does not bear on selection.

***

## 6. Structural inclusion and experimental departures

**Candidate:** ∅ ≠ D_QM ⊊ D_OI, where both are sets of physical configurations under common laws.

- *Existence of a quantum regime:* yes per finite experiment (gluing), and for the full single-qubit theory with a continuum hidden sector (C2′). It is not established for composites, which require D2.
- *Necessity of the defining conditions:*
  - D1 *forces* tightness (Theorem 1). Without the axis-moving element the ball is allowed but not forced.
  - A non-torsion (dense) accessible phase is necessary for V to be tight at every azimuth.
  - D2 is necessary to exclude T6–T8 under LT-based reconstructions. Whether OI could replace D2 by a different composition principle is open.
- *Stability under composition and repetition:* repetition needs a fresh-resource supply (Lemma 3, §5). Composition stability is the D2 question.
- *Realizability outside the regime:* yes. The gluing theorem realizes PR-type and other non-quantum families, so D_QM ⊊ D_OI holds at the level of representability.
- *Observable distinctions:* none follow without a bound on the hidden resource. Every candidate departure found here (supply exhaustion, phase-reference degradation, memory-cost excess in long sequential protocols) has a quantum counterpart with matched finite references or memories. A genuine departure needs a case where QM with all matched resources is exact while the OI realization must deviate. No such case was identified.
- **The network test of §C is the one place where the OI composition rule makes a direct experimental difference.**

***

## 7. Self-scrutiny and corrections to my earlier reviews

My earlier review of F1-G (`REVIEW-F1-G-general-register-incompatibility.md`, in this directory) contained the following overstatements, recorded here as corrections.
- (a) Calling the interference order a "sharp witness" is withdrawn (see §4).
- (b) My objection that "complementary A" was ill-posed was too strong.
- (c) The phrase "does not bear on the quantum question" took an outside-view stance. The observer-level question is the relevant one.
- (d) The classical-explanation control should be stated at the observer level.
- (e) The review should have cited the existing baseline: Main §3.4 (the gluing theorem, the Kochen–Specker clause (3), and the hidden-memory remark) and the ds1 kernel torsion result.

**Duplications identified during this assessment:**
- My Peres–Mermin machine is a special case of the gluing theorem.
- "Forced export" follows from Main's remark that bijective completions carry H(X<t | X_t) and from MR-1 Lemma R.
- My torsion lemma duplicates ds1.
- My symplectic and stabilizer reading duplicates Main §3.2 and its supporting records.

**Adversarial checks on this assessment:**
- *Theorem 1* uses the compactness of affine automorphism groups of a convex body, the existence of a fixed point, the absence of two-dimensional connected subgroups of SO(3), and normalization. The step "B preserves the axis of a normal circle subgroup" uses only that the fixed set of a normal subgroup is invariant. The first-harmonic assumption (H3) carries real weight: without it the fringe is not the rotation of one functional.
- *Lemma 2* assumes that admissible preparations are closed under operations and that every operation is a stochastic map on the fixed carrier. It relies on two standard results cited from recollection: the asymptotic periodicity of powers of a finite stochastic matrix, and Schur's theorem on finitely generated periodic linear groups. Its conclusion fails as soon as operations draw on unbounded environments, which is the content of Lemma 3.
- *§C* rests on the global-J encoding, checked by hand, and on the cited literature for the network results. It does not claim that OI predicts H_glob.

***

## 8. Reconstruction literature: assumptions and implications for OI

| Result | Exact assumptions (as verified or recalled) | Theorem | OI-derivable? | Unexplained | Counterexample when an assumption is removed | Simplifies the programme? |
|---|---|---|---|---|---|---|
| Masanes–Müller 2011 [Lv abstract] | finite dimension, local tomography, equivalence of subspaces, symmetry, all measurements allowed | finite-dimensional complex QM | LT: open; symmetry: needs D1 | LT, continuity | drop LT: real/quaternionic QM | yes: fixes the targets D1 and D2 |
| Masanes–Müller–Augusiak–Pérez-García 2013 [Lv abstract; interaction condition Lr] | information unit, continuous reversible dynamics, local tomography, and existence of an interaction | QM (bit = 3-ball) | the d ∈ {1, 3} analogue holds [K] given its premises | continuity, interaction | drop interaction: B^n balls; drop continuity: stabilizer, gbit | yes |
| Barnum–Müller–Ududec 2014 [Lv abstract] | no higher-order interference, classical decomposability, strong symmetry; plus energy observability | Jordan-algebraic theories; plus energy observability gives complex QM | I₃ = 0 with I₂ ≠ 0 fails at most geometries of the native additive fragment (ds1) | decomposability, energy observability | drop energy observability: real/quaternionic, balls | partly |
| Hardy 2001 [Lr] | five axioms including continuity and K_AB = K_A K_B | QM | continuity: no (Lemma 2 on fixed carriers) | continuity | drop continuity: classical | consistent with D1 |
| Chiribella–D'Ariano–Perinotti 2011 [Lr] | causality, distinguishability, compression, local distinguishability, conditioning, purification | QM | purification has an OI analogue at the global level (bijective completion) | local distinguishability (LT) | drop purification: classical | purification in OI is global, not per system, which bears on D2 |
| Barnum–Barrett–Leifer–Wilce 2007 [Lv] | GPT framework | universal broadcasting only in classical theories | | | | shows P13 selects only nonclassicality |
| Plávala 2016 [Lv] | GPT framework | all pairs compatible iff simplex | | | | shows P5 selects only nonclassicality |
| Gross–Müller–Colbeck–Dahlsten 2010 [Lv] | boxworld | reversible dynamics trivial | | | | excludes boxworld via P2/P12 |
| Aaronson 2004 [Lv abstract] | amplitude vectors with p-norm and linear maps | for p ≠ 2, only generalized permutations | relates to Main §3.1 | | | consistent with Theorem 1 |
| Sorkin 1994 [Lv] | measure theory on histories | hierarchy I_k | I₃ = 0 natively open | | classical waves satisfy I₃ = 0 | P14 alone is not selecting |
| Goyal–Knuth–Skilling 2010 [Lv abstract] | pairs of reals per outcome sequence, symmetry and consistency | Feynman rules | pair structure not native | why pairs | | needs D1-type phase |
| Gleason 1957; Busch 2003 [Lr] | Hilbert-space effect structure | Born rule | presupposes Hilbert space | | | no |
| Information causality 2009; macroscopic locality 2010 [Lr] | specific information principles | bound correlations; not the full quantum set | corpus: about the principles, not OI | | | no |
| Spekkens 2005 [Lr]; Kochen–Specker 1967 [Lv existence] | ontological models | QM is preparation-contextual; a qubit model exists | C2′ realizable | | | locates where OI must be contextual |
| Bartlett–Rudolph–Spekkens 2012 [Lv] | epistemic restriction on Liouville mechanics | equals Gaussian QM | P16 analogue | non-Gaussian operations | | shows P16 is not selecting |
| McKague–Mosca–Gisin 2009; Renou 2021; Li 2022; Barrios Hita 2026; Hoffreumon–Woods [Lv] | real versus complex composition | see §C | open (D2) | orientation | | yes (§C) |
| Bong et al. 2020 [Lv] | Local Friendliness | QM violates the LF inequalities | OI substratum gives absolute events, so Bell already binds | | | no new constraint beyond Bell for OI |
| Budroni–Fagundes–Kleinmann [Lv arXiv] | finite-state machines | memory cost of temporal correlations | bears on §5 question 7 | | | departure accounting |
| Hardy 2004, "ontological excess baggage" [Lv via secondary sources only] | ontological models | the ontic space of a qubit is infinite | consistent with Lemma 2 | | | consistent |

***

## 9. References (public)

**Corpus (at `74af1b8a532b0ab9ad41f3ed1b82c65f6d5ff426`):**
- `papers/Main.md` §3.1, §3.2, §3.3, §3.4.
- Kernel modules: `verification/lean-mathlib/OIBridge/{Equivalence, C3Necessity, StructuralClosure, SubstratumInterfaceAudit, StateMixingCoupling, JordanClassification, CompositeInterface, K1Bridge, EqvK2MaxCone, CentralObservation, FlowEndpoint}.lean`.
- `verification/programmes/oi-qm/phenomena/ds1-1210-20261206/`.
- `verification/programmes/oi-qm/reconstruction/{measurement-record-formation, classical-two-use-premise-sufficiency-914-20261210, complex-phys-1217-20261130, selection-discriminator-20261113, purification-914-20261205}/`.
- `verification/programmes/oi-qm/born/born-exp-lean-1059-20261206/`.
- `verification/programmes/oi-qm/bell/finite-bell-calibration-1060-20261209/`.
- `verification/audits/foundations/MINIMAL-REPERTOIRE-AUDIT.md`.
- Public Issues: #914, #1994, #1997, #1998.

**Literature:**
- McKague, Mosca, Gisin, PRL 102, 020505 (2009), arXiv:0810.1923.
- Renou et al., Nature 600, 625 (2021).
- Li et al., PRL 128, 040402 (2022).
- Barrios Hita et al., PRL 136 (2026), DOI 10.1103/4k13-sdjh.
- Hoffreumon, Woods, arXiv:2504.02808 and arXiv:2603.19208.
- Weilenmann, Gisin, Sekatski, arXiv:2502.20102.
- Masanes, Müller, NJP 13, 063001 (2011), arXiv:1004.1483.
- Masanes, Müller, Augusiak, Pérez-García, PNAS 110, 16373 (2013), arXiv:1208.0493.
- Barnum, Müller, Ududec, NJP 16, 123029 (2014), arXiv:1403.4147.
- Barnum, Barrett, Leifer, Wilce, PRL 99, 240501 (2007).
- Plávala, PRA 94, 042108 (2016), arXiv:1608.05614.
- Gross, Müller, Colbeck, Dahlsten, PRL 104, 080402 (2010), arXiv:0910.1840.
- Aaronson, arXiv:quant-ph/0401062.
- Goyal, Knuth, Skilling, PRA 81, 022109 (2010), arXiv:0907.0909.
- Sorkin, arXiv:gr-qc/9401003.
- Eberly, Qian, Vamivakas, Optica 4, 1113 (2017).
- Grangier, Roger, Aspect, Europhys. Lett. 1, 173 (1986).
- Bartlett, Rudolph, Spekkens, PRA 86, 012103 (2012).
- Bong et al., Nature Physics 16, 1199 (2020), arXiv:1907.05607.
- Budroni, Fagundes, Kleinmann, arXiv:1902.06517.
- Kochen, Specker, J. Math. Mech. 17, 59 (1967).

**Cited from recollection only (unverified):** Hardy, arXiv:quant-ph/0101012; Chiribella, D'Ariano, Perinotti, PRA 84, 012311 (2011); Spekkens, PRA 71, 052108 (2005); Breuer (1995); Gisin (1990); Bartlett, Rudolph, Spekkens, Rev. Mod. Phys. 79, 555 (2007); Gleason (1957); Busch (2003); Pawłowski et al. (2009); Navascués–Wunderlich (2010).

***

## 10. Independent versus informed findings

**Independent (this assessment):**
- Theorem 1 and its removal analysis, including D + V ≤ 1 as a marker of torsion via the stabilizer qubit.
- Lemma 3, and the link it draws between renewal's resource and non-torsion operations.
- The identification of the completion classification's residual orientation with the global J of real QM, and the global-versus-per-source composition question (§C, §G).
- The answers to the renewal questions, with the testable definition.

**Informed by earlier work:**
- Lemma 2, which elaborates Main's finite-realization results and the kernel's permutation theory.
- C2′, which the corpus uses as I2.
- The torsion requirement (ds1).
- The symplectic and stabilizer readings (Main §3.2).
- The classical two-use counterexample (the corpus record).
- The characterization of my own two-carrier mechanism, as corrected.
