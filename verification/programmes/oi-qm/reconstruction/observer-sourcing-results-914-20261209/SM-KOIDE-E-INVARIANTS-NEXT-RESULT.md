# SM flavour result · E-channel requirements of the Koide invariants

**Verdict R · SHARP. Verdict S · UNDECIDED (I6).** A generic diagonal mass triple requires a trivial input stabilizer for a deterministic equivariant map to a labelled triple. The leading angular response depends on the zeroth-order spectrum, perturbation orientation and output map. A class with algebraic eigenvalues up to one common scale cannot yield the exact invariant $\cos(2/3)$. The supplied covariant inventory has no fixed E direction. The residual cubic-breaking loop operator I6 has no specified representation or coefficient in the cited source, leaving the inventory verdict undecided. All seven preregistered controls pass. Physical measurement sourcing remains **NOT PASSED**.

**Scope and authority.** The accountable item is #1293 U-4. This is a consistency result for the diagonal-generation $S_3$ action with premises P1–P6 in the frozen plan. Owner `amaybaum`, 2026-12-10, received by 09:09:51 UTC, replied “Approved” to adopt A–G. Section D reads “Freeze and approve parallel execution of the following three independently accepted plans” and includes this exact plan digest `7a614991dfd6db5c6479aac36b421a7905d6839ef5a5d79673004855bbc643d8`. The preregistration is `96506ed1952af5e9c7c8b8a8772c946f4f8a23a3`. The supporting-tier reason is recorded in the owner decision. No physical premise is adopted. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7580994911) · [Writer designation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7581052923) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/96506ed1952af5e9c7c8b8a8772c946f4f8a23a3)

## 1. Observable content of the unordered triple

Write $v_k=\mu+R\cos(\theta+2\pi k/3)$, $R=\mu A$, with $\mu>0$, $A>0$ and $0\leq\theta\leq\pi/3$ for the unordered orbit. The sum of the three cosines is zero, their squared sum is $3/2$, and their product is $\cos(3\theta)/4$. The elementary symmetric data therefore satisfy

$$
e_1=3\mu,\qquad \sum_k v_k^2=\frac{3\mu^2}{2}(2+A^2),\qquad
e_3=\frac{\mu^3}{4}(4-3A^2+A^3c_3),\qquad c_3=\cos(3\theta).
$$

The first two give $e_2=(e_1^2-\sum_k v_k^2)/2$. Thus $(\mu,A^2,c_3)$ determines the cubic with roots $v_k$. Conversely the roots determine the three invariants when $A>0$. The sign convention is essential because replacing $(A,\theta)$ by $(-A,\theta+\pi)$ preserves $v$ and reverses $c_3$. The zero-amplitude stratum has $v=(\mu,\mu,\mu)$ and the angle is undefined.

The centered normalized roots satisfy $z^3-3z/4-c_3/4=0$, with discriminant $(27/16)(1-c_3^2)$. With indices $k=0,1,2$ in the displayed cosine parameterization, the signed Vandermonde is $-(3\sqrt{3}/4)R^3\sin(3\theta)$. The sign follows at $\theta=\pi/6$ and extends by the identity on the circle. An odd permutation reverses it. For $A>0$, the unordered orbit has a trivial point stabilizer when $|c_3|<1$ and a transposition stabilizer at $c_3=\pm1$. For $A=0$, every permutation stabilizes the triple. The corpus's exact $\theta_0=2/9$ is equivalent on the chosen branch to $c_3=\cos(2/3)$. These facts depend only on the permutation action agreed between the signed and unsigned carriers. [Diagonal-channel carrier and orbit convention](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L474-L476) · [Mass parametrization and exact formula](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L945-L955)

### P5 retrodiction, separate from the exact verdicts

The measured charged-lepton pole masses $m_e=0.51099895$, $m_\mu=105.6583755$, $m_\tau=1776.93\pm0.09$ MeV give the following empirical reduction. These are inputs to C5 only.

