# Axis-fraction moments of the corpus 1/d normalizations

The three $1/d$ normalizations of the flavour cluster are each the first-moment (cubic-singlet, $A_1$) identity of per-axis coefficients: the weight $w=1/d$ and the composite-Hessian eigenvalue $-1/d$ along $\mathbf 1$ are the degree-one Euler identity of the log-determinant, and the gapless condition $\alpha d=1$ is the trace condition $\sum_a\alpha_a=1$. The closure object of `papers/SM.md` §7.2, $\hat V_a(\hat D^\dagger\hat D)^{-1}\hat V_a=(\sin^2k_a/D)\,\mathbf 1_8$, carries only the sum-rule weight $w$. The $E$-channel coefficient $\lambda_E$ is a second moment of the axis-fraction distribution, and emergent isotropy fixes it in the infrared within each source convention: with the infinite-volume limit taken before the shell radius $\varepsilon\to0$, the limit is exactly $1/15$ (staggered, squared) and $-2/15$ (wave rule, linear). [Plan](SM-AXIS-FRACTION-MOMENTS-NEXT-PLAN.md) · [Plan review](SM-AXIS-FRACTION-MOMENTS-NEXT-PLAN-REVIEW.md) · [Predecessor result](SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md)

| Record | SHA-256 |
| --- | --- |
| Plan (frozen at `195d708f80f1d8a087f3cb49a551191cd68c9bfb`) | `8feb9a6201046c837b96f3c53ab797fb9b64cb9109e18b89ed74d1d3f83403ab` |
| Plan review | `cbb84437df16609de205e9f42bf78830b44a7b2e71828aa44e8387d5c803abb1` |
| `check_axis_fraction_moments.py` | `47ff0c9a4aeef251cc338d981726be5883b9ff4cd43546c34b9a9b1983ae5f76` |

Authorization: owner `amaybaum`, 2026-12-10, adopted the execution decision ("Approved"), recorded at amaybaum/incompleteness#914 comment 7578003806, item A.

