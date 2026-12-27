# #1049 — Does the first projected residual persist?

## Goal and fixed trajectory

Determine whether the actual \(F_{2/5}\) trajectory sustains a nonzero projected residual through a positive fraction of the wave horizon. Work backward from the #1049 target of a valid observer-level wave comparison. AX-WIN needs a bound on the time-weighted absolute residual, while #1820 supplies a nonzero initial value and a vanishing normalized contribution from the early logarithmic interval. A deterministic bound on the subsequent change of the projected residual could make that initial bias a decisive obstruction to the proposed estimate. This is a conditional research model with H-ARCH and R-SITE, with H-WIN and H-READ carried for a physical interpretation. [Owner planning decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7516483333) · [AoP–Lean method](https://github.com/amaybaum/incompleteness/blob/7a64b3ecb909078043d4f619d02801892373ed35/AGENTS.md#L1532) · [Reviewed result and setting](https://github.com/amaybaum/incompleteness/blob/86b314d8c0680bc5a2c847377fc4282650fe74a5/verification/programmes/substratum/axis-projected-residual-1049-20261208/RESULT.md#L1)

Use exactly the #1820 trajectory on \(N=2^j\), \(j\ge9\), with \(\ell=N/(2\pi)\), \(A_N=\lceil\ell^2\rceil\), \(T_N=\lceil\sqrt3\,\ell\rceil\), and both initial slices equal to \(\lfloor A_N\cos(2\pi n/N)+1/2\rfloor\). Keep the original ring, rounded rule and site readout. Write \(c_n=\cos(2\pi n/N)\) and \(g_N(s)=\sum_n c_n r_n(s)\) for the residual from the \(3/5\) chamber stencil. The inherited verdict is **OPEN** for PC, which asks whether \(D_N(T_N)/(N A_N)\to0\) with \(D_N(t)=\sum_{1\le s<t}(t-s)|g_N(s)|\). The inherited anchor is \(g_N(1)/N\to-\gamma\), \(\gamma=1/5-1/(3\pi)>0\). The prior prefix identity and logarithmic bound retain their original scopes.

## One milestone — Persistence of the initial bias

Use the integer strain \(u_n(s)=y_n(s)-y_{n-1}(s)\) and the integer time increment \(v_n(s)=y_n(s)-y_n(s-1)\). For adjacent strains \(u,w\), put

$$
J(u)=\operatorname{nint}(3u/5),\quad
E(u,w)=\operatorname{med}(u,0,-w),\quad
a(u,w)=\operatorname{nint}\big((3(w-u)+2E(u,w))/5\big).
$$

Check the following finite identities against the accepted ring update. With \(a_n(s)=a(u_n(s),u_{n+1}(s))\), the exact time step is \(v_n(s+1)=v_n(s)+a_n(s)\) and \(u_n(s+1)=u_n(s)+v_n(s+1)-v_{n-1}(s+1)\). Test the integer remainder \(K_n(s)=a_n(s)-J(u_{n+1}(s))+J(u_n(s))\). Subtracting the chamber stencil leaves \(K_n(s)\) and a spatial difference of \(J(u)-3u/5\), a bounded rounding term. Check that this difference contributes only \(O(1)\) to \(g_N(s)\) at each slice by cyclic summation by parts. Keep \(K_n\) intact, including the extrema contribution.

The target estimate is, for some fixed \(0<\delta<\sqrt3/(4\pi)\),

$$
\limsup_{N\to\infty}\frac1N\sum_{1\le s<\lfloor\delta N\rfloor}
\left|\sum_n c_n\big(K_n(s+1)-K_n(s)\big)\right|<\frac{\gamma}{2}.
$$

This sufficient estimate would keep \(g_N(s)/N\) away from zero over a positive fraction of the horizon and give a positive lower bound on \(D_N(T_N)/(NA_N)\). Verify the transfer with the actual \(T_N,A_N\) and keep the absolute values at both quantifiers. The estimate tests stability of the signed spatial projection, rather than smallness of the residual within a slice. It is an obligation on the actual trajectory.

