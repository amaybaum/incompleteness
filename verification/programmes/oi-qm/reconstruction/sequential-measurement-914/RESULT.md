# A calibrated first reading does not determine the next one

**Q3 · [Question](SCOPE.md) · [Contact and predictive law](LAW.md) · [Qubit comparison](BENCHMARK.md) · [Certification boundary](VERIFY.md)**

**Goal link (§A.47).** Under #914, #1723 and #1973 M1–M4, can the physics of acquisition select the quantitative quantum trade-off? In this classical candidate the same interaction moves the pointer and rotates the pulse. But a different initial momentum spread changes the rotation without changing either meter's response to its input. Even after optimizing all controls, **no one stock in the specified family has the qubit frontier**. A second obstruction is operational. A pair of accessible records can distinguish source mixtures that every single sign misses.

These are conditional statements about the [specified installation](LAW.md). The general proofs below are analytical, with conditional algebraic parts checked in Lean. No trials or search. Results about a qubit assume a different physical interface.

## 1. Predictions from the one contact

Write $g_i=(-1)^{x_i}$ for $i=0,1$. Use orthonormal $e_0,e_1$, pulse $(g_0 e_0+g_1 e_1)/\sqrt2$, requested axes, direct signs, identity exit, common B strength $u$, C strength one. For fixed $x,y,z$ set $L=1$ on repeats, $L=\cos(\kappa u)$ on crossed requests. Both signs of the kick have this same in-plane projection. Thus for signs $r,t$ the entire reserved table is

$$
P(r,t\mid x,y,z)=\tfrac14(1+r g_y u/\sqrt2)(1+t g_z L/\sqrt2).
$$

Each sign maps to one answer and its identical enabled, persistent payload, with no invalid flags. All other events have zero mass. Correct-answer and correct-write probabilities agree. B succeeds with $1/2+u/(2\sqrt2)$ on either request. C succeeds with $1/2+L/(2\sqrt2)$. Joint success is their product here, including after averaging since B's hit rate is constant. In particular

$$
 W_B=\tfrac12+\frac{u}{2\sqrt2},\qquad
 W_C=\tfrac12+\frac{1+\cos(\kappa u)}{4\sqrt2}.
$$

The two reserved devices at $u=1/2$ have the **same** first law pointwise, even off this square. So do their C readers on any common input by the rail integral in [LAW](LAW.md). They agree on repeats and separate on crossed reads. The two transverse factors are $\cos(1/2)$ and $\cos(1/4)$ respectively. Both exceed $\sqrt3/2$ since $1/2<\pi/6$. A full strength C read on an oblique in-plane axis $d$ has sign mean $(g_y d_y+g_{1-y}d_{1-y}\cos(\kappa u))/\sqrt2$, where $d_i=d\cdot e_i$. This also separates the stocks when the transverse coefficient is nonzero. A change in the actual outgoing carrier is necessary in these matched controls. The kick precedes the latch. Neither storing nor using the answer later produces that change.

**Use at the loads.** Hold hardware, queries, initial meters, all coins and the other input bit fixed. At B changing the requested bit switches the sign, answer and load on the central rail interval $|X_B|<u/\sqrt2$. At C it does so for $|X_C|<L/\sqrt2$ for either kick. Boundary ties have zero weight. Outside each interval the answer is constant across this paired intervention, even though it can be right by luck. Thus the fractions with this direct sensitivity are $u/\sqrt2,L/\sqrt2$ and jointly $u L/2$. Average over equal and unequal requests with their actual weights. On these intervals the writes are correct for both bit values. The raw conditional laws also differ after averaging the nuisance bit whenever these lengths are positive. Interrupting the sign path leaves a ready zero load without a completed operation. No zero contact is a sensing witness. This test separates a physical actuation path from a score.

For a general program use the full law, including invalid branches, in [LAW §3](LAW.md). For a fixed source selector seed producing two orientations, the sensitivity of a direct sign under the bit flip is half the absolute difference of the two rail shifts. For C take the two shifts **after the same realized B kick and exit rotation**, then average. With fixed decision coins additionally require two valid declarations that differ and enabled loads. Intersect the two station tests on the same trial when claiming both uses. For stochastic preparations this paired test needs the actual common implementation of the selector. A mean difference alone does not specify it. The score region below allows guesses and nulls. It makes no claim that all points give two causal services.

