# Physical origin

**Predictions before numerical checks.** Finite-rate jumps leave some unmoved weight. A continuous clock can evade that test, but preserving exact recurring contrast requires a persistent phase under a compactness hypothesis. A lossless antisymmetric pair coordinate should suffice for the mean currents. I expect a Bell obstruction for separated classical readout even with analog phase memory. The only numerical check below evaluated an already derived finite-setting expression.

I use the supplied conditional theorem as a target. The first two tests require only one opposite-input experiment with a fixed bounded transfer effect f, autonomous timing and
E f(X_t) = (1 − cos ωt)/2, ω = 2|k| > 0.
A classical stochastic model here means a probability law for an underlying state including clocks and memory, with future evolution conditioned on that state. This is an additional hypothesis. Conditional expectations on such laws imply no microscopic superposition principle. No finite global state space or microscopic inverse is assumed.

## 1. Two tests of the clock

**Holding probability.** For a time-homogeneous pure jump model started from μ with finite escape rate q(x) almost surely, 0 ≤ f ≤ 1 and f = 0 μ-almost surely. At τ = π/ω the probability of failing to transfer is at least
∫ exp(−q(x)τ) μ(dx) > 0
by conditioning on no event. This includes unbounded finite rates and arbitrarily complicated hidden jump histories. Even with imperfect initialization the lower bound is ∫ (1−f(x))exp(−q(x)τ) μ(dx). For q ≤ Q it is at least (1−E₀ f)exp(−Qτ). No appeal to the first derivative at zero is sufficient since two successive events can give quadratic onset. A continuously evolving state between jumps or a timer in the readout defeats this argument.

**Persistent phase.** Allow continuous motion, noise and dissipation. Assume a time-homogeneous Markov process on a compact metric space with Feller transitions and continuous f. Tight time-averaged laws on a Polish space and transitions preserving bounded continuity suffice. Put Θ_t = ωt modulo 2π. Average the laws of (X_s, Θ_s) over 0 ≤ s ≤ L and take a weak limit along a subsequence L → ∞. The limit m is stationary for the joint dynamics, since translating an average by any fixed t changes bounded integrals by O(t/L) and the transitions preserve continuity. Under m,
E[f(X)e^{iΘ}] = −1/4.
Thus h(X) = E[e^{iΘ} | X] is nonzero in L². Start the joint process in m. The clock tag does not feed back on X, so
h(X_t) = e^{iωt} E[h(X_0) | X_t].
The two h variables have equal second moment by stationarity. Equality in conditional projection forces zero residual variance. Consequently for each fixed t,
h(X_t) = e^{iωt} h(X_0) almost surely.

There is a deterministic rotating factor on the positive-weight sector |h| > 0 of a stationary limiting law. This is a necessity on the orbit closure, without a claim that every prepared microstate carries that explicit phase. Even its weight is constrained. The distribution of h is rotation invariant by stationarity. Thus 1/4 = −E[f Re h] ≤ E[max(0,−Re h)] = E|h|/π. Since |h| ≤ 1, the rotating sector has weight at least π/4. A strictly mixing stationary law there is impossible. Ordinary detailed balance for that X marginal would make P_t self-adjoint, incompatible with the non-real eigenvalue at a quarter cycle. Physical time reversal with an odd coordinate is a different symmetry. A rotor with reversed angular momentum can obey it. Dissipation in uncoupled variables is unrestricted. Without tightness an unbounded elapsed-time register escapes the stationary-law proof. Brownian phase diffusion D > 0 multiplies the cosine by exp(−Dt) and fails the recurring test. Finite accuracy over finite times cannot exclude small D or many fast clock ticks. For example, let each Poisson tick advance a ring by δ = 2π/N at rate ω/sin δ (N > 2), starting at angle zero, and read (1−cos θ)/2. The Poisson characteristic function gives exactly the desired angular frequency with contrast exp[−ωt tan(δ/2)]. This approximates any finite observation window uniformly as N increases.

## 2. An attempted mechanical escape

