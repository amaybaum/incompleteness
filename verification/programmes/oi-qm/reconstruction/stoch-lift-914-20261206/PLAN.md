# STOCH-LIFT: can stochastic or incomplete observation escape the linear-lift obstructions? (theorem proposal)

**Status.** Draft plan, paper only; execution needs the owner's approval of its freeze (§A.50 item 5); adopts no premise. Theorem proposal with a minimal Lean formalization plan; Lean implementation is not authorized. Model-written, revision r4. An independent non-author model review of r1 returned REVISE, with blocking findings B1–B9 and nits N1–N13. Its delta review of r2 returned REVISE, with blocking findings R1–R3 and nits N-a to N-d. Its confirmation check of r3 returned CONFIRMED WITH NITS, with two wording nits (H7 and the QO-4 closure check). All are applied here, the last two in the reviewer's exact wording. The paper arguments are the writer's hand derivations [W]. The reviews hand-checked Parts I–III, II(c′)'s main statement, J*L̃ = LJ* and CE1–CE6. Nothing here is established (§A.46 item 1).

**Authorization.** Owner `amaybaum`, #914.
- **Comment 7452910415** (2026-12-06T06:20Z), verbatim: "Prepare a bounded paper-only plan for the approximate and stochastic observer-level linear lifts, restricted to classes not already excluded. […] Distinguish mathematical representability from physical selection. […] No new premises are adopted. No simulations, manuscript changes or additional verification infrastructure are authorized. Gravity remains an independent research direction. Use minimum-sufficient verification."
- **Comment 7452941953** (instruction of 2026-12-06T06:22Z, recorded 06:23:11Z by the coordinating session), verbatim:
  > "Make a substantive Lean-verifiable theorem an explicit objective of the approximate and stochastic observer-level linearity investigation. Review the existing exact LIFT, approximate LIFT, LAW-LIFT, EMERGENT-LIN and kernel-verified operational obstruction results before selecting the theorem. Prioritize a general theorem determining whether stochastic observation can overcome existing deterministic linear-lift obstructions. In particular, investigate whether conditional averaging converts an admissible stochastic lift into a deterministic effective representation without increasing its linear evolution defect, and under which conditions information-recovery bounds transfer. Consider both positive constructions and general impossibility theorems. The result should: Extend existing mathematical knowledge rather than merely formalize a trivial special case. Avoid assuming microscopic linearity or quantum kinematics. Have explicit hypotheses and counterexamples outside their scope. Be suitable for Lean formalization using existing infrastructure. Address an outstanding scientific obligation under #914. First establish the mathematical statement on paper and assess its Lean feasibility. Bring forward the proposed theorem and a minimal formalization plan for approval. No new physical premises, simulations or verification infrastructure. Do not begin Lean implementation until separately authorized."
- **Comment 7453079544** (recorded 06:35:19Z): owner notes of 06:24Z, 06:29Z and 06:30Z, partly verbatim. Among them:
  - "the theorem must constrain the information retained by the stochastic representation itself, not merely its average";
  - "I particularly support beginning with finite discrete probability if that retains the essential mathematical content";
  - "We should derive stochasticity and effective linearity from observational incompleteness, rather than introduce stochasticity as an additional resource to obtain linearity";
  - randomness is treated "either as arising from hidden physical states or as an explicitly conditional mathematical assumption";
  - "the existing deterministic obstruction transfers only if the hidden-state representation satisfies its original hypotheses. Determinism alone does not guarantee that";
  - "We should avoid formalizing a redundant result merely to obtain another Lean proof."

**Goal link (§A.47).** #914, row 12 (L3). The work decides, at a stated scope, three things: whether stochastic lifts, whose randomness comes from hidden states or from a labelled seed, escape the deterministic linear-lift obstructions; whether conditional averaging preserves the defect; and under which access conditions an observer can hold an informative linear law. It bears on QM-E:168 (selecting Θ without a free coefficient) and on JR:197 (a non-monomial admissible operator) only through whether a lift class survives. It decides neither, and no quantum or physical selection.

**Sources.** `main` at `b758f941`. That commit is `ccf3e77c` plus RELEV, whose blob `8f276215` is identical to `be00e508`. Short names:
- LIFT, A-LIFT, LAW = `verification/programmes/oi-qm/reconstruction/{lift-914-20261128, approximate-lift-914-20261128, law-lift-914-20261130}/`;
- EL = `verification/programmes/substratum/emergent-lin-1049-20261201/`;
- CC = `.../reconstruction/complex-carrier-20261126/`;
- QM-E = `verification/programmes/oi-qm/qm-ext-e-914-20261205/RESULT.md`;
- JR = `verification/audits/physical-realization/joint-gaps-914-20261206/JOINT-REASSESS.md`;
- RELEV = `verification/audits/physical-realization/relev-audit-914-20261206/RELEV-AUDIT.md`;
- LSA = `verification/audits/foundations/lift-source-audit.md`;
- A★ = `verification/programmes/substratum/recursive-substates/f2-1-coherence-sourcing/amendments/A-star.md`;
- kernel `verification/lean-mathlib/OIBridge/{ExecSource,LiftSource,LiftAudit}.lean`.

