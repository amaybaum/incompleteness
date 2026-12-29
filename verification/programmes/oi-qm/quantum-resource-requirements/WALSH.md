# A sharp change of information scale in a finite sampling experiment

Working paper under #2100. This extends A's sealed proof by combining its posterior concentration with the independent noisy table construction from the Walsh critic. The truncation, variational converses, Gaussian experiments and boundary analysis are subsequent synthesis. These statements use no microscopic hypothesis about how the tables were generated.

## Experiment and result

Write d=2ⁿ. Draw independent uniform X,Y in {−1,1}ᵈ. The target is a draw of z among d Walsh rows with probability T_z²/d where T_z=Σ X_i Y_i χ_z(i)/√d. Apply sign phases to a uniform superposition at preparation and at measurement, then a Walsh transform and a basis measurement. The coherent carrier has n qubits. The controllers in this test can have d input bits apiece. This matters when scaling a physical separation.

In the comparison experiment all preparation dependence crossing to measurement goes through a **classical** record L before Y. Require Y independent of (X,L) and the decoder a kernel of (L,Y). Include side resources and shared coins in L. Charge I_d=I(X;L) in bits. Write δ_d for the mean over X,Y of the total variation distance between the two conditional output laws. This equals TV of the joint experiments including both labels. It permits errors on rare labels. Unlabelled output is uniform in the target. Map extra outcomes, including failures, to valid indices by a fixed rule before applying the lower bounds.

Let φ be standard normal density, P the probability density v²φ(v), and Φ(r)=1−h₂((1+√r)/2) for 0≤r≤1. Write M(b,r) for N(b,1−r), a point mass at r=1. Mixtures include arbitrary probability laws on the indicated parameters. Two precise statements follow.

1. The least asymptotic information per sign at limiting mean error at most δ is
   \[
   R(\delta)=\inf_{\nu}\left\{\int\Phi(r)\,d\nu:
   {\rm TV}\left(P,\int M(b,r)\,d\nu\right)\le\delta\right\}.
   \]
   In particular R(0)=1 even for errors vanishing arbitrarily slowly.
2. With the smaller budget unit d/ln d, the corresponding least coefficient is
   \[
   S(\delta)=\inf_\nu\left\{\frac{\int b^2\,d\nu}{4\ln 2}:
   {\rm TV}\left(P,\int M(b,0)\,d\nu\right)\le\delta\right\}.
   \]

Empty infima are infinite. These are lower bounds on liminf of the normalized cost of every sequence with limsup δ_d≤δ and achievable in limsup when finite. They concern information. The entropy or physical space of an implementing record can be much larger.

The first threshold is δ★≈0.1797471075. At smaller fixed error a positive fraction of d bits of information is necessary. At δ★ the second coefficient is a²/(4 ln 2)≈0.798 with a≈1.487055787. Through δ★<δ<2φ(1)≈0.483941 the order remains d/ln d. At and above 2φ(1), uniform output and no information suffice asymptotically. Thus **both** demanding and comparatively forgiving errors can still require exponentially many classical bits as a function of n. The two exponential scales differ by a factor of order n. Use A's separate product argument for tests with a different joint error promise.

## Converse with an adaptive selector

Use A's auxiliary refinement with k=⌊√d⌋. Given the record, iteratively reveal an integer bin of the leading posterior covariance projection of X. Each step drops the expected covariance trace by at least the expected top eigenvalue less 1/4. Stop independently and uniformly just before one of the first k steps. The extended record A costs at most k log₂(2√d+2)=o(d/ln d) extra information. With μ=E[X|A], λ the top posterior eigenvalue and r=‖μ‖²/d, one obtains

    Eλ ≤ d/k+1/4,     EΦ(r) ≤ I(X;A)/d,     Er ≤ 2 ln(2) I(X;A)/d.

The information inequalities follow by subadditivity of conditional entropy and the positive series in A/FIRST.md. For the classical output Z put s=Yχ_Z, T=X·s/√d, b=μ·s/√d. Given A, s is independent of X, and its density on the sign cube relative to uniform is at most d by a union bound over rows.

For every fixed real t the centered conditional characteristic function of T−b given A,s differs from exp(−t²(1−r)/2) by o(1) in mean absolute value. Indeed the cube lemma of A/FIRST.md bounds the selected deviation from the uniform mean by

    4 (|t| √(1/k+1/(4d)) + t²/√d) √ln(2d).

