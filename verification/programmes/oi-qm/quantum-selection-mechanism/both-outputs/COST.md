# C · What two meters cost and what a surviving pair can reveal

I use half exchange for the angle $\pi/4$. Three conclusions are particularly useful.

* At half exchange with an unpolarized partner, two separately commandable sign meters with the prescribed marginal responses can be exactly protective. The smallest possible worst conditional TV distance from independence is **1/16**. Preserving the specified symmetric tensor raises the minimum to **1/8**. The coherent benchmark costs **1/4** in this measure. These are different assumptions about the physical resources.
* With that symmetry conservation, a bilinear joint meter and exact one-body calibration, positivity plus protection fix the first joint tensor for **any pure partner**. An explicit interval remains for a mixed partner. Two devices agreeing even on the whole first output for the chosen pure partner can still give different answers upon recontact.
* Two positive half contacts followed by **one sign on one port** distinguish three mechanisms in a finite, randomized test. A reset of the correlations conditional on the hidden direction leaks the choice of polygon. Dephasing before each contact spoils coherent transport while preserving polygon protection.

## 1. Operational quantities

Fix all independent preparation resources, in particular the partner k. The incident h has unit length. Each experiment, possibly an adaptive policy, has one common conditional law $P_h$ of its entire accessible transcript. This rules out dependence on the polygon label beyond h. It is a substantive restriction on memory, timing, seeds and the apparatus. Include those records whenever accessible. Define

$$
D(P)=\sup_{\mu,\nu} {\rm TV}\left(\int P_h\,d\mu,\int P_h\,d\nu\right),
\qquad
E(P)=\sup_h {\rm TV}(P^{XY}_h,P^X_h\otimes P^Y_h).
$$

Here TV is the supremum over events. The source laws are finite zero-mean distributions of unit tangents. Ordering and concatenating the weighted legs makes a closed polygon, with an arbitrary common rescaling. E concerns two specified readings at fixed commands. Independent choice of commands imposes no factorization. Independence after conditioning on deeper variables need not give $E=0$. D is an observed-law distinction. Estimating E or calibrating conditional slopes from hidden h usually needs additional access or a model. A receiver restricted to zero-mean inputs cannot infer those slopes from single marginal averages.

### Arbitrary records, biases and imperfect factorization

Suppose the reference marginal kernels $M_h,N_h$ are affine. Let $R,S$ denote their respective diameters over h in TV. For the product $Q_h=M_h\otimes N_h$,

$$
\boxed{RS/2 \ \le D(Q)\le\pi RS/4.}
$$

Both constants are sharp. For sign marginals with means $x_0+A\cdot h,y_0+B\cdot h$ the exact answer is $|A||B|/2$, independent of offsets. If the actual marginals stay within TV errors $r_X,r_Y$ of the references uniformly, then

$$
D(P)+2(E(P)+r_X+r_Y)\ \ge D(Q).
$$

Indeed the joint projection is within $E+r_X+r_Y$ of Q pointwise by the triangle inequality for products. Averaging preserves this bound, and discarding other records cannot increase TV.

**Proof and finite witnesses.** For signs with fixed first moments, the four cells are $(1+i x+j y+ij z)/4$ for $i,j=\pm1$, where z is the product moment. Polygon averaging fixes the first moments. Under independence, only $(A\cdot h)(B\cdot h)$ can vary after averaging. Its extreme values are $q_\pm=(A\cdot B\pm |A||B|)/2$, the extreme eigenvalues of the symmetric outer product. Segments along the two eigenvectors attain both. TV equals half the difference in product means. When A and B are collinear one witness is transverse. General records projected to event signs have maximal slope magnitudes R and S, since the diameter is the supremum of twice the event slope magnitude. Taking suprema proves the lower bound.

For the upper bound write $dM_h=(1+a(x)\cdot h)dM_0$, and similarly b for N. The three signed slopes are dominated by the central law by positivity on antipodal axes. Positivity on a countable dense set then gives $|a|,|b|\le1$ almost everywhere. $R=\sup_{|u|=1}\mathbb E |a\cdot u|$ and likewise S. Products of affine kernels average through the second moment matrix only. Every such matrix is a convex combination of segment matrices $uu^\top$, so the diameter is attained on two segments. The difference of two segment matrices has eigenvalues $\pm\sin\phi,0$ for their angle $\phi$. Therefore

$$
D(Q)=\tfrac12\max_{u\perp v}\mathbb E |a^\top(uu^\top-vv^\top)b|,
$$

