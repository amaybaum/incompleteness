# Local entropy budgets for complete heralded observations

**Author paper result.** The KL divergence of the complete attempted record is bounded by the relative-entropy cost of the local input law. The bound is attained for every supported target of an unrestricted deterministic arm. For fixed noisy arms, attainment requires that the output likelihood ratio be constant over all outcomes possible from a given reference stock state. Across selectable arms, those constants must agree for the same stock state. The frozen three-state control requires an extra $\log 2$ of stock cost when the ready sets differ, and attains the bound when they agree.

**Execution.** Issue #914, PR #1888, preregistration `24991fbd81b9dfb3181e8399708fd553d23127b0`. The exact accepted plan has SHA-256 `89b3a65a1d02d1382aae33c4a025d9c3d326567997efd019ed215d352bdb8065`. The owner activated it at 19:24:51 UTC on 2026-12-10 with a 70-minute cap. This result uses paper proofs and zero computational trials. The independent result review is pending. [Activation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7597753791) · [PR #1888](https://github.com/amaybaum/incompleteness/pull/1888) · [Frozen plan](https://github.com/amaybaum/incompleteness/blob/24991fbd81b9dfb3181e8399708fd553d23127b0/verification/programmes/oi-qm/reconstruction/local-entropy-budgets-914-20261210/PLAN.md#L11-L31) · [Independent plan verdict](https://github.com/amaybaum/incompleteness/blob/24991fbd81b9dfb3181e8399708fd553d23127b0/verification/programmes/oi-qm/reconstruction/local-entropy-budgets-914-20261210/PLAN-REVIEW.md#L5-L9)

