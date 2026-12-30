# A · What fixes a two-port contact?

The two binary commands can be chosen separately, and the two resulting bits can be brought together. These are extra physical capabilities. Individual meter predictions alone say nothing about the existence of the joint experiment.

## Decision

Once the joint experiment exists, **either of two additional conditions suffices** at the specified coherent mixing strength.

1. For one fixed **pure** partner, require that the second output, conditional on a first bit, obey the ordinary squared-length bound for three orthogonal tests. Only one direction of conditioning is needed. With source affinity already given, five source directions suffice for this bound at a generic first setting. A real three-space sum of squares fixes the joint probabilities at that first setting for the three second commands tested, over all source directions. Require coverage by a tested triple for every second command of interest, or an independent common-vector law. The source directions for calibration depend on the first setting and split. To cover the partner ball by randomization, supply the needed pure partners and require mixture equivalence for the full experiment.
2. Allow either port to be the affine source while the other is held pure, keeping the **same joint experiment**. This separate preparation affinity on the two spheres fixes even a single pair of binary tests. There is no requirement tying one setting to another. Operational symmetry under interchanging the entire ports is one way to obtain the second affinity. The proof below uses a polynomial identity, with complex numbers to store planar coordinates.

These are alternative sufficient premises. Neither is supplied by command independence. There are smooth adversaries even if every equal-axis product and every two-sign average on a zero-mean **first** source agree at each fixed partner. A fixed first input with a zero-mean second source can distinguish these alternatives. A partner available only as a fixed zero vector leaves a particularly large gap. When the coefficient of the cross product is strictly below its maximum magnitude, even the two premises together leave freedom. The conclusions concern single-contact observable probabilities. Extension to sequences requires additional information about memory and preparation.

## Common experiment and definitions

Write $q=c^2,\ r=s^2,\ t=cs,\ q+r=1,\ t^2=qr$, allowing either sign of $t$. Let $x,y$ denote the observed signs at axes $a,b$. The given means are
$$
 u=qh+rk+t(k\times h),\qquad v=rh+qk-t(k\times h).
$$
A chosen pair has a joint law with these same marginal readings, independent of the other setting. This is an assumption about compatibility and calibration. Its one missing number is $g=E[xy]$, since
$$
 4p_{xy}=1+x\,a\cdot u+y\,b\cdot v+xy\,g.
$$
The candidate is
$$
 g_* = q(a\cdot h)(b\cdot k)+r(a\cdot k)(b\cdot h)+t(h-k)\cdot(a\times b).
 \tag{1}
$$
Equivalently $T_*^Ta=q(a\cdot h)k+r(a\cdot k)h+t(h-k)\times a$. Its symmetric part is the input symmetric part. Its dual antisymmetric vector is $(q-r)h\times k+2t(h-k)$, with precisely the sign convention in the benchmark.

Take the entire accessible experiment at a *single* source insertion, including flags, settings if observed, timings and any accessible later records. Assume the kernel is common across source polygons with no extra polygon label. For any event let its common mean on closed polygons be $f_0$. For the event probability $f(h)$ the function $F(d)=|d|[f(d/|d|)-f_0]$ with $F(0)=0$ is odd by segments. A triangle with displacements $d,e,-d-e$ gives additivity, including collinear cases by homogeneity and oddness. Thus $f$ is affine on the sphere, and conversely. Apply this to each $p_{xy}$ at fixed controls. Affinity on the interior of a ball requires a further operational notion of mixture or equivalence there. Zero-mean source data alone give the intercept, with no direct access to the slope.

For fixed $k$, put $m=qa-t(k\times a)$, $n=rb+t(k\times b)$. These are the two marginal slopes in $h$. With $g=g_0+l\cdot h$ the following is an exact pairwise criterion for an admissible affine law on the whole source sphere
$$
 \|x m+y n+xy\,l\|
 \ \le\ 1+xr(a\cdot k)+yq(b\cdot k)+xy\,g_0
 \quad (x,y=\pm1).
 \tag{2}
$$
This follows by minimizing over unit $h$. It places no relation between different joint settings. Independent outputs given $h,k$ introduce the quadratic $(m\cdot h)(n\cdot h)$. On the sphere its even part could be constant only if the symmetric product of the two slopes were proportional to the identity. Its rank is at most two, so the constant must vanish, forcing one slope to vanish. For $q,r>0$ neither slope vanishes. In particular take $a=b$ parallel to $k$ (arbitrary at zero) and compare parallel and transverse segments. The product mean changes by $qr$. The event of agreement changes by $qr/2$. Thus two conditionally independent meters already fail on this finite test.

## Route 1 · A one-sided conditional bound

Fix unit $k=z$, first setting $a$ and three orthonormal second settings $b_i$. Assemble the three *unnormalized* conditional means
$$
 p_x=(1+x a\cdot u)/2,\qquad
 m_x=\sum_{i=1}^3 b_i\sum_{y=\pm1}y\,p_{xy}(a,b_i).
