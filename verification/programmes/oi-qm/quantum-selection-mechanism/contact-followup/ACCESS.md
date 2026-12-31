# A spectator register defeats certification by contact

## Independent predictions before checks

I predict an exact degeneracy of all spin-only experiments, including adaptive multi-contact experiments. A delayed, joint spectator and spin read will separate the preparations to first order in a stray rotation angle. Full parity can remain perfectly hidden. The recoverable score difference from a control will be quadratic. I expect no violation of the advertised ceiling in this quantum example. In a second setting a tiny parity signal itself can escape, at a quadratic cost in bits.

## Controlled physical alternative

Use a module containing an addressed spin S and an independently readable, shielded two-state memory R (e.g. a second ion of a different species, with its own fluorescence line). Use a spin-dependent drive only on S at preparation, programmed by a private fair sign r stored in R. During contact drive exchange on the two selected S spins. In the rotating frame stipulate the calibrated effective Hamiltonian
H = ħ k (I + X₁X₂ + Y₁Y₂ + Z₁Z₂)/2 tensored with identity on both memories.
The constant has no observable effect. Disable spectator coupling and retain the pointer populations until readout. This is an ideal selective-coupling model with ordinary quantum mechanics explicitly assumed for these devices. No assertion of exact isolation in actual hardware, no microscopic premise of linearity, finite total dimension or reversibility for the underlying theory. The sender delivers both parts of one module. Other preparation records stay private, environments delivered with it are independent, and the query comes later.

Write a,b for reduced spin Bloch vectors. For independent modules, tracing out memories before or after the contact gives exactly the same result, even with local spin-memory correlations. Since the generator divided by ħk is swap, the first output vector is
c²a + s²b + cs(b × a), with c = cos(kt), s = sin(kt).
Indeed the cross term in the first density operator is i cs [ρ_a,ρ_b]. The second vector follows by exchange. The sum is conserved, J(a,b) = k b × a vanishes at b = 0 and has rank two in b for k a nonzero. Opposite pure poles transfer with probability s². Arbitrary spin states and perfect pole readout are available by bypassing the extra drive. All these statements include arbitrary durations and fresh partners. Every instrument restricted to spins commutes through the memory trace branch by branch, so even a long adaptive spin protocol gives identical records for equal reduced register states.

## A parity-safe missing record

Let u,v be the independent fair input signs and n = (u z + v x)/√2 in terms of orthogonal unit axes. Prepare spin n, then pulse it about y through rφ, with 0 < φ < π/4. Deliver the memory in its orthogonal pointer state r. Put q = cos φ and δ = sin φ. The spin conditioned on r has vector
q n + r δ (y × n).
For the matched control use an independent fair sign r' for the pulse and still deliver r. Both have the same spin q n, the same uniformly random memory, and even the same distribution of pulse angles. Change only the correlation. The control can equivalently be made by randomizing the memory after the pulse.

At fixed delivered r each parity class consists of antipodal vectors in the signal preparation, and likewise opposite reduced vectors in the control. Both parity averages are I_S/2 ⊗ I_R/2 in each experiment. This equality is on the delivered states, giving exact hiding for arbitrary quantum readout, fresh probes, conditioning and subsequent dynamics. It comes from cancellation in the preparation.

Use a known calibration n, measure R and the spin along y × n, and multiply the two signs. Its mean is δ versus zero. A reversed wiring r ↦ −r for the drive predicts −δ with the very same local marginals. Total variation between the two wirings is δ on this test, equal to their trace distance by summing the two orthogonal pointer blocks. Thus one operationally resolvable difference is invisible to every contact curve above. A blind comparison of signal and control with N independent samples per arm and threshold δ/2 on the difference has either tail error at most exp(−Nδ²/16) by Hoeffding. No knowledge of a hidden word is needed in the game itself.