Choose oriented three-space and axial signal vectors as a design assumption. For two registers let T be the matrix of product correlations, T = abᵀ on fresh inputs. Store s = a+b, d = a−b, the symmetric part of T, and w_i = ε_ijk T_jk (summed), initially a×b. Hold s and the symmetric part fixed. Three canonical oscillator pairs (d_i,−w_i), with Hamiltonian |k| (|d|²+|w|²) and k > 0 by orientation choice, give
ḋ = −2k w,   ẇ = 2k d.
Interchange negates both dynamic vectors. This choice conserves every component of s and gives ȧ = −k a×b initially, zero against a neutral fresh partner and rank two for nonzero a. The exact rotation of (d,w) through 2kt reproduces the partial swap pair equations. To check using the supplied target, express the swap as (I + Σ σ_i ⊗ σ_i)/2. Writing D_i = σ_i ⊗ I − I ⊗ σ_i and W_i = ε_ijk σ_j ⊗ σ_k gives i[SWAP,D_i] = −2W_i by the Pauli product identity and i[SWAP,W_i] = 2D_i by SWAP² = I and odd exchange parity. Symmetric observables commute with SWAP. This algebra checks the target convention only.

The autonomous oscillator is an engineered classical realization of the coordinate equations. It assumes isotropic equal frequencies, product loading and exact isolation. Conservation by itself does not select them. Replacing k by a nonconstant symmetric function of |s|² preserves these mechanical conservation laws while generically spoiling affine mixture consistency. At t = π/(4k) opposite inputs ±z have a=b=0 and w=2z. A fresh pair of neutral signals has the same singles and w=0. Recontact distinguishes them immediately. Resetting w on separation destroys the semigroup across interrupted contacts. Retaining it solely inside the old coupler makes predictions depend on that device. Local tomography instead requires a measurable correlation of the two delivered registers. The oscillator alone supplies no separated readout mechanism. Inversion of the observed rotation after a period says nothing about erasure of other microscopic histories. Conversely a reversible pair evolution with a discarded neutral partner contracts a by cos²(kt).

## 3. An obstruction even to local continuous clocks

Assume classical common causes λ for the two separated outputs, independent late settings, and factorized conditional responses in the wings, including any fresh local probes. These extra physical locality assumptions are stronger than operational no-signalling. No limits on shared memory, elapsed time, stochasticity or microscopic reversibility enter.

Take z perpendicular to a perfect sharp axis x. In the ball a bounded affine binary mean reaching ±1 must have zero offset and unit slope, so this detector reads x. Prepare ±z as permitted by the ball (arbitrarily close preparation also suffices). With y = z×x, at the above quarter cycle the correlation matrix is
T = −zzᵀ + xyᵀ − yxᵀ.
Equatorial tests at angles α, β therefore give sin(β−α). No continuum of primitive detectors is needed. On each wing use n fresh partners ±z in succession, each with kt = |φ|/n, then measure x. From the rotation equations the transverse signal per step is rotated by a signed |φ|/n and scaled by cos(|φ|/n). Choose the sign for the desired pulled-back axis φ. Longitudinal offsets never enter. The effective equatorial mean is attenuated by r(φ) = cosⁿ(|φ|/n). Local circuits on products extend to the correlated pair by the stipulated affine tomography.

Use Alice angles 0, π/2 and Bob angles 3π/4, π/4, implementing the former Bob angle by −π/4 followed by outcome reversal. The CHSH combination E₀₀+E₀₁+E₁₀−E₁₁ equals
√2 [1+r(π/2)] r(π/4).
A scalar Python check for n = 2,3,4 gives 1.810660, 2.102343, 2.262005. Three fresh partners per wing suffice. Classical conditional means A_i,B_j in [−1,1] obey |A₀(B₀+B₁)+A₁(B₀−B₁)| ≤ 2 pointwise. Averaging preserves that bound. At n=3 even absolute errors below 0.025 per correlator leave a violation. Reversing k can be absorbed by reflecting the chosen angles.

A central sampler collecting both settings could use the oscillator correlations for these tests, evading factorization. Communication, setting dependence or a pair of probes that still share a responsive coupler likewise change the hypotheses. The obstruction applies to genuinely separated Bell-local classical mechanisms, including those with deterministic clocks plus arbitrary dissipation. It does not derive the contact from general physical principles, rule out every classical coordinated simulator or establish that the one-word parity condition hides the underlying λ. The latter substitution would require an independent premise.

**Exposure.** Only the assigned brief and prior general knowledge. No outside material or other attempts in this derivation. The small arithmetic check above tested the CHSH expression only.