$$
They obey $m_++m_-=v$. Assume
$$
                   |m_x|^2\le p_x^2. \tag{3}
$$
A sufficient physical condition is that, after selection on the first bit, the retained second preparation is still usable by ordinary direction meters as a ball preparation. Mixtures of such preparations qualify. The first setting and bit may be known before choosing the second command. Use the same first measurement across these alternatives, without selective loss or a new preparation label. Equation (3) directly expresses a test on three conditional frequencies. It makes sense at zero probability. It is weaker than postulating a tensor response or the same conditional vector across different triples. To cover an arbitrary requested $b$, include it in one such triple. These are alternative second tests on identically prepared trials. The assumption is at fixed $h,k$. Applying it only after averaging over an unknown polygon would lose the result.

### Geometry of the proposed branch

For $q,r>0$, work on the plane perpendicular to $z$, using $Jd=z\times d,\ M=qI+tJ,\ N=rI-tJ$. Then
$$
 M^TM=qI,\quad N^TN=rI,\quad NM^T=-tJ .
$$
Parameterize the source direction except $z$ by a real plane vector $\rho$
$$
 d=1+|\rho|^2,\qquad h=[2\rho+(|\rho|^2-1)z]/d .
$$
Write $a_z=a\cdot z,\ a_\perp=a-a_z z$. For $|a_z|<1$, let
$$
 A_x=(1+x a_z)/2,\qquad \ell_x=x M^Ta_\perp/(1+x a_z).
$$
Substitution into the two given means and (1) gives
$$
 d p_x=A_x(|\rho+\ell_x|^2+r),\qquad
 d m_x^*= A_x V(\rho+\ell_x),\quad
 V(Y)=2NY+(|Y|^2-r)z,\quad m_x^*=(v+xT_*^Ta)/2 .
 \tag{4}
$$
In particular $|V(Y)|^2=(|Y|^2+r)^2$. This verifies positivity for every $b$ through $p^*_{xy}=(p_x+y b\cdot m_x^*)/2$. At $h=z$ the two proposed vectors are $A_x z$. All identities extend by continuity for the candidate. Mixtures extend positivity to either ball.

### Five controls force the answer

At $h=z$, (3) and $\sum m_x=z$ force $m_x=A_xz$ by equality in the triangle inequality. Write
$$
 m_x=m_x^*+x\delta(h),\qquad F(\rho)=d\,\delta(h(\rho)).
$$
Since $\delta$ is affine in $h$ with $\delta(z)=0$, $F$ is an affine plane-to-space map. Choose $Y$ perpendicular to the line of the two $\ell_x$, with $|Y|^2=r$. For each $x$ and $j=\pm1$ test just branch $x$ at
$$
 \rho_{xj}=-\ell_x+jY .
$$
By (3) and (4),
$$
 2x\,V(jY)\cdot F(\rho_{xj})+|F(\rho_{xj})|^2/A_x\le 0. \tag{5}
$$
Sum all four inequalities. At fixed $j$, $F(\rho_{+j})-F(\rho_{-j})$ is independent of $j$. Also $V(Y)=-V(-Y)$. The linear terms therefore sum to zero. Every square must vanish. The four points contain three noncollinear points, so $F$ vanishes everywhere. This proves (1) for all three $b_i$. No differentiability of the contact or of a detector response in its setting entered.

For $q=r=t=1/2,\ z=e_3,\ a=e_1$ the five directions are $z,\pm e_1,\pm e_2$. The four selected branches $(x,h)$ are $(+,e_2),(+,-e_1),(-,e_1),(-,-e_2)$. Their probabilities are $1/4$ and their vectors in this order are $e_1/4,-e_1/4,e_1/4,-e_1/4$. Even a finite calibrated version of (3) suffices here *conditional on exact affinity and marginal predictions*.

The sum of squares also gives a stability estimate for approximate bounds in (3). Suppose each tested squared excess is at most $\epsilon$, including both branches at $z$. Multiplying the two inequalities at $z$ by the opposite $A_x$ and adding gives $|\delta(z)|^2\le\epsilon$. Now $F$ can also have the term $|\rho|^2\delta(z)$. The choice $Y\perp\ell_x$ makes $|\rho_{xj}|^2$ independent of $j$, so cancellation in (5) still holds. Consequently
$$
 \sum_{x,j}|F(\rho_{xj})|^2/A_x\ \le\ \epsilon\sum_{x,j}d_{xj}^2/A_x .
$$
In the displayed half-exchange test, the four equatorial errors are bounded by $2\sqrt\epsilon$ each. Affine interpolation bounds the intercept by $2\sqrt\epsilon$ and the three column lengths by $2,2,3$ times $\sqrt\epsilon$. Thus $\sup_h|\delta(h)|\le(2+\sqrt{17})\sqrt\epsilon$ and the product error is at most twice that. This does not address errors in preparation equivalence, slopes or marginal calibration.

