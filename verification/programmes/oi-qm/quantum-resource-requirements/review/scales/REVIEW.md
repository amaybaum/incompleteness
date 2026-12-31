# Independent review of the Walsh information scales

**Verdict.** I find no blocking mathematical objection to the two variational price statements as quantified in WALSH.md, the change at \(\delta_\star\), or the finite example and shared-list code in BOUNDARY.md. The decisive qualifications are the independent late setting, one classical screening record, unrestricted decoder resources, and mean TV of the output conditional on the two labels. The reported coefficient at the transition is an asymptotic information price under a limsup error constraint. It does not by itself bound the size of an ordinary storage device.

The small-scale price at \(1/3\) admits a useful independent check. I get \(0.252204784682064\ldots\) bits per unit \(d/\ln d\), equivalently \(0.363854592149283\ldots\) per \(d/n\), by a supporting-line argument below. This is stronger than the order claim printed for that error. At the opposite extreme, the finite construction with small mean error has some label pair at \(n=32\) with TV exceeding \(0.99998\). This illustrates a real limitation of any unqualified operational interpretation.

## Scope and provenance

I checked the supplied packet for author revision 8d31b460964a7bbb4d303bd6a47b339d1fb2801d. The h4.sha256 manifest has SHA256 7188c8ba91464aac6d7371dbebcc5bb75d3eef887e2c76cc1af6e89b09c5cbfc and all three entries passed verification. The separate BOUNDARY.md has SHA256 b2e70453de740e8345edaf3e1e0d6ef3ed4cc66fdb1a6fd77fa66ae2d933d4bf. These checks establish correspondence with the supplied identifiers. No repository was inspected.

I read WALSH.md and BOUNDARY.md in full. In A/FIRST.md my detailed audit covers the cut, refinement, information inequalities and cube lemma on which the Walsh synthesis depends. I inspected the author's threshold.py after independently writing and running certify_scales.py. I did not run the author's code or verify the other cited scripts, the unrelated exact state-exclusion proof, product experiments, unpublished alternatives, or formalization. I have not performed a literature or priority search.

My bare derivation, sealed before opening any scientific packet in this role, predicted the two orders, the same minimizing pair of shifted normals and the two candidate prices. The brief identified the task and the later logistical notice gave packet names and hashes. No numerical target was supplied before that seal. My independent numerical implementation later used the printed claims as comparison targets. Agreement with the bare note is a consistency check, with substantial overlap in the norm and concentration arguments. This review is internal and is not a second external source.

## 1. Quantifiers and lower bound

For each \(d=2^n\), the target conditional probabilities are \(T_z^2/d\), \(T_z=\sum_i X_iY_i\chi_z(i)/\sqrt d\). The two independent uniform sign strings each have length \(d\). The simulation law factors through \(P(L\mid X)\) and \(P(Z\mid L,Y)\), with \(Y\) independent of \((X,L)\). Its error is the prior average after taking the TV of the conditional output distributions. The label average cannot be moved inside the absolute value. The error is also the TV of joint laws retaining both labels. For any further statistic of labels and outcome, TV can only decrease. In particular the statistic \(T=T_Z\) is allowed even when the receiver cannot calculate it.

The paper claims lower bounds on the liminf of normalized information \(I(X;L)\) for every protocol sequence with limsup error at most \(\delta\), and matching sequences in limsup for finite prices. These are coherent quantifiers. They do not require a protocol to hit exactly \(\delta\) at each finite size. If a purportedly cheaper sequence oscillates in cost, apply the converse on its cheaper subsequence, then a further subsequence of the parameter laws. This prevents evasion by alternating expensive and cheap scales. If the second variational problem is infeasible, any finite liminf of the second price would give the contradictory parameter limit.

### Screening and refinement

Let \(s=Y\chi_Z\). Conditional on the original record, \(s\) is independent of \(X\). Regardless of the decoder, the density of \(s\) relative to the uniform sign cube is at most \(d\), since the \(d\) possible responses give at most \(d\) possible values of \(Y\) for a fixed \(s\). The refinement \(A\) retains \(L\) and is a function of \(X,L\) and independently generated auxiliary randomness. Therefore \(P(s\mid X,A)=P(s\mid L)=P(s\mid A)\). This step would be false for a refinement that used the actually selected row. None does.

