# GS7: independent assessment of energy, composition and real entanglement

**Reviewer:** Claude, independent scientific reviewer.
**Corpus base:** `main` at `5211efe0de308a88fbb9f5c416aec13c4e7d0b55`.
**Prior authorship.** I wrote the GS5 assessment (`research/h5-review-handoff/claude/reviews/GS5-independent-quantum-selection-assessment.md` at `44dd41c1b4072d2ec635417605f3274fafe05914`) and its first addendum (`GS5-addendum-1-orientation-and-composition.md` at `8de10f1eea47231e3b01a22e3237366668777b0d`, SHA-256 `7fcbf39652e7a890740025f336de823a2179616ac349b156ff161d949d228441`). My reassessment of those constructions here is a self-correction, not an independent check; its corrections are published separately as `GS5-addendum-2-shared-reference-correction.md`. The inequalities of §§3–5 were proposed by others and submitted for independent verification. I derived each verdict by hand before reading any assessment of them other than their statements.
**Status.** Every derivation here is by hand and paper only: no computation, numerical search, Lean or Lake execution was performed. Results marked [H] await independent review and are not kernel-checked. [Lv] marks a literature statement verified at its source.

***

## 1. Summary in plain language

Each quantum system, written over the real numbers, carries its own "orientation", the real operator J that plays the role of i. When two such systems are combined by the ordinary real tensor product, their orientations can agree (the aligned half of the joint space, which is ordinary complex quantum composition) or disagree (the anti-aligned half).

1. **A shared classical coin cannot align independently prepared real systems.** Every real separable state (a fact known for two rebits since Caves, Fuchs and Rungta 2001), every classical mixture of independent real preparations included, puts exactly half its weight in each half. My earlier "shared classical orientation reference" (GS5 addendum 1, §5 option 3) is therefore wrong as a real-quantum construction. The resource that does work is known: a shared coin in the *complex* description is, in the *real* description, an entangled real reference frame. That frame is non-distillable and can be copied locally to new systems without using up entanglement (Weilenmann, Gisin and Sekatski 2025, building on McKague, Mosca and Gisin 2009).
2. **The proposed energy–entanglement inequality is correct and sharp.** If energy is the size of the time-evolution generator and the local energies have a common positive floor m, a mean shortfall of at most ε from energy additivity forces the trace distance from every real separable state to be at least ½ − ε/(2m). The two-rebit family attains this bound exactly for every ε, and the version using an occupied energy range is also correct and sharp.
3. **What it does not show.** The "entanglement" exists only relative to the real tensor product. Read in ordinary complex quantum mechanics, the states it calls maximally entangled are plain product states. Exact energy additivity is *equivalent*, not merely sufficient, to the common-orientation composition rule, so the energy premise relocates the composition postulate rather than deriving it. The absolute size of the action scale cancels from every inequality here.

Verdict on the principal question: the relation between energy and real entanglement is a **conditional mathematical restriction within the real-tensor-product representation**. It is not shown to be a physical necessity of observational incompleteness. Its physical content is exactly the premise that the energy of a composite, identified with its generator magnitude, is the sum of local energies with a common positive floor, and that premise is equivalent to the composition rule it was meant to explain.

## 2. Setting and two basic facts

Systems a and b are finite-dimensional real spaces carrying orthogonal complex structures J_a, J_b (J² = −I, Jᵀ = −J). Local energies E_a, E_b are real symmetric, E_a commutes with J_a, E_b with J_b. On the real tensor product write J₁ = J_a ⊗ I, J₂ = I ⊗ J_b, E₁ = E_a ⊗ I, E₂ = I ⊗ E_b. All four commute pairwise. Then
- Q = J₁J₂ is a symmetric involution;
- P_al = (I − Q)/2 and P_anti = (I + Q)/2;
- A = −J₁E₁ − J₂E₂ is the free generator (antisymmetric), with |A| = (−A²)^{1/2}.

This is Myrheim's decomposition ([Lv] arXiv:quant-ph/9905037, §5, eq. (39)). Algebraically it is the statement ℂ ⊗_ℝ ℂ ≅ ℂ ⊕ ℂ: the real tensor product of two complex systems is the direct sum of their complex tensor product and their conjugate tensor product, and Q is the central element separating the two summands.