***

## 0. Objective and the distinctions it keeps

**Objective.** Under what conditions does incomplete observation of deterministic, possibly nonlinear dynamics yield a linear effective description that retains information about the underlying state? The ideal result is a condition for linear amplitude dynamics to emerge under restricted observation. The acceptable fallback is an impossibility theorem that names the missing physical condition.

**Two questions, scored separately (§5).**
- **Q-R (representability):** whether the complete state (V, H) admits an informative representation obeying a fixed linear law.
- **Q-O (observational emergence, primary):** whether an embedded observer can hold such a law from its records without access to the complete state.

**Kinds of linearity.**
- **(i) Microscopic linearity (A5).** It is not assumed. A5 is not on the posit ledger [Main:740]. Substratum:100 keeps it as "a named conditional assumption, not a universal condition on the substratum … nonlinear updates are admissible".
- **(ii) Ensemble linearity.** Koopman and transfer operators are linear for every bijection [Main:272; SM:242; EL-AUDIT:57; A★:38-45].
- **(ii′) NL5 [EL-AUDIT:58].** A fixed linear law obeyed by an informative observable field. The theorem concerns (ii′). It is stated in the Koopman representation, where (ii) holds automatically, but (ii′) is a constraint rather than something automatic. It is distinct from (i), (ii) and (iii).
- **(iii) Quantum amplitudes.** Complex amplitudes, unitarity on a space not fixed by the configuration count, non-monomial operations, and a quadratic readout. The theorem bears on (iii) only through the conditional chain from lift to complex structure in CC, which is conditional on LIN and LIFT [CC PRESERVATION:37] and needs H-PF [:67-70]. It does not supply that chain.

**The A5 scope of the test model.** The test model of §1–§4, the binary cubic rule, is additive over 𝔽₂ and satisfies A5 (= NL1, EL-AUDIT:54). Every result on it is an A5-scoped instance. Parts I and II, and Part II(c′), do not use A5. No rule outside A5 is known to satisfy RB. EL's R_q is the candidate nonlinear test case; whether RB holds for it is not examined, because R_q has no free-orbit spectral analysis on record.

## 1. What exists (§A.19), and what reduces to it

- **LIFT (exact).** Model: binary cubic (2,1,3) on ℤ³, full product Haar, readout u₀, target the real wave law G at β = 1/3. Lift: deterministic, measurable, exactly equivariant in space and one tick, with finite second moment. Result: constant almost surely, for every Borel decoder [LIFT PRESERVATION:9-15; REPORT:80]. LIFT PLAN:19 lists approximate lifts, stochastic lifts and changed sampling as separate questions.
- **A-LIFT (approximate).** Same model. The field f is deterministic and |f| ≤ 1; the defect is δ(f) = ‖Lf‖ with L = U + U⁻¹ − ⅓Σ(T_{e_k} + T_{−e_k}); recovery is p(f) = μ{bf ≥ ½}. Result: p ≤ min{1, ⅔(1 + (8√3/π)√δ)}. The proof uses the free orbit of b, the identity σ_b = law of m, the density bound M = 96/π³, and Cauchy–Schwarz against λ² + m² [A-LIFT REPORT:41-80].
- **LAW (dependence on the invariant law).**
  - The Haar obstruction depends on the law: exact positives exist (Q1c), and every one is fine-tuned under flip noise [LAW REPORT:125-133, :233-238].
  - Q1b proves the weighted Cauchy–Schwarz bound for every invariant law and every ±1 readout, through the spectral measure σ_b [LAW REPORT:116-124].
  - Q1d bounds the density of σ_b by 2^{|W|} for balanced window readouts under Haar [:134-140].
- **EL (NL5 for nonlinear ℤ/q rules).**
  - Q1 is NEGATIVE-SCOPED (site readout); Q2-F is NEGATIVE-FINITE-Q; Q2-R is REGIME-PROVED for R_q [EL-RESULT:14-98].
  - Q4 is ME-NEGATIVE-SCOPED for R-MEAN, a residual conditioned on a coarse record filtration that is not a factor, under H-DITHER and H-ARCH [EL-Q4-RESULT:21-27, :118].
- **Non-factor observer projections already in the corpus.**
  - Exact projected evolution with memory, for a projection P that need not commute with U [SM:242-252].
  - EL Q4's record-conditional residual (above).