## 2. Best scores with free choices of the installed controls

Let $\beta=4(W_B-1/2)$, $\gamma=4(W_C-1/2)$. First give a sharp support theorem for **both designated stocks**, in fact $0<\kappa\le1$. For $p\ge0$ write $F(p)=\sup(p\beta+2\gamma)$. For the weight $\lambda<1$ on the first score the answer is $1/2+(1-\lambda)F(2\lambda/(1-\lambda))/8$. The pure first weight gives $1/2+\sqrt2/4$.

**Theorem.** With $r,s\ge0,\ r^2+s^2=1$, the exact support is

$$
F(p)=\max_{r,s}\left[r+s+
 \max_{0\le u\le1}(p r u+s\cos(\kappa u))+
 \max_{0\le v\le1}(p s v+r\cos(\kappa v))\right]. \tag{1}
$$

Section 3 gives an evaluation by endpoints and at most one descending root. An optimizer uses the four orientations $g_0r e_0+g_1s e_1$, axial contacts along the corresponding $e_i$, B strengths $u,v$, no exit rotation, direct signs and both C strengths one. Thus the cross terms really can be collected by a **single** C decoder per query. The fixed square in §1 need not optimize (1).

**Reduction.** Condition on a complete input-independent program. Replacing a null by a local binary answer preserves the outgoing carrier and the other score, and cannot reduce a positive weighted sum. The source means $m_i=\mathbb E[g_i\,s_{\rm in}]$ determine marginal scores. With the notation of LAW, a sign decision gives
$\beta=\sum_i A_i\cdot m_i$ and $2\gamma=\sum_{i,j}D_j\cdot T_i m_j$.
A binary decision multiplies its signed response by a factor of magnitude at most one and adds a constant independent of the bit, which cancels. Sum over B's declarations for C. The antipodal-pair argument of [BENCHMARK §3](BENCHMARK.md) applies to unit directions and their mixtures by exactly the same linearity. For support it suffices to take $m_0=r e_0,\ m_1=s e_1$. This step need not preserve a specified first score. Explicitly, $m_0+m_1$ and $m_0-m_1$ independently maximize their own linear terms at unit length. Orthogonality and normalization follow by addition and subtraction.

Consider one B request with own length $r$, other length $s$ (interchange on the other request), angle magnitude $d=\kappa u_i$, axial projection $t=|a_i\cdot e_i|$, $x=dt$, effective signal $w=u_i t$. The outgoing mean map conserves the axial component and contracts orthogonal components by $\cos d$. Consequently its norm on the own unit direction and an upper bound on the other are respectively
$$
 A=\sqrt{\cos^2 d+t^2\sin^2 d},\qquad B=\sqrt{1-t^2\sin^2 d}.
$$
Indeed the other squared projection is at most $1-t^2$. The exit rotation preserves norms. Even granting C the first request, this row contributes at most $r(pw+A)+sB$. Write $v,E,C$ for the corresponding effective signal, own norm and other bound on the second row. The relaxed total is
$r(pw+A+C)+s(pv+E+B)$.
This relaxation covers tilts out of the plane, unequal strengths, deliberately rotated outputs, asymmetric decisions and zero lengths.

**Why no tilt can improve the support.** Maximize this continuous relaxation on the compact parameter domain. Both coefficients are positive, so $r,s>0$ and
$$s(pw+A+C)=r(pv+E+B).$$
If $d>0$ and $x<d$, hold $x$ fixed. A small decrease of $d$ with $t=x/d$ adjusted remains feasible. At a maximum the left derivative in increasing $d$ must be nonnegative. In
$A^2=\cos^2 d+x^2(\sin d/d)^2,\ B^2=1-x^2(\sin d/d)^2$,
differentiate the row at fixed $w=x/\kappa$. Multiply the derivative by $AB d^3/\sin d>0$. This gives
$$rB(D+x^2 L)\le sA x^2 L,\qquad
D=d^3\cos d,\quad L=\sin d-d\cos d.$$
But $0<L=\int_0^d t\sin t\,dt\le d^3/3$ and $D\ge d^3/2$. Also $x\le w\le1$, $A,E\le1$ and $B,C\ge1/2$. The two necessary inequalities would imply
$$
rB(2x^2+3)\le2sA x^2,\qquad
s(2px+2A+1)\le2r(p+1+B).
$$
They contradict
$B(2x^2+3)(2px+2A+1)>4A x^2(p+1+B)$.
The difference's coefficient of $p$ is at least $x(2(x-1)^2+1)$ and its constant term at least $3/2-A$. See **TwoReads.maximizeAxial** in [Support.lean](Support.lean). This excludes the tilt for either row. A zero contact may use the same axial convention. The relaxation now gives (1), with the construction there attaining every support. No physical grant of $y$ to C is needed.