| Quantity | Central reduction | Range from the stated $m_\tau$ uncertainty |
| --- | ---: | ---: |
| $\mu$ in $\sqrt{\mathrm{MeV}}$ | 17.715838478 | 17.715482632 to 17.716194315 |
| $A^2$ | 1.999986780 | 1.999956294 to 2.000017265 |
| $c_3$ | 0.785882549 | 0.785870934 to 0.785894163 |
| $\theta=\arccos(c_3)/3$ in radians | 0.222224762 | 0.222218501 to 0.222231023 |

In the order $(\tau,e,\mu)$ the tangent of $\theta$ is $\sqrt{3}(v_2-v_1)/(2v_0-v_1-v_2)$, so $\theta$ decreases and $c_3$ increases as $m_\tau$ increases over this range. Also $A^2=2(3\sum_jv_j^2/(\sum_j v_j)^2-1)$ increases with the largest entry $v_0$. The endpoints thus propagate the stated uncertainty directly. C5 checks reproduction of SM's observed $0.222225$ within that propagated range. The generic orbit follows from the three unequal observed masses. [P5 data and observed angular reduction](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L945-L955)

## 2. Equivariance and invariant selection

For any equivariant map $F$ from an $S_3$ input to a labelled triple, $gx=x$ implies $gF(x)=F(x)$, irrespective of perturbation order or linearity. A generic output consequently requires a trivial joint input stabilizer. A nonzero $E$ output requires more than the singlet and sign representations alone. Any collection of $A_1$ and $A_2$ inputs is fixed by the order-three cyclic subgroup, whose fixed-space in $E$ is zero. One generic $E$ vector can already have a trivial stabilizer. For an $E$ vector fixed by a reflection, an additional nonzero sign input or a second vector on a different reflection axis can reduce the joint stabilizer to the identity. The intersection condition is necessary. Which direction and norm appear depends on the map.

At first order, an $E$ summand can feed $E$ directly. The degree-two possibilities follow from $E\otimes E=A_1\oplus A_2\oplus E$, $\mathrm{Sym}^2 E=A_1\oplus E$ and $\Lambda^2 E=A_2$. A single real $E$ squared has no antisymmetric component. Two independent $E$ vectors can supply one. Multiplying $E$ by $A_1$ again supplies $E$. The product $A_2\otimes E\simeq E$ gives an $E$ output on an existing $E$ background, via the quarter-turn $J$ in the oriented $E$ plane with $Jg=\det(g)gJ$. Two sign factors multiply to $A_1$. C2 and C7 test both inclusion and its failure when the hypotheses change.

For an invariant polynomial on $E$, let $s=r^2$ and $p=r^3c_3$ with $r>0$. These generate the invariant ring because elementary symmetric polynomials on the centered permutation representation are generated by its degree-two and degree-three elementary polynomials. At an off-axis point, $\sin(3\theta)\ne0$ and angular stationarity requires $\partial V/\partial c_3=0$. Up to degree five the allowed angular term is $(a+bs)p$. A nonzero cubic coefficient at fixed radius forces stationary directions onto the reflection axes in the quartic case. If the coefficient vanishes at a fixed radius, the angular potential there is flat. Degree six is the first degree with an isolated interior angular minimum at fixed radius, by permitting $\gamma p^2$ with $\gamma>0$. In this class,

$$c_3^*=-\frac{a+br^2}{2\gamma r^3},\qquad |c_3^*|<1.$$

The angle is set by a coefficient ratio, which symmetry alone leaves free. Degree six also permits a stable isolated off-axis minimum when the radius is varied, for example $(s-s_0)^2+\gamma(p-p_0)^2$ with $|p_0|<s_0^{3/2}$ and $s_0>0$. The local Jacobian from $(r,c_3)$ to $(s,p)$ is nonsingular inside the angular domain.