- **Kernel.** Classical stochastic maps preserve diagonal states, and the theories they generate execute no layer flow (`stochasticChannel_preservesDiag`, `stochastic_not_layerFlowExecutable`, LiftSource.lean:256, :262). `coherentLiftClass_eq_substratumClass` is at :164. Leaving the monomial class is necessary (ExecSource.lean:52). L3 is underdetermined [LSA:299, :317-324]. OIBridge has no `condExp`; it uses `Lp.compMeasurePreserving` once (ObservableRigidity.lean:219).
- **Koopman and transfer operators.** The corpus already records:
  - automatic linearity NL3 and NL4 [EL-AUDIT:56-57, :90-103];
  - that the compressed Koopman operator is positive, unital and nonnegative in the indicator basis [A★:38-45];
  - that Koopman phases are excluded by the record-basis premise [QM-E:103-104, :150];
  - that other-basis lifts are rejected as declared [A★ N1, N4, N6-N8].

**Reduction, stated plainly.**
- A hidden-state lift on the LIFT carrier is a deterministic lift on that carrier. LIFT and A-LIFT apply to it exactly where their hypotheses hold (§2).
- Part I(a)–(b) is the resolvent form of LAW Q1b. Its new reach is an arbitrary polynomial L in the Koopman operators of an arbitrary measure-preserving action.
- **Not in the corpus:**
  - the transfer of the bound to intertwining extensions, with the averaging statements (Part I(d));
  - the decomposition of the defect against RB for a record subspace, and the law-closure lemma (Part II);
  - the exact independence statement for product extensions (Part III).

## 2. Transfer of LIFT to hidden-state lifts, hypothesis by hypothesis

A hidden-state lift is Z = g(V, H). Its randomness is H conditioned on V, distributed by the hidden-sector law.

| LIFT hypothesis | Holds for Z = g(V, H) when | Can fail when |
|-|-|-|
| exact (δ = 0) | the lift is exact | approximate lifts (A-LIFT covers deterministic ones) |
| deterministic | always on the full carrier | an exogenous seed |
| measurable | g is measurable | — |
| the binary cubic rule is the whole dynamics | the full carrier *is* the lattice, with H its unobserved sites and slices | H lies beyond the lattice: driven by it (a skew product, so the rule is only a factor) or acting back on it (so the visible lattice is not autonomous) |
| product Haar | the full law is Haar on the lattice | other invariant laws (LAW Q1c), or joinings on an extended carrier |
| finite second moment | E Z² < ∞ | heavy-tailed g |
| equivariance, u₀, G at β = 1/3, one tick | as LIFT fixes them | changed sampling, other targets or readouts |

## 3. The proposed theorem

**Setting (no linearity of the rule).**
- K is a real Hilbert space. W: Γ → O(K) is the Koopman representation of a measure-preserving action of a group Γ: the full bijection and its spatial symmetries.
- L = Σ a_g W_g is a finite real combination.
- b ∈ K is the target. The defect is δ(Z) = ‖LZ‖ and the correlation is c(Z) = ⟨b, Z⟩.
- **RB(C), dual form.** For all λ > 0 and all Z: |⟨b,Z⟩|² ≤ (C/λ)(‖LZ‖² + λ²‖Z‖²). This is equivalent to ⟨b,(L*L + λ²)⁻¹b⟩ ≤ C/λ.
- On a probability carrier with b = ±1, the recovery of a field Z is p_θ(Z) = P(bZ ≥ θ) for a margin θ ∈ (0, 1]. This is read on Z itself, so the readout uses Z's own randomness.

**Hypotheses.**
- **H1.** The joint description is stationary: W̃ is a measure-preserving action.
- **H2.** RB(C).
- **H3.** Intertwining: W̃_g J = J W_g for all g, with J an isometry.
- **H4.** The record subspace 𝓡 is W-invariant (used only in II(c)).
- **H5.** A margin θ > 0 and an amplitude bound (|Z| ≤ 1, or a stated ‖Z‖₂).
- **H6.** The target b is native (b ∈ range J), and lies in 𝓡 for Part II.
- **H7.** Ergodicity of a sub-semigroup S ⊆ Γ with W_s𝓡 ⊆ 𝓡 for s ∈ S, such as the backward time semigroup of a past-record algebra or the stated cocompact spatial subgroup. It is used only in the one-sided case, to estimate stationary record statistics, and hence δ_O, from one record history. The estimate is a limit: δ_O is the increasing limit of suprema over finite-dimensional subspaces of 𝓡, each of which is a function of finitely many ergodic averages. Without such an S, ergodicity of Γ gives no one-history estimate. For Haar on the binary cubic rule, U, U² and every spatial sublattice act with free label orbits, so these sub-actions are mixing [LIFT REPORT:57-66].