### Degeneracies

For $a=z$ (flip $x$ if needed), (4) becomes $d m_+^*=V(\rho),\ d m_-^*=qz,\ dp_-=q$. There is a useful shortcut here. Nonnegativity of the original event probabilities at all $h$ implies
$$
   |b_i\cdot(qz-F)|\le q
$$
for the three individual minus-branch tests. It also implies $m_-(z)=0$, so $F$ is affine. Boundedness of its three components makes $F$ constant. This only uses ordinary probability bounds over the sphere. Test (3) on the minus branch at one finite $\rho$ to get $|qz-F|\le q$, hence $z\cdot F\ge0$. Sum the plus tests at $\rho,-\rho$ with $|\rho|^2>r$. They give $4(|\rho|^2-r)z\cdot F+2|F|^2\le0$, forcing zero. Thus two directions suffice for the additional norm tests, for example $\rho=\pm e_1$ in a transverse frame. This improves on using a limiting argument near the pole. It relies on a genuine affine probability law for all $h$, just as in the generic case.

If $t=0$ at the specified coherent strength, one coefficient is zero. For pure inputs the second mean is pure, forcing $m_x=p_x v$ directly. More generally the port carrying $h$ then has a sharp reading. For each fixed $k$, including a mixed one, its two effects are proportional to $1\pm a'\cdot h$ for its axis $a'$. Affine refinements of either effect are proportional to that effect since they vanish at its opposite direction. The other bit's marginal is constant in $h$, forcing the same conditional distribution on both branches. Thus the product law at these endpoints already follows from single-source affinity.

## Route 2 · Two independently usable source ports

For a **single** pair of settings assume the $p_{xy}$ are separately affine on the two unit input spheres. This follows if the polygon principle applies separately to either input with the other held at any pure direction, for the same device and event definition. Another sufficient condition combines the given source principle for all pure partners with operational port interchange
$$
 p_{xy}(h,k;a,b)=p_{yx}(k,h;b,a).
$$
This interchange must cover the joint event after relabeling. Symmetry of just the means is inadequate. If the first-port affinity is known, second-port polygon equivalence tested at four affinely independent first preparations also suffices, by interpolation of the four coefficients. This requires control of biased inputs or a physical reason for the conditional equivalence. Averaging independent zero-mean polygons on both sides is a much weaker experiment.

**Claim.** Under this premise (1) is forced, without assuming (3), a relation between different meter settings, a state update, a channel, or locality. The next calculation is a change of coordinates for sixteen real coefficients. A positive probability on product directions does not generally correspond to a positive semidefinite matrix in these coordinates.

### Coordinate dictionary

Separate affinity implies a single real expansion in $(1,h_i)(1,k_j)$, using also the constant components. This follows by fitting the four $h$-coefficients at four affinely independent points and observing that each is affine in $k$. In any right-handed orthonormal frame set
$$
 \sigma(H)=\begin{pmatrix}H_3&H_1+iH_2\\H_1-iH_2&-H_3\end{pmatrix},
 \qquad B(h)=(I+\sigma(h))/2 .
$$
Every such real expansion is represented uniquely as
$\operatorname{tr}[K(B(h)\otimes B(k))]$ with $K$ Hermitian. Indeed $I,\sigma(e_j)$ form an orthogonal real basis of Hermitian two-by-two matrices under trace, and their products form the needed sixteen-element basis. These are bookkeeping coordinates for an event. For $|n|=1$, $B(n)$ is a rank-one projector. Let $S$ exchange the two factors and write $U=cI+i s S$. Within this proof reuse $n,m$ for the signed axes $n=x a,\ m=y b$ and define
$$
 E_n=U^\dagger (B(n)\otimes I) U,\qquad G_m=U^\dagger (I\otimes B(m)) U.
$$
Direct multiplication gives the two scalar marginals from $E_n,G_m$, and the proposed event with (1) from $E_nG_m$. For verification, $\sigma(A)\sigma(B)=(A\cdot B)I-i\sigma(A\times B)$ and $\operatorname{tr}[(A\otimes B)S]=\operatorname{tr}(AB)$. The term proportional to $it$ in $U(B(h)\otimes B(k))U^\dagger$ is the commutator of $S$ with $B(h)\otimes B(k)$, giving $+t(k\times h)$ in the first mean and $+t(h-k)\cdot(a\times b)$ in the product. This identity introduces no assumption about what is physically transformed by $U$. A common spatial rotation changes both two-dimensional bases by the same unitary, commuting with $S$, as follows from the multiplication rule by using $\cos(\phi/2)I+i\sin(\phi/2)\sigma(\hat w)$ for a rotation about $\hat w$.

### A dominated event has restricted support

