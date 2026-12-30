# Extending the calibration test to a full circle

A finite set of analyzer angles can conceal information that disappears when the same calibration is required at every angle. Here is a sharp version for an operational model of two binary readings. It does not assume a quantum state space.

## Assumptions

Use $N\ge4$ even, with step $\pi/N$ in physical linear polarization. Write $u=2\pi s/N$ for the **doubled** source angle. Fix the first setting at zero. Its click probability is $(1+\cos u)/2$. A second setting at doubled angle $\alpha$ would, on a separate untouched preparation, have click probability $(1+\cos(u-\alpha))/2$.

Compare the following source mixtures at every center $s$.

- An equal mixture of $s-1$ and $s+1$.
- A mixture of $s$ and $s+N/2$ with weight $(1+\cos(2\pi/N))/2$ on the former. This weight can be taken from the single-reading one-step calibration.

**Assume these mixtures agree on the joint output law for every choice of the second angle.** This requires more than single-use calibration. The [six-direction scanner](choice.md#two-reads-on-one-run) violates it. For each source the two reported bits may be arbitrarily correlated and the first marginal stays exact. The second setting has no access to the label of the source mixture. Measure the maximum absolute difference $d$ of the second click probability from its untouched target over all sources and settings.

Then the sharp minimum is

$$
\boxed{d_N=\begin{cases}
(1-\tan(\pi/N))/2,&N=0\bmod4,\\
(1-\sin(\pi/N))/2,&N=2\bmod4 .
\end{cases}}
$$

| Directions | Least worst change in probability |
|---:|---:|
| 4 | 0 |
| 6 | 25% |
| 8 | 29.29% |
| 12 | 36.60% |
| 24 | 43.42% |
| 64 | 47.54% |
| Full circle | 50% |

The percentages are absolute percentage-point changes. At six directions the [fixed-pair bound](bounds.md) also covers imperfect mixture equivalence. This extension concerns exact equivalence on the whole grid.

## Why only one harmonic remains

For any fixed reported event let $f_s$ be its probability. The assumed mixture equality is linear in $f$. On Fourier mode $k$, symmetric averaging multiplies by $\cos(2\pi k/N)$, whereas the other mixture multiplies by 1 for even $k$ and $\cos(2\pi/N)$ for odd $k$. Only $0,1,N-1$ match. Hence each event probability is a constant plus a linear combination of $\cos u,\sin u$. No microscopic linearity was used.

For a given second choice, average the protocol with its counterpart at $u+\pi$ with both answers flipped. This preserves the assumptions and cannot increase worst error. Use signs $+,-$ for answers. The event $X=+,Y=+$ has zero probability at $u=\pi$ and is bounded by the first click probability, hence has the form

$$
f(u)=A(1+\cos u)+B\sin u,\qquad
0\le A\le1/2,\qquad |B|\le t\min(A,1/2-A),\quad t=\tan(\pi/N).
$$

The last inequality follows by testing the two grid neighbors of $\pi$ for positivity of $f$ and of the unused first-click probability. Symmetry determines the other events. In particular the second signed mean has coefficients

$$
r=4A-1,\quad v=4B,\qquad |v|\le t(1-|r|).
$$

Thus matching the first response exactly restricts the second response perpendicular to it. For signed means, the worst error at setting $\alpha$ is

$$
\max_u\left(|\cos\alpha-r|\,|\cos u|+|\sin\alpha-v|\,|\sin u|\right),
$$

since both $u$ and $-u$ occur. Divide by two for probabilities.

## Sharpness

For $4\mid N$, take $u=\alpha=\pi/2$. The signed error is at least $1-t$. For $N=2\bmod4$, put $\beta=\pi/N$ and take $\alpha=\pi/2-\beta$, with $u=\pm\alpha$. The bound on $v$ makes the maximum signed error at least

$$
\sin\beta\,|\sin\beta-r|+\cos\beta(\cos\beta-t+t|r|)\ge 1-\sin\beta .
$$

One joint protocol attains the bounds for all second choices. Draw signs $X,J$ by

$$
\Pr(X=a,J=b\mid u)=(1+a\cos u+b\,t\sin u)/4 .
$$

All entries are nonnegative since $1-|\cos u|\ge t|\sin u|$ on this grid. Report $X$, keep $(X,J)$ and generate $Y$ with conditional signed mean

$$
X\cos\alpha+J\operatorname{sgn}(\sin\alpha)(1-|\cos\alpha|).
$$

This mean is in $[-1,1]$. All later processing of the retained pair with source-independent randomness obeys the mixture test, and repeating the first setting repeats its answer. The resulting coefficients are $r=\cos\alpha$ and $v=t\operatorname{sgn}(\sin\alpha)(1-|\cos\alpha|)$. By symmetry use $0\le\alpha\le\pi/2$. The signed error is

$$
(\sin\alpha-t(1-\cos\alpha))\max_u|\sin u|.
$$

The bracket is nonnegative, increasing to $\pi/2-\beta$ and decreasing thereafter. For $4\mid N$ the adjacent grid points $\pi/2-2\beta$ and $\pi/2$ tie at $1-t$. For $N=2\bmod4$ the peak itself is on the grid, and multiplication by $\cos\beta$ gives $1-\sin\beta$. This proves attainment. The [replay](bounds.py) checks the formula numerically on ten grids. The protocol is an abstract probability construction. No automatic generation of its randomness or physical restriction to its two stored signs is assumed.

## The continuum and what is lost

Require equivalence on all grids or for all symmetric offsets on the circle. The finite lower bounds already force $d\ge1/2$. Keeping $X$ and using conditional second mean $X\cos\alpha$ attains it. With all offsets one can say more, even without symmetrizing. For any later reported event combined with $X=+$, let its probability be $f(u)$.

For clarity, write $g(u)=(f(u)+f(u+\pi))/2$. Applying the two mixture equalities centered at $u$ and $u+\pi$ gives $g(u+a)+g(u-a)=2g(u)$ for every offset $a$. Along every arithmetic progression the increments are constant and boundedness makes them zero. Hence $g$ is constant. For $h=f-g$ the equality becomes $h(u+a)+h(u-a)=2h(u)\cos a$. Setting the center to zero gives the even part of $h$ as $h(0)\cos a$. The odd part $k$ satisfies $k(\pi-a)=k(a)$ by antipodality and oddness. Centering at $\pi/2$ now gives $k(a)=k(\pi/2)\sin a$. Thus $f$ has just the three terms of the finite argument, with no continuity hypothesis.

In the earlier form $A(1+\cos u)+B\sin u$ for a first positive answer, positivity near $\pi$ forces $B=0$. Hence $f(u)=A(1+\cos u)$ and conditioning on the first positive answer makes the later event probability $2A$ independent of $u$ wherever this answer is possible. The same holds for a negative answer. **If the test extends to every accessible later event, the first bit then exhausts the accessible information about the incoming angle.** This is conditional on the specified equivalences. It does not follow from having one correctly calibrated binary reading or from the lattice rule alone.

**A sequential prediction with one more test.** Suppose that on either perfectly aligned input (certain positive at $u=0$, certain negative at $u=\pi$) measuring first leaves the next reading at its untouched distribution. Then compare any conditional second law with that aligned source, using the independence just proved. It follows that
$$
\Pr(Y=+\mid X=a,u,\alpha)=(1+a\cos\alpha)/2,\qquad a=\pm1
$$
where the conditioning event has positive probability. This gives the usual two-step transition for linear polarization. Repeating the first setting alone does not certify the extra calibration at other angles. A longer chain requires the same assumptions at each stage for the corresponding conditional preparations.

## Imperfect equivalence on the circle

The conclusion has a quantitative version. Use bounded measurable event probabilities and the full circle. Let $\epsilon$ bound the total variation between the two joint output laws for every center and symmetric offset, using the exact projection weight for that offset. Keep the first reading exact. Then the least achievable worst second marginal error obeys

$$
d\ \ge\ \tfrac12-2\gamma-2\sqrt{\gamma/2+\gamma^2},
\qquad \gamma=(1+4/\pi)\epsilon.
$$

Only positive bounds are informative. The square-root scale of the correction cannot be improved in general.

To see the lower bound, use the same $g,h$ decomposition of any event $f$. The offset average of $f(u+a),f(u-a)$ differs from $g(u)+h(u)\cos a$ by at most $\epsilon$. Integrate against uniform $a$ to get $|g(u)-\bar f|\le\epsilon$. Integrating against $2\cos a$ instead bounds the error of $h(u)$ from the first harmonic by $(4/\pi)\epsilon$. Thus $f$ differs from $A+B\cos u+C\sin u$ by at most $\gamma$ everywhere.

Fix the second measurement at doubled angle $\pi/2$. Apply this to the event $X=+,Y=+$, whose probability lies between zero and the first click probability. Compare $u=\pi\pm a$ for $0<a<\pi$. Their probabilities differ by at most $(1-\cos a)/2$. Hence

$$
|C|\le\frac{\gamma+(1-\cos a)/4}{\sin a}.
$$

Taking the infimum gives $\sqrt{\gamma/2+\gamma^2}$, using $\cos a=1/(1+4\gamma)$ or the zero-error limit. The same bound holds for the event $X=-,Y=+$ by testing about zero. Summing, the second probabilities at $u=\pm\pi/2$ differ by at most $4(\sqrt{\gamma/2+\gamma^2}+\gamma)$. Their targets differ by one. This proves the claim.

**Near-attainment in order.** Use the two-sign protocol above on the whole circle. Replace $t\sin u$ by the signed value $z(u)$ of magnitude $\min(\lambda|\sin u|,1-|\cos u|)$ with sign of $\sin u$, for $0\le\lambda\le3/4$. This clipping ensures positivity and leaves the first marginal exact. The unclipped affine expression, possibly signed, passes the mixture equalities. Half the sum of absolute differences between the clipped and unclipped entries at any source is at most $(\sqrt{1+\lambda^2}-1)/2$ by maximizing $\lambda|\sin u|+|\cos u|$. The triangle inequality thus gives mixture error at most $\sqrt{1+\lambda^2}-1$ for the retained pair and all subsequent source-independent processing.

With the same conditional second mean as before, maximizing the absolute signed error over the second angle gives $\sqrt{\sin^2 u+z(u)^2}-|z(u)|$. The two branches have maxima $\sqrt{1+\lambda^2}-\lambda$ and $1/2$ when considered separately. For the second branch maximize $\sqrt{2v}-v$ at $v=1/2$ with $v=1-|\cos u|$. The first maximum is larger or equal for the stated range of $\lambda$ and occurs at $u=\pi/2$ without clipping. Consequently

$$
d=\tfrac12(\sqrt{1+\lambda^2}-\lambda).
$$

Taking $\lambda=\sqrt{2\epsilon+\epsilon^2}$ for small $\epsilon$ improves on $1/2$ by order $\sqrt{\epsilon}$ while meeting the error budget. The numerical constants in the lower bound are not asserted optimal.