For W=X−μ, the uniform mean equals the posterior expectation of ∏ cos(t W_i/√d). Since |W_i|≤2, Taylor expansion of log cos replaces the product uniformly by exp(−t²‖W‖²/(2d)) with error O_t(1/d) for large d. The squared norm divided by d has conditional mean 1−r and variance ≤4λr/d. Mean absolute fluctuation therefore tends to zero. Multiply by exp(itb), even for an unbounded displacement. Fourier inversion and dominated convergence give, for each smooth compactly supported test f,

    E f(T) − E ∫ f dM(b,r) → 0.

The ideal T has the law of V=d⁻¹ᐟ²Σ U_i for independent uniform signs, tilted by V². It converges weakly to P by the central limit theorem and bounded fourth moments. Data processing applies to T because it uses the labels also. Take a subsequence realizing the lower cost limit and a weak limit of the parameter laws on [−∞,∞]×[0,1]. The integrals of f extend continuously by zero at infinite shifts. For 0≤f≤1 the ideal minus simulated expectation is at most δ in the limit. Replacing escaped mass by M(0,0) can only reduce this one-sided deficit and its price. By regularity of finite Borel measures, the supremum of these deficits over smooth compact tests is TV for probability measures. This proves the first converse without assuming tightness of b.

For the second, bounded normalized price implies Er→0. Conditional on A the uniform sign projection has two-sided tails ≤2 exp(−u²/(2r)) by the product cosh bound. The chosen projection costs a factor d. Integrating the minimum of 1 and this bound times d gives

    E[b²|A] ≤ 2r (ln(2d)+1).

At r=0 the left side vanishes. This proves tightness. Lower semicontinuity of the second moment gives the second converse with the stated constant.

## Achievability in units of d

Fix a component b, 0<r<1. Independently flip each sign of X to obtain W with E[W_i|X]=√r X_i. Its information is dΦ(r). Given W,Y select uniformly among rows for which W·(Yχ_z)/√d lies in a fixed bounded interval J of positive length about b/√r. If empty, select arbitrarily. Let p be the standard normal probability of J. Replace the selection probabilities temporarily by the indicators divided by dp. The resulting mean half-L1 error tends to zero. Indeed the relative count has mean tending to 1 and variance tending to zero. For every distinct pair of rows the two sums have a joint normal limit of independent standard coordinates by the bounded triangular array central limit theorem. Their common finite joint law follows from the d/2 equal and d/2 opposite signs. This proves the count claim also conditional on any W. At count zero the half-L1 replacement error is still one half the absolute normalization deficit.

Given X,Y and a row, the conditional mean of the sum used for selection is √r T_z and its variance is 1−r. The independent bounded summands give a uniform O_r(1/√d) absolute normal approximation to the interval probability by Berry–Esseen, including endpoint atoms. Averaging over W therefore replaces the weight times d by

    h_J(v) = Pr{√r v + √(1−r) G ∈ J}/p,    G standard normal, v=T_z.

Now average the absolute error over X,Y and sum over rows. For any fixed finite mixture the limit is one half the Gaussian integral of the absolute difference between v² and the mixture of h_J(v). The functions are bounded for fixed J and V² is uniformly integrable. By bivariate normal conditioning, φ(v)h_J(v) is the density from drawing a standard normal U conditional on U∈J and then N(√r U,1−r). As J shrinks this tends in L1 to the desired component density. A selector for the mixture can be revealed in L independently of X, so the price averages exactly.

For a general mixing law first apply the same Gaussian smoothing v↦√(1−ε)v+√ε G to both laws in the TV constraint. This changes P by o(1) in TV (its new density is φ(v)[ε+(1−ε)v²]), contracts TV between the smoothed laws and sends (b,r) to (√(1−ε)b,(1−ε)r). The price does not increase. Truncate shifts outside a large compact set at an arbitrarily small TV cost, then use continuity of normal densities in L1 away from zero variance to approximate by a finite mixture with 0<r<1. This includes replacing zero r by small positive r. Take successively more accurate fixed approximants as d increases, each after its own convergence threshold. This also handles an infimum approached only by a sequence of mixtures.

## Achievability in units of d/ln d

This step sharpens the independent Walsh review's noisy sign construction. For b≠0 and fixed 0<η<1 set

    w = √(2(1−η) ln d / d),    ρ = b/(w√d).

At sufficiently large d use independent flips with correlation ρ, allowing negative correlation. Send W as above. Write H_w(u)=∏(1+w u_i) and cap it at C=d^(1−η/2). Sample a row with weight min(C,H_w(W Y χ_z)), normalized over rows.