Given a posterior, choose a unit direction of its largest covariance eigenvalue \(\lambda\). Record the floor of the projection. It has at most \(2\sqrt d+2\) values, and its direction is determined by the current posterior, with measurable tie-breaking available in finite dimension. After binning, the variance along that direction is at most \(1/4\) in every bin. The drop in trace **in expectation** is at least \(\lambda-1/4\) by total covariance. No claim of pointwise monotonicity is needed. Sum over the first \(k\) steps and average at the independent uniform pre-step index. This gives \(\mathbb E\lambda\le d/k+1/4\). The added information is bounded by \(k\log_2(2\sqrt d+2)\), small even compared to \(d/\ln d\) at \(k=\lfloor\sqrt d\rfloor\). There is no index charge since that index is independent before the extra bins are disclosed.

For \(\mu=\mathbb E[X\mid A]\), \(r=\|\mu\|^2/d\), the function \(\Phi(r)=1-h_2((1+\sqrt r)/2)\) has positive series coefficients \(1/[(2j-1)2j\ln2]\) on \(r^j\), summing to one. Conditional entropy subadditivity followed by convexity yields
\[
 \frac{\mathbb E r}{2\ln2}\le\mathbb E\Phi(r)\le\frac{I(X;A)}d.
\]
This step allows highly correlated posteriors. The iid assumption applies to the prior.

### Selector, characteristic functions and escape

At fixed real \(t\) and fixed posterior, set
\(F(y)=\mathbb E[\exp(it(X-\mu)\cdot y/\sqrt d)\mid A]\).
For either real component a directional derivative along any unit vector is at most \(|t|\sqrt{\lambda/d}\) in magnitude. Each coordinate second derivative is at most \(t^2/d\) since \( \mathbb E[(X_i-\mu_i)^2\mid A]\le1\). Taylor expansion across cube edges bounds the norm of the vector of one-bit differences by \(B=2|t|\sqrt{\lambda/d}+2t^2/\sqrt d\).

I checked the constants in the cube argument. On a uniform pair, \({\rm Ent}(e^w)\le {\rm Cov}(e^w,w)\) by Jensen. The latter is at most the squared difference of the values of \(w\) times the pair mean of \(e^w\), divided by four, using the trapezoid bound for the convex exponential. Tensorization gives \({\rm Ent}(e^{af})\le a^2 B^2\mathbb E e^{af}/4\). Integrating the differential inequality for \(\ln\mathbb E e^{af}\) gives the centered exponential bound, also for \(-f\). Multiplying the two-sided bound by \(d\) for the selected law and optimizing the exponential parameter gives expected absolute deviation at most \(B\sqrt{\ln(2d)}\). The sum over two real components and Jensen over \(\lambda\) give the displayed factor four in WALSH.md.

The uniform mean is the posterior expectation of a product of cosines. For fixed \(t\) all arguments are uniformly small eventually, so the log-cosine error summed over coordinates is \(O_t(d^{-1})\). The squared residual norm divided by \(d\) has mean \(1-r\) and variance at most \(4\lambda r/d\). This proves the mean absolute approximation by \(\exp(-t^2(1-r)/2)\), including at \(r=1\). Multiplying by the unit phase of \(b=\mu\cdot s/\sqrt d\) preserves the bound. This proves convergence of the *difference* of expectations against each smooth compact test by Fourier inversion. It does not establish TV convergence of discrete laws to densities, which would be false.

Under the target, \(T\) is a normalized uniform sign sum tilted by its square. Its weak limit is \(P(v)=v^2\varphi(v)\), with uniform integrability from fourth moments at most three. Against \(0\le f\le1\) smooth and compactly supported, the ideal minus simulated expectation is at most the mean TV. On compactifying shifts, test expectations of \(M(b,r)=N(b,1-r)\) extend continuously by zero at either infinity, uniformly in \(r\), with point masses allowed at \(r=1\). Escaped mass gives a subprobability. Moving that mass to \(M(0,0)\) decreases every such one-sided deficit and costs zero. For the resulting two probabilities, one-sided deficits against this test class suffice by regularity. This explains why the argument survives escape even though the observed error need not vanish.

