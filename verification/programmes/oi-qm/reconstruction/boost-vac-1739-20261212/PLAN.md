# BOOST-VAC | #1739 VF-1 | A boost test for the shape of stationary fluctuations

**Planning only.** Codex, 2026-12-12. [Owner mandate](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7641362169). Unfrozen. One new mathematical candidate beyond NS-0 to NS-5. No search for a reservoir, new dynamics or empirical fit. Every conclusion is conditional on unqualified access hypotheses. No physically qualified phase comparison is authorized. VF-2 and the [qualification decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7366688339) stand. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** For #914 through #1217, decide whether observers who see approximately the same second-order background statistics under changes of inertial frame must see approximately the same scalar mode weight across a long-wave band. Boosts compare different frequencies. The symmetries commuting with or reversing a single time step in NS-0 cannot do this. The possible physical motivation is frame independence of fluctuation measurements in a freely propagating scalar sector. A Lorentz-like dispersion alone gives no entitlement to that statistical hypothesis.

**Evidence.** Use main at 1b48438ec417d37b1b5af3129c1d8fcf8fdb857f. In verification/programmes/oi-qm/reconstruction/phase-complex-amplitudes-914-20261202 use RESULT.md §§1.2–1.6, 2.1–2.2, 3.1 and 6.3–6.6 with PRESERVATION.md. Reuse R2 only on its stated finite carriers. R1 is a paper input and a Lean target. #1636 leaves the lift open, #1147 leaves the physical preparation open. The unit does not change #1737's verdicts or extend its authorization.

## 1. Fix one test sector

Use units with wave speed one, a real scalar component on the infinite cubic lattice, spatial spacing $\sqrt3\,\tau$ and tick $\tau>0$. Fix $m>0$ and $0<m\tau<\pi/2$. Take the stable family $\alpha\mu=\cos(m\tau)/3$ and no forcing. This choice tests a massive long-wave sector inside NS-1's strict stability range. It does not claim this scaling is selected. Use the Brillouin zone $|k_i|\le\pi/(\sqrt3\tau)$, identifying its boundary.

$$
a_\tau(k)=\tfrac23\cos(m\tau)\sum_{i=1}^3\cos(\sqrt3\tau k_i),
\quad \theta=\arccos(a_\tau/2),\quad
p_\tau(k)=(\theta/\tau,k),\quad p(k)=(\Omega,k),\quad \Omega=\sqrt{m^2+|k|^2}.
$$

Condition on LIN and LIFT, centered finite second moments, stationarity under $F_a(u,v)=(v,av-u)$, spatial translation invariance and an absolutely continuous spatial spectrum. Impose spatial inversion symmetry for this comparison to eliminate the odd imaginary $it(k)\Omega_{\rm symp}$ term of R1. Make no internal-scalar or Gaussian assumption. Limit conclusions to this real scalar marginal. Record off-diagonal, opposite-momentum and other degenerate components as outside the inference.

First justify on $\mathbb Z^3$ that $F_{a_\tau(k)} C(k)F_{a_\tau(k)}^\top=C(k)$ almost everywhere by stationarity and uniqueness of the Fourier measure. Give the inversion and reality reduction to a real symmetric block almost everywhere under the stated density assumption. Do not import a finite-torus conclusion by taking a formal limit.

Write $S_\tau(k)=C_{22}(k)$ for current-field spectral density in physical $d^3k$ units and $\lambda_\tau=S_\tau\sin\theta$ for the R1 weight. Fix the field normalization globally, independent of $k$. Interpolate by the principal Fourier waves with phases $k\cdot x-\theta t/\tau$ and their conjugates. Check agreement with the sampled two-time covariance at integer ticks using R1. With the declared overall factor $\tau$ on covariance, the positive-frequency measure tested is

$$
\nu_\tau(f)=\int f(p_\tau(k))\,d\sigma_\tau(k),\qquad
d\sigma_\tau=\tfrac{\tau}{2}S_\tau(k)\,d^3k .
$$

Add its reflection through the origin for the real field. No frequency-dependent field rescaling, alias choice depending on the law, or finite-torus boost permutation. A different constant normalization multiplies both mass and error.

## 2. State the extra law hypothesis before inspecting a spectrum