For uniform signs U, E H_w(U)=1 and E[H_w(U) 1{H_w(U)>C}]=o(1). Indeed under the H_w tilt the coordinates have mean w. The log weight has mean dw²/2+O(dw⁴) and variance O(dw²). Its distance in mean below ln C grows as (η/2)ln d, so Chebyshev suffices. Each capped weight has second moment ≤C. For distinct rows their cross moment is bounded by the uncapped value (1−w⁴)^(d/2)≤1, obtained by averaging over Y for fixed W. Thus the mean over rows tends to 1 in L2. Removing the normalization and cap together costs o(1) in mean half-L1.

Conditional on X,Y, flip averaging then gives exactly H_{b/√d}(X Y χ_z)/d for the unnormalized probabilities. Under uniform signs its numerator converges jointly with V to exp(bG−b²/2), with second moment ≤exp(b²). This is the density ratio of N(b,1) against φ. The same uniform integrability argument gives limiting mean TV for any fixed finite mixture. The price satisfies

    d Φ(ρ²) ln d/d → b²/(4(1−η) ln 2).

Use uniform output at b=0. Approximate any finite second-moment mixture by finite mixtures in TV of the output and in second moment, then let η decrease to zero diagonally. This proves the second achievability statement.

## Locating the change of scale

For a≥0 compare P with the equal mixture of unit variance Gaussians shifted by ±a. For a>0 its density relative to φ is e^(−a²/2)cosh(av). The region where P wins is exactly ℓ<|v|<u. The log ratio 2 ln v+a²/2−ln cosh(av) on v>0 is strictly concave, tends to −∞ at each end and takes a positive value by normalization. The roots are simple and vary smoothly. The TV function is continuous, tends to 1 as a→∞ and has an interior minimum. At a=0 the winning set is |v|>1. Expanding the symmetric density in L1 gives first variation in a² equal to (v²−1)φ(v)/2. Differentiating the L1 norm at zero is valid since the zero set of the difference is null. The derivative in a² is strictly negative.

At any interior minimum the boundary terms cancel. The derivative of the shift's probability of the **fixed** winning annulus must vanish, i.e.

    φ(ℓ−a)−φ(ℓ+a) = φ(u−a)−φ(u+a).

For a variable positive shift b the derivative has sign of φ(ℓ)sinh(ℓb)−φ(u)sinh(ub). The ratio sinh(ub)/sinh(ℓb) is strictly increasing since x coth x increases on x>0. Thus this annulus has a unique maximum at |b|=a among all shifts. It witnesses the same lower bound against every mixture. This proves global optimality, uniqueness of the positive optimal magnitude, and the second price at the boundary. Denote this TV by δ★. The characterization is exact. The accompanying bisection is a numerical evaluation.

The overlap of equal-mean normals with standard deviations σ≤1 and 1 is at least σ, by integrating the common lower density φ((v−b)/σ). At σ=0 use the trivial bound. Consequently TV(M(b,r),M(b,0))≤1−√(1−r)≤r. The same witness gives R(δ)≥(δ★−δ)/(2 ln 2) for δ<δ★. At δ=0 any positive mass on r<1 gives a mixture with probability at least a positive multiple of ε on [−ε,ε] for sufficiently small ε, by restricting to bounded b and r bounded away from 1. P gives only O(ε³). This proves R(0)=1. Similarly S(δ)>0 for δ<2φ(1), since a sequence of shifts tending to zero in mean square gives densities approaching φ in L1, and TV(P,φ)=2φ(1).

## Resource meaning and caveats

The limiting prices are about information under a precise prior. Sampling an exponentially large table or finding acceptable rows can consume enormous space and time. A separate finite construction in the review achieves TV below .30 for n≥32 with at most 12d/n bits of mutual information and with a shared-randomness implementation of expected length at most 1+24d/n+2 log₂(d+1). Its shell code can be capped with 1/32 additional error. In conjunction with the converse this also settles the **order** of the shared-randomness classical worst message length at mean TV 1/3. The second price alone would not give this storage or message upper bound. It is possible to use rare events and shared resources while saving average information.

This experiment concerns one classical causal interface, independent choices, uniform tables, a single Walsh block and mean conditional TV. No claim is made about coherent records, cost of generating these input families, interactive queries, arbitrary worst-case labels, all quantum measurements or the laws of a particular world. For a different accessible family see C and PROGRAM.md. For a concrete finite low-error certificate see A/stronger.py. These are paper arguments subject to review. No normal approximation or entropy claim here is certified by the Lean modules.