## 3. Evaluating the bound and realizing the frontier

Here is a scalar rule without a grid or assumed symmetry of an optimizer. Exchange labels to take $R=r/s\ge1$, set $b=p/\kappa$, $k=\sin\kappa$ and
$$
 f(z)=z\,\theta(z)+\cos\theta(z),\qquad \theta(z)=\arcsin(\min(z,k)).
$$
This is the maximum of $z\theta+\cos\theta$ on $[0,\kappa]$ by its derivative. The two B strengths are $\theta(bR)/\kappa,\theta(b/R)/\kappa$. For $p=0$ choose $R=1$ and both zero. Otherwise take the largest value of
$$
 J(R)=\frac{R+1+f(bR)+R f(b/R)}{\sqrt{1+R^2}}
$$
at $R=1$, the switch $R_0=\max(k/b,b/k)$, and the **last** root, if any, on $R\ge R_0$ of
$$
 G(R)=1+b\kappa+\cos\delta-R(1+\cos\kappa+b\delta)=0,\qquad
 \delta=\arcsin(b/R).
$$
The limit at infinity cannot beat this list since the last interval ends decreasing.

* If both strengths saturate, $J$ is a positive multiple of $(1+R)/\sqrt{1+R^2}$, decreasing for $R>1$.
* If neither saturates, put $w=(R-1)/(R+1)$. Then $J=H(w)/\sqrt{2(1+w^2)}$, where
$H=2+(1-w)f(b(1+w)/(1-w))+(1+w)f(b(1-w)/(1+w))$.
On this interval $f(z)=1+\sum_{n\ge1}c_n z^{2n}$ with positive coefficients by integrating $f'(z)=\arcsin z$ from zero. Each pair of terms uses $(1+w)^{2n}/(1-w)^{2n-1}$ and its reflection. Thus $H$ has an even power series with nonnegative coefficients. Absolute convergence and differentiation follow locally since $b(1+|w|)/(1-|w|)\le k<1$ using the interior analytic expression. For $w>0$ the derivative sign is that of $((1+w^2)H'-wH)/w$. Apart from its constant, every coefficient is nonnegative. It can turn from negative to positive only, so the maximum is at an endpoint.
* With one saturation $J'$ has the sign of $G$. Here
$G'=-1-\cos\kappa-b\delta+b^2(R^{-1}+R^{-3})/\cos\delta$.
Differentiating again cancels the positive term from $-b\delta$ against the derivative of $R^{-1}$ in the last term. The remaining terms are negative. Hence $G$ is strictly concave and eventually negative and decreasing. Only its last zero could give an interior maximum.

**The stocks differ even after optimization.** For $\kappa=1/2$ the square always suffices. To see this, write $\alpha=\theta(bR)$ and $\delta=\theta(b/R)$. The general derivative sign is that of $1+b\alpha+\cos\delta-R(1+\cos\alpha+b\delta)$. It vanishes at one. With neither saturation its derivative is
$$-1-\cos\alpha-b\delta+b^2[(1+R^2)/\cos\alpha+(R^{-1}+R^{-3})/\cos\delta]<0$$
since $bR\le1/2$ and both cosines are at least $7/8$. With one saturation and $R\le2$, the positive term in $G'$ is at most $(R+1/R)/(4\cdot 7/8)$ using $b/R\le1/2$. At $R\ge2$ on that branch, $G\le 2-R(1+7/8-1/4)<0$. Both-saturated monotonicity was already shown. Consequently §1 is the full upper curve for this stock, with every strength exposed or obtained at an endpoint. In contrast, for $\kappa=1,\ b=\sin 1$, $R_0=1$, $G(1)=0$ and
$G'(1)=-1-\cos1-\sin1+2\sin^2(1)/\cos1>0$
by the alternating bounds $5/6<\sin1<17/20$ and $1/2<\cos1<13/24$. Unequal encoding lengths and strengths strictly improve this weighted score. Enforcing the square by label symmetry would lose the optimum.