where u,v are unit and the expectation uses $M_0\otimes N_0$. For plane projection $\Pi$ onto their span, first average over a, giving at most $R|\Pi b|$. The circle average of $|b\cdot r|$ over unit r in that plane equals $2|\Pi b|/\pi$, proving the bound. Uniform vectors a and b on the same circle under their central laws attain it, with $R=S=2/\pi$ and $D=1/\pi$. Four equally spaced directions per meter already give $R=S=1/\sqrt2$ and $D=\sqrt2/4$. Recording the randomly chosen meter direction matters.

## 2. Exact protection versus independence for two unbiased signs

Take $x=A\cdot h,\ y=B\cdot h$, $|A|,|B|\le1$, and define

$$
d=|A||B|,\quad L=|A+B|-1,\quad U=1-|A-B|,\quad q_\pm=(A\cdot B\pm d)/2 .
$$

For a leakage cap $D\le e$ on this pair, feasibility is equivalent to $L-U\le2e$. The smallest E is

$$
\boxed{\max\{0,(d-2e)/4,(L-q_- -2e)/2,(q_+-U-2e)/2\}.}
$$

This is a statement about arbitrary joint sign kernels for a fixed pair of settings. It does not guarantee that different settings can all be realized on one machine.

**Proof.** Positivity requires $|x+y|-1\le z(h)\le1-|x-y|$. Replacing z by its even part preserves the marginal means and positivity, and cannot increase E since $E=\sup|z-xy|/2$. Its range width is at most $2e$ by comparison on antipodal segments. Conversely for even z the supremum over those segments equals the diameter. A measurable kernel need not attain it. The maximum lower positivity bound is L and the minimum upper bound is U. Thus a band $[m-e,m+e]$ must have $m\in[L-e,U+e]$. The independent product $xy$ is always pointwise feasible. Clamping it into the band remains feasible wherever the two intervals intersect and achieves the least pointwise change. Project the midpoint $A\cdot B/2$ of the product range onto the allowed m interval. The worst change divided by two gives the displayed expression. All necessary extrema use at most four segments, along $A\pm B$ and the product eigenvectors, omitting degeneracies.

For sharp orthogonal readings even arbitrary coupling requires $D\ge\sqrt2-1$. For identical sharp readings, protection forces identical bits and $E=1/2$. With biases, exact protection of the two signs is equivalently feasibility of the four inequalities
$\lVert i A+j B+ij C\rVert\le 1+i x_0+j y_0+ij z_0$ for one $C,z_0$. These are precisely positivity of all cells for the affine product moment $z_0+C\cdot h$.

### One machine attaining the bound over all axes

For $k=0,\theta=\pi/4$, $A=a/2,\ B=b/2$ with unit commands a,b. The optimum $z=a\cdot b/8$ has $D=0,E=1/16$ for every fixed axis pair. Here is a local implementation after a common preparation, assuming the device can depend on h.

Draw an equiprobable sign s and independently a uniform t from the four signed directions of two orthonormal transverse axes perpendicular to h. Distribute vectors

$$
X=(1/2+s/\sqrt8)h+t/2,\qquad Y=(1/2-s/\sqrt8)h+t/2 .
$$

Both norms are below 1 since their largest square is $(1/2+1/\sqrt8)^2+1/4<1$. Their means are $h/2$ and $\mathbb E XY^\top=I/8$, since $\mathbb E tt^\top=(I-hh^\top)/2$. Local signs with means $a\cdot X,b\cdot Y$ use independent fresh coins given X,Y. Commands may be selected after separation. This is a common random preparation with conditional anticorrelation along h and positive transverse correlation. Exact cancellation removes the quadratic term.

Mix this implementation with ordinary conditional product readout of $h/2,h/2$, using product weight f. For the two terminal signs $D=f/8$ and $E=(1-f)/16$. Even choosing $b_i$ after seeing the first result i keeps worst leakage at $f/8$. For two polygon second moments differing by H, the adaptive cell difference is $f ij\,a^\top H b_i/16$ and $\lVert H\rVert\le1$. Equality already occurs for fixed commands. E here remains defined for fixed commands.

**Reuse failure.** $\mathbb E XX^\top=I/8+hh^\top/4$. Reading X twice without disturbance with fresh noise along a gives product mean $1/8+(a\cdot h)^2/4$ and $D=1/8$. Making X directly visible is also unsafe. A sufficient classical restriction is to replace each vector on first interrogation by a state generated solely from the local command and emitted sign. If these local commands are the only access to the carriers, later histories then reduce to the first local signs plus processing and fresh randomness. This restriction needs a physical mechanism, including treatment of discarded degrees of freedom.

