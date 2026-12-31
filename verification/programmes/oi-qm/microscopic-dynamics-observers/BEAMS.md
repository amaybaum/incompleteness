# Eight crossing trains and the resolution of a physical reading

**A × C · #2096.** A structured input to the same three-dimensional binary dynamics changes the answer to the wave question. Here we optimize over all *mathematical* local scalar readings that obey the specified real wave equation exactly. These include readings that may require a different physical detector from any available in the native rule. We give the elementary operations, count the patch and isolate the implementation gap.

## 1. Equal speed on eight directions

For each $\sigma\in\{-1,1\}^3$ take a doubly infinite binary sequence $b_\sigma$. Consider the preparation

$$
X(x,t)=\bigoplus_\sigma b_\sigma(t+\sigma\cdot x).
$$

The two initial slices are made by this formula. Thereafter only the native binary rule runs. Each spatial neighbor sum contains three copies each of the two adjacent indices of each sequence, so the displayed field satisfies the symbolic equation exactly. Equivalently use the parity factor of an even alphabet with odd neighbor coefficient. Lifting only the parity statistics leaves the higher digits unspecified.

A separate **real** profile following each of these indices obeys the normalized observer equation

$$3[Y(x,t+1)+Y(x,t-1)]=\sum_{j=1}^3[Y(x+e_j,t)+Y(x-e_j,t)].$$

Thus their ordinary sum does too, at every wavelength. Along the plane normal the speed is $1/\sqrt3$ in lattice units since $\|\sigma\|_2=\sqrt3$. This does not imply arbitrary-direction waves, localized packets, or the same speed for another sector. Each train independently supplies a conserved real sum of any periodic profile statistic over a full spatial period. A localized pulse on the infinite line of indices is extended in two spatial directions.

Use independent Bernoulli profiles of rates $p_\sigma\in(0,1)$, iid along each sequence. Their law is stationary and translation invariant. Equal rates give cubic symmetry of the ensemble. A box of side L of the initial binary pair needs only $O(L)$ input bits. This is a zero volume entropy rate resource in that binary factor. If the higher bits of an even alphabet are independent uniform conditional on parity at the initial pair, the entropy deficit is one bit per letter in the large-box limit. Conditional uniformity of higher digits is preserved because the native map permutes the lifts of any parity history. These preparations are singular relative to the whole iid law. Finite reweighting cannot create the unbounded structure by the argument in [Aperture](APERTURE.md). In particular the probability of the specified parity subspace in a cube decays at least as fast as $2^{-2L^3+O(L)}$.

[LAW-LIFT, §§2–3](../reconstruction/law-lift-914-20261130/REPORT.md) already treats a single signed direction and the failure of raw-bit recovery in a sum of two independent fair, nonopposite directions. The questions below concern the *entire* finite-radius class under crossings, the optimal error and the discontinuity between finite and measurable readings. The main readout target is the raw parity bit, not the entire symbol of a larger alphabet.

## 2. Which exact fields fit inside a ball?

A local scalar takes the same function of the raw binary ball $\|x\|_1\le R$ on the two slices $0,-1$ at every translated cut. Assume the normalized real equation holds almost surely at every cut. Write $I=[-R-1,R]$ in integers and $N=2R+2$. On a profile define the binary filter

$$
d(s)=b(s)\oplus b(s+2)\oplus b(s+4)\oplus b(s+6).
$$

**Finite characterization.** The allowed scalars are exactly constants plus sums, over the eight directions, of arbitrary separate real functions of each direction's derivative string for $s,s+6\in I$. In particular only constants are possible for $R<3$, while nonconstant exact waves exist at radius three. The statement is about values on allowed preparations.

**Constructive direction.** Apply the binary spacetime filter $\prod_{i=1}^3 (1+T S_{\sigma_i e_i})$ where T advances one tick and $S_v$ shifts by v. It annihilates every other profile by a cancelling pair of identical entries on one axis. It gives $(1+D^2)^3$ on the intended profile with D its index shift. This is the displayed derivative in characteristic two. To obtain index s start at $(0,s)$. A term with k signed spatial steps at time $s+k$ can be computed from the observed pair within radius
$k+\max(0,s+k,-1-s-k)\le R$
for $s\in[-R-1,R-6]$. This follows by advancing the rule locally or solving it backwards. Every function of each derivative string translates as a real plane profile.

**Necessity.** First take all rates one half. Use the Walsh expansion on the eight independent sequences. The translations of a nonempty tuple of finite masks form a free orbit of the image lattice in the active indices. A finite nonempty mask has no nonzero period. On that lattice the real wave equation is multiplication by the Laurent polynomial

$$
3(z^{\mathbf1}+z^{-\mathbf1})-\sum_{j=1}^3 (z^{c_j}+z^{-c_j}),\qquad
(c_j)_\sigma=\sigma_j.
$$

Here the indices run only over active rows. With at least two active rows some column is nonconstant. Its negative terms have no positive counterpart, so the polynomial is nonzero. Multiplication is injective on finitely supported coefficient arrays by the integral domain property. Consequently only masks on a single row and constants can occur.

A function of the raw finite patch has a Walsh expansion in raw bits, extending arbitrarily outside the support. Each resulting raw mask pulls back to profile masks given by evaluating its binary polynomial at the eight substitutions $(x,t)\mapsto D^{t+\sigma\cdot x}$. Cancellation of identical masks can remove terms but cannot manufacture an unavailable mask. For a pure surviving mask sum all eight substitutions. Each raw monomial contributes

$$D^t\prod_{i=1}^3(D^{x_i}+D^{-x_i}),$$