**Exact first score.** For fixed physical readers and source, the two maximum marginal scores are achieved together by the respective best local decisions (B cannot steer with its decision). Independent local invalidation gives the whole rectangle from zero to these maxima. Thus without a common lottery the region is the union of these rectangles, with their endpoints given by the marginal law. More explicitly, for each label use half plus half the absolute correlation of the sign with the requested bit, then average the two labels. Mixtures of source orientations enter via their four means in the closed unit ball, realizable by mixtures of two opposite orientations per input. This continuous finite-dimensional rectangle union is compact. Sharing an independent program seed adds the convex hull, also compact. It requires common control and storage for the setting index at the router and readers before the trial. No sharing of meter noise is used. Ideal angles, accurate switching and any lottery weights are charged controls. With only approximate settings the bounds persist and continuity gives approximations when such settings are dense. No exact optimizer follows for an arbitrary finite dial.

In the convex region the optimal second score for $\beta=4(W_B-1/2)\in[0,\sqrt2]$ is
$$\tfrac12+\tfrac18\inf_{p\ge0}[F(p)-p\beta].$$
This follows by separation of the compact downward-closed region, with the vertical edge taken by limit. At a corner of the support function mix the two extremes of its exposed face in the proportion fixing the first score. Each endpoint is attained by the maximizing controls above (or limits from either side). For $0\le W_B\le1/2$ C can reach $1/2+\sqrt2/4$ by bypass and B can degrade a fair guess. Exact and at-least constraints give the same upper value. Only the right end of a horizontal plateau is Pareto efficient. The remainder above chance is strictly decreasing for these stocks since (1) at $p=0$ requires equal lengths and both strengths zero for maximal C. First scores outside $[0,1/2+\sqrt2/4]$ are impossible. Without nulls the downward extension to zero need not hold. No equality with the convex region at unsupported pure settings is presumed.

## 4. The stock family versus the qubit

At maximum B the exact best C for **every** $0<\kappa\le\pi/2$ is
$$\tfrac12+\frac{1+\cos\kappa}{4\sqrt2}.$$
Indeed $\beta\le |m_0|+|m_1|\le\sqrt2$ by the two ball constraints and parallelogram identity. Equality forces both pair lengths one, orthogonal equal-length contrasts, axial full response and no loss on any relevant answer. Then the two outgoing norm bounds are $1,\cos\kappa$ and §1 attains them. This separates the optimal regions of the two designated stocks. For every $\kappa<\pi/2$ the value strictly exceeds the [one-qubit maximum](BENCHMARK.md) at this same B. This endpoint argument covers mixtures since every component must maximize B.

At $\kappa=\pi/2$, concavity gives $\sin(\kappa u_i)\ge u_i$, strictly inside. The row's cross bound obeys $B^2+w^2\le1$. Together with own norm at most one this gives exactly the disk hypotheses of the quantum support bound. Yet every interior tangent of that curve has **strict** slack. Equality with both weights positive would require $r=s=1/\sqrt2$, both effective signals equal to the target sharpness $0<\eta<1$, both cross bounds $\sqrt{1-\eta^2}$ and both own norms one, by the equality conditions of the sums of squares in [Response.lean](Response.lean). Cross equality forces actual strength one. Then own norm is $t=\eta<1$. Compactness excludes even an approaching sequence at that support. Thus no fixed stock gives the whole quantum boundary. A sharp interior envelope for $1<\kappa\le\pi/2$ is unnecessary for this exclusion and is left open.

