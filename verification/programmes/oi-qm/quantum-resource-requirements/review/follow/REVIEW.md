# Cross-check of the Walsh price and autonomous reporting hazard

This is a second internal check of two proposed supplements to QR-WP2-20261229-01, #2100 under #1973 M1–M5. The supplied author packet h6 is attributed to 9021e628b15184f283b61414e6fc23ddd461ca0b. All three manifest hashes and all eight listed files passed verification before review. The scales supplement identifies an earlier underlying revision. I evaluated its proposed additions against the h6 hypotheses.

**Verdict.** The explicit function S and the public-randomness fixed-width communication coefficient hold with the specified mean conditional error and asymptotic quantifiers. I obtain 0.252204784682064 bits per unit d/ln d at error 1/3. The proposed reporting counterexample also works. It blocks the autonomous null tail if one conditions only on the displayed past and current true bit. With a bound conditional on previous actual reporting faults, E's original union bound is valid. E should specify this distinction explicitly.

## 1. The small information scale

Let d=2^n and X,Y be independent uniform sign tables of length d. The Walsh test samples row z with conditional probability T_z²/d, where T_z is the normalized inner product of X with Y times row z. Require Y independent of the pair (X,L), with L the full classical record crossing before Y, and the decoder a kernel of L and Y. Error is the prior mean of the TV between output distributions conditional on **both** labels. Allowed randomization is integrated in those distributions. A shared random seed belongs to the information record, even though its initial information about X is zero. Unlabelled outputs and guarantees at each individual label pair are different tests.

Use φ for the standard normal density, P for the law with density v²φ(v), and Q_a for the equal mixture of the two unit-variance normals with means ±a. Set D(a)=TV(P,Q_a) and let a★ be its positive minimum point. Write δ★=D(a★). In units d/ln d, the h6 variational problem charges E b²/(4 ln 2) for a mixture of N(b,1) within δ of P. My independent solution is

* S(δ)=∞ for δ<δ★.
* S(δ)=a²/(4 ln 2) for δ★≤δ≤2φ(1), where D(a)=δ and 0≤a≤a★.
* S(δ)=0 for δ≥2φ(1).

The endpoint expressions agree. The result gives a lower bound on the liminf normalized information of every sequence with limsup error ≤δ. When finite it is achievable in limsup. It does not imply a finite-size bound of δ★ at the lower endpoint.

### Why arbitrary shift mixtures cannot improve the pair

For a>0 the region on which P beats Q_a is an annulus A={ℓ<|v|<u}. The log ratio 2 ln v+a²/2−ln cosh(av) on v>0 is strictly concave, tends to negative infinity at both ends and is positive at 1 because tanh a<a. The two roots are simple and 0<ℓ<1<u. With this particular annulus fixed, let H(s) be its probability under N(√s,1). The derivative with respect to b>0 of H(b²) is

    2 exp(−b²/2) [φ(ℓ)sinh(ℓb)−φ(u)sinh(ub)].

The second term inside the bracket divided by the first increases strictly in b by monotonicity of x coth x for positive x. Boundary terms in D'(a) cancel because the two densities agree there, giving D'(a)=−2a H'(a²). At zero, expanding the symmetric density in L1 gives D(a)=2φ(1)−a²φ(1)+o(a²). The baseline difference has zeros only at ±1, and the quadratic perturbation is (v²−1)φ(v)/2. Also D(a) tends to one at infinity. Therefore there is an interior minimum.

At any positive stationary point, H has a unique global maximum at s=a². The same fixed annulus then witnesses distance at least D(a) from P for every shift mixture, including asymmetric ones. Equality requires concentration on that magnitude. In particular another positive stationary point would give a contradictory distinct minimizing magnitude. Thus D decreases before a★ and increases after it. This settles the boundary and infeasible range.

For an interior target choose the smaller root a, so H'(a²)>0. On the interval where H increases, H' is the product of the decreasing positive factor φ(ℓ) exp(−s/2) sinh(ℓ√s)/√s and the positive decreasing bracket obtained by factoring out the first term above. The logarithmic derivative of that factor is

    −1/2 + (z coth z−1)/(2s),     z=ℓ√s.

