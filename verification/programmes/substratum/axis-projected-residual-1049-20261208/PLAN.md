# AX-WIN follow-up under #1049 — Projected residual at the quadratic amplitude scale

## Goal and test family

Test whether the actual \(F_{2/5}\) axis-wave trajectory has sufficiently small projected forcing at the quadratic amplitude scale to yield AX-WIN's lower bound on the wave mismatch. This serves the #1049 objective of locating the obstruction to observer-level wave dynamics without assuming microscopic linearity. Resolve the projected condition PC for one specified family. Scientific execution requires a separate owner decision. [AX-WIN result and scope](https://github.com/amaybaum/incompleteness/issues/1049#issuecomment-7476551589)

Use the existing \(p=2\) initial data along the dyadic sequence \(N=2^j\), \(j\ge9\), on \(\mathbb Z/N\mathbb Z\). Set \(\ell=N/(2\pi)\), \(A_N=\lceil\ell^2\rceil\), \(T_N=\lceil\ell\sqrt3\rceil\), and \(c_n=\cos(2\pi n/N)\). Let \(Y_n=\lfloor A_N c_n+1/2\rfloor\), with \(y(0)=y(1)=Y\). The comparison \(\phi\) has the same two initial slices and update \(\phi_n(t+1)=2\phi_n(t)+\tfrac13\Delta_1\phi_n(t)-\phi_n(t-1)\), with \(\Delta_1 z_n=z_{n-1}+z_{n+1}-2z_n\). The native integer rule on this axis is

$$
m(a,z,b)=a+4z+b+2\min(a,z,b)+2\max(a,z,b),\qquad
f(a,z,b)=\left\lfloor m(a,z,b)/5+1/2\right\rfloor ,
$$

and \(y_n(t+1)=f(y_{n-1}(t),y_n(t),y_{n+1}(t))-y_n(t-1)\). This is AX-CH's axial reduction of the JET-T member, with chamber stiffness \(\kappa=3/5\). The asymptotic family has \(A_N/\ell^2\to1\). Any result is for these dyadic rings at that boundary, with the exact rounded preparation. [Axis reduction](https://github.com/amaybaum/incompleteness/blob/b2ac5bf8511766d646e7e11716baee7872bda35b/verification/programmes/substratum/ax-ch-1049-20261206/RESULT.md#L34) · [Rule definition](https://github.com/amaybaum/incompleteness/blob/d6ef72c8d8851b6b08d595d1773432f6c143f8cc/verification/programmes/substratum/jet-t-1049-20261206/RESULT.md#L90) · [Existing data conventions](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/comp/sim.py#L121)

## Decision quantity

Use the unnormalized inner product \(\langle v,w\rangle=\sum_n v_nw_n\), so \(\langle c,c\rangle=N/2\). Define the residual on the actual trajectory and its projected error allowance by

$$
r_n(s)=f(y_{n-1}(s),y_n(s),y_{n+1}(s))-2y_n(s)-\tfrac35\Delta_1y_n(s),\qquad
g_N(s)=\langle r(s),c\rangle,\qquad
D_N(t)=\sum_{1\le s<t}(t-s)|g_N(s)|.
$$

**PC for the fixed family** is \(D_N(T_N)/(N A_N)\to0\). The maximum over \(t\le T_N\) equals the terminal value by monotonicity. The absolute value is taken after the spatial sum and before the time sum. Write \(a_0=\langle Y,c\rangle\), and use AX-WIN's scalar wave factors \(\theta_\eta(t)\) for stiffness \(\eta\), with equal first two values of 1. Its finite bound gives

$$
\frac{\operatorname{RMS}(y(t)-\phi(t))}{A_N}
\ \ge\ \frac{\sqrt2}{N A_N}
\left(|a_0|\,|\theta_{3/5}(t)-\theta_{1/3}(t)|-D_N(t)\right).
$$

This uses \(\operatorname{RMS}(z)=\|z\|_2/\sqrt N\). The established scalar limit and \(|a_0|/(NA_N)\to1/2\) then give the lower bound \(c_P(3/5)-o(1)\) on the maximum normalized mismatch if PC holds. The transfer uses the finite bound directly, since the sufficient conditions involving NC in AX-WIN's P-AX theorem include the separate scaling \(A/\ell^2\to\infty\). [Kernel finite bound](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/lean/AxisWindow.lean#L215) · [Scalar limit and PC](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/RESULT.md#L225)

## Proof route and controls

