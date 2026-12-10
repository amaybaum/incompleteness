# Blinded resolution of the solar–atmospheric sum against exact TM1

**The prospective theory gate is blocked.** The pinned theory gives the conditional sum through second order and leaves the coefficient domain and independent higher-order terms without certified bounds at physical \(\lambda\). The paper calculation gives a conditional theory allowance and the exact TM1 resolution frontier in each octant. In particular, the exact-sum sensitivity control intersects upper-octant TM1 for \(0\leq z\leq 9/35\), including the shared maximal-mixing boundary at \(z=0\). No prospective outcomes were accessed. [Pinned theory](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L368-L389)

The owner authorized this paper study on 2026-12-10 under #1293 U-8. It uses accepted plan SHA-256 `1aefedfb3935c691e945043b434c05af236f5e68b6021b70854d0cd5499152c9`, with a 90-minute cap and zero scientific computation. [Accepted plan](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md) · [Independent plan review](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN-REVIEW.md)

## What the pinned expansion controls

Use \(x=\sin^2\theta_{12}\), \(y=\sin^2\theta_{23}\), \(z=\sin^2\theta_{13}\), and \(r=2x+y-7/6\). The pinned AF and TBM conventions give \(U=V_\ell^\dagger U_{\mathrm{TBM}}\), with \(V_\ell=\exp(\lambda A_1+\lambda^2 A_2+E)\), \(A_1=(\sqrt2/3)(E_{12}-E_{13})\) and \(A_2=\sum_{i<j}b_{ij}E_{ij}\) real antisymmetric through the computed order. In this model the coefficient of \(\lambda^2\) in \(r\) is \(b_{23}-(4/3)(b_{12}+b_{13})\). Condition 2 sets that coefficient to zero. The test scores the sum alone, with the separate \(b_{23}=1\) normalization outside its hypotheses. The A₁ projection and Cabibbo construction retain their supplied inputs. The staggered two-hop route is excluded at its stated scope and the dynamical alignment giving Condition 2 remains open. [Pinned conventions](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L130-L147) · [Cancellation and alignment](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L181-L269)

In the \(A_1\)-only exponential the rotation mixes \(e_1\) and \((e_2-e_3)/\sqrt2\) by \(\alpha=2\lambda/3\) and fixes \((e_2+e_3)/\sqrt2\). The pinned TBM second column lies in the span of \(e_1\) and the fixed vector, and the third is \(-(e_2-e_3)/\sqrt2\). Consequently \(|U_{e2}|^2=\cos^2\alpha/3\), \(|U_{\mu3}|^2=\cos^2\alpha/2\) and \(1-z=\cos^2\alpha\). This verifies the \(O(\lambda^4)\) cancellation control, with exact \(r=0\) for this particular exponential wherever the denominator is positive. The full \(A_2\) and \(E\) calculation requires separate bounds. [Pinned \(A_1\) control](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L227-L233)

### A conditional theory allowance

Write \(Y=\lambda A_1,\ W=\lambda^2 A_2,\ X=Y+W\), and use operator norms. Suppose independent inputs gave \(|\lambda|\leq\Lambda\), \(\|A_2\|\leq B\) throughout a domain satisfying Condition 2, and \(\|E\|\leq\eta\) for an anti-Hermitian remainder. The norm estimate applies also to complex \(E\). Define \(a_1=\|A_1\|=2/3\), \(\rho=a_1\Lambda+B\Lambda^2\) and \(m=1-(\rho+\eta)^2\). Where \(m>0\), the TBM zero in the \(e3\) entry and \(\|e^{-H}-I\|\leq\|H\|\) for anti-Hermitian \(H\) give \(1-z\geq m\) for both \(H=X\) and \(H=X+E\).

For a unitary mixing matrix \(U\), set

$$
Q(U)=(1-z)r=2|U_{e2}|^2+|U_{\mu3}|^2+\tfrac76 |U_{e3}|^2-\tfrac76.
$$

Let \(P_i\) be the row projector, \(u_j\) a TBM column and \(L_H P=[H,P]\). The squared entry for \(e^{-H}U_{\mathrm{TBM}}\) is \(\langle u_j,e^{L_H}P_i u_j\rangle\). The finite-exponential difference between \(X\) and \(Y\) satisfies

$$
e^{L_X}P_i-e^{L_Y}P_i
=\int_0^1 e^{(1-t)L_X} L_W e^{tL_Y}P_i\,dt .
$$

The conjugations are norm isometries. After subtracting \(L_W P_i\), the integrand is bounded in norm by \(\|L_W\|[(1-t)\|L_X\|+t\|L_Y\|]\), using \(\|P_i\|=1\). Thus the integrated remainder is at most \(4\|Y\|\|W\|+2\|W\|^2\). In \(Q\) the weighted \(L_W P_i\) terms sum to the pinned \(\lambda^2\) coefficient, which vanishes under Condition 2. The weights sum to \(25/6\) and \(Q(e^{-Y}U_{\mathrm{TBM}})=0\). This bounds the exact finite exponential on the hypothetical domain by

