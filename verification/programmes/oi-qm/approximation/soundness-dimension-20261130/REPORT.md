# OI-QM-APPROX-1, SD-1: dimension dependence of soundness from V ∧ I — report

Writer's report under `PLAN.md` revision 2, accepted at commit
`bd33a12318df2e3b8e25cea338e2924dce4e9a48` on `research/approx-1216-next-20261130`. The plan fixes
the questions, the norm, the decision rule, the controls and the stop condition, which are not
restated beyond what the verdict needs. Pinned source: `main` = `bfb66ac3`. Every argument here is
[P-here]. No computation was run and no Lean was built. Nothing here is adopted, promoted or
proposed for the manuscripts.

- **Revision:** rev1. The first text, committed at `c966f3ab`, received an independent result
  review, ACCEPT WITH NITS, with no blocking finding. rev1 applies those nits and the owner's
  scoped literature deviation (§5 item 5). No hypothesis, objective, decision rule, control,
  statement or constant changes.
- **Accountable Issue:** #1216 (programme #1169). Authorization: #1216 comment 7272838097 (owner
  `amaybaum`, 2026-11-30T08:22:55Z). Owner confirmation of O1 for SD-1: `amaybaum`, 2026-11-30,
  coordinating conversation, "as already authorized"; a GitHub record is cited when the record
  lands.
- **Goal link (§A.47).** Serves #1216 Level B. The unit decides whether soundness from V ∧ I admits
  a bound uniform in the carrier dimension, in the family induced trace norm: a link of the
  Theorem-2 route to a size-uniform Direction 1. It does not decide Direction 1 as a whole, the
  diamond-norm form, or whether OI supplies the δ-conditions.
- **Labels.** [P-main]: `papers/Main.md`. [P-rec]: the preserved records of units 2 and 3
  (reviewed paper derivations, partially verified). [O]: standard external mathematics, for the
  statement named. [P-here]: this report.

## 0. Result

| m | Line | Printed outcome |
| --- | --- | --- |
| every m ≥ 1 | D1 | In the family induced trace norm, soundness from V ∧ I is dimension-free at outcome bound m: dist_Q(F) ≤ (12m+3)·δ for δ ≤ 1/(6m+2). Level set {n, N·n}; no structure rule used; the bound holds for every `FiniteOperationalTheory` and every theory in class(η). |

**Combined line.** One proof (Theorem S, §2) covers every m ≥ 1, so D1 is stated for every m ≥ 1.
Specializations: m = 1, c_1 = 15, δ_1 = 1/8; m = 2, c_2 = 27, δ_2 = 1/14. By outcome 3 of the
plan, S⁺_full(m) and S⁺_L(m) also hold. The verdict is printed over the green controls of §3.

Conditionality (§A.46 item 7): Theorem S is conditional on the inherited norm lemma N1 of unit 2
([P-rec], a Cauchy–Schwarz estimate also standard [O]) and on Sion's minimax theorem [O]. It does
not use N2.

***

## 1. Lemma C: a completely positive correction whose cost equals the extended negativity

Let Φ be a Hermiticity-preserving linear map on the N×N complex matrices, with Choi matrix
J = (Φ ⊗ id)(|Ω⟩⟨Ω|), Ω = Σ_i |ii⟩, on output ⊗ reference. Define

ν(Φ) := sup { tr((Φ ⊗ id)(ρ))_− : ρ a density on C^N ⊗ C^N },

where tr(H)_− is the trace of the negative part of the Hermitian H.

**Lemma C [P-here].** For every ε > 0 there is a completely positive map Ψ on the N×N matrices
such that Φ + Ψ is completely positive and ‖Ψ‖ = ‖Ψ†(I)‖_∞ ≤ ν(Φ) + ε. No constant depends on N.
Conversely, every CP map Ψ with Φ + Ψ CP has ‖Ψ‖ ≥ ν(Φ).