1. Start with the exact signed residual identity \(5r_n=2(y_n-\operatorname{med}(y_{n-1},y_n,y_{n+1}))+q(m_n\bmod5)\), where \(q(0),\ldots,q(4)=(0,-1,-2,2,1)\). At a strict extremum the median term is the smaller adjacent gap with the sign of the extremum. On a monotone triple, including ties, it vanishes. Prove the identity in a small Lean lemma if execution is approved, or give the exact integer derivation. Reuse the existing chamber and sign checks from AX-CH and the finite projection theorem from AX-WIN. Check signed contributions. On paired sites where both the residual and the cosine change sign their product has the same sign. A claimed cancellation from half-period antisymmetry alone fails this check.
2. Test one summation-by-parts route on the actual recurrence. For each \(s\), let \(P_s(k)=\sum_{n=0}^{k-1}(r_n(s)-\bar r(s))\), with \(\bar r(s)=N^{-1}\sum_n r_n(s)\). Because \(\sum_n c_n=0\) and \(P_s(0)=P_s(N)=0\), the cyclic summation-by-parts bound is \(|g_N(s)|\le(2\pi/N)\sum_{k=0}^{N-1}|P_s(k)|\le2\pi\max_k|P_s(k)|\). The concrete target is \(\sum_{1\le s<T_N}(T_N-s)\max_{0\le k\le N}|P_s(k)|=o(NA_N)\). Use step 1 to express each prefix as a signed sum of four mod-five residue counts and the extrema gap sum. Seek an update identity that writes the net imbalance as boundary terms and a remainder with a bound uniform over prefixes, starting from the fixed data. Keep joint cancellation between the two terms. A bound uniform in time of order \(o(N)\) for the primitive suffices. A weaker bound with the displayed time weights also suffices. If the primitive route fails, record the first uncontrolled term and assess only whether its actual Fourier projection admits a direct exact bound.
3. An exclusion of PC must use the stipulated trajectory on an unbounded subsequence, with \(D_N(T_N)\ge\epsilon NA_N\) for some fixed \(\epsilon>0\). A sufficient witness would be a positive fraction of times bounded away from \(T_N\) with \(|g_N(s)|\ge\epsilon N\) on that subsequence. A single size, a failed auxiliary estimate or a freely prescribed forcing cannot exclude PC. Use P-SHARP's nonlocal forcing as the existing guard against arguments using the pointwise chamber bound alone. The archived \(D_N(T_N)/|a_0|\) values \(0.059,0.039,0.026,0.018\) motivate the test. They are descriptive data on four rings and carry no asymptotic verdict. [Chamber and extrema controls](https://github.com/amaybaum/incompleteness/blob/b2ac5bf8511766d646e7e11716baee7872bda35b/verification/programmes/substratum/ax-ch-1049-20261206/RESULT.md#L36) · [Forcing control](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/RESULT.md#L121) · [Recorded observations](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/RESULT.md#L225)

## Verdict and stopping point

| Verdict | Required evidence |
| --- | --- |
| PC proved | A vanishing bound on \(D_N(T_N)/(N A_N)\) for the specified family, with the stated lower-bound corollary. |
| PC refuted | A verified nonvanishing lower bound on that ratio for actual trajectories along an unbounded subsequence. The wave mismatch still needs its own conclusion. |
| OPEN | Neither bound is proved. Record the exact obstruction and any proved finite or conditional lemma with its hypotheses. |

Carry H-ARCH, the provisional unbounded-integer modelling condition, and R-SITE, the site-amplitude readout convention. H-WIN and H-READ remain conditions for a physical interpretation. The site readout's physical source remains unresolved. The prospective proof uses the prescribed trajectory without R2, randomized rounding, equidistribution as a premise or any claimed new physical sourcing. Keep archived records and verdicts intact. JET-T, AX-CH and AX-WIN are required support off `main`, in that dependency order. [Inherited modelling conditions](https://github.com/amaybaum/incompleteness/blob/eea54753cd02da463b69a78965bfefadc9203c7d/verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md#L172)

Propose one writer, one independent non-author result reviewer, one proof session capped at 90 minutes, and at most one local Lean module with the existing Mathlib and up to 10 minutes of local CPU. Use the archived exact controls and outputs without reruns. Stop at a verdict, an unresolved deterministic balance after the two proof routes, a need for new assumptions, or a resource limit. The scope ends at the fixed family. A wider amplitude window, another rule, another profile or new simulations require a separate decision. #1236 remains paused and the deferred #865 investigations stay outside this unit.