**Fact 1 (separable states sit on the midpoint) [H].** For every real symmetric ρ and every antisymmetric J, Tr(ρJ) = 0, because Tr(ρJ) = Tr((ρJ)ᵀ) = −Tr(Jρ). Hence Tr[(ρ_A ⊗ ρ_B)Q] = Tr(ρ_AJ_a)Tr(ρ_BJ_b) = 0 for every real product state, and by linearity

  **Tr(σQ) = 0 and Tr(σP_anti) = ½ for every real separable σ.**

No commutation of ρ_A with J_a is needed. For two rebits this is the necessity half of the Caves–Fuchs–Rungta criterion that a real two-rebit state is separable iff Tr(ρ σ_y⊗σ_y) = 0 ([Lv] Found. Phys. Lett. 14, 199 (2001), eqs. (1.10), (3.3)); Prasannan et al. note that any combination of tensor products of skew-symmetric operators witnesses real entanglement in the same way ([Lv] PRA 103, L040402 (2021)). The same holds on the larger set of real states invariant under partial transposition (σ^{T_A} = σ), since Q^{T_A} = −Q. That set is the one Weilenmann et al. use as their computable relaxation ([Lv] arXiv:2502.20102, App. A.6).

**Fact 2 (energy identities) [H].** Expanding,

  A² = −E₁² − E₂² + 2QE₁E₂, so (E₁ + E₂)² + A² = 4E₁E₂P_anti.

All operators involved commute, so with E_a, E_b ≥ 0,

  |A| = (E₁ + E₂)P_al + |E₁ − E₂|P_anti, and E₁ + E₂ − |A| = 2M P_anti, with M = min(E₁, E₂)

taken in the joint spectrum. These are the identities of GS5 addendum 1, §3, re-derived. They need only E_a, E_b ≥ 0 and the stated commutations. Positivity is used to take the square root as E₁ + E₂ on the aligned half.

## 3. The energy–entanglement inequality (Investigation B)

**Claim B.** Suppose M ≥ mI with m > 0, ρ is any real density operator, and the mean shortfall satisfies δ = Tr[ρ(E₁ + E₂ − |A|)] ≤ ε. Then

  D_sep(ρ) := inf over real separable σ of ½‖ρ − σ‖₁ ≥ max(0, ½ − ε/(2m)).

**Proof [H].**
- (M − m)P_anti ≥ 0, since M − m ≥ 0 and P_anti ≥ 0 commute. So δ = 2Tr(ρMP_anti) ≥ 2m·p with p = Tr(ρP_anti), and p ≤ ε/(2m). This holds for every positive ρ; ρ need not commute with anything.
- For any 0 ≤ F ≤ I, ½‖ρ − σ‖₁ ≥ |Tr(Fρ) − Tr(Fσ)|. With F = P_anti and Fact 1, ½‖ρ − σ‖₁ ≥ ½ − p ≥ ½ − ε/(2m) for every real separable σ.

**Stress tests.**

| Variation | Effect on Claim B |
|---|---|
| Arbitrary finite dimensions, unequal carrier dimensions | none; nothing used the dimensions |
| Pure or mixed ρ; ρ not commuting with E or Q | none; only Tr(ρX) ≥ Tr(ρY) for X ≥ Y is used |
| Degenerate spectra | none; M is defined by the joint spectral calculus, and every joint eigenspace V_e ⊗ V_f is Q-invariant |
| E_a not commuting with J_a | the setting fails: A is then not antisymmetric and Fact 2 does not hold. Commutation is a necessary hypothesis |
| Separability over a larger set (states invariant under partial transpose) | bound unchanged (Fact 1 extends) |
| Distance to independent (product) preparations, D_ind ≥ D_sep | bound applies |
| Separability defined by the complex tensor product | **bound fails**: aligned states include complex product states. The bound is representation-dependent (§6) |
| Other contractive distinguishability measures | follow by data processing through {P_al, P_anti}: the real relative entropy of entanglement satisfies E_R ≥ 1 − h₂(min(p, ½)) ≥ 1 − h₂(ε/(2m)) for ε ≤ m, with h₂ the binary entropy in bits |
| Imperfect generator identification: physical energies differ from E₁ + E₂ and |A| by at most η₁ and η₂ in operator norm | replace ε by ε + η₁ + η₂ |
| m → 0 or ε ≥ m | bound becomes 0, which is correct (§4) |

