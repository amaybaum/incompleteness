# From dyadic signals to an invariant real geometry

**Conditional result under #2076.** On dense dyadic signals, uniform
resolution together with coarse visibility suffices to extend the
operational metric and every bijective reversible control. After
completion every such control is affine and preserves the same real
inner product on differences. This argument concerns finite dimension.

Let $G=\mathbb Z[1/2]^d$, $1\le d<\infty$. Use a Euclidean coordinate
norm to state the hypotheses. The physical distance $D$ is the supremum
of binary test probability gaps. Assume

1. All common translations in $G$ can be prepended to every test, so
   $D$ is translation invariant on $G$.
2. $D(x,y)$ tends uniformly to zero as $\|x-y\|\to0$.
3. For some $R,c>0$, $\|x-y\|\ge R$ implies $D(x,y)\ge c$.

[Prefix replay](PREFIX.md#proof-from-one-anchor) supplies condition 2
in dimension one. For a vector, take $N$ to be the largest coordinate
depth reached. An anchor gives a product of half-open intervals of
width $2^{-m}$. Shift the two points coordinatewise into that box
whenever their sup-norm separation is smaller than its width.

## The completion and the controls

For each $r>0$ put $k=\lceil R/r\rceil$. Whenever $\|h\|\ge r$,

$$
 c\le D(0,kh)\le kD(0,h).
$$

The second bound is the triangle inequality and translation invariance.
Thus $D$ separates points and induces the same uniformity as the coordinate
metric, in both directions. Approximating real vectors by sequences in
$G$ now defines a unique continuous extension of $D$. The triangle
inequality makes the limit independent of approximants. Its completion
is $\mathbb R^d$, and all real translations are isometries by passage
to the limit. For $\|h\|>R$ the coarse bound passes directly to this
limit. One can increase $R$ to $2R$ to include the endpoint.

A bijection $F:G\to G$ and its inverse, each available before every test,
preserve $D$ by applying the two contraction inequalities. They extend
uniquely by Cauchy sequences and remain mutual inverses. The same
probability bound $|p_t(x)-p_t(y)|\le D(x,y)$ extends each test. Even
the supremum of the extended gaps still equals $D$, since the supremum
is Lipschitz in the pair for the sum of the two $D$ distances and agrees
on a dense set. These are mathematical extensions. A processor for a
missing real command or a physical preparation for a new real setting
does not follow.

## Why an isometry of the completed metric is affine

Here is an argument that does not assume a norm formula for $D$.
For $0<s<c$ put $B_s=\{z:D(0,z)<s\}$. These symmetric open sets have
positive finite Lebesgue volume. Their coordinate diameters tend to zero
by the preceding bound. Write $\lambda$ for Lebesgue measure and
$P_s f(x)$ for the uniform average of $f$ on $x+B_s$.

**Volume.** The homeomorphism $F$ takes each such translate onto
$F(x)+B_s$. Hence $\nu(A)=\lambda(F(A))$ is locally finite and
$\nu(x+B_s)=\lambda(B_s)$. For continuous compactly supported $f$,
Fubini and symmetry give

$$
 \int P_s f\,d\nu
 =\int f(z)\frac{\nu(z-B_s)}{\lambda(B_s)}\,d\lambda(z)
 =\int f\,d\lambda .
$$

As $s$ decreases to zero, $P_s f$ converges uniformly to $f$ with
supports in a common compact set. This proves $\nu=\lambda$.

**Increments.** Fix one $s$. Write $P=P_s$. By volume preservation and
central symmetry, $PF=F$ componentwise. For each $h$ and coordinate $i$,
$u(x)=F_i(x+h)-F_i(x)$ satisfies $Pu=u$ because $P$ commutes with
translations. It is bounded by uniform continuity of $F$ in coordinates,
subdividing the fixed increment into a common finite number of steps.

For clarity, a bounded continuous $u$ with $Pu=u$ must be constant.
Let $v=P(u^2)-u^2\ge0$. It is the average over $z\in B_s$ of
$(u(x+z)-u(x))^2$. Each difference inside the square is itself fixed by
$P$, so Jensen's inequality and averaging in $z$ give $Pv\ge v$.
Consequently

$$
 n v\le\sum_{j=0}^{n-1}P^j v=P^n(u^2)-u^2\le \|u\|_\infty^2 .
$$

Thus $v=0$. Continuity gives $u(x+z)=u(x)$ throughout the open ball,
so $u$ is locally constant and hence constant. Applied to all increments
this says $F(x+h)-F(x)=F(h)-F(0)$. Continuity gives real linearity of
$F-F(0)$ by rational approximation.

**One geometry for all controls.** Write $F(x)=Ax+b$. The uniform law
on $B_s$ has positive definite covariance $Q$ since the set is bounded,
symmetric and contains an open neighborhood. Every such $A$ preserves
this law. Hence $AQA^\mathsf{T}=Q$ and $A^\mathsf{T}Q^{-1}A=Q^{-1}$.
The one form $Q^{-1}$ works for the entire group. It need not be unique
or reproduce $D$ as its norm.

In one dimension the restriction back to dyadics is $x\mapsto\pm x+b$
with $b$ dyadic. In any dimension fixing the blank removes $b$. This
conclusion uses reversibility. The [clipping example](MODEL.md#an-irreversible-operation-in-the-same-cell-system)
already preserves dyadics and is continuous and nonlinear. There is no
claim here of complex structure, a probability law for quantum states,
or an origin of additive coordinates.
