# #1838 successor proposal: correlations and concentration under finite-range dynamics

**Goal link (§A.47).** Determine which input correlation conditions let the same coarse block average become statistically predictable as its scale grows under a specified deterministic local update. Test whether locality and invariance alone impose those conditions. This is one bounded successor to the accepted precision result. [#1838](https://github.com/amaybaum/incompleteness/issues/1838) · [Initial result](OI-SCALE-1-RESULT.md) · [Independent result review](OI-SCALE-1-RESULT-REVIEW.md)

**Status.** Local plan proposal for owner consideration. Preserve the completed initial result and its review. Submit this scope for independent plan review and a separate execution decision before starting the successor.

## One target and one finite-time bound

On the lattice \(\mathbb Z^d\), take a block \(B_L\) of side \(L\), with \(N=L^d\) sites. At the common tick \(T\), use the same binary site indicator throughout the block and set \(Q_L(T)=N^{-1}\sum_{i\in B_L} b_i(T)\). Fix a deterministic rule of radius \(r\) in lattice units per tick. Reuse the finite-cone result for the stipulated wave rule, which bounds the initial spatial inputs for a site read by radius \(rT\). Include both state slices in each initial site. The target is the spread around the ensemble mean of the evolved block average. The ability to predict that mean from an actual preparation or to measure the realized block value retains its own physical requirements. [Finite-cone result](https://github.com/amaybaum/incompleteness/blob/f98b5970baaf5db3f5aeb71895c78d3ff0cb7f4b/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#L7)

For the supplied preparation law \(\nu\), define \(\alpha_\nu(s)\) as the supremum of \(|\nu(E\cap F)-\nu(E)\nu(F)|\) over events from finite sets of initial sites separated by at least \(s\) in the maximum norm. Evaluate it in the actual law used to score the result. If the comparison conditions on a ready record, any correlation hypothesis must hold in that conditional law. Independence or decay for individual initial bits can leave correlations between functions of their joint inputs.

**Proposed quantitative test.** Use the vanishing signed normalized covariance sum of the evolved indicators as the exact concentration criterion for this bounded average. Its sum is the variance. The equivalence between variance tending to zero and concentration in probability about the supplied ensemble mean uses the bounded range of \(Q_L(T)\). Start with the actual pairs of cone events relevant to this indicator when looking for a weaker sufficient condition. A bound on correlations between all separated regions of the initial field supplies a stronger, checkable hypothesis. Distinguish these levels when reporting any proposed condition.

Bound the covariance of two evolved indicators by the event correlation of their disjoint initial cones at separation at least \(\|i-j\|_\infty-2rT\). Use \(1/4\) for close pairs. Sum the covariance bounds over block pairs and use Chebyshev's inequality. In the strict finite-dependence case, where any two sets of initial sites at distance greater than \(\ell\) are independent, test the explicit bound

\[
\operatorname{Var}_\nu(Q_L(T))\le
\frac{\min\{N,(4rT+2\ell+1)^d\}}{4N}.
\]

The same pair sum tests whether a uniform summable envelope \(\sum_{s\ge1}(1+s)^{d-1}\alpha_\nu(s)<\infty\) gives \(O((1+rT)^d/N)\). Compare fixed \(T\) with \(rT+\ell=o(L)\) in the finite-dependence case. Keep the assumed decay uniform if the preparation changes with \(L\). The proposed condition is sufficient. Larger cones leave room for other reasons a law remains concentrated.

## Matched control on the same wave update

Use the existing \(d=3\), \(\mathbb F_3\) nearest-neighbor wave case, with \(F(x,y)=(Dx-y,x)\) and \((Dx)_i=\sum_{j\sim i}x_j\). Use \(b_i(T)=\mathbf1\{x_i(T)=1\}\) throughout. Compare only the following two supplied initial laws.

1. **Independent site pairs.** Reuse the preserved invariant uniform product law. Check the block variance at the common tick using its inherited site independence. [Invariant product law](https://github.com/amaybaum/incompleteness/blob/f98b5970baaf5db3f5aeb71895c78d3ff0cb7f4b/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#L32)
2. **One pair shared across all sites.** Draw a single uniform pair in \(\mathbb F_3^2\). Fill the current slice with its first value and the previous slice with its second. Test the induced map on these homogeneous pairs, invariance of the supplied law and equality of the one-site marginals in the two arms. Test whether the shared preparation keeps the block variance positive as \(L\) grows. This control uses the same dynamics, site indicator and time as the independent case.

The controls isolate the role of spatial correlations while holding the update and local marginal fixed. Both laws are supplied inputs. Compare the statistical conclusion with the initial #1838 worst-case guarantee, which still requires accuracy on the allowed support given the observer's available resources. The successor scores the unprobed update under the stated preparation. Any observed estimate and its readout, disturbance and resource budget retain separate physical requirements.

Once the finite-time bound and matched control are decided, stop. Use the existing proof tools where useful and elementary cone and covariance arguments otherwise. Concentration of a classical coarse observable serves as a consistency check within the primary programme of explaining quantum behavior from a deterministic non-quantum substratum. Relativistic consistency, quantum-specific applicability and gravitational sourcing stay within their established programme scopes. Physical measurement sourcing remains **NOT PASSED**. [Initial scope and limits](OI-SCALE-1-RESULT.md) · [#1838 quantum-emergence direction](https://github.com/amaybaum/incompleteness/issues/1838) · [#1602 architecture](https://github.com/amaybaum/incompleteness/issues/1602)