*Proof.*
1. *Reduction to reduced states.* A unit vector ψ in C^N ⊗ C^N is (1 ⊗ A)Ω for a matrix A with
   tr A†A = 1. Then (Φ ⊗ id)(|ψ⟩⟨ψ|) = (1 ⊗ A)J(1 ⊗ A†), which is unitarily equivalent to
   J_σ := (1 ⊗ √σ)J(1 ⊗ √σ) with σ = A†A, through the polar decomposition A = U√σ. The negative
   part's trace is convex in its argument (tr H_− = max over 0 ≤ P ≤ 1 of −tr PH), so mixed inputs
   give no more than pure ones. Hence ν(Φ) = sup over densities σ of tr(J_σ)_−.
2. *Cost of a correction.* For Z ≥ 0 let Ψ_Z be the CP map with Choi matrix Z. Then
   tr Ψ_Z(X) = tr(Z(1 ⊗ X^T)), so Ψ_Z†(I) = (tr_out Z)^T and
   ‖Ψ_Z‖ = ‖tr_out Z‖_∞ = max over densities σ of f(Z, σ), with f(Z, σ) := tr(Z(1 ⊗ σ)). The
   equality ‖Ψ‖ = ‖Ψ†(I)‖_∞ for CP maps, in the family induced trace norm on all complex
   matrices, is the consequence of N1 recorded in unit 2 §2 [P-rec] (the upper bound) together with
   the trace of Ψ on a density attaining ‖Ψ†(I)‖_∞ (the lower bound). Φ + Ψ_Z is CP exactly when
   J + Z ≥ 0.
3. *The inner problem.* For a full-rank σ, the substitution Z′ = (1 ⊗ √σ)Z(1 ⊗ √σ) is a bijection
   of the Hermitian matrices preserving the PSD order, and turns the problem
   min { f(Z, σ) : Z ≥ 0, Z + J ≥ 0 } into min { tr Z′ : Z′ ≥ 0, Z′ ≥ −J_σ }. With P_− the
   projector onto the negative eigenspace of J_σ, tr Z′ ≥ tr(P_− Z′) ≥ −tr(P_− J_σ) = tr(J_σ)_−,
   the first step by Z′ ≥ 0 and the second by Z′ + J_σ ≥ 0; Z′ = (J_σ)_− attains it. So
   g(σ) := inf { f(Z, σ) : Z ≥ 0, Z + J ≥ 0 } = tr(J_σ)_− ≤ ν(Φ) for full-rank σ.
4. *Singular σ.* g is concave, as an infimum of functions linear in σ, and g ≥ 0, since f ≥ 0 for
   Z ≥ 0. For σ singular and σ_t = (1 − t)σ + tI/N (0 < t < 1, full rank),
   ν(Φ) ≥ g(σ_t) ≥ (1 − t)g(σ) + t g(I/N) ≥ (1 − t)g(σ), so g(σ) ≤ ν(Φ)/(1 − t) for every t, hence
   g(σ) ≤ ν(Φ).
5. *Exchange of min and max.* For T ≥ tr J_− the set
   𝒵_T := {Z Hermitian : Z ≥ 0, Z + J ≥ 0, tr Z ≤ T} is nonempty (it contains J_−), convex and
   compact; the densities form a convex compact set; f is bilinear and continuous. Sion's minimax
   theorem [O] (M. Sion, "On general minimax theorems", Pacific J. Math. 8 (1958) 171–176) gives
   min over 𝒵_T of max_σ f = max_σ g_T(σ), with g_T(σ) := min over 𝒵_T of f(·, σ). Each g_T is
   continuous (a minimum over a compact set of a jointly continuous function) and g_T decreases to
   g pointwise as T → ∞, since every feasible Z lies in some 𝒵_T. If max_σ g_T(σ) ≥ ν(Φ) + ε for
   every T, the sets {σ : g_T(σ) ≥ ν(Φ) + ε} are nonempty, compact and decreasing in T, so they
   share a point σ*, and g(σ*) ≥ ν(Φ) + ε, contrary to steps 3–4. So for some T there is Z ∈ 𝒵_T
   with ‖Ψ_Z‖ = max_σ f(Z, σ) ≤ ν(Φ) + ε. Take Ψ = Ψ_Z.