For $cs\ne 0$, suppose a separately affine event $P$ lies between 0 and the first marginal for all pure inputs. Then its coordinate matrix satisfies **$K=E_n K E_n$**. The crucial point is to prove this using only product-direction inequalities.

Choose $n$ as third axis. Use two complex numbers $X,Y$ for the two transverse planes, so $h=(2\operatorname{Re} X,2\operatorname{Im} X,|X|^2-1)/(1+|X|^2)$, and similarly for $k,Y$. Set $D=(1+|X|^2)(1+|Y|^2)$. The input coordinates are projectors onto the normalized columns $(X,1)^T,(Y,1)^T$. Their unnormalized tensor column after multiplication by $U$ has entries
$$
 ((c+i s)XY,\ cX+i sY,\ i sX+cY,\ c+i s).
$$
Put $Z=cX+i sY,\ W=XY$. Thus
$$
     0\le R(X,Y)=D P\le |Z|^2+|W|^2 . \tag{6}
$$
Each plane contributes only $1,\operatorname{Re}X,\operatorname{Im}X,|X|^2$ or its $Y$ version to the real polynomial $R$. Scale both $X,Y$ by a common real number near zero.

* Constant and linear pieces vanish. The quadratic piece $Q$ obeys $0\le Q\le |Z|^2$. It annihilates the kernel of the real linear map to $Z$, including its bilinear cross terms by positive semidefiniteness of $Q$. Thus $Q$ factors through $Z$. On $Y=0$ it is a scalar times $|X|^2$, so $Q=\alpha|Z|^2$.
* The cubic has the form $|X|^2 L(Y)+|Y|^2 M(X)$ for two real linear forms. On $Z=0$ it vanishes by (6), since the bound is then quartic. Substitution $Y=i(c/s)X$ gives two independent real linear restrictions on four coefficients. The space left is exactly $2\operatorname{Re}(\omega\bar Z W)$ for complex $\omega$. These terms vanish on the required plane, and their coefficients of $|X|^2 Y$ already distinguish the two real components of $\omega$.
* The quartic is $\beta|W|^2$. There are no higher powers.

Consequently $R$ is a Hermitian form on just the first two entries of the displayed four-entry column. Uniqueness of the sixteen real coefficients proves the support assertion. For a second marginal the same proof with ports exchanged gives $K=G_m K G_m$.

Each joint event is dominated by both marginals. The projectors commute and intersect in a line. Its matrix must therefore be a scalar multiple of $E_nG_m$. The four lines for the four sign pairs are mutually orthogonal and resolve the identity. Normalization on the two spheres gives $\sum K_{xy}=I$ by coefficient uniqueness. Hence all four scalars equal 1. This proves the claim. At $cs=0$ the two tests belong to distinct pure inputs up to exchange. A nonnegative affine function dominated by $(1+n\cdot h)/2$ vanishes at $-n$, so its slope must be parallel to $n$ and its constant determined by the slope. Apply this at either port in turn and normalize to get the product law.

The support calculation can be checked using only real coefficient rows. In joint.py the constant, four linear, five quadratic and two cubic restrictions each time give rank 12 out of 16. At half exchange the combined rank is 15 for four sample pairs including parallel and antiparallel axes. These checks use restrictions deduced from a neighborhood by (6). Finite samples alone do not certify separate affinity or positivity in a neighborhood.

### Extension to ball preparations

Either route first fixes pure inputs. If a vector inside a ball is operationally equivalent for the *full joint record* to a classical mixture of unit directions with that vector as mean, the same formula extends by taking expectations in (1). For independent fresh preparation use independent mixtures, or require affinity for each opposite input. A hidden common randomizer can instead supply a nonproduct preparation. In that case knowledge of both mean vectors does not specify the mean of $hk^T$. Ordinary equality of marginal meter readings for a mixed and a randomized preparation cannot substitute for the stated equivalence.

## Adversarial alternatives and exact boundaries

### The fixed zero partner

At $k=0$, toss a coin of weights $q,r$. Send the one usable $h$ preparation to the selected port and an independent fair response to the other. This gives both marginals, $g=0$ everywhere, a genuine bilinear response in settings, (3) in either direction, and the correct products on all coincident axes. Joint events are affine even with the route flag. The flag can change what is possible in later experiments. This procedure shares a choice of route and gives no pair of independent reads of $h$. At half exchange $h=e_3,a=e_1,b=e_2$, (1) gives $1/2$. Both laws give zero mean product after averaging a zero-mean polygon here.

The gap persists if all $k$'s are offered but only the first input has preparation affinity. Write $C(H)$ for $a^TC(H)b=H\cdot(a\times b)$. Put
$$
 T_\lambda=qhk^T+rkh^T+t C(\lambda(k)h-k),\qquad |k|\le\lambda(k)\le1 .
