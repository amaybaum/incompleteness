# Correlations and block-average concentration under finite-range dynamics

For a bounded binary block average, concentration about its ensemble mean holds exactly when the normalized signed covariance sum tends to zero. Finite dependence and a summable spatial correlation bound give explicit sufficient conditions under deterministic local evolution. Two stationary preparations of the same wave rule have identical one-site laws, while their block variances are respectively \(2/(9N)\) and \(2/9\). The preparation laws are supplied. This is a conditional paper result under #1838. [Accepted plan](OI-SCALE-1-CONCENTRATION-PLAN.md) · [Independent plan acceptance](OI-SCALE-1-CONCENTRATION-PLAN-REVIEW.md) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7530956100)

## Observable and exact criterion

Let \(B_L\subset\mathbb Z^d\) be a block of side \(L\) with \(N=L^d\). Apply the same binary indicator at each site at tick \(T\) and write \(Q_L(T)=N^{-1}\sum_{i\in B_L}b_i(T)\). The deterministic update has radius \(r\) per tick in maximum-norm lattice units. Its backward cone \(C_i(T)\) for \(b_i(T)\) lies within the cube of radius \(rT\) about \(i\). Each initial site includes its full state, including both slices in the wave case. The time \(T\) can depend on \(L\). Use the actual preparation law \(\nu\) of the initial field, including any conditioning on fixed side information or a positive-probability ready record. [Preserved finite-cone result](https://github.com/amaybaum/incompleteness/blob/f98b5970baaf5db3f5aeb71895c78d3ff0cb7f4b/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#L7)

Set \(m_{L,T}=\mathbb E_\nu Q_L(T)\). Finite expansion gives

\[
\operatorname{Var}_\nu(Q_L(T))
  = N^{-2}\sum_{i,j\in B_L}\operatorname{Cov}_\nu(b_i(T),b_j(T)).
\]

The sum is signed and includes diagonal terms and both orders of each pair. If it tends to zero after normalization, Chebyshev gives \(Q_L(T)-m_{L,T}\to0\) in probability. Conversely, \(|Q_L(T)-m_{L,T}|\le1\), so for every \(\delta>0\) the variance is at most \(\delta^2+\Pr_\nu(|Q_L(T)-m_{L,T}|>\delta)\). Concentration makes the second term vanish as \(L\to\infty\). Taking \(\delta\downarrow0\) proves the converse. The argument still applies when \(T\) or \(\nu\) varies with \(L\). It concerns concentration around the specified mean sequence.

Each covariance is the difference between the joint probability of the two indicator events and the product of their probabilities. A vanishing normalized absolute sum for these particular cone events suffices. Bounds on all pairs of separated regions are stronger hypotheses that can be checked before specifying the evolved indicator. The exact signed criterion allows cancellation and supplies a necessary and sufficient condition at the level of the evolved observable.

## Bounds from the supplied initial law

For any two binary indicators, Cauchy–Schwarz bounds the absolute covariance by \(1/4\). If \(\|i-j\|_\infty=m>2rT\), the initial cones are separated by at least \(m-2rT\). Their indicator events are then functions of the full site data on separated finite sets.

**Finite dependence.** Suppose joint fields on finite sets separated by more than \(\ell\) are independent for an integer \(\ell\ge0\). The covariance vanishes when \(m>2rT+\ell\). For each \(i\), at most \(\min\{N,(4rT+2\ell+1)^d\}\) indices \(j\) including \(i\) can contribute. Consequently

\[
\operatorname{Var}_\nu(Q_L(T))
  \le \frac{\min\{N,(4rT+2\ell+1)^d\}}{4N}.
\]

At fixed \(r,T,\ell,d\) this is \(O(N^{-1})\). If the parameters vary with \(L\), \(rT+\ell=o(L)\) still suffices at fixed \(d\). Independence of the separated joint fields covers functions of all inputs in a cone. Pairwise independence of individual bits alone does not supply that hypothesis.

**Summable correlation bound.** Let \(\alpha_\nu(s)\) be the supremum of \(|\nu(E\cap F)-\nu(E)\nu(F)|\) over events from finite initial site sets separated by at least \(s\). For \(m>2rT\) the absolute covariance is at most \(\alpha_\nu(m-2rT)\). The shell at distance \(m\ge1\) contains \(n_d(m)=(2m+1)^d-(2m-1)^d\) sites on the full lattice. Summing within the block is bounded by summing over the full close cube and shells about each \(i\). Hence

\[
\operatorname{Var}_\nu(Q_L(T))
\le\frac1N\left[
  \frac{(4rT+1)^d}{4}
  +\sum_{s\ge1}n_d(2rT+s)\alpha_\nu(s)
\right].
\]

The shell count satisfies \(n_d(m)\le 2d(2m+1)^{d-1}\) by the difference-of-powers formula. Since \(4rT+2s+1\le4(1+rT)(1+s)\), the sum is at most \(2d\,4^{d-1}(1+rT)^{d-1}\sum_{s\ge1}(1+s)^{d-1}\alpha_\nu(s)\). A finite weighted sum, bounded uniformly across the preparations if they vary with \(L\), yields \(O((1+rT)^d/N)\). This gives concentration if \(rT=o(L)\). In either bound, division by \(\delta^2>0\) and truncation at one gives a probability bound for an absolute deviation at least \(\delta\).

These estimates apply to the law under which the average is scored. In particular, after conditioning on a ready record the stated independence or correlation bound must be checked in the conditional law. Locality bounds the cone size at each time and allows existing long-range correlations to persist. A bound that stays positive at large \(T\) leaves concentration undecided without further information.

## Matched stationary controls on the same wave update

Use \(d=3\), the alphabet \(\mathbb F_3\), and \(F(x,y)=(Dx-y,x)\), where \(D\) sums the six current-slice nearest neighbors. Set \(b_i(T)=\mathbf 1\{x_i(T)=1\}\) in both preparations and compare at the same tick. The previously established invariant product law supplies uniform independent site pairs, so the read indicators at each fixed time have independent Bernoulli laws with probability \(1/3\). [Preserved product invariance proof](https://github.com/amaybaum/incompleteness/blob/f98b5970baaf5db3f5aeb71895c78d3ff0cb7f4b/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#L32)

For the other law, fill all sites with one common pair \((U,V)\), drawn uniformly from \(\mathbb F_3^2\). Here \(D x=6U=0\) in \(\mathbb F_3\). The homogeneous pair evolves by \((U,V)\mapsto(-V,U)\), a bijection, so this law is stationary and has the same uniform one-site pair law at every tick. All indicators then equal a single Bernoulli variable with probability \(1/3\).

| Supplied initial law | Mean at tick \(T\) | Exact variance at tick \(T\) |
| --- | --- | --- |
| Independent uniform site pairs | \(1/3\) | \(2/(9N)\) |
| One uniform pair shared by all sites | \(1/3\) | \(2/9\) |

The independent arm concentrates at every sequence of ticks by invariance. In the homogeneous arm the average always equals zero or one, hence \(\Pr(|Q_L(T)-1/3|>1/4)=1\) for every block. The determinism, local rule, invariance and one-site statistics agree across the arms. The difference is the initial spatial law. The independent arm also shows why sublinear cone growth is only a sufficient condition for the general bound. This comparison uses same-time spatial dependence.

## Observation and physical scope

The variance estimates describe fluctuations of an unprobed material average around its ensemble mean. The mean is calculated from each supplied law and the deterministic update. Native physical selection, preparation or calibration of either law remains unresolved. Estimating a realized block value from accessible records also requires a specified observer interface, read and storage resources, and a disturbance budget. Concentration is compatible with full support on finite blocks, as the product control illustrates. The earlier worst-case result still applies whenever its support and record hypotheses hold, including the admissible extreme completions. [Reviewed worst-case result](OI-SCALE-1-RESULT.md)

**AoP–Lean disposition.** The covariance criterion, finite-time bounds and control comparison are derived within their declared models. The homogeneous control excludes a general implication from locality, stationarity and matched one-site statistics to concentration. This is an elementary paper proof using the existing cone and product invariance results. Lean was unavailable in the workspace. No numerical experiment or new premise was required. The comparison establishes classical statistical consistency for #1838 while quantum emergence from a deterministic non-quantum substratum remains the primary programme objective. Quantum applicability, relativistic calibration and gravitational sourcing remain open in their respective scopes. Physical measurement sourcing remains **NOT PASSED**. Horizon PC remains open, posit (xv) stays in force, R-SEL remains conditional on D1, and NONCLASS-ORIGIN remains unauthorized. [#1838](https://github.com/amaybaum/incompleteness/issues/1838) · [#1602](https://github.com/amaybaum/incompleteness/issues/1602)