On a subsequence of bounded cost in units \(d/\ln d\), \(\mathbb E r\to0\). At fixed \(A\) the uniform projection has two-sided subgaussian tails with variance parameter \(r\), and selection can multiply probabilities by at most \(d\). Integrating the tail of \(b^2\), split at \(2r\ln(2d)\), yields
\[
 \mathbb E[b^2\mid A]\le 2r(\ln(2d)+1).
\]
This forces tightness of the shifts. Lower semicontinuity of their second moment gives the factor \(1/(4\ln2)\) in the second price. No uniform integrability of that moment is required.

## 2. Upper constructions

**Linear scale.** Flip each sign independently with correlation \(\sqrt r\). The resulting table \(W\) carries \(d\Phi(r)\) bits and has unconditional entropy \(d\). For fixed \(0<r<1\) and a fixed bounded interval \(J\) of positive Gaussian mass \(p\), the fraction of qualifying Walsh rows tends to \(p\) in mean square. Conditional on any \(W\), the uniform independent \(Y\) makes the summands fair signs. Distinct rows have \(d/2\) agreeing and \(d/2\) disagreeing entries. Their two normalized sums are rotations of two independent normalized half-sums, giving independent Gaussian limits. Only a second-moment count is needed. If the count is \(N_J\), the half-L1 change to indicators divided by \(dp\) is \(|1-N_J/(dp)|/2\), including count zero. Those intermediate weights are not probabilities.

Given the two labels and a row, the sum involving \(W\) has mean \(\sqrt r T_z\), variance \(1-r\) and independent bounded contributions. The Berry–Esseen error for interval membership is \(O_r(d^{-1/2})\) uniformly in the labels, also for included endpoints by left limits of the CDF. Dividing by fixed \(p>0\) is safe. After averaging over flips, the full mean TV converges to the Gaussian integral stated in WALSH.md. For finite mixtures one must combine the density ratios inside that absolute value. Conditional Gaussian regression and shrinking \(J\) then give the desired component. Shrinking the interval before establishing uniformity in its mass would require further estimates. The paper's diagonal order is sufficient.

For arbitrary mixtures the Gaussian smoothing in the paper sends a component to \(M(\sqrt{1-\varepsilon}\, b,(1-\varepsilon)r)\). The smoothed target is \(\varphi(v)[\varepsilon+(1-\varepsilon)v^2]\) by the same regression formula. Smoothing contracts TV, and \(\Phi\) does not increase. Truncate the shift tails and discretize the remaining compact parameter set away from zero variance. Moving an atom at \(r=0\) to small positive \(r\) incurs arbitrarily small extra price. The resulting successive finite approximations justify the limsup statement, including unattained infima.

**Smaller scale.** For the unsymmetrized tilt \(H_w(u)=\prod_i(1+w u_i)\), the tilted law makes the signs independent with mean \(w\). Its log-likelihood mean is
\(d[\tfrac12\ln(1-w^2)+w\,{\rm atanh}(w)]\) and its variance is \(d(1-w^2){\rm atanh}^2(w)\). With the stated \(w\) and cap \(C\), the mean lies below \(\ln C\) by order \(\eta\ln d\), while variance is \(O(\ln d)\) at fixed \(\eta>0\). Thus the lost mean \(\tau=\mathbb E(H_w-C)_+\) tends to zero. For the mean capped row weight \(D_c\), the diagonal bound \(C\) and distinct-row product bound one give \(\mathbb E(D_c-1)^2\le C/d+2\tau\). This checks the cap and normalization even with strong dependence among rows. Uncapped second moments alone would lose the sharp constant.

Removing normalization and the cap before averaging over private flips costs \(o(1)\) in mean half-L1, also after averaging by convexity. The remaining product becomes \(H_{b/\sqrt d}(XY\chi_z)\) exactly. Log expansion as a function of the uniform normalized sign sum gives joint convergence to the exponential shift likelihood and the standard normal variable. Second moment at most \(e^{b^2}\) supplies uniform integrability for any fixed finite mixture. The cost tends to \(b^2/[4(1-\eta)\ln2]\) in units \(d/\ln d\). Approximation of finite-second-moment shift laws, followed by \(\eta\downarrow0\) diagonally, proves the claimed second achievability. It is essential that the private flip seed need not be made available at decoding. Revealing that seed and \(W\) would reconstruct the entire input.

## 3. Threshold and an independent check of the second price

