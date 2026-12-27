# Countable full-mass rows characterize the fixed-basis channel

This result addresses R-I18mc (b) and (c) under #914. The executed plan has SHA-256 `dc423b0226968c03e3ba128d623a86d951f4dbee22aaa0f8ade4b5680e89ea39`. [Main §3.2](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/papers/Main.md#L348) · [Execution authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7518815465)

| Question | Paper result |
| --- | --- |
| Necessity | Exact singleton probabilities in the diagonal of a positive trace-one output require countable full mass in each rooted law. |
| Sufficiency | Under the retained hypotheses, countable full mass at every root and time gives one trace-preserving completely positive map on the trace class of $\ell^2(V)$ at each time, with all the prescribed matrix-unit coefficients. |
| Divisor | A positive trace-preserving divisor for a fixed pair of times gives one row-stochastic array that factors the population laws at every root. |

Let $V$ be a measurable carrier with measurable singletons, $H$ a measurable hidden carrier and $\rho$ a probability on $H$ shared by all roots. Write $F^t(x,h)=(A_t(x,h),K_t(x,h))$ for the iterates of the measurable product update. Over the finite window $0,\ldots,r$, retain injectivity of $x\mapsto F^t(x,h)$ for each $h,t$ and measurability of each event $K_t(x,h)=K_t(y,h)$. Write $P_x=|x\rangle\langle x|$ and $\Gamma_t(x,b)=\rho\{h:A_t(x,h)=b\}$. The target coefficient of $\Phi_t$ is

$$
\langle b|\Phi_t(|x\rangle\langle y|)|d\rangle
=\rho\{h:A_t(x,h)=b,\ A_t(y,h)=d,\ K_t(x,h)=K_t(y,h)\}.
$$

The proposed condition means that for each $(x,t)$ there is a countable set of labels of full probability under $A_t(x,\cdot)$. It permits dependence of that set on both the root and the time.

## Necessity

For any positive trace-class operator $T$ on $\ell^2(V)$, the sum of its diagonal entries is its trace. On an arbitrary basis the sum of nonnegative entries means the supremum of finite subsums. To verify the identity on a nonseparable space, use the expansion $T=\sum_j\mu_j|u_j\rangle\langle u_j|$ over its positive eigenvalues. Compactness gives only countably many such eigenvalues with multiplicity. For a finite basis projection $P_B$, the diagonal subsum is $\sum_j \mu_j\|P_Bu_j\|^2$, bounded above by $\sum_j\mu_j$. Approximate any finite list of the $u_j$ simultaneously by a finite basis projection. Taking the supremum recovers every finite eigenvalue subsum and hence $\operatorname{tr}T$.

Apply this to $T=\Phi_t(P_x)$. Its diagonal is $\Gamma_t(x,\cdot)$ and its trace is one. Each set of labels with mass at least $1/n$ is finite. Their countable union $D_{x,t}=\{b:\Gamma_t(x,b)>0\}$ therefore carries the entire sum. Countable additivity on the pairwise disjoint singleton events gives $\rho\{h:A_t(x,h)\in D_{x,t}\}=1$. Conversely, countable full mass gives a singleton sum of one by the same additivity. Thus necessity uses positivity, normalization and the prescribed diagonal alone. It is a requirement of this fixed-basis encoding.

## Sufficiency

Fix $t>0$ and a finite input block $E\subset V$. For a finite output set $W\subset V$, let

$$
G_W=\{h:A_t(x,h)\in W\text{ for every }x\in E\}.
$$

Choose increasing finite $W_n$ by taking finite exhaustions of the countable full-mass sets for the finitely many $x\in E$. The union of the $G_{W_n}$ has probability one, so $\rho(G_{W_n})\to1$.