$$
t_{\rm finite}=\frac{25}{6m}\bigl(4a_1B\Lambda^3+2B^2\Lambda^4\bigr).
$$

Independently, \(\|e^{-(X+E)}-e^{-X}\|\leq\eta\) follows by integrating the difference of unitary exponentials. Each entry has magnitude at most one, which bounds each squared-entry change by \(2\eta\) and the change in \(Q\) by \(25\eta/3\). A conservative symmetric band would be \([-t,t]\) with

$$
t=t_{\rm finite}+t_{\rm rem},\qquad
t_{\rm rem}=\frac{25\eta}{3m}.
$$

The bounds are uniform in the Cabibbo range covered by \(\Lambda\), so that one envelope propagates any independently justified scale range. The paper's nominal scale \(1/(\pi\sqrt2)\) has its stated propagator identification and an open emergent dressing. The known minimal-truncation shifts are diagnostic for the stated \(b_{23}\) normalization and the chosen range of \(b_{12}-b_{13}\). The ratio equation alone leaves the size of \(A_2\) and this difference free. The pinned \(O(\lambda^3)\) remainder also gives no norm bound at physical \(\lambda\). For example, a formal term \(c\lambda^3E_{23}\) preserves the computed second-order relation while changing the cubic coefficient of \(r\) by \(c\). The required independent input is a justified full domain of \(A_2\), together with a numerical bound on the higher generators and a positive angle denominator there. The paper and the accepted plan supply no such domain. Consequently no informative numerical \(T=[L,U]\) is certified. [Cabibbo scope](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L110-L122) · [Truncation](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L267-L277) · [Remainder requirement](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Juno.md#L377-L385)

## Exact TM1 by octant

The first-column electron modulus fixes \(x_{\rm TM1}(z)=(1-3z)/(3(1-z))\) on \(0\leq z\leq 1/3\). Substitute this into the muon modulus and put \(u=2y-1\). The phase condition becomes

$$
(1-5z)u=2\sqrt{2z(1-3z)(1-u^2)}\cos\delta.
$$

