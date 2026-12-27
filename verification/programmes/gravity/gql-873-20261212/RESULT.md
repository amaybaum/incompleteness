# Exact periodic totals from quasi-local translation-class cancellation

**G-QL, #873. Paper proof.** Let $A=(\mathbb Z/q)^2$ with $q\ge 2$, and use the full shift $X=A^{\mathbb Z^d}$ of the reviewed C-LIN class P setting, $d\ge2$. Write $T_x\omega(i)=\omega(i+x)$. Under the exact hypotheses of [Revision 1](PLAN.md), for every integer $L\ge1$ and every $L$-periodic configuration $p$,

$$
 Q_L(p)=\sum_{x\in\{0,\ldots,L-1\}^d}\rho(T_xp)=L^d\,c,
 \qquad c=\sum_{r\ge0}\widehat{\rho_r}(0).
$$

Thus even a configuration assigned arbitrarily small probability cannot carry a different total. For a fixed density the same background per site works at every period. It equals the mean under the uniform product measure. The measure is a Fourier and averaging device. No physical distribution is selected.

[Owner freeze](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7643545721) · [Prerecord](https://github.com/amaybaum/incompleteness/commit/b3e2e7736772fad967bd15be6b71fd9c5dd6fd72) · [Start](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7643605748). Goal under §A.47 is the exceptional-configuration gap in G3-A.

## 1. What is used

On [the pinned base](https://github.com/amaybaum/incompleteness/commit/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f) the [character conventions](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/gravity/energy-inv-873-20261130/CHECKPOINT-S4-PART1.md#L19-L26) and [A3-Q](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/gravity/g3-abc-873-20261205/A2v-A3-RESULT.md#L56-L70) have the [recorded paper status](https://github.com/amaybaum/incompleteness/blob/1b48438ec417d37b1b5af3129c1d8fcf8fdb857f/verification/programmes/gravity/g3-abc-873-20261205/PRESERVATION.md#L27-L28). Reuse their implication from exact conservation on an unbounded sequence of cubic tori, with the fixed class P rule and unit coupling, to the following cancellation. No orbit or variance argument is repeated.

Let $W_r=\{0,\ldots,r\}^d$, and let $\rho_r$ be real and depend only on $W_r$. Assume

$$
 \rho=\sum_{r\ge0}\rho_r,\qquad
 \sum_{r\ge0}(2r+3)^d\|\rho_r\|_\infty<\infty,\qquad
 C_\gamma=\sum_{r\ge0}\sum_{\substack{\eta\in\gamma\\
                  \mathrm{supp}\,\eta\subset W_r}}\widehat{\rho_r}(\eta)=0
$$

for every translation class $\gamma$ of nonzero finitely supported dual patterns. Hats use normalized uniform Fourier coefficients. A fixed nonzero pattern has at most $|W_r|$ translates in $W_r$, by following one of its nonzero coordinates. Each class sum is absolutely convergent. Nothing here asserts absolute summability over classes.

The missing implication is from these class sums to a vanishing total difference for **every** local change, including exceptional exteriors. The rest is the familiar passage from local energy differences to spatial averages. For context, see [Kari and Taati, *Statistical Mechanics of Surjective Cellular Automata*, v3](https://arxiv.org/abs/1311.2319v3), equations (7), (9), Theorem 12 and Propositions 15 and 17. Their shift is strongly irreducible of finite type here. For $I_n=[-n,n]^d$ the variation is at most $2\sum_{r>n}\|\rho_r\|_\infty$. Summing with their shell weights $|I_{n+1}\setminus I_n|$ costs at most $2\sum_r (2r+1)^d\|\rho_r\|_\infty$. Once the difference Hamiltonian vanishes, the uniform product law is a common invariant Gibbs measure for $\rho$ and zero, hence a shared equilibrium measure. Their propositions give the same expectation difference for all shift-invariant laws, in particular each periodic orbit average. Section 3 gives the specific finite-period passage directly by the patch estimate in the plan.

## 2. One-site changes for arbitrary exteriors

Let $P_0$ average the symbol at site zero uniformly, leaving the exterior fixed. Center each translated term there before summing:

$$
 G=\sum_{r\ge0}\sum_{w\in W_r}(I-P_0)(\rho_r\circ T_{-w}).
$$

The norm of the block at $r$ is at most $2|W_r|\|\rho_r\|_\infty$. Thus $G$ is continuous by uniform convergence. Translates whose windows miss zero would give zero after centering.

Fix one dual pattern $\kappa$. If $\kappa(0)=0$, averaging at the origin gives $\widehat G(\kappa)=0$, including the trivial character. Otherwise centering leaves the coefficient at $\kappa$ unchanged. For $w\in W_r$ the coefficient of the translated term is $\widehat{\rho_r}(\kappa+w)$, where $+w$ translates the support and its labels by $w$. That coefficient is zero unless the translated support fits in $W_r$. Every representative fitting there occurs once. Indeed the originally marked site zero must land in $W_r$, and two distinct translates cannot agree since a nonempty finite support in $\mathbb Z^d$ has no nonzero period. Consequently

$$
 \widehat G(\kappa)=C_{[\kappa]}=0 .
$$

Only one coefficient at a time has been taken through the uniformly convergent sum. The characters span functions on any finite box by finite abelian Fourier inversion, including at composite $q$. Integrals of $G$ against every cylinder indicator therefore vanish. A continuous real function nonzero somewhere has fixed strict sign bounded away from zero on a cylinder of positive uniform measure. Hence $G$ vanishes **pointwise**.

For configurations $\omega,\xi$ differing only at zero, the $P_0$ terms agree and

$$
 \sum_{r\ge0}\sum_{x\in\mathbb Z^d}
 [\rho_r(T_x\omega)-\rho_r(T_x\xi)]=G(\omega)-G(\xi)=0 .
$$

For a finite set $B$ of changed sites the absolute sum is bounded by $2|B|\sum_r |W_r|\|\rho_r\|_\infty$. Change the sites one at a time, using the full phase space, translate the one-site conclusion and telescope. The displayed difference vanishes for every such change.

## 3. Repeated cells and the background

Fix $L$ and $p$ as in the claim. Replace a uniform product configuration by $p$ on $B_n=\{0,\ldots,nL-1\}^d$ only. The resulting total difference vanishes for every exterior by §2. Take the expectation and divide by $|B_n|$. At fixed $r$, each translate with $x+W_r\subset B_n$ contributes before normalization

$$
 \rho_r(T_xp)-\widehat{\rho_r}(0).
$$

Disjoint translates contribute zero. The number of windows crossing the boundary is at most $(nL+r)^d-\max(nL-r,0)^d$, each contributing at most $2\|\rho_r\|_\infty$ in absolute value. At fixed $r$ their normalized contribution tends to zero. Extending the interior sum to all anchors in $B_n$ has vanishing normalized cost by the same estimate since $0\in W_r$. The enlarged box of anchors contains exactly $n^d$ copies of a period cell.

For every $n$, the normalized absolute contribution at $r$ is bounded by $2|W_r|\|\rho_r\|_\infty$ by §2. This summable majorant permits taking the limit through the series, without a uniform small-window assumption. Therefore

$$
 0=\sum_{r\ge0}\left(L^{-d}\sum_{x\in\{0,\ldots,L-1\}^d}
             \rho_r(T_xp)-\widehat{\rho_r}(0)\right)
   =L^{-d}Q_L(p)-c .
$$

Wrapping is literal evaluation on the periodic lift, even for $L=1$ and $r\ge L$. Only the auxiliary exterior average uses independent coordinates. No independence is attributed to repeated copies of a periodic symbol. A constant density $a$ gives $c=a$. A finite shift difference of a local function has cancelling class coefficients, zero mean and zero periodic sum by reindexing, with the same conclusion under wrapping.

## 4. Consequences and limits

* **Derived.** Class cancellation under the reviewed norm forces the exact total at every period. The variance is zero on each torus under any probability law. The earlier subextensive estimate alone would leave rare exceptions possible.
* **Incompatible with this class.** A nonconstant periodic total from a fixed such density conserved on the unbounded sequence in A3-Q. This excludes the proposed exceptional-configuration escape under its stated assumptions.
* **Additional physical input required.** A constant shift per site has no configuration-dependent energy content. This calculation supplies no identified energy source, selection mechanism, readable exchange, decoupling of a uniform background or gravitational coupling.
* **Unresolved outside the implication.** No finite-range or summable flux decomposition is asserted. No conclusion for tails beyond the specified condition, restricted sectors, C-RND, other couplings or other sourcing routes. No broad G3 classification changes. V-7 and Q2R remain stopped. Physical measurement sourcing remains NOT PASSED.

**Prospective Lean target only.** Given the full finite-alphabet shift, the weighted sup-norm hypothesis and zero nontrivial class sums, prove that the continuous one-site centered sum $G$ vanishes everywhere. This isolates the main Fourier step. The periodic-total corollary would use the patch bound above, keeping the A3-Q dynamical implication as an explicit separate input. No formalization, numerical trials, physical experiments or premise changes were performed.