If stationarity includes saddles with the radius free, the first degree for an *isolated* off-axis stationary point is five. For example $V=(s-1)^2+(s-1)p$ has one at $(r,c_3)=(1,0)$, with $V_{r c_3}=2$ and $V_{c_3c_3}=0$ there, so its Hessian determinant is negative. More generally, at a degree-five cancellation radius, a nonzero derivative of $(a+bs)r^3$ gives that same saddle structure. If both the coefficient and its radial derivative vanish there, $a=b=0$ and there is no angular selection. Degree four can already have a nonisolated off-axis stationary circle when the angular coefficient vanishes identically. Thus the minimal degree depends on whether the question is angular selection, a stable minimum or mere joint stationarity. An invariant potential can select a generic orbit, and the orbit choice still leaves equivalent labelled representatives. The deterministic stabilizer result applies to selecting a labelled output from a symmetric input without extra data.

## 3. Parity and perturbative order

Use $v=(\mu+x,\mu-x/2-\sqrt{3}y/2,\mu-x/2+\sqrt{3}y/2)$ and write the $E$ coordinates as $(x,y)$. The reflection interchanging the last two entries fixes the $x$ axis and changes the sign of $y$. The signed angular extractor at $x^2+y^2>0$ is

$$\sin(3\theta)=\frac{3x^2y-y^3}{(x^2+y^2)^{3/2}}.$$

The exact Hermitian tests below use the nonnegative branch of the sine for the unordered spectrum. Its square is the normalized discriminant, so the order of its vanishing is independent of assigning labels to the eigenvectors.

### 3a. Fully degenerate zeroth order

At $A=0$ the spectrum is $\mu I$ and there is no background angle. Let the first nonzero traceless output be $g^p w$. Degenerate perturbation theory supplies its direction from the leading perturbation's eigenvalues on the triplet. After cancelling $g^p$ in the directional invariant, $c_3$ tends to the invariant of $w$. The order $p$ of the eigenvalue differences does not give the order of an angular shift from the degenerate point. Once a nonzero direction has been selected, a later transverse term of order $g^{p+j}$ can produce an angular change of order $g^j$. The leading matrix or its first transverse correction must be specified independently. [Exact degeneracy and amplitude status](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L943-L953)

### 3b. Reflection-symmetric zeroth order

Fix $(x_0,y_0)=(2,0)$ and use the off-axis unit direction $(c,s)=(3/5,4/5)$. At this background the derivative of $\sin(3\theta)$ in $y$ is $3/2$. For the real cases the stated maps respect equivariance on the full input tuple, together with the background. The checker computes the leading order of the exact squared sine and evaluates the same maps at rational $g=1/8,1/16$.

| Input and output map | Leading order of the sine | Leading coefficient squared |
| --- | ---: | ---: |
| (i) One real on-axis $E$, output $(2+g,0)$ | identically zero | 0 |
| (i′) One off-axis real $E$, output $(2+cg,sg)$ | 1 | $36/25$ |
| (ii) Both real $E$ directions, linear response $(2+(1+c)g,sg)$ | 1 | $36/25$ |
| (ii) Two real inputs with antisymmetric bilinear coupling, output $(2,2sg^2)$ | 2 | $144/25$ |
| (iii) Hermitian comparator with $z=i$ | 2 | $1/3$ |
| (iii) The same Hermitian comparator with $z=(3+4i)/5$ | 1 | $108/25$ |
| (iv) Sign input $g$ on the $E$ background, output $(2,2g)$ | 1 | 9 |

For (i), any labelled equivariant map of the on-axis inputs fixes the reflection, giving zero to every order. In (i′) and (ii), a nonzero linear transverse derivative is allowed. It may vanish for a particular map. In (ii), $\det(ge_x,g(c,s))=sg^2$ is a sign component. The covariant $\det(u,v)Jx_0$ gives the quadratic row in the table when the lower-order transverse response vanishes. In (iv), the sign input times $Jx_0$ gives a linear transverse term. The nonzero $E$ background matters for this construction.

For (iii), the checker fixes the Hermitian output map before evaluation. Set $H_0=\mathrm{diag}(6,3,3)$ and $z=a+ib$. Take $W_{01}=W_{02}=z$, $W_{12}=-2a$, $W_{jj}=0$ and lower entries given by conjugation. One covariant realization of this specified comparator uses the on-axis vector $u=(2,-1,-1)$ and off-diagonal formula $a(u_j+u_k)+(ib/3)(u_j-u_k)$. The $b$ term changes sign under conjugation. The doublet basis splits into a symmetric component and an antisymmetric component. The latter has eigenvalue $3+2ag$. The other eigenvalues come from the block

