# #1049 — The first projected-current change exceeds the persistence tolerance

**Persistence milestone refuted. Horizon PC remains OPEN.** On the stipulated \(F_{2/5}\) dyadic trajectory, the projected integer current changes by \(0.0568047976\ldots\) per site from slice 1 to slice 2. The permitted total change per site over the whole initial interval was \(\gamma/2=0.0469483523\ldots\). The strict inequality follows from the exact phase partition and bounds below. The first two slices contribute only \(O(N^{-1})\) to the normalized horizon allowance. [Execution approval](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7518815465)

This is a paper result on the accepted plan with SHA-256 fcbed95bf6cdd71b59b227f9ea04b2c197b2e080035a1a2d1e4942e38730c3af. It uses \(N=2^j,\ j\ge9\), \(h=2\pi/N=1/\ell\), \(A_N=\lceil\ell^2\rceil\), \(T_N=\lceil\sqrt3\,\ell\rceil\), and \(y_n(0)=y_n(1)=Y_n=\lfloor A_N\cos(hn)+1/2\rfloor\). The model and physical-interpretation conditions H-ARCH, R-SITE, H-WIN and H-READ retain their accepted scopes. The calculation uses the reviewed initial phase law and exact rational arithmetic for five-site floor regions. Lean was unavailable in the execution environment. [Reviewed #1820 result](https://github.com/amaybaum/incompleteness/blob/86b314d8c0680bc5a2c847377fc4282650fe74a5/verification/programmes/substratum/axis-projected-residual-1049-20261208/RESULT.md#L26)

## Exact residual and controls

For a triple \((x,z,b)\), the numerator of the axis update is \(x+b+4z+2\min(x,z,b)+2\max(x,z,b)\). Since the three order statistics sum to \(x+z+b\), this is \(10z+3(b+x-2z)+2(z-\operatorname{med}(x,z,b))\). With \(u=z-x\) and \(w=b-z\), the last difference is \(E(u,w)=\operatorname{med}(u,0,-w)\). Thus the rounded update minus \(2z\) is \(a(u,w)=\operatorname{nint}((3(w-u)+2E(u,w))/5)\).

At slice \(s\), set \(u_n=y_n(s)-y_{n-1}(s)\), \(v_n(s)=y_n(s)-y_n(s-1)\), and \(a_n(s)=a(u_n,u_{n+1})\). The second-order update gives

$$
v_n(s+1)=v_n(s)+a_n(s),\qquad
u_n(s+1)=u_n(s)+v_n(s+1)-v_{n-1}(s+1).
$$

With \(J(u)=\operatorname{nint}(3u/5)\) and \(e(u)=J(u)-3u/5\), define \(K_n(s)=a_n(s)-J(u_{n+1})+J(u_n)\). The chamber residual is

$$
r_n(s)=K_n(s)+e(u_{n+1})-e(u_n),\qquad |e(u)|\le 2/5.
$$

Write \(k_N(s)=\sum_n c_nK_n(s)\), \(g_N(s)=\sum_n c_nr_n(s)\), and \(c_n=\cos(hn)\). Cyclic summation by parts gives

$$
g_N(s)-k_N(s)=\sum_n(c_{n-1}-c_n)e(u_n),\qquad
|g_N(s)-k_N(s)|\le 4\pi/5 .
$$

The rounding carry is \(C(u,w)=\operatorname{nint}(3(w-u)/5)-J(w)+J(u)\). Integer translation of the rounding argument makes it a function of the two residues modulo five. The extrema correction is \(a(u,w)-\operatorname{nint}(3(w-u)/5)\), and their sum is \(K_n(s)\). Equal strains give \(C=0\) and \(E=0\). On the fixed algebraic loop \(0\to1\to2\to0\), the rounded increments are \(1,1,-1\), and the \(J\) terms telescope. The sum of the carries is 1, which rules out an arbitrary telescoping identity of the form \(C(u,w)=B(w)-B(u)\). This loop is an algebraic control outside the specified trajectory.

## The next slice on the actual trajectory

Let \(U_n=A_N c_n\), \(p_n=(U_{n+1}-U_{n-1})/2\), \(d_n=U_{n+1}+U_{n-1}-2U_n\), \(\alpha_n=\{U_n+1/2\}\), and \(\beta_n=\{p_n\}\). For each \(j\in\{-2,-1,0,1,2\}\),

$$
U_{n+j}=U_n+j p_n+j^2d_n/2+O(N^{-1}),\qquad
d_n=-\cos(hn)+o(1)
$$

uniformly in \(n\). For the first estimate, expand the two coefficients in \(U_{n+j}=U_n\cos(jh)+p_n\sin(jh)/\sin h\), using \(U_n=O(h^{-2})\) and \(p_n=O(h^{-1})\). The #1820 joint phase law makes the limiting \(x=hn\) uniform on the circle and \((\alpha,\beta)\) uniform on the unit square at each \(x\). After subtracting \(Y_n+j\lfloor p_n\rfloor\), the rounded window is described by

$$
Z_j=\lfloor\alpha+j\beta+j^2d/2\rfloor,\qquad
d=-\cos x,\qquad Z_0=0.
$$

At each \(x,\beta\), the local floor boundaries are a finite set in \(\alpha\). Removing arbitrarily small neighborhoods of the boundaries justifies the substitution of the limiting floor regions in the empirical mean.

On every closed arc away from the two turning points, the first differences of \(Y\) have magnitude bounded below by a positive arc-dependent constant times \(N\) and have one sign within each five-site window for large \(N\). In fact \(\|a(Y)\|_\infty=O(1)\) over the whole ring. The initial curvature is uniformly bounded by \(A_N|2\cos h-2|+2\), and \(2|E(u,w)|\le |w-u|\) because a nonzero \(E\) has the smaller magnitude of the opposite-sign gaps \(u,w\). This also bounds the second curvature, since \(y(2)=Y+a(Y)\). The same sign condition therefore holds at the second slice on each such arc. The residuals on both slices are uniformly bounded, so the normalized contribution of the omitted neighborhoods goes to zero with their angular measure.

Put \(H(l)=\operatorname{nint}(3l/5)\), \(L_j=Z_{j-1}+Z_{j+1}-2Z_j\) for \(j=-1,0,1\), and

$$
L^{(2)}=L_0+H(L_{-1})+H(L_1)-2H(L_0).
$$

Here \(L^{(2)}\) is the next curvature in the chamber, obtained by taking the spatial second difference of \(y(2)=Y+a(Y)\). Recentring at \(j\) changes the phases by the area-preserving map \((\alpha,\beta)\mapsto(\{\alpha+j\beta+j^2d/2\},\{\beta+jd\})\). The affine integer part cancels in the second difference, so \(L_j\) has the law of \(L_0\) at fixed \(d\). The three curvatures are evaluated jointly on the same phases throughout. In particular \(\mathbb E L^{(2)}=\mathbb E L_0\), so the change of the mean residual at \(d\) is

$$
q(d)=\mathbb E_{\alpha,\beta}[H(L^{(2)})-H(L_0)].
$$

The transformation \(d\mapsto-d\), \((\alpha,\beta)\mapsto(1-\alpha,1-\beta)\) replaces \(Z_j\) by \(j-Z_j\) off the floor boundaries. It negates both curvatures and \(q(d)\) since \(H\) is odd on integers. The cosine law and the bounded rounding term give the same change for either projection.

$$
\Delta=\lim_{N\to\infty}\frac{k_N(2)-k_N(1)}N
=\lim_{N\to\infty}\frac{g_N(2)-g_N(1)}N
=-\frac2\pi\int_0^1\frac{d\,q(d)}{\sqrt{1-d^2}}\,\mathrm d d.
$$

## Exact floor partition and strict bound

For \(0<d<1\) the lines \(\alpha+j\beta=m-j^2d/2\) partition the phase square. For \(j=-2,-1,1,2\) the respective lists of \(m\) are \((-1,0,1,2)\), \((0,1)\), \((1,2)\), and \((1,2,3,4)\). Include the four square edges. At an intersection of two nonparallel lines the two coordinates are affine in \(d\), by solving the two linear equations. Substituting those coordinates in every third line and collecting roots in \((0,1)\), together with the coincidences of parallel lines, gives the breakpoints below, including the two endpoints.

$$
0,\ 1/6,\ 1/4,\ 1/3,\ 1/2,\ 2/3,\ 3/4,\ 5/6,\ 1
$$

Persistent coincidences give no split. Within each open interval every cell has a fixed cyclic list of affine vertices. The shoelace formula makes its area quadratic in \(d\), hence three exact rational evaluations determine \(q\) on each interval.

For reproducibility, start with the counterclockwise unit square. For every floor line with affine left side \(f\) after moving the right side over, keep the two positive-area polygons formed by \(f\ge0\) and \(f\le0\). To form either, retain the old vertices on its side in boundary order and insert \(P+(Q-P)f(P)/(f(P)-f(Q))\) between adjacent vertices \(P,Q\) with opposite signs. Let \(Z_j\) be the floor at the arithmetic mean of the vertices of each remaining polygon. Its contribution is its shoelace area times \(H(L^{(2)})-H(L_0)\), with \(H(l)=\lfloor(3l+2)/5\rfloor\). Here are the resulting area sums at \(a+i(b-a)/4\), \(i=1,2,3\), for each interval \((a,b)\).

| \((a,b)\) | \(i=1\) | \(i=2\) | \(i=3\) |
|---|---:|---:|---:|
| \((0,1/6)\) | \(9/256\) | \(11/192\) | \(17/256\) |
| \((1/6,1/4)\) | \(57/1024\) | \(35/768\) | \(33/1024\) |
| \((1/4,1/3)\) | \(-23/9216\) | \(-47/2304\) | \(-39/1024\) |
| \((1/3,1/2)\) | \(-17/192\) | \(-17/144\) | \(-83/576\) |
| \((1/2,2/3)\) | \(-53/288\) | \(-7/36\) | \(-19/96\) |
| \((2/3,3/4)\) | \(-195/1024\) | \(-427/2304\) | \(-1651/9216\) |
| \((3/4,5/6)\) | \(-1507/9216\) | \(-355/2304\) | \(-147/1024\) |
| \((5/6,1)\) | \(-27/256\) | \(-43/576\) | \(-91/2304\) |

Combining adjacent equal polynomials gives the following expressions.

| \(d\) interval | \(q(d)\) |
|---|---|
| \((0,1/4)\) | \(d-15d^2/4\) |
| \((1/4,1/3)\) | \(1/4-d+d^2/4\) |
| \((1/3,1/2)\) | \(1/3-3d/2+d^2\) |
| \((1/2,2/3)\) | \(7/12-5d/2+2d^2\) |
| \((2/3,1)\) | \(1/4-3d/2+5d^2/4\) |

Write \(M(d)=\sqrt{1-d^2}\), and let \(I_{a,b}=\int_a^b d\,q(d)/M(d)\,\mathrm d d\). The first two quadratics have upper bounds \(1/15\) and \(1/64\), respectively. On \([1/3,1/2]\) and \([1/2,2/3]\), \(-q\) is concave and has endpoint minima \(1/18\) and \(1/6\). On \([2/3,1]\), \(-q=(1-d^2)(5d-1)/(4(1+d))\). The increasing ratio \((5d-1)/(1+d)\) is at least \(7/5\) starting at \(2/3\) and at least \(5/3\) starting at \(4/5\). Integrating these bounds yields

$$
\begin{aligned}
I_{0,1/3}&\le [1-M(1/4)]/15+[M(1/4)-M(1/3)]/64<0.0026,\\
-I_{1/3,1/2}&\ge [M(1/3)-M(1/2)]/18>0.0042,\\
-I_{1/2,2/3}&\ge [M(1/2)-M(2/3)]/6>0.0200,\\
-I_{2/3,1}&\ge 7M(2/3)^3/60+M(4/5)^3/45>0.0530 .
\end{aligned}
$$

The decimal bounds are rational. They follow by squaring the bounds \(0.9682<M(1/4)<0.9683\), \(M(1/3)>0.9428\), \(0.8660<M(1/2)<0.8661\), and \(0.7453<M(2/3)<0.7454\), and using \(M(4/5)=3/5\). Therefore \(-I_{0,1}>0.0746>31/420>\pi/20-1/12\), using \(\pi<22/7\). This proves \(\Delta>\gamma/2\). For the decimal display, the antiderivative for coefficients \(q(d)=A+Bd+Cd^2\) is \(-(A+C)M(d)+CM(d)^3/3+B(\arcsin d-d M(d))/2\).

## Consequence for the milestone and horizon

For a fixed \(0<\delta<\sqrt3/(4\pi)\), put \(m_N=\lfloor\delta N\rfloor\). The planned upper bound on \(N^{-1}\sum_{1\le s<m_N}|k_N(s+1)-k_N(s)|\) would have kept \(g_N(s)/N\le-\gamma/2\) for all \(1\le s\le m_N\) at large \(N\). This follows from \(g_N(1)/N\to-\gamma\), the bounded rounding term, and the strict gap in the proposed bound. It would give

$$
\liminf_N\frac{D_N(T_N)}{NA_N}
\ge \frac{\gamma}{2}(4\pi^2)\delta\big(\sqrt3/(2\pi)-\delta\big)>0 .
$$

The actual first summand alone puts the limit inferior of the total change divided by \(N\) at least \(\Delta>\gamma/2\) for every such \(\delta\). This decides the specified persistence estimate before a later transport bound is needed. In particular any transport decomposition \(K_n(s+1)-K_n(s)=F_n(s)-F_{n-1}(s)+S_n(s)\) whose two projected bounds met the proposed tolerance would contradict this summand, by \(|\sum_n c_n(F_n-F_{n-1})|\le(2\pi/N)\sum_n|F_n|\).

Both projections are \(O(N)\), so their combined contribution to \(D_N(T_N)/(NA_N)\) is \(O(N^{-1})\) at \(T_N=O(N)\) and \(A_N\sim N^2/(4\pi^2)\). The inherited \(O(N^{-1/2})\) bound for the early logarithmic interval and the archived finite forcing and chamber controls retain their original scopes. A bound or obstruction for the remaining weighted absolute projection is still required for PC. The wave mismatch and physical measurement sourcing are unresolved by this calculation. [Reviewed early-time bound](https://github.com/amaybaum/incompleteness/blob/86b314d8c0680bc5a2c847377fc4282650fe74a5/verification/programmes/substratum/axis-projected-residual-1049-20261208/RESULT.md#L68) · [AX-WIN finite controls](https://github.com/amaybaum/incompleteness/blob/6819ec5609fc4ad741934ffb3fc7072719db6c57/verification/programmes/substratum/ax-win-1049-20261207/RESULT.md#L121)
