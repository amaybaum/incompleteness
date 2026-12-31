# What the review changed

Three investigators examined each other’s work on the first pushed checkpoint, `27491b8c65659afedbae6e79f9e2de0ea7893b49`, under #2131 and draft #2132. The checks were by AI investigators on other parts of this same investigation. Each saw its assigned files after all first attempts were preserved. These qualifications and controls come from that single cycle. The review provides no independent human or empirical validation, and makes no priority claim.

## Corrections that matter to the decision

* **Can we condition on an earlier record?** [Construction](CONSTRUCTION.md) originally required only independence from the incoming tangent for the single surviving contact. That was too weak. A sign of the local impact is independent of the tangent. Keeping it alongside the output exposes the distant choice. The revised statement preserves zero mean conditional on the program and partners and requires a fresh independent final impact. [Records](RECORDS.md) makes the same distinction up to the eventual read, even for individually uninformative side records. Its fully readable classical alternative attains only 3/4.
* **When is a switch rate a prediction?** Keeping the same preliminary transformations permits rates 1/8 and 3/16. Reversing the source sector on setting 1 instead gives 7/8 and 9/16, with the same joint distributions. One needs a specified coupling of the potential responses. Neither pair of rates is the minimum weight of response tables with some remote dependence.
* **What gets tested through time?** The independent-tape specialization in [Reuse](REUSE.md) now repeats its causal premise. Both individual transcripts can be perfectly protected while a joint history anticipates future settings. The two-date diagnostic gives choice defect 1/32. The algebra with explicit defect remains valid.
* **Choice floors.** The previous grid check for the joint generator reserved the local floor but did not explicitly reserve the remote floor in its per-row capacity test. The proof used the full cut. [The corrected check](certify.py) reserves both and uses a rational zero. Neither the optimum nor its information enclosures moved. The sequential statistic uses strictly positive floors. The failed singleton example lost on exactly one input.
* **Apparatus budgets.** [Menus](MENUS.md) distinguishes optimizing an individual prediction from finding one predictor for every setting. It gives the infimum over menus of the maximal available local weight. The finite 32-pulse result is exact for the displayed controls. There is no claim that those particular angles optimize a three-setting design. Other controls, correlated sampling, unknown timing errors correlated across lists or a fresh hidden model for each menu change the question.

## A small, stronger-than-quantum extension

A review counterexample tests the 48-symbol version of the [construction](CONSTRUCTION.md). The writer separately checked these numbers by counting the positive thresholds in [limits.py](limits.py). It is a finite model comparison, independent of the continuum necessity proof.

Keep the old source segments, two receivers $b_0,b_1$, and the old equilateral source with directions $b_0,-b_0/2\pm\sqrt{3}w/2$, where $w=(2\sqrt{10}/7,3/7,0)$ is perpendicular to both receivers. Add w as an alternative receiver, and add two segments $a_\pm=(b_0\pm w)/\sqrt{2}$. Retain the same discretized law. The receiver uses one uniform midpoint from the odd multiples of 1/16 between −1 and 1, with the original sign convention. This rule is calibrated per scalar projection. It supplies no common vector impact valid for all analyzers.

Old tests are unchanged. The triangle has projections $0,\pm\sqrt{3}/2$ on w. On each original receiver the second and third contributions balance the first after rounding. Segment pairs have opposite signs. None of the comparisons tie. Every available receiver bit therefore remains fair for every contour, including shifts, reversals and fallback. The single-use renewal argument still applies for this menu.

Yet the projection magnitude $1/\sqrt{2}$ crosses six of the eight positive thresholds, so the signed means for the new pair against $b_0,w$ are $(−3/4,−3/4,−3/4,+3/4)$. The absolute CHSH score is **3**. With the same opaque delayed read and message as in [Records](RECORDS.md), the score for reading either requested letter becomes **7/8**. At each parity the message and result are jointly uniform for every one of the three available meters. This control changes the response and restricts the permitted tests. It is outside the continuous upper bound.