## Exact route and tests of its hypotheses

Split \(K_n\) into the rounding carry \(\operatorname{nint}(3(w-u)/5)-J(w)+J(u)\), fixed by the two strain residues modulo five, and the additional integer change from \(2E\) at extrema. Starting from the two-strain recurrence, look for an exact decomposition of \(K_n(s+1)-K_n(s)\) into a spatial difference \(F_n(s)-F_{n-1}(s)\) and a term \(S_n(s)\). The test is whether the *actual* updates transport carry changes between neighboring sites with bounded flux, and whether the remaining carry changes and signed extrema satisfy the required projection bound. A precise sufficient version would bound

$$
\frac{2\pi}{N^2}\sum_{1\le s<\lfloor\delta N\rfloor}\sum_n |F_n(s)|
+\frac1N\sum_{1\le s<\lfloor\delta N\rfloor}\left|\sum_n c_n S_n(s)\right|
$$

strictly below \(\gamma/2\) in the limit superior. A bounded per-site flux suffices for the first term to be \(O(\delta)\). Require an explicit identity and a proved estimate on the remaining term. Test both on the full integer strain and increment equation, reducing modulo five only when justified. The residue map may lose information needed for the next step, and the extrema term can depend on the full gaps. If a proposed transport identity fails, retain that failure at its exact scope.

As the first check on the actual dynamic hypothesis, use the already proved initial phase distribution in #1820 on a fixed two-neighbor window to determine or bound the projection change from \(s=1\) to \(s=2\). Use \(y(2)=Y+a(Y)\), where \(a(Y)\) is the acceleration obtained from the initial slice. Away from the turning points, a fixed window of the rounded cosine is described by its initial fractional phase, fractional slope and local quadratic curvature. Verify the resulting finite floor regions and their boundaries analytically, including the contribution of the omitted turning neighborhoods. A first-step change of size at least \(\gamma/2\) in the limit would exclude the milestone estimate, since it is one absolute summand. A smaller change leaves the later transport bound to be proved. This check addresses a stated obstruction and stops at the next slice.

Use two fixed algebraic controls. Equal neighboring strains give zero carry and zero extrema term. The residue loop \(0\to1\to2\to0\) tests an arbitrary-slice telescoping claim by giving a nonzero sum of rounding carries. It is a mathematical control, outside the stipulated trajectory. Reuse #1820's reviewed bias, early-step bound and AX-WIN forcing control without rerunning them. An algebraic control cannot supply a trajectory estimate, and a time sum of signed projections cannot replace the required interval of absolute values. [Prior first-step proof](https://github.com/amaybaum/incompleteness/blob/86b314d8c0680bc5a2c847377fc4282650fe74a5/verification/programmes/substratum/axis-projected-residual-1049-20261208/RESULT.md#L26) · [AX-WIN forcing control](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/RESULT.md#L121)

## Decision and limits

**Refute PC** only with a nonvanishing lower bound for \(D_N(T_N)/(NA_N)\) on the stipulated trajectory along an unbounded dyadic subsequence. **Prove PC** only with a vanishing bound on the same quantity. A failed signed-current estimate rules out that estimate and leaves PC **OPEN** unless the actual horizon quantity is separately decided. The wave mismatch would remain a separate question after a refutation of PC. Preserve the evidence level of the finite identities, the quantitative estimate and any paper limit.

Seek one small reusable Lean lemma for the integer decomposition or the implication from a spatial flux bound. Use paper analysis for the arc integrals or trajectory estimate if more productive. After separate approval, allow one proof session of at most 90 minutes and 10 minutes of local CPU on the existing toolchain. Stop at a decision, the first unsupported propagation condition, or the cap. No new rule, parameter sweep, simulation grid, calibration, statistical equilibration premise or physical readout claim is in scope. The #1236 pause and the #865 deferrals stand.