For each unit direction $n$, the active boost $B_s$ maps $(E,k_\parallel,k_\perp)$ to
$(E\cosh s+k_\parallel\sinh s,k_\parallel\cosh s+E\sinh s,k_\perp)$, with $k_\parallel=n\cdot k$. Use scalar pushforward. Fix a core rapidity $R>0$, step bound $0<b\le R$ and packet radius $0<\rho<1/4$. Cover $p=B_u(m,0)$ with $0\le u\le R$ and all directions. Use buffer $K=m(1+\rho)e^R$, $\Omega_B=\sqrt{m^2+K^2}$, $\tau\Omega_B\le 1/4$, $\sigma_\tau(|k|\le K)=M>0$. This is a bound on the comparison window, not a hard cutoff on the underlying field.

Test real Lipschitz functions $f$ for which both $f$ and $f\circ B_s$ are supported inside the open future timelike cone and the closed Euclidean four-ball of radius $K$. For every such test and $|s|\le b$, the **additional statistical premise** to examine is

$$
|\nu_\tau(f\circ B_s)-\nu_\tau(f)|
\le \varepsilon M(\|f\|_\infty+m\,{\rm Lip}(f)).
$$

Take $\varepsilon$ as an independent upper bound, never set from the desired spectrum. Test whether the equations and R1 alone imply a useful bound by the controls below. This is a weak covariance condition on actual interpolated waves. Do not compare distinct shells in total variation, assume invariance of $\lambda_\tau$, or infer full distributional invariance from second moments. Exact symmetry of a continuum law, where available, is a separate sufficient input. A boost need not act exactly on lattice solutions.

## 3. Proposed selector and error test

Prove or refute the following targets. First control the dispersion and the conversion from sampled power to the continuum weight, uniformly on the buffer, with explicit constants from elementary trigonometric bounds.

$$
|\theta/\tau-\Omega|\le\Delta=2\tau^2\Omega_B^3,\qquad
|r-1|\le\delta=4(\tau\Omega_B)^2,\qquad r=\sin\theta/(\tau\Omega).
$$

Use the invariant shell measure $d\mu=d^3k/(2\Omega)$, verifying the boost Jacobian or citing the invariant mass-shell measure with conventions. Check $\lambda_\tau\,d\mu=r\,d\sigma_\tau$ from the fixed interpolation. This factor is a change of variables after the statistical test, never a reweighting in the symmetry assumption.

Let $f_0(z)=(1-\|z-(m,0)\|/(m\rho))_+$ and $f_u=f_0\circ B_{-u}$ in each direction. Check the supports and Lipschitz costs for every step. Put $Z=\int f_0(p(k))\,d\mu>0$, common to the transported packets, and

$$
Q_u=Z^{-1}\int f_u(p(k))\lambda_\tau(k)\,d\mu,\quad
N=\lceil R/b\rceil,\qquad
E=N(1+e^R/\rho)\varepsilon+2e^R\Delta/(m\rho)+2\delta .
$$

Primary target: $|Q_u-Q_0|\le(M/Z)E$ throughout the core. Transport the **raw** test in at most $N$ steps. Only the endpoints pay for shell and density conversion. Test sharp scope by keeping errors for finite resolution, large boosts, too few accessible boosts and vanishing band power explicit.

- Report the units and a lower bound on $Z$ of order $m^2\rho^3$ with a numerical constant. Positivity alone gives $0\le Q_u\le (1+\delta)M/Z$. If $E\ge 1+\delta$ the estimate is vacuous against that comparison. To certify a positive common level, require a positive anchor $Q_0$ exceeding the error. No claim of nonzero power follows from symmetry. Within the estimate's scope, two packet means can differ by up to twice the anchor error.
- **Separate exact continuum implication.** For a locally finite positive measure on a connected open region of the forward mass shell, require exact invariance for all compactly supported tests under all sufficiently small boosts in every direction whose test supports stay in that region. Determine whether it must be a constant multiple of $\mu$ there, using local invariance and the shell geometry. A fixed window gives no global conclusion. No lattice limit is implicit. To infer this implication's hypotheses from a lattice family, fix a common interior region with support margin, normalize each $\nu_\tau$ by its buffer mass $M$, and require local weak convergence to a shell measure and vanishing normalized test errors there. Identify any further assumptions needed for a nonzero limit.
- For approximate **pointwise** control require an independently given common modulus of continuity $w$ for $\lambda_\tau/A$ on the buffer in $k/m$, where $A=M/\mu(|k|\le K)$. Target a bound $2(\mu(|k|\le K)/Z)E+2w(e^R\rho)$ on its core oscillation. Give a sufficient joint resolution and error scaling for this to vanish. Without regularity, retain packet or almost-everywhere conclusions only where justified. No inference to the ultraviolet, null modes or a whole degenerate block.