$$
For $\lambda=|k|$ use the pure contact with partner $k/|k|$ with probability $|k|$, and zero-partner routing otherwise. Interpolate with (1) for larger $\lambda$. This construction verifies positivity and the conditional bound, also for the smooth choice $\lambda=(1+|k|^2)/2$. All these rules preserve the full symmetric part. Different mixture procedures representing the same $k$ can be distinguished on suitable fixed $h$. This is precisely the missing equivalence. Their difference is invisible on averaging a zero-mean $h$.

### Even at a pure partner, matching every polygon intercept is insufficient

Return to the marginal slopes $m,n$ in (2). Keep the intercept $g_0=-t k\cdot(a\times b)$ of (1), and write its slope and a normal vector as
$$
 l=q(b\cdot k)a+r(a\cdot k)b+t(a\times b),\qquad w=m\times n .
$$
Replace $l$ by $l-(l\cdot w)w$. This smooth prescription works on the whole ball. Both marginal slopes are at most unit in length, hence $|w|\le1$. The replacement contracts only a direction perpendicular to $m,n$. Thus all four left sides of (2) can only decrease. Flipping an axis relabels the appropriate outcome. At $a=b$, $l=(a\cdot k)(m+n)$, so every common-axis product is unchanged. This is a rule for pairs of settings, and it need not give a single tensor. It preserves every source-polygon average even at fixed $k$, so averaging a second zero-mean polygon independently gives no additional restriction.

For $q=r=t=1/2,\ h=k=e_3,\ a=e_1,\ b=(3e_1+4e_2)/5$, $w=3e_3/10,\ l=2e_3/5$. The product changes from 0 to $-9/250$. The unnormalized $x=+$ branch already has projection $1/2$ on $e_3$ with probability $1/2$. Its projection $-9/500$ on $b$ violates (3) by at least $81/250000$ in squared length. The violation is concealed if one imposes the conditional bound only after averaging over $h$. **Holding $h=e_3$ fixed** and switching the second polygon from the segment $\pm e_1$ to $\pm e_3$ changes the product mean by $-9/250$. This gives an explicit test of the second preparation premise.

There is a sharp pairwise result when this intercept is fixed and $k$ is pure. In (2) the target saturates all four bounds. Indeed a product-input event from the rank-one coordinate projector $E_nG_m$ at fixed pure $k$ is the squared modulus of one linear form in the two entries of the first normalized column. Its two-by-two positive matrix has rank at most one, so its constant equals the norm of its slope, including a possible zero event. For a change $d_l$ in $l$, squaring (2) now gives exactly
$$
 2 z'\cdot d_l+|d_l|^2\le0\quad\text{for every }z'\in
 \mathcal Z=l+[-m,m]+[-n,n].
$$
The four corners suffice. Consequently the law is unique iff $0\in\mathcal Z$. If $z_0$ is the nearest point of this compact convex parallelogram to 0, the maximum admissible length of $d_l$ is $2|z_0|$. The upper bound follows by testing $z_0$, and $-2z_0$ attains it since $z'\cdot z_0\ge |z_0|^2$. For example, even without fixing the intercept, transverse $a=b$ at pure $k$ have $m\perp n,\ |m|^2+|n|^2=1$. The two pairs of opposite corners in (2) give $1\pm g_0\ge1$, then $l=0$. Such saturated pairs alone cannot determine the general law without some relation across preparations or settings.

### A second construction if the intercept is free

The following example tests the inference from pairwise positivity alone. For pure $k=z$, $q,r>0$ and nonaxial settings, use the same $\rho,d,M,N$ as in (4). Write
$$
 A=\frac{M^Ta_\perp}{1-a_z^2},\quad B=\frac{N^Tb_\perp}{1-b_z^2},\quad
 W=\rho-a_z A-b_z B,\quad L=|A|^2+|B|^2,\quad D=2A\cdot B,\quad
 C_{xy}=(1+x a_z)(1+y b_z)/4 .
$$
By expansion $d p^*_{xy}=C_{xy}|W+xA+yB|^2$. Add $xy\lambda D(|W|^2-L)$ to this numerator. It cancels out of each marginal and gives an affine change in $h$ after division by $d$. For $0\le\lambda\le\min C_{xy}/(2L)$ the quadratic coefficient $C_{xy}+xy\lambda D$ is positive. Multiplying the constant term in $W$ by that coefficient and subtracting the squared half-linear coefficient gives $\lambda D^2(C_{xy}-\lambda L)\ge0$. This proves positivity. One continuous choice is $\lambda=(1-a_z^2)(1-b_z^2)\max(0,1-4a_z^2)\max(0,1-4b_z^2)/(32L)$, returning to the candidate near poles. The value at $h=z$ is the affine extension. At half exchange $a=e_1,b=e_2,h=-z$ it gives $-7/8$ in place of $-1$. The previous slope-only alternative is stronger for invisibility to observers.

## How the strength of mixing enters

### Recovering the means from less contact information