Write \(Q_a=\tfrac12(N(a,1)+N(-a,1))\), \(D(a)={\rm TV}(P,Q_a)\). The winning region of \(P\) at \(a>0\) is the annulus \(A_a=\{\ell<|v|<u\}\). The log-density ratio \(2\ln v+a^2/2-\ln\cosh(av)\) on \(v>0\) is strictly concave with both end limits negative infinite. At \(v=1\) it is positive since \(\ln\cosh(a)<a^2/2\). Thus \(0<\ell<1<u\), with simple roots. For this *fixed* annulus, the derivative of its probability under \(N(b,1)\) is
\[
 2e^{-b^2/2}\big[\varphi(\ell)\sinh(\ell b)-\varphi(u)\sinh(ub)\big].
\]
The ratio of the second positive term to the first is strictly increasing for \(b>0\) by monotonicity of \(x\coth x\). The derivative of \(D\) at \(a\) is minus that probability derivative at \(b=a\), since densities agree at the moving boundaries. The paper's negative first variation at zero in \(a^2\) is valid by differentiability in \(L^1\) there and a zero set of measure zero for the density difference. Also \(D(a)\to1\) at infinity.

Any positive stationary point therefore gives the unique positive magnitude maximizing its annulus probability. That annulus witnesses a lower bound \(D(a)\) against *every* mixture of unit-variance shifts. Equality requires all shift magnitudes to be \(a\). Thus a stationary point is globally optimal, and a second distinct positive stationary point is impossible. In particular \(D\) decreases strictly up to \(a_\star\) and increases thereafter. This verifies the argument for \(\delta_\star\) and the endpoint value of \(S\).

For the linear-price claims, replacing variance \(1-r\) by 1 at a fixed shift changes TV by at most \(1-\sqrt{1-r}\le r\), since the narrower unnormalized bell of height \(\varphi(0)\) lies below both densities and integrates to \(\sqrt{1-r}\). At variance zero use the trivial bound one. Hence \(R(\delta)\ge(\delta_\star-\delta)/(2\ln2)\) below the transition. Equality of a mixture with \(P\) at error zero forces \(r=1\) almost surely. Otherwise some positive mass occurs with shifts bounded and variance bounded below, giving at least constant times \(\varepsilon\) probability in \([-\varepsilon,\varepsilon]\), versus order \(\varepsilon^3\) for \(P\). The cost one per sign is attainable, even exactly at finite size with \(d-1\) bits by removing a global sign. For vanishing mean error the conclusion \(I(X;L)/d\to1\) follows since information cannot exceed \(d\).

### Additional argument for the entire second price

This is my own cross-check, outside the stated numerical claims. For \(\delta_\star<\delta<2\varphi(1)\), take \(a\in(0,a_\star)\) with \(D(a)=\delta\). Retain \(A_a\) and put \(H(s)=\Pr\{N(\sqrt s,1)\in A_a\}\) for \(s\ge0\). On the increasing branch,
\[
 H'(s)=
 \varphi(\ell)e^{-s/2}\frac{\sinh(\ell\sqrt s)}{\sqrt s}
 \left[1-\frac{\varphi(u)\sinh(u\sqrt s)}
                  {\varphi(\ell)\sinh(\ell\sqrt s)}\right].
\]
Here \(H'(a^2)>0\) because \(D'(a)<0\). The bracket decreases strictly through zero. The positive factor preceding it also decreases. With \(z=\ell\sqrt s\), the logarithmic derivative of that factor is \(-1/2+(z\coth z-1)/(2s)<0\) since \(z\coth z-1<z^2\) and \(\ell<1\). The latter inequality follows by differentiating \((1+z^2)\sinh z-z\cosh z\), which vanishes at zero and has strictly positive derivative for \(z>0\).

Thus the tangent at \(s=a^2\) majorizes \(H\) on the whole half-line. Before its maximum \(H\) is concave, and afterwards \(H\) decreases while that tangent increases. Any feasible shift mixture must satisfy \(\int H(b^2)\,d\nu\ge P(A_a)-\delta=H(a^2)\). If its second moment is finite, the tangent implies \(\int b^2\,d\nu\ge a^2\). The symmetric pair attains it. This yields
\[
 S(\delta)=a^2/(4\ln2),\qquad D(a)=\delta,\quad 0\le a\le a_\star
\]
through the closed interval, by the endpoint arguments. Below \(\delta_\star\) the infimum is empty. At or above \(2\varphi(1)\) zero shift suffices. This proof dispenses with numerical optimization over unrestricted mixtures at \(1/3\).