## 4. Required discriminators and stopping rules

1. Compare the continuum homogeneous **classical** real Gaussian generalized random field with both mass shells and arbitrary positive multiple of $d\mu$, tested by smearing. Check scalar boost invariance, frequency shape and arbitrary scale. Also test the nonzero constant-$\lambda$ lattice comparator against the raw inequality with an explicit vanishing error at fixed core and resolution. This is a consistency control only. Do not infer a quantum state, commutator or floor.
2. Keep NS-1's competing law $S_\tau=V/\sin^2\theta$, $\lambda_\tau=V/\sin\theta$, $V>0$, under its own white-noise, Cesàro and lift assumptions. Compare normalized separated packets on the **same** window. Seek a strictly positive lower bound on the boost defect for some fixed $R,b,\rho$ as $\tau$ decreases, or explain failure of separation. Give the criterion for an asserted error to exclude that law. If both routes apply and conflict, name the incompatible assumptions. Do not discard the lattice-frame law, tune a new background or claim a preferred physical frame from a conditional calculation.
3. Distinguish the shape of one scalar weight, its free amplitude, equality within degenerate blocks, saturation at a specified scale, the existence of H-FLOOR for admissible preparations, and a physical normalization identifying $\hbar$. Even the right covariance shape alone would leave the last five questions open. Record separately the absence of a distribution selector and of physically qualified access.

**Decision.** A conditional positive result needs the controlled bound, an informative regime, both controls and the named extra statistical input. Report whether the test could reject NS-1 within the declared regime. A same-hypothesis violating spectrum refutes the corresponding selector. A stationary counterexample to deriving the law symmetry answers only that implication. If constants fail, report the first failed bound and any rigorously established weaker estimate within this same setup. Missing uniformity control, no informative regime or an unfinished bridge leaves the corresponding question unresolved. Use the four §A.47 classifications per implication. Incompatibility within a comparison class is not incompatibility with OI. No outcome adopts a premise.

## 5. Minimal analytical–Lean scope for a later decision

- **R1.** For real $2\times2$ symmetric $C=\bigl(\begin{smallmatrix}p&r'\\r'&s\end{smallmatrix}\bigr)$ and update matrix $F_a$, prove $F_a C F_a^\top=C$ iff $p=s$ and $2r'=as$. Identify the stationary scalar $\lambda=s\sin\theta$ for $a=2\cos\theta$, $0<\theta<\pi$. No positivity conclusion for arbitrary $a$.
- **Boost selector.** On a finite positive measure space of mass $M$, formalize transport of the integrated probes $f_0\circ B^j$ under a common boost step $B$, starting from the raw law inequality for admissible tests. Prove the endpoint estimate for the two measurable shell maps within $\Delta$, with the factor $r$ within $\delta$ of one, bounded probes and a Lipschitz bound, then the normalized packet inequality for $j\le N$. Use $B=B_{-u/N}$, with admissibility of all intermediate tests checked analytically. Instantiate the finite measure with $\sigma_\tau$ restricted to $|k|\le K$. On paper justify this restriction for each raw test, its boosted test and the continuum-shell endpoints by support. Identify $\int r(k) g_j(p(k))\,d\sigma_\tau(k)=ZQ_{ju/N}$ for the transported probe $g_j=f_0\circ B^j$ at $j=0,N$ (here the subscript $j$ indexes steps). No hypothesis of equal packet means, constancy of $\lambda$ or a pre-proved endpoint inequality. Record exactly which action, estimate and instantiation steps remain on paper.
- Use existing pinned Mathlib matrix and measure APIs. Check for an exact reusable theorem first. OIBridge.ThermalOrientation concerns a different stationary spectrum. Keep the continuum geometry, lattice bounds and controls on paper unless already available. No new infrastructure. No extra PREP-REGRESS work.
- Proposed cap after explicit approval only: 120 minutes including at most 15 minutes of local Lean builds, one isolated module, no simulation, parameter sweep or additional CI dispatch. Preflight pinned dependencies and available resources first. If unavailable, retain the analytical result at its actual level. Require one independent result review. Record theorem hypotheses, proof level, axiom output for any kernel result, and physical limitations separately. No changes to shared sources or manuscripts. No freeze, execution or merge is granted here.