Self-adjointness of L is not used. With L*L in place of L², I(a)–(d) hold for any finite combination L, and H3 for all g supplies L̃*J = JL*.

**Part I (correlation–defect bound and its transfer).**
- (a) For every Z: |c(Z)|² ≤ ⟨b,(L*L + λ²)⁻¹b⟩ (‖LZ‖² + λ²‖Z‖²).
- (b) Under RB(C): |c(Z)|² ≤ 2C‖Z‖δ(Z). In particular, δ(Z) = 0 implies c(Z) = 0.
- (c) **Bound on the lift itself.** If |Z| ≤ 1, then p_θ(Z) ≤ (1 + |c(Z)|)/(1 + θ). In general, θp − ‖Z‖₂√(1−p) ≤ |c(Z)|. For Borel decoders with no margin, no bound holds at δ > 0 (CE5: Z = εb). The margin is the hypothesis that turns a defect bound into an information bound.
- (d) **No escape through intertwining extensions.** Under H3, Jb satisfies RB(C) in K̃, so (b) and (c) bound every Z ∈ K̃. The averaged field J*Z satisfies:
  - c(J*Z) = c(Z);
  - ‖J*Z‖ ≤ ‖Z‖;
  - ‖LJ*Z‖ ≤ ‖L̃Z‖, because J*L̃ = LJ*.

  Recovery of J*Z neither bounds nor is bounded by recovery of Z (CE6).
- Binary cubic instance under Haar: C = πM = 96/π², and √(2C) = 8√3/π. This instance is A5-scoped.

**The averaging question of 06:22Z, answered.**
- Conditional averaging onto an invariant record algebra does not increase the defect and preserves c (I(d), II(c)). An invariant record algebra means a factor; for an extension, the averaging is J*.
- Onto a non-invariant algebra, averaging can increase the defect (CE4).
- Recovery bounds transfer through c, not through the averaged field's recovery (CE6). The bound on the stochastic lift itself is I(c) applied to Z.

**Part II (record subspaces).** Let 𝓡 ⊆ K be the record-measurable observables, P = E[· | 𝒜] the projection onto it, and b ∈ 𝓡. For f ∈ 𝓡, the *record-correlated defect* is δ_O(f) = ‖PLf‖. It is the part of the defect correlated with records. It is a function of stationary record statistics whenever, for each h with a_h ≠ 0, W_h𝓡 ⊆ 𝓡 or W_h*𝓡 ⊆ 𝓡, since ⟨g, W_h f⟩ = ⟨W_h*g, f⟩. Otherwise it need not be.
- (a) δ(f)² = δ_O(f)² + ε⊥(f)², where ε⊥(f) = ‖(1 − P)Lf‖.
- (b) Under RB(C): ε⊥(f)² ≥ c(f)⁴/(4C²‖f‖²) − δ_O(f)².
- (c) **Factor observers.** If 𝓡 is W-invariant, then PL = LP and δ_O = δ.
- (c′) **Law-closed observers.** If W_h f ∈ 𝓡 for every h with a_h ≠ 0, then Lf ∈ 𝓡, δ_O(f) = δ(f), and Part I holds with δ_O. So an informative field with δ_O = 0 requires at least one term W_h f of the law to be unrecorded. Two-sided closure is needed for this conclusion. If 𝓡 is closed under some terms in one direction only, for example a past-record filtration with U⁻¹𝓡 ⊆ 𝓡, then δ_O is testable from record statistics while δ_O < δ is possible. δ_O = 0 then states that the observer's one-step predictions obey the law, and II(b) requires an innovation ‖(1 − P)Lf‖ ≥ c²/(2C‖f‖).
- (d) Informative fields with δ_O = 0 exist when the record algebra omits the law's terms. Example: 𝓡 = span{1,b} and f = b. Here δ_O vanishes because no term of Lb is recorded: no test of the law is made. The instance is vacuous and is not a positive (§5).

**Part III (exogenous seed, under the labelled conditional assumption X-EXO).**
- Γ = ℤ × ℤ³ acts on (Ω, ν), preserving ν, and acts diagonally on (X × Ω, μ ⊗ ν).
- Under Haar on the binary cubic model (A5-scoped), every exact Z satisfies Z ∈ 1 ⊗ L²(ν). So Z is independent of X, and every Borel decoder succeeds with probability ½.
- Support of X-EXO at the three levels: mathematical, consistent; physical, none (a seed is not a physical resource); empirical, none.