6. *Lower bound (weak duality).* For every feasible Z (Z ≥ 0, Z + J ≥ 0) and every density σ,
   ‖Ψ_Z‖ = max_{σ′} f(Z, σ′) ≥ f(Z, σ) ≥ g(σ). The supremum of g over full-rank σ is ν(Φ): by
   step 3, g(σ) = tr(J_σ)_− there, the map σ ↦ tr(J_σ)_− is continuous, and full-rank densities are
   dense, so step 1 gives the supremum ν(Φ). Hence ‖Ψ_Z‖ ≥ ν(Φ). □

*Check (sanity, not a control).* For the transpose θ on N×N matrices, J = SWAP and
ν(θ) ≥ tr(SWAP/N)_− = (N − 1)/2. The map with Choi matrix the antisymmetric projector P_A is CP,
SWAP + P_A is the symmetric projector (PSD), and tr_out P_A = ((N − 1)/2)·I, so its cost is
(N − 1)/2. By step 6 no admissible correction costs less than ν(θ), so the cost of correcting θ
is at least (N − 1)/2, consistent with the Lemma.

***

## 2. Theorem S (D1)

**Theorem S [P-here].** Let m ≥ 1, n ≥ 1, N = d·n and 0 < δ ≤ 1/(6m+2). Let T be a theory on the
inherited kinematics, `FiniteOperationalTheory` or in any class(η), that satisfies V_δ and I_δ for
families with at most m outcomes on the levels {n, N·n}. Then every available family F at level n
with at most m outcomes has a quantum instrument F̃ at level n with the same outcome set and

‖F − F̃‖ ≤ (12m + 3)·δ,

in the family induced trace norm.

**Level set used:** {n, N·n}, the same as unit 2's Theorem 2. **Structure rules used:** none.
**Hypotheses used:** V_δ at levels n and N·n; I_δ from level n into level N·n with a spectator of
size N. Per the plan, the rule-free proof is stated for every class(η), and K2 shows its constant
cannot be below 1 there.

*Proof.*
1. *Hermitian part.* Put F_a^h(X) := (F_a(X) + F_a(X†)†)/2, a linear Hermiticity-preserving map.
   For a density X, F_a^h(X) is the Hermitian part of F_a(X), and the anti-Hermitian part of a
   matrix within trace distance t of a PSD matrix has trace norm at most t. So by V_δ at level n,
   ‖F_a(X) − F_a^h(X)‖₁ ≤ δ for densities, ≤ δ‖H‖₁ for Hermitian H (split into positive and
   negative parts), and ≤ 2δ‖X‖₁ for X = H + iK with H, K Hermitian, ‖H‖₁, ‖K‖₁ ≤ ‖X‖₁. Summing
   over the branches, ‖F − F^h‖ ≤ 2mδ.
2. *Extended negativity.* Take the spectator R of size N with a relabelling into level N·n. I_δ
   gives an available G at level N·n with ‖G − F ⊗ id_R‖ ≤ δ. For a density ρ on carrier ⊗ R,
   V_δ at level N·n gives dist₁(G_a(ρ), PSD) ≤ δ, and Σ_a ‖(G_a − F_a ⊗ id)(ρ)‖₁ ≤ δ, so
   dist₁((F_a ⊗ id)(ρ), PSD) ≤ 2δ for each a. For Hermitian ρ, (F_a^h ⊗ id)(ρ) is the Hermitian
   part of (F_a ⊗ id)(ρ) (because (F_a* ⊗ id)(ρ) = ((F_a ⊗ id)(ρ))†, with F_a*(X) := F_a(X†)†),
   and passing to the Hermitian part does not increase the distance to the PSD cone; for a
   Hermitian matrix that distance is the trace of the negative part. So ν(F_a^h) ≤ 2δ.
