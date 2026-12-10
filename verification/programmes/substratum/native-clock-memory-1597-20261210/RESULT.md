# Native clock memory and the second-order frame reading

**Accountable Issue:** #1597, OI-MM. This is the paper-only result for the two specified memory models S and T in the frozen Revision 2 plan. The calculation is on the conditional normalized branch of SM Theorem 4 and on its proposed linear real lift. The models change the leading massive-block clock coefficient. At fixed admissible gap and coupling, both keep the leading frame-sensitive term strictly negative as \(\mu\uparrow1\). The massless limit of \(\partial_\mu r\) is finite at fixed interior parameters, and admissible joint approaches can make it unbounded. No premise is adopted. Physical measurement sourcing remains **NOT PASSED**.

The plan SHA-256 is **028db234ea1166fd9e40f5241b3a232bc79d0207e3c36316f9cc03abf4a9a9ac**. The plan, independent plan review and C-pre were committed before the derivation at **d47d6b9973bf28c176340215f9d3789e65098749**. The C-pre file SHA-256 is **5ae4a715573f063cddab297d464a1cc799d0fd4c19191bd27b60e5b4b470d852**. Owner amaybaum replied “Approved” in the coordinating Codex session on 2026-12-10, received by 09:09:51 UTC, adopting the exact plan in section D and extending the supporting-tier reason to this successor. [Preregistration](https://github.com/amaybaum/incompleteness/commit/d47d6b9973bf28c176340215f9d3789e65098749) · [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7580994911) · [Guiding draft](https://github.com/amaybaum/incompleteness/pull/1874)

## Verdicts

1. On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member S of class 𝒞 (not adopted), **DECIDED**. The closed form below gives \(g_{2,S}=-(\frac{1+q/d^2}{1-q/d}-\frac13)(1-\mu)+O((1-\mu)^2)\) at fixed admissible parameters. P1 and P2 remain open.
2. On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member T of class 𝒞 (not adopted), **DECIDED**. The closed form below gives \(g_{2,T}=-(1+\frac{2q}{(d+q)^2}-\frac{1}{3(1+q/d)})(1-\mu)+O((1-\mu)^2)\) at fixed admissible parameters on the selected branch reaching the massless signal. P1 and P2 remain open.
3. On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member S of class 𝒞 (not adopted), **SIGN-DEFINITE** for the fixed-parameter leading coefficient in \(1-\mu\). There is no null of that coefficient within the stated domain. P1 and P2 remain open.
4. On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member T of class 𝒞 (not adopted), **SIGN-DEFINITE** for the fixed-parameter leading coefficient in \(1-\mu\). There is no null of that coefficient within the stated domain. P1 and P2 remain open.
5. On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member S of class 𝒞 (not adopted), **UNBOUNDED** for \(\partial_\mu r\) over the full admissible family, as witnessed by paths below. This includes a path approaching \(\mu=1\). An explicit uniform bound holds on the separated near-massless subdomain given below. P1 and P2 remain open.
6. On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member T of class 𝒞 (not adopted), **UNBOUNDED** for \(\partial_\mu r\) over the full admissible family, as witnessed by paths below. This includes a path approaching \(\mu=1\). An explicit uniform bound holds on the separated near-massless subdomain given below. P1 and P2 remain open.

**Productivity (§A.31).** NEW for the parameter-dependent leading coefficients, their sign in these two memory models and the differentiated boundary comparisons. ELABORATING for the use of the predecessor's free-block reduction. These results fulfil the plan's productivity test via (a), (b) and (c).

## N0. Explicit reversible realizations

Use lattice units with spatial step one. Write \(x=\cos\omega\), \(h=\cos\Omega\), \(d=1-h\), \(q=2g^2\) and \(F=1-f(\mathbf k)=|\mathbf k|^2/6+O(|\mathbf k|^4)\). Thus \(-1<h<1\) and \(q\ge0\). For one block let \(u_t\) be the current visible and hidden fields as a two-vector. Take the update
\[
(u_t,u_{t-1})\longmapsto(2A_Xu_t-u_{t-1},u_t),\qquad
A_S=\begin{pmatrix}\mu f&g\\2gF&h\end{pmatrix},\qquad
A_T=\begin{pmatrix}\mu f-q&g\\2g(1-h)&h\end{pmatrix}.
\]
The displayed entries are Fourier symbols of real translation-invariant operators. The inverse sends \((v,w)\) to \((w,2A_Xw-v)\), which is also the forward rule conjugated by interchanging the two time slots. No condition on invertibility of \(A_X\) is needed. Each spatial symbol is invariant under cubic signed permutations. Taking one identical hidden copy per visible component makes the coupling commute with simultaneous signed permutations of the component fields at the symmetric point. On the named diagonalizable branch, transforming the two component spaces together to the \(M\) eigenbasis makes the six two-field fibres independent.

For \(z=e^{i\omega}\), eliminating the past slot in \(zI-U\) gives \(2(xI-A_X)\). Eliminating the hidden current field from this pencil gives \(2d_X\), where
\[
d_S=x-\mu f-\frac{qF}{x-h},\qquad
d_T=x-\mu f+q-\frac{q(1-h)}{x-h}
    =x-\mu f-\frac{q(1-x)}{x-h}.
\]
This gives exactly the two prescribed meromorphic scalar symbols. For T, the equivalent derivative-coupled equations in fields \((u,w-2gu)\), with \(w\) the hidden field above, are \((X-\mu f)u-g(w-2gu)=0\) and \((X-h)(w-2gu)-2g(1-X)u=0\), where \(X\) averages the forward and backward time shift. This rewriting does not supply any physical observer projection. **N0 closed for S and T.** The reversible realization is a named comparator on the lift. The PB condition on the observer and measure retains its assumed status. [Memory Schur complement](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L242-L252) · [Comparator motivation](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L226) · [PB and diagonalization](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L370-L392)

**Lemmas R and U.** The common kernels above act as scalars on each diagonal block of \(M\), so the same function \(r(\mu;g,\Omega)\) is evaluated at the block's \(\mu\). All entries and their elimination depend on a periodic representative only through the parity-symmetric symbol at its permitted \(\mathbf k\). For representatives containing a given mode the fibre formula is identical. The Taylor coefficients are coefficients of that common symbol near zero. This is not a claim of a continuously selectable momentum or velocity on one finite representative. [Diagonalized kernel](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L388-L394) · [Fibre statement](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L252)

## N1. Rest roots, signal and operational domain

For a chosen massive root \(x_*=\cos m'\), write \(x=x_*-\sigma F+O(F^2)\). Then \(H=\sigma/(3\sin m')\). At \(\mu=1\) the signal root is \(x=1\) at rest. If its coefficient \(\sigma_0>0\), then \(c^2=\sigma_0/3\) because \(\cos\omega=1-\omega^2/2+O(\omega^4)\).

