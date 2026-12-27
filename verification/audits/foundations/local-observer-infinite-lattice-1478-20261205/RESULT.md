# Three-read laws of the infinite wave lattice and the matched torus

**Result.** The full three-read laws on $\mathbb Z^3$ and $(\mathbb Z/8\mathbb Z)^3$ agree exactly for the specified read and product preparation. In both models every pair of distinct read times in $\{0,1,2\}$ is independent and uniform, including the direct lag-two endpoints. The full three-read law has a deterministic constraint. Iteration of the one-step channel assigns that constraint probability $1/3$, compared with probability $1$ for the actual records.

**Goal link.** This is the bounded #1478 comparison in Structure §§8.3, 9 and 10.4. The calculation uses the wave rule, reference law and finite-coordinate read of #1479. [Owner decision](https://github.com/amaybaum/incompleteness/issues/1478#issuecomment-7436928884) · [Accepted plan](https://github.com/amaybaum/incompleteness/blob/c6dc45f9e9ff497f4071d5ff60f004fc7fc73082/verification/audits/foundations/local-observer-infinite-lattice-1478-20261205/PLAN.md#fixed-model-and-comparison) · [Supporting #1479 result](https://github.com/amaybaum/incompleteness/blob/99231bc12148861c08da7d935b29846f13f57aba/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#reversal-and-one-normalized-finite-window-law)

## Exact match with the periodic control

All arithmetic is over $\mathbb F_3$. Write $B_r=\{j:\|j\|_1\le r\}$ and $W=B_1$. Let $a=u_0$ and $b=u_{-1}$ be independent uniform product slices on the respective carrier. The read at tick $t$ is $X_t=u_t|_W$. With the stated nearest-neighbor sum $D$, the three slices read are
$$
a,\qquad Da-b,\qquad D^2a-Db-a .
$$

All three reads factor through $a|_{B_3},b|_{B_2}$. The inputs for $X_1$ use $a$ within $B_2$ and $b$ within $B_1$. The inputs for $X_2$ use $a$ within $B_3$ and $b$ within $B_2$. Reduction modulo $8$ is injective on $B_3$, since differences of coordinates there have absolute value at most $6$. Each translation step used in these formulas has the same endpoint in the quotient as the image of its lattice endpoint. Thus all instances of a shared input within or between the reads are preserved. The joint law of this finite input patch is the same product law in both arms. The entire ordered record law is therefore the same, with all read values and root weights preserved.

## Complete law and the one-step channel

Put $c=Da-b$. Conditional on the full slice $a$, componentwise subtraction from $Da$ takes every finite set of $b$ coordinates to an independent uniform set of $c$ coordinates. That conditional law is independent of $a$. Hence $a$ and $c$ are themselves independent uniform product slices, on either carrier. With $x,y,z$ denoting the three read labels and $M=|\mathbb F_3^W|=3^7$, the joint law of $(X_0,X_1)$ has weight $M^{-2}$ on every $(x,y)$. Given the full slice $c$, $u_2=Dc-a$ is product-uniform for the same reason. This also makes the joint law of $(X_1,X_2)$ uniform, giving the shared lag-one control. The root-conditioned one-step matrix has $T_{ij}(1)=1/M$ for every $i,j$. Its pullback on the finite diagonal observation algebra is the positive unital map $f\mapsto M^{-1}\sum_j f(j)$, valued in constant functions.

Conditional on $X_0=x,X_1=y$, the center of $X_2$ equals
$$
z_0=\sum_{j\sim0}y_j-x_0 .
$$
For each of the six signed coordinate vectors $v$, the neighbor entry $z_v=(Dc)_v-x_v$ contains $c_{2v}$ with coefficient one. The six sites $2v$ are distinct, outside $W$, and each appears in exactly one of the six neighbor equations. These assertions also hold on the side-eight torus by the patch comparison. Conditional on the other needed coordinates of $c$ and on $x,y$, the six private coordinates are independent uniform trits. They make the six neighbor entries independent uniform trits. Removing the conditioning on the other coordinates leaves the same law, so the complete distribution is
$$
\Pr(X_0=x,X_1=y,X_2=z)
=3^{-20}\,\mathbf 1\!\left\{z_0+x_0=\sum_{j\sim0}y_j\right\}.
$$
For each $x,y$ there are $3^6$ possible $z$, all retained. Each of the $M$ roots has positive weight $1/M$.

For the direct lag-two law, average over $y$ at fixed $x$. The neighbor entries of $z$ have uniform law independent of $y$, and the sum of the six independent uniform neighbor coordinates of $y$ is uniform. This yields $\Pr(X_2=z\mid X_0=x)=1/M$ for all $x,z$. Thus the direct lag-two matrix equals $T(1)^2=T(1)$. The actual joint law and the iterated channel agree at every two-time marginal in this three-read comparison.

Iteration of $T(1)$ with the same root law assigns $3^{-21}$ to each triple. In particular, the plan's prespecified event $X_2(0)+X_0(0)=\sum_{j\sim0}X_1(j)$ has probability $1$ under the actual law and $1/3$ under iteration. The actual law is the iterated law conditioned on this event, so their total variation distance is exactly $2/3$ on either carrier.

## Scope

The fixed read and supplied preparation give an exact finite-window equivalence between the two carriers. The distinction exposed by the three-read control is between the full record law and reuse of its one-step channel. Even matching both the lag-one and lag-two endpoint laws leaves this distinction. The proof concerns this diagonal observation algebra and schedule. Physical admission and sourcing of the read or reference law, general observer capacity, broader Structure equivalence, and other operational menus remain separate questions. The dependence on the reviewed #1479 construction is retained for any later preservation. Physical measurement sourcing remains **NOT PASSED**.
