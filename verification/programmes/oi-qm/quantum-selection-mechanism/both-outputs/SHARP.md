# What if the two surviving signals are only nearly neutral?

This strengthens the [return test](RETURN.md) after preservation of the independent first attempts. Use its assumptions and notation, including the two separate ball constraints, fresh-pair calibration, and replacement by a common mixture over products for inspection and return. The proof supplies a full characterization of the allowed mean return maps in this class and a sharp error term.

## The tangent budget also suffices

By the near-parallel argument, every permitted mean map on products has half-difference

$$
 f=\lambda d+\mu(a\times b)+r(1-a\cdot b),\quad
 \lambda^2+4\mu^2+4R\le1,\quad R=\|r\|.
$$

Conversely take any such constants. For unit $a,b$, write $m=\sqrt{1-t^2}\,x,\ d=ty$ with $x,y$ orthogonal unit vectors. Put $A^2=\lambda^2+4\mu^2(1-t^2)$. The first two terms of f combine to a vector perpendicular to x of length $t A$. Thus the squared norms of $m\pm f$ are bounded by

$$
 \left(\sqrt{1-t^2+t^2 A^2}+2t^2R\right)^2\le 1 .
$$

Indeed $A^2\le1-4R$ and $\sqrt{1-4Rt^2}\le 1-2Rt^2$. The endpoints are included. Separate convexity extends both constraints to all pairs in the balls. This characterizes maps of the means only. It neither constructs a microscopic law nor asserts consistency with further physical operations.

## Sharp replacement score with drift

Let $D=n\cdot(a-b)/2$, $z=\mathbb E D$. It suffices to measure the two **longitudinal** means to bound z. With $Y=\mathbb E(n\cdot f)$,

$$
\boxed{Y\le (1+z^2)/2,\qquad P(\text{correct})\le (3+z^2)/4.}
$$

Set $S=\sqrt{\mu^2+R^2}$ and $j=n\cdot m$. For the transverse parts of the two vectors,

$$
\begin{aligned}
 n\cdot f
 &\le\lambda D+R(1+D^2-j^2)+S\|a_\perp\|\|b_\perp\|\\
 &\le\lambda D+R(1+D^2)+S(1-D^2).
\end{aligned}
$$

The transverse dot and signed area have squared sum $\|a_\perp\|^2\|b_\perp\|^2$. Use the arithmetic mean of the squared lengths for the second line. The right side is concave in D because $S\ge R$. Hence replace D by z after averaging. Write $A=1/2-R$. The gap from the claimed bound is now

$$
 (A-S)+(A+S)z^2-\lambda z .
$$

Multiply by $4(A+S)>0$ to get $(2(A+S)z-\lambda)^2+1-4R-4\mu^2-\lambda^2\ge0$. This keeps the possible fixed-axis term in the test. For example even $|z|\le0.1$ only raises the success ceiling to 75.25%. Allow an additional $\gamma/2$ in success if the returned contrast itself may be off by $\gamma$. A bound on the observed drift must include error in the replacement of the inspections.

**Sharp at every drift in the class.** Let $x,y,n$ be a right-handed orthonormal frame. Choose one fair common sign, using the same sign below,

$$
 a=zn\pm\sqrt{1-z^2}\,x,\qquad b=-zn\pm\sqrt{1-z^2}\,y.
$$

Choose $r=0,\ \lambda=2z/(1+z^2),\ \mu=(1-z^2)/(2(1+z^2))$. The budget saturates and either branch reaches the stated score. The adversary may choose a different calibrated map for each drift. A known fixed half contact has $\lambda=0,\ R=0$ and already has the simpler score cap $3/4$ pointwise.

## Link to strength selection

For parallel pure inputs a small angular misalignment can diagnose the cost of an imperfect contact. With the same parametrization, $\|m\pm f\|^2=1+t^2(\lambda^2+4\mu^2-1\ \pm4x\cdot r)+O(t^3)$. If the sum of the two losses of squared length is $o(t^2)$ even along one family of unit pairs approaching alignment, $\lambda^2+4\mu^2=1$ and $r=0$. In particular the marginal formula of [the joint law](LAW.md) follows with $q=(1+\lambda)/2$, $1-q=(1-\lambda)/2$ and $cs=-\mu$. The handedness and the amount of splitting are still free. Even the identity and complete exchange pass this test. For a specified intermediate split the cross term must reach its full magnitude.

This gives a sufficient condition using conservation of the two vector means in sum, preparation equivalence separately on each independent ball, and vanishing leading purity loss. No rotation covariance or exchange symmetry needs to be added. Given compatibility of the two meters with the calibrated marginal means and preparation equivalence for joint events at **either** input, this also fixes all their joint probabilities on fresh products. The near-alignment condition is a substantive efficiency premise. It does not follow merely from the option of bringing the outputs back unread.

`Drift.lean` checks the rational scalar budget and list inequality after the transverse estimate. `drift.py` verifies realizations, including the boundary of the budget. Geometry and physical sufficiency assumptions are paper arguments.