**S.** At rest, the two roots are \(\mu,h\). The selected root is \(x_*=\mu\) with \(0<\mu<1\). At finite \(q>0\), \(\mu=h\) fails the separation condition. For \(\mu\ne h\),
\[
a=1-q/d,\qquad \sigma_S=\mu-\frac{q}{\mu-h},\qquad c_S^2=\frac a3 .
\]
Thus the operational domain requires \(q<d\) and \(\sigma_S>0\). For \(\mu<h\) the latter inequality holds automatically. For \(\mu>h\) it reads \(q<\mu(\mu-h)\). The record of the flat case \(h=0,\mu=1/2,q=1/4\) is CLOCK-DEGENERATE. It has \(\sigma_S=0\) while \(a>0\). A negative \(\sigma_S\) is outside the positive clock comparison. The two rest frequencies are real, and the separated roots and positive coefficients give real local signal and packet branches.

**T.** At rest, the roots solve
\[
(x-\mu)(x-h)-q(1-x)=0,\qquad
x_\pm=\frac{\mu+h-q\ \pm\sqrt{(\mu-h-q)^2+4q(1-h)}}{2}.
\]
For \(q>0\), \(x_-<h<x_+\), from the polynomial's sign at \(h\). Its value at \(1\) is \((1-\mu)(1-h)>0\), so \(x_+<1\). Its value at \(-1\) is \((1+\mu)(1+h)-2q\), so both rest frequencies are real exactly when \(2q\le(1+\mu)(1+h)\). For \(\mu>h\) the continuation from the decoupled visible root selects \(x_+\). For \(\mu<h\) it selects \(x_-\). Along the lower branch the rest-real inequality must be strict to keep \(m'<\pi\). The discriminant stays positive along the nonzero \(q\) segment, and the rest-real inequality persists as \(q\) decreases. This selects the required continuous branch on that segment. A coupled path starting at the coincidence \(\mu=h,q=0\) is ROOT-OPEN. In K2 the decoupled visible field at \(q=0\) itself is read directly.