3. *CP correction.* Lemma C with ε = δ gives CP maps Ψ_a with F_a^+ := F_a^h + Ψ_a CP and
   ‖Ψ_a†(I)‖_∞ ≤ 3δ. The family Ψ = (Ψ_a) is CP with ‖Σ_a Ψ_a†(I)‖_∞ ≤ 3mδ, so ‖Ψ‖ ≤ 3mδ by N1
   [P-rec].
4. *Trace.* Let M := Σ_a F_a^{+†}(I), Hermitian. For a density X,
   Σ_a tr F_a^+(X) = Σ_a Re tr F_a(X) + Σ_a tr Ψ_a(X), where |Σ_a tr F_a(X) − 1| ≤ δ by the trace
   clause of V_δ and 0 ≤ Σ_a tr Ψ_a(X) ≤ 3mδ. So ‖M − I‖_∞ ≤ η₀ := (3m + 1)δ ≤ 1/2.
5. *Normalization (re-derivation of unit 2 Theorem 2, steps 5–6 [P-rec]).* With Y := M^{−1/2},
   F̃_a(X) := F_a^+(Y X Y) is a quantum instrument with the outcome set of F, since its Kraus
   operators K_{ai}Y satisfy Σ Y K_{ai}† K_{ai} Y = Y M Y = I. Writing
   Y X Y − X = (Y − 1)XY + X(Y − 1) and applying N1 with the Kraus operators of F^+,
   ‖F̃ − F^+‖ ≤ ‖(Y−1)M(Y−1)‖^{1/2}‖YMY‖^{1/2} + ‖M‖^{1/2}‖(Y−1)M(Y−1)‖^{1/2}
   ≤ η₀ + √(1+η₀)·η₀, using (1 − √μ)² ≤ (1 − μ)² on the spectrum of M.
6. *Total.* ‖F − F̃‖ ≤ 2mδ + 3mδ + η₀(1 + √(3/2)) ≤ 5mδ + (9/4)(3m + 1)δ ≤ (12m + 3)δ, using
   √(3/2) ≤ 5/4. □

**Where the factor N of Theorem 2 went.** Theorem 2 tests negativity at one input only, the
maximally entangled state, and converts the normalized Choi negativity into a correction by N2,
which multiplies by N. Theorem S uses V_δ and I_δ at every density of carrier ⊗ R, and Lemma C
converts the supremum over inputs into a correction with no dimension factor. The hypotheses are
those of Theorem 2; only their use differs.

**Remark (not a verdict).** Theorem 4 of unit 2 [P-rec] uses soundness only through the
correspondence c(F) := F̃ and the hybrid bound N4 with e = s = ε_s. Its proof accepts any
soundness constant, so ε_s may be replaced by (12·max(m, 2) + 3)δ. Theorem 4's condition
δ(N(m+1)+1) < 1 then becomes δ ≤ 1/(6·max(m, 2) + 2), together with Theorem 3's hypotheses, and
the norm bound ‖c′(J)‖ ≤ 1 + ε_s used in Theorem 4's coverage half takes the new constant. The
remaining dimension dependence of Theorem 4 is then the coverage factor log₂(mN²), node SD-1-C,
outside this unit.

***

## 3. Controls and sanity checks