**Open targets, in order of priority (N10).**
- **O-SK (the stochastic exact question).** At δ̃(Z) = 0 in an intertwining extension, is Z independent of b? Equivalently, is the success probability ½ for every Borel decoder? Part III proves this for product extensions. For general extensions, I(d) gives only c = 0, and hence p_½ ≤ ⅔ for the threshold decoder.
- **QO-4 (predictive record laws; A5-scoped).**
  - *Two-sided record-closed laws give no escape, by existing tools.* For any nonzero law L′ supported in Γ_𝓡 = {h : W_h𝓡 = 𝓡}, on R1 (sublattice sites), R2 (even ticks) or R3′ (block parities), Γ_𝓡 has finite index in ℤ⁴. Every nonzero Walsh label has a free orbit [LIFT REPORT:57-66], so each orbit sector is a finite multiple of the regular representation of Γ_𝓡. The symbol m′ is then a nonzero trigonometric polynomial with a null zero set, so σ_b({m′ = 0}) = 0. LAW Q1b's dominated-convergence step [LAW REPORT:121-122] gives c → 0 as δ → 0, so the limiting p_½ is at most ⅔, and δ = 0 forces f constant. Degenerate zeros of m′ can break RB(C); that changes only the rate exponent and gives no escape.
  - *The open case is one-sided closure.* Take 𝓡 a past-record algebra, equivariant under a stated cocompact spatial subgroup, with W_h𝓡 ⊆ 𝓡 or W_h*𝓡 ⊆ 𝓡 for every term h, under H7. Does an informative f ∈ 𝓡 exist with δ_O(f) = 0, or δ_O(f) → 0, while p_½ > ⅔?
  - *Candidate record sets.* R1-past (sublattice sites, ticks ≤ 0), R2-past (all sites, even ticks ≤ 0) and R3′-past. R3′ targets a block-parity character, which is a single Walsh character on one free orbit, so RB holds with C = 96/π² [LIFT REPORT:57-74]. Q1d's 2^{|B|} bound applies to balanced block readouts that are not characters (N-a).
  - *Closure check, first.* For each candidate record set, determine the label subgroup G spanning 𝓡 (A⁻¹G ⊆ G for a past-record algebra), and whether AG ⊆ G. If AG ⊆ G, the closure is two-sided and the two-sided result applies. A full past algebra is the extreme case: the rule is invertible, so it contains everything, and δ_O = δ. For a candidate f, the one-sided case is open only if Lf has a component outside G. Partial past records can be closed through the recurrence; for example, R2-past records Pu(−1) = u(0)+u(−2), which fixes u(−1) up to ker P. Stage Q records this check before the one-sided question.
  - II(b) fixes the price of any escape: an innovation of at least c²/(2C‖f‖). The reading is the predictive one of EL Q4's R-MEAN [EL-Q4-RESULT:21-25] and of the Mori–Zwanzig projection [SM:242].
  - Admissible only if (i) the record algebra and f are equivariant under a stated cocompact subgroup of Γ, and (ii) the quantity shown to vanish is computed from record statistics alone.
  - Instances in which P W_h f = 0 for every h ≠ e in the support of the law are vacuous.
  - A result here is A5-scoped and does not decide the objective for nonlinear rules.
- **QO-5 (exposure horizon).** For record algebras 𝓡_K ↑ 𝓡_∞ ∋ f, δ_O^K → ‖P_∞Lf‖, which equals δ when Lf ∈ 𝓡_∞. Bound the K at which δ_O^K reaches a stated fraction of δ, for 𝓡_∞ with Lf ∈ 𝓡_∞.

## 4. Paper sketches [W] and counterexamples

**Part I.**
- (a) Set A = L*L + λ². Then ⟨b,Z⟩ = ⟨A⁻¹b, AZ⟩. Apply Cauchy–Schwarz in the form ⟨·, A·⟩, and use ⟨Z, AZ⟩ = ‖LZ‖² + λ²‖Z‖².
- (b) Take λ = δ/‖Z‖; when δ = 0, let λ → 0.
- (c) Split E[bZ] over the success and failure sets.
- (d) ⟨Jb, Z⟩ = ⟨b, J*Z⟩ ≤ (C/λ)^{1/2}(‖LJ*Z‖² + λ²‖J*Z‖²)^{1/2}, with J*L̃ = LJ* (from H3 for all g) and ‖J*‖ ≤ 1.
- **Finite dimensions (§A.34, two directions).** RB for all λ is equivalent to b ⊥ ker L.
  - (⇐) By AM–GM, μ² + λ² ≥ 2|μ|λ, which gives C = ‖b‖²/(2s_b).
  - (⇒) A component b₀ ∈ ker L contributes at least |b₀|²/λ².

  In finite dimensions RB therefore reduces to b ⊥ ker L and gives a bound linear in δ. The √δ floor and its uniformity in volume are infinite-dimensional, and they enter only through C.