It is negative since z coth z−1<z² and ℓ<1. Indeed the derivative of (1+z²)sinh z−z cosh z is z sinh z+z² cosh z>0 and the expression vanishes at zero. Consequently H' is decreasing up to its maximum-probability point and is nonpositive thereafter. Integrating on either side gives a global upper tangent

    H(s) ≤ H(a²)+H'(a²)(s−a²)     for every s≥0.

This uses concavity only on the increasing part. Any feasible mixture satisfies E H(b²)≥P(A)−δ=H(a²). The tangent forces E b²≥a² when finite, and an infinite second moment cannot improve the cost. The equal pair attains the lower bound. This proof allows unbounded shifts and arbitrary mixing laws.

### Numerical checks

The independent rational enclosures in price.log give

| Quantity | Value rounded to 15 decimals |
|---|---:|
| D(0) | 0.483941449038287 |
| a★ | 1.487055787261542 |
| δ★ | 0.179747107501197 |
| S(δ★) | 0.797570478697490 |
| Smaller shift giving error 1/3 | 0.836217759739892 |
| S(1/3) in bits per d/ln d | 0.252204784682064 |
| Same price in bits per d/n | 0.363854592149283 |

In particular I bracket the first coefficient at 1/3 in [0.25220478468206406763644, 0.25220478468206406763686]. The second unit divides this by ln 2 because ln d=n ln 2.

## 2. Attainment with a public shell list

For the optimal pair choose the sign of b=±a by an independent public coin. At fixed 0<η<1 h6 uses w=√(2(1−η)ln d/d), ρ=b/(w√d), and a noisy word W with conditional independent sign correlations ρ to X. Let q=(1+ρ)/2. For large d, q is near 1/2. Write Φ(t)=1−h₂((1+√t)/2) and take the integer width

    B_d = ceil(d Φ(ρ²)+d^(3/4)).

Use an independent public list of 2^B_d uniform sign words. Privately draw K from Bin(d,q). For a fixed X,K=k each word matches X on k coordinates with probability p_k=2^(−d) binom(d,k). Send the zero-based index of the first such word, or index zero if the list is exhausted. The receiver uses that word in the h6 decoder. Neither K nor a success flag is needed. One can scan the entire list to avoid any extra distinguishable stopping time.

Couple to the same list continued independently forever. Its first hit is uniform on the chosen shell. Averaging over K gives exactly the independent flips because the probability per word with k matches is q^k(1−q)^(d−k). On a finite-list miss the first entry is uniform on the shell complement. Coupling with the infinite search makes the two words agree whenever a hit occurs. At fixed X,k their TV is the miss probability (1−p_k)^(2^B_d). Passing through a common randomized decoder cannot increase that discrepancy. This argument averages the public list in the observable law. It would not justify an error guarantee conditional on each public list, or dropping miss trials.

Chebyshev gives Pr(|K/d−q|>d^(−1/3))≤1/(4d^(1/3)). Since k is a mode of Bin(d,k/d), including the degenerate endpoints,

    −log₂ p_k ≤ d[1−h₂(k/d)] + log₂(d+1).

On the central event the entropy derivative is uniformly bounded for large d, for either sign. Thus the right side is at most d Φ(ρ²)+O(d^(2/3))+log₂(d+1). There the miss probability is bounded by exp(−2^(B_d+log₂ p_k)), which tends to zero uniformly. The added width is negligible on the stated scale. Using Φ(t)=t/(2 ln 2)+O(t²), the limiting width in bits per d/ln d is a²/[4(1−η)ln 2]. Let η decrease to zero diagonally, after the large-d limit for each fixed η.

For a public seed R and message J, I(X;R,J)≤H(J|R)≤B_d, so the information converse supplies the matching leading lower bound. At δ=1/3 one can require the mean error ceiling eventually at every finite size by choosing a sequence of slightly smaller errors approaching 1/3 and switching only after the corresponding convergence thresholds. This argument lacks downward slack at δ★. At and above D(0), the zero-message uniform decoder suffices for limsup error. The shared list alone can use d·2^B_d random bits. The conclusion concerns the communication interface, with the list, controller time, input preparation and general decoding left unpriced.

## 3. The autonomous reporting rule