On $G_W$ there are finitely many patterns given by the visible assignment $a:E\to W$ and the partition of $E$ by equality of $K_t(x,h)$. Their cells are measurable by the retained singleton and coincidence hypotheses. In a positive-weight cell take a class $C$ in the partition and set $B_C=\sum_{x\in C}|a(x)\rangle\langle x|$. Slice injectivity gives distinct $a(x)$ within $C$, so $B_C^*B_C=P_C$ and $\sum_C B_C^*B_C=I_E$. As in #1822, the pattern channel $X\mapsto\sum_C B_C X B_C^*$ is completely positive and trace preserving. Embed its output in $\ell^2(V)$. Its contraction on the entire complex trace class at each finite amplification follows by stacking the amplified Kraus operators into an isometry and applying trace duality to the ensuing operator-norm contraction. The finite mixture $\Phi_{E,W}$ has these patterns' cell probabilities as weights, with total weight $\rho(G_W)$. [Reviewed finite-pattern and norm arguments](https://github.com/amaybaum/incompleteness/blob/415dd466242618a970699ca067ea87cb33c88f39/verification/audits/foundations/fc1-measurable-914-20261208/RESULT.md#L22)

If $W\subseteq W'$, each pattern in $G_{W'}$ whose assignment takes values in $W$ is exactly the corresponding cell in $G_W$. Its weight and embedded Kraus map agree. The difference $\Phi_{E,W'}-\Phi_{E,W}$ consists of the pattern channels on $G_{W'}\setminus G_W$ and has positive weights summing to the probability of this extra event. For every finite $m$ and every trace-class input $X$ on $\mathbb C^m\otimes\ell^2(E)$,