**Part II.**
- (a)–(b): Pythagoras on Lf = PLf + (1 − P)Lf, with I(b).
- (c): the range of P is invariant under W and W⁻¹ = W*.
- (c′): one line.
- (d): ⟨b, U^{±1}b⟩ = ⟨b, T_{±e_k}b⟩ = 0 by orbit freeness, and ⟨1, Lb⟩ = ⟨L1, b⟩ = 0.

**Part III (N1).** Work in the complexification. On L²₀(μ) ⊗ L²(ν), every nonzero-label sector χ_w ⊗ z has free orbits [LIFT REPORT:57-66]. By Fell absorption, the joint spectral measure is absolutely continuous. L̃ acts there as m, whose zero set is null [LIFT REPORT:74]. So ker L̃ ⊆ 1 ⊗ L²(ν).

**Counterexamples.**

| Hypothesis | Without it |
|-|-|
| H1 | **CE1.** Copy ½(−1)^{u_j(0)} and ½(−1)^{v_j} into a real field and evolve it exactly by G. Then δ = 0 and p_½ = 1 at t = 0. For t ≥ 1, c = 0 exactly, by freeness. The joint law is not invariant: the field records the native data but does not track it |
| H2 | **CE2.** LAW Q1c: f = b is exact with p = 1, so σ_b charges {m = 0}. Finite-dimensional version: L = 0 |
| H3 | **CE3.** K = K̃ = ℝ, b = 1, L = 1 (C = ½), L̃ = 0, J = id. Then Z = b is exact with c = 1. This is the degenerate form of a back-acting hidden sector |
| H4 | **CE4.** L = ½(I − W) with W = diag(1, −1), and P the projection onto e₁ + e₂. Then Z = e₁ has δ = 0 but δ(PZ) = ½. In the model, conditioning on σ(u₀) sends a spectral bump g_r with δ ≤ r and c ≍ √r to c·b, whose defect is ≍ √r ≫ r. The density of m at 0 is at least 1/(2π), since h₂(y) = 1/(π√(4 − y²)) ≥ 1/(2π) (N2) |
| H5 | **CE5.** Z = εb gives p₀ = 1 at δ → 0, so the margin is needed. Z = bη with η independent, mean 0, η = ½ with probability 1 − η₀ and η₀ < ⅓, gives c = 0 but p_½ = 1 − η₀; this concerns only the amplitude in the recovery step |
| Averaged recovery as a proxy | **CE6.** η ∈ {±½} with probabilities ¾ and ¼: then E[Z\|X] = b/4 has p = 0 while p_½(Z) = ¾. For Z = b/2 + ξ: p(E[Z\|X]) = 1 while p_½(Z) = ½ |
| H6 | Definitional. Without it, c(f) = ⟨Pb, f⟩ and RB for Pb is not given; for example, c ≡ 0 when Pb = 0. No truth counterexample is needed |

**Positive alternatives kept open.**
- CE1 is a positive for one-time records (linear evolution after one informative copy) without tracking.
- O-SK asks whether compact or cocycle extensions give dependence at δ = 0. Cheap routes fail (N11): the ℤ⁴ action has zero entropy, so neither the Pinsker algebra nor K-system disjointness applies; and coboundary skew products reduce to Part III.
- QO-4 asks whether the predictions from past records of an informative field can obey the law exactly.

**Provisional reading [W].**
- Parts I–III and II(c′) (main statement) appear true. II(c′)'s two-sided requirement is necessary: one-sided closure can make δ_O < δ while remaining testable from records.
- Part I(d), II(c′) and III are new to the corpus but elementary.
- QO-4 in its two-sided form is settled negatively by existing tools.
- O-SK and the one-sided (predictive) QO-4 carry the substance and are open.

## 5. Outcome labels (fixed now) and decision rule

**Track map.** QO-5 is reported as a stated bound or OPEN, and takes no track label.

| Track | Decided by |
|-|-|
| HID/Q-R | A-LIFT on the LIFT carrier; I(d) for driven hidden sectors |
| EXO/Q-R | I(d), Part III, O-SK |
| HID/Q-O | Part II, II(c′), QO-4 (two-sided closed; one-sided open) |
| EXO/Q-O | Part II with I(d), QO-4 (two-sided closed; one-sided open) |