Define \(A_0=1+q/d\) and \(D(x)=1+qd/(x-h)^2\). Implicit differentiation of \(d_T\) gives
\[
\sigma_T=\frac{\mu}{D(x_*)}>0,\qquad c_T^2=\frac{1}{3A_0}.
\]
At the signal calibration point the other root is \(h-q\), which is real under the massive-domain bound above. For a rest root at the real-frequency edge, the frequency statement alone places no bound on general initial data. The selected massive root is kept interior and simple. All statements here are local to rest and the signal expansion. [Predecessor signal and packet conditions](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L31-L81) · [Repeated-root qualification](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L354-L366)

## N2–N3. Closed forms, leading coefficients and null test

Let \(L(x)=\sqrt{1-x^2}/\arccos x\) on \((-1,1)\), with its limiting value at \(1\). For the selected branch, \(v=Hk+O(|k|^3)\), \(R=m'-|v|^2/(2H)+O(|v|^4)\) and \(c_{\rm clock}^2=m'H\). The retained packet phase gives \(2\ln(R/R(0))=-|v|^2/c_{\rm clock}^2+O(|v|^4)\). The O3 log ratio uses this term minus \(\ln(1-|v|^2/c^2)\) at the two observed clocks. In inherited signal-speed units the coefficient is \(g_2=1-c^2/c_{\rm clock}^2\). Velocities here evaluate the theoretical branch. The observable itself remains the predecessor's ratio of the two recorded transfer factors. [O3 formula and converse](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L44-L55) · [Converse scope](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L85-L93)

Consequently
\[
\begin{array}{c|c|c|c}
 &m'&c_{\rm clock}^2 & r=c^2/c_{\rm clock}^2\\ \hline
 S & \arccos\mu & \sigma_S/(3L(\mu)) & a L(\mu)/\sigma_S \\
 T & \arccos x_* & \mu/(3D(x_*)L(x_*)) & D(x_*)L(x_*)/(A_0\mu).
\end{array}
\]
These give \(g_2=1-r\) throughout the admitted massive domain. An independent way to obtain the phase coefficient directly in \(v\) is to use \(F=|v|^2/(6H^2)+O(|v|^4)\) and \(x-x_*=-\sin m'(\omega-m')+O(|v|^4)\) in the scalar zero. Its derivatives obey \(d_F/d_x=\sigma\) at rest. Thus \(\omega-m'=\sigma |v|^2/(6H^2\sin m')+O(|v|^4)=|v|^2/(2H)+O(|v|^4)\). The \(k\cdot v\) term removes twice this quadratic term.

For \(\varepsilon=1-\mu\downarrow0\) at fixed parameters, the expansions below occur on the branch reaching the signal. For T such an admissible approach needs \(q<1+h\). At \(q=1+h\) the lower rest frequency is outside the real range for each \(\mu<1\). The \(\mu<h\) regions may have an admitted clock at fixed \(\mu\) with a value given by the table. They do not furnish a fixed-gap approach to \(\mu=1\).

- **S.** With \(a>0\), \(\sigma_S=a-(1+q/d^2)\varepsilon+O(\varepsilon^2)\). Also \(L(1-\varepsilon)=1-\varepsilon/3+O(\varepsilon^2)\) from the sine and cosine series. Therefore \(r_S=1+k_S\varepsilon+O(\varepsilon^2)\), with \(k_S=(1+q/d^2)/a-1/3\). Since \(q\ge0\) and \(a\le1\), \(k_S\ge2/3\) with strict inequality at \(q>0\).
- **T.** On the selected upper branch, put \(u=1-x_*\). The rest equation is \(\varepsilon=u(1+q/(d-u))\), hence \(u=\varepsilon/A_0+O(\varepsilon^2)\). Then \(D(x_*)=A_0+2qu/d^2+O(u^2)\) and \(L(x_*)=1-u/3+O(u^2)\). Multiplying and expanding \(1/\mu\) gives \(r_T=1+k_T\varepsilon+O(\varepsilon^2)\), with \(k_T=1+2q/(d+q)^2-1/(3A_0)\). Since \(A_0\ge1\), \(k_T\ge2/3\) with strict inequality at \(q>0\).