**Matching scores is easier.** At either designated stock $\cos(\kappa u)\ge\sqrt{1-u^2}$ by $\sin(\kappa u)\le u$. After deriving the physical result one could attenuate C's answer correlation by $(1+\sqrt{1-u^2})/(1+\cos(\kappa u))$ with local independent coin flips to match both target scores at $\eta=u$. This deliberately uses the external curve. It neither predicts it nor gives an upper principle. Even the raw branch laws differ. For the ideal positive-square-root quantum instrument of [BENCHMARK §4](BENCHMARK.md), the expectation of the product of the signs is $\eta$ on repeats and zero on crosses. Indeed the signed sum of B's two maps has diagonal entries $\eta\rho_{++},-\eta\rho_{--}$ and zero off-diagonal in the B basis. Section 1 gives $u/2$ and $g_y g_z u\cos(\kappa u)/2$ respectively before degradation. An independent flip at C only scales these products. A mismatch with that strategy alone would leave other instruments open. It is the support proof that excludes the higher scores for the specified one-qubit links.

## 5. A sharp cost of hiding parity

**Which observer?** For B alone, equality of preparation laws on all installed single-sign experiments is equivalent to equality of first moments. Axes span the space. C alone sees the first moment after the actual upstream map (averaged over the unobserved query). A fixed channel can hide further distinctions. The family including bypass recovers the first-moment test. No feedback from the later scoring comparison is available. Holding or discarding a label after the load leaves both earlier scores unchanged.

For an equipped late observer receiving the two retained raw signs and settings, equality on **all** such procedures is equivalent to equality of first and second moments on the input direction. Sufficiency follows by expanding [the joint law](LAW.md) and applying any output processing or grouping. Necessity follows from the first read and repeating a common axis $n$ at full strength with identity exit. This gives
$$\Pr(r=t)=\tfrac12(1+\mathbb E[(n\cdot s_{\rm in})^2]),$$
where the second term inside parentheses is the expectation of the **squared projection**. Polarization recovers the whole second moment. Common seeds available to the observer require these equalities conditional on the seed, almost surely. The observer must never see the private source coin, score key or preparation tag. A two-contact adaptive policy using the first sign, if supplied, selects for each branch its same-prefix term from a fixed pair of settings. Multiplication by the policy probabilities and summation therefore preserve sufficiency. This neither adds a feedback route to the scored device nor permits equality claims for a third contact. After an outcome the input law is reweighted by its sign probability and the two kicked orientations are propagated. Even equality of initial first moments need not survive as equality of conditional means. At fixed input the sign and kick were independent.

**Reserved diagonal.** At $\kappa=1$, repeat $(e_0+e_1)/\sqrt2$ at strengths $1/2,1$. Even parity gives equiprobable opposite poles and odd parity gives zero projection. Each separate sign is fair in both mixtures. The equal-sign probabilities are $3/4$ versus $1/2$, with each equal branch half its group and likewise for the two unequal branches. B bypass gives $1/2$ in both. Erasing or denying access to either record before comparison removes this test if no copy or residual can be read. Physical erasure, export of the correlations and restoration of the incoming state are distinct operations. Alternatively, a second comparator at $X'=1$ has event probability $(u n\cdot s_{\rm in})_+/2$ for the same contact by interval length. On this diagonal the probabilities are $u/4$ and zero. It needs a real discriminator, latch and delivery route. It is beyond the baseline sign port.

**General bound.** Let $\Delta$ be the supremum of total variation between the even and odd parity laws over the permitted two-sign procedures including late comparison. Allow their settings to depend on the available program seed, with that seed recorded. For either station,
$$
 \big[4(W-1/2)_+\big]^2\ \le\ 1+2\Delta. \tag{2}
$$
In particular, if the mixtures are operationally identical for this menu neither score exceeds $3/4$. This requires no ontological noncontextuality postulate.

For a fixed program, both readers' effective bit contrasts have norm at most one by the contraction of $T_y$, averaging and the sign law. Complete nulls locally as above. The scaled excess is bounded by $|m_0|+|m_1|=a\cdot m_0+c\cdot m_1$ for suitable unit $a,c$, with any choice for a zero contrast. Let $(a+c)/2=A n$, $(a-c)/2=B l$, $n,l$ orthonormal, $A,B\ge0$, $A^2+B^2=1$, completing an unused axis arbitrarily. Then the bound is $A u+B v$ for $u=n\cdot(m_0+m_1)$ and $v=l\cdot(m_0-m_1)$. These are signed half-differences of the two even and two odd conditional means respectively. By averaging squares,
$$u^2\le q_e(n),\quad v^2\le q_o(l),\quad q_o(n)+q_o(l)\le1,$$
where $q$ is the conditional mean square in the indicated parity mixture. The equal-sign event gives $q_e(n)-q_o(n)\le2\Delta$. Cauchy proves (2), as in **TwoReads.parityBound** and **repeatEvent**. Average over shared programs by convexity of the squared positive part. The diagonalizing axes and the direction of the event comparison can be chosen per accessible program. In fact the single repeat test in this proof can use the program-specific $n$ and the same equal-sign event everywhere. If a public index cannot control that choice, the hypothesis about the menu must be rechecked.