$$\begin{pmatrix}6 & \sqrt 2\,gz\\ \sqrt 2\,g\bar z & 3-2ag\end{pmatrix}.$$

The eigenvalue of this block near 3 is $3-2ag-2|z|^2g^2/(3+2ag)+O(g^4)$. For $a\ne0$, its splitting from the antisymmetric eigenvalue therefore begins at $-4ag$. For $a=0$, it begins at $-2b^2g^2/3$. The checker uses the characteristic invariants of the block plus the antisymmetric eigenvalue. For roots $v$, it computes $r^2=(2/3)(e_1^2-2e_2-3\mu^2)$ and $p=4(e_3-\mu e_2+\mu^2e_1-\mu^3)$, and the exact ratio $1-p^2/r^6$. Its leading term gives the last two Hermitian orders without floating-point eigenvalues.

The comparator establishes a possible second-order spectral splitting when the doublet's order-$g$ splitting vanishes. A nonzero imaginary part alone does not force the order. Within this comparator $b\mapsto-b$ gives a conjugate matrix and leaves the spectrum unchanged. The spectral map sends an input to an unordered orbit and then chooses a chamber, so it is not a labelled $S_3$-equivariant assignment of masses to the original axes. The conclusion about spectra and the stabilizer constraint for labelled assignments have distinct domains.

### 3c–3d. Consequence for the counting at SM line 978

At a reflection point a single collinear real $E$ amplitude in an equivariant labelled map supplies no angle at any order. A real noncollinear input or a sign input on that background permits a first-order angle. The two-input antisymmetric mechanism yields an order-two angle when the linear transverse term vanishes. The Hermitian example also yields order two with no order-one doublet splitting. An actual line-978 mechanism must identify the zeroth-order spectrum and the degeneracy, symmetry or matrix elements that remove the lower-order angular contribution. In the fully degenerate case it must first supply a leading nonzero direction from which to define the change. In every case, a specific coefficient still requires a sourced operator or selection rule. The convention-independent version of the proposed exact relation on this branch is $c_3=\cos(3C_2/d^2)$. [Proposed perturbative counting in SM](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L974-L980)

The pure-odd Hermitian comparator is even in $g$ up to unitary conjugation, so with a one-sided chamber choice the next permitted angle term after $g^2$ is $g^4$. A general analytic mechanism with a canceled linear term can admit a cubic term when that sign symmetry is absent. Under the explicit assumption of an order-one coefficient for an even-series $g^4$ correction, $(C_2/d^2)^2=4/81\approx0.0494$ is its **absolute order estimate in radians**. Its ratio to $2/9$ is $2/9$. The stated uncertainty is $6\times10^{-6}$ radians. The order estimate is about $8.2\times10^3$ times that uncertainty. Treating $g^2$ as a controlled leading prediction at this precision requires a bound or an independently enforced suppression of higher orders. Treating $2/9$ as exact instead requires an exact mechanism and invokes the arithmetic condition below. Neither an order estimate nor the observed precision supplies the missing higher-order bound. [Quoted observed precision](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L953-L955)

## 4. Exact arithmetic requirement

In the frozen algebraic class, there is a common positive scale $h$ such that each $v_k/h$ is algebraic. For an algebraic mass triple up to scale, taking the positive square roots gives this property for $v$ with the square-root scale. Ratios $v_k/\mu$ are algebraic. Hence $A^2,\ A^3=(A^2)^{3/2}$ and $c_3$ from Node 1 are algebraic for $A>0$. Finite matrices with algebraic entries and ordinary algebraic eigenvalue selection satisfy the class condition. Polynomial selection at fixed algebraic parameters is included when it supplies algebraic values, for example the isolated stationary coefficient ratio of Node 2b. A continuous degeneracy of a polynomial criterion may leave a free choice even with algebraic coefficients.

