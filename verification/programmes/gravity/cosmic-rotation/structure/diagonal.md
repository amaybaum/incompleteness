# Classification for a body-diagonal slab

## Result

For the normalized component wave of the Maxwell test, assume the difference of two histories on the infinite lattice takes values in a **fixed finite set** and at two successive times vanishes outside finitely many layers $s=x+y+z$. Neither transverse periodicity nor linear decoding is assumed. Then the difference at every time is the sum of

- a field constant across each layer, evolving by the one-dimensional wave equation with unit layer speed, and
- a stationary spatial pattern with time period dividing four. On each layer its only transverse harmonics are the two conjugate three-site waves specified below. It cannot transmit a disturbance to another layer.

In particular a propagating transverse texture cannot hide inside an exact finite-level Maxwell pulse of this kind. The diagonal code realizes the first possibility. Its decoded transverse vectors are spatially uniform within each moving plane. The classification is componentwise and necessary. Maxwell imposes additional curl and divergence equations.

## Layer evolution

Use coordinates $(x,y,s)$ and write $X,Y$ for translations by one in $x,y$ respectively **holding $s$ fixed**. Define

$$
A=(I+X+Y)/3,\qquad A^*=(I+X^{-1}+Y^{-1})/3 .
$$

The component difference $d$ obeys

$$
d_{t+1}(s)+d_{t-1}(s)=A d_t(s+1)+A^* d_t(s-1).
$$

In particular the leading edge towards decreasing $s$ is updated by $A$, towards increasing $s$ by $A^*$. Both are averaging operators.

## Two facts about averaging

**Cancellation.** For any finite-valued layer $v$, if $A^m v=0$ for some positive $m$, then $v$ is a linear combination of $\zeta^{x-y}$ and $\zeta^{y-x}$ with $\zeta=\exp(2\pi i/3)$. Thus both $A$ and $A^*$ already annihilate it. The same holds starting with $A^*$.

Here is an elementary proof. Expand the finitely many real levels in a basis for their rational span and clear denominators. This reduces the claim to bounded integer layers since the operator has rational coefficients. For such a layer choose a prime $p>\max(m,3\|v\|_\infty,2)$. Put $S=I+X+Y$. From $S^p v=0$ and the multinomial expansion modulo $p$ it follows that $(I+X^p+Y^p)v=0$ modulo $p$. The bound makes this an integer equality.

Let $P(u)=1+u^p+(-1-u)^p$. This polynomial is nonzero, as its linear coefficient is $-p$. The difference between $P(X)$ and $I+X^p+Y^p$ is a multiple of $S$ by the difference-of-powers identity. All operators commute. Raising to power $m$ gives $P(X)^m v=0$. Likewise $P(Y)^m v=0$. The vector space spanned by all translates of $v$ is therefore finite dimensional. To see this, strip off any monomial factors since the shifts are invertible, then reduce positive and negative powers using the two recurrences. The shifts are commuting isometries for the supremum norm on this space. Over the complex numbers they are simultaneously diagonalizable, since bounded powers in both directions exclude nonunit eigenvalues and nontrivial Jordan blocks. A simultaneous eigenvector has the form $c\lambda^x\mu^y$. The equation $S^m v=0$ requires $1+\lambda+\mu=0$ for every mode present. With both moduli one, the two possibilities are $(\zeta,\bar\zeta)$ and its reverse. Reflection gives the assertion for $A^*$.

**Smoothing.** For any bounded layer $w$,

$$
\|A^m(X-I)w\|_\infty\le \sqrt{6/(m+1)}\,\|w\|_\infty .
$$

Indeed in $A^m(X-I)$ the coefficient at $X^iY^j$ is the corresponding probability in $m+1$ independent equal three-way choices of $I,X,Y$, multiplied by $3(i-k)/(m+1)$ with $k=m+1-i-j$. The absolute coefficient sum is bounded by Cauchy–Schwarz using $\mathbb E(i-k)^2=2(m+1)/3$. Interchanging $X,Y$ or reflecting the shifts gives the other bounds, since $X-I=-X(X^{-1}-I)$.

## Proof of the result

Consider $h=(X-I)A d$, also a finite-valued wave with initially bounded layer support. If it is nonzero, some newer slice must eventually touch one face of the slab enclosing a successive pair of slices. Otherwise the slabs shrink at both ends at each step while the pair cannot vanish by reversibility. A zero newer slice is followed by the negative of the older one.

At the first such face, write its nonzero layer as $v=(X-I)A d_t(s)$. No positive power of either averaging operator can kill $v$. Otherwise cancellation gives $Av=0$, hence $A^2(X-I)d_t(s)=0$. Cancellation a second time gives $v=0$. The successive outermost layers are therefore nonzero at every step, given by $A^m v$ or $(A^*)^m v$ as appropriate. Smoothing sends their supremum to zero. This is impossible for nonzero layers with a common finite set of values.

Thus $(X-I)A d=0$ and by the identical argument $(Y-I)A d=0$. On each layer set $a_t(s)=A d_t(s)$, a constant across that layer. The residual $d_t(s)-a_t(s)$ lies in the kernel of $A$, hence also in the kernel of $A^*$ by cancellation. Applying $A$ to the layer evolution now gives

$$
a_{t+1}(s)+a_{t-1}(s)=a_t(s+1)+a_t(s-1).
$$

Subtracting this equation leaves the residual at $t+1$ equal to minus the residual at $t-1$, with the stated three-site harmonics. This proves the classification.

No claim is made for approximate closure, an unrestricted continuum of readings, a different stencil or differences without the initial slab property. The finite-level hypothesis is used twice, in cancellation and in excluding nonzero layers that decay uniformly.
