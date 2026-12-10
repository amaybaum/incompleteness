# Composite matter test of the spatial normalization

**Goal under #1293 U-4.** Test whether a normalized nearest-neighbor composite matter response inherits the axis weight $1/d$ of the instantaneous cubic calculation. The deliverable is an exact coefficient identity or a scoped counterexample, together with the native sourcing status of the same response. Fix the operator and its normalization from the hopping action before calculating the response. [U-4](https://github.com/amaybaum/incompleteness/issues/1293) · [SM §7.2](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/SM.md#L942-L956)

## Existing result and open comparison

The recorded substrate-eigenvalue calculation gives the one-body vertex weight $w=1/3$ and $\mathcal N=w^2=1/9$ in three spatial dimensions under its stated substrate criterion. The four-direction denominator gives $1/4$ and $1/16$. Reuse these identities and the exact ensemble single-quark degeneracy. The previously tested free off-diagonal entry and its bubble reweighting leave a different observable open, the connected response of two gauge-contracted one-link bilinears. The reference point-split taste code supplies the link geometry. The insertion here is the oriented central-difference hopping term. [Existing weight and free controls](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/oi_lattice_code/fermion/n_ratio_pt.py#L125-L174) · [Single-quark identity](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/oi_lattice_code/fermion/shift_identity_check.py#L1-L32) · [Point-split operator](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/oi_lattice_code/effective_potential/k6_taste.c#L226-L243)

## Frozen channel and normalization

Use an even periodic torus of side four in $n=3$ directions, with the staggered phase $\eta_j(x)=(-1)^{\sum_{i<j}x_i}$ and a positive symbolic mass regulator $m$ in lattice units. Take identity gauge links for the response calculation. Use the six-component reference kinetic block as a conditional mathematical model. The internal components have identical free kernels and the trace counts them with equal weight. The external comparison is the same model with $n=4$ directions, including one temporal direction in the inverse operator. Source only the three spatial hops in both cases.

Let $T_j$ be the phase-weighted forward hop, with its gauge transport, and $K_j=(T_j-T_j^\dagger)/2$. The gauge-contracted bilinear $B_j=\bar\chi K_j\chi$ is the insertion for modulating the existing spatial hopping coefficient. Fix

$$
D(\mathbf s)=mI+\sum_{j=1}^{n}K_j+\sum_{a=1}^{3}s_aK_a.
$$

Each dimensionless $s_a$ is measured relative to the unperturbed kinetic coefficient of one. Retain both bond orientations with the same factor $1/2$ as the kinetic operator. Set this scale independently of empirical masses, mixing angles and condensate coefficients. Use the free staggered determinant only as the declared comparison law.

Let $Q_n$ be the momenta on the side-four torus where $S(q)=\sum_{j=1}^{n}\sin^2q_j>0$. Both the source derivatives and the reference weight are taken per active mode and internal component. At the remaining free modes all kinetic insertions vanish. Define the connected response and reference weight by

$$
H_{ab}^{(n)}(m)=\left.\frac{1}{6|Q_n|}\partial_{s_a}\partial_{s_b}\log\det D(\mathbf s)\right|_{\mathbf s=0},\qquad
w_n(m)=\frac{1}{|Q_n|}\sum_{q\in Q_n}\frac{\sin^2q_a}{m^2+S(q)}.
$$

Cubic symmetry fixes the second expression independently of the chosen spatial index. The determinant defines the connected two-insertion response with the source convention above. Retain its sign and all mixed-axis entries. Use the fixed projection $P=I_3-\mathbf1\mathbf1^T/3$ to isolate traceless changes of spatial hopping. Apply the same trace and projection in both dimensions. No independent rescaling of the composite response is allowed in the comparison.

## One exact paper test

1. Use the established staggered Clifford kernel with the three modulated coefficients to derive $PH^{(n)}(m)P$. The side-four momenta give only the axis values $\sin^2q_j\in\{0,1\}$, so group terms by their occupancies and take a finite rational sum. Keep $m>0$ until the sums are defined and then take $m\downarrow0$ on the fixed active set. Record the extra denominator contribution in the four-direction comparison.
2. Determine whether $PH^{(n)}(m)P=w_n(m)P$ holds at positive $m$ and in the declared limit. The exact staggered per-axis sum fixes the comparison value on $Q_n$, with $w_n\to1/n$. Check the determinant differentiation against the three-dimensional common rescaling of all hops, which fixes the response along $\mathbf1$. Check axis permutation and gauge covariance of the normalized response. Reuse the free single-quark taste zero as a control on what this composite statistic can be claimed to measure.
3. If an identity holds, state the conditional normalization and its domain. If it fails, retain the difference, including any residual term from mixed-axis insertions, and state the scope of the obstruction. A finite positive-mass difference alone leaves equality in the massless limit open. Report a failure of any normalization or symmetry control before interpreting a coefficient. The declared limiting comparison remains a finite free-lattice result.

## Physical interpretation and stopping point

The first native dependency is a measure and observable map from one realized substrate update to the regulated, independently sourced bilinear response. The staggered operator identity provides an algebraic correspondence and leaves this map open. An additional matching would have to connect that sourced response to the spectral mass-splitting coefficient of the normalized observer-level branch. The test can discriminate the proposed composite normalization within the pinned reference. Identification with $\mathcal N$, a physical Koide angle or a common flavor mechanism requires the relevant matching evidence. Keep single-copy identification and complex structure at their existing conditional status. [Measure and observable requirement](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/SM.md#L326-L330) · [Spectral branch](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/SM.md#L346-L363) · [Physical carrier](https://github.com/amaybaum/incompleteness/issues/1066) · [Complex carrier](https://github.com/amaybaum/incompleteness/issues/1217)

**Bound.** One bilinear channel, the side-four spatial and temporal-denominator comparison, and up to 60 minutes of paper work with zero computational research minutes. Record one result and one independent result review if execution is separately approved. Reuse the existing artifacts. U-5 through U-8, interacting ensembles, pole-mass fits and claims of native measurement remain outside this plan. Physical measurement sourcing remains **NOT PASSED**.
