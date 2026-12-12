# Matched local records and concentration on a ternary wave ring

The two supplied laws have identical preparation cost and identical complete record laws within each fixed aperture. At one tick the paired law concentrates, with variance of order $N^{-1}$. The law with two shared trits has limiting variance $2/(9\ell^2)$ at the same fixed aperture length $\ell$. Preparing its antipodal output pair to total-variation error below $2/9$ from independent site seeds and fixed radius-one controls requires at least $\lceil N/4\rceil-1$ preparation ticks before the wave tick.

**Goal link (§A.47).** Separate the contributions of growing scale and prepared correlations to coarse-observable precision when entropy cost and complete local record laws agree. The result uses the frozen #1897 plan at `557aad1bc00c3c5bb8d684f70431b2ae5e73290e`, SHA-256 `cd3fbdbd4e616cce0c351cd325d365354944d7161e0b33b955f50ae1dd447f2f`. This is a paper result with zero computational trials. [Plan](https://github.com/amaybaum/incompleteness/blob/557aad1bc00c3c5bb8d684f70431b2ae5e73290e/verification/programmes/oi-qm/reconstruction/matched-local-records-concentration-1838-20261210/PLAN.md#L5-L19) · [Activation](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7600814777)

## Equal rank, cost and local record laws

Fix $\ell\ge5$, even $m\ge2$ and $N=\ell m$. Index sites modulo $N$. On the archived ternary wave, $p'_j=c_j$ and $c'_j=c_{j-1}+c_{j+1}-p_j$. Both supplied laws fix $p=0$. In the shared arm the current coordinates of residue $0$ modulo $\ell$ equal one uniform trit $U$, the coordinates of residue $2$ equal an independent uniform trit $V$, and the other coordinates have their own independent uniform draws. In the paired arm, the $m/2$ consecutive intervals of length $2\ell$ supply $N/2$ disjoint candidate pairs, formed by pairing the two halves site by site. The first $2(m-1)$ pairs in site order are imposed as in the freeze. Each selected pair shares its own uniform trit, and each unpaired site has an independent uniform trit. [Archived update](https://github.com/amaybaum/incompleteness/blob/aed7d403de84bb57cf535a896921d65a93acdb3c/verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/lean/RetRing.lean#L27-L35)

In the shared arm, subtract the representative at each of residues $0$ and $2$ from its $m-1$ other members. Each row has its own nonrepresentative pivot. In the paired arm each selected pair supplies one row with a disjoint support. There are enough pairs because $N/2\ge2(m-1)$. The common current-slice rank is therefore $r=2(m-1)$. Fixing the previous slice adds $N$ independent rows. Both two-slice laws are uniform on $3^{N-r}$ distinct states and have entropy $(N-r)\log 3$. Relative to the uniform reference on $\mathbb F_3^{2N}$, both pay

$$
D(\mu\|\mathrm{Unif}(\mathbb F_3^{2N}))=(N+r)\log 3.
$$

Each cyclic window $I$ of at most $\ell$ consecutive sites meets a residue class at most once. It also contains at most one endpoint of any selected pair, whose cyclic distance is $\ell$. Thus the two-slice marginal on $I$ has $p_I=0$ and independent uniform $c_I$ in either arm. For a common record kernel $K$ whose union of initial causal inputs over all its branches fits in the same $I$, every event $E$ of the complete record has probability

$$
3^{-|I|}\sum_{x\in\mathbb F_3^I}K(E\mid p_I=0,c_I=x).
$$

This equality covers failure, unreadiness and continuing outcomes and any feedback inside the declared input domain. Joint records from separated windows require applying the condition to their union. [Complete-record input domain](https://github.com/amaybaum/incompleteness/blob/d653e6424ecbf370992186a88c4f1b567bf83dfd/verification/programmes/oi-qm/reconstruction/local-entropy-budgets-914-20261210/RESULT.md#L9-L18)

## One-tick variance

Use the common unprobed observable $Q_N=N^{-1}\sum_j B_j$, where $B_j=\mathbf 1\{c'_j=0\}$. Each output current uses the initial neighbors $c_{j-1},c_{j+1}$. Their cyclic distance is two, so their initial law is a product of uniform trits by the window match. Consequently each $B_j$ has mean $1/3$ and variance $2/9$ in both arms. The concentration comparison uses the signed covariance sum for this same observable. [Covariance criterion](https://github.com/amaybaum/incompleteness/blob/f5b9caa5ebef92d6cdeda8cdbaa8021c031d9741/verification/programmes/oi-qm/reconstruction/repeatable-control-limits-914-20261208/OI-SCALE-1-CONCENTRATION-RESULT.md#L5-L18)

**Paired arm.** Each underlying current draw appears at at most two initial sites and hence in at most four output indicators. Each indicator uses two different draws. At most seven indicators, counting itself, share a draw with a given indicator. Disjoint draw sets give independence, and each remaining covariance is at most $2/9$ by Cauchy–Schwarz. Also, the two-output linear forms with different draw pairs are linearly independent over $\mathbb F_3$, so their outputs are jointly uniform. Forms using the same pair are identical, so all covariances are nonnegative. Including the diagonal terms yields

$$
\frac{2}{9N}\le \operatorname{Var}(Q_N)\le \frac{14}{9N}.
$$

**Shared arm.** The $m$ sites of residue $1$ all have $B_j=J=\mathbf 1\{U+V=0\}$. Each other site uses at least one private draw, since the two neighbor residues can both be in $\{0,2\}$ only at residue $1$ when $\ell\ge5$. Its indicator still has mean $1/3$ conditional on $U,V$. Therefore

$$
\mathbb E[Q_N\mid U,V]=\frac{J}{\ell}+\frac{1-1/\ell}{3}.
$$

Given $U,V$, the residue-$1$ indicators are fixed. Each other indicator uses at most two private draws, and each private draw enters at most two indicators. At most three indicators per remaining site, including itself, can contribute to the conditional covariance sum, each at most $2/9$. The conditional variance is bounded by $2(N-m)/(3N^2)$. Since $U+V$ is uniform, the law of total variance now gives

$$
\frac{2}{9\ell^2}\le \operatorname{Var}(Q_N)\le \frac{2}{9\ell^2}+\frac{2(N-m)}{3N^2}.
$$

At fixed $\ell$ the number of independent draws contributing to the paired statistic grows with $N$ and each affects only boundedly many terms. In the shared arm $m$ grows with $N$ and the same random bit $J$ still accounts for a fraction $1/\ell$ of the statistic. Thus the shared arm fails to concentrate about $1/3$, even as its fluctuations conditional on $U,V$ vanish. The averaged quantity, its mean and the wave dynamics match across arms. The off-window dependencies of the supplied laws give the difference.

## Depth bound from the antipodal output pair

Both sites $1$ and $1+N/2$ have residue $1$ because $m$ is even. Their target current pair is $(U+V,U+V)$, with law $D$ uniform on the three diagonal pairs. Let a preparation run for $d$ radius-one ticks from independent site seeds, with fixed controls. The seeds can include all local random inputs, independently across sites. Score every attempt. After the preparation and one wave tick, each of the two outputs depends on seeds within radius $d+1$ of its site. For $2(d+1)<N/2$ the cones are disjoint, so the actual pair law is a product $A\otimes B$ even with site-dependent seed laws and fixed inhomogeneous controls. [Finite-cone bound](https://github.com/amaybaum/incompleteness/blob/f98b5970baaf5db3f5aeb71895c78d3ff0cb7f4b/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#L7)

Both target marginals are uniform $u$ on $\mathbb F_3$. Write $\varepsilon=\operatorname{TV}(D,A\otimes B)$ with the convention $\operatorname{TV}(P,Q)=\sup_E|P(E)-Q(E)|$. By taking marginals, $\operatorname{TV}(A,u)$ and $\operatorname{TV}(B,u)$ are each at most $\varepsilon$. Changing one product factor at a time gives $\operatorname{TV}(A\otimes B,u\otimes u)\le2\varepsilon$. The diagonal event has probabilities $1$ under $D$ and $1/3$ under $u\otimes u$. The triangle inequality therefore gives

$$
\frac23\le\operatorname{TV}(D,u\otimes u)\le3\varepsilon.
$$

The argument also applies to a local missing-output symbol by giving it zero target mass. In the disjoint-cone regime the error is at least $2/9$ without dropping failed attempts. Exact reproduction or any tolerance strictly below $2/9$, for example $1/6$, requires $d+1\ge N/4$ and hence $d\ge\lceil N/4\rceil-1$.

## Scope and remaining evidence

- **Derived.** The entropy and record match holds at every stated size. Growth at fixed aperture drives concentration in the paired arm where each independent draw influences finitely many outputs. In the shared arm it replicates a dependence already supplied in the preparation, leaving a positive macroscopic variance.
- **Additional premises of the tests.** The two affine laws are supplied, the macroscopic statistic is an ideal unprobed read, and local record comparison uses a common kernel. The depth comparison uses independent site seeds, fixed controls and the all-attempt law.
- **Incompatible within the tested class.** Equal entropy cost and all the stated local record matches cannot force concentration at growing scale. Independently seeded fixed-control radius-one preparations below the depth bound cannot reproduce the shared arm's antipodal law at the stated tolerance.
- **Unresolved.** Native production of the shared stock, a physically readable herald and calibrated access to the extended statistic remain open. The statistics price and identify supplied dependence. A physical selection account would need a mechanism for that dependence and a warranted law on its records. [Physical source disposition](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7539462826)

Physical measurement sourcing remains **NOT PASSED**. No new physical premises are adopted.