There is a route that needs only a few marginal calibrations in addition to symmetries. Suppose the two-port preparation principle of Route 2 holds, each port admits the usual vector for its marginal direction readings, the marginals transform covariantly under common proper rotations, and the two ports interchange operationally. Direction readings along three axes make the first mean separately affine, so it consists of a constant, two linear terms and a bilinear map. Rotation covariance kills the constant and makes both linear maps scalar multiples of the identity. Indeed a vector fixed by the rotations around a given axis must be parallel to that axis, and rotation between axes fixes the same scalar. The bilinear map vanishes on the diagonal. Its value there must lie along the common input, and rotating that input to its opposite leaves the bilinear value unchanged while reversing such a vector. By polarization it is alternating, so it factors through the cross product followed by a linear map. The latter is again a scalar by rotation covariance. Thus
$$
              u=q h+r k+\tau(k\times h),\qquad v=r h+q k-\tau(k\times h)
$$
on the two spheres. A parallel pair $h=k=e_3$ retaining first mean $+1$ along $e_3$ fixes $q+r=1$. An antiparallel pair $h=e_3,\ k=-e_3$ read along $e_3$ fixes $q-r$, with $|q-r|\le1$. A perpendicular pair $h=e_2,\ k=e_1$ read along $e_3$ fixes $\tau$. If the last value has squared magnitude $qr$, Route 2 now fixes the entire joint law. No rotational covariance of the joint probabilities was used. The three controls are conditional on fixed, accessible pure inputs and the stated symmetries. The law of a lone zero-mean polygon cannot supply these calibrations.

### Sharpness of the magnitude

Temporarily replace $t$ by a free real $\tau$ in both marginal means while retaining $q+r=1$, $q,r>0$. For pure inputs with $d_0=h\cdot k$,
$$
 |u|^2=|v|^2=1-2qr(1-d_0)+\tau^2(1-d_0^2).
$$
Thus the means are valid for *all* directions iff $|\tau|\le\sqrt{qr}$, by taking $d_0$ near 1 and using mixtures. The two uniqueness results above are at the maximum strength. The limiting value of the ratio of the output squared-length loss to $1-d_0$ is $2(qr-\tau^2)$. This provides a local calibration condition for the magnitude, assuming this form of the means. Handedness still fixes the sign.

For $|\tau|<\sqrt{qr}$, write $\eta=\sqrt{(q-r)^2+4\tau^2}<1$. With weight $\eta$ use the saturated contact with $q'-r'=(q-r)/\eta,\ t'=\tau/\eta$ and $q'+r'=1$, skipping it if $\eta=0$. With the remaining weight use a balanced incoherent swap, keeping or exchanging the inputs with equal probabilities. This produces (1) with $t$ replaced by $\tau$. Now change just the balanced part as follows. Here matrix state preparation is explicitly an **example** of an admissible conditional model.

For $\rho=B(h)\otimes B(k)$, put $P_\pm=(I\pm S)/2$. The balanced part is $(\rho+S\rho S)/2=P_+\rho P_++P_-\rho P_-$. The last summand is $p_-P_-$ since $P_-$ has rank one. Its weight is $(1-h\cdot k)/4$ by the trace identity. Replace it by $p_- I_4/4$. Both terms have the same two local means of zero per unit weight, but their product tensors per unit weight are $-I_3$ and 0. These statements follow from the same trace identity. The resulting state is positive, normalized and affine in each input, so its conditional direction probabilities obey (3) in either direction. The overall product tensor changes by
$$
            (1-\eta)(1-h\cdot k) I_3/4 .
$$
For $q=r=1/2,\ \tau=0,\ h=-k$ the product along $h$ changes from $-1$ to $-1/2$. This establishes sharp failure of uniqueness at every interior strength, even with the two premises together. The modification changes the symmetric product, which an additional conservation test could detect.

## If a tensor is independently justified

A related purely real calculation describes one weaker conservation test that suffices away from saturation. Suppose the product is bilinear in settings with a common $T$, separately affine on the input spheres, and valid for all directions. These stronger meter assumptions imply (3) in both directions by minimizing over the other axis. For the general strength just discussed let $T_0$ be (1) with $\tau$. It is valid by the mixture construction. Then
$$
                    T=T_0+(1-h\cdot k)D_0                 \tag{7}
$$
for a constant matrix $D_0$.

