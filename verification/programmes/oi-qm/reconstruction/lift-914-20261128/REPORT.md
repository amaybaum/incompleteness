# A spectral obstruction to the exact scalar wave lift under #914

**Result.** For the binary cubic native rule under full product Haar, every deterministic measurable lift that intertwines space and one tick of time with the specified real wave rule and has a finite one-site second moment is spatially and temporally constant almost surely. Its current scalar therefore cannot recover the fair bit $u_0$. The readout-preserving lift of the accepted plan does not exist.

**Evidence.** Paper proof (P-here), submitted for independent exact-head review. [Owner scope][owner] · [Exact plan][plan] · [Independent plan ACCEPT][plan-review]

## Fixed contract

Let $\Lambda=\mathbb Z^3$ and let $X=(\mathbb F_2^\Lambda)^2$, with current slice $u$ and previous slice $v$. Use the rule $F(u,v)=(Pu-v,u)$ with
$$
(Pu)_j=\sum_{k=1}^3 (u_{j+e_k}+u_{j-e_k}) \quad\text{in }\mathbb F_2 .
$$
The product Haar probability $\mu$ makes every coordinate on both slices an independent fair bit. The readout is the single current bit $\pi(u,v)=u_0$. The shifts $\tau_n$ use $(\tau_n u)_j=u_{j+n}$ and act on both slices. The continuous inverse $F^{-1}(a,b)=(b,Pb-a)$ makes $F$ a continuous automorphism of the compact additive group $X$, so it preserves Haar probability. The shifts also preserve $\mu$ and commute with $F$. [Native rule and tuple][native] · [Window convention][readout] · [Haar and invariance][haar]

On $Y=(\mathbb R^\Lambda)^2$ with its product Borel structure, use the real rule
$$
G(x,y)=(\tfrac13 P_{\mathbb R}x-y,x), \qquad
(P_{\mathbb R}x)_j=\sum_{k=1}^3(x_{j+e_k}+x_{j-e_k}).
$$
The real coefficient $1/3$ is SM's proposed gapless normalization for $d=3$. The coefficient of the native rule is $1$ in $\mathbb F_2$. Denote the same spatial shifts on $Y$ by $\tau_n^{\mathbb R}$. [SM §4.1][sm]

An admissible dynamical lift is a measurable $\Phi\colon X\to Y$ with
$$
\Phi\circ F=G\circ\Phi,\qquad
\Phi\circ\tau_n=\tau_n^{\mathbb R}\circ\Phi\quad(n\in\Lambda)
$$
$\mu$-almost surely, and $f=x_0\in L^2(X,\mu)$, where $(x,y)=\Phi(u,v)$ and $x_0$ denotes the current output at the origin as a function on $X$. Readout preservation additionally requires a fixed Borel $D\colon\mathbb R\to\mathbb F_2$ with $D(f)=u_0$ almost surely. Both slices and all lattice sites are allowed as inputs to $\Phi$. The $L^2$ condition is on one scalar random variable.

## Proof

### 1. Equation for the current scalar

Work in complex $L^2(\mu)$, which contains the real $f$. Write $Uh=h\circ F$ and $T_n h=h\circ \tau_n$. These are commuting unitaries. The second component of the time equation gives $y_0\circ F=f$. Using $F$-invariance, $y_0=U^{-1}f$ as an almost-sure identity. The space equation gives $x_j=T_j f$ for each $j$. Consequently the first component of the time equation at the origin is
$$
L f=0,\qquad
L=U+U^{-1}-\tfrac13\sum_{k=1}^3(T_{e_k}+T_{-e_k}).
\tag{1}
$$
All operations in (1) are on $L^2(\mu)$. The equations at individual sites are countable and may be taken on a common conull set.

### 2. Free character orbits

Let $R=\mathbb F_2[z_1^{\pm 1},z_2^{\pm 1},z_3^{\pm 1}]$ and $p=\sum_{k=1}^3 (z_k+z_k^{-1})$. For $w=(a,b)\in R^2$, define the Walsh character
$$
\chi_{a,b}(u,v)=(-1)^{\sum_{j\in\Lambda}(a_j u_j+b_j v_j)}
$$
with the exponent computed in $\mathbb F_2$, using the coefficients of $z^j$ in $a,b$. These characters form an orthonormal basis. Independence of the fair bits gives orthogonality, and the characters of the bits in any finite cylinder form a basis for the functions of those bits. Finite cylinder functions are dense because their increasing finite-coordinate algebras generate the product sigma algebra.

The operator $T_n$ sends the label $w$ to $z^n w$. The operator $U$ sends it to
$$
A w=(pa+b,-a),\qquad
A=\begin{pmatrix}p&1\\-1&0\end{pmatrix}.
\tag{2}
$$
For (2), substitute $F$ in the character. Symmetry of the stencil makes the coefficient paired with $u$ equal to $pa+b$, and the coefficient paired with $v$ is $-a$. The matrix is invertible over $R$, and $A+A^{-1}=pI$.

We show that the action $(t,n)\mapsto A^t z^n$ of $\mathbb Z\times\Lambda$ is free on each nonzero label. Suppose $A^t z^n w=w$ for $w\ne0$. For $t=0$ a nonzero component of $w$ and the integral-domain property of $R$ give $z^n=1$, so $n=0$. For $t\ne0$, inverting the pair if necessary gives $t>0$. Then
$$
(A^t+A^{-t})w=(z^{-n}+z^n)w.
$$
Define $D_0(s)=2$, $D_1(s)=s$ and $D_{r+1}(s)=sD_r(s)-D_{r-1}(s)$ in $\mathbb F_2[s]$. Here $D_0=0$ in the field. Multiplication by $A+A^{-1}=pI$ yields $A^r+A^{-r}=D_r(p)I$ by this recurrence, starting from $r=0,1$. Each $D_r$ for $r\ge1$ is monic of degree $r$, by induction. Since $w$ has a nonzero component in the domain $R$, we must have
$$
D_t(p)=z^{-n}+z^n.
\tag{3}
$$
For each $k$, the monomials $z_k^t$ and $z_k^{-t}$ in $p^t$ have coefficient one. Obtaining either extremal exponent forces the same direction in every one of the $t$ factors. A lower power of $p$ cannot reach these exponents. The left side of (3) contains at least six distinct monomials. The right side contains at most two. The contradiction proves freeness.