| ID | Check | Result | Status |
| --- | --- | --- | --- |
| C0a | Theorem 2's chain through N2: σ = N(m+1)δ, η = δ(N(m+1)+1) < 1, ‖F − F̃‖ ≤ σ + (1+√2)η ≤ (2+√2)σ + (1+√2)δ ≤ 4σ + 3δ = δ(4N(m+1)+3); at d = 2, m = 2 on the system, η = 7δ and ε_s^{sys} = δ + 27δ = 28δ | reproduced symbol by symbol; Theorem S replaces steps 1–3 and keeps steps 5–6 (re-derived in §2 step 5) | green |
| C0b | Unit 3's soundness statement is η-independent; Theorems 3η, 4η unaltered | Theorem S uses no structure rule; nothing of unit 3 is changed | green |
| C0c | No converse result (Lemma 7, Theorem 8, Corollary 7c, Lemma 7η, Theorem 8η, Theorems G and U, Theorem D) is used as a proof step | the steps of §1–§2 use V_δ, I_δ, N1, the Choi correspondence and Sion's theorem only; M_C appears nowhere | green |
| K2 | T_s: I exact, V with δ = s, dist_Q = s | (12m+3)s ≥ s, so no conflict; the rule-free constant is at least 1, as required | green |
| K3 | T_dec: V, U, C, L exact; θ_n available with positive distance from the instruments; I_δ fails for δ < 1/2 | step 2 of Theorem S needs the available G of I_δ at level N·n and does not run for T_dec. Without I, the only input is V at level n, under which θ_n is valid; by Lemma C step 6, every CP correction of θ_n costs at least ν(θ_n) ≥ (N−1)/2, not 0. No step yields dist_Q(θ_n) = 0 | green |
| CC-T1 | Every hypothesis of Theorem S passes (M3)/Q0 | V_δ and I_δ only; neither refers to the quantum instrument set | green |
| CC-T2 | No verdict from a finite list | Theorem S is universal over d, n, T and F; no list of theories, levels or laws is consulted | green |

**Sanity checks** (outside the void clause):
- K1: T = Q. ν = 0, F^h = F, Ψ = 0 is admissible in Lemma C at every ε, M = I, F̃ = F. Consistent.
- K4: T_alg, T^{(L)}: every available family is an instrument; Theorem S's bound holds trivially
  with dist_Q = 0. Consistent.