**Necessary hypotheses.**
- The real tensor product as the composition of the two carriers.
- Local complex-linearity of each energy ([E_a, J_a] = 0).
- E_a, E_b ≥ 0 relative to the zero at which energy is identified with |A|.
- A positive floor m for M on the states considered.
- One time parameter and one frequency unit for both systems.

Strict positivity enters only through m; without it, §5 replaces Claim B.

**Exact matching.** If ε = 0 then p = 0, so ρ = P_alρP_al, which is Myrheim's physical-state condition, and D_sep(ρ) ≥ ½. Conversely, every ρ supported on the aligned half has δ = 0. Under a positive floor, **exact mean additivity ⇔ support in the aligned half ⇔ one common complex structure on the support** [H]. This equivalence is central to §6.

## 4. Sharpness and consequences (Investigation C)

**Saturating family [H].** On two rebits take E_a = E_b = mI and ρ_t = (I − tQ)/4 with 0 ≤ t ≤ 1.
- ρ_t has eigenvalues (1 ± t)/4 ≥ 0. Tr Q = 0 and Q² = I give Tr(ρ_tQ) = −t.
- δ = 2m Tr(ρ_tP_anti) = m(1 + Tr(ρ_tQ)) = m(1 − t). Confirmed.
- I/4 = (I/2) ⊗ (I/2) is a real product, and ½‖ρ_t − I/4‖₁ = ½ · t · Tr|Q|/4 = t/2. With the lower bound ½ − δ/(2m) = t/2, this gives **D_sep(ρ_t) = t/2 exactly**. Confirmed.

**Sharpness over the whole range.** For ε ∈ [0, m], ρ_{1−ε/m} attains the bound. For ε ≥ m, the product I/4 has δ = m ≤ ε and D = 0. So the bound, as a function of ε under the hypothesis δ ≤ ε, is attained for every ε ≥ 0 [H].

**General carriers [H].** Choose 2-dimensional J-invariant subspaces of the eigenspaces of E_a and E_b on which M equals the floor m. Embed ρ_t there. The distance stays ≤ t/2 (the same product state works) and ≥ t/2 (Claim B). So the bound is sharp for every carrier in which the floor is attained, with m the actual floor.

**Prior art at the endpoint.** At t = 1, ρ₁ = P_al/2 = ½(|Φ⁻⟩⟨Φ⁻| + |Ψ⁺⟩⟨Ψ⁺|) = (I + σ_y⊗σ_y)/4. This is the state Weilenmann, Gisin and Sekatski self-test in the Renou network. In the complex description it is the classically correlated mixture ½(|y₊y₊⟩⟨y₊y₊| + |y₋y₋⟩⟨y₋y₋|). They report D_sep = ½, obtained from a semidefinite program, real entanglement of formation 1 ebit, and that this entanglement is bound ([Lv] arXiv:2502.20102, App. A.5–A.7, D). Fact 1 gives an analytic proof of their lower bound ½ for every state in the aligned half, in any dimension.

**Stronger consequences.**
- *Real entanglement of formation (two rebits only).* For real two-rebit states the Caves–Fuchs–Rungta formula gives E_F through C = |Tr(ρ σ_y⊗σ_y)| = |Tr(ρQ)| = |1 − 2p| ≥ 1 − ε/m. So E_F ≥ h₂((1 + √(1 − (1 − ε/m)²))/2) for ε ≤ m. ([Lv] Caves–Fuchs–Rungta, eqs. (1.10), (3.1).) No general-dimension E_F bound is claimed.
- *Relative entropy.* E_R ≥ 1 − h₂(ε/(2m)) (table above). It is attained by ρ_t, since S(ρ_t‖I/4) = 1 − h₂((1 + t)/2) [H].
- *Minimum resource and cost.* Real LOCC maps real separable states to real separable states, and D_sep and E_R are non-increasing under it. Preparing an energy-additive pair from independent real preparations therefore needs an entangling real operation or a pre-existing nonseparable real resource [H]. The amount need not be supplied per pair. The aligned resource is bound entangled (nothing distillable) and locally broadcastable: a holder of one reference rebit can attach a fresh rebit to the frame with one local orthogonal two-rebit operation ([Lv] arXiv:2502.20102, App. D, eqs. (D19)–(D23)). So **repeated preparation and reference reuse cost no further entanglement once one global frame exists.** A per-pair consumption claim is refuted.
- *Many systems.* Pairwise exact additivity among n systems forces every pair into its aligned half. Alignment is then transitive on the support (J₁ = J₂ and J₂ = J₃ there imply J₁ = J₃), and every pair has D_sep ≥ ½. Real entanglement is not monogamous ([Lv] Wootters, Found. Phys. 42, 19 (2012)), so this is consistent.