To prove this, for pure $h=k$ the marginal is pure in each port, forcing $T=hh^T$ by (3). The difference $R=T-T_0$ vanishes on the unit diagonal. Odd and even parts there show, entrywise, that the linear terms are opposite and the symmetric bilinear coefficient is a multiple of the identity. Hence $R=D_0(1-h\cdot k)+L(h-k)+W(h\times k)$ for real linear maps to matrices. Fix unit $k$. The probability of a minus reading along $k$ in the second port is $r(1-h\cdot k)/2$, bounding every joint event with that minus outcome. Similarly the first minus probability is $q(1-h\cdot k)/2$. Subtract the corresponding bounds for the two models using their identical marginals. It follows that $Rk$ and $R^Tk$ are both $O(1-h\cdot k)$. Differentiate this polynomial identity in the tangent direction $d\perp k$ at $h=k$. Both $[L(d)+W(d\times k)]k$ and its version with the matrix transposed vanish. Replacing $k$ by $-k$ separates the terms. For any nonzero $d$, $L(d)$ annihilates the entire plane perpendicular to $d$ on both sides, hence is a multiple of $dd^T$. Such a linear map must vanish, by applying it to individual basis vectors and their pairwise sums. The same reasoning applies to $W(p)$, since $d\times k$ can realize any $p\perp k$. This proves (7).

For $k=-h$, testing $a=b=h$ gives $h^TD_0h\ge0$. Thus the symmetric part of $D_0$ is positive semidefinite. One independent equality $\operatorname{tr} T=\operatorname{tr} T_0=h\cdot k$ at a single nonidentical pure input pair forces this symmetric part to vanish. Then every antipodal equal-axis reading along $h$ has product $-1$. The bound $\|T\|_{\rm op}\le1$ forces $Th=-h$ there, so $D_0h=0$ for every $h$. The trace test means summing products on three common orthogonal axes. This is a sufficient extra observation for the whole family within the tensor assumptions.

Even without trace conservation, transverse $a\perp h$ at $k=-h$ give $|T^Ta|^2\le1-(q-r)^2=4qr$ by adding the two squared conditional inequalities. Flipping both inputs and averaging these bounds yields $|D_0^Ta|^2\le qr-\tau^2$ for every unit $a$. At saturation this recovers uniqueness under the tensor assumptions. Equation (7) and the bound are necessary conditions, with no claim that every $D_0$ satisfying the bound is feasible.

## Usability, side information, locality and repeated use

**One possible joint reader.** Given private access to $u,v,T_*$, first sample $x$ with $p_x$. For $p_x>0$ the retained vector for the second reader is
$$
          w_x=\frac{v+x T_*^Ta}{1+x\,a\cdot u}.
$$
Its norm is at most one. Sample $y$ with mean $b\cdot w_x$. Each sampling can use the uniform impact since the projection of a uniform unit sphere direction onto a fixed axis is uniform on $[-1,1]$. For each draw require the specified innovation law given the private preparation, actual earlier history and chosen command jointly. Separate checks of freshness against each variable can miss correlations. The second preparation depends on the first setting and record. Thus independent random impacts are possible along with correlated outputs. Either order gives the same simultaneous binary law. One can choose $b$ after $x$, and affine branch probabilities still give an affine transcript. All postprocessing of this transcript by preparation-independent rules preserves the property. This is a sufficient implementation with shared access or an update signal and with the private data discarded or operationally restricted. Neither the private vectors nor the impacts are licensed as extra user-readable records. Causal realization of the update and physical suppression of traces remain separate problems.

**An exact restriction on refinements.** Let $e$ be any event of an extra record that is available together with both readings while leaving their law unchanged. At fixed pure $k$, the function $p^*_{xy}(h)$ is either zero or proportional to $1+\hat d\cdot h$ with $|\hat d|=1$, by the rank-one argument following (2) in the adversarial analysis. An affine joint subevent $0\le p_{xy,e}\le p^*_{xy}$ must vanish at $-\hat d$, hence it is a constant multiple of $p^*_{xy}$. The extra record is statistically simulable from the pair and fixed controls. This statement applies to all finite or measurable events, by taking a reference $h$ with positive pair probability for the conditional distribution.

With separate affinity for the *refined* records on both input spheres, the dominated-event support calculation applies to $p_{xy,e}$ itself. The factor is now independent of both inputs, and extends to preparation-equivalent mixtures. This stronger version includes $k=0$. The first-port rank-one argument alone can fail at $k=0$, where individual pair effects can be interior. At half exchange with $a=b=e_3$, $p^*_{+,-}=1/4$ independent of $h$. Split this outcome into two subevents with probabilities $(1\pm e_1\cdot h)/8$. Both are affine, yet the extra bit on this branch depends on $h$. Such a refinement would be excluded by separate preparation affinity plus full mixture equivalence on both ports.

There is a further restriction if $e$ is the same accessible, undisturbed environment event alongside every choice of settings and its probability is independent of those choices at each input. Under the stronger version its coefficient matrix, conjugated by $U$, is
$$
             \sum_{x,y}\lambda_{xy,e}(a,b)\,B(xa)\otimes B(yb).
$$
It lies in the span of $I\otimes I,\sigma(a)\otimes I,I\otimes\sigma(b),\sigma(a)\otimes\sigma(b)$. A second setting pair with both axes changed to nonparallel axes leaves only the identity in the intersection of the two spans. Thus all the factors for this event are the same constant for every setting and result. An accessible pre-existing flag of this kind cannot even select joint outcome distributions. This conclusion concerns a flag that can be retrieved together with the readings without changing their law. An incompatible interrogation of the environment is another experiment and requires its own polygon test.

