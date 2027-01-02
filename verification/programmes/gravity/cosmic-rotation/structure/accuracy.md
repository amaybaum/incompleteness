# A sharp error floor for a localized wave

A signal distinguished by a finite readout can approximate the normalized lattice wave only up to a definite error in units of the smallest nonzero signal. The argument needs neither rational levels nor a linear decoder. It sharpens the [exact leading-edge test](em.md#an-obstruction-for-finite-valued-local-signals).

Let $d_t$ be one scalar component of the difference of two histories, on a lattice infinite in the axial direction. Suppose $d_{-1},d_0$ are not both zero and are supported between two axial planes, a width of $W$ lattice layers inclusive. Everywhere through the test let $0<\delta\le |d_t|\le M$ whenever the difference is nonzero. Set

$$
L_t(d)=d_{t+1}+d_{t-1}-\tfrac13\sum_{\rm nn}d_t,
\qquad N=1+\lfloor\log_3(2M/\delta-1)\rfloor .
$$

**Claim.** Somewhere in the updates producing slices 1 through $W+N$ one has $|L_t(d)|\ge\delta/3$. For a background satisfying the wave equation exactly this is an error of the signal history itself. Otherwise at least one of the two histories has residual at least $\delta/6$ there. The result concerns the second-order component equation implied by the specific Maxwell stencil, in its given normalization. It does not bound an optical angle or a first-order measurement error.

**Proof.** Suppose all those residuals are smaller. A point beyond the one-step support cone has next value smaller than $\delta/3$ and hence zero. Two successive slices cannot both become zero from a nonzero pair, since the residual would contain the old nonzero value alone. Use the smallest axial slab enclosing the current pair. If the newer slice misses both faces, the next pair stays inside this slab. Either the next slice reaches a face or the width decreases. Hence within $W$ steps the newer slice reaches a face.

At such a face take a nonzero value $v$. At the next site directly outward, the only contributing neighbour is that site, and the older slice is zero there. The new value $w$ must obey

$$
|w-v/3|<\delta/3 .
$$

It cannot vanish, and it is on the new outer face. Repetition along the ray gives $0<|v_m|<\delta/2+(M-\delta/2)3^{-m}$ for $m\ge1$. By $m=N$ this is below $\delta$, a contradiction.

**Sharpness for the difference equation.** Take the [rounded pulse](../propagation/REPORT.md#exact-packet-and-receiver) on a flat baseline with $q=16$, baseline 4, $U=\sin(\pi x/2)\cos(\pi y/2)$ and $d_t=(-1)^t U f(3z-t)$ for $f=(1,0,-2,0,2,0,-1)$, zero elsewhere. The transverse sum vanishes and $|f(n-3)+f(n+3)+3f(n-1)+3f(n+1)|\le1$ by substitution, with equality at $n=-3$. It follows that $\delta=1$, $M=2$ and the maximum residual is exactly $1/3$. It is a moving example attaining the bound. This does not make it a Maxwell field. The bound goes to zero in physical units if the minimum resolvable amplitude goes to zero. A finite precision obstruction alone cannot settle a scaling limit.