## 5. Occupied energy range instead of a global floor (Investigation D)

**Claim D.** With E_a, E_b ≥ 0, a threshold m > 0, Π = Π_a ⊗ Π_b (Π_x the spectral projector of E_x on [m, ∞)), q = Tr(ρΠ) and δ ≤ ε,

  D_sep(ρ) ≥ ½ max(0, q − ε/m).

**Proof [H].**
- Π_x commutes with J_x, so Π_xJ_x is antisymmetric. As in Fact 1, Tr(σΠQ) = 0 for every real separable σ.
- ΠQ is a symmetric operator with spectrum in {−1, 0, 1}, so ‖ΠQ‖ ≤ 1.
- M ≥ mΠ, so δ ≥ 2m Tr(ρΠP_anti), i.e. Tr(ρΠP_anti) ≤ ε/(2m), and Tr(ρΠQ) = 2Tr(ρΠP_anti) − q ≤ ε/m − q.
- Hence ½‖ρ − σ‖₁ ≥ ½|Tr((ρ − σ)ΠQ)| ≥ ½(q − ε/m).

ΠQ is a valid witness: zero on every real separable state, with no postselection and no division by q.

**Sharpness [H].** Take carriers in which E_a and E_b each have the eigenvalues 0 and m on 2-dimensional J-invariant spaces. Let
- ρ = q·ρ_t (on the m,m block) + (1 − q)·(I/4 on the 0,0 block). Then δ = qm(1 − t).
- σ = q·(I/4 on the m,m block) + (1 − q)·(I/4 on the 0,0 block). Each block term is a real product, so σ is real separable, and ½‖ρ − σ‖₁ = qt/2.

With ε = δ, the bound gives ½(q − q(1 − t)) = qt/2. So the bound is attained.

**Stronger form [H].** Measure the joint energy blocks k (with occupations q_k and floors μ_k = min on block k) together with the sector. Every real separable state gives equal sector weights within each block, so

  D_sep ≥ ½ Σ_k |a_k − b_k|, with a_k + b_k = q_k and Σ_k 2μ_k b_k ≤ ε.

The worst case under the energy budget neutralizes the blocks with the lowest floors first. The bound is therefore ½(q₊ − K(ε)), where q₊ is the occupation of the blocks with μ_k > 0 and K(ε) is the largest occupation of such blocks whose cost Σ μ_kq_k fits within ε (a fractional knapsack). It reduces to Claim D for a single threshold.

**Zero modes.** They do not invalidate any step. Blocks with M = 0 carry no constraint, and the bound uses only the occupation above threshold. They are exactly where the corpus records that the dynamics-defined complex structure is undefined (the null sector of `complex-phys-1217-20261130/REPORT.md`, §6.3).

**Robustness.** The bound is affine and monotone in q and ε: with q ≥ q̂ − η and true shortfall ≤ ε̂, D_sep ≥ ½(q̂ − η − ε̂/m). q and ε must refer to the same preparation and the same energy convention.

**Offsets, inversion and transition energies.**
- *Spectrum inversion* (J_b, E_b) ↦ (−J_b, cI − E_b) maps Q ↦ −Q and exchanges the halves. The real separable set does not depend on the labelling, so D_sep(ρ) is unchanged. Inversion changes which half an energy-additive state occupies, never whether it is real-entangled [H].
- *Offsets* are different. Changing the zero of E_x changes the generator, hence |A|, hence what "additivity" asserts. With zeros chosen freely, the floor can be set to 0 and Claim B becomes vacuous. Claim D with zeros at the local ground levels then still constrains the excited–excited occupation.
- *Transition energies* referenced to the ground fix Π and m. They do not fix the zero at which energy equals |A|. That zero is a premise: under ground-referenced zeros, it says the ground state is stationary in the real carrier.
- The corpus already shows that the dynamics-defined orientation depends on this zero: for e^{tA} = e^{−i(H−c)t}, J_dyn = −i sgn(H − c) (complex-phys REPORT, §6.3, item 3).