**Conditional quantum implementation.** A different realization allows unrestricted subsequent quantum instruments. Write $\rho_h=(I+h\cdot\sigma)/2$, F for swap and $\Pi=(I+F)/2$. Mix the following channels on $\rho_h$ in weights $20,9,3$ over 32.

1. Route the input equiprobably to either port with $I/2$ on the other.
2. Use $(2/3)\Pi(\rho_h\otimes I)\Pi$. Projection gives complete positivity and tracing gives unit normalization. For a pure z input the output has weights $2/3,1/3$ on the aligned pair and symmetric one-excitation state. Rotation covariance gives both marginal vectors $2h/3$ and $T=I/3$.
3. Prepare $\Pi/3$, with zero vectors and $T=I/3$.

The mixture gives the same means and $T=I/8$. It is affine through every subsequent ordinary quantum instrument, including adaptive conditioning when unnormalized branch weights are retained. This uses extra preparation resources and changes the symmetric correlation. Its $1/16$ optimum refers to the two local signs only. It makes no claim about conditional independence of all ancillary outputs.

## 3. What conservation plus joint positivity would force

This section **adds** a single bilinear joint moment $a^\top T b$ for all axes, the specified conditional one-body responses u,v, and conservation of the symmetric part of $hk^\top$. These assumptions need justification independent of protection. Write
$p=\cos^2\theta,\ q=1-p,\ d=\sin 2\theta$, and
$T=\operatorname{sym}(hk^\top)-[w]_\times/2$, where $[w]_\times r=w\times r$.
The reference is
$w_0=(p-q)h\times k+d(h-k)$.

**Exact fixed-partner family.** With protection for every joint setting and $r=|k|$,

$$
w(h,k)=w_0(h,k)+\lambda h,\qquad
|d(1-r)+\lambda|\le |d|(1-r).
$$

Every value in the interval is attainable at the level of the two signs. In particular a pure partner leaves no freedom in the fresh-input tensor.

* At first setting $a=-h$, positivity for every b implies $\lVert v-T^\top h\rVert\le1-u\cdot h$. For the reference, $v-T_0^\top h=q(1-h\cdot k)h=(1-u\cdot h)h$. A change of skew part adds a perpendicular vector. Thus $w-w_0$ is parallel to h.
* Joint protection makes each tensor entry affine in h by the polygon criterion. An affine vector parallel to h everywhere has zero constant part by antipodes. A linear map sending every direction into itself is scalar, as testing basis sums shows.
* Take $h=n$ with $k=r n$, choosing any n for zero k. Now u,v point along n with coefficients $p+qr,q+pr$. Put $\omega=d(1-r)+\lambda$. At $t=a\cdot n$, minimizing the ++ cell over b gives the necessary inequality
$$
(1+(p+qr)t)^2\ \ge\ (q+pr+rt)^2+\omega^2(1-t^2)/4 .
$$
Divide the difference of the first two squares by $1-t^2$ and take $t\downarrow-1$. Its limit is $pq(1-r)^2$, which gives the claimed bound.
* For sufficiency write the partner as a mixture of n with weight r and zero with weight $1-r$. On n use the reference contact. On zero mix reference contacts of angles $\theta,-\theta$ in an arbitrary ratio. For the zero partner, both angle choices have the same pair of marginals. Its skew coefficient ranges from $-|d|$ to $|d|$, giving the requested means and tensors. Positivity of these constructions can be verified in the conditional two-qubit model by conjugation with $\cos\theta\,I-i\sin\theta\,F$. This uses no quantum argument for necessity.

If the whole tensor must separately be affine on the full ball of k as well, the two models agree at every pure k, fixing its extension to the interior. The problem with one fixed partner does not supply that extra premise.

At $k=0$ write $w=\omega h$. The worst E over axes is $\tfrac12\max\{pq,|\omega|/2\}$, half the operator norm of $-[\omega h]_\times/2-pq\,hh^\top$. At half exchange this proves the stated $1/8$ minimum with symmetry conservation, attained by fair routing, and $1/4$ for the coherent target. A closed two-qubit unitary with a maximally mixed second input would also preserve purity $1/2$ for unit h. The output purity $(1+p^2+q^2+\omega^2/2)/4$ then forces $|\omega|=|d|$. Protection alone never supplied this purity premise or the sign.