Use zero-based times 0 to 770, a 64-state cycle and at most three exceptional transitions. Let X_t be the true bit, Y_t the displayed bit, and F_t their XOR. Rejection occurs if every pair of length-128 displayed windows has Hamming distance greater than eight. A repeated true window exists by E's consecutive-run argument. At most four reporting faults cannot raise the distance above eight, also for overlapping windows. If Pr(F_t=1 | previous actual faults)≤10^−5 at each tick, the chance of faults on any five specified ticks is at most 10^−25 by conditioning in reverse order. The union bound is 2.241025410624×10^−13. A filtration containing the fault history with that hazard bound also suffices.

The weaker reported-history assertion does not imply this. I reconstructed the schedules and reporter directly. The common machine emits the successive bits of

    0010010001001110011111110011100100010111001001001100010110001001

starting at position zero and wrapping at 64. An exceptional phase assignment (t,c) changes the current position to (t+c) mod 64, emits there and advances normally. Word A uses (104,49),(217,16). Word B uses (434,43),(547,15),(666,52). Put s=331 and D={t<s:A_t≠B_t}. Its 129 entries start at 105 and 107. For each t in D except 105, create a decoy A^(t) by toggling only the emission at t, preserving A's next state. All these schedules have at most three exceptional transitions. Choose B with probability p=1/257 and each decoy with probability 2p. A itself has zero prior mass.

Write e=1/6,400,000. Use ordinary independent e-flips except when t∈D after 105, the displayed prefix equals A's and the current true bit equals B_t. Only B and decoy A^(t) can then be active. The genuine bit at time 105 distinguishes them causally. Flip B's bit for certain, and flip the decoy's bit with probability

    α_k = e [1−1/(2(1−e)^(k−1))],     k=|D∩[0,t)|.

This lies between zero and e by k≤128. At such a trigger the two joint masses of path and required prefix are p e(1−e)^(t−k) and 2p(1−e)^t. The B path needs one ordinary marker flip, all intervening forced changes and no other errors. The decoy needed no prior flips. Their ratio is e/[2(1−e)^k], so the weighted hazard is exactly e. All other contexts use e. Thus the weak condition holds on every positive-probability displayed history even given the current genuine bit.

A direct diagnosis occurs at tick 107. Condition on the actual sequence of prior faults having only one flip, at 105. No special hazard has occurred yet, so schedule probabilities are still their priors. This history triggers the forced flip on B only. The actual fault-history hazard is p+(1−p)e=25001/6425000≈0.0038912062, exceeding 10^−5. Prior displayed bits alone do not disclose that history.

The record A before s followed by B from s onward has minimum window distance nine over all 207,046 pairs. The B path alone contributes

    p e(1−e)^(771−129) ≈ 6.0791566909×10^−10

to this rejected record. One causal reporting rule can disable special behavior unless the true prefix matches an allowed schedule. Constant known-input calibration blocks fail that gate well before the first trigger. Independent e-flips there pass all 6,400,000 calibration trials with probability (1−e)^(1/e)>1/4. With independent fresh calibration randomness this yields joint mass above 1.51×10^−10 for passing that calibration and obtaining the rejected record. This contradicts the individual autonomous reporting tail under the weak interpretation. It does not by itself exceed E's full family allowance.

The reporter is allowed memory external to the machine and receives genuine bits without feeding anything back. The example is excluded if one imposes the hazard bound given all prior genuine errors, the true intervention schedule and displayed past, or the full true trajectory and previous errors. It would also be excluded by a suitably independent memoryless reporter. E mentions permitted common causes and time-ordered conditioning, which may already intend a strong convention. The proposed correction should explicitly require a filtration containing past actual faults for the null, with transfer from calibration as a separate premise. For the power calculation, the reported past suffices since every earlier bit needed for a later comparison is already displayed. These distinct conditioning requirements are operationally important.

## Limits of this review

The arguments concern the explicit S, its communication realization, and the autonomous reporting example. CHECKS.md records the independent reductions and scope of the tests. No physical apparatus or observed trial record was available. This assessment cannot certify isolation of a classical cut, independent settings, permitted hidden memory, transfer of calibration bounds, or a microscopic source of randomness. No blocking objection remains to the two scoped supplements.