**Can a universal positive floor be avoided?** Yes, if the zero is fixed: Claim D replaces the floor by an occupied range above a fixed zero. A physically fixed zero cannot be avoided, because the shortfall is not defined without one.

## 6. Physical counterexamples and representation dependence (Investigation E)

**Strongest counterexample (to the reading of §§3–5 as a physical requirement).**
- *The complex tensor-product model.* Myrheim's restriction ρ = P_alρP_al, equivalently ordinary complex QM, satisfies:
  - exact additivity, positivity and a common time direction;
  - complex QM's network statistics;
  - operational independence: independent preparations are complex product states.

  Its composition law contains no entanglement at all. Every state that Claim B calls maximally real-entangled is a product state there. The distance ½ is measured to real separable states, which this model never admits as physical.
- *Decorated real QM* ([Lv] arXiv:2502.20102, discussion preceding §VI; McKague–Mosca–Gisin, who use one ancilla rebit per party in a jointly entangled two-dimensional subspace) is a second counterexample of the same kind. It keeps the real tensor product and supplies the entanglement once, as a bound-entangled, locally broadcastable frame. Its accessible predictions equal complex QM's, with no per-preparation resource.

So "independently existing systems must acquire shared nonclassical structure" holds only within the real tensor product as the physical composition law [H].