### Independent numerical certification

My implementation in certify_scales.py first searches for rational candidates using a three-variable Newton iteration on the two crossing equations and the stationary equation. It then certifies signs with rational enclosures independent of the accuracy of that iteration. For the second check it brackets the target \(1/3\) directly on the decreasing branch.

For the exponential at a nonpositive argument, even and odd Taylor partial sums bound the value by the signed integral remainder. Integrating the same pointwise bounds gives a Gaussian primitive. The program rounds positive terms outwards at scale \(10^{90}\). It encloses \(\pi\) with the alternating arctangent series in \(16\arctan(1/5)-4\arctan(1/239)\), uses integer square roots for the normalizing constant and a geometric tail for \(\ln2=2\,{\rm atanh}(1/3)\). At each rational shift endpoint it verifies both density root brackets of radius \(10^{-32}\). Each boundary derivative term varies by at most twice that radius since \(|t|e^{-t^2/2}\le1\). The TV integral uses the primitive of \(t^2 e^{-t^2/2}\) obtained by one integration by parts. Crossing uncertainty changes it by at most eight such radii. TV is Lipschitz with constant at most one in the shift by integrating the translation derivative of a normal. This supplies the final enclosure for the minimum. The displayed outputs are rounded outward. They are arithmetic checks under the mathematical sign arguments, not machine-checked proofs of those arguments.

| Quantity | Independently obtained value, rounded |
|---|---:|
| Uniform-output limiting TV | 0.483941449038287 |
| Optimal positive shift | 1.487055787261542 |
| Transition TV | 0.179747107501197 |
| \(S(\delta_\star)\) | 0.797570478697490 |
| Smaller positive shift at TV \(1/3\) | 0.836217759739892 |
| \(S(1/3)\) | 0.252204784682064 |