divisible by $(1+D^2)^3$ in the binary Laurent ring, including zero. All exponents of the pure mask lie in I. Since the end coefficients of the divisor are one, the quotient is supported on $[-R-1,R-6]$. The associated Walsh function therefore depends only on the stated derivative string. This proves necessity. For arbitrary interior rates every finite profile cylinder has positive probability. A local identity almost surely is therefore an identity on every allowed finite patch, so the classification transfers exactly.

## 3. Exact finite discrimination and its cost

Suppose a receiver gets the exact scalar output at this cut, with any decoder. For each direction let $e_\sigma$ be the optimal error of guessing its bit at index zero from just its derivative string. For a string shorter than seven raw samples there is no derivative and the error is the less likely bit probability. The optimal success for the raw bit X is

$$\boxed{P_R=\tfrac12\left[1+\prod_\sigma(1-2e_\sigma)\right].}$$

Indeed conditional parity bias is the product of the individual conditional biases. Independence of the strings then gives the formula by taking absolute values and averaging. A **single** exact real wave attains it. Sum the eight individual most probable bits as ordinary integers, then decode by parity. Each summand is a function of just one traveling string. No nonlinear feature from joint profiles is needed. The upper bound also applies to any collection of exact scalar waves on the same patch.

One fair row makes the optimal success exactly one half for every finite radius. With no fair row, set $a_\sigma=2\sqrt{p_\sigma(1-p_\sigma)}$. With natural logarithms,

$$
\lim_{R\to\infty}-R^{-1}\log(1-P_R)
=\tfrac12\min_\sigma(-\log a_\sigma).
$$

**Proof and finite controls.** For $N\ge7$ the derivative equations leave six free initial bits per row. Differences of compatible solutions are restrictions of period-eight words with even parity in each of the even and odd four-letter classes. Indeed multiplying the homogeneous equation by $1+D^2$ gives $1+D^8$. Conversely these parity conditions imply the equation. There are 64 words. Every nonzero difference has at least $2\lfloor N/8\rfloor$ flips. A maximum likelihood string decoder errs only when a rival has likelihood at least that of the true string. For a fixed difference of weight w, summing the geometric mean of the two likelihoods bounds this probability by $a_\sigma^w$. Thus
$e_\sigma\le\min(1/2,63a_\sigma^{2\lfloor N/8\rfloor})$.

Pair each string with its translate by a fixed kernel word flipping positions zero and two modulo eight. Each pair has the same syndrome and opposite target bit, and cannot both be decoded correctly. With $w\le2\lceil N/8\rceil$ flips this gives the lower bound
$\Pr(\mathrm{Bin}(w,p_*)>w/2)+\frac12\Pr(\mathrm{Bin}(w,p_*)=w/2)$,
where $p_*=\min(p_\sigma,1-p_\sigma)$. This follows by summing the smaller likelihood in each pair. The central binomial term gives the exponent $-\log a_\sigma$ per flip by Stirling's formula, also for odd w by the adjacent term. The overall error lies between the largest individual error and their sum. In particular weak bias away from one half requires radius of order inverse squared bias at fixed useful accuracy. For the lower-order statement as the bias shrinks, use the same pair test and the total variation bound $\sqrt{1-a_\sigma^{2w}}$ from Cauchy–Schwarz on square roots. A useful accuracy here is fixed strictly between chance and one, with all rows at least as biased as the weakest.

## 4. A discontinuity at infinite aperture

Allow measurable, square-integrable scalar readings of the entire history at this stage, with shifts generating all other readings. The native pair determines the entire history. Exact normalized waves with perfect bit recovery exist **if and only if at most one profile is fair**.

For an unfair profile use the finite string bound on growing symmetric intervals. Errors have finite sum. With probability one the successive decisions are eventually right at every fixed index, simultaneously by countability. Thus each unfair profile is measurable from X. If one fair profile remains, recover it by subtracting the others from X. An ordinary sum of the eight recovered bits is a normalized wave with parity decoder. The almost-sure construction is covariant on a common conull set. This gives a strict jump for exactly one fair profile. All finite exact-wave readings at any one cut were useless for its raw bit. Taking estimates of that bit from the *raw* field and all reconstructed profiles uses a different class of maps.

For the converse use products of standardized centered entries as the profile orthonormal basis. The mixed-orbit argument holds for square-summable coefficients too. The image lattice is free abelian of finite rank. Under Fourier transformation the nonzero Laurent polynomial on its torus has a null zero set by induction and Fubini. Each nonconstant part of an exact wave therefore depends on only one profile, with a sum over those parts. If two fair profiles are flipped in full, the product law and X are unchanged. Conditioning the additive decomposition on either one proves its own summand invariant under a single flip. Flipping just this one fair row now preserves every such wave reading while reversing X. Even a countable list of these readings cannot beat chance.

## 5. Physical access boundary

* The signal on the binary lattice, every incoming pulse and the local algebra specifying the filters are explicit. A supplied reader that buffers a finite ball of two raw slices, evaluates XORs, runs the six-bit ambiguity search per row and sums eight decisions could implement the finite statistic. Its output count is a specially chosen observable. These operations are charged to the reader. A time-reversed mathematical reconstruction is not automatically an available control.
* A native binary apparatus initialized by independent blanks, with only fixed affine injection, fixed-duration evolution and affine output contacts, produces only affine bits. Its *joint* linear readings separate whatever linear masks they physically route. A nonlinear likelihood decoder or an integer count does not follow. A single affine-valued bit interpreted as a real exact wave can use at most one pure mask by the argument above. The assembly of even that mask needs routing. No assertion that unmodified microscopic matter naturally manufactures this reader follows.
* A finite error in a derivative estimate does not address resistance to continually corrupted microscopic updates. The bias estimates assume the exact profile law. A local perturbation of an infinite plane need not stay on this sector. Fresh material in the profiles brings new bits to a site, while computation and reuse of a physical register remain separate questions.