**The eight questions.**
1. *Does the entanglement disappear in complex QM?* Yes. The aligned half is the complex tensor product, and complex product states lie in it.
2. *Can an embedded observer measure the witness Q (or ΠQ)?* Not with local real measurements and classical communication: the two-rebit states (I ± σ_y⊗σ_y)/4 are indistinguishable that way ([Lv] Wu et al., PRL 126, 090401 (2021)). A joint measurement is needed. Q is a product of local complex-linear operators (J_a is the local phase rotation by i), and it is central in the algebra they generate. By Fact 2, on blocks where M > 0, Q is a function of E₁, E₂ and |A|. So Q is measurable whenever the composite generator energy is observable jointly with the local energies. In OI this is **inaccessible under present evidence**: the composite interface (`verification/lean-mathlib/OIBridge/CompositeInterface.lean`) carries no complex structure and takes local tomography as a premise.
3. *Is P_anti accessible through independently justified operations?* In real QM it is an ordinary joint observable. In complex QM it is not part of the theory (it would be a superselection label of a sector that does not exist). In OI it is undetermined, as for question 2.
4. *Do restricted measurements hide the distinction?* Not if only measurements are restricted to complex-linear ones, because Q stays in the generated algebra (question 2). Restricting the *state space* to the aligned half removes it: the comparison states are then not physical.
5. *Can a different composition law reproduce every accessible prediction without the resource?* Yes: the complex tensor product; the quotient composite of Barrios Hita et al., whose flag states "formally resemble entanglement" but are defined to be separable ([Lv] arXiv:2503.17307); the combination rule of Hoffreumon and Woods ([Lv] arXiv:2504.02808); and decorated real QM (one frame, prepared once). The first three move the aligned/anti-aligned distinction into the composition law, which is exactly the representation dependence of Claim B.
6. *Does the energy argument assume the complex composition it seeks?* Effectively yes. It assumes local complex structures and the real tensor product, and its premise, exact additivity of generator magnitude with a positive floor, is equivalent to one common complex structure on the state's support (§3). It derives nothing weaker than the composition rule. It re-expresses that rule as an energy statement, whose independent physical justification is the open obligation. This matches the corpus's own finding that the complex field is selected only modulo energy observability (CX-EOBS) or local tomography (complex-phys REPORT, §7).
7. *Can a shared reference keep operational independence while violating microscopic independence?* Yes; decorated real QM does exactly this. Two caveats:
   - "Microscopic" there means the real-QM description. A deeper non-quantum substratum (OI's hypothesis) is not bound by real-QM separability.
   - A classical correlation in a hidden layer can underlie an entangled effective state, just as OI's Bell construction uses correlated initial laws.

   So the obstruction of Fact 1 excludes a classical reference *at the level of the accessible real description*, not at substratum level.
8. *Can independent systems become aligned only through later interaction?*
   - Not by real-separable operations (they preserve the separable set) [H].
   - Not by any reversible operation on the pair alone acting on all product inputs (the maximally mixed product is invariant and keeps anti weight ½) [H].
   - Yes, by an entangling interaction with a system that already carries a frame, at no entropy cost for a fresh pure system (local broadcasting).
   - Whether a universal, marginal-preserving channel aligns two arbitrary unknown independent complex preparations without a frame is **unresolved**. The obvious construction yields an equal mixture of the target and its partial conjugate.

**Reassessment of earlier conclusions (GS5 addendum 1).**

| Earlier conclusion | Scope that survives |
|---|---|
| ≥ 1 bit of entropy exported per independently prepared pair | only for aligning maximally mixed inputs with no pre-existing frame. For n systems the bound is n − 1 bits in total (the aligned subspace has dimension N/2^{n−1}). With a frame, a fresh pure system aligns at zero entropy cost |
| Dynamical alignment needs antilinear couplings | relative to complex QM only. In real QM such couplings are ordinary local operations. The operative requirement is real entanglement (an entangling operation or a frame) |
| Every sector-changing transformation anticommutes with an individual J | **false as stated**. Any real operator splits into four parts by commutation or anticommutation with J₁ and J₂. An operator changes sectors iff its part antilinear in exactly one factor is nonzero. The broadcasting unitary, which commutes with one rebit's J and is neither on the other, is an example |
| Alignment propagates through connected interaction networks | only as kinematic transitivity on a state space restricted by pairwise exact additivity (§4). Energy conservation does not propagate it (addendum 1, §4, stands) |
| Role of an independently fixed energy zero | stands for *which* half is selected and for the meaning of the shortfall. Not needed for the real-entanglement conclusion once some labelling makes energy exactly additive with a positive floor (§5) |

## 7. Finite interactions and the GS6 comparison (Investigation F)

The controlling definitions and the six calibration conditions of the reported finite-contact comparison were not available to me. I have not reconstructed that experiment, and I make no statement about its probabilities.

General points that hold independently of it [H]:
- *Infinitesimal versus finite.* The energy argument concerns the free composite generator. Two composition rules with equal local capabilities can already differ in the composite generator: |A| = E₁ + E₂ on the aligned half and |E₁ − E₂| on the anti-aligned half. So equal local capabilities do not imply equal composite capabilities, even infinitesimally, once composite energy is observable.
- *Restricted versus general discrimination.* A separation between specified implementations bounds nothing about all real-versus-complex discrimination. Conversely, ½‖ρ_al − ρ_ind‖₁ bounds every discriminator's acceptance difference between two input preparations.
- *The smallest connecting assumption.* The discriminator's acceptance operator commutes with Q and with the joint energy blocks, and its sector restrictions have input-independent expectations on the relevant input family. Then its acceptance probability is affine in the block sector weights, and Claims B and D bound it through ε/m. Checking this needs the full definitions.
- *The smallest additional measurement.* A joint measurement of composite generator energy alongside the local energies. Its outcome distribution determines 2M·P_anti directly (Fact 2).
- *Finite precision.* Claims B and D are affine in ε, q and the identification errors η (§§3, 5), so finite calibration error degrades them continuously.

## 8. Energy, gravity and the action scale (Investigation G)

- **Conversion factor.** Write E = S_*|A| for every system and the composite. Then δ and m scale by S_*, and ε/(2m), q − ε/m and every other inequality here are dimensionless and independent of S_*. **The inequalities determine nothing about the value of S_*** [H].
- **Universality.** Suppose E_x = S_x|A_x| for each system and E_ab = S_ab|A| for the composite, with additivity on the aligned half (where |A| = |A_a| + |A_b|). If both local frequencies can vary independently and nonzero, additivity forces S_a = S_b = S_ab [H]. This is the familiar argument that additive energies and additive frequencies share one conversion constant. It gives universality among systems that compose and interact, not an absolute value. On the anti-aligned half frequencies do not add, so the argument needs the aligned half.
- **Separate dependencies.**

| Ingredient | Composition argument | Gravitational calibration (`papers/GR.md`) |
|---|---|---|
| Energy observability | needed for the composite (question 2) | thermal and transition energies |
| Positivity | positive floor (Claim B), or E ≥ 0 above a fixed zero (Claim D) | not used in the same form |
| Energy zero | needed: it defines \|A\| and the shortfall | H-slope fixes only the infrared slope; the global statement E_n = ħω_n + E_0 needs full H-balance and carries an additive constant E_0 |
| Conservation vs additivity | additivity is what selects; conservation does not | conservation enters via the Clausius relation |
| Common time orientation | needed (inversion exchanges halves) | horizon/KMS orientation |
| Frequency–energy conversion | cancels | ħ = c³ε²/(4Gσ), conditional on H-slope, H-count, horizon and frame conditions, local boost structure and detailed balance |

- **One treatment of offsets?** The composition argument needs an absolute generator zero: energy equals |A| at a definite zero. The gravitational calibration leaves an additive offset E_0 that its slope argument does not fix. The paper keeps vacuum-offset decoupling open at G3 (`papers/GR.md`, §6.2). A consistent single treatment would require the composition zero and the gravitating zero to be the same physical quantity. Neither programme supplies it. This is a shared open obligation. Nothing here bears on the suspended gravitational work, and that work is not reopened.

## 9. Claim-by-claim verdicts

| Claim | Verdict |
|---|---|
| Fact 1: Tr(σP_anti) = ½ for every real separable σ (and every partial-transpose-invariant real state) | established within scope [H]; prior art for two rebits (Caves–Fuchs–Rungta) |
| A shared classical random variable with real product factors aligns real systems | refuted [H] |
| My earlier §5 option 3 as a real-QM construction | refuted; the valid version is a real-entangled frame (prior art) |
| Identities of Fact 2 | established within scope [H] |
| Claim B, D_sep ≥ max(0, ½ − ε/(2m)) | established within scope [H] (real tensor product, local complex-linearity, E ≥ 0, floor m) |
| ρ_t: δ = m(1 − t), D_sep = t/2; sharp for all ε ≥ 0 | established within scope [H] |
| Claim D, occupied-range bound, and its sharpness | established within scope [H] |
| E_R ≥ 1 − h₂(ε/(2m)), attained by ρ_t | established within scope [H] |
| Exact additivity with positive floor ⇔ common complex structure on the support | established within scope [H] |
| Per-pair consumption of entanglement or entropy | refuted in general; holds only in the frame-free maximally mixed case |
| Energy–entanglement relation as a physical necessity of OI | unresolved, and not supported. It is conditional on the real tensor product and on a premise equivalent to the composition rule |
| Witness Q accessible to an embedded OI observer | inaccessible under present evidence |
| Inequalities fix or constrain the value of S_* | refuted (cancels); universality conditional on aligned-half additivity |
| Connection to the finite-contact comparison | inaccessible under present evidence (definitions not available) |

## 10. Literature and novelty

- **Established previously.**
  - The sector decomposition (Myrheim 1999).
  - Fact 1 for two rebits, as half of the separability criterion Tr(ρ σ_y⊗σ_y) = 0, and the complex-separable, real-entangled state (I + σ_y⊗σ_y)/4 with real concurrence 1, real entanglement of formation 1 and bound entanglement (Caves–Fuchs–Rungta 2001). Wootters (2012) shows real entanglement is not monogamous. Skew⊗skew witnesses in general dimension are noted by Prasannan et al. (2021).
  - Local real indistinguishability of (I ± σ_y⊗σ_y)/4 (Wu et al. 2021).
  - D_sep = ½ for that state (Weilenmann, Gisin and Sekatski 2025, by semidefinite programming), together with its local broadcastability and the sufficiency of a pre-shared entangled frame for every network with independent sources.
  - The real-QM simulation of complex QM by an entangled reference (McKague–Mosca–Gisin 2009; Aleksandrova–Borish–Wootters 2013, with Stueckelberg's rule).
  - The failure of rescue by shared randomness in the Renou network (Renou et al. 2021). Their Bell-scenario simulation gives the ancilla pair exactly the state above.
  - Energy observability as a single-system selector of the complex field (Barnum–Müller–Ududec 2014, Theorem 39), stated there as an alternative to local tomography and without assumptions about composites.
  - A heuristic analogy between the universal rebit and the single phase factor e^{−iEt/ħ} of a definite-energy composite (Aleksandrova–Borish–Wootters 2013).
- **Straightforward consequences.**
  - The analytic lower bound D_sep ≥ ½|Tr(ρQ)|, hence D_sep = ½ for every state in the aligned half, in any dimension.
  - The shared-classical-reference obstruction, which is Fact 1 plus convexity. It is implicit in the results above, though I found it nowhere in exactly this form.
- **Refinements I did not find in the sources checked.** None is claimed novel here: the search was limited, and an unsuccessful search is not evidence.
  - The energy–entanglement inequality of Claim B and its sharpness across the whole error range.
  - The occupied-range extension (Claim D) and its knapsack form.
  - The equivalence of exact generator-energy additivity, under a positive floor, with a common orientation.
  No paper I checked derives a shared J or real entanglement from energy additivity or positivity under the real tensor product.
- **The interpretation within OI** (§11) is mine and conditional.

## 11. Implications

**For OI and quantum reconstruction.** The composition question does not reduce to energy in a way that adds physical support. Generator-energy additivity *is* the common-orientation rule in another form.

The live alternatives remain:
- complex composition as a postulate (or a consequence of energy observability, if that can be independently sourced);
- real composition with a pre-existing global entangled frame;
- real composition with independent orientations, which the network experiments disfavour under their independence assumption.

Experiment cannot separate the first two. They differ only in ontology. The decisive physical question is whether OI's accessible composite makes the relative orientation Q observable (§6, question 2). If it does not, the real-versus-complex distinction for OI composites has no operational content beyond the network tests.

**For gravity and energy calibration.** The common dependency is an absolute energy zero together with the identification of energy with generator magnitude. The action scale's value is untouched. Its universality follows only from aligned-half additivity.

## 12. Minimal Lean certification targets

All are finite-dimensional real linear algebra (Mathlib `Matrix`):
1. For real symmetric ρ and antisymmetric J, Tr(ρJ) = 0. Then Tr((ρ_A ⊗ ρ_B)(J_a ⊗ J_b)) = 0, and the convex-hull version.
2. Under pairwise commutation: (E₁ + E₂)² + A² = 4E₁E₂P_anti. A 2×2-block version first.
3. For PSD ρ and commuting PSD M ≥ mI, P projection: Tr(ρMP) ≥ m·Tr(ρP). With target 1 and ½‖ρ − σ‖₁ ≥ |Tr(Fρ − Fσ)|, this gives Claim B.
4. ρ_t on ℝ⁴ with Q = J ⊗ J: Tr(ρ_tQ) = −t and ½‖ρ_t − I/4‖₁ = t/2.
5. ΠQ witness: Tr(σΠQ) = 0 on separable σ and ‖ΠQ‖ ≤ 1. Hence Claim D.

## 13. Smallest decisive successor investigation

Determine from the corpus's composite interface and the lifted dynamics whether the relative orientation Q = J_aJ_b lies in OI's accessible joint observable algebra. Equivalently: is composite generator energy observable together with the local energies? This is paper-level, one question, and decisive.
- If Q is inaccessible, every energy–entanglement statement here is an internal representation fact with no operational consequence for OI.
- If Q is accessible, OI predicts a definite ⟨Q⟩ for independent preparations (−1 for complex composition, 0 for independent real encodings), and that is a testable composition signature.

## 14. References (public)

- J. Myrheim, arXiv:quant-ph/9905037 (1999), §5, eqs. (37)–(40).
- M. Weilenmann, N. Gisin, P. Sekatski, "Partial independence suffices to rule out Real Quantum Theory experimentally", PRL 135, 180201 (2025), arXiv:2502.20102 (v2), §§IV–V, Appendices A.5–A.7 and D.
- C. M. Caves, C. A. Fuchs, P. Rungta, Found. Phys. Lett. 14, 199 (2001), arXiv:quant-ph/0009063.
- M. McKague, M. Mosca, N. Gisin, PRL 102, 020505 (2009), arXiv:0810.1923.
- A. Aleksandrova, V. Borish, W. K. Wootters, PRA 87, 052106 (2013), arXiv:1210.4535.
- W. K. Wootters, Found. Phys. 42, 19 (2012), arXiv:1007.1479.
- K.-D. Wu et al., PRL 126, 090401 (2021), arXiv:2007.14847.
- V. Prasannan et al., PRA 103, L040402 (2021), arXiv:2102.01450.
- M.-O. Renou et al., Nature 600, 625 (2021), arXiv:2101.10873.
- H. Barnum, M. P. Müller, C. Ududec, NJP 16, 123029 (2014), arXiv:1403.4147.
- Barrios Hita et al., PRL 136 (2026), DOI 10.1103/4k13-sdjh, arXiv:2503.17307.
- T. Hoffreumon, M. P. Woods, "The locality of quantum theory does not require complex numbers", arXiv:2504.02808.
- E. C. G. Stueckelberg, Helv. Phys. Acta 33, 727 (1960).
