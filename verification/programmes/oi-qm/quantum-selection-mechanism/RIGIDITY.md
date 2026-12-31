# Which turns obey the limit?

This companion to [the capture law](FRONTS.md) identifies a physical selection condition **within that model**. First assume ordinary isotropic spatial geometry and unit speeds. Allow the turn itself to be nonlinear. No quantum state transformation or linearity requirement enters the classification.

## An exact characterization

Assume that velocities follow a continuous one-parameter flow $f_t$ of orientation-preserving homeomorphisms of the direction circle, $f_0=1$ (identity), independent of position, and $f_t(-v)=-f_t(v)$. Assume every initial direction can be loaded with independent uniform position and the grating reads of FRONTS §3 can be approached after any sufficiently long delay. There is no bound on the time available for a single test. Use the same sole interaction and the same one-particle task throughout.

The following statements are equivalent.

1. No exactly parity-hidden code attains more than $q=(1+1/\sqrt2)/2$, including codes queried at different times for the different bits.
2. All the turns are rigid rotations $f_t=R_{\omega t}$ with one fixed angular rate.
3. Ordinary uniform area times uniform **physical angle** is stationary for free flight.

For nonzero turn rate these give both the sharp supremum and a coherent intermediate path under waiting. Zero rate passes the same ceiling test but supplies no mixing by waiting. Rotation implies the score bound by (1) of FRONTS, and preserves the stated measure. Conversely invariance requires uniform angular measure invariant, since position is just translated at each angle. A positively oriented circle homeomorphism preserving this measure preserves every oriented arc length, hence is a rotation. The flow property and continuity lift the angles to a continuous additive function of time, so the rate is constant. In fact a single stationary homogeneous angular density bounded above and below in some other angular coordinate will **not** do.

### Necessity from two experiments

Use four directions $v,w,-w,-v$ in order $++,+-,-+,--$. Their parity mixtures agree as entire velocity averages **at all times**, hence for every probe script by (1). Choose them as the directions reached at an accessible common time $L$ by using inverse images under $f_L$. This is a choice of preparation and needs no physical inverse button. Read the first bit at $L$ along the sum, the second at $L+t$ along the delayed difference. In the grating limit the score is

$$
\tfrac12+\tfrac18 (|v+w|+|f_t(v)-f_t(w)|). \tag{2}
$$

The score bound applies to limits, since a strict violation can be approximated by finite arrays. Thus no ideal read is smuggled into the test.

Lift $f_t$ to a strictly increasing angle map $g$ with $g(x+\pi)=g(x)+\pi$ by antipodality. Write $d\in[0,\pi]$ for the input arc and $d'=g(x+d)-g(x)$ for the corresponding output arc. If the allowed score is at most $q+\epsilon$, use (2) and repeat with $w$ negated. They require