- K5, derived here. For θ the transpose on the level-n carrier (N ≥ 2) and
  F_λ = (1 − λ)id + λθ, λ ∈ [0, 1], the Choi matrix is (1 − λ)|Ω⟩⟨Ω| + λ·SWAP. Ω lies in the
  symmetric subspace, so on the antisymmetric subspace (dimension N(N − 1)/2) the normalized Choi
  state has eigenvalue −λ/N, and its negativity is λ(N − 1)/2. V and I at the copy level therefore
  require λ(N − 1)/2 ≤ 2δ, that is λ ≤ 4δ/(N − 1), and then dist_Q(F_λ) ≤ ‖λ(θ − id)‖ ≤ 2λ ≤
  8δ/(N − 1). The ratio dist_Q/δ decreases with N; F_λ is not a witness of growth. This is a
  statement about one map; whether a full theory containing F_λ meets every hypothesis is not
  examined. The inherited assertions (unit 2 §3.5 item 3; the plan review's λ = O(δ/N)) agree.

All controls are green; the verdict of §0 is printed over them.

***

## 4. Pressure test of the favourable branch (§A.31)

1. *Is ν really bounded by 2δ for every input?* V_δ at level N·n covers every density of that
   carrier, and I_δ supplies G for the spectator of size N; every pure input of C^N ⊗ C^N has
   Schmidt rank at most N. Mixed inputs are covered by convexity. Checked.
2. *Is the CP correction's cost measured in the plan's norm?* The family induced trace norm on all
   complex matrices of a CP family equals ‖Σ_a Ψ_a†(I)‖_∞ (N1 and a trace lower bound). Checked.
3. *Hidden dimension in Lemma C?* The minimax argument has no constant; compactness enters only
   qualitatively. The bound ν + ε is exact up to ε (step 6), and the transpose check shows the
   cost can be of order N when ν is.
4. *Hermiticity.* F need not be Hermiticity-preserving; step 1 pays 2mδ for passing to F^h, using V
   at level n only. Checked for complex inputs through the H + iK split.
5. *Normalization.* η₀ ≤ 1/2 makes M invertible and Y well defined; the constants of step 5 carry
   no dimension. Checked against unit 2's step 6.
6. *Could the hypothesis class be empty or trivial at small δ?* Exact QM satisfies it at every δ
   (K1); T_s gives a nontrivial member of class(η) with ratio 1 (K2).
7. *Agreement with known separations.* The transpose has ν of order N (§1 check), so a theory
   containing it violates I_δ for small δ, as unit 2 Theorem 5 records. No contradiction.

No step fails.

***

## 5. Deviations from the plan

1. **Order of m.** The plan orders the work m = 1, then m = 2, then general m. The argument was
   written for general m at once; the specializations m = 1 and m = 2 are read from it (§0). The
   decision rule is applied per m; one proof covers every m, which the combination rule admits.
2. **Literature step.** Run on 2026-11-30, before the argument, as two web searches of
   bibliographic records: one on "approximately completely positive map", "distance to completely
   positive maps", "negativity of (Φ⊗id)(ρ)", "duality" and "correction cost"; one on Sion's
   minimax theorem. The plan's six step-1 terms were combined in the first query rather than run as
   separate queries. Records found: B. Regula, R. Takagi, M. Gu, Quantum 5, 522 (2021),
   arXiv:2102.07773; J. Jiang, K. Wang, X. Wang, Quantum 5, 600 (2021), arXiv:2012.10959;
   A. Müller-Hermes, D. Reeb, M. M. Wolf, "Positivity of linear maps under tensor powers",
   J. Math. Phys. 57, 015202 (2016), arXiv:1502.05630; M. Sion, Pacific J. Math. 8 (1958)
   171–176. None states Lemma C or a dimension-free soundness bound under extended validity; none
   decides Q-S. Sion (1958) is used for its minimax theorem only.
3. **Q-S full and Q-L** were not worked separately: plan outcome 3 gives both from S⁺(m).
4. **Observation outside scope, not claimed.** Steps 1, 3 and 5 of Theorem S appear to admit
   stabilized forms. Whether Theorem S holds in the diamond norm is node SD-1-◇, out of scope; no
   statement about it is made.
5. **Three further references (owner decision).** Owner `amaybaum`, 2026-11-30, coordinating
   conversation: "Approved, proceed as suggested", approving "Approved: Add the three references to
   SD-1's literature step as a scoped deviation, without changing hypotheses, objectives, decision
   rules or controls", with the direction "Assess whether their results transfer to V∧I alone, and
   explicitly identify any additional assumptions or norm differences preventing such a transfer."
   The assessment is §5.1. It changes no hypothesis, objective, decision rule or control.

No deviation changes a statement, the norm, the decision rule or a control.

### 5.1 Assessment of the three references

Each paper was read from its arXiv text (versions named below), not from recall. The structural
point, checked against each source: Theorem S's hypothesis is stabilized (validity on
ancilla-extended inputs, through I_δ) and its conclusion is in the non-stabilized family induced
trace norm. A negative result whose hypothesis is unstabilized, or whose conclusion is in a
stabilized norm (cb or diamond), does not conflict with Theorem S.

**J. Cuesta, M. M. Wolf, "Are almost-symmetries almost linear?", J. Math. Phys. 60, 082101 (2019),
arXiv:1812.10019v1.**
1. *Hypothesis.* A map f from pure states into Hilbert–Schmidt-class operators, not assumed
   linear, with |Tr f(X)f(Y) − Tr XY| ≤ ε for all pure X, Y (approximate preservation of transition
   probabilities; their Theorem 2, Eq. (1)). No ancilla, no positivity condition.
2. *Norm.* Positive result: a linear T with ‖f(X) − T(X)‖₂ ≤ 4d√ε on pure states (Hilbert–Schmidt
   norm, Theorem 2(ii)), and a weak, observable-relative form free of d (Theorem 2(i)). Negative
   result: a map g on unit vectors satisfying the hypothesis for which every linear T has
   sup_ψ ‖T(|ψ⟩⟨ψ|) − |g(ψ)⟩⟨g(ψ)|‖_∞ ≥ 1/3 when d ≥ e^{4π/ε} + 1 (operator norm, Theorem 3).