### 3. The wave multiplier on a nonconstant orbit

For a free orbit with representative $w$, the vectors $\chi_{A^t z^n w}$ are an orthonormal basis of its closed span, indexed by $(t,n)\in\mathbb Z^4$. This span is invariant under every $U^{\pm1}$ and $T_{\pm e_k}$. Map those basis vectors to $\exp(i(t\omega+n\cdot k))$ on the four-torus $\mathbb T^4$, where $\mathbb T=\mathbb R/(2\pi\mathbb Z)$ and each factor has normalized Lebesgue measure. Fourier series give a unitary identification with $L^2(\mathbb T^4)$. Under it $U$ multiplies by $\exp(i\omega)$ and $T_{e_j}$ by $\exp(ik_j)$. The operator $L$ in (1) multiplies by
$$
m(\omega,k)=2\cos\omega-\tfrac23(\cos k_1+\cos k_2+\cos k_3).
$$
For fixed $k$, the equation $m(\omega,k)=0$ has at most two solutions on $\mathbb T$. By Fubini the zero set of $m$ has measure zero. Multiplication by $m$ has trivial $L^2$ kernel on this orbit.

The nonzero labels partition into disjoint orbits. Their spans, together with the one-dimensional zero-label span, form an orthogonal direct sum of all $L^2(\mu)$. Equation (1) therefore leaves only the zero-label component, so $f$ is constant $\mu$-almost surely.

### 4. Constants and the readout

The constant component solves (1) because $L1=2-\tfrac13\cdot6=0$. For each $c\in\mathbb R$, the map to $x_j=y_j=c$ for all $j$ intertwines time and space. Conversely, if $f=c$ almost surely, spatial translations give $x_j=c$ almost surely for every $j$ and the second component of the time equation gives $y_j=c$. Countability yields the constant pair simultaneously at all sites. For any decoder $D$, the probability that $D(c)=u_0$ is exactly $1/2$ under $\mu$. That proves the obstruction.

As a check on the readout, the natural bit sign $(-1)^{u_0}=\chi_{\delta_0,0}$ is nonconstant and decodes the bit. Freeness makes its two time shifts and six spatial shifts in (1) eight distinct orthogonal characters. Its squared residual norm is $2+6/9=8/3$, by orthogonality. Both checks use the single fixed model and readout.

## What the result decides

- It rules out a deterministic, translation-equivariant, one-tick exact real wave representation with finite one-site second moment and recovery of the single raw bit, for this full product Haar law on the infinite binary cubic lattice. It covers arbitrary measurable dependence on the two native slices.
- The C-ENV sources fix the native tuple and the finite-window readout convention. The present test uses a singleton on the raw current slice. C-ENV's separate test of an added signal over a candidate background concerns different data. P2-MIN gives the full Haar law and its invariance, and leaves LIFT conditional. [C-ENV][native] · [Readout][readout] · [P2-MIN][haar]
- Earlier records identify the missing source of the scalar field and the missing map from the harmonic site operator to the operational configuration carrier. The present proof supplies an obstruction for the exact contract above. Phase 1 already uses the same polynomial recurrence family in its vacuum-revival analysis. Here the recurrence serves to exclude combined time and space stabilizers of nontrivial characters, which yields the spectral obstruction. [Scalar-field audit][field] · [L3 audit][l3] · [Phase 1 recurrence][revival]
- Approximation, other invariant laws, other target dynamics or sampling, stochastic representations, and lifts outside the finite-variance class remain open under this test. L3's operational interface and the independent H-PF obligation remain open. The conditional complex-carrier theorem retains its stated assumptions. Physical measurement sourcing remains **NOT PASSED**. [Complex-carrier scope][carrier] · [P2-MIN disposition][p2-disposition] · [L3 operational requirements][l3]

The paper test ends with the obstruction. The result is conditional on the specified infinite mathematical representative. Its evidence consists of the pinned sources and the analytic proof above.

[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7239901220
[plan]: https://github.com/amaybaum/incompleteness/blob/fbee987ce404afeac9db7d7e5641c986e3b2d85b/verification/programmes/oi-qm/reconstruction/lift-914-20261128/PLAN.md#L1-L31
[plan-review]: https://github.com/amaybaum/incompleteness/pull/1635#issuecomment-7239959715
[native]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PLAN.md#L37-L53
[readout]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/cenv-screen-20261127/PLAN.md#L115-L124
[haar]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L83-L96
[sm]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/papers/SM.md#L220-L232
[field]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/audits/foundations/a1-08-observer-field/FIELD-SOURCE.md#L1-L15
[l3]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/audits/foundations/lift-source-audit.md#L293-L324
[revival]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/phase1-post-a1-obstructions-20261127/REPORT-r3.md#L292-L308
[carrier]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/REPORT-r2.md#L502-L537
[p2-disposition]: https://github.com/amaybaum/incompleteness/blob/9be526b6458c53bb7801d094227ec27503121269/verification/programmes/oi-qm/reconstruction/p2-min-20261127/REPORT-r2.md#L370-L380