### Finite triangle tests and error tolerance

A stability argument avoids assuming the exact affine conclusion. Keep the bilinear representation, allow uniform Euclidean errors $\tau_u,\tau_v$ in vectors and operator error $\tau_S$ in the symmetric tensor. Write $\tau=\tau_u+\tau_v+\tau_S$ and $w-w_0=\lambda_h h+e_h$ with $e_h\perp h$. Applying the positivity argument on either port gives

$$
|e_h|/2\le \sqrt{2\min(p,q)(1-h\cdot k)\tau+\tau^2}
\le g=\sqrt{4\min(p,q)\tau+\tau^2}.
$$

Indeed the norm of the reference radial term plus the transverse change is bounded by its original length plus $\tau$. At pure $k=n,h=n$ the transverse error is at most $2\tau$. For any $a\perp n$, positivity $\lVert v+T^\top a\rVert\le1+u\cdot a$ now implies $\sqrt{1+\lambda_n^2/4}\le1+2\tau$, hence $|\lambda_n|\le4\sqrt{\tau+\tau^2}$.

For orthogonal unit l,m use the triangle with legs $l,m,-l-m$ and compare to the segment along $l+m$. Choose crossed unit settings satisfying $a\times b=(l-m)/\sqrt2$. The affine reference averages cancel. The radial difference in product means is
$(\lambda_l-\lambda_m)/(2\sqrt2(2+\sqrt2))$.
The residual error per averaged product is at most $\tau_S+g$. Thus a TV cap $\delta$ on this comparison implies
$|\lambda_l-\lambda_m|\le8(1+\sqrt2)(\delta+\tau_S+g)$.
Connecting any h to n through a common perpendicular needs at most two such comparisons. For a pure reference this gives

$$
|\lambda_h|\le4\sqrt{\tau+\tau^2}+16(1+\sqrt2)(\delta+\tau_S+g).
$$

These are conservative constants. This finite witness per queried direction assumes uniform calibrations and positivity at arbitrary settings. It does not certify unknown continuum behavior from a fixed finite grid.

## 4. Recontact probe with no access to the sampled h

Use a fresh pair per trial. A hidden fair choice within a segment gives $h=\pm n$. Randomly interleave $n=x$ and $n=z$, the two perpendicular laboratory axes. Use partner $k=z$. Send the **same pair** through angles $\alpha=\beta=\pi/4$ without an intermediate meter. Read one sign B along z from the second final port.

| Mechanism | Mean B for x | Mean B for z | Mean B overall | Mean of signed score |
|---|---:|---:|---:|---:|
| Coherent retained tensor | 0 | 0 | 0 | 0 |
| Dephase second input in z before each coherent contact | 1/2 | 1/2 | 1/2 | 0 |
| Replace by product of the two marginals given h between contacts | 1/4 | 1/2 | 3/8 | 1/8 |

The signed score is B times +1 for the z segment and −1 for x. The dephasing alternative agrees with the coherent device on the entire accessible first pair for this k, assuming no additional access to the dephasing apparatus. It removes the transverse correlations on the return pass. Other fresh partners could expose the dephaser. The reset requires access to conditional states or a hidden preparation mechanism. It is nonlinear on ensembles and cannot be performed by a channel given only the averaged density matrix. It is a foil for the independent-record hypothesis.

**Derivation.** Let $c_i=\cos(2\theta_i),s_i=\sin(2\theta_i)$ for the two angles and $t=(1+c_1c_2)/2$. Let $M=nn^\top$. The three segment-averaged final vectors on port two are respectively

$$
\cos^2(\alpha+\beta)k,\qquad t(k\cdot z)z,\qquad
t k-\tfrac14 s_1s_2(I-M)k .
$$

The coherent rotations compose. For dephasing, the first averaged input partner is its z projection. The averaged first skew is parallel to z, with tensor confined to the transverse plane. Dephasing the second input removes it before the second rotation. For reset, after the first pass $u+v=h+k$ and $u-v=c_1(h-k)+s_1 k\times h$. The recomputed skew is $u\times v$, averaging to $-s_1(I-M)k/2$. Substitute in the second rotation. The segment contrast survives in a single final marginal.