**Labels.**
- **GEN-IMPOSSIBLE(class):** the bound is proved for the class, with every hypothesis derived for it.
- **COND-IMPOSSIBLE(class; H…):** the bound is proved under hypotheses that are not all derived. Each hypothesis is listed with its status: shown necessary by a named counterexample, or necessity open.
- **POSITIVE(class):** an explicit, admissible (§3, QO-4) lift satisfying H1, H5 and equivariance, with p_½ > ⅔(1 + √(2C·d)). Here d is δ on Q-R. On Q-O, d is δ_O for a record algebra meeting Part II's testability condition (each term closed in at least one direction), with H7. At d = 0, it requires p_½ > ½, or dependence of Z on b detected by some Borel decoder. By I(d), a Q-R POSITIVE can only come from outside H1, H2 or H3 (H5 is part of this definition).
- **FALSE-AS-STATED:** a part fails. It is recorded beside the track's label.
- **INCONCLUSIVE:** none of the above.

**Rule.** For each track, apply the first that holds:
1. A checked construction → POSITIVE.
2. The bound is proved and all hypotheses are derived → GEN-IMPOSSIBLE.
3. The bound is proved under hypotheses that are not all derived → COND-IMPOSSIBLE, with their statuses.
4. Otherwise → INCONCLUSIVE.

A track's label is the label of its corrected statement. Vacuous instances (Part II(d)) count as no positive. EXO labels are never reported as physical mechanisms. No label is a physical-selection label.

## 6. Scientific value, and what it does not show

**Adds.**
- The resolvent form of LAW Q1b, for any finite law in the Koopman operators of any measure-preserving action, conditional on RB(C). It does not use A5.
- No escape through intertwining extensions, which covers seeds and driven hidden sectors. Averaging onto a factor preserves c and does not increase the defect. The bound holds on the stochastic lift itself through c and the margin.
- The Q-O dichotomy. A factor or law-closed observer faces the full bound, with δ_O = δ. An exact record-correlated law on an informative field requires an unrecorded term, and leaves at least c²/(2C‖f‖) of the defect uncorrelated with records. An observer that tests the law on its predictions from past records can have δ_O = 0 on an informative field, with the defect carried by innovations. Whether this occurs is QO-4's question.
- Bears on #914 row 12.

**Does not show.**
- Quantum selection, or anything at level (iii).
- Physical selection.
- Any statement about a rule outside A5.
- RB for any nonlinear rule.
- Anything about gravity.

## 7. Lean objective and feasibility (not authorized)

**Objective.** One theorem in a general real Hilbert space (B6): *no escape for intertwining extensions.*
- For any isometry J with W̃J = JW, any finite law L, and b with RB(C) in dual form, every Z ∈ K̃ satisfies:
  - |⟨Jb, Z⟩|² ≤ 2C‖Z‖‖L̃Z‖;
  - p_θ(Z) ≤ (1 + |c|)/(1 + θ) when |Z| ≤ 1.
- Moreover, J*Z has c(J*Z) = c(Z), ‖J*Z‖ ≤ ‖Z‖ and ‖LJ*Z‖ ≤ ‖L̃Z‖.
- Recovery of J*Z neither bounds nor is bounded by recovery of Z (CE6, formalized as a finite counterexample).
- It answers the 06:22Z averaging question directly.
- II(c′) is a corollary in the same module.

**Effort.** The dual form of RB avoids inverting L*L + λ² and makes the infinite-dimensional statement no harder than the finite one.
- M1 (abstract layer): about 150–250 lines.
- Recovery and CE6 layer: about 150–250 lines, using finite or general probability.

**Mathlib at `v4.33.0` (reviewer-checked).**
- `inner_mul_inner_self_le` via `PreInnerProductSpace.Core` (Defs.lean:352);
- `ContinuousLinearMap.adjoint`, for L* and J*. `LinearMap.IsSymmetric` and `IsPositive` are not needed, since self-adjointness is not used;
- `orthogonalProjectionOnto` and `starProjection`, since `orthogonalProjection` is deprecated;
- `MeasureTheory.condExpL2`, defined as `(lpMeas E 𝕜 m 2 μ).orthogonalProjectionOnto` (CondexpL2.lean:68-70);
- `Lp.compMeasurePreserving` (already used at ObservableRigidity.lean:219).

The M3 risk is only the identification range J = lpMeas for the comap σ-algebra. The model constant C = 96/π² stays a hypothesis: it needs Fourier analysis on 𝕋⁴ and Young's inequality.

**Feasibility conditional on each outcome.**
- *O-SK negative (independence in all intertwining extensions).* It needs relative spectral and disjointness theory, which is not in Mathlib. Not feasible at minimum scope. The product case (Part III) needs Fell absorption and spectral measures of unitary ℤ⁴ representations; it is feasible only with ker L̃ ⊆ 1 ⊗ L²(ν) taken as a stated hypothesis.
- *O-SK positive (an explicit extension).* Feasible if the construction is algebraic, for example a finite-group cocycle with Walsh-character fields. Otherwise only its finite combinatorial core is feasible.
- *QO-4 negative (two-sided).* A corollary of M1, II(c′) and a null-zero-set hypothesis. It does not change the objective: it adds a corollary, not a new module.
- *QO-4 (one-sided), either outcome.* Feasible for finite Walsh-polynomial fields and finite-depth past records; character algebra suffices. The infinite-product measure enters only through orthonormality, which can be stated as a hypothesis. A one-sided positive would become the substantive formalization target in place of M1's elementary content. A one-sided negative would need a general obstruction for predictive laws, whose feasibility cannot be assessed before its paper form exists.