In the game, undo the rotation controlled by R, then measure z or x according to the query. This scores (1 + 1/√2)/2. The control can only score (1 + q/√2)/2 since either requested sign gives two equiprobable reduced spin states with opposite vectors of length q/√2 and R factors out. Their trace distance is q/√2. The recoverable gap is (1 − q)/(2√2), asymptotic to δ²/(4√2).

R alone carries zero word bits. For W = (u,v), the quantum mutual information I(W:SR) equals one bit in the signal case (mean entropy two, conditional entropy one) and 1 − h₂((1−q)/2) in the control. Therefore the extra conditional information I(W:R | S) in the signal is h₂((1−q)/2) ≈ (δ²/4) log₂(4e/δ²), where h₂ is binary entropy. This information budget may exceed what a single measurement extracts. For known n the product-sign test distinguishing two fair wirings conveys exactly 1 − h₂((1+δ)/2) ≈ δ²/(2 ln 2) bits per trial.

## Adverse attempts and boundary

* A direct leak also works against spin-only certification of hiding. Omit the pulse, prepare n exactly and bias the pointer by P(r | u,v) = (1 + r ε u v)/2. A noisy classical write with success probability (1+ε)/2 suffices. A control writes with the same bias toward an independent fair parity. Even the exact pure-spin preparations and all spin scores coincide. Now parity averages factor into the maximally mixed spin times opposite pointer biases. Their trace distance is |ε| and optimal parity guessing succeeds with probability (1+|ε|)/2. The exact extra information I(W:R | S) is 1 − h₂((1+ε)/2) bits because the parity-conditioned spin is maximally mixed, about 7.21 × 10⁻⁷ bits for ε = 10⁻³. This is the minimum classical mutual information for that parity success by binary Fano, attained by this symmetric channel. This setting disqualifies the word from the full hiding game.
* A silent extra memory cannot simply be appended to the exact pure optimum and retain arbitrary input dependence under full hiding. A pure spin marginal forces a product with a memory state τ_uv in a quantum model. Equating the two parity mixtures and taking identity, x and z coefficients forces ∑ (uv) τ_uv = ∑ (u) τ_uv = ∑ (v) τ_uv = 0, with each sum over all four pairs and the displayed signs as weights. Hence all four memories coincide. The small shrinkage in the first attack matters.
* Testing the extra record would expose failure of the premises. The pointer is static and spin-pointer correlations need not be conserved in sum. For two zero-mean pointers with only the first correlated with its spin, a full spin swap destroys both local correlations. They have moved across modules. The enlarged system therefore fails the all-coordinate law. The observed currents alone cannot certify completeness. The conditional theorem survives. It supplies neither a post-quantum score nor a universal physical closure principle.

Exposure is limited to the supplied brief and prior knowledge. These are paper predictions and ideal-device calculations. No empirical data, outside programmes, or hardware trials were used.

### Why a stronger quantum attack fails

For any quantum extension, fold subsequent operations and arbitrary delayed decoders into two Hermitian contractions A,B on the delivered system. Let σ be the common parity mean and Δ₊ = (ρ₊₊ − ρ₋₋)/2, Δ₋ = (ρ₊₋ − ρ₋₊)/2. The advantage over chance is

    [tr((A+B)Δ₊) + tr((A−B)Δ₋)] / 8.

For each pair, the signed mean expectation of C has magnitude at most √tr(C²σ) by nonnegative variance followed by scalar Cauchy-Schwarz. The two squared bounds sum to tr[2(A²+B²)σ] ≤ 4. Their sum before squaring is at most 2√2. This protects the score in this entire comparison class regardless of spectator count, while leaving the missing record intact. It uses quantum measurement structure and supplies no reason to impose it in a more general theory.

### Arithmetic check after predictions

The enclosed check.py enumerated all 16 sign combinations for wired, independent and reverse settings at φ = 0.001, 0.23, 0.71 radians. Parity equality per memory sector, calibration means and scores agreed to 10⁻¹². At 0.001 the three calibration means were respectively +0.0009999998, zero and −0.0009999998. Wired and control scores were 0.8535533906 and 0.8535532138. These checks concern the formulas alone.