P6 is the external Lindemann–Weierstrass theorem. In its one-element case, $e^\beta$ is transcendental when $\beta$ is nonzero and algebraic. If $\cos\alpha$ were algebraic for nonzero algebraic real $\alpha$, then $e^{i\alpha}$ would be a root of $z^2-2\cos\alpha\,z+1$ and would be algebraic. Therefore $\cos(2/3)$ is transcendental and lies outside the class. This is a statement about the exact equality, with approximations, transcendental inputs and limits outside the exclusion. [External theorem P6](https://mathworld.wolfram.com/Lindemann-WeierstrassTheorem.html)

C6 uses the rational symmetric matrix $\mathrm{diag}(4,1,2)$. Its positive $c_3=10/(7\sqrt7)$ has irreducible primitive minimal polynomial $343c_3^2-100$, since $100/343$ is not a rational square. For the other control a rotation by $2/9$ in $E$ of the axis point gives exactly $c_3=\cos(2/3)$. One external parameter $t=\tan(1/9)$ supplies the rotation entries as rational functions of $t$. If $t$ were algebraic then $e^{2i/9}=(1+it)/(1-it)$ would be algebraic, so this control genuinely uses a transcendental input. It is an arithmetic boundary check and supplies no corpus mechanism.

## 5. Premise inventory and joint stabilizers

The stabilizers below act on the triplet's diagonal channel. An equivariant operator whose restriction to $E$ is scalar can transform a supplied $E$ component. Its existence as a map contains no $E$ direction to apply at the symmetric point. “No fixed direction” concerns the supplied objects and premises. The open residual I6 leaves a stronger conclusion about the entire inventory undecided.

| Item | Stabilizer, content and fixedness on the stated branch | Arithmetic information |
| --- | --- | --- |
| I1 · triplet couplings | $X_j$ have equal $\mu=1/3$ on the three axes. The other triplet has equal $-1/3$. Full $S_3$, fixed singlet patterns, zero $E$ and $A_2$. | Rational couplings. [Theorem 8b](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L476-L482) |
| I2 · $M$ and condensate | At the symmetric point $M=\mu I_6$, full $S_3$ and zero $E$ and $A_2$ on the triplet. The $O$-equivariant condensate $aP_{T_1}+bP_E+cP_{A_1}$ under H-link and H-cust restricts to $aI_3$ on $T_1$. Unequal irrep-block coefficients still give a singlet there. General real-diagonalizable $M$ in Theorem 4 supplies no fixed triplet orientation or spectral gaps; choices can break the stabilizer and remain input-dependent. | Projector structure is algebraic in a standard signed-link basis. Neither a selected general $M$ nor restrictions to algebraic $\mu_a$ are supplied. [Theorems 4–5](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L352-L380) |
| I3 · staggered ordering and degeneracy | Under the compensated axis permutation, full $S_3$ on the diagonal channel. The ordering sign is a convention, and the recorded eightfold-degenerate single-quark two-point function supplies only a singlet. Neither fixes an $E$ or $A_2$ component. The compensation is shown below. | Exact sign phases $\pm1$. The degenerate spectral value itself need not be algebraic. [Shift identity source](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/oi_lattice_code/fermion/shift_identity_check.py#L1-L29) · [Degeneracy status](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L945-L947) |
| I4 · observer projection | Full component-permutation stabilizer for the component-complete symmetric-point site observer, and conditionally for the stated H-blind extensions. A component-selective readout would be additional input. Zero $E$ and $A_2$ in the symmetric response. | Counting projection is rational on a fixed finite uniform representative. General dressed response or limits need not be restricted to that arithmetic class. [Proposition 4b](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L370-L374) |
| I5 · dressing | Full $S_3$ for the taste-blind map and the stipulated cubic-invariant superoperator. Its scalar on $E$ gives a coefficient for an existing $E$ input. On the $\sqrt m$ channel it leaves the direction unchanged. The nonlinear change of variables from mass to $\sqrt m$ can shift a direction already supplied by a mass pattern. A symmetric equal-mass input is still symmetric under the equivariant map and change of variables. No fixed $E$ vector or $A_2$ input follows. | The cited one-loop ratio is a numerical interval; no exact algebraicity or exact angle follows. [Dressing scope](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L990-L992) |
| I6 · residual cubic-breaking loop | A possible loop-level operator is an explicitly open item. Its stabilizer, $E$ and $A_2$ components, coexistence data and fixed value are unspecified. Adding a breaking input or an invariant variational selector would require its own evidence. For a sourced covariant map acting on a symmetric tuple, Node 2a forbids a labelled anisotropy. That does not identify the proposed loop operator. | Undetermined from source. Stop on I6 at the inventory read. [Open loop term](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L990-L992) |
| I7 · $\varphi$ and $V_2$ axis | Layer 2(b) permits direction and label dependence. A generic supplied $E$ direction would have trivial stabilizer, but the premises supply no fixed $E$ orientation, spectrum or generation alignment. The $V_2$ choice is an internal direction conditional on the bijection. Its mixing with generation axes is a separate identification, so neither the stabilizer of an actual selected map nor sign content can be inferred from the $V_2$ label. | No class or value is fixed for the required effective flavour map. [Layer 2(b) and mechanism](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L1017-L1021) |

For I3, let $\pi$ be a spatial-axis permutation and choose $\varepsilon_\pi(x)=(-1)^{\sum_{i<j,\,\pi(i)>\pi(j)} x_i x_j}$. On the staggered lattice with even periods, shifting either way along site direction $\nu$ gives

$$
\varepsilon_\pi(x)\varepsilon_\pi(x+\hat\nu)=
\eta_{\pi(\nu)}(\pi x)/\eta_\nu(x),\qquad
\eta_\nu(x)=(-1)^{\sum_{i<\nu}x_i}.
$$

Indeed the change in the inversion sum is the sum of $x_i$ over indices whose relative order with $\nu$ is reversed. Thus reindexing axes and multiplying by $\varepsilon_\pi$ transfers the link signs, with any link variables transformed by the coordinate permutation. This checks that ordering alone gives no difference between generation axes for the compensated diagonal readout. The equality of the single-quark poles uses the existing shift identity, not a runtime probe in this investigation. State-dependent or composite anisotropy stays outside the shift-identity inference. [Pinned shift-identity record](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/oi_lattice_code/fermion/shift_identity_check.py#L1-L29)

### Joint screen

Use the letter $A$ for I1, $B$ for the covariant I2 restriction, $C$ for compensated I3, $D$ for I4 and $E$ for the covariant I5 operator. These letters label inventory entries only. A combined datum is admitted conditionally on the sources of its constituent objects. For these covariant objects every stabilizer is the full diagonal $S_3$. Every joint stabilizer is therefore $S_3$ and none of these tuples fixes a nonzero $E$ direction. The checker enumerates all 31 tuples with the same entries and order.

| Number of entries | Tuples screened |
| --- | --- |
| 1 | $A,B,C,D,E$ |
| 2 | $AB, AC, AD, AE, BC, BD, BE, CD, CE, DE$ |
| 3 | $ABC, ABD, ABE, ACD, ACE, ADE, BCD, BCE, BDE, CDE$ |
| 4 | $ABCD, ABCE, ABDE, ACDE, BCDE$ |
| 5 | $ABCDE$ |

For the required I3 pair tests, I3 with I1 and with covariant I2 are $AC$ and $BC$. I3 with general $M$ in I2 or with I7 adds only a compensated convention to the unfixed orientation. The pair's group is consequently whatever the supplied matrix or bijection realization has. The pair furnishes no independent fixed value. General $M$ and I7 are excluded from the fixed-datum enumeration because the premises give neither a rigid coupling matrix nor a rigid bijection direction. The symmetric-point proof of I4 also cannot be used to impose $M=\mu I_6$ on a general branch where that condition is absent. The conditional condensate and symmetric observer calculation can serve as compatible inputs to the stated kinematic and post-condensate chain. Their physical identification remains conditional. For combinations involving I6 the cited source gives no operator or compatibility data, so the plan's source stop applies. The C7 witness verifies that distinct reflection-axis objects could reduce a joint stabilizer if genuinely fixed and present. None of the supplied covariant combinations has that property. These distinctions are why Verdict S is **UNDECIDED (I6)** rather than a no-go for the full inventory. [Symmetric-point and condensate conditions](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L370-L380) · [I6 and I7 status](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L990-L1021)

## 6. Control evidence, dependency and disposition

| Control | Result |
| --- | --- |
| C1 | PASS. Four exact identities at 27 rational-circle points in $\mathbb Q(\sqrt3)$. |
| C2 | PASS. The seeded Reynolds-averaged polynomial preserves the axis and is equivariant under all six permutations. The generic input and the explicit nonequivariant control give $c_3^2\ne1$. |
| C3 | PASS. Nonzero quartic slope $2$, flat quartic with no selected direction, sextic minima at $c_3=-1/2$ and $1/2$ for the two ratios. |
| C4 | PASS. The symmetric known-answer polynomial has zero sine. The explicitly breaking comparator has order 1 and squared leading coefficient $9/4$, agreeing with the hand expansion $\sin(3\theta)=3g/2+O(g^3)$ at $(x,y)=(2,g)$. |
| C5 | PASS. The stated observed angle lies within the propagated P5 interval. It supplies no pass criterion to R or S. |
| C6 | PASS. The exact minimal polynomial and the transcendental-entry rotation distinguish the two classes. P6 supplies the transcendence implication, independently of numerical approximation. |
| C7 | PASS. The fixed equivariant map of the pair gives $c_3^2=0$ at distinct axes with joint stabilizer order 1. It gives $c_3^2=1$ at the same axis with joint order 2. |

The P6 arithmetic obstruction and the conditional parity and remainder constraints meet the plan's productivity test. The inventory stop does not supply a fixed source or a universal exclusion. The predecessor $1/d$ closure object is $A_1$ only and furnishes no $E$ direction. Its result is used at `beaee6e23f4ccc4d2303dd2d04c5f49474f0345b` and remains material support off main. Its supporting content must be reachable from main before this dependent result can land. The approved plan, its exact review and the first commit of this branch remain the source for controls and preregistration order. The accountable Issue and owner comments record authority and provenance. [Predecessor result and review](https://github.com/amaybaum/incompleteness/commit/beaee6e23f4ccc4d2303dd2d04c5f49474f0345b) · [Preserved plan review](SM-KOIDE-E-INVARIANTS-NEXT-PLAN-REVIEW.md)

The charged-lepton angular entry consumes $c_3$ directly. The amplitude entry consumes the independent $E/A_1$ norm ratio $A^2$. The proposed $m_u/m_d=\sqrt{\theta_0}$ also requires the stated same-perturbation and $V_2$ alignment inputs. The corpus links $\sin^2\theta_{13}$ and Wolfenstein $A$ through the common normalization bookkeeping. The present diagonal-channel calculation establishes dependencies and necessary input content within the stated models. It supplies no cross-sector operator or fitted parameter. In particular, the line-953 exact equality has the arithmetic requirement from Node 4, and the line-978 order counting has the reference-state and parity requirements from Node 3. These are findings for the owner's manuscript decisions. [Mass chain and claimed normalization](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L945-L992) · [Cross-sector alignment scope](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/papers/SM.md#L1017-L1021)

### Reproduction

From the root of the result tree, run the one standard-library checker.

```sh
python3 -I verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/check_koide_e_invariants.py
```

It exits 0 and prints the control objects, per-case exact coefficients and fixed-inventory combination list, ending with `SM-KOIDE-E-INVARIANTS R=SHARP S=UNDECIDED (I6) controls=PASS`. Control C5 is the only floating-point calculation. P6 and the source classifications are stated paper inputs to the structured decision. The timed run used 0.056 seconds wall time on Python 3.12.14. No new physical premise, manuscript alteration, new fit or scientific CI dispatch is part of this result.