**Controls and statistics.** Use 16,384 trials, hence 32,768 positive contacts, 16,384 partner resets, the same number of terminal sign reads, and two fair source bits per trial for the segment and its hidden sign. No inverse, tomography, intermediate access or postselection. Use an independent fair label each time, blind the receiver to it until scoring, and prevent label-dependent routing or timing. The dephasing model has a fixed z axis. Assume both actual angles within 0.02 radians of target and the actual segment axis, partner vector and terminal axis each within 0.01 in Euclidean norm of target. The segment remains equiprobably antipodal conditional on controls. The label is fair given the pretrial history, and the hidden sign is fair given that history, the current arm and **all** its controls jointly. Separate checks on individual controls would be insufficient. Allow a further conditional detector mean error of 0.01. These bounds may hold conditional on prior trials without assuming independent trials.

For coherent transport the angular error in the mean is at most $4(0.02)^2$. For dephasing the coefficient t shifts by at most $2(0.02)^2$. For reset the two coefficients shift in total by at most $3(0.02)^2$. At ideal angles the latter two vector maps have norm at most $1/2$. Axis and partner errors therefore add at most 0.01, with another 0.0025 for the reset segment projector since $\|nn^\top-n_0n_0^\top\|\le|n-n_0|$. Total mean bias per arm is below 0.025, including the detector.

Each bounded score in $[-1,1]$ differs in empirical mean from its average conditional expectation by at most 0.03 except with combined probability at most
$4\exp(-16384(0.03)^2/2)<0.0026$
by the conditional Hoeffding bound. The two score coordinates lie within 0.055 of the table under the respective model. These boxes are disjoint. Report no match outside them. With trial dependence, let $m_{i,+},m_{i,-}$ be the two conditional arm means at the actual pretrial history, before choosing the fair label. Write $P_{i,+},P_{i,-}$ for the corresponding conditional laws. With the same coverage, the empirical signed score $\widehat s$ obeys

$$
 \max(0,|\widehat s|-0.03)\le
 \left|\frac{1}{2N}\sum_i(m_{i,+}-m_{i,-})\right|
 \le\frac1N\sum_i {\rm TV}(P_{i,+},P_{i,-}).
$$

The right side is a history-dependent average. Inferring the unconditional population contrast needs an additional argument, for example fixed conditional arm means. See the [review counterexample](REVIEW.md). For contrast attributed to the ideal device under the stated nuisance bounds, subtract an additional 0.025. Such attribution fails if a label side channel is unbounded. A match discriminates the listed models only.

**Failed approach.** With $k=0$ and a mean-zero source the coherent and routing models both give $I/4$ as the average first quantum pair. Every common subsequent quantum instrument on that pair gives identical statistics, even adaptively. This defeated an unpolarized recovery test. The polarized partner supplies a known reference that can be transported through correlations.

## 5. Complete records, repeated use and adaptive gaps

**Delayed trace invisible in every proper coordinate marginal.** At half exchange, $k=0$, use orthogonal commands x,y. Add a late sign l to the two reported signs i,j. Let $f(h)=2h_z^2-1$ and $\gamma=1-\sqrt3/2$. The eight probabilities

$$
[1+(i h_x+j h_y+ij h_z)/2+ijl\,\gamma f(h)]/8
$$

are nonnegative by the Euclidean norm bound. Every proper coordinate marginal agrees with the coherent sign law plus an independent fair l. The triple product has mean $\gamma f(h)$, giving $D=\gamma$ between z and x segments. A device can first sample the correct pair, then use retained h and the two signs to emit the last sign conditionally. This construction requires hidden memory unavailable to a quantum instrument on the averaged state. To allow arbitrary commands, set the perturbation to zero elsewhere, using the coherent sign law there. Even a full set of single-pair product tests cannot exclude this failure.

**Repeated reliable response.** Suppose n reads of a surviving object have conditional sign means within b of $\rho\,a\cdot h$ after every history, with $b<\rho/2$. Compare the segment on a with any perpendicular one. The test $|\bar X|\ge\rho/2$ gives

$$
D\ge1-3\exp[-n(\rho/2-b)^2/2].
$$

For a fixed hidden sign on a, one tail bounds the miss. For the perpendicular segment two tails bound false positives. The conditional Hoeffding bound suffices. This is stronger than assuming only the same marginal visibility at every read. Disturbance, nonfresh conditional noise, or sampling a new h each time can invalidate precisely this premise.