3. *Transfer and bearing.* No transfer and no conflict. Its dimension dependence is a cost of
   linearizing a nonlinear map; in SD-1 every available family is linear by the kinematics
   (`FiniteOperationalTheory`), so the linearization step it studies is absent. Its negative
   result concerns distance to linear maps, not distance of a linear map to the CP maps.
4. *What blocks a transfer.* Linearity is a hypothesis of Theorem S and not of the paper; the
   paper's hypothesis is a pairwise transition-probability condition on pure states, not V or I,
   and is unstabilized; its norms are Hilbert–Schmidt and operator norms on outputs, not the
   family induced trace norm.

**P. McKenney, A. Vignati, "Ulam stability for some classes of C*-algebras", arXiv:1601.05445v2
(no journal reference is listed on the arXiv record).**
1. *Hypothesis.* An ε-∗-homomorphism φ: A → B, A finite-dimensional, B any C*-algebra: approximate
   additivity, homogeneity, multiplicativity and ∗-preservation on the unit ball, and ‖φ(x)‖ ≤ 1 + ε
   (their Definition 1.1); linearity is not assumed.
2. *Norm.* The uniform norm over the unit ball, which is the operator norm for linear maps
   (Definition 1.2). Theorem A: for every ε there is δ, independent of A and B, such that a
   δ-∗-homomorphism is within ε of a ∗-homomorphism. The proof uses Haar averaging over the
   compact unitary group of A.
3. *Transfer and bearing.* No transfer and no conflict. It is a dimension-free stability result of
   the same general shape as Theorem S, for a different target class: ∗-homomorphisms, which are
   CP and multiplicative, whereas quantum instruments are not multiplicative. Under the duality
   ‖Φ‖_{1→1} = ‖Φ†‖_{∞→∞} for linear maps, its operator norm on the Heisenberg-picture map
   corresponds to the induced trace norm of the Schrödinger-picture map, an unstabilized norm like
   Theorem S's; this is a correspondence of norms only.
4. *What blocks a transfer.* V ∧ I does not imply approximate multiplicativity, and a general
   instrument branch is far from any ∗-homomorphism; the paper's hypothesis contains no validity or
   spectator condition, and its conclusion targets ∗-homomorphisms, not CP instruments.

**D. Kretschmann, D. Schlingemann, R. F. Werner, "A continuity theorem for Stinespring's
dilation", arXiv:0710.2495v1 (published in J. Funct. Anal., 2008, per the requesting record; the
volume and pages were not verified here).**
1. *Hypothesis.* Two completely positive maps T₁, T₂ between C*-algebras.
2. *Norm.* The cb norm (stabilized operator norm) for the maps and the operator norm for the
   Stinespring isometries: ‖T₁ − T₂‖_cb/(√‖T₁‖_cb + √‖T₂‖_cb) ≤ inf ‖V₁ − V₂‖ ≤ √‖T₁ − T₂‖_cb
   (their Eq. (3)), with no dimension constant. The authors state that Eq. (3) "will in general fail
   to hold if the cb-norm ‖·‖_cb is replaced by the standard operator norm ‖·‖".
3. *Transfer and bearing.* No transfer and no conflict. The theorem compares two maps that are
   both CP; Theorem S starts from a map that is not CP and constructs a CP one. After Theorem S,
   F^+ and F̃ are CP, but its bound on ‖F^+ − F̃‖ is in the unstabilized norm, so Eq. (3) cannot
   be applied to it without the stabilized bound, which is SD-1-◇.
4. *What blocks a transfer.* Complete positivity of both maps is a hypothesis of the paper and is
   what Theorem S must produce; its distances are cb (stabilized), Theorem S's conclusion is not;
   and by the authors' own remark the statement does not survive the unstabilized norm.