The Bernoulli readiness ceiling and the finite causal localization under an invariant reference are already in PREP-REGRESS-1. The accepted RET-RING cost $d_W\log q$ concerns its fixed two-slot holder and first feasible run. We use natural logarithms throughout. [PREP-REGRESS-1, Nodes 2.4 and 2.6](https://github.com/amaybaum/incompleteness/blob/228fb382515801a855e3271df48aab598eab907b/verification/programmes/oi-qm/reconstruction/prep-regress-1-20261119/RESULT.md#L330-L382) · [Accepted RET-RING proof](https://github.com/amaybaum/incompleteness/blob/5060485a758368e45d4747b38d5da3c48b3f29ae/verification/programmes/oi-qm/reconstruction/ret-ring-lower-bound-1794-20261210/RESULT.md#L1-L15)

## 1. Finite causal domain and transported reference

Declare a finite-deadline complete record $Y$ on a finite alphabet. Use as $X$ the data on the finite union of initial domains needed to generate it under every allowed history. This includes every possible stop through the deadline, downstream effects of feedback, and every physical control field that can affect any recorded status or payload. A local rule on an infinite carrier is sufficient when this union is finite. Any additional controlling data must be included or governed by a conditional law common to both comparisons. The same arm, feedback rule and stopping rule give one kernel $K(y\mid x)$ for both laws. Deterministic readout $F$ is the special case $K(y\mid x)=\mathbf 1_{\{y=F(x)\}}$. This factorization works with a non-bijective global update.

An independent seed of fixed law $\lambda$ can be integrated into $K$, or included explicitly with joint laws $\alpha\otimes\lambda$ and $\beta\otimes\lambda$. In the latter representation the seed law and independence are constraints on any candidate input tilt. The augmented input divergence is still $D(\alpha\|\beta)$. Account for any varied or correlated stock and control fields in the joint input law with the declared independence constraints.

Write $\beta$ for the reference input law and $\alpha$ for the comparison input law. Define

$$
P(x,y)=\alpha(x)K(y\mid x),\qquad Q(x,y)=\beta(x)K(y\mid x),\qquad
p=\alpha K,\quad b=\beta K.
$$

The comparison on records uses $b$. A separately chosen output reference can replace it in this calculation once equality with $\beta K$ is shown. For a fixed-tick coordinate readout, if $\beta$ is the input marginal of a law invariant for the declared evolution, $\beta K$ equals the corresponding coordinate marginal of that law. A stopped or multitime transcript uses the distribution of that transcript under the reference process.

On finite alphabets, finite input cost means $\alpha\ll\beta$, in which case $p\ll b$. Expand the same joint KL first by the input and then by the output. The conditional kernels given $X$ coincide, so

$$
D(\alpha\|\beta)=D(P\|Q)
=D(p\|b)+\sum_{y:p(y)>0}p(y)D\bigl(P(X\mid y)\|Q(X\mid y)\bigr).
\tag{1}
$$

Thus $D(p\|b)\le D(\alpha\|\beta)$, with equality at finite cost exactly when $P(X\mid y)=Q(X\mid y)$ for every $p$-positive record. Terms on zero comparison mass are omitted. Any target with positive mass on a reference-null record requires infinite input cost if it is reachable at all. Input mass outside $\operatorname{supp}\beta$ already has infinite cost. Equation (1) is a finite-cost gap identity.

## 2. Sharpness for a prescribed complete law

Let $B=\operatorname{supp}\beta$ and prescribe $\tau\ll b$. Define $g(y)=\tau(y)/b(y)$ for $b(y)>0$, including $g(y)=0$ when $\tau(y)=0$. The only joint law with output $\tau$ that can make (1) an equality is the reference-posterior lift

$$
J_\tau(x,y)=\tau(y)Q(x\mid y)=\beta(x)K(y\mid x)g(y),
\qquad
\alpha^*(x)=\sum_y J_\tau(x,y).
\tag{2}
$$

Set $J_\tau(x,y)=0$ on $b$-null outputs. For any input $\alpha\ll\beta$ with output $\tau$, equality is equivalent to

$$
\frac{\alpha(x)}{\beta(x)}=g(y)
\quad\text{for every }x\in B\text{ and }y\text{ with }K(y\mid x)>0.
\tag{3}
$$

For $\tau(y)>0$ this follows by comparing the input posteriors. For $b(y)>0$ and $\tau(y)=0$, (3) follows from $\sum_x\alpha(x)K(y\mid x)=0$ and nonnegativity. Conversely (3) gives $\alpha(x)K(y\mid x)=J_\tau(x,y)$ on every pair with positive reference mass, which gives the target and posterior equality. In particular, (2) retains the fixed kernel exactly when $g$ is constant on the outputs possible from each $x\in B$. If that condition holds, multiplying $\beta(x)$ by the row constant gives the unique equality input. Normalization follows from $\sum_{y:b(y)>0} b(y)g(y)=1$.

For a deterministic arm, each $x\in B$ has one output, so the row condition is automatic. The lift $\alpha^*(x)=\beta(x)\tau(F(x))/b(F(x))$ on $B$ is the unique minimizer of $D(\alpha\|\beta)$ subject to $\alpha F=\tau$ at finite cost. Its cost is $D(\tau\|b)$. This optimization permits any law on $B$. If the input is subject to a supply or independence constraint, the lift must also satisfy that constraint.

For a fixed stochastic arm, a target is reachable at finite cost exactly when it is a convex combination of the rows $K(\cdot\mid x)$ for $x\in B$. This is the finite input equation $\alpha K=\tau$. For a reachable target, the feasible laws form a closed subset of the probability simplex on $B$, where $D(\alpha\|\beta)$ is continuous. The minimum is therefore attained and is strictly above $D(\tau\|b)$ when $g$ fails the row condition.

**Fixed-noise control.** Let $X$ be a bit, let $\beta$ be fair and let $Y$ be $X$ flipped with independent probability $1/4$. Then $b$ is fair and $p(1)=1/4+\alpha(1)/2$. The target $\tau(1)=3/4$ forces $\alpha=\delta_1$, with minimum cost $\log 2$. Its output cost is

$$
D(\tau\|b)=\tfrac34\log(3/2)+\tfrac14\log(1/2)
=\tfrac34\log 3-\log 2<\log 2.
$$

Both outputs occur from each reference input and their target ratios are $g(0)=1/2$ and $g(1)=3/2$. The lift (2) has stock marginal $\alpha^*(1)=5/8$, which gives $p(1)=9/16$ through the fixed kernel. The attainable output biases lie in $[1/4,3/4]$ even though both reference output masses are positive.

**Reset control.** With a deterministic reset to $0$ and a fair input reference, the transported reference is $\delta_0$ and every input gives that output. The output divergence is zero. For $\alpha=\beta$ the input cost is also zero, while comparing the output to a fair bit would give $\log 2$. The fixed fair output reference would require a separate marginal-preservation argument.

## 3. Herald, payload and every attempted outcome

In a fixed arm use $Y=(H,Z)$. The status record $H$ includes readiness, unreadiness, rejection, lost report, deadline or failed contact wherever applicable. The payload $Z$ retains continuing and terminal reports or records and uses a distinct missing-value symbol $\bot$. Partition the complete outcomes into the declared success event $S$ and its complement $S^c$. The success-record law includes every remaining distinction within $S$, including successful status histories if there is more than one.

Let $s=p(S)$ and $r=b(S)$. Write $\nu=p(\cdot\mid S)$ and $\xi=p(\cdot\mid S^c)$ for the two conditional record laws, and $b_S,b_{S^c}$ for the reference conditionals. The chain rule for the partition gives

$$
D(p\|b)=D\bigl(\operatorname{Bern}(s)\|\operatorname{Bern}(r)\bigr)
+sD(\nu\|b_S)+(1-s)D(\xi\|b_{S^c}).
\tag{4}
$$

When only $s$ and the conditional success law are prescribed, the minimum over complete output laws is

$$
D\bigl(\operatorname{Bern}(s)\|\operatorname{Bern}(r)\bigr)+sD(\nu\|b_S).
\tag{5}
$$

For a finite value, the minimizing law $\tau^*$ puts mass $s$ on $S$ distributed as $\nu$, and any remaining mass on $S^c$ distributed as $b_{S^c}$. If $p(S^c)>0$, attaining (5) requires the entire conditional failure law to equal $b_{S^c}$, including the relative masses of distinct failure statuses and their reports. If extra failure status probabilities or records are prescribed, resolve those branches further by the chain rule and retain their corresponding divergence terms.

In (4) and (5), omit a conditional term if its comparison branch mass is zero. Thus $s=0$ leaves $\nu$ immaterial and $s=1$ leaves the conditional failure law immaterial. A branch with positive comparison mass and zero reference mass gives infinite divergence, including $s>0$ when $r=0$ and $s<1$ when $r=1$. A positive-mass branch whose prescribed law charges a reference-null record also gives infinite divergence.

By (1) the bound (5) applies to the input cost. At finite cost it is attained exactly when the output law is $\tau^*$, its reference-posterior lift preserves the fixed kernel, and the lifted stock satisfies any input constraints. In particular, an unrestricted deterministic arm attains it. If several arms only prescribe success probabilities and conditional success laws, the weighted sum of their finite bounds (5) is attained exactly when their respective minimizing complete laws have one common admissible lift as in Section 4.

**Rare-herald control.** A baseline with small $r>0$ has full attempted law $r b_S+(1-r)b_{S^c}$ on disjoint outcome branches. Prescribe $s b_S+(1-s)b_{S^c}$ for $r<s\le1$. The conditional success KL is zero and the full record divergence is $D(\operatorname{Bern}(s)\|\operatorname{Bern}(r))>0$. For $s<1$ both branches have positive probability in both laws. At $s=1$ the cost is $\log(1/r)$ and the failure records have zero comparison probability. In a deterministic arm the equality input has density $s/r$ on $\{x:F(x)\in S\}$ and $(1-s)/(1-r)$ on the complement. At $s=1$ it is the reference stock conditioned on the successful inputs.

Under postselection of a baseline experiment, the selected reports have law $b_S$ and their fraction among attempts is $r$. The complete attempted law in that experiment is $b$ and has divergence zero relative to itself. An actual preparation that supplies a different $\alpha$ gives $\alpha K$ on all attempts, and the success-rate term scores that change. Relabelling the same records must apply the same map to the comparison and its reference. A physical source for the conditioned stock or an executing herald requires separate evidence.

## 4. One independent stock across complete labelled arms

Let $A=a$ label the selectable arm or calibrated input alternative, with fixed positive weights $w_a$ summing to one and the same in both comparisons. The stock domain includes the input coordinates needed by all arms. The stock and $A$ are independent under each comparison, with reference stock $\beta$ and comparison stock $\alpha$. Each fixed arm $K_a$ may have its own complete record alphabet. Use all attempted outputs with $A$ retained, and put $p_a=\alpha K_a$ and $b_a=\beta K_a$. The masses of $(a,y)$ are $w_a p_a(y)$ and $w_a b_a(y)$ in the respective laws, so

$$
D(P_{A,Y}\|Q_{A,Y})=\sum_a w_aD(p_a\|b_a),
$$

and, at finite input cost, applying (1) within each arm gives

$$
D(\alpha\|\beta)-D(P_{A,Y}\|Q_{A,Y})
=\sum_a w_a\sum_{y:p_a(y)>0}p_a(y)
D\bigl(P_a(X\mid y)\|Q_a(X\mid y)\bigr).
\tag{6}
$$

Here $P_a,Q_a$ are the stock–record joint laws in arm $a$. The single stock cost bounds the labelled divergence. Since every $w_a$ is positive, finite equality holds exactly when the conditional input posteriors agree at every comparison-positive complete record in every arm. The weights are the assignment probabilities on all attempts. Conditioning on success could reweight them by the arm-specific success rates.

For prescribed complete laws $\tau_a\ll b_a$, define $g_a(y)=\tau_a(y)/b_a(y)$ on positive reference outputs. Equivalently, equality with a shared stock holds exactly when there is one $f(x)$ on $B$ with

$$
f(x)=g_a(y)\quad\text{for all }a,\ x\in B,\ y\text{ with }K_a(y\mid x)>0.
\tag{7}
$$

Then $\alpha(x)=\beta(x)f(x)$ on $B$ realizes all the targets. Normalization follows from $\sum_{x\in B}\beta(x)f(x)=\sum_{y:b_a(y)>0}b_a(y)g_a(y)=1$ using any arm. For deterministic arms $F_a$, the single-arm lifts have likelihood ratios $\tau_a(F_a(x))/b_a(F_a(x))$. Shared attainment requires that they agree at every $x\in B$. In a stochastic arm, its own row condition must hold and the row constants must agree across arms. This is the same as requiring that each reference-posterior lift preserve its arm kernel and that all lifted stock marginals coincide.

A shared stock at finite cost exists exactly when the target tuple $(\tau_a)_a$ is a convex combination of the tuples $(K_a(\cdot\mid x))_a$ for $x\in B$, with one set of coefficients across arms. If the target tuple is feasible and (7) fails, the minimum cost on the closed common feasible set is strictly above the labelled output divergence, by (6) and continuity on the simplex on $B$. Any additional physical constraint on the candidate stock further restricts these choices.

**Shared-stock gap and attainment controls.** Take $\beta$ uniform on $\{0,1,2\}$ and deterministic ready sets $S_1=\{0,1\}$ and $S_2=\{1,2\}$. In each arm the complete alphabet has a ready record with a fixed payload and an unreadiness record with payload $\bot$. Each baseline assigns $2/3$ to ready and $1/3$ to unreadiness. Require ready with probability one in each arm. Their unique single-arm lifts are the respective uniform laws on $S_1$ and $S_2$. Each costs $\log(3/2)$, and the labelled output divergence is $\log(3/2)$ for any positive weights. A common law making both ready has support in $S_1\cap S_2=\{1\}$, so it must be $\delta_1$ and costs $\log 3$. The gap is $\log 2$. If both ready sets are $\{0,1\}$, the uniform law on that pair attains the labelled bound $\log(3/2)$ in both arms. The unreadiness records stay in the score in both controls.

## 5. Causal line bound and matched-marginal controls

For the advisory line example, take a $q$-ary two-slice rule with the next value at each site determined by the radius-one current slice and its own previous value. For $k$ consecutive sites and a fixed tick $T\ge1$, the current slot at time $T$ uses the slice at time $0$ out to distance $T$ and the slice at time $-1$ out to distance $T-1$. This follows by induction from the recurrence, starting with distances one and zero at $T=1$. The previous output slot at time $T-1$ fits inside those domains. The padded input domain $C_T$ has $(k+2T)+(k+2T-2)=2k+4T-2$ phase coordinates. The fixed-tick output block has $2k$ coordinates. A fuller transcript uses the domain required by its own additional fields. [Advisory §§3.1–3.3](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7596688569)

For the advisory update of the form $x_j(t+1)=f_j(x(t))-x_j(t-1)$ on a finite abelian alphabet, the product uniform law on the two slices is invariant. Conditional on the current slice, the previous values are independent uniform and are negated and translated at each site into the next values. The new current field is therefore product uniform and independent of the old current field, which becomes the previous slice. This proves the marginal agreement for a block on the line. On a finite ring, bijectivity also proves invariance. Write $u_{C_T}$ and $u_R$ for the product uniform laws on the input domain and output block. [Advisory theorem and applicability](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7596688569)

If $D(\alpha_{C_T}\|u_{C_T})\le\delta|C_T|\log q$ and the output deficit is at least $2k\eta\log q$ with $\eta>\delta>0$, data processing gives

$$
2k\eta\le\delta(2k+4T-2),\qquad
T\ge \frac{k(\eta-\delta)}{2\delta}+\frac12.
$$

This is an ensemble bound. Under the stationary reference, a particular ready pattern can have positive probability at any fixed tick, even at zero initial deficit. At one declared tick, if the budget on $C_T$ is the sole input constraint, the deterministic lift realizes any block target whose divergence fits that budget. Whether a physically specified preparation class supplies a lift and attains the time bound remains open.

The density hypothesis concerns the joint input law. For a product reference $u_{C_T}=\bigotimes_j u_j$, splitting the logarithm gives

$$
D(\alpha_{C_T}\|u_{C_T})=\sum_jD(\alpha_j\|u_j)
+D\left(\alpha_{C_T}\middle\|\bigotimes_j\alpha_j\right).
$$

Product input over the phase coordinates with each marginal deficit at most $\delta\log q$ is sufficient. The correlation term can dominate under other input laws. In the #1838 controls, take $N$ sites in the three-dimensional ternary wave, and a product reference of uniform site pairs. The independent ternary pairs have zero deficit on the $N$ sites. The law with one uniform pair shared across all sites has the same uniform one-site pair marginals, and its $9$ equally likely configurations among $9^N$ give joint deficit $(N-1)\log 9$. Both laws are stationary. In the shared case the six-neighbour sum of a homogeneous current value vanishes in $\mathbb F_3$, so the common pair evolves by $(U,V)\mapsto(-V,U)$. For the current-value indicator $\mathbf 1_{\{x_i(T)=1\}}$, both block averages have mean $1/3$. The independent law gives variance $2/(9N)$, and the shared-pair law gives $2/9$ because all indicators are identical. The matched marginals allow both divergence values and both concentration behaviors. [#1838 matched stationary controls](https://github.com/amaybaum/incompleteness/blob/f5b9caa5ebef92d6cdeda8cdbaa8021c031d9741/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-CONCENTRATION-RESULT.md#L47-L62)

## Disposition

The reference law and admissible stock class are inputs to this conditional budget. The remaining physical question is whether a source can supply an admissible stock law before the input or arm is chosen. Native use requires separate evidence for the source, the fixed physical interaction and the executing herald, including the unsuccessful and continuing records. Physical measurement sourcing remains **NOT PASSED**. No new physical premises are adopted.