In both cases \(g_2=-k_X\varepsilon+O(\varepsilon^2)\). This is a fixed-parameter sign result for the leading coefficient. The limits \(m'^2=2\varepsilon+O(\varepsilon^2)\) in S and \(m'^2=2\varepsilon/A_0+O(\varepsilon^2)\) in T give the corresponding leading rest-angle coefficients \(-k_S/2\) and \(-A_0k_T/2\). For both models the coefficients differ from the free value \(-1/3\) at nonzero coupling. No conclusion about a null at finite mass or along all joint parameter paths is needed for the plan's leading-order null test. [Free coefficient and kernel reduction](https://github.com/amaybaum/incompleteness/blob/23aed33f939c8dcd0f2a37b692fb9604e8a344db/verification/programmes/substratum/native-clock-equivalence-1597-20261210/RESULT.md#L15-L23)

## N4. Fixed-parameter derivative, uniform bounds and singular paths

Differentiate at fixed \(q,h\) before varying these parameters. In T, implicit rest differentiation gives \(\partial_\mu x_*=1/D(x_*)\). With a prime denoting an ordinary \(x\)-derivative,
\[
L'(x)=\frac{\sin m-m\cos m}{m^2\sin m},\quad m=\arccos x,\qquad
D'(x)=-\frac{2qd}{(x-h)^3}.
\]
The exact derivatives are
\[
\partial_\mu r_S
=a\left(\frac{L'(\mu)}{\sigma_S}
-\frac{L(\mu)\,[1+q/(\mu-h)^2]}{\sigma_S^2}\right),
\qquad
\partial_\mu r_T
=\frac{1}{A_0}\left(
\frac{L'(x_*)+(D'(x_*)/D(x_*))L(x_*)}{\mu}
-\frac{D(x_*)L(x_*)}{\mu^2}\right).
\]

### Local limits and explicit uniform bounds