$$
 \cos(d/2)+\sin(d'/2)\le\sqrt2+4\epsilon,\qquad
 \sin(d/2)+\cos(d'/2)\le\sqrt2+4\epsilon. \tag{3}
$$

Right angles alone would only force right angles to be preserved. The decisive probes are **near** a right angle. For $|d-\pi/2|\le\pi/4$, the slack at $d'=d$ in either inequality is at most $\sqrt2(d-\pi/2)^2/8+4\epsilon$, using $1-\cos z\le z^2/2$. For $d'\ge d$, the gain in $\sin(d'/2)$ is at least $(d'-d)/16$. By concavity the worst relevant secant runs from $d=3\pi/4$ to $\pi$, and $(1-\sin(3\pi/8))/(\pi/4)>1/16$. For $d'<d$ use the complementary arc and cosine. Hence

$$
 |d'-d|\le 2\sqrt2(d-\pi/2)^2+64\epsilon.
$$

Put $G(x)=g(x)-x$. Compare the two increments starting at $x-\pi/2$ and ending at $x$ and $x+u$ for $|u|\le\pi/4$. The last inequality gives $|G(x+u)-G(x)|\le 2\sqrt2 u^2+128\epsilon$. Join any two arguments modulo $\pi$ along the shorter arc using $m\ge2$ equal parts. Consequently **at each delay**

$$
\operatorname{osc}G
\le\frac{\pi^2}{\sqrt2 m}+128m\epsilon . \tag{4}
$$

At zero excess take $m$ arbitrarily large. Every map is a rotation, proving necessity. For small positive excess, optimizing $m$ gives a uniform $O(\sqrt\epsilon)$ distance from a rotation at each delay, e.g. half the oscillation using the midpoint angle. This is an implication of a uniform upper bound over all these preparations and measurements. Finitely many observations at a fixed resolution cannot certify its premise. A uniform implementation penalty in probability can be added to $\epsilon$ when passing from realized scores to (2).

### Why the square root can be necessary

Let $h(s)=s+a\sin(4s)$ with $0<a\le1/8$. Use conjugated time evolution $f_t(h(s))=h(s+t)$ in angular coordinates. It is odd on directions and respects quarter turns. At $t=\pi/4$, $G(h(s))=\pi/4-2a\sin(4s)$ has oscillation $4a$. Yet **all** scores satisfy $p\le q+32a^2$.

To see this, (1) writes each bounded binary expectation as a constant plus an area average of $c\cdot f_T(v)$ with $|c|\le1$ and $T$ independent of the input in this integral. The coefficient includes the recording rule and the gradient. No-activation branches have $c=0$. This representation bounds the score by the supremum for two fixed times and two unit axes, since biases cancel, the objective is linear separately in the two reads, and the disk is the convex hull of its boundary. For fixed reads the best four inputs can be taken in opposite pairs by oddness, even dropping the parity condition. Order the times, exchanging bits if necessary. Maximizing over axes gives (2) as an upper bound for the resulting pair at the first time.

Use $d$ for their shorter angular separation at that time, and $d'$ at the second. The angular derivative of the intervening map differs from 1 by at most $8a/(1-4a)\le16a$. Quarter turns are preserved, so $|d'-d|\le16a|d-\pi/2|$. With $z=d-\pi/2$ the sum of the trigonometric terms in (2) is at most

$$
 \sqrt2\cos(z/2)+8a|z|\le \sqrt2-z^2/8+8a|z|.
$$

The second step uses $\cos u\le 1-u^2/2+u^4/24$ on $|u|\le\pi/4$. Maximizing $-z^2/8+8a|z|$ gives $128a^2$ in the trigonometric sum, hence $32a^2$ in the score since (2) uses twice that sum divided by eight. This and (4) match in order as $a$ tends to zero. The constants are loose.

## Controls that separate the assumptions

* **Rapid excess with smooth reversible controls.** Let $h(s)$ be the physical direction of $(\cos s,\lambda\sin s)$ for $0<\lambda<1$. Set $f_t(h(s))=h(s+t)$. Use the four parameter phases with cosines and sines $(\pm1,\pm1)/\sqrt2$, phased to the first permitted read. Read horizontal velocity first, then its negative after delay $\pi/2$, a quarter of the period of the **parameter phase**, in the alternative query. The actual physical directions need not be perpendicular. Both give limiting success $(1+1/\sqrt{1+\lambda^2})/2$. All scripts still hide parity, by antipodality. As $\lambda$ decreases, the supremum approaches 1. The dynamics conserve speed and admit a smooth stationary ensemble obtained by pushing forward uniform parameter phase. It is the wrong ensemble for condition 3. The nonlinearity can be detected with a time-selective read.
* **A different spatial geometry.** More generally let the possible velocities fill a compact origin-symmetric planar convex body $K$ with interior and let the absorbing fronts propagate with the same body. The arrival graph is Lipschitz in its associated norm. Its gradients lie in the polar $K^\circ$, by taking directional derivatives. The survival argument and (1) still apply. If $K$ is a square, constant velocities $(\pm1,\pm1)$ together with the two axis gratings give score 1 while hiding parity. For a restriction to point nets, take the line value in closure. No continuous nontrivial linear automorphism path of a square exists, since such maps permute finitely many vertices.
* **An independent geometric route, with a price.** If a nonconstant continuous one-parameter group of **linear** drifts preserves a bounded body $K$ as above, each has absolute determinant 1. The positive definite area moment $M=\int_K vv^\top\,dv$ obeys $AMA^\top=M$. In coordinates $M^{-1/2}v$ the group is a nontrivial connected group of rotations, hence contains all angles. The transformed body is a disk and the original an ellipse. The matched polar restriction then gives the same ceiling. Matching reads require the corresponding preparations, timings and spatial gratings in these coordinates. Additivity of the velocity transport is a substantive extra hypothesis in this route. The characterization (3) did not require it.
* **A record the reader can exploit.** Give the exact initial horizontal position to the reader, even though its marginal is independent of the direction. Activate a vertical line at zero. Joint contact position and time now reveal horizontal free displacement modulo one. For distinct diagonal code directions these analytic displacement functions differ by nonconstant functions for $\omega\ne0$, and coincide modulo one only at finitely many times in $[0,1/2]$. The hit time has a continuous distribution because the distance to a line at a uniform point does. The pair is recovered almost surely. This violates the parity premise itself. It pinpoints the need for **joint** ignorance of position. If the full initial cut differs from the ideal cut in total variation at most $\eta$ for each label, common processing changes success by at most $\eta$ and parity TV by at most $2\eta$. Extra direction-dependent waste has to be charged separately.
* **Two specimens.** Independent copies of the diagonal code give a parity witness by reading different components and multiplying them. In the ideal limit the conditional product mean is $st/2$, versus zero on averaging labels. An apparatus that can reuse a nondestructively reported direction can likewise escape the single-contact proof. Merely retaining and copying the same contact report cannot.

## Interpretation

In this world the upper bound tests a kinematic property, preservation of uniform physical angle. Its conjunction with nonzero turning permits the intermediate controls. Unknown phase-space position and one expanding destructive interaction govern how velocities become probabilities. A stationary ensemble alone does not supply the conditional source, prevent external recoil records or ensure that a reader can build arbitrary arrays. The argument does not derive these restrictions from incompleteness. Nor does it select spatial dimension, the full qubit, complex phases of composites, locality of independent quantum operations or a rule for measurement update. A fixed plane of rotation in higher dimensions need not mix out-of-plane directions.
