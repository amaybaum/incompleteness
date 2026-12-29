# How many genuinely random preparation bits are needed?

This is a synthesis of the classical screen, C's preparation question and the early quantum readout calculation. A generator with two field elements reaches the full order of the delayed matching cost using the same order of fresh bits. The separation survives substantial experimental error. The resource is the information about a preparation available to a later measurement, under a classical conditional-probability hypothesis. A readout of one quantum carrier can reveal much less. Access to its preparation archive is a different experiment.

## A finite inequality

Use the [delayed matching experiment](CUT.md) with m distinct nonzero binary shifts on d=2ⁿ vertices. The menu is uniform and independent of the preparation **and** all the records together. Call the preparation label U, sign string X and classical record T. The answer is a stochastic function of T and the chosen shift, with no restriction on decoding. Use the prior actually stated below, count all trials, and include both input labels in TV.

Suppose each nonempty *even* product of distinct signs has mean of absolute value at most ζ. Let v≥0 be the achieved mean signed score. Then for every λ≥0 with L=λ√(2/m)<1,

\[
 \boxed{\ I(U;T)\ \ge I(X;T)\ \ge
 B=\frac{\lambda v-\ln\big[\exp c(L)+\zeta\exp\lambda\big]}{\ln 2}
 \quad\text{bits},\quad
 c(L)=\frac{-\ln(1-L)-L}{2}\ .}
\]

Here X is a function of U. For each t select a deterministic signed edge per shift maximizing conditional expected score, breaking ties in a fixed way. The optimum is nonnegative, even if abstention is allowed. Let Z_t(X) be the mean of these m signed products. Under the joint law its expectation is at least v.

Under the product of marginals freeze t and expand exp(λ Z_t). Each term of degree j in the expansion of the power Z_t^j is a signed product of an even number of signs after repeated indices cancel. The sum of absolute coefficients before collecting products is one. Thus the jth moment differs from its uniform-table value by at most ζ. Sum the series absolutely. The uniform-table exponential moment is bounded by exp c(L) by the Gaussian comparison in CUT §3 (the edge coefficients have squared sum 1/m). Apply the relative entropy inequality to the joint and product laws, testing λZ_t. This proves the bound. The proof never identifies the hidden record with a table of d signs. It uses only an experiment that can score any choice of one edge after seeing the shift.

If the answer kernel can miss the full conditional answer law in mean TV η and the choice has conditional mutual information J nats with U given T, subtract 2η+√(2J) from v for conditional replacement and conditional independence. **Additionally** the shift must still be uniform given T. More generally subtract twice the mean conditional TV of that shift distribution from uniform. These charges follow by the two replacements and Pinsker as in CUT §4. The resulting comparison uses a kernel for every query, arbitrarily filled in at null choices. A biased or preparation-dependent source requires rechecking ζ, or bounding the joint TV to this intervention model while charging information under that reference law.

## Two field elements suffice

Choose a field of size 2ˢ and one nonzero binary linear functional ℓ. Draw independent uniform field elements a,b. For integer 0≤i<d set

    X_i = (−1)^ℓ(b aⁱ),       a⁰=1.

For any nonempty index set J the sign product averages over b to the indicator that Σ_{i∈J} aⁱ=0. The polynomial is nonzero, of degree at most d−1. Thus ζ≤(d−1)2⁻ˢ. This is the elementary polynomial construction of a small-bias space. No independence of all sign entries is claimed.

Use s a power of two for a specified uniform arithmetic implementation via the quadratic tower in C §3. The field and functional are public and reusable. On n qubits make a uniform superposition of indices. Use n rounds of repeated squaring and bit-controlled multiplication, evaluate ℓ after multiplying by b, apply a phase and uncompute. Boolean operations can be evaluated reversibly with work bits, retaining inputs and intermediate values until the reverse sweep. Only polynomially many operations in n,s are required. For example, in a fixed basis bilinear multiplication uses at most s³ controlled binary additions of products to fresh output coordinates given the structure constants, computable by the tower recursion. There is no free per-index oracle. Depth, wiring, workspace and the time to produce reliable phases all matter. Routing to a line can add polynomial overhead. This is a circuit prescription conditional on gates, supply and control. No autonomous manufacture by an OI observer has been established.

For m=d−1 take s of order √d and λ of order √d with L bounded below one and λ≤(s−n)ln 2. For every fixed positive score this gives Ω(√d) bits, matching the upper order from sending 2s seed bits or using a difference cover. No deterministic generator of fewer than order √d input bits can force this conclusion when a classical interpreter and the generator are free. Thus **the fresh label cost is order-optimal** for this target. The preparation circuit still takes exponential resources as a function of n. For n≪s≪√d the same proof with λ=(s−n)ln 2 gives at least v(s−n)−O(1) bits. In particular s can be any growing polynomial above linear order, rounded up to a power of two. The readout size on the prepared specimen is independent of s. Separate the later scoring of the data from the response deadline.

The same polynomial with an extra independent quadratic sign mask from PROGRAM §1 has exactly vanishing second and fourth distinct moments as well. The small-bias bound persists by independence. This option costs 2n further random bits and permits use of the full dimension estimates in ACCESS without the error terms below.

## A bound on how much of that information any one readout can acquire

Assume that in the extended experiment **one** prepared carrier is available, with independent auxiliary equipment. Allow any quantum measurement giving a classical transcript N before the choice, including adaptive protocols equivalent to such a POVM. There need be no undisturbed specimen remaining. For a label with effect E normalized to trace one, take as reference measure the output law on the maximally mixed input, of mass equal to the original trace divided by d. Use densities for general labels. Then the likelihood ratio of the joint prepared-label and output law against the product of the prior and this reference is X* E X. Under independent signs its second moment is at most 3 by the two surviving cross contractions and positivity. The perturbation of this moment under the stated sign law is at most ζ(Σ|E_ij|)²≤ζd² since |E_ij|≤√(E_ii E_jj). Jensen under the joint law and the relative entropy chain rule give

    I(U;N) ≤ log₂(3+ζd²).