**Locality.** Independence of commands can mean freedom to choose either setting without changing the other choice or the preparation. The candidate also has no dependence of either marginal on the remote command. Factorization given $h,k$ fails as proved using (2). Factorization given a finer common variable can coexist with dependence given $h,k$, as the routing example shows. But a Bell-local realization of (1) for all pure inputs and all freely chosen settings is impossible for any $t\ne0$ if the conditional distribution of that variable given $h,k$ is independent of the choices. For $h=e_3,\ k=-e_3,\ a_0=e_3,\ a_1=e_1$, take
$$
 b_\pm=(-e_3\pm 2t e_2)/\sqrt{1+4t^2}.
$$
Then the sum of the two $a_0$ products and the difference of the two $a_1$ products is $2\sqrt{1+4t^2}>2$. For factorized conditional means of magnitude at most one this sum is bounded by $|B_++B_-|+|B_+-B_-|\le2$ before averaging over the common variable. At half exchange the rational choices $(-3e_3\pm4e_2)/5$ already give $14/5$. This is a conditional obstruction. If only a zero-mean polygon is preparable and $h$ is inaccessible, one cannot sort the observations into those subensembles by assumption. The averaged product then has tensor $-t C(k)$, whose four terms in that inequality are each bounded by $1/2$. No observed Bell violation follows from the conditional calculation alone.

**Repeatability.** Replaying a stored bit can be perfectly repeatable. Independent new readings of the same hidden direction can violate the polygon rule even when each new meter is correct. More generally the refinement result restricts any further compatible history following the terminal pair. It says little about alternative experiments where the first pair was never read. For example at half exchange with $k=0$, feeding the two output means $h/2,h/2$ into another contact as a *fresh product* predicts $(a\cdot h)^2/4$ on common axes, which leaks. Carrying the correlation forward under the proposed rotation instead gives a full interchange after two such contacts and zero common-axis product. A memory that simply discards both original preparations on recontact and emits a fixed fresh pair is a different continuation consistent with all the single-contact laws and source affinity, if no recontact calibration is imposed. It need not be reversible.

**When the exchange itself is fixed.** Suppose the complete operational data at a later contact are just the two means $H,K$ and a common product tensor $T$, and the same transformation is affine on a convex domain of these data containing all pure product inputs. These assumptions include absence of any extra preparation-history label affecting later operations. Products $(1,h)\otimes(1,k)$ span the sixteen real coordinates including normalization. For example choose four affinely independent unit directions on each side, and form all sixteen pairs. Hence the single-product result has a unique affine extension
$$
 H'=qH+rK-tw,\qquad K'=rH+qK+tw,\qquad
 T'=qT+rT^T+t C(H-K),\qquad
 w_i=\sum_{j,l}\epsilon_{ijl}T_{jl}.
$$
It preserves $H+K$ and the symmetric part, and rotates $(H-K,w)$ through twice the contact angle. The signs follow from $w=h\times k$ on products. This extension presupposes the operational domain and its closure under the contacts in use. One consistent domain is positive trace-one matrices in the coordinate dictionary with conjugation by $U$, now explicitly an extra benchmark. A domain of all arrays giving nonnegative local product tests need not be closed under the extension. Take $H=K=0,\ T=C(e_3)+e_3e_3^T$, an orthogonal matrix giving nonnegative product tests. At half exchange $w=2e_3$ makes the two outputs opposite pure vectors, while $T'=e_3e_3^T$ has equal-axis product $+1$ there, impossible for those marginals. The purported $p_{+,-}$ on that axis is $-1/2$. Thus domain closure is substantive. No microscopic law, choice of allowed controls, absence of environmental access, or fundamental reversibility follows from the extension calculation.

## Record and limits

Run `python3 -IB joint.py` with the Python standard library and exact rational arithmetic. It checks both signs of the coherent term, selected finite frequencies and squared errors, the two alternative examples, the interior reset, the routing difference, a conditional Bell sum and the polynomial ranks described above. Supplementary checks cover the second-port segment gap, a refinable pair, the axial branches and failure of domain closure. These are regression checks for the proofs. They cannot establish that an actual source can be conditioned on a specified $h$, or that a retained port is physically available without extra leakage.

In particular, attempted deductions from preserving the symmetric tensor alone, from matching all observed polygon averages, and from independent choice of settings all fail by the examples. A mixed partner without preparation equivalence, a protocol with noninterchangeable ports, or only a sparse set of accessible commands can evade the respective results. At a fixed pure partner the finite bound test supplies one way to close the gap. The separately affine argument supplies another using only a single command pair. Deciding which physical premise is realized, how the required update is mediated when settings are late, and how one-use behavior arises in a contact with an environment remain open.