**Sharpness for one score.** For $1/\sqrt2\le h\le1$ prepare opposite means $\pm h n$ for $00,11$ and $\pm h l$ for $01,10$, plus an independent private fair sign times $\sqrt{1-h^2}$ in the other direction of this plane in each case. These are unit preparations. Full reads along $(n+l)/\sqrt2,(n-l)/\sqrt2$ give scaled excess $\sqrt2 h$ at B, or at C after bypass. Parity means vanish. The second moment difference is $(2h^2-1)(nn^\top-ll^\top)$. Each joint sign entry therefore differs by at most $(2h^2-1)/4$, by the unit norms and contraction. This holds even with the second setting selected per first sign. Total variation is at most $(2h^2-1)/2$, attained by repeating $n$. Hence (2) is sharp for a marginal, with no assertion of simultaneous sharpness. The private randomized router and comparisons are charged.

This is why the [parity-oblivious inequality](https://arxiv.org/abs/0805.1463v2) and the classical one-bit test are different. On the coarse single-read menu the square hides parity in the averages and beats the one-bit bound. The late record test invalidates that equivalence for the larger operational theory. No exact contextuality claim for that theory follows from a coarse score. A genuinely one-bit emulation can send one fixed coordinate and forward it to both readers. Here a pole along $e_0$ controlled by the first bit and a repeated full axial read allows both to recover that bit and guess the other, scoring $3/4$ each. The excess obtained with other orientations excludes such a universal one-bit emulation of the accessible statistics. The continuous carrier and its available continuations already provide a classical explanation.

## 6. Physical audit and what the comparison leaves out

| Distinction | What enforces the accounting |
|---|---|
| Selection, old copies and common causes | Two fresh switches and a charged input-dependent orientation router before the questions. Pulse, mount, common frame, guide and calibration are additional resources. No trial tag, earlier copy, absolute phase, correlated local coin, controller state or selector imprint travels except through the direction. Shared input-independent settings are conditioned on. A preparation correlated with a question fails the comparison. |
| Memory, work and timing | Each site needs a fresh independent meter, momentum preparation, rail, trigger, sign latch, output and validity storage and an actuated local load. Signs can be held through the audit only with sufficient paid retention. Unknown borrowed cells are not used as free calibrated latches. Reset and renewal of these states and isolation between trials are supplied. With surviving prior correlations the same conditional preparation law would have to be justified anew. |
| Possible shortcuts | Pre-contact axes, programming, exit rotations and all their encodings are included. A second tap, split pulse, old message, routed reaction, timed delay, feedback rewrite, accessible initial rail value or meter momentum changes the port set or independence. Knowledge of the kick before exit could permit an inverse. This control is absent. Delayed latching cannot do it. No general ban on copying, reversible control or new channels was derived. |
| Residual information | The source, torque support, exit rotor, signed kick, discarded pulse and analogue rail may hold distinctions after departure. [The port and propagation hypotheses](LAW.md) exclude their delivery by the scoring cuts. A binary answer alone would not. The late comparison and the extra threshold need different hardware. Dumping or suppressing a record does not undo the earlier angular change. |
| Matched comparisons | The stock comparison fixes hardware, thresholds, orientations, clocks, calibrated rail and programs. It changes a momentum resource at both sites, with a factor four in the corresponding free kinetic term. It does not establish equal total cost. The optimal programs can also require different orientations and gains. Unresolved alignment and synchronizing costs limit an assertion of physical attainability beyond the ideal apparatus. |

A common rotation of all directions changes no probability. Reversing a sensing axis relabels the signs with a reversed kick distribution of the same law. Coincident source states, constant answers, zero strength and passage along an axis supply degenerate controls. The two independent initial meter variables have different jobs. A uniform rail gives the linear sensing law. A symmetric two-point momentum law gives the transverse cosine. The same generator couples both. No law here fixes one spread from the other. Narrowing the kick distribution towards zero preserves the acquisition curve in this idealized limit. A correlated or known initial meter would even change the conditioning argument.

## 7. Could the same interaction explain interference?

For two equally probable preparations at opposite poles of a *fixed* axis the best sign discrimination has $D=2P_{\rm guess}-1=u$. Even the whole translated rail gives the same total variation $u$ because the uniform intervals of length two overlap by $2-2u$. The independent momentum gives no further distinction on these inputs. This is a marker test on specified variables. The torque support and any readable preparation tag would require a new test. Denying delivery of the sign can reduce timely usefulness without changing either the pointer law or the angular kick. The first-reader code advantage also includes the preparation projection $1/\sqrt2$.

The mean transverse gain is $\cos(\kappa u)$. It is **not a measured visibility**. The contact has alternative orientations, a rotor angle, a marker and a discrete sign produced by an assumed random threshold offset. It has no specified routed pair of coherent modes, action-to-direction map, reversible splitter, relative path phase, recombiner, or phase-scanned port and sampling law. An azimuth and a rotation alone do not supply these. An identification would require one calibrated map of paths to poles, balanced phases to equatorial preparations and the interaction to a relative phase change, with all reference, reaction and additional variables accounted for. If a full transverse projection really produced unconditional probabilities $(1\pm\cos(\kappa u)\cos\phi)/2$, their contrast would equal the gain. That condition is extra. There is no test here of two actual optical devices with equal sequential scores and different fringes or the converse.

In the **external** ideal balanced lossless two-path comparison take normalized pure marker states with overlap magnitude $v$. Equal-prior optimal distinguishability is $\sqrt{1-v^2}$ from the two eigenvalues of the difference of the pure projectors. Coherent balanced recombination with no other dephasing gives port probabilities $(1\pm v\cos(\phi+\phi_0))/2$ after tracing out the marker, hence unconditional $V=v$ (compare [Englert](https://doi.org/10.1103/PhysRevLett.77.2154)). For the reference positive-root instrument the conditional marker components are $\sqrt{(1\pm\eta)/2}$ in opposite orders for the two paths. Their overlap is $\sqrt{1-\eta^2}$ and a ready sign-basis read attains $D=\eta$. Only with this matching, a common basis, the square source, unchanged longitudinal component and the corresponding second read does one obtain
$W_B=1/2+D/(2\sqrt2)$ and $W_C=1/2+(1+V)/(4\sqrt2)$ with balanced $D=4/5,V=3/5$. Extra random phase noise can reduce unconditional contrast without improving the marker. Losing a label changes accessible discrimination. Sorting by a surviving label requires summing the conditional port probabilities with their phase-dependent weights to recover the unsorted probabilities. Averaging conditional visibilities would be wrong.

The qubit disk comes here from the external matrix geometry and probability rule. The classical model also uses Euclidean geometry, supplied by its angular momentum hypothesis. Yet its pole sensitivity and transverse response can have $u^2+\cos^2(\kappa u)>1$. This excludes the proposed identification for such stocks, without testing a physical duality inequality on two paths. Ordinary probability addition over the meter branches requires no amplitude addition, multiplication of history amplitudes or Born selection. A smallest future discrimination would use one physically justified two-mode realization and calibration, then hold out both the next read and both unsorted ports under the same contact, with the phase and detector laws fixed independently. Charge the comparator and vary only late record delivery as a control for access. That experiment has not been performed.

**Scope.** L1 gives explicit implementations. L2 covers the installed controls for each specified stock. L3 covers the stated stock family with the same port, timing and preparation conditions. Derived consequences include the two-read law, support restriction, parity test and failure of the quantum frontier. Preparation laws, Hamiltonian, hardware, alignment and causal isolation are additional conditions. A universal one-bit simulation and an exact qubit frontier are incompatible with the respective higher scores. Physical sourcing, an independent law selecting the geometry and a common interference mechanism are unresolved. Neither L4 nor L5 follows. The underlying classical process does not exclude different effective regimes elsewhere. These results concern M1–M4 conditions and obstructions. No observable violation of quantum mechanics, full operational qubit, structural properness or M5 result is established.
