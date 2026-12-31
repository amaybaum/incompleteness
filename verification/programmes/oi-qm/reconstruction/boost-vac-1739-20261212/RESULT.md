# Boost symmetry tests one scalar spectral weight

**Conditional positive result for #1739 VF-1.** At fixed packet resolution a small independently established defect of the interpolated two-point law forces near equality of the scalar weights averaged over transported packets. At a fixed pair of separated packets, the NS-1 thermal weight has a boost defect bounded away from zero in the long-wave limit. A real classical Gaussian field passes the shape test at arbitrary positive scale. No statistical symmetry, native lift, physically qualified phase comparison or quantum law is inferred from OI.

[Execution decision](https://github.com/amaybaum/incompleteness/issues/1739#issuecomment-7642028625) · [Frozen scope](PLAN.md) at afdbe25dd541d74ba6b086db2919da4ff0480af9 · [Source control](SOURCE-CONTROL.md) · [Kernel boundary](BUILD.md). Base 1b48438ec417d37b1b5af3129c1d8fcf8fdb857f. The analytical steps below have paper-proof status except for the specified Lean lemmas. Physical measurement sourcing remains NOT PASSED. All implications are conditional on unqualified access hypotheses.

## 1. From a lattice mode to a two-sided spectrum

Use precisely the infinite-lattice scalar LIN and LIFT comparator in PLAN §1, fixed wave speed one, fixed $m>0$, tick $\tau$, spacing $\sqrt3\,\tau$, $0<m\tau<\pi/2$, $\alpha\mu_{\rm link}=\cos(m\tau)/3$ and no forcing. Write $k$ for physical spatial wavevector, $a=(2/3)\cos(m\tau)\sum_i\cos(\sqrt3\tau k_i)$ and $\theta=\arccos(a/2)$. All modes have $0<\theta<\pi$. The comparator and field normalization are supplied. A claim about native availability of the lift would require further evidence.

For the centered two-slice field of finite second moments, spatial translation invariance gives a finite positive Hermitian matrix spectral measure on the Brillouin torus. Use the assumed density $C$ relative to $d^3k$ (normalization absorbed in $C$). The finite shift stencil multiplies a Fourier mode by the real even symbol $a$. Updating both entries of the spatial covariance kernel therefore replaces $C$ by $F_a C F_a^\top$, $F_a(u,v)=(v,av-u)$. Second-order stationarity equates all Fourier coefficients at the lattice separations. Uniqueness of finite Fourier measures on the torus (density of trigonometric polynomials) gives equality almost everywhere. Reality gives $C(-k)=\overline{C(k)}$ and spatial inversion symmetry gives $C(-k)=C(k)$, hence the real symmetric reduction almost everywhere. No finite-torus limit is used.

For a symmetric block with entries $p,r',s$, stationarity is equivalent to $p=s$, $2r'=as$. Thus with $S=s\ge0$,

$$
 C=S\begin{pmatrix}1&\cos\theta\\ \cos\theta&1\end{pmatrix},
 \qquad \lambda=S\sin\theta .
$$

The two identities for the real block and stable normalization are kernel-checked in stationary_iff and stable_weight. Positivity comes from the input covariance. At lattice time lags 0 and 1 the current component has covariances $S,S\cos\theta$. The recurrence with coefficient $2\cos\theta$ determines $S\cos(j\theta)$ for every integer lag $j$, also backwards by the recurrence. With $\tau$ multiplying the covariance, set

$$
 p_\tau(k)=(\theta/\tau,k),\quad p(k)=(\Omega,k),\quad
 \Omega=\sqrt{m^2+|k|^2},\quad d\sigma_\tau=\tfrac{\tau}2 S\,d^3 k,\quad
 \nu_\tau(f)=\int f(p_\tau)\,d\sigma_\tau.
$$

Use principal waves $\exp(i(k\cdot x-Et))$. Adding the reflection of $\nu_\tau$ through the four-origin gives the real covariance. Evenness in $k$ gives exactly the sampled cosine covariance at $t=j\tau$. This fixes the interpolation without a law-dependent alias choice. The positive branch here is half of a symmetric classical spectrum. Nothing specifies a quantum ordering. The result concerns one scalar marginal only. No inference about other degenerate directions or cross components is needed.

## 2. The independent statistical input

Use the active boost $B_s(E,k_\parallel,k_\perp)=(E\cosh s+k_\parallel\sinh s,k_\parallel\cosh s+E\sinh s,k_\perp)$ in any fixed spatial direction. Take $R>0$, $0<b\le R$, $0<\rho<1/4$, $K=m(1+\rho)e^R$, $\Omega_B=\sqrt{m^2+K^2}$ and $\tau\Omega_B\le1/4$. The momentum buffer $D=\{|k|\le K\}$ lies in the Brillouin zone. Let $M=\sigma_\tau(D)>0$.

The additional input tested here is that for $|s|\le b$ and real Lipschitz tests whose support and pulled-back support are both inside the open future timelike cone and the closed Euclidean four-ball of radius $K$,

$$
 |\nu_\tau(f\circ B_s)-\nu_\tau(f)|
 \le\varepsilon M(\|f\|_\infty+m\,{\rm Lip}(f)). \tag{1}
$$

An application needs an independent upper bound for $\varepsilon$. A dispersion calculation alone supplies none of the requisite statistical agreement. Tests are applied to the original weights on the actual sampled waves. Boosts need not act on lattice solutions. Thermal separation below gives a direct control on this distinction.

## 3. Lattice and normalization errors

Put $x=\tau\Omega$, $t=m\tau$, $y_i=\sqrt3\tau k_i$, $z^2=\sum_i y_i^2/3$, $x^2=t^2+z^2$. In $D$, $x\le1/4$. With $A_0=1-\cos t$, $B_0=\sum_i(1-\cos y_i)/3$, one has $1-\cos\theta=A_0+B_0-A_0 B_0$. The cosine Taylor bounds give

$$
 0\le x^2/2-(1-\cos\theta)
 \le t^4/24+\sum_i y_i^4/72+t^2z^2/4
 \le x^4/8 .
$$

Consequently $x\sqrt{1-x^2/4}\le 2\sin(\theta/2)\le x$. The lower bound also bounds $\theta$ below. Above, $2\arcsin(x/2)\le x/\sqrt{1-x^2/4}\le x(1+x^2/4)$ by bounding the derivative and squaring the last inequality for $x\le1/4$. Multiplication by $\cos(\theta/2)$ gives $1-x^2/4\le\sin\theta/x\le1$. In particular the frozen, looser constants hold:

$$
 \|p_\tau-p\|\le\Delta=2\tau^2\Omega_B^3,\qquad
 |r-1|\le\delta=4(\tau\Omega_B)^2,\qquad r=\frac{\sin\theta}{\tau\Omega}.
$$

The momentum transformation on the massive forward shell has Jacobian $\cosh s+(k_\parallel/\Omega)\sinh s=E'/\Omega>0$ by keeping the transverse components fixed. Hence $d\mu=d^3k/(2\Omega)$ is invariant and $\lambda\,d\mu=r\,d\sigma_\tau$ within the zone. The latter equality is used only for comparing endpoints after specifying (1).

## 4. The packet bound and its scope

Let $f_0(z)=(1-\|z-(m,0)\|/(m\rho))_+$ and $f_v=f_0\circ B_{-v}$. For $0\le u\le R$ put $N=\lceil R/b\rceil$, $B=B_{-u/N}$ and $g_j=f_0\circ B^j=f_{ju/N}$. The base support has time component at least $(1-\rho)m$ and spatial norm at most $\rho m$. The Lorentz maps preserve the future cone and have Euclidean operator norm $e^{|s|}$ by diagonalizing the two-dimensional block. Thus every intermediate support is timelike and lies in the four-ball of radius $K$. Every $g_j$ has supremum at most 1 and Lipschitz constant at most $L=e^R/(m\rho)$. For $j<N$ both supports in (1) are admitted, including that of $g_j\circ B$.

All raw tests, their successive pullbacks and both continuum-shell endpoint tests vanish for $|k|>K$ because the spatial part of either argument is $k$. Therefore (1) for the intermediate probes is unchanged on restricting $\sigma_\tau$ to $D$. This is the same finite positive measure at every step. The continuum normalizer is common by the invariant measure calculation,

$$
 Z=\int f_0(p)\,d\mu=\int f_u(p)\,d\mu
 \ \ge\ \frac{\pi m^2\rho^3}{384}.
$$

Indeed on $|k|\le m\rho/4$ the distance to $(m,0)$ is at most $\sqrt2 |k|$, so $f_0\ge1/2$ and $\Omega\le2m$. Integrate $1/(8m)$ over that ball. Define $Q_v=Z^{-1}\int f_v(p)\lambda\,d\mu$ with zero contribution outside $D$.

On the restricted measure, apply (1) to $g_i$ and sum the $j$ successive differences. The absolute raw difference from $f_0$ is at most $j\varepsilon M(1+mL)$. Each conversion from raw to continuum endpoint costs at most $M(L\Delta+\delta)$ by

$$
 |r g_j(p)-g_j(p_\tau)|\le |r-1|\,|g_j(p)|+|g_j(p)-g_j(p_\tau)|.
$$

Precisely $\int_D r g_j(p)\,d\sigma_\tau=ZQ_{ju/N}$, including $j=0,N$. Thus

$$
 \boxed{|Q_u-Q_0|\le (M/Z)E},\qquad
 E=N(1+e^R/\rho)\varepsilon+2e^R\Delta/(m\rho)+2\delta. \tag{2}
$$

Only the two endpoints incur shell and weight errors. The kernel proves the iterated raw transport, integration of the endpoint estimate and normalized comparison for $j\le N$, with a specialization to the closed buffer. Instantiation takes the finite measure $\sigma_\tau$ extended by zero off the physical zone, the two shell maps above (any measurable extensions outside the buffer), $r$ as above and $B=B_{-u/N}$. The admissible predicate requires the two supports in (1). The kernel's RawLaw uses the consequence of (1) with a unit sup bound and a Lipschitz upper bound. Geometry, admissibility, the choice of normalization, the restricted-law identification and all trigonometric estimates are paper steps.

**Resolution.** With frequency units for $k,m,\Delta$, $Z$ has units of frequency squared, $M$ of covariance times time, and $M/Z,Q_v,\lambda$ of covariance per frequency cubed. The errors $E,\delta,\varepsilon$ are dimensionless. Positivity already gives $0\le Q_u\le(1+\delta)M/Z$. Thus $E\ge1+\delta$ is vacuous by that comparison. An anchor $Q_0>(M/Z)E$ ensures positive packet power throughout the core. Any two packet means differ by at most twice the right side of (2). If $M=0$, every tested packet has zero power and normalization by $M$ is undefined. At fixed resolution, $M\to0$ forces every $Q_u\to0$ uniformly. At fixed $R,b,\rho,m$ the bound is informative as $\tau,\varepsilon\to0$. A large rapidity range, very narrow packets, too few accessible boosts or poor defect control can destroy its utility. An absent boost direction or a gap in the chain of allowed tests precludes the corresponding comparison.

**Pointwise version.** Independently assume a common nondecreasing modulus $w$ tending to zero at zero for $\lambda/A$ on $D$ in the metric $|k-k'|/m$, with $A=M/\mu(D)$. A packet covers distances at most $m e^R\rho$ from its shell center. Replacing the two normalized packet averages by their center values costs at most $2w(e^R\rho)$. Comparing two packets through the anchor gives core oscillation of $\lambda/A$ at most

$$
 2\,\mu(D)E/Z+2w(e^R\rho).
$$

For fixed $m,R,b$, it suffices that $\rho\to0$ and $\varepsilon+(\tau\Omega_B)^2=o(\rho^4)$ since $\mu(D)=O(m^2)$ and $Z$ has the lower bound above. This scaling is sufficient, with no claim of necessity. Without regularity (2) concerns packet averages only.

## 5. Local continuum statement

Let a locally finite positive Radon measure on a connected open portion of the forward mass shell be exactly invariant for compactly supported probes under all sufficiently small boosts in each direction whenever both supports stay in the portion. In the spatial chart write the measure as $\eta$. For $\phi$ smooth and compactly supported there, differentiate the integral of the boosted test at zero rapidity along coordinate $i$. The supports stay in a common compact subset for small rapidities and the difference quotients are uniformly bounded there. Since the boost generator in this chart is $\Omega\partial_i$, this yields $\int \Omega\partial_i\phi\,d\eta=0$. Thus all distributional derivatives of $\Omega\eta$ vanish. Locally its mollifications are constant on smaller balls. Passing to the distributional limit against a test with integral one identifies their constant limit, and overlapping balls identify the same constant throughout the connected region. Consequently $\eta=c\mu$ there for some $c\ge0$. Conversely this measure is locally invariant by the Jacobian above.

This statement is independent of taking a lattice limit. For a lattice implication, take a common interior shell region with a support margin, a fixed normalization by each buffer mass $M$, local weak convergence of $\nu_\tau/M$ there to a shell measure and vanishing normalized defects for the fixed small-boost tests. Extend compactly supported smooth shell tests to a thin compact neighborhood inside the margin, using a cutoff in $E-\Omega(k)$. For each sufficiently small boost both supports are still admitted. Passing to the limit in (1) gives local invariance on the shell. A uniform positive lower bound on the normalized integral of a fixed nonnegative interior test suffices to ensure a nonzero limit. Normalizing at the larger buffer alone allows escape from the tested interior. This gives no assertion outside the region or about ultraviolet, massless or null sectors.

## 6. Discriminating controls

### Classical and constant-weight controls

On the full continuum mass shell use both $c\mu$ and its reflection for any $c>0$. The resulting positive tempered symmetric measure defines a real homogeneous centered classical Gaussian generalized field. On real Schwartz test functions its covariance is the integral of the conjugate Fourier product against that measure. Positivity and the reality condition give consistent real Gaussian finite-dimensional laws, with continuous covariance on the test space by polynomial growth. Both sheets are boost invariant. This example supplies no commutator, irreducible fluctuation floor or prescribed scale.

On the lattice choose $\lambda=c$ throughout the zone, so $S=c/\sin\theta$. At fixed $\tau$ the strict stable band is compact and $\sin\theta$ is bounded away from zero. The block of §1 is positive definite, even and stationary, hence it defines, for instance, a stationary real Gaussian law. For any admitted test $h$ the difference between $\nu_\tau(h)$ and $c\int h(p)\,d\mu$ is at most $M(\Delta\,{\rm Lip}(h)+\delta\|h\|_\infty)$ by the same support and conversion argument. Apply this to $f$ and $f\circ B_s$. The two continuum integrals are equal and the latter Lipschitz constant is at most $e^b{\rm Lip}(f)$. Thus (1) holds with

$$
 \varepsilon_{\rm flat}=\max\{2\delta,(1+e^b)\Delta/m\}\longrightarrow 0 .
$$

This witnesses a nonvacuous regime of (2) at fixed resolution with nonzero power. The choice of $c$ is free. The control is constructed to test consistency, without sourcing its law.

### NS-1 gives a positive defect even at fixed resolution

Retain NS-1's white-noise reading of the lift, spatial translation invariance, Cesàro second moments and strict stability. Its competing law in the present units is $S=V/\sin^2\theta$ and $\lambda=V/\sin\theta$ with $V>0$ independent of $k$. On this same buffer,

$$
 \lambda=\frac{V}{\tau r\Omega},\qquad
 M=\frac{V}{\tau}\int_D\frac{1}{r^2\Omega}\,d\mu
 \le\frac{V\,\mu(D)}{\tau m(1-\delta)^2}.
$$

Take $b=R=\log 3$, $\rho=1/8$, $N=1$. On the rest packet $\Omega\le9m/8$. On the transported packet the energy is at least $m(\cosh R-e^R\rho)=31m/24$, using the four-ball support about the boosted center. The respective lower and upper estimates on $\lambda$ therefore give, when the bracket is positive,

$$
 \frac ZM(Q_0-Q_R)\ \ge\
 D_\tau:=\frac{Z}{\mu(D)}(1-\delta)^2
 \left[\frac{8}{9(1+\delta)}-\frac{24}{31(1-\delta)}\right].
$$

Here the ratio $Z/\mu(D)$ is fixed, strictly positive and independent of $\tau$. The bracket tends to $32/279$. With the frozen conservative constants, any admissible defect must obey

$$
 25\varepsilon\ \ge\ D_\tau-2e^R\Delta/(m\rho)-2\delta,\qquad
 \liminf_{\tau\to0}\varepsilon\ \ge\ \frac{Z}{\mu(D)}\frac{32}{6975}>0. \tag{3}
$$

In particular a separately established upper bound whose $E$ is strictly below $D_\tau$ excludes this NS-1 weight on that window. If the error budget exceeds the contrast, this test is inconclusive. The separation is independent of $V$, even if its common positive normalization changes with $\tau$. The term $32/6975$ is a lower-bound factor, not a measured boost violation. NS-1 is a stationary countercontrol to inferring a vanishing defect merely from the update or its long-wave dispersion. If both sets of hypotheses are asserted in the separating regime, the small-defect premise and the NS-1 preparation/averaging law cannot hold together on this lift. Neither is selected by this calculation.

## 7. Scientific disposition

| Implication | Classification and scope |
|---|---|
| Raw statistical comparison with resolved errors to packet uniformity | **Derived** conditionally by (2). A separate regularity hypothesis is needed for pointwise control. |
| Exact local boost invariance on a connected massive scalar shell to constant density relative to $\mu$ | **Derived** locally on paper. The constant may vanish. |
| Long-wave relativistic dispersion and stationarity to a vanishing boost defect for every such background | **Incompatible with the tested class** by the retained NS-1 law. |
| Physical use of (1) | **Additional premise required** for this implication until a physical derivation or independently calibrated error is available. Neither clock kinematics nor this calculation supplies it. |
| Small defect below (3) together with NS-1 | **Incompatible with the tested class** on the stated common window. |
| Native selection of a quantum background | **Unresolved.** The classical control has the same shape. The weight amplitude, equality on degenerate blocks, saturation at a specified scale, a preparation-independent H-FLOOR and physical identification of $\hbar$ all remain open. Higher joint statistics, probe access and detector ordering are also open. |

R2 retains its original finite-carrier hypotheses. No infinite-volume saturation claim follows. No simulation or parameter scan was used. The qualification gate stays in force. Q2R remains suspended and no new physical premise is adopted.