**Adaptive amplification.** Let a first record R be uniform on m labels. A later command j yields a fair sign unless $j=R$, in which case its mean is $f(h)$. Every fixed j has $D=1/m$ even with R recorded. Choosing $j=R$ gives $D=1$. In a causal finite experiment, an adaptive tree with m distinct complete command strings has leakage at most m times the largest complete fixed-string leakage. Partition any event by the realized string, use equality of path probabilities with the corresponding fixed commands, and sum. Random policy seeds independent of both source and device can be conditioned on. The example attains the factor. Likewise conditioning on a rare event of probability at least s under both laws can enlarge TV by $1/s$, by comparing the restricted measures and their masses.

**An alternative sufficient condition.** If the whole carried state has affine coordinates in h at insertion, and every outcome branch maps the unnormalized carried coordinates linearly to the next ones, the probability of each trajectory is affine by composition. A command chosen using previous outcomes is fixed along each trajectory. Summation or integration gives protection for the full transcript. This is a model of operational closure, realizable for example by ordinary quantum instruments. No microscopic linear evolution follows from the branch argument. Starting from the same initial law, if actual conditional transition kernels on a common state description differ from a protective reference in TV by at most $\epsilon_j$ uniformly over each history and carried state, the complete finite-horizon path law differs by at most $\sum_j\epsilon_j$ by contraction and telescoping, so $D\le2\sum_j\epsilon_j$. An output-only check of the first kernel gives no bound on errors in the unobserved carried state.

## 6. Finite accuracy for arbitrary extra records at a sharp meter

For any transcript with $D\le\delta$, use orthonormal basis $e_i$ and write
$S_i=(P_{e_i}+P_{-e_i})/2,\ H_i=(P_{e_i}-P_{-e_i})/2$. The signed affine approximation
$G_h=S_1+\sum_i h_i H_i$
obeys

$$
\sup_A |P_h(A)-G_h(A)|\le L=(1+\sqrt3)\delta .
$$

To see this, close h by opposite signed coordinate legs of lengths $|h_i|$. Compare the resulting normalized polygon to $(S_1+\sum_i |h_i|S_i)/(1+\sum_i|h_i|)$, a mixture of segments. Multiplication by the length denominator gives the inequality. G can have negative components and should not be used as a physical kernel without a positivity check.

Let the transcript be a bit s and arbitrary W. Suppose the bit law is uniformly within TV error $\tau<1$ of the sharp response along $e_1$. A simulator using the actual bit draws W from its conditional law at $h=s e_1$ given s. Its uniform joint TV error is at most

$$
\min\{1,\ \tau+2[\tau+L+\sqrt{(1+L)(\tau+L)}]\}.
$$

For any event of the form $(s,W\in A_s)$, the approximation $c+a\cdot h$ is exact at $\pm e_1$ and at least $-L$ everywhere. With $u=s e_1$, the transverse slope squared is at most
$(c+L)^2-(a\cdot u)^2=(P_u(s,A_s)+L)(P_{-u}(s,A_s)+L)\le(1+L)(\tau+L)$.
Linear interpolation of those endpoint probabilities differs from the sharp-bit simulator by at most $\tau$ because both endpoint differences do. Add L and the transverse slope, sum over signs, then pay at most $\tau$ to use the actual bit distribution.

The square-root order is necessary. For $a\perp e_1$ unit use
$P_h(s,t)=[1+s(1-2\tau)e_1\cdot h+t\,2\sqrt{\tau(1-\tau)}a\cdot h]/4$.
These affine probabilities are nonnegative by the unit slope norm. At $\pm a$ the bit s has the same law while the second bits differ in TV by $2\sqrt{\tau(1-\tau)}$. Every bit-only simulator incurs at least half that error somewhere. Reweighting the first bit to be exactly sharp while keeping the conditional second bit costs at most $\tau$ in TV pointwise, hence $D\le2\tau$. The same lower bound on simulation error persists at $\pm a$. Thus the order is necessary even with exact sharp response and only protection error.

## Checks and remaining limits

Run `python3 -IB cost.py`. The direct matrix calculation uses swap-index conjugation, a separate dephasing operation, and tensor products of reductions for reset. The finite checks include positivity and band feasibility, hidden pair moments, proper triple projections, both contact angles and selected control perturbations. They do not replace the inequalities or establish an experimental error model.

The resource question remains conditional on which controls and environments are physically available. Hidden preparation-dependent resets, exchanges with the apparatus, exposure of extra traces, and changes in which variables future contacts can read are distinct possibilities. The inequalities exclude specified combinations. They do not select a microscopic exchange law, establish symmetry conservation, or show that the required storage, erasure or meter restrictions occur in nature.