The reference need not equal the true output marginal. If the joint experiment including U is within TV β of this quantum law on the same finite preparation alphabet of size 2^p and the same prior, add βp+h₂(β) for β≤1/2. Indeed decompose the two joint laws into their common mass and two residuals. The conditional entropy of U in either mixture lies between the weighted component entropies and that value plus the mixing entropy. The component conditional entropies lie in [0,p]. This also works for continuous output labels.

For every coupling of such a note and a classical screen on the same preparation,

\[
 I(U;T\mid N)\ \ge\
 B-\log_2(3+\zeta d^2)-\beta p-h_2(\beta).
\]

This quantifies information missing from each obtainable transcript. The two counterfactual records need not be jointly measurable. It neither assigns particular hidden bits nor excludes different notes revealing different aspects. If an earlier record or a second preparation is supplied, the quantum ceiling requires a new proof. A large hidden record with no reading mechanism gives no contradiction by itself.

For a direct challenge to an early extractor leaving only classical data, a second bound on its later signed score is √(2/d)+ζd on the full menu. Fix the note and use a deterministic signed edge per shift as before. In each sign-weighted expectation of X* E X, the independent contribution is the corresponding signed 2 Re E_ij. Their average is bounded by √(2/d) by Cauchy and Σ_{i<j}|E_ij|²≤(1−1/d)/2. The perturbation is at most ζΣ|E_ij|≤ζd. Integrate against the reference. This test needs no assignment of entropy to the visible dial.

## A finite comparison

Take n=20, s=1024, p=2048, m=2²⁰−1. Mean TV at most .01 on the delayed test gives v≥.98. At λ=695, L<.96, exp c(L)≤5 and ζexp λ<1. Thus B>(.98×695−2)/ln 2>979 bits. The one-carrier note ceiling is below 2 bits. Even for β=.01 the conditional remainder exceeds **956 bits**. The purely classical early extractor's quantum score cap is about .0013811 before allowing experimental error. These are specifications for two different experiments with a common source, independent complete choice and no side-channel bypass. They are not observed laboratory statistics. [seed.py](seed.py) checks the conservative inequalities by rational arithmetic and enumerates a small field control. The current implementation cost of this synthetic source can be formidable.

For any classical localized realization for which the full required record is screened by V sites of b bits each, plus S bits of charged side information, the bound implies bV+S≥B. If the growth of the causal neighborhood in the available time t is at most C(1+R+ct)^ν sites with initial radius R, substitute this expression for V. Even a very long preparation cannot put more than the resulting cut capacity into that neighborhood. Count the extent of the final response register, possible traffic, stored timings and any earlier copies. No restriction on unbounded total space follows. Increasing time, volume, or accessible side records can change the answer.

## Integer finite-alphabet verification bridge

[Finite.lean](Finite.lean) proves a distribution-free finite inequality that uses integer arithmetic throughout. It covers the part of the argument in which a sender can pick a message as a function of the preparation. It also proves the moment transfer from a reference list to a generator list. Here is the full interpretation, including the remaining paper steps.

Represent the program source and independent sign source by lists xs and ys on a common type, repeating entries to make the two lists equally long, say N. Keep the program as a label even when two strings coincide. For ys arbitrary dummy labels suffice. Use as atoms both signs of all even parity products, including the constants. The class is closed under multiplication. The difference of the two sums of any atom is at most Δ=⌊Nζ⌋, since each excess is integral. The dyadic example permits Nζ integral. For each prospective message t, with the decoder fixed on every query, set

    w_t = 50 m (P + λ Z_t),     s₀ = 50 m (P + λ),     P=2^k,    0<λ≤P integer.

This nonnegative integer weight is a sum of s₀ signed atoms, counting repetitions. For alphabet cost a bits use at most 2^a messages. In this argument all independent random tapes can be fixed with average score at least the specified lower bound, or one can instead maximize the score over the finitely many deterministic protocols. Invalid answers can be replaced with a random guess before fixing tapes. The encoder is then a function of the preparation. For v≥49/50 take u=m(50P+49λ). If b bounds the **sum** of w_t^P on ys separately for each t, the kernel-checked conclusion of FinitePrice.capacity is

    N u^P ≤ 2^a (b + s₀^P Δ).

The proof uses the centered square inequality repeatedly, then sums nonnegative moments over the full message list. FinitePrice.transfer establishes the excess moment by induction on powers using closure of the atoms. Lean uses natural numbers and integers, with no logarithm evaluation. For the application the Gaussian upper bound remains a paper step. Since (1+λ Z_t/P)^P≤exp(λ Z_t), we may take b to be the floor of N(50mP)^P exp c(L). Likewise (1+λ/P)^P≤exp λ. Thus

    a ln 2 ≥ P ln(1+.98λ/P) − ln(exp c(L) + ζ exp λ).

Take k=20 and λ=695 in the same example. The additional loss relative to .98λ is at most (.98λ)²/(2P) by the elementary log bound. The right side still exceeds 979 ln 2. This is an independent finite-width route to the resource threshold. The kernel theorem has no premise bounding an average description length and proves no Shannon-information or quantum-operator inequality. In particular, the membership of this physical model in the theorem's hypotheses, the field bias, the Gaussian step and the numerical application are outside the formalization.