**Outcome.** None of the three papers has V ∧ I as hypothesis, none transfers to it, and none
contradicts Theorem S. The unit's verdict is unchanged.

***

## 6. Support layers and provenance

| Item | Layer | Provenance |
| --- | --- | --- |
| Setting, five conditions, kinematics | [P-main] Main:574; [K] definitions (`FiniteOperationalTheory`, `IsFiniteEndomorphicKrausInstrument`, OB/OperationalAssembly.lean, OB/KrausSoundness.lean) | prior corpus |
| δ-forms V_δ, I_δ; family norm; N1; Theorem 2 and its steps 5–6; Theorem 4, N4; T_dec, T_s, T_alg, T^{(L)} | [P-rec] (`../unit2/`, `../unit3/`), partially verified | prior corpus |
| Choi correspondence, Jordan decomposition, polar decomposition, ‖Ψ‖ = ‖Ψ†(I)‖ for CP maps | [O] | standard external |
| Sion's minimax theorem (Pacific J. Math. 8 (1958) 171–176) | [O] | standard external |
| The three papers of §5.1 | [O], for the statements quoted only; no proof step uses them | standard external |
| Lemma C, Theorem S, the K5 derivation, the Remark on Theorem 4 | [P-here] | new to the corpus |

## 7. Novelty record

- **Internal (§A.19).** The search of `EVIDENCE.md` §4 (2026-11-30, 08:31Z–08:33Z, the whole tree at
  `bfb66ac3`) found under V ∧ I only Theorem 2's bound, linear in N, and the open node O1; under
  M_C, Lemma 7's dimension-free bound. Lemma C and Theorem S are new to the corpus.
- **External.** No bibliographic record found states Lemma C or Theorem S. Lemma C is a convex
  duality of the kind behind the semidefinite programs for the diamond norm (Watrous 2009) and the
  robustness measures of Regula–Takagi–Gu (2021); it is not claimed new to the literature. The
  three references of §5 item 5 are assessed in §5.1.
- **§A.31 classification.** Theorem S: NEW for the corpus. It closes O1 in the induced norm and
  identifies the factor N of Theorem 2 as a consequence of testing at the maximally entangled
  input alone. Assumption-watch marker W6: a soundness or stability argument that tests only the
  maximally entangled input, then converts through the Choi bound, loses a factor of the
  dimension that the same hypotheses at all purified inputs do not. Lemma C: ELABORATING (a
  standard duality applied here). K5: CONFIRMING.
- **Stop.** By status: D1 at every m, from one proof. One pass (the D1 branch node), classified
  NEW.

## 8. What this unit does not establish

- That OI, or any finite mechanism, supplies V_δ, I_δ or any δ-form (O5), or the complex matrix
  kinematics (O6).
- Any statement in the diamond norm (SD-1-◇), including stability of soundness under tensoring
  with spectators.
- Size uniformity of Direction 1 as a whole: the coverage factor log₂(mN²) (SD-1-C) is untouched.
- Any converse statement, including O4 and UN1-a (open and deferred).
- Level B, or any Level-A statement at finite register precision (#945).
- A physical error model, or any selection or realization claim: the δ-forms put one δ on every
  family at every size and are not a local-gate error model.
- Any claim about K → ∞, or about preparations other than inputs (O7).
- Independent verification: every new step is [P-here]; a model review is evidence of review only
  (§A.46 item 8). No premise is adopted and no manuscript change is proposed.

## 9. Open nodes

| ID | Node | Status |
| --- | --- | --- |
| O1 | Dimension dependence of the soundness constant under V ∧ I, induced norm | D1 printed, [P-here]; pending independent result review |
| SD-1-◇ | Theorem S in the diamond norm | open; out of scope |
| SD-1-C | Coverage factor log₂(mN²) | open; out of scope |
| SD-1-a | Optimal c_m (lower bound 1 over class(η) by K2; upper 12m+3) | open; not needed for the verdict |