The signs of \(D'\) at the two optimal-shift brackets were strictly negative and positive, with magnitudes approximately \(8.94\times10^{-24}\). At the \(1/3\) bracket the two TV values straddled \(1/3\) and both slopes were negative. The independent result agrees with the author's printed decimals. The author's bisection and finite grid are appropriately described as numerical controls. The all-shifts statement relies on the derivative proof.

## 4. Finite example and shell code

BOUNDARY.md uses a *symmetric* product likelihood, whereas WALSH.md uses a one-sided product in its asymptotic proof. These are consistent after averaging equal and opposite shifts. For \(\rho^2=12/n\), \(w^2=n/(8d)\), \(u=w\rho\) the stated information is \(d\Phi(\rho^2)\le12d/n\), by convexity below the chord from zero to one. Unconditional table entropy remains \(d\).

I expanded all four products in the symmetric second moment and in the distinct-row cross moment. The former is \(((1+w^2)^d+(1-w^2)^d)/2\), the latter \((1-w^4)^{d/2}\). Conditional on any \(W\) the latter still holds by uniform \(Y\). Thus the mean weight \(D\) has variance at most \(e^{n/8}/d\le2^{-3n/4}\). Removing that normalization costs mean half-L1 at most \(2^{-3n/8}/2\). Averaging the unnormalized product over independent flips gives the symmetric \(H_u\) exactly.

For one uniform sign row with normalized sum \(V\), \(\mathbb E V^4=3-2/d\) and \(\mathbb E V^2 H_u=1+(d-1)u^2\), the latter by pair correlations under either sign of the tilt. Using \(du^2=3/2\) leaves \(\mathbb E(H_u-V^2)^2\le\cosh(3/2)-2+1/d\). I obtain a uniform upper bound \(0.296942561298247\) for \(n\ge32\) with an outward rational bound on \(\cosh(3/2)\), or \(0.297191085960729\) using the looser 2.353. The latter plus \(1/32\) is below \(0.328442<1/3\). This is an analytic bound using monotonicity of the residual terms, not a simulation at dimension \(2^{32}\).

### Coding and charging

With a public iid list, conditional on \(X,K\) each candidate hits the matching shell with probability \(p_K=2^{-d}\binom dK>0\). The first successful index \(J\) is geometric, and the selected word is uniform in that shell by symmetry. Mixing \(K\) with the specified binomial law gives exactly the product flips. In particular one never has to send \(K\) for the receiver to find the word at a specified index. Conditional on the public list alone the flips need not be iid. The decoder's law is evaluated after averaging all permitted random seeds, as required by the paper.

The positive-integer code has length \(1+2\lfloor\log_2 J\rfloor\). The initial zeros determine how many bits follow the first one, which proves prefix freedom. Conditional Jensen on \(K,X\), averaging over lists, gives expected length at most \(1+2\mathbb E[-\log_2 p_K]\). Counting the conditional entropy of the selected word by its shell gives
\[
 \mathbb E[-\log_2 p_K]=d-\mathbb E\log_2\binom dK
 =H(K)+d\Phi(\rho^2).
\]
Since \(H(K)\le\log_2(d+1)\), the claimed expectation follows. With shared list \(R\), the cut cost is \(I(X;R,J)=I(X;J\mid R)\le H(J\mid R)\le\mathbb E\,{\rm length}\). The \(12d/n\) information guarantee for the raw noisy table should not be assigned directly to this different implementation.

At cap \(B\) only \(2^{\lfloor(B+1)/2\rfloor}-1\) candidates need be generated. On exhaustion, send the flag and padding, and use the fallback on that same trial. Coupling to the original process bounds the extra TV by the overflow probability, at most \(1/32\) by Markov. Discarding overflows and reporting conditional success would instead bias the shell distribution. The public list can be extraordinarily large. At \(n=32\) the prescribed cap alone exceeds the trivial cost of sending all \(d\) signs. The paper's fixed-length statement is correctly an order claim.

### Worst-label stress test

The small prior-mean error does not imply even a modest guarantee at every label. At \(n=32\) fix \(y\) all positive. There exists \(x\) for which \(244\le T_0\le268\) and all other \(|T_z|\le12\). Draw signs independently with mean \(d^{-1/4}\). Then the normalized row means are \(256\) and zero. Hoeffding and a union bound put all deviations within 12 except with probability at most \(2d e^{-72}<2^{-39}\), proving existence.

Conditional on this pair, the normalized noisy sums \(U_z\) similarly differ from \(\rho T_z\) by at most 12 simultaneously except with probability \(2^{-39}\). Since \(3/5<\rho<1\), \(U_0-\max_{z\ne0}|U_z|\ge256\rho-24(\rho+1)>100\). The decoder weights are proportional to \(\cosh(\beta U_z)\) with \(\beta=\sqrt d\,{\rm atanh}(w)\ge2\). It therefore reports zero with probability at least \(1-2^{-39}-2d e^{-200}\), while the ideal probability is at most \(268^2/d\). The TV exceeds \(0.99998\). The cap cannot reduce this by more than \(1/32\), since its overflow probability is independent of the label pair. This is a counterexample only to extending the finite *construction* to a worst-label guarantee. It does not refute the paper, which excludes that interpretation.

## 5. Two extra checks on communication costs

These are supplementary derivations from the public-shell idea. Neither is needed to repair the printed arguments.

**Information of the public-list implementation.** A separate entropy calculation actually recovers the \(12d/n\) bound for this implementation too. Since \((R,K)\) is independent of \(X\),
\[
 I(X;R,J)\le I(X;R,K,J)\le H(J\mid K)
 \le H(K)+d\Phi(\rho^2)+\log_2 e.
\]
The last step uses the geometric entropy formula \(-\log_2 p-((1-p)/p)\log_2(1-p)\le-\log_2 p+\log_2 e\) and the shell identity. For \(r=\rho^2\le3/8\), the first coefficient of \(\Phi\) is \(1/(2\ln2)<3/4\). Bounding all higher powers by \(r^2\) gives \(\Phi(r)\le27r/32\). The slack \(5dr/32=15d/(8n)\) exceeds \(n+3\) for \(n\ge32\), as is seen at 32 and by monotonicity of \(2^n/(n(n+3))\). It therefore covers the extra entropy terms. Capping and replacing the too-long index with a flag are postprocessing. This reasoning uses the shell protocol itself, separately from the cost of the noisy table.

**Leading coefficient for fixed length with free shared coins.** For the smaller-scale price and the same limsup error promise, one can also match the displayed leading information coefficient in worst message length. For \(\delta_\star\le\delta<2\varphi(1)\) use the optimal pair of shifts \(\pm a\) proved above, choosing the sign by a public coin. At fixed \(\eta>0\), the two correlations \(\rho\) in the capped tilt have equal modulus \(a/\sqrt{2(1-\eta)\ln d}\), tending to zero. Use the independent public shell list with only \(2^{B_d}\) entries, where
\[
 B_d=\left\lceil d\Phi(\rho^2)+d^{3/4}\right\rceil .
\]
Send a fixed-length index. Use the first entry on exhaustion. The coupling error is at most the exhaustion probability. To see it tends to zero, let \(q=(1+\rho)/2\). With probability tending to one, \(|K/d-q|\le d^{-1/3}\) by Chebyshev. For every \(k\),
\[
 -\log_2 p_k\le d[1-h_2(k/d)]+\log_2(d+1),
\]
because \(k\) is a mode for \({\rm Bin}(d,k/d)\) and hence has mass at least \(1/(d+1)\). On the high-probability event the entropy derivative is bounded in a fixed neighborhood of \(1/2\), so \(-\log_2 p_K\le d\Phi(\rho^2)+O(d^{2/3})\). The chance of no match there is at most \(\exp(-2^{B_d}p_K)\to0\) uniformly. The additional \(d^{3/4}\) bits are negligible in units of \(d/\ln d\). Let \(\eta\) decrease diagonally. The converse applies to the whole public seed and message by \(I(X;R,M)\le H(M\mid R)\le B_d\). This yields the coefficient for a limsup error constraint. At \(1/3\) an eventual hard error ceiling can also be obtained by first using a slightly smaller target error, then approaching \(1/3\) diagonally. Such a change of target cannot simply be used at \(\delta_\star\). The storage and time for the shared list remain unpriced.

## 6. Recommended clarifications and limits

* Keep the words “limsup error” beside the boundary coefficient if summarizing the result. Without a rate of convergence the original diagonal construction does not itself ensure an eventual hard finite ceiling exactly at \(\delta_\star\). No finite-size threshold guarantee is needed for the stated theorem. The explicit \(1/3\) construction has strict slack.
* Distinguish a free independent public list from the actual table held in memory and from the cost of setting up the experiment. The sign choices themselves require \(d\) entries at each end. The price concerns a sufficient classical interface. It gives no automatic clock speed, finite number of hidden sites, irreversibility, or consumption of thermodynamic work. It does not show that polynomial-size controllers can force the same exponential scaling in \(n\).
* Keep the intervention and scoring assumptions attached to every use. A single backward request for \(Y\) allows the sender to sample the answer and send only \(n\) bits forward. If only the unlabelled output is tested, the uniform decoder is exact. If successes alone are scored after a selective abort, an encoder can guess \(Y\) and accept a tiny fraction. Mapping failures to fixed valid indices before applying the bound is safe by contraction, and it does not license conditioning failures away. A global sign change of \(X\) is operationally invisible, affecting exact bit accounting by one bit. Shared coins must be averaged as specified in the joint law with labels retained.
* Distinguish the finite code's observable failure from the unnormalized intermediate vector's mass deficit. The former is handled by coupling. The latter is an algebraic half-L1 bound. The intermediate vector cannot be used as an unqualified TV distance between probability laws.

The two successful independent scripts and their outputs are retained. The threshold script certifies scalar signs by rational enclosures under the stated analytical identities. The finite script exhausts all relative sign labels and noise strings at \(d=2,4,8\) with synthetic rational parameters \(w=1/4,\rho=1/2\), checks exact diagonal, cross and mixed moments, and compares normalized TV with the triangle bound. It checks the shell laws for every input and output string at those sizes, the first 256 prefix words, and the overflow law at six caps. In those tests conditional success biased the shell distribution, as expected. These small parameters are controls for identities, not instances of the \(n\ge32\) claim. The universal numerical bounds use rational series tails and inequalities, not empirical extrapolation. Neither executable tests asymptotic concentration, every possible protocol, physical realizability or efficiency. No external scientific evidence was used.

**Confidence.** High for the paper's stated variational and finite mathematical claims. The additional supporting-line and coding results above have explicit arguments and should receive their own check before reuse. Extrapolation to an unobserved physical causal interface would require evidence for that interface, its accessible labels, the absence of bypasses and the error metric. There is no blocking objection in the assigned scope.
