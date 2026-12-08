# Finite row support suffices for the measurable-carrier channel and factorization implications

Accountable Issue #914, FINCAP-DEP row R-I18mc. Carry out the accepted plan against Main 3.2.1 at eea54753cd02da463b69a78965bfefadc9203c7d. The executed plan has SHA-256 c7158a9ed0dd67e7079fdbb2e1e455642079264ac096cda56d653fb1818b57e7. [Main §3.2 corollary](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/papers/Main.md#L348) · [Plan acceptance](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7513973390) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7514336547)

| Part | Result | Evidence layer |
| --- | --- | --- |
| (b) | Under normalized finite row support, all the matrix-unit coefficients define one trace-preserving completely positive map on the trace class of $\ell^2(V)$ at each time. Its diagonal law holds at every root. | Paper proof, including the extension to a nonseparable carrier |
| (c) | Under the same hypotheses, one positive trace-preserving divisor of those channels induces one row-stochastic array factoring the visible laws at every root. Failure of that stochastic factorization excludes the positive divisor. | Paper proof |

## Hypotheses

Let $V$ be a measurable visible carrier with measurable singletons, $H$ a measurable hidden carrier and $\rho$ a probability on $H$ shared across roots. Let $F$ be a measurable map on the product and write $F^t(x,h)=(A_t(x,h),K_t(x,h))$. Fix a finite window $0,\ldots,r$. For each positive time in this window and each $h$, $x\mapsto F^t(x,h)$ is injective. For each $x,y,t$ the event $K_t(x,h)=K_t(y,h)$ is measurable. For each root $x$ and time $t$, assume a finite $S_{x,t}\subset V$ such that $\rho\{h:A_t(x,h)\in S_{x,t}\}=1$. This is FC1 for the rooted laws. In particular, $\Gamma_t(x,b)=\rho\{h:A_t(x,h)=b\}$ is nonnegative, vanishes off $S_{x,t}$ and has sum one. [FINCAP-MIN definition](https://github.com/amaybaum/incompleteness/blob/c3181af1cf145ac374a03f1ac131d28785b0b46d/verification/audits/foundations/fincap-min-914-20261206/lean/FinCapMin.lean#L37)

## (b) Construction on the whole trace class

Fix $t>0$. For a finite nonempty input set $E\subset V$, put $W_E=\bigcup_{x\in E}S_{x,t}$. The intersection of the full-mass events for $x\in E$ has mass one. On it there are finitely many possible pairs $(a,\mathcal C)$, where $a:E\to W_E$ is the output map and $\mathcal C$ is the partition of $E$ by equality of the hidden output. Each pattern cell is measurable. One obtains it by intersecting the full-mass event with the singleton-output events and the hidden coincidence events or their complements for the relevant pairs. The cells partition a full-mass set. Let $w_{a,\mathcal C}$ be their probabilities.

On a pattern cell with positive weight, $a$ is injective on each class $C\in\mathcal C$: equal visible and hidden outputs at two inputs in $C$ would contradict slice injectivity. For that pattern and class put

$$
B_C=\sum_{x\in C}|a(x)\rangle\langle x|\colon \ell^2(E)\to\ell^2(W_E).
$$

Then $B_C^*B_C$ is the projection onto the input basis vectors in $C$ and $\sum_C B_C^*B_C=I_E$. The pattern map $X\mapsto\sum_C B_C X B_C^*$ preserves the trace by this identity and is positive at each matrix amplification by the same Kraus formula. The convex mixture with weights $w_{a,\mathcal C}$ defines a finite-block channel $\Phi_{t,E}$. In the mixed Kraus representation the operators are $\sqrt{w_{a,\mathcal C}}B_C$, so their squared products still sum to $I_E$.

Include the output block in $\ell^2(V)$ by its basis labels. For any $x,y\in E$ and $b,d\in V$, computation on a matrix unit gives

$$
\langle b|\Phi_{t,E}(|x\rangle\langle y|)|d\rangle
=\rho\{h:A_t(x,h)=b,\ A_t(y,h)=d,\ K_t(x,h)=K_t(y,h)\}.
$$

For $b$ or $d$ outside $W_E$, both sides vanish by the full-mass support condition. Elsewhere the finite mixture counts exactly the pattern cells satisfying the three equalities, up to the omitted null set. This formula is independent of the chosen finite supports and the other inputs in $E$. Hence the channels agree on shared input blocks after inclusion of their outputs. They give one linear map on the directed union of the finite input blocks.

### Density, bounded extension and complete positivity

Write $\mathcal K=\ell^2(V)$ and $S_1(\mathcal K)$ for its trace class with trace norm $\|\cdot\|_1$. The union of its finite basis blocks is trace-norm dense. A trace-class operator has finite-rank approximants by truncating its summable singular values. Each rank-one term $|\xi\rangle\langle\eta|$ can be approximated in trace norm by $|P_E\xi\rangle\langle P_E\eta|$, where $P_E$ projects onto a finite basis set. Indeed

$$
\big\||\xi\rangle\langle\eta|-|P_E\xi\rangle\langle P_E\eta|\big\|_1
\le \|\xi-P_E\xi\|\|\eta\|+\|P_E\xi\|\|\eta-P_E\eta\|,
$$

using the trace norm of a rank-one operator. Both vector errors can be made arbitrarily small by square summability. Compactness and summability of nonzero singular values give the finite-rank approximants without a separability assumption on $\mathcal K$. The same reasoning applies to $\mathbb C^m\otimes\mathcal K$ for every finite $m$.

Each block map is a contraction in trace norm on the whole complex matrix space. If its Kraus operators are $L_j$, stack them as the isometry $Uu=\sum_j L_j u\otimes e_j$. The trace dual sends a bounded matrix $Y$ on the output to $U^*(Y\otimes I)U$, of operator norm at most $\|Y\|$. Trace duality gives the contraction. At amplification level $m$ the Kraus operators are $I_m\otimes L_j$ and their squared products sum to the identity. The same argument gives a contraction there. The compatible block map therefore extends uniquely by continuity to $S_1(\mathcal K)$, and the trace is preserved by its trace-norm continuity. At level $m$, the extension agrees with $\operatorname{id}_{M_m}\otimes\Phi_t$ in the sense of acting by $\Phi_t$ on each of the $m^2$ blocks. These block extractions and inclusions are trace-norm bounded, so agreement on finite blocks implies agreement after completion.

For a positive trace-class operator $X$ at level $m$, the compressions by $I_m\otimes P_E$ are positive and converge to $X$ in trace norm as finite $E$ increase. To see convergence, approximate $X$ by an operator $Y$ in one finite block. For any larger $E$, the compression fixes $Y$ and its error on $X$ is at most $2\|X-Y\|_1$. The finite amplified channels take these compressions to positive operators. Their limits are positive because trace-norm convergence implies operator-norm convergence and the positive cone is closed in operator norm. This proves complete positivity. On each diagonal matrix unit the coefficient formula now gives precisely $\sum_b\Gamma_t(x,b)|b\rangle\langle b|$. At time zero the coefficients give the identity channel.

This construction takes finitely many full-mass intersections for each finite input block. It uses the same event formula when blocks are compared and yields one channel on all roots through completion.

## (c) One common stochastic divisor

Fix $0<s<t\le r$ and assume a positive trace-preserving linear map $\Lambda$ on $S_1(\mathcal K)$ satisfies $\Phi_t=\Lambda\Phi_s$. For each $b,c\in V$ set

$$
M(b,c)=\langle c|\Lambda(|b\rangle\langle b|)|c\rangle.
$$

For each $b$, $\Lambda(|b\rangle\langle b|)$ is positive trace class of trace one. Its diagonal entries are nonnegative and sum to its trace over the declared orthonormal basis, including for nonseparable $\mathcal K$. In the latter case the sum is the supremum of finite subsums. Equivalently, the compact positive spectral expansion has summable positive eigenvalues, and summation of the diagonal terms uses Parseval and nonnegative sums. Only countably many diagonal entries can be positive, since the sets above each threshold $1/n$ are finite. Thus $M$ is row-stochastic.

Apply the assumed factorization to each $|x\rangle\langle x|$ and take its $c,c$ entry. Part (b) at $s$ supplies a finite linear combination, giving

$$
\Gamma_t(x,c)
=\sum_{b\in S_{x,s}}\Gamma_s(x,b)\langle c|\Lambda(|b\rangle\langle b|)|c\rangle
=(\Gamma_s M)(x,c).
$$

The single map $\Lambda$ fixes the single array $M$ for all $x$. Hence lack of an all-roots stochastic factor excludes $\Lambda$. This is the algebraic stochastic-array condition in the plan, allowing countably supported rows. Measurability of a divisor as a function of its input would be an extra condition. At $s=0$, $\Gamma_0$ is the identity and $\Gamma_t$ itself supplies an array, so this pair contributes no obstruction.

## Fixed controls

| Control | Exact check |
| --- | --- |
| Finite visible carrier | Take $E=W_E=V$, enlarging the output block if necessary. Pattern cells and Kraus maps reduce to those of Main’s corollary. For the two-state swap $F(x,h)=(h,x)$ with hidden prior $\delta_0$, $\Phi_1(X)=\operatorname{Tr}(X)|0\rangle\langle0|$ and $\Phi_2$ is the identity. Step one sends both roots to $0$, while step two separates them. An array for each root individually can set its row at $0$ to that root’s point mass. One common row at $0$ cannot serve both. |
| Uncountable visible carrier, differing null sets | Let $V=H=\mathbb R$ with an atomless hidden probability. At fixed $h$, swap $h$ and $h+1$ and keep all other visible values and $h$ fixed. The swap is defined on Borel graphs and is a measurable involution. The exceptional hidden inputs at a fixed $x$ are $h=x$ and $h=x-1$. The visible law at each root is $\delta_x$, with union of its supports all of $V$. At odd times every $h$ changes some input, so there is no common conull set where all outputs agree with the point-mass representatives. For each finite input set the exceptions are null, and the coefficient construction gives the identity channel. |
| Diffuse row | On the circle with uniform hidden probability let $F(x,h)=(x+h,h)$. At step one everything is measurable and slice injective, yet each output singleton has probability zero. The set of positive singleton masses is empty and has total mass zero. A trace-one positive operator cannot have that diagonal on this basis. This control fails the full-mass FC1 hypothesis as required. |

## Verification status and boundary

The approved existing-toolchain check found no local Lean, Lake or elan command and no built Mathlib in the checked workspace. The finite matrix-unit computation, contraction, density and amplification passage, divisor argument, and controls are given here as paper proof. This execution uses the approved paper fallback. Independent result review is pending.

This resolves the proposed FC1 replacement for the two scoped implications at the paper layer. The proof takes P-indivisibility as input and leaves the separate near-return sourcing problem as recorded. FINCAP-DEP’s all-roots finite-dimensional Barandes dependency and KEEP disposition, posit (xv), and the other unresolved rows keep their stated standing. Any kernel formalization of the finite-block algebra or the analytic extension requires the appropriate toolchain and approval. [FINCAP-DEP scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7489893199)
