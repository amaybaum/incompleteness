# Two successive reads exclude a composing two-state model at the joint error point

At preparation radius $r_P=1/4$, instrument radius $r_I=1/2$ and zero record tolerance, every consistently calibrated qubit menu fails to admit a fixed classical two-state realization of $W_1$. The one-read tests and the two continuations $Z\mathbin{\to}X$ and $Z\mathbin{\to}Z$ suffice. The same budgets admit exact agreement when each whole protocol can have its own diagonal family. The distinction appears after the first recorded outcome. [Accepted comparison](https://github.com/amaybaum/incompleteness/blob/efa17d05b7e2dab4e37a28052ee8ff76c8f67d11/verification/programmes/oi-qm/reconstruction/three-plan-reviews-914-20261203/02-COMPOSING-INTERFACE-PLAN.md#L5) · [Whole-protocol construction](https://github.com/amaybaum/incompleteness/blob/4623b82d64fa1dfed20aefcc48bae4c350061f4c/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/02-JOINT-ERROR-FRONTIER-RESULT.md#L35)

## Calibration and equality at the first read

Write $\rho(r)=(I+r\cdot\sigma)/2$ and let $N=[n_X\ n_Z]$ have the orthonormal nominal Bloch axes as columns. Set $P_{j,t}=\rho(t n_j)$ for $j=X,Z$ and $t=\pm1$. The actual preparations have Bloch vectors $r_{j,t}$ with $\|r_{j,t}-t n_j\|\le 1/2$, since trace distance is half the Euclidean Bloch distance. Put $b_j=(r_{j,+}-r_{j,-})/2$ and $B=[b_X\ b_Z]$. Then $\|n_j-b_j\|\le1/2$.

Let $J_{j,t}$ be the actual completely positive outcome maps, with trace-preserving sum. Write each plus effect as $E_j=J_{j,+}^*(I)=(c_j I+a_j\cdot\sigma)/2$, and put $A=[a_X\ a_Z]$. The unhalved diamond distance at most $1/2$ from the flagged Lüders read implies

$$
 |c_j-1|+\|a_j-n_j\|=2\|E_j-P_{j,+}\|_\infty\le 1/2.
$$

Indeed, use an extremal eigenstate of the effect difference as input and keep both flag probabilities. The diamond bound includes this product-input test and also constrains the retained quantum output. [First-read estimates](https://github.com/amaybaum/incompleteness/blob/4623b82d64fa1dfed20aefcc48bae4c350061f4c/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/02-JOINT-ERROR-FRONTIER-RESULT.md#L9)

Suppose a composing realization exists. It has one classical distribution per preparation, one fixed pair of nonnegative outcome matrices with column-stochastic sum per read, and one fixed column-stochastic Hadamard operation. Both first-read probabilities are affine functions of one scalar, the weight of the first classical state. Differences of the paired probabilities on preparations $j,+$ and $j,-$ are the columns of $A^\top B$. Hence $\operatorname{rank}(A^\top B)\le1$. Choose a real unit vector $w$ in its kernel, and set $u=Nw$ and $D=Bw$. As $\|u-D\|\le (|w_X|+|w_Z|)/2\le1/\sqrt2$ and $\|u\|=1$, $D$ is nonzero. The unit vector $d=D/\|D\|$ is orthogonal to both $a_j$, giving $|n_j\cdot d|\le1/2$. Consequently

$$
 \tfrac12\ \ge\ \|u-D\|^2
 \ \ge\ 1-(u\cdot d)^2
 \ \ge\ 1-\|N^\top d\|^2
 \ \ge\ \tfrac12.
$$

Every inequality is an equality. The distance to the line through $d$ is attained at $D$, so $u\cdot d=\|D\|=1/\sqrt2$. Equality in Cauchy–Schwarz gives $N^\top d=w/\sqrt2$. Both $|n_j\cdot d|=1/2$ and $|w_j|=1/\sqrt2$ follow. Define $e=\sqrt2\,u-d$ and take a unit $m$ in the nominal $XZ$ plane perpendicular to $u$. Then $d,e,m$ are orthonormal. Write

$$
 h_j=n_j\cdot d=n_j\cdot e=w_j/\sqrt2,\qquad k_j=n_j\cdot m.
$$

Here $|h_j|=1/2$, $|k_j|=1/\sqrt2$ and $h_X k_X+h_Z k_Z=0$. The effect budget and $a_j\perp d$ now force $c_j=1$ and $a_j=n_j-h_jd$. For the preparations, the sum $u-D=\sum_j w_j(n_j-b_j)=e/\sqrt2$ attains the sum of its bounds $\sum_j |w_j|/2$. Each summand points along $e$ with its full length, so $b_j=n_j-h_je$. Moreover $n_j-b_j$ is the mean of $n_j-r_{j,+}$ and $r_{j,-}+n_j$, each of norm at most $1/2$. Its norm is $1/2$, forcing both vectors to equal that mean. Thus every candidate has

$$
 r_{j,\pm}=\pm b_j,\qquad b_j=h_jd+k_jm,\qquad a_j=h_je+k_jm.
$$

## What a fixed second read forces

Let $R_j=\mathbf 1^\top T_{j,+}$ be the plus-probability row of the fixed classical read $j$, and let $p_i$ be the normalized two-state distribution for preparation label $i$. On an actual preparation $\rho(t b_\ell)$ the quantum plus probability is $(1+t k_j k_\ell)/2$. Set $s=k_Z/k_X\in\{+1,-1\}$. On all four $p_i$ the difference of $R_Zp_i$ from $1/2$ is $s$ times the corresponding difference for $R_Xp_i$. The two $X$-labelled distributions are distinct because their $X$-plus probabilities are $3/4$ and $1/4$. Two distinct normalized distributions on two states are linearly independent. We therefore have the row identity

$$
 R_Z-sR_X=\tfrac{1-s}{2}\,\mathbf1^\top .
$$

After the prefix $Z,+$, apply this identity to the subnormalized classical distribution $T_{Z,+}p_i$. Each side is determined by the two-read joint probabilities and the prefix mass. Equality of the records on the four preparations $\rho_i$ implies

$$
 \operatorname{tr}\!\left[\left(E_Z-sE_X-\tfrac{1-s}{2}I\right)J_{Z,+}(\rho_i)\right]=0.
$$

Using subnormalized outputs includes zero-probability branches without conditioning. The operator in parentheses equals $(h_Z-s h_X)e\cdot\sigma/2$. Its coefficient is nonzero because $h_Z=-s h_X$. Thus $\operatorname{tr}[(e\cdot\sigma)J_{Z,+}(\rho_i)]=0$ for each exemplar. This expression is linear in the input. The affine span of the four exemplars contains $\rho(r)$ for every $r\in\operatorname{span}(b_X,b_Z)$, since each antipodal pair has midpoint $I/2$. In particular $d=\sqrt2 B w$ belongs to that span. The same vanishing follows at the pure state $\rho_* = \rho(\operatorname{sgn}(h_Z)d)$. This extrapolates an identity for the quantum map. A classical preparation of $\rho_*$ is unnecessary.

## What calibration forces on that output

On $\rho_*$ the actual $Z$-plus probability is $1/2$ because $a_Z\perp d$. The nominal probability is $(1+|h_Z|)/2=3/4$. Let $\Delta_+$ and $\Delta_-$ be the actual minus nominal output operators in the respective flag blocks on this input. Their traces are $-1/4$ and $+1/4$. The full flagged distance gives

$$
 \tfrac12\ \ge\ \|\Delta_+\|_1+\|\Delta_-\|_1
 \ \ge\ |\operatorname{tr}\Delta_+|+|\operatorname{tr}\Delta_-|=\tfrac12.
$$

Each Hermitian block attains its absolute trace in trace norm. In particular $\Delta_+\le0$. Since the nominal plus output is $(3/4)P_{Z,+}$, positivity gives $0\le J_{Z,+}(\rho_*)\le(3/4)P_{Z,+}$. Its support lies in that rank-one range, and its trace fixes $J_{Z,+}(\rho_*)=(1/2)P_{Z,+}$. Its $e$ component is therefore

$$
 \operatorname{tr}[(e\cdot\sigma)J_{Z,+}(\rho_*)]=h_Z/2=\pm1/4,
$$

contradicting the zero required by composition. This calibration test is available on every qubit input under the specified diamond metric. It gives a necessary condition on every ancilla-inclusive admissible instrument.

## Controls and scope

The two-read subfamily belongs to $W_1$. Every full realization would restrict to it, for any allowed Hadamard channel and its classical transition, and for any extension to omitted reads, stops, adaptive controls and independent policy randomization through three operations. The reviewed whole-protocol construction assigns both continuation laws directly. A composition must use the same subnormalized state after their common prefix. [Definition of $W_1$](https://github.com/amaybaum/incompleteness/blob/f6ffd117a385818427485d72ba74c5ac2eef906d/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/PLAN.md#L176) · [Reviewed scope of the joint threshold](https://github.com/amaybaum/incompleteness/blob/4623b82d64fa1dfed20aefcc48bae4c350061f4c/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/02-JOINT-ERROR-FRONTIER-RESULT.md#L43)

The reviewed composing controls give existence at $(0,1/\sqrt2)$ and exclusion for $r_I<1/88$ at arbitrary preparation radius. The paper derivation here decides the single additional point $(1/4,1/2)$ at exact record equality. The full composing frontier and its dependence on positive record tolerance are open. Applying the result to a device requires independent calibration of its four labelled preparations and full flagged read and Hadamard channels. Physical measurement sourcing has status **NOT PASSED**. [Endpoint construction](https://github.com/amaybaum/incompleteness/blob/b4ed34e6ed7a2098400737740bd10f1893580fb7/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/04-INSTRUMENT-AXIS-RESULT.md#L31) · [Three-operation exclusion](https://github.com/amaybaum/incompleteness/blob/b4ed34e6ed7a2098400737740bd10f1893580fb7/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/RESULT.md#L234)