Manuscript line numbers refer to `papers/SM.md` at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b` on `main`; the cited §4.1 and §7.2 lines are unchanged from the plan's citation at `38e84603`.

## Setting and conventions

Fix $d=n=3$, per-axis symbols $u_a(q)\ge0$, $S=\sum_au_a$, $t=m^2$, $M=t+\sum_a y_a^{p}u_a$ with $y_a=1+s_a$, and the uniform average $\langle\cdot\rangle$ on the fixed active set $\{S>0\}$. The two source conventions of P4 are

| Convention | Family | $p$ | $G(\mathbf y)$ |
| --- | --- | --- | --- |
| squared, half-log | staggered first-order $D$, $u_a=\sin^2q_a$ | 2 | $\tfrac12\langle\log M\rangle$ |
| linear, full log | wave rule, $u_a=\sin^2(q_a/2)$ | 1 | $\langle\log M\rangle$ |

At $\mathbf y=\mathbf 1$, $w_a=\partial_aG$ and $H_{ab}=\partial_a\partial_bG$:

$$
\text{squared: } w_a=\Big\langle\frac{u_a}{M}\Big\rangle,\quad H_{ab}=\delta_{ab}w_a-2\Big\langle\frac{u_au_b}{M^2}\Big\rangle;\qquad
\text{linear: } w_a=\Big\langle\frac{u_a}{M}\Big\rangle,\quad H_{ab}=-\Big\langle\frac{u_au_b}{M^2}\Big\rangle .
$$

For a cubic-equivariant $H=\alpha I+\beta\mathbf 1\mathbf 1^\top$, $\lambda_{A_1}=H_{aa}+(d-1)H_{ab}$ is the eigenvalue on $\mathbf 1$ and $\lambda_E=H_{aa}-H_{ab}$ is the scalar of $PHP$, $P=I-\mathbf 1\mathbf 1^\top/d$.

*Reading recorded for the wave rule.* P4 places the source on the one-link hopping coefficient. For the first-order staggered operator there is no on-site term per axis and the reading is unambiguous. For the second-order wave rule, the plan's Node 2–4 formulas and its family definition ($M=t+\sum_ay_au_a$, $u_a=\sin^2(q_a/2)$) place the source on the per-axis term $2\alpha_a(1-\cos k_a)$, the hop together with its share of the on-site term. That reading is used throughout. Under the alternative, a source on the bare hop coefficient alone, $1-\cos\omega(0)=1-\alpha\sum_ay_a$ moves with $\sum_as_a$, the $k=0$ gap opens or closes under a common rescaling and the active set is not fixed; that alternative is not computed.

## Controls

All exact entries were computed with `fractions.Fraction`; the exact values $\sin^2(\pi r)$ for the rational $r$ that occur are taken from the rational cosines $\cos2\pi r\in\{0,\pm\tfrac12,\pm1\}$, and any other $r$ raises an error. C6 is floating point and diagnostic.

| Control | Criterion as executed | Rows | Status |
| --- | --- | --- | --- |
| C1 Reproduction | staggered $L=4$: $H_{aa}=-8/63$, $H_{ab}=-13/126$, $\lambda_E=-1/42$ exactly | 1 | pass |
| C2 Euler (script check) | $\sum_aw_a=1$, $H\mathbf 1=-\mathbf w$, $\lambda_{A_1}=-1/3$ exactly at $m\downarrow0$ | 5 | pass |
| C3 Reparameterization (script check) | $c=y^2$: $H_y=4H_c+2\,\mathrm{diag}(\partial_cG)$ entrywise; $H_c\mathbf 1=-\nabla_cG$; staggered $L=12$ mapped to the linear form equals wave $L=6$ | 3 staggered, 1 pair | pass |
| C4 Cubic equivariance | all $H_{aa}$ equal and all $H_{ab}$, $a\ne b$, equal, exactly; at $m\downarrow0$ and at both $t$ of C7 | 5 | pass |
| C5 Degenerate comparator | constructed point mass $G=\log\sum_ay_a$: $\lambda_E=0$, $\lambda_{A_1}=-1/3$ | 1 | pass |
| C6 IR isotropy, per convention | continuum shell $\lvert q\rvert<\varepsilon$, $\varepsilon\in\{0.8,0.4,0.2\}$: deviation from the same-grid $\varepsilon\to0$ value falls by more than $3$ per halving, and that value is within $2\times10^{-3}$ of the convention's sphere value; the C3-mapped staggered shell value at $\varepsilon$ equals the wave shell value at $2\varepsilon$ to $10^{-12}$, for $\varepsilon\in\{0.4,0.2\}$ | 2 families | pass |
| C7 Active-set limit | at $t\in\{10^{-2},10^{-4}\}$ the Node 1 identities with their $O(m^2)$ terms hold exactly; the deviation of $(w,\lambda_E)$ from the $m\downarrow0$ rationals falls by at least $50$ when $t$ falls by $100$ | 5 | pass |

C2 and C3 test identities proved on paper in Nodes 1–2 and check the script, not the verdicts. The sphere values in the C6 comparison are the Node 4 derived values; the independent element of C6 is the grid quadrature of the shell averages from the actual dispersions. Its cross-convention sub-check compares two such quadratures numerically, which agree because of the Node 3 overlap, $\sin^2(\varepsilon x)=\sin^2(2\varepsilon x/2)$; the exact cross-convention identity of the sphere values is the C3 map applied to the derived values. The C6 and C7 operational thresholds are the executor's reading of "approach" and "converge with the derived $O(m^2)$ terms", which the plan does not quantify.

## Node 1 — Euler identity

At $t=0$, $M(\lambda\mathbf y)=\lambda^pM(\mathbf y)$ on every active mode, so in both conventions $G(\lambda\mathbf y)=G(\mathbf y)+\log\lambda$. Differentiating in $\lambda$ at $\lambda=1$ gives $\sum_ay_a\partial_aG=1$ for all $\mathbf y$; at $\mathbf y=\mathbf 1$ this is $\sum_aw_a=1$. Differentiating the same identity in $y_b$ gives $\partial_bG+\sum_ay_aH_{ab}=0$, so at $\mathbf y=\mathbf 1$

$$
H\mathbf 1=-\mathbf w .
$$

With cubic symmetry, $w_a=1/d$ and $\lambda_{A_1}=-1/d$. The argument uses only log-homogeneity: for $G$ log-homogeneous of any degree $h$, $\sum_aw_a=h$ and $H\mathbf 1=-\nabla G$; this is the form C3 checks in the variable $c=y^2$, where $h=\tfrac12$.

At $t>0$, $\sum_ay_a^{p}u_a=M-t$, so

$$
\sum_aw_a=1-t\Big\langle\frac1M\Big\rangle,\qquad
(H\mathbf 1)_b=-w_b+p\,t\Big\langle\frac{u_b}{M^2}\Big\rangle ,
$$

the second from $\partial_b\langle 1/M\rangle=-p\langle u_b/M^2\rangle$ at $\mathbf y=\mathbf 1$. The first is the staggered sum rule $d\,w+m^2\langle1/D\rangle=1$ of SM §7.2 (line 980). Both hold exactly at the two C7 masses. Against the preserved result, $H_{aa}+2H_{ab}=-8/63-13/63=-1/3$.

*Node verdict.* Instance (i), $w=1/d$, is the degree-one Euler identity $\sum_aw_a=1$ together with axis-permutation symmetry. Instance (ii), the eigenvalue $-1/d$ along $\mathbf 1$, is the derivative of the same identity, $H\mathbf 1=-\mathbf w$. Both are fixed by the first moment $w$; neither depends on any second moment, and neither carries $E$-channel content: $\mathbf 1$ spans $A_1$.

## Node 1b — gapless condition

With per-axis couplings, the rule $x_i(t+1)=\sum_a\alpha_a(x_{i+e_a}+x_{i-e_a})-x_i(t-1)$ has symbol $\cos\omega=\sum_a\alpha_a\cos k_a$ (SM §4.1, lines 224–232, with one coefficient per axis). At $k=0$, $\cos\omega(0)=\sum_a\alpha_a$, so for real couplings

$$
\omega(0)=0\iff\sum_a\alpha_a=1 .
$$

- It is a condition on the trace alone. A traceless change $\delta\alpha$ with $\sum_a\delta\alpha_a=0$, which spans $E$ for $d=3$, leaves $\omega(0)$ unchanged.
- Axis-permutation symmetry makes the $\alpha_a$ equal, so $\alpha_a=1/d$, which is $\alpha d=1$.
- The gapless condition fixes nothing in $E$. An $E$ component of $(\alpha_a)$ would appear as quadratic anisotropy, $1-\cos\omega=\tfrac12\sum_a\alpha_ak_a^2+O(k^4)$; its vanishing comes from cubic symmetry (Corollary 1a, line 258), not from gaplessness.
- Equivalently, $1-\cos\omega=(1-\sum_a\alpha_a)+2\sum_a\alpha_a\sin^2(k_a/2)$ exactly; the gapless condition removes the constant term and leaves a linear form in the per-axis symbols $u_a=\sin^2(k_a/2)$ whose weights sum to one. That linear form with no constant term is the $t=0$ comparison function of the linear convention, the case in which Node 1 holds with no $O(m^2)$ term.

The difference from (i)–(ii) is one of role: $\sum_aw_a=1$ is an identity satisfied by every log-homogeneous comparison function, while $\sum_a\alpha_a=1$ is a condition imposed on the operator to remove the gap. It meets the plan's test of sameness (a condition on $\sum_a\alpha_a$ alone, invariant under every traceless change, with $\alpha_a=1/d$ by cubic symmetry), and that is the reading applied.

*Node verdict.* Instance (iii) is the $A_1$ first-moment (trace) identity of the per-axis couplings in the sense the plan defines, with no $E$-channel content.

## Node 2 — E-channel closed form (reported)

Using the cubic symmetry $\langle u_a^2/M^2\rangle=\langle u_b^2/M^2\rangle$,

$$
\text{linear: }\lambda_E=-\tfrac12\Big\langle\frac{(u_a-u_b)^2}{M^2}\Big\rangle ,\qquad
\text{squared: }\lambda_E=w-\Big\langle\frac{(u_a-u_b)^2}{M^2}\Big\rangle .
$$

At $m\downarrow0$, with the axis fractions $f_a=u_a/S$, these are $-\tfrac12\langle(f_a-f_b)^2\rangle$ and $\tfrac1d-\langle(f_a-f_b)^2\rangle$: second moments of the axis-fraction distribution, which the symmetry does not fix. For staggered $L=4$, $u_a\in\{0,1\}$ and $\langle(f_a-f_b)^2\rangle=5/14$ over the seven active occupancy classes, giving $1/3-5/14=-1/42$. Under $c=y^2$ the squared convention maps to the linear form with $\lambda_E^{\rm lin}=(\lambda_E^{\rm sq}-w)/2$.

## Node 3 — confirmatory exact table

$d=n=3$, $m\downarrow0$ on the fixed active set; every closed form of Nodes 1–2 reproduces every entry exactly.

| Family, side | Convention | $w$ | $H_{aa}$ | $H_{ab}$ | $\lambda_{A_1}$ | $\lambda_E$ | Mapped linear-form $\lambda_E$ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| staggered, 4 | squared | $1/3$ | $-8/63$ | $-13/126$ | $-1/3$ | $-1/42$ | $-5/28$ |
| staggered, 6 | squared | $1/3$ | $-5/117$ | $-17/117$ | $-1/3$ | $4/39$ | $-3/26$ |
| staggered, 12 † | squared | $1/3$ | $-18713/49168350$ | $-16370737/98336700$ | $-1/3$ | $5444437/32778900$ | $-5481863/65557800$ |
| wave rule, 4 | linear | $1/3$ | $-2462/14175$ | $-2263/28350$ | $-1/3$ | $-887/9450$ | — |
| wave rule, 6 † | linear | $1/3$ | $-16408163/98336700$ | $-16370737/196673400$ | $-1/3$ | $-5481863/65557800$ | — |

† Overlapping pair. Since $\sin^2(2\pi k/2L)=\sin^2(\pi k/L)$, staggered on side $2L$ samples the same $u$-distribution as the wave rule on side $L$. The two rows differ only by convention: $H_{ab}$(wave, 6) $=\tfrac12H_{ab}$(staggered, 12), and the mapped staggered value equals the wave value, both exactly. The pair is not counted as independent evidence of family dependence. Staggered $L=4$ and wave $L=2$ would coincide in the same way.

$\lambda_{A_1}=-1/3$ in every row. $\lambda_E$ varies with the side and the family, including in sign; this follows from Node 2 and is recorded as a consequence.

## Node 4 — emergent isotropy in the infrared (reported)

Restrict the averages at $m=0$ to the shell $\lvert q\rvert<\varepsilon$. On a fixed torus that shell contains no active mode once $\varepsilon$ is below the smallest nonzero momentum, so the infinite-volume limit is taken first: the shell average is the continuum average over the ball $\lvert q\rvert<\varepsilon$, and then $\varepsilon\to0$. The statements of this node concern that iterated limit, not the finite-torus averages of Node 3. On the ball $u_a=c\,q_a^2(1+O(q_a^2))$ with one constant $c$ for all axes ($c=1$ staggered, $c=\tfrac14$ wave rule), and the $O(k^2)$ symbol is isotropic (P6), so $f_a=q_a^2/\lvert q\rvert^2+O(\varepsilon^2)$. The ball measure is rotation invariant, so as $\varepsilon\to0$ the direction $n=q/\lvert q\rvert$ is uniform on $S^{d-1}$, with

$$
\langle n_a^4\rangle=\frac{3}{d(d+2)},\qquad\langle n_a^2n_b^2\rangle=\frac{1}{d(d+2)},\qquad
\langle(f_a-f_b)^2\rangle\to\frac{4}{d(d+2)} .
$$

Hence

$$
\lambda_E^{\rm IR,sq}=\frac1d-\frac{4}{d(d+2)}=\frac{d-2}{d(d+2)},\qquad
\lambda_E^{\rm IR,lin}=-\frac{2}{d(d+2)} ,
$$

which at $d=3$ are $1/15$ (staggered, squared, half-log) and $-2/15$ (wave rule, linear, full log). Under the C3 map, $(1/15-1/3)/2=-2/15$: the staggered value meets the wave value. The Euler identity holds mode by mode, so $\lambda_{A_1}^{\rm IR}=-1/d$ on every shell.

| Family | $\varepsilon=0.8$ | $\varepsilon=0.4$ | $\varepsilon=0.2$ | same grid, $\varepsilon\to0$ | sphere value |
| --- | --- | --- | --- | --- | --- |
| staggered, squared | $+0.076493$ | $+0.068988$ | $+0.067153$ | $+0.066545$ | $1/15$ |
| staggered, mapped to linear | $-0.128420$ | $-0.132173$ | $-0.133090$ | — | $-2/15$ |
| wave rule, linear | $-0.132173$ | $-0.133090$ | $-0.133318$ | $-0.133394$ | $-2/15$ |

(Midpoint grid of $40^3$ points in the scaled cube, restricted to the unit ball; the residual at $\varepsilon\to0$ is the grid's quadrature error. The wave row at $\varepsilon$ equals the mapped staggered row at $\varepsilon/2$, the overlap of Node 3.)

*Report.* IR isotropy fixes $\lambda_E$ within each convention: yes. With the infinite-volume limit taken before $\varepsilon\to0$, the value of the limit is exactly $1/15$ (squared) and $-2/15$ (linear). These values are not mapped onto $\mathcal N$ or $\theta_0$.

## Node 5 — content of the closure object

The corner operator of `papers/oi_lattice_code/fermion/n_ratio_pt.py` (lines 44–73) is $\hat D=m\mathbf 1_8+i\sum_\nu\sin k_\nu\,\hat\eta_\nu$. Under $q=k+\pi A$, multiplication by $\eta_\nu(x)=(-1)^{\sum_{\mu<\nu}x_\mu}$ shifts the corner label $A\mapsto A+\zeta_\nu$ with $\zeta_\nu=\sum_{\mu<\nu}e_\mu$, and the centred difference contributes $i\sin(k_\nu+\pi A_\nu)=i(-1)^{A_\nu}\sin k_\nu$. So $\hat\eta_\nu$ is the corner permutation by $\zeta_\nu$ composed with $\mathrm{diag}((-1)^{A_\nu})$. Since $(\zeta_\nu)_\nu=0$, $\hat\eta_\nu$ is real symmetric and $\hat\eta_\nu^2=\mathbf 1_8$. For $\mu<\nu$, $(\zeta_\nu)_\mu=1$ and $(\zeta_\mu)_\nu=0$, so $\hat\eta_\mu\hat\eta_\nu=-\hat\eta_\nu\hat\eta_\mu$. (The driver also verifies these relations numerically for the matrices it derives from the position-space operator.) Therefore

$$
\hat D^\dagger\hat D=m^2+\Big(\sum_\nu\sin k_\nu\hat\eta_\nu\Big)^2=D(k)\,\mathbf 1_8,\qquad
\hat V_a(\hat D^\dagger\hat D)^{-1}\hat V_a=\frac{\sin^2k_a}{D(k)}\,\hat\eta_a^2=\frac{\sin^2k_a}{D(k)}\,\mathbf 1_8 ,
$$

exactly, at every $k$, with $\hat V_a=\sin k_a\,\hat\eta_a$ (driver lines 149–158).

- On the corner space the object is a multiple of the identity at every $k$. Its restriction to the $T_1$ corners is $\mathbf 1_3$, so in $\mathrm{Sym}^2(T_1)=A_1\oplus E\oplus T_2$ it has only the trace component; the $E$ and $T_2$ components vanish, as does the off-diagonal entry the matrix-element readings target.
- As a vector over the axis index, its average is $w_a\mathbf 1_8$ with $w_a=\langle\sin^2k_a/D\rangle$ equal for all $a$, and $\sum_aw_a=1-m^2\langle1/D\rangle$ (pointwise, $\sum_a\hat V_a(\hat D^\dagger\hat D)^{-1}\hat V_a=(1-m^2/D)\mathbf 1_8$). This is the $A_1$ first moment and the Node 1 sum rule of the squared convention.
- The object is evaluated at the cubic-symmetric point and involves no source derivative; no Hessian coefficient, and so no $\lambda_E$ or other second moment, enters. $\mathcal N=w^2$ (driver lines 162–170) uses only $w$, and $w\to1/d$ is the Euler identity.

*Node verdict.* The closure object is exactly proportional to $\mathbf 1_8$ on the corner space; $\mathcal N=w^2$ uses only $w$, and $w=1/d$ is the sum rule.

## Verdicts

Controls C1, C2, C3, C4, C5 and C7 pass exactly, and C6 passes as a diagnostic.

**Verdict A (Nodes 1, 1b): POSITIVE (shared identity).** Instances (i) $w=1/d$, (ii) $\lambda_{A_1}=-1/d$ and (iii) $\alpha d=1$ are each the trace / degree-one Euler identity of per-axis coefficients, with no $E$-channel content, over passing C1, C2 and C4. Instance (iii) is a normalization condition on the operator rather than an identity of its response; it is classed with (i)–(ii) under the plan's operational test, and that difference is stated in Node 1b.

**Verdict B (Node 5): A₁-ONLY.** The closure object $\hat V_a(\hat D^\dagger\hat D)^{-1}\hat V_a$ is exactly $(\sin^2k_a/D)\,\mathbf 1_8$ on the corner space, and $\mathcal N=w^2$ uses only $w$, with $w=1/d$ the sum rule. This verdict concerns the content of that object only. It is not a verdict on the normalization in SM §7.2.

**Reported, no verdict.** $\lambda_E$ is the second moment of Node 2, confirmed exactly in Node 3. IR isotropy fixes $\lambda_E$ within each convention: with the infinite-volume limit taken before $\varepsilon\to0$, the limit is exactly $1/15$ (squared) and $-2/15$ (linear).

## Scope and open inputs

The results hold for the free, cubic-symmetric comparison determinants named, with identity links, at $d=n=3$, under the P4 source conventions and the wave-rule reading recorded above. They concern neither an interacting nor a native measure (P5 is a posited comparator), nor any manuscript status. P1's carrier role (H-link) stays conditional, P2's $\alpha=1/d$ is observer-level with the map $\varphi\to L_{\rm obs}$ open, and the substrate criterion P3 stays posited; the $1/9$-versus-$1/16$ hinge rests on P3 alone.

No result here states what the splitting normalization should be. Any argument connecting the $A_1$ weight $w$, or the axis-source coefficient $\lambda_E$, to mass splittings needs inputs this unit does not supply:

- a map from the axis sources $s_a$, which span $A_1\oplus E$, to the mass-splitting operator space $\mathrm{Sym}^2(T_1)=A_1\oplus E\oplus T_2$, including the $T_2$ part that axis sources cannot reach;
- an account of why the symmetric ($A_1$) propagator weight multiplying the anisotropic amplitude squared $C_2(T_1)$ does, or does not, set the magnitude of the splitting, beyond the ordinary second-order structure;
- the native measure and observable map from a realized substrate update to the regulated response (P5);
- the spectral identification that P3 posits, linking a free-determinant coefficient to $\theta_0$.

No normalization formula was built from $\lambda_E$, $\lambda_{A_1}$ or $\lambda_E^{\rm IR}$ (stop (b) not reached), and no stop fired.

## Record finding for the owner

This is the recorded-status item of the plan's §2 (and plan-review finding N1), restated for the owner. It was recorded before execution and is not a consequence of Verdict B, which establishes no defect beyond the recorded open status; Nodes 1 and 5 supply only the exact identification of the computed object (identity-proportional on the corner space, with $w=1/d$ the Euler identity). It is not drawn from $\lambda_E$, and no manuscript, ledger or Issue text was changed.

- `papers/SM.md` line 980 states that the ground for $1/d$ "is argued rather than proved from the Yukawa structure", and in the same paragraph that "the magnitude normalization is derived, conditional only on the substrate criterion". Line 984 states that the computation "has been run to closure" and is "decisive at modest numerical precision".
- Under the substrate-eigenvalue reading that line 980 adopts, and with the substrate criterion P3, the computed object is the identity-proportional $A_1$ quantity of Node 5, and its value $w=1/d$ is the Euler identity of Node 1, which holds for every log-homogeneous comparison function. Under that reading and P3 the computation could not return a value other than $1/d^2$ at $d=3$, and the $1/(2d)$ alternative could not be returned. Under "Exactness and controls" this is a test that reproduces its own formula: it does not discriminate the splitting normalization. The quantity in the numerator of the defining formula, $\Sigma^{(2)}_{T_1,\text{off-diag}}$, is identically zero under every reading the driver evaluates, and the surviving reading is diagonal.
- The step from the per-axis $A_1$ weight to the magnitude of a cubic-breaking splitting is the open bridge of the previous section. On the Claim/evidence boundary this is "available → derived": the "derived" wording for the magnitude normalization is stronger than the cited computation supports. A statement within that support is that the per-axis weight $w=1/d$ is an identity, and that the identification of the splitting normalization with it remains open. This agrees with the recorded open status (LEDGER-r9 B-SM-FLAV-9, F-26, U-4; #1293 U-4).
- #1293 and LEDGER-r9 (U-4) quote SM:944, "A first-principles derivation of the specific 1/d amplitude scaling … remains an open task". That phrase does not occur in `papers/SM.md` on `main`; the quote is stale (§A.25).

## Reproduction

From the repository root:

```
python3 -I verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/check_axis_fraction_moments.py
```

Standard library only, deterministic, under 2 s. Expected: exit status 0, final line `ALL CONTROLS PASS`, every control line `PASS`, and the exact rationals of the Node 3 table printed per row (`w`, `H_aa`, `H_ab`, `lambda_A1`, `lambda_E`, and for staggered rows the mapped linear-form value). The C6 lines print the floating-point values of the Node 4 table to six decimals.

**Physical measurement sourcing remains NOT PASSED.**