$$
\big\|(\mathrm{id}_{M_m}\otimes(\Phi_{E,W'}-\Phi_{E,W}))(X)\big\|_1
\le \rho(G_{W'}\setminus G_W)\,\|X\|_1 .
$$

In particular the sequence along $W_n$ is Cauchy in trace norm at every finite amplification and is contractive there. Its limits are entrywise amplifications of the limit at $m=1$ because the finitely many block extractions and insertions are trace-norm bounded. The positive cone is closed in trace norm and the trace of each truncated output is $\rho(G_{W_n})\operatorname{tr}X$. The limiting block map is consequently completely positive and trace preserving.

For $x,y\in E$, the truncated matrix-unit coefficient is the prescribed event probability intersected with $G_{W_n}$. Its error is bounded by $1-\rho(G_{W_n})$. Taking the limit gives the exact coefficient at every $b,d$, so the limit is independent of the chosen exhaustion. All coefficients agree when input blocks overlap. Uniqueness of a bounded operator from its basis coefficients makes the block maps compatible.

The finite basis blocks are dense in trace norm, including on $\mathbb C^m\otimes\ell^2(V)$. Truncation of the summable singular values first approximates a trace-class operator by finite rank. Each rank-one term can then be approximated by truncating its vectors to finite basis supports, using $\||u\rangle\langle v|\|_1=\|u\|\|v\|$. This works for nonseparable $\ell^2(V)$ as each vector is approximable by finite support. The compatible contractions extend uniquely by trace-norm continuity. Compressing a positive input to increasing finite basis blocks gives positive approximants that converge in trace norm by density and contractivity of compression. Their images prove positivity of the extension at every finite amplification. Trace continuity proves trace preservation. At $t=0$ the formula gives the identity channel. [Reviewed density and amplification arguments](https://github.com/amaybaum/incompleteness/blob/415dd466242618a970699ca067ea87cb33c88f39/verification/audits/foundations/fc1-measurable-914-20261208/RESULT.md#L40)

In particular,

$$
\Phi_t(P_x)=\sum_{b\in D_{x,t}}\Gamma_t(x,b)P_b
$$

in trace norm. Each finite input block uses a finite intersection of row events for each truncation. Compatibility uses equality of coefficients and yields one channel for all roots without a common conull event over those roots.

## Divisor

Fix $0<s<t\le r$ and one positive trace-preserving linear map $\Lambda$ satisfying $\Phi_t=\Lambda\Phi_s$. Define

$$
M(b,c)=\langle c|\Lambda(P_b)|c\rangle.
$$

The trace identity from necessity makes each row nonnegative with sum one because $\Lambda(P_b)$ is positive of trace one. Each row is therefore countably supported.

For a fixed root $x$ and a finite subset $B\subseteq D_{x,s}$, put $T_B=\sum_{b\in B}\Gamma_s(x,b)P_b$. The tail $R_B=\Phi_s(P_x)-T_B$ is positive. Positivity and trace preservation give

$$
\|\Lambda(R_B)\|_1=\operatorname{tr}R_B
=1-\sum_{b\in B}\Gamma_s(x,b)\longrightarrow0
$$

as $B$ exhausts that root's support. Linearity and the $c,c$ coefficient now give

$$
\Gamma_t(x,c)=\sum_{b\in D_{x,s}}\Gamma_s(x,b)M(b,c)
$$

for every $c$. The same $\Lambda$ determines the same $M$ before any root is chosen. Thus the equality holds on every finite collection of roots using that $M$ and simultaneously on all roots. Absence of an all-roots stochastic array for the pair excludes a positive trace-preserving divisor.

This proves an algebraic factorization. A measurable stochastic kernel would require measurability of $b\mapsto\sum_{c\in U}M(b,c)$ for every measurable visible event $U$, which is a separate condition. P-indivisibility in the array sense is an input to the exclusion.

## Fixed controls

| Control | Exact check |
| --- | --- |
| Finite swap | With $V=H=\{0,1\}$, $F(x,h)=(h,x)$ and prior $\delta_0$, taking $E=W=V$ gives the untruncated finite pattern construction. At time one $\Phi_1(X)=\operatorname{tr}(X)P_0$. At time two $\Phi_2$ is the identity. Each root alone permits a row at $0$ concentrated on that root, while no single row at $0$ can recover both distinct roots. |
| Real-line null-exception swap | With $V=H=\mathbb R$ and an atomless hidden prior, swap $h$ and $h+1$ at fixed $h$. This is a measurable involution defined on Borel graphs. Each fixed root $x$ has exceptional hidden points $x,x-1$, so the visible law is $\delta_x$. At odd times every $h$ affects some root, excluding a global conull event of agreement with all the singleton point-mass representatives. On each finite input block only finitely many hidden points are exceptional and the hidden output is always $h$. The coefficient formula gives the identity channel. |
| Diffuse circle translation | With $V=H=\mathbb R/\mathbb Z$, the uniform hidden prior and $F(x,h)=(x+h,h)$, every step-one singleton probability is zero. Measurability and slice injectivity hold, while the rooted law assigns mass zero to every countable set. A positive trace-one output with the prescribed diagonal is impossible. |
| Geometric countable translation | With $V=\mathbb R$, $H=\{0,1,\ldots\}$ and $\rho(\{n\})=2^{-(n+1)}$, the fixed update $F(x,n)=(x+n,n)$ is measurable and each hidden slice is a translation. At positive $t$, root $x$ has distinct visible outcomes $x+tn$ of masses $2^{-(n+1)}$. These sum to one and fail FC1. In this control the channel is the trace-norm convergent mixture of basis translations by $tn$ with those masses. Truncating after $n=N$ leaves mass $2^{-(N+1)}$. |

The first three controls reuse the earlier exact examples. The fourth separates countable full mass from finite row support on a nonseparable visible space. [Reviewed prior controls](https://github.com/amaybaum/incompleteness/blob/415dd466242618a970699ca067ea87cb33c88f39/verification/audits/foundations/fc1-measurable-914-20261208/RESULT.md#L71)

## Evidence and scope

The necessity, finite-block limit, divisor and four controls are paper proofs. The local toolchain check found no Lean, Lake or elan command, so the approved paper fallback was used. Independent result review is pending.

The exact singleton target forces countable concentration of the rooted visible laws. The proof supplies a mathematical representation given those laws and no derivation of that concentration for general native readouts. The FINCAP-DEP all-roots finite-dimensional Barandes statement is separate. Its KEEP disposition and posit (xv) stand. The finite-carrier near-return argument, physical measurement sourcing **NOT PASSED**, and the other dependency rows keep their recorded scope. [FINCAP-DEP scope](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7489893199) · [Foundational disposition](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7491298943)