Allowing the full phase range gives \((1-z)^2 u^2\leq 8z(1-3z)\), since \((1-5z)^2+8z(1-3z)=(1-z)^2\). This is sufficient as well as necessary. When the interference coefficient is positive, choose the required \(\cos\delta\). Where the coefficient vanishes, the inequality forces the left side to vanish. This includes \(z=0\) and \(z=1/3\), where \(y=1/2\), and \(z=1/5\), where the phase equation permits the full \(y\) range. Column normalization then fixes the tau modulus. [TM1 equations](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#observable-and-competing-models)

Define the displacement and half-width

$$
\beta(z)=\frac{4z}{3(1-z)},\qquad S(z)=\frac{\sqrt{2z(1-3z)}}{1-z}.
$$

The admitted range is \(|y-1/2|\leq S(z)\) and \(r=y-1/2-\beta(z)\). At fixed \(z\) the lower projection is \([-\beta(z)-S(z),-\beta(z)]\) and the upper projection is \([-\beta(z),-\beta(z)+S(z)]\). Both formulas display the same maximal-mixing boundary, which is counted once in the joint test.

Use an independently defined design interval \([z_a,z_b]\) intersected with \([0,1/3]\) for TM1. Keep its endpoints symbolic. Write \(\tau=2z/(1-z)\), \([\tau_a,\tau_b]\) for the transformed interval, and \(F_\pm(\tau)=-2\tau/3\pm\sqrt{\tau(1-\tau)}\). Both signed ranges are continuous interval images, obtained by filling between \(-2\tau/3\) and \(F_\pm(\tau)\). Let \(\operatorname{clip}\) project to \([\tau_a,\tau_b]\). The lower and upper closed projections are respectively

$$
I_-=\left[F_-\!\left(\operatorname{clip}(\tfrac12+\tfrac1{\sqrt{13}})\right),-\tfrac23\tau_a\right],
\qquad
I_+=\left[-\tfrac23\tau_b,F_+\!\left(\operatorname{clip}(\tfrac12-\tfrac1{\sqrt{13}})\right)\right].
$$

The endpoints follow from the convex minimum of \(F_-\) and concave maximum of \(F_+\). For a union of admissible design intervals, take the union of the corresponding images. With \(T=[L,U]\) and \(I_\pm=[l_\pm,u_\pm]\), report each intersection \([\max(L,l_\pm),\min(U,u_\pm)]\) when its lower endpoint is at most its upper endpoint. The distance is \(d_\pm=\max(0,l_\pm-U,L-u_\pm)\). When both octants remain viable, separation in the union requires a positive distance from both. An empty TM1 design intersection gives no TM1 point in that design range.

As a sensitivity control, for \(T=\{0\}\) and fixed \(z>0\), the lower-octant gap is \(\beta(z)\). The upper branch contains zero exactly when \(S(z)\geq\beta(z)\), or \(z\leq 9/35\). When the scalar bands intersect, jointly resolving \(x,y,z\) can still exclude TM1 if the confidence set misses \(x=x_{\rm TM1}(z)\) or the permitted \(y\)-range there. A true point satisfying both models' exact constraints lies in their joint overlap. For example, at \(r=0\) and \(0<z\leq9/35\), the choice \(x=x_{\rm TM1}(z),\ y=1/2+\beta(z)\) satisfies the exact-sum control and admits a TM1 phase. [Planned comparison](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#planned-discrimination-analysis)

## Theory and precision trade-off

For a scalar projection of a local Gaussian design justified independently of the scored data, \(\sigma_r^2=4\Sigma_{xx}+\Sigma_{yy}+4\Sigma_{xy}\). Let \(k\) denote the half-width multiplier of the appropriately calibrated projection. If \(d>0\) is the relevant separation, an interval of width \(2 k\sigma_r<d\) cannot meet both sets. Equivalently the atmospheric variance and covariance must satisfy

$$
\Sigma_{yy}+4\Sigma_{xy}<\frac{d^2}{4k^2}-4\Sigma_{xx}.
$$

For a centered allowance of half-width \(t\) on a lower-octant design with \(z_a>0\), the gap is \((\beta(z_a)-t)_+\). The joint resolution target then takes the form \(t+2k\sqrt{4\Sigma_{xx}+\Sigma_{yy}+4\Sigma_{xy}}<\beta(z_a)\). A claim over multiple surviving branches uses the smallest applicable positive gap. At \(d=0\), scalar precision alone supplies no interval-width criterion separating the sets. Power at a particular true point also depends on the distribution of the interval center and the joint coverage. The covariance, design range and multiplier remain symbolic. [Covariance and criterion](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#planned-discrimination-analysis)

## Blinded manifest and decision specification

1. Fix the numerical theory allowance, selection and decision rules in an immutable, accepted specification. The exposure cut is the later of 2026-12-10 00:00 UTC and timestamped acceptance of that specification. The prior JUNO release and its overlapping global fit, along with the atmospheric fits cited in the paper, are development provenance. [Cut and provenance](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#future-data-boundary-and-joint-inference)
2. Using release metadata alone, select the first qualifying official JUNO solar likelihood and the first qualifying official atmospheric-angle likelihood from T2K, NOvA, Hyper-Kamiokande or DUNE. Sort by release timestamp and use that experiment order for atmospheric ties. Record version, release date, run periods, post-cut exposure component, shared or reused data and constraints, nuisance treatment and provenance in the manifest before viewing either set of fit values or residuals. Qualification requires separable disjoint post-cut exposure or a joint likelihood identifying the post-cut component. Overlapping global fits without that component or its correlations retain exploratory status. Account for shared constraints and duplicate samples once. [Eligibility and manifest](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#future-data-boundary-and-joint-inference)
3. Use an official joint likelihood or documented disjoint likelihood factors conditional on shared nuisance parameters. Treat correlated systematics, measured \(z\) uncertainty, splittings, \(\delta\) and external constraints consistently. Profile common nuisance parameters on both orderings and both atmospheric octants. Report all four branches and use their union, counting the maximal-mixing boundary once. Construct a simultaneous 95% confidence set \(C\) with coverage over the branch space from released coverage-calibrated regions or a separately approved coverage calibration of the official likelihood. Marginal multiplication requires demonstrated factorization. Missing overlap, joint inputs or coverage leaves the prospective score undecided. [Joint inference](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#future-data-boundary-and-joint-inference)
4. Reject the conditional sum when \(r(C)\cap T=\varnothing\). Mark it consistent and resolved within allowance when \(r(C)\subseteq T\). If the projection meets the band and extends outside it, retain an undecided sum. Exclude exact TM1 separately when \(C\) misses its joint parameter set. Favor discrimination in the specified direction only on resolved agreement with \(T\) and exclusion of TM1. Preserve cases where both are excluded or both survive, including the surviving branches or ranges. [Decision rules](NEUTRINO-SUM-PROSPECTIVE-NEXT-PLAN.md#fixed-decision-rules)

The result is a pre-data resolution calculation with the numerical theory certificate still outstanding. Application to future likelihoods follows a separate acceptance decision. **Physical measurement sourcing remains NOT PASSED.**
