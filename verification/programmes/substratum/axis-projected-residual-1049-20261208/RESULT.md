# AX-WIN projected residual under #1049 — First-step bias, horizon condition open

**Verdict: OPEN.** For the specified \(F_{2/5}\) dyadic family at \(A_N=\lceil\ell^2\rceil\), the actual first projected residual satisfies

$$
\lim_{N\to\infty}\frac{g_N(1)}{N}
=-\frac15+\frac{1}{3\pi}<0 .
$$

This excludes a spatial primitive bound of \(o(N)\) uniform over the horizon. The contribution of the first \(O(\log N)\) steps to \(D_N(T_N)/(N A_N)\) still vanishes. The time-weighted estimate on the remaining trajectory is unresolved. [Execution approval](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7514336547) · [Independent plan review](https://github.com/amaybaum/incompleteness/issues/1049#issuecomment-7513971497)

The setting and decision rule are those of the accepted plan, SHA-256 `a37a6f6b7c429554a9a0b416a611d7ac7472e7021414464a9ad499827263eb65`. Use the unnormalized inner product, \(\kappa=3/5\), the two equal rounded cosine initial slices \(Y\), and \(T_N=\lceil\sqrt3\,\ell\rceil\). The claims here are paper derivations on that native integer recurrence, using the preserved AX-WIN finite projection bound where indicated. H-ARCH and R-SITE carry through as modelling conditions. The physical readout remains unsourced. [AX-WIN finite inequality](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/lean/AxisWindow.lean#L215)

## Signed residual and spatial primitives

For a triple \((a,z,b)\) let \(E=z-\operatorname{med}(a,z,b)\) and \(m=a+b+4z+2\min(a,z,b)+2\max(a,z,b)\). Since the three order statistics sum to \(a+z+b\), one has \(m=10z+3(a+b-2z)+2E\). If \(m=5k+i\), with \(0\le i<5\), then \(5\lfloor m/5+1/2\rfloor-m\) is \(q(i)\) with entries \(0,-1,-2,2,1\). Thus \(5r_n(s)=2E_n(s)+q(m_n(s)\bmod5)\). Signs of \(E\) are positive at a strict maximum and negative at a strict minimum. Else it is zero. The two factors in a residual–cosine product both change sign under a half-period sign change of the trajectory, so paired products would add.

Let \(B_s(k)=\sum_{n<k}(y_n(s)-\bar y(s))\) and \(d_s(k)=y_k(s)-y_{k-1}(s)\), with indices taken on the ring and \(\bar y\) its spatial mean. The centered prefix of the residual has the exact balance

$$
P_s(k)=B_{s+1}(k)-2B_s(k)+B_{s-1}(k)
-\kappa\big(d_s(k)-d_s(0)\big).
$$

It follows by summing the native update and using the telescoping spatial Laplacian. Equivalently \(5P_s(k)\) is the centered sum of the signed median term and the four nonzero residue counts. The cyclic summation-by-parts identity reads \(g_N(s)=\sum_n(c_{n-1}-c_n)P_s(n)\), since \(P_s(N)=P_s(0)=0\) and the cosine has zero sum. In particular \(|g_N(s)|\le2\pi\max_k|P_s(k)|\). The signed time sum of the time-second-difference term in \(P_s\) telescopes with weights \(T_N-s\), because \(B_1=B_0\). The absolute values in the required allowance prevent using that signed cancellation to control PC.

## Direct calculation at the first update

Put \(h=2\pi/N\), \(U_n=A_N\cos(hn)\), \(p_n=(U_{n+1}-U_{n-1})/2=-A_N\sin(h)\sin(hn)\), and \(d_n=\Delta_1 U_n\). The curvature \(d_n\) tends uniformly to \(-\cos(hn)\) in the sense that their difference tends to zero. With \(\alpha_n=\{U_n+1/2\}\), \(\beta_n=\{p_n\}\), the integer curvature satisfies the exact formula

$$
\Delta_1Y_n
=\lfloor\alpha_n+\beta_n+d_n/2\rfloor+
  \lfloor\alpha_n-\beta_n+d_n/2\rfloor .
$$

The integral part of \(p_n\) cancels. The rounded cosine is monotone on each half of the ring, so \(E_n(1)\) vanishes except possibly at the two turning sites. Its contribution to \(g_N(1)/N\) vanishes, since \(|\Delta_1 Y_n|\le A_N|2\cos h-2|+2\) and \(2|E_n(1)|\le|\Delta_1Y_n|\).

**Distribution of the two phases.** On every fixed arc in \(hn\), the empirical pair \((\alpha_n,\beta_n)\) converges to uniform independent coordinates on \([0,1)^2\), with arc weight equal to its fraction of the ring. Here this is a theorem about the explicit initial data. To see it, test a nonzero integer Fourier frequency \((a,b)\) on the arc with phase \(F_N(n)=aU_n+bp_n\). The constant \(a/2\) has no effect on vanishing.

- For \(a=0\), the real-variable phase derivative is \(-b\cos(hn)+o(1)\) uniformly and its second derivative is \(O(N^{-1})\).
- For \(a\ne0\), each fixed shift \(j\ge1\) gives \(G_{N,j}(n)=F_N(n+j)-F_N(n)\). Its derivative is \(-aj\cos(hn)+o(1)\) and its second derivative is \(O(N^{-1})\). These follow by integrating the second and third derivatives of \(F_N\) over a length \(j\).

For either phase with derivative \(b_*\cos(hn)+o(1)\), \(b_*\ne0\), split the arc into blocks of length \(\lfloor N^{1/4}\rfloor\). The error from replacing the phase on a block by its tangent is \(O(N^{-1/2})\) per term. On blocks where the tangent slope stays a fixed positive distance \(\delta\) from the integers, the geometric sum is bounded by a constant depending on \(\delta\). The normalized contribution of these blocks vanishes. The other blocks have limiting proportion bounded by the arc measure of \(\operatorname{dist}(b_*\cos x,\mathbb Z)\le 2\delta\), divided by \(2\pi\). That tends to zero with \(\delta\), since the integer level sets are finite. This proves the Fourier cancellation directly for \(a=0\) and for every fixed shifted difference when \(a\ne0\). For the latter, extend the arc-restricted sequence by zero and average a fixed number \(H\) of its translates. Cauchy–Schwarz bounds the limiting squared normalized sum by \(1/H\), as all off-diagonal correlations of the \(H\) translates vanish by the difference estimate. Letting \(H\) grow gives the same cancellation for \(F_N\). Trigonometric polynomials then give the claimed phase distribution. Applying this on subarcs and approximating continuous functions of \(x=hn\) by step functions gives the joint distribution with \(x\) uniform on the circle. The floors in the curvature formula have only measure-zero discontinuity sets in this joint distribution. Uniform convergence of \(d_n\) to \(-\cos(hn)\) allows their use by removing arbitrary small neighborhoods of those sets.

**Mean curvature response.** At a fixed \(x\) let \(d=-\cos x\), and let \(\alpha,\beta\) be the two uniform phase coordinates. For \(0\le d\le1\) put \(u=\alpha+d/2\) and \(L=\lfloor u+\beta\rfloor+\lfloor u-\beta\rfloor\). Its average over \(\beta\) is \(2u-1\), so \(\mathbb E L=d\). Only \(L\in\{-1,0,1,2\}\) can occur, apart from a set of measure zero. The values \(-1,0,1\) are fixed by nearest-integer rounding of \(3L/5\), while \(2\) rounds to \(1\). To have \(L=2\) one needs \(1\le u\le1+d/2\), and there the set of \(\beta\) giving \(L=2\) has length \(2(u-1)\). Hence its probability is \(d^2/4\). The substitution \(\alpha\mapsto 1-\alpha\), \(d\mapsto-d\) negates \(L\) off the tie sets. The mean residual for both signs of \(d\) is therefore

$$
\mathbb E\big[\lfloor 3L/5+1/2\rfloor-3L/5\big]
=\frac25 d-\frac14 d|d|.
$$

Multiplying by \(\cos x\) and integrating yields \(-\tfrac25\langle\cos^2 x\rangle+\tfrac14\langle|\cos x|^3\rangle=-\tfrac15+\tfrac1{3\pi}\), where brackets now denote a uniform circle average. This is the asserted first-step projection on the specified trajectory. Together with the spatial summation-by-parts inequality it gives \(\liminf_N N^{-1}\max_k|P_1(k)|\ge(1/5-1/(3\pi))/(2\pi)>0\). In particular the first slice alone obstructs the uniform primitive estimate.

## Contribution of the early steps and stopping point

The first-step residual nevertheless contributes only \(O(N^{-1})\) to \(D_N(T_N)/(N A_N)\). The same issue persists for a larger early interval. Monotonicity of \(f\) and its exact covariance \(f(a+j,z+j,b+j)=f(a,z,b)+2j\) for integer \(j\) give a sup-norm Lipschitz constant of 2 on integer slices. Set \(e_s=\|y(s)-Y\|_\infty\). The initial curvature and extrema bounds give a constant \(C\) independent of \(N\) with \(\|f(Y)-2Y\|_\infty\le C\). The recurrence implies \(e_{s+1}\le2e_s+e_{s-1}+C\) with \(e_0=e_1=0\). Applying the homogeneous majorant to \(e_s+C/2\) gives \(e_s=O(\lambda^s)\) for \(\lambda=1+\sqrt2\). The exact formula for \(r\), the same Lipschitz bound and \(\|\Delta_1\|_{\infty\to\infty}\le4\) give \(|g_N(s)|=O(N\lambda^s)\). Thus, for \(M_N=\lfloor\log N/(2\log\lambda)\rfloor\),

$$
\frac1{N A_N}\sum_{1\le s\le M_N}(T_N-s)|g_N(s)|
=O\big(T_N\lambda^{M_N}/A_N\big)=O(N^{-1/2}).
$$

This estimate controls only the early interval. The missing term is the weighted absolute projection for \(M_N<s<T_N\), or a sufficiently small weighted primitive there. The exact prefix balance does not control the required absolute time variation, and the phase-distribution calculation applies to the prescribed initial data. It supplies no distributional assumption for later slices. Neither route gives the necessary estimate on the remaining times or a persistent nonvanishing lower bound on the stated family. PC is OPEN. The lower bound \(c_P(3/5)-o(1)\) on horizon mismatch remains conditional on PC in this unit.

The archived four values of \(D_N(T_N)/|a_0|\), \(0.059,0.039,0.026,0.018\), and the previously reviewed chamber and forcing controls were kept at their original finite or comparison scope. This result uses no new site-update simulations, Lean run, or statistical assumption about rounding. [Archived values and PC](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/RESULT.md#L225) · [Chamber and extrema checks](https://github.com/amaybaum/incompleteness/blob/b2ac5bf8511766d646e7e11716baee7872bda35b/verification/programmes/substratum/ax-ch-1049-20261206/RESULT.md#L36)
