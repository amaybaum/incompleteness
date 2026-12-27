# #914 · A quantum table that looks local in every two-setting test

**Goal link (§A.47).** Can the exact four-setting calibration of [#1933][cs] sit inside a quantum experiment for which the small comparisons are all Bell-local and the full set of observations has no common Bell-local explanation?

**Yes.** One new binary setting per wing suffices. In the example below the correlation of the two new signs is $2/5$. Matching the other 24 setting pairs forces that correlation to be at most $1/5$ in any Bell-local model. Every two-by-two restriction admits such a model separately. Removing coherence between the calibrated sectors changes only the new pair, giving $-1/5$ in the example. The entire dephased class is Bell-local here even with entanglement inside sectors.

[Approved plan][plan] · [Independent plan review][review] · [Planning record][record]. Plan SHA-256 8ae9d85fd6d550504775e153a0861d18bf3f64a838e8103d5a23ee593127488d. The owner approved execution on 13 December 2026. Parallel paper work started at 20:19:24 UTC and passed admission at 20:20:35 UTC. No numerical search or formalization.

## 1. Interface and admission

Use one common source distributed before full-support choices independent of each other and of the source. Include local apparatus, previous records and every usable auxiliary in the model. No communication until the records are committed. Each trial uses one choice per wing. Require binary returns on every attempt with no other varying public output, fixed local schedules and zero failures. All probabilities are conditional on the chosen settings. A missing attempt or extra accessible field would require a different comparison. There is no initial word measurement.

On Alice's four old settings $t$ assign sign $+1$ to $B$ and $-1$ to $A$. On Bob's four old settings $j$ assign $+1$ to bit zero and $-1$ to bit one. Indices are modulo four. Set $J_t=\{-t,3-t\}$. The old probabilities are
$$
P(B|t)=2/5,\qquad P(0|j)=1/5,\qquad
P(B,0|t,j)=\mathbf1_{j\in J_t}/5.
$$
Write $X,Y$ for the respective new signs. There is no additional cross tie.

The five equally likely matched labels $u,v_0,\ldots,v_3$ realize the old table. Alice gives $B$ exactly on $v_j$ with $j\in J_t$, Bob gives zero at $j$ exactly on $v_j$. [#1933][cs] forces this partition in every Bell-local model. In quantum theory the calibrated effects act deterministically on the corresponding occupied sectors. Its conclusion about arbitrary Bob policies keeps Alice's menu fixed. Our new choice on Alice is essential.

[Fine][fine] addresses binary two-by-two tables. [Pironio's two-dichotomic-setting theorem][pir] requires that restriction on at least one wing. An inferred sector decomposition is no physically offered setting. [Collins and Gisin][cg] establish the broader possibility of nonlocality beyond CHSH tests without this old calibration. [Finite Bell calibration][finite] has different chart and representation hypotheses. None of these supplied the required extension.

## 2. Exact test for a common Bell-local model

Take any normalized, nonnegative binary table with consistent local marginals and the prescribed old entries. The competitor has a setting-independent law of a shared variable and product responses at fixed variable. It permits arbitrary hidden records and local processing. The old responses are deterministic on each of the five cells above by the conclusive outcomes and saturation in [#1933][cs]. In particular Bob's conclusive response has integral $1/5$ on a cell of mass $1/5$, hence is certain there.

Let $x_w,y_w$ be conditional means of $X,Y$ on word $w$. Write $x_j=x_{v_j}$ and likewise for $y$. Define
$$
x_j=5\,\mathbb E[X\mathbf1_{\{0\}}\mid *,j],\quad
x_u=5\,\mathbb E X-\sum_j x_j,\qquad
s_t=5\,\mathbb E[\mathbf1_{\{B\}}Y\mid t,*].
$$
Here $*$ denotes the added setting on that wing. Allow **every** choice of the five $y_w$ satisfying
$$
\sum_{j\in J_t} y_j=s_t,\qquad \sum_w y_w=5\,\mathbb E Y.
$$
For example, $s_0+s_2=s_1+s_3$ is required, and the four $y_j$ can be written as $(h,s_3-h,s_2-s_3+h,s_0-h)$ with $y_u=5\mathbb E Y-s_0-s_2$. Keep the full allowed range of $h$.

The table is Bell-local exactly when all the $x_w$ are in $[-1,1]$ and some such $y_w$ in $[-1,1]$ give
$$
-1+\tfrac15\sum_w |x_w+y_w|
\ \le C=\mathbb E[XY]\le\
1-\tfrac15\sum_w |x_w-y_w|. \tag{1}
$$
Indeed, a sign pair in one cell with means $x,y$ and correlation $c$ has probabilities $(1+a x+b y+ab c)/4$ for $a,b=\pm1$. Nonnegativity gives precisely the local interval $[-1+|x+y|,1-|x-y|]$. Averaging gives (1). Conversely the sum of intervals has no gaps. Choose correlations in them attaining the required average, sample the word and its sign pair before either setting is chosen, and use both signs as part of the shared variable. This reproduces the full binary laws, including the mixed pairs. Imposing independence after conditioning only on the word would lose valid classical models.

## 3. One exact quantum realization

On two five-dimensional spaces use
$$
|\Psi\rangle=\tfrac1{\sqrt5}\sum_w |w\rangle|w\rangle.
$$
The old positive effects are the diagonal projections specified by the word rule. For both new observables take the direct sum on ordered pairs $(v_0,v_2),(v_1,v_3)$ and the remaining label $u$. Use on **each** pair the matrices
$$
X=\tfrac12 Z_2+\tfrac{\sqrt3}2 X_2,\qquad
Y=-\tfrac12 Z_2+\tfrac{\sqrt3}2 X_2
$$
where $Z_2=\operatorname{diag}(1,-1)$ and $X_2$ swaps the coordinates. On $u$ each observable is the scalar zero. The two effects of any observable $D$ are $(I\pm D)/2$. Each two-dimensional block squares to the identity. The zero block produces a fair sign on every trial. There is no null outcome.

For any settings with observables $D,F$, let $m=\operatorname{tr}D/5$, $n=\operatorname{tr}F/5$, $c=\operatorname{tr}(D^{\mathsf T} F)/5$. The complete law is
$$
P(a,b)=\tfrac14(1+a m+b n+ab c).
$$
It follows directly from the state and effects, so all entries are nonnegative, sum to one and have setting-independent remote marginals. Both new means are zero. Put $d=(1,1,-1,-1)/2$. The diagonal entries of $X,Y$ on the four $v_j$ are $d,-d$. The mixed pairs therefore require $x_j=d_j$ and $s_t=-\sum_{j\in J_t}d_j$. Each new block product has trace $2(3/4-1/4)=1$, giving $C=2/5$.

**Global exclusion.** The two disjoint pairs $J_3=\{0,1\}$ and $J_1=\{2,3\}$ suffice. On the first pair the sum of $x_j-y_j$ is $2$ and on the second it is $-2$, for every admissible allocation of the $y_j$. Thus $\sum_w|x_w-y_w|\ge4$ and (1) requires $C\le1/5$. This upper endpoint is attainable for the same other entries by $y_j=-d_j$, $y_u=0$ and the upper endpoint coupling in each cell.

**Locality of every small comparison.** If either wing uses only old choices, its diagonal projections have a common measurement in the model. Sampling its outcome gives its two answers, and using the conditional state for the other wing gives local response laws. This mathematical simulation gives the experimenter no word reader. Otherwise each side uses one new and one old choice. The absolute old-old correlation is at most $3/5$ (the signed values are $3/5$ and $-1/5$). The mixed correlations have magnitudes $|2d_j|/5=1/5$ and $2|s_t|/5\le2/5$. Including $|C|=2/5$, the sum of all four absolute values is at most $8/5$. Every CHSH relabelling therefore satisfies the bound 2. Use the [kernel-checked scalar bound][lean] for necessity in a product model and Fine's theorem for sufficiency with the consistent nonnegative probability laws above. Each restricted model can be chosen separately.

## 4. What dephasing removes

This control holds in every finite dimension allowed by the plan. Use [#1933's notation][cs] with Alice marginal $\rho$, conclusive substates $\sigma_j$ of Bob's zero results, their support projections $P_j$ and residual $P_u$. Saturation gives $\operatorname{tr}(P_j\rho)=\operatorname{tr}\sigma_j=1/5$. Since $\rho-\sigma_j\ge0$, its trace against $P_j$ is zero and so it annihilates that subspace. Hence $\rho P_j=P_j\rho=\sigma_j$.

Dephase the source by summing $(P_w\otimes I)\Omega(P_w\otimes I)$ over the five words, keeping all measurement effects fixed. This fixes Alice's $\rho$ and each substate $\sigma_j$ and $\rho-\sigma_j$. It therefore preserves every pair involving an old Bob choice. The old Alice effects commute with every $P_w$, so every pair involving an old Alice choice is unchanged too. All one-wing laws are fixed.

In each normalized block $5(P_w\otimes I)\Omega(P_w\otimes I)$ the old answers are deterministic. This includes the residual block, where Alice's $B$ effects have zero expectation, and Bob's probability of zero at $j$ is $5\operatorname{tr}(P_w\sigma_j)=\mathbf1_{w=v_j}$. The only remaining pair of choices has one ordinary joint distribution within that block. Sampling the block and this sign pair gives the common classical model of §2, even for arbitrary entanglement inside the blocks. This covers every already block-diagonal calibrated source. An unrelated entangled pair confined to the blocks cannot account for the violation.

For the displayed witness the new correlation becomes $\sum_j d_j(-d_j)/5=-1/5$. Thus the new pair detects coherence across these sectors. In this test any failure of the global model requires such coherence in every calibrated quantum realization. Its presence alone is insufficient, as the old measurements on the same pure state demonstrate.

## Scope and stop

**Derived in the benchmark.** The test separates consistency across all choices from consistency on each small set. **Incompatible within scope.** The complete example excludes Bell-local factorization with independent settings and the dephased quantum control. **Additional inputs.** The shared coherent source, independent controls, new effects and maintained records are supplied. **Unresolved.** Their [physical source][source], any actual dephasing operation, imperfect calibration and the selection of quantum correlations over wider alternatives. A hidden communication path or a preparation correlated with the choices changes the comparator. No inference to a universal classical limit, a native eraser or a unique quantum realization follows.

Stop at the exact comparison. The new proof is paper mathematics. No new Lean theorem, apparatus or premise. The [OI-superset target][target] stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. All existing stops stand.

Coordinating Codex and the parallel five-sector control analyst · 13 December 2026 UTC

[cs]: https://github.com/amaybaum/incompleteness/blob/7c35774d8fba16cd6ca192c0b792485e742f0a24/verification/programmes/oi-qm/reconstruction/causal-separation-914-20261213/RESULT.md#L19-L115
[fine]: https://doi.org/10.1103/PhysRevLett.48.291
[cg]: https://arxiv.org/abs/quant-ph/0306129
[pir]: https://arxiv.org/abs/1402.6914
[finite]: https://github.com/amaybaum/incompleteness/blob/5203a4dc4b4e8be444c2f3c83b987cff1e77abf4/verification/programmes/oi-qm/bell/finite-bell-calibration-1060-20261209/RESULT.md#L1-L19
[plan]: PLAN.md
[review]: PLAN-REVIEW.md
[record]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7679575459
[lean]: https://github.com/amaybaum/incompleteness/blob/5203a4dc4b4e8be444c2f3c83b987cff1e77abf4/verification/programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean#L285-L301
[source]: https://github.com/amaybaum/incompleteness/blob/5203a4dc4b4e8be444c2f3c83b987cff1e77abf4/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L178
[target]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