One more equilateral contour exposes it. Take a first tangent $(\sqrt{3} b_0+w)/2$ and two others formed by subtracting half that tangent from opposite vectors of length $\sqrt{3}/2$ perpendicular to both $b_0$ and w. The projections on $b_0$ are $\sqrt{3}/2,-\sqrt{3}/4,-\sqrt{3}/4$. The rounded contributions to Bob's mean are $-7/8,3/8,3/8$, giving **−1/24** instead of zero. This is a model diagnostic conditional on the ability to prepare that contour.

## Dimension with atoms and the importance of shape

Two reviewers independently checked the [robust dimension argument](SELECTION.md) and noted that actual comparator reversals also control ties. Here is the weaker of their two bounds, sufficient at the same tolerance. This extension is a paper argument. Keep the norm, common unit speed and sign convention. Normalize the meter and write $X=f(U)$ and $p_\pm=P(X=\pm1)$. The triangle in section 3 of the argument, with $0<s<1$, has unnormalized reversal difference

$$
-P(-s\le X<s)+s(1-p_+).
$$

The absolute value is at most $2(1+s)\delta$. Sending s to 1 from below gives $p_-\le4\delta$. Repeating with the actual opposite meter bounds $p_+$ too. Integrating the half-open probability against $2s$ gives $1-E[X^2]$, endpoints included correctly. Thus $|1-3E[X^2]+2p_+|\le10\delta$. The same support argument gives

$$
\frac{1}{1+18\delta}\le d/3\le\frac{1}{1-10\delta}.
$$

For $\delta<1/40$ this forces three. Reversal alone need not fix the distribution. For example, a spherical impact density proportional to $1+\lambda a\cdot U$ with $0<\lambda<1$ and unit vector a adds an even term $\lambda (a\cdot b)(t^2-1)/4$ to the probability at projection $t=b\cdot h$. Reversal cannot detect this term. Different segments can.

**Why retain a norm or another shape restriction for approximate selection?** One reviewer gave the following two-dimensional obstruction, checked algebraically by the writer. For large even N let $e(\theta)=(\cos\theta,\sin\theta)$ and $T$ be the fractional part of $N\theta/(2\pi)$. Give the unit-speed shell radius

$$r_N(\theta)=\sqrt{1-(1-1/N)^2(1-|2T-1|)^2}.$$

The time for $r e(\theta)$ is $r/r_N(\theta)$. This continuous even homogeneous law is nonconvex. The midpoint of two adjacent peaks has radius $\cos(\pi/N)$, beyond the intervening valley. Take the impact at uniform angle on this shell. Couple its angle $\theta=2\pi(K+T)/N$ to $\theta'=2\pi(K+T')/N$ using the same uniform sector K and independent uniform T and T′. Then $z=1-|2T-1|$ is uniform on [0,1] independently of $\theta'$. The comparison vector $\sqrt{1-z^2}e(\theta')$ is the planar projection of a uniform unit two-sphere. Its distance from the impact is bounded by $\eta_N=\sqrt{2/N}+2\pi/N$. Its projection on every Euclidean unit meter is uniform on [−1,1]. Thus every impact CDF differs from this reference by at most $\eta_N/2$. Incoming velocities all have Euclidean length at most one. Every closed path has zero time-averaged velocity, so the single-bit TV between any two contours is at most $\eta_N$. The actual projections have no atoms since the squared projections are nonconstant piecewise analytic functions on finitely many half-sectors. This family has arbitrarily small leakage in dimension two, with changing, increasingly irregular time laws. The exact theorem still applies at zero leakage.

## What the review does and does not establish

Investigator A reviewed C on finite and limiting menus. B reviewed A on choice costs, examined the writer’s geometry, record and history arguments, and compared the Lean statements with their intended finite reductions. C reviewed B on the construction and separately challenged geometry and records. Their controls included independent linear programs, a rational simplex and interval verification, noise and scheduling attacks, new finite commands and explicit alternative geometries. The owner packet retains all three critiques, including exploratory refinements beyond the results relied on here. The revised text and added checks were consolidated by the writer. There was no second review round. The common physical origin of fresh preparation, the hidden edge, compulsory destruction and the full alternative meter supply remains open.