At fixed admissible parameters, \(L'(1)=1/3\) by the sine series. The derivative formulas at \(\mu\uparrow1\) give \(1/3-(1+q/d^2)/a=-k_S\) and \(1/(3A_0)-1-2q/(d+q)^2=-k_T\). The calculation by differentiation independently recovers the slopes of N2. Each limit is finite. These expressions also exhibit why fixed-parameter finiteness does not control a joint boundary.

For a direct uniform estimate, fix \(d_*>0\) and impose \(d\ge d_*\). In S also impose \(a\ge a_*>0\). Let \(\varepsilon=1-\mu\) satisfy
\[
0<\varepsilon\le\min\left(\tfrac12,\tfrac{d_*}2,\frac{a_*}{2(1+2/d_*)}\right)
\]
in S. Then \(\mu-h=d-\varepsilon\ge d/2\), and
\[
a-\sigma_S=\varepsilon\left(1+\frac{q}{d(d-\varepsilon)}\right)\le \varepsilon(1+2/d_*) .
\]
Thus \(\sigma_S\ge a/2\). In T it suffices that \(0<\varepsilon\le\min(1/2,d_*/2)\) on the rest-real domain. The continued root is upper and \(x_*\ge\mu\), hence \(x_*-h\ge d/2\), \(D/A_0\le4\) and \(|D'/D|\le 4/d_*\). For \(\mu,x_*\ge1/2\), \(0<L\le1\), and \(L'\le \pi/6\). The latter follows by writing \(\sin m-m\cos m=\int_0^m t\sin t\,dt\le m^3/3\) and using \(\sin m\ge2m/\pi\) for \(m\le\pi/2\). The two exact derivative formulas now give
\[
|\partial_\mu r_S|\le \pi/3+4(1+4/d_*)/a_*,
\qquad
|\partial_\mu r_T|\le \pi/3+8/d_*+16.
\]
This supplies uniform bounds up to the massless endpoint on the stated separated domains.

The same uniform boundedness can be checked through finite differences. In S the change in \(\sigma_S\) is bounded by \((1+4/d_*)|\Delta\mu|\) on the separated domain, and
\(\big|a/\sigma_{S,2}-a/\sigma_{S,1}\big|\le4|\Delta\sigma_S|/a_*\).
Together with the \(L\) bound this gives the S constant above. For T, let \(s_i=x_{*,i}-h>0\) at two values of \(\mu\) with the same \(q,h\). The rest equation gives
\(\Delta\mu=\Delta x_*(1+qd/(s_1s_2))\).
Thus \(|\Delta x_*|\le|\Delta\mu|\) and
\(\big|\Delta(D/A_0)\big|/|\Delta\mu|\le(1/s_1+1/s_2)/A_0\le4/d_*\).
Applying these two estimates to \(r=(D/A_0)L(x_*)/\mu\) gives another finite uniform bound, \(4\pi/3+8/d_*+16\), up to the same endpoint.

### Admissible boundary tests

In each path below the reported derivative is the fixed-\(q,h\) formula evaluated along the path.

| Boundary | S | T |
|---|---|---|
| Clock curvature tends to zero | Fix \(h=0,q=1/4\) and take \(\mu=1/2+t\), \(t\downarrow0\). Then \(a=3/4,\ \sigma_S\sim 2t\) and \(\sigma'_S\to2\). Thus \(\partial_\mu r_S\sim-3L(1/2)/(8t^2)\). All positive-curvature inputs are inside the domain before the limit. | Fix \(h=-1/2,q=1/8\) and take \(\mu\downarrow0\). The upper root tends to \(x_0=(\sqrt{57}-5)/16\), both rest frequencies are real, and \(D(x_0)\) is finite. Then \(H_T\) tends to zero with \(\mu\), and \(\partial_\mu r_T\sim-D(x_0)L(x_0)/(A_0\mu^2)\). |
| Selected clock shell approaches the hidden pole | Use the K5 paths \(h=1/2,\ \mu=h+\delta\). For \(q=\delta^3\), \(\partial_\mu r_S\to L'(h)/h-L(h)/h^2\). For \(q=\delta/4\), \(\sigma_S\to1/4\) and \(\partial_\mu r_S\sim-4L(h)/\delta\). The signal and clock coefficients are positive on both paths. | Set \(h=1/2,\ x_*=h+\delta\) and \(\mu=x_*-q(1-x_*)/\delta\). The choice \(q=\delta^3\) gives \(\mu>h\), \(D\to1\) and \(D'\to-1\), so the derivative is finite. For \(q=\delta^2\), \(\mu=h+\delta/2+\delta^2>h\), \(D=3/2\), and \(\partial_\mu r_T\sim-4L(h)/(3\delta)\). For small \(\delta>0\) the rest-real bound holds and both paths use the selected upper root. |
| Massless signal cone closes | Set \(h=1/2,\ \mu=1-\varepsilon,\ q=1/2-2\varepsilon\), \(\varepsilon\downarrow0\). Then \(a=4\varepsilon,\ \sigma_S=\varepsilon(1+2\varepsilon)/(1-2\varepsilon)>0\), and \(r_S\to4\) while \(\partial_\mu r_S\sim-12/\varepsilon\). With \(h=1/2,\mu=1/4\) fixed and \(q\uparrow1/2\), the same signal closure instead gives \(\partial_\mu r_S\to0\) since \(\sigma_S\) stays positive and \(a\to0\). | Set \(h=1-d,\ \mu=1-d/2\), and \(d\downarrow0\). The choices \(q=1\) and \(q=\sqrt d\) satisfy the rest-real bound for small \(d\), select the upper root and send \(1/A_0\to0\). In both cases \(u/d\le1/(2A_0)\to0\). Hence \(D/A_0\to1\) and \((q+d)(D'/D)/A_0\to-2\), using \(x_*-h=d-u\). The derivative tends to \(-3\) for \(q=1\) and is asymptotic to \(-2/\sqrt d\) for \(q=\sqrt d\). |

For the T signal paths, the last limit follows directly from \((D'/D)/A_0=-2(1-1/D)/(A_0(x_*-h))\) and \(A_0(x_*-h)=(q+d)(1-u/d)\). For the S signal paths, differentiating the inverse \(\sigma_S^{-1}\) gives the divergent term even though the prefactor \(a\) vanishes. In both models the full normalized ratio and the isolated pole coefficient have separate boundary behavior. The examples establish the stated orders and a failure of a uniform bound on the whole operational domain. They do not exhaust all possible multivariate parameter paths.

## Controls and execution record

| Control | Paper check and status |
|---|---|
| K1 | The symmetric all-massless comparison has a scalar response and common cone by PB and the identical two-field copies. Both \(\mu\uparrow1\) limits give \(r=1\) where the massive family reaches the calibration point. The compared difference vanishes. No massive clock at \(\mu=1\) is presumed. Pass. |
| K2, K3′ | At \(q=0\) both selected visible kernels reduce to \(x=\mu f\), so \(r=L(\mu)/\mu=\tan m/m\). With \(1-\widehat K=a_2|k|^2+O(k^4)\) one has \(H=2a_2\mu/\sin m\) and \(c^2=2a_2\). Their ratio cancels \(a_2\) and gives V11. Pass. |
| K3 | Outside PB, unequal squared couplings at fixed \(h\) give distinct massless coefficients by the exact S and T signal formulas. For the split-spectrum countercontrol use one reference signal cone when comparing the two blocks. Then the two limiting ratios relative to that reference differ. Separate self-normalization of each block gives unity and hides the split. This is an explicit symmetry-breaking control, not an O3 claim under PB. Centring, triggering and reading a physical pulse are supplied in this model. Pass on the cone-split criterion. |
| K4 | For the additive comparator \(x=\cos m-F\), \(H=1/(3\sin m)\). With \(c^2=1/3\) its ratio is \(\sin m/m<1\). Hence \(g_2=1-\sin m/m>0\), recovering C4 and its opposite sign. Pass. |
| K5 | With \(h=1/2,\delta=\mu-h\), the fixed-\(q\) derivative of \(q/\delta\) is \(-q/\delta^2\). Substituting \(q=\delta^3\) and \(q=\delta/4\) gives \(-\delta\) and \(-1/(4\delta)\). The two S paths in N4 exhibit the separately derived full-ratio behavior and account for the cancellation or amplification at signal closure. Pass. |
| K6 | A common positive factor applied to every block's quadratic spatial coefficient multiplies \(c^2\) and \(H\) by that factor with rest frequency fixed. It leaves \(r\), the normalized velocity relation and the native count comparison from the predecessor's K1–K3 unchanged at the order decided. Pass. |

C-pre preceded the realizations. Both members were realized before their results were used. K2 and K3′ were evaluated before applying the sign test, and K5 before assigning any bounds. Derivatives act on the spectral lift. No finite-alphabet differentiation or native reading of a lattice velocity is assumed. The symmetry control is outside PB and remains a comparison only. The declared sketch was not used. No script, CAS, Lean run or numerical check was run. Cases with a collided selected root, complex rest frequency, zero curvature or negative clock-cone curvature stay outside the operational comparison. No stop invalidated the listed admissible results. This execution remains within the 90-minute paper cap.

## Prerequisite evidence (§A.42 item 8)

| Source | Role and state |
|---|---|
| SM §4.1, Lemma 1c, Theorem 4, Prop. 4b and Lemma 6a at the pinned main source | Support on main for the Schur comparison, conditional branch, equivariance and the underlying eigenbasis statement. The explicit two-field realizations and all new derivatives are in this result. |
| #1870 at **23aed33f939c8dcd0f2a37b692fb9604e8a344db**, V2, V4, V11 and K1–K3 | Support off main for the operational O3 interpretation, packet-phase use, fixed-signal normalization, and the free and range-two reductions. That predecessor content must reach main before a dependent operational result lands. |
| #1870 at the same commit, controls C1 and C4 | Support off main for the known-answer control interpretation, including the additive sign comparator. |
| Owner decision, plan review, preregistration and guiding draft | Authorization, timing and scope provenance. The preregistered plan, C-pre and this evidence remain in the branch history. |

The absence of a leading null is conditional on the chosen modes and fixed parameters. The singular derivatives constrain these comparator families. They give no magnitude bound, no Michelson–Morley fringe, no physically calibrated detector, and no claim about a finite-alphabet realization or inter-species differences in nature. P1 and P2 remain open. Physical measurement sourcing remains **NOT PASSED**.