**Risk.** If the paper stage ends with O-SK and one-sided QO-4 open, the M1 objective is elementary. Its value is that it directly answers an explicit owner question; the owner decides.

## 8. Representability versus physical selection (short)

- (R) is a predicate on (dynamics, law, record algebra, lift).
- (S) would be an independently motivated requirement. Parts I–III and QO-4 are (R).
- Candidate requirements, none adopted:
  - **Tracking (H1).** Motivated by composition (xvi) [Main:740]. CE1 separates records from descriptions. Support: mathematical, consistent; physical, motivated; empirical, none.
  - **Robustness (H5).** Finite resolution (xv); LAW Q4 is the corpus precedent. Support: mathematical, consistent; physical, motivated; empirical, none.
  - **Record-testability (II(c′)).** An observer's law is testable from its records when, for each term, the records are closed under that term or under its adjoint. Two-sided closure gives the full bound (II(c′)); one-sided closure (prediction from the past) does not. Support: mathematical, consistent; physical, motivated by embedded observation [Main:38]; empirical, none. It is the decisive Q-O condition.
  - **Factor access (H4).** Its physical reading would be autonomous records. SM Theorem 1a's memory terms [SM:242] argue against it as the generic case.
- Countercontrol: any requirement whose statement contains G, β = 1/3, complex structure or p = 2 is rejected as tuned.

## 9. Must not assume

- A5;
- complex amplitudes, Born weights, p = 2 or W6;
- that a seed is physical;
- that an averaged bound bounds the lift (CE6);
- that determinism places a hidden-state lift in LIFT's class (§2);
- that RB transfers without H3 (CE3);
- that a vacuous δ_O = 0 is a positive;
- that a result about (ii) or (ii′) is a result about (iii);
- that representability is selection;
- any condition chosen after its consequences are seen.

## 10. Stages, stops and resources

**Stages.**
- **P:** hand-check of Parts I–III, II(c′) and CE1–CE6.
- **L:** literature on:
  - the resolvent form of Cauchy–Schwarz and limiting-absorption bounds;
  - factors and conditional expectation;
  - Fell absorption;
  - relative spectral theory of group and cocycle extensions, and Furstenberg disjointness (N11);
  - observable-operator models.
- **Q:** O-SK first, as the owner's priority; then QO-4: first the closure check of each past-record algebra, then the one-sided question; then QO-5.
- **V:** labels by §5.

**Stops.**
- A failed control, or an unrepairable error in a sketch.
- A target that needs a free coefficient or a tuned record algebra.
- A premise would be needed (§A.29).

**Resources.** One writer and one independent result review. No computation, no Lean, and no repository or GitHub writes.

## 11. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint |
|-|-|
| Labels and track map fixed before Stage P | §5 present at plan review |
| Linearity kind named | the label text names (ii′)/NL5 and states that it is neither (ii) nor (iii) |
| A5 scope carried | every model-instance result is marked A5-scoped |
| HID and EXO kept separate | every label carries its track |
| Recovery bounded on the lift itself | the I(c)/(d) proof and the CE6 check |
| Hypothesis status stated | each H in a COND label is marked necessary (named counterexample) or open |
| No vacuous positive | the QO-4 admissibility and closure checks are recorded |
| Closure type stated | every Q-O label states two-sided or one-sided closure, and H7 where used |
| No redundant formalization | the §7 objective is mapped to I(d) and II(c′) |

## 12. §A.42 item 8 trace

| Reference | Claim | Class |
|-|-|-|
| LIFT, A-LIFT, LAW (Q1b, Q1c, Q1d, Q4), EL (EL-AUDIT, EL-RESULT, EL-Q4-RESULT:21-27), SM:242-252, CC PRESERVATION:37, :67-70, QM-E, JR, LSA, A★, Substratum:100, Main:38, :272, :740; kernel files | §0–§8 | support on `main` at `b758f941` |
| RELEV (blob `8f276215`) | frame | support on `main` |
| Mathlib `v4.33.0` source locations | §7 | provenance (reviewer-checked; pinned in lakefile.toml:8) |
| #914 comments 7452910415, 7452941953, 7453079544 | authorization | provenance; quoted with author and time |
| Independent reviews of r1, r2 and r3 | revision basis | provenance; verdicts and findings recorded on the guiding pull request |
