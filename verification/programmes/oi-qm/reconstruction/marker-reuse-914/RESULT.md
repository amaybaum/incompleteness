# When three individually consistent path measurements cannot share one return interaction

**[Goal link (§A.47)](SCOPE.md).** For [#914 row 20](https://github.com/amaybaum/incompleteness/issues/914) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), what restriction on copying a record could explain consistency across later measurements? Does it survive when an observer can use the sign of the copying impulse?

**Conditional paper result.** For full packets, all three programs can pass their separate quantum tests, including the joint record and port probabilities, yet fail together. In a second example, a common realization exists for the coarse records and fails when the reader can use one more bit. The test concerns a specific two-mode input, a surviving path and a shared return interaction. It permits arbitrary hidden quantum memory within that interface.

The required spread of impulse can be inferred from this comparison. The [physical model](FORWARD.md) leaves it independently adjustable. It supplies a classical explanation of the probabilities on both sides of the bound. No experiment was performed.

## 1. Decision in mechanical variables

The same packet encounters a marker, then a probe copies the marker position. A fresh choice sends the packet past the marker (0), through it again (S), or through it again between two exchanges of the paths (E). The copy changes the marker momentum by $-Hp$. Exchange cancels the original phase shift and exposes the dimensionless impulse $T=GHp$.

Use the [fixed preparations](FORWARD.md#L11-L32) with packet action $J$, marker position half-width $A$, probe position half-width $a$ and $a+HGJ/2<HA$. Define

$$
D=\frac{GJ}{2A},\qquad \rho=\sqrt{1-D^2},\qquad
\Lambda=\sqrt{\frac{1-2D^2}{1-D^2}}\quad (D\le 1/\sqrt2).
$$

The copy reports a sign $b$. The probability of $b=+1$ is higher by $D$ on the right arm alone than on the left alone. At each fixed stock compare all inputs and programs together. For record $r=b$ use $\gamma_r=\mathbb E e^{iT}$. For $r=(b,z)$ use $\gamma_r=\mathbb E[e^{iT}\mid z]$, where $z=\operatorname{sgn}p$ is stored at preparation and delivered only after the port has settled.

* **Each program separately.** Bypass requires $D\le1/\sqrt2$. Straight return passes. Exchange requires $|\gamma_r|\le\rho$ in every cell. Section 2 gives positive effects when these tests pass.
* **Shared return, necessity.** Keep the bypass requirement. Section 3 shows that every $|\gamma_r|$ must be at most $\Lambda$. For $D>0$ in this range, $\rho^2-\Lambda^2=D^4/(1-D^2)>0$.
* **Shared return, sufficiency.** Section 4 constructs one normalized realization whenever these last bounds hold. Use the finer test to cover both menus together. A fit to the coarse data alone can fail on the delivered sign.

For $0<D\le1/\sqrt2$ and uniform $T$ on $[-\beta,\beta]$, let $x_D$ be the unique solution on $(0,\pi]$ of $\sin x_D/x_D=\Lambda$. The function decreases from 1 to 0 since $\sin x-x\cos x$ starts at zero and has derivative $x\sin x$. The minimum half-widths for a shared realization are

| Reader | Exchange magnitude | Required $\beta$ |
|---|---|---|
| Copy and port | $\sin\beta/\beta$ | $\beta\ge x_D$ |
| Copy, port and delivered sign | $\sin(\beta/2)/(\beta/2)$ | $\beta\ge 2x_D$ |

Keep $\beta\le\pi$. At $D=1/\sqrt2$ only $\beta=\pi$ works for the coarse table. With the sign, even the widest stock needs $\Lambda\ge 2/\pi$, or $D^2\le(\pi^2-4)/(2\pi^2-4)$. The threshold equalities are exact. These statements compare **all** the full-packet starts, including the raw outcomes in [the forward law](FORWARD.md#L110-L151). [Blocking, failures and other accessible records](HISTORIES.md) have separate checks.

**Two strict separations.** Take $D=2/3$, for example with $a=HA/6$. Then $\Lambda=1/\sqrt5<2/\pi<\sqrt5/3=\rho$.

| Width | Copy and port | With sign |
|---|---|---|
| $\beta=\pi/2$ | Each passes, shared return fails at $2/\pi$ | Exchange already fails individually at $2\sqrt2/\pi$ |
| $\beta=\pi$ | Shared return passes at zero | Each passes, shared return fails at $2/\pi$ |

The sign changes the question even when the earlier unsorted exchange rate is flat. A post-port request has no influence on the earlier event.

## 2. The individual tests and predictions

[Separate records][separate] can conceal a conflict in the joint law. [A finer address][fine] can expose a conflict missed by counts. Even after [cancellation][cancel] and [concealment of report time][timing], a second detector response can fail to refine a common first effect. The additional question here concerns a coherent path that survives until a later choice. We first check every joint cell and its common earlier sums, then require one interaction in both orientations.

Supply basis states $|L\rangle,|R\rangle$ and $(|L\rangle+e^{i\phi}|R\rangle)/\sqrt2$ as the only preparation-dependent quantum inputs. Every auxiliary starts in the same state independent of the preparation. Keep the [calibrated sign, port and service](FORWARD.md) including silence and all failure flags. The ideal occupied table gives zero mass to the extra statuses. The final port test after restoring path order is the common sum and difference measurement.

Let $m=1/2$ for $r=b$, $m=1/4$ for $r=(b,z)$. Write $q_L=m(1-bD)$ and $q_R=m(1+bD)$ for the raw masses of that record on each single arm. Each gives half its mass to each port. Put

$$
d_{rs}(\phi)=p(r,+\mid\phi,s)-p(r,-\mid\phi,s),\qquad
c_{rs}=d_{rs}(0)-i d_{rs}(\pi/2).
$$

The forward phases $h,2h-T,T$ with $h=\pm\pi/4$ give

$$
(c_{r0},c_{rS},c_{rE})=m(1/\sqrt2,0,\gamma_r),\qquad
d_{rs}(\phi)=\operatorname{Re}(e^{i\phi}c_{rs}).
$$

The balanced record total is $m=(q_L+q_R)/2$. The opposite phases give opposite differences. Both equally weighted antipodal pairs and the fair single-arm mixture give $m/2$ at each port for this record. Summing the sign cells recovers each coarse probability, since the signs have equal weights and their phasors average to the unconditional one.

Single arms fix the diagonal of each quantum effect. Balanced totals and the two quadratures fix its off-diagonal. The unique candidates are

$$
H^s_{r,y}=\frac12
\begin{pmatrix}
q_L & y c_{rs}\\
y\overline{c_{rs}} & q_R
\end{pmatrix},\qquad y=\pm1 .
$$

They sum over $y$ to the same diagonal record effect for every $s$, and over $r,y$ to the identity. The determinant test gives $|c_{rs}|^2\le q_L q_R=m^2\rho^2$. When the test passes, these positive matrices reproduce the complete ideal probabilities directly. Coarse effects are sums of the fine ones when the fine test passes.

**Withheld checks.** At $\pi/4$ the difference is $(\operatorname{Re}c_{rs}-\operatorname{Im}c_{rs})/\sqrt2$ by the effects and by direct substitution in the physical cosine. For the reserved rule take the S cells for $b=+1$ and the E cells for $b=-1$, keeping their original masses. Both the optical program and the common-prefix effects give this same selection. Write $\gamma_{b,z}=F+izK$ for the even stocks. Averaging the raw cells gives

$$
\mathbb E y=\tfrac12 F\cos\phi,\qquad
\mathbb E(by)=-\tfrac12 F\cos\phi,\qquad
\mathbb E(byz)=\tfrac12 K\sin\phi .
$$

Indeed S has zero difference and E at fixed sign contributes $F\cos\phi-zK\sin\phi$ conditionally. The single-arm port stays fair under the rule. At $\beta=\pi$ for the uniform law and $\phi=\pi/4$, requesting the sign changes the mean action from zero to $1/(\pi\sqrt2)$. These are predictions of the equations with no refit or measurement.

## 3. Why one shared interaction is more restrictive

Take an arbitrary path-preserving first instrument. Purify its memory, keeping unobserved outcomes in the memory. At a fixed record let the images of the two input arms have memory vectors $u,v$ of squared lengths $q_L,q_R$. The paths are still orthogonal. Preserve the records. Bypass has no relative path operation. A return acts by isometries $V_L,V_R$ on the same memory according to the path **at the contact**. Include a common environment and any discarded degrees in the outputs. Swaps act on paths alone. No other route information reaches these operations.

Use inner products linear in the second argument. At the sum port the balanced amplitude vector is $(u+e^{i\phi}v)/2$ for bypass. Subtraction of the difference-port probability isolates the real cross term. Repeating this with the two path assignments forces

$$
c_{r0}=\langle u,v\rangle,\qquad
c_{rS}=\langle V_Lu,V_Rv\rangle,\qquad
c_{rE}=\langle V_Ru,V_Lv\rangle .
$$

Normalize $u,v$ to $\hat u,\hat v$. Set $e=V_L\hat u$, $f=V_R\hat v$, $g=V_L\hat v$, $k=V_R\hat u$. These are unit vectors. Straight return gives $e\perp f$. Isometry and bypass give

$$
\langle e,g\rangle=\langle k,f\rangle=\alpha=\frac1{\sqrt2\rho},
\qquad \langle k,g\rangle=\frac{\gamma_r}{\rho}.
$$

Assume the bypass test passed and put $t=\sqrt{1-\alpha^2}$. Orthogonality gives $x=|\langle k,e\rangle|\le t$. Splitting $k,g$ along $e$ and its orthogonal complement and applying Cauchy–Schwarz gives

$$
|\langle k,g\rangle|\le \alpha x+t\sqrt{1-x^2}\le 2\alpha t .
$$

The middle expression increases up to $x=\alpha$, and $x\le t\le\alpha$. Multiplication by $\rho$ gives $\Lambda$. This argument uses no bound on memory dimension, rank or history length before the cut. A common first instrument may keep partial information about the initial path. Even complete control of this memory cannot bypass the inequality. For example, at current path L the alternatives from S and E at the same record have inner product $\alpha>0$ after normalization. Perfect discrimination of the route on those inputs would require orthogonal supports.

## 4. Attainment and controls on sharing

Choose orthonormal $e,f$ and unit complex numbers $\eta,\zeta$. Take

$$
g=\alpha e+t\zeta f,\qquad
k=t\overline\eta e+\alpha f .
$$

All required inner products hold with $\langle k,g\rangle=\alpha t(\eta+\zeta)$. Two unit phasors realize every sum of modulus at most two by choosing angles symmetric about its direction. At $t=0$ only zero is required. This attains the entire allowed disk including its boundary.

Take $\hat u=e,\hat v=g$ and $V_L=I$. Send $(e,g)$ to $(k,f)$ by $V_R$. The two ordered families have the same full Gram matrix. Every linear combination therefore has its norm preserved, including zero combinations in the dependent case. This defines an isometry on the span. Complete orthonormal bases on both sides to extend it to a unitary, the step in the [existing Gram lemma][gram]. The compatibility of the partial overlaps was needed first.

**One device.** For each arm, keep the path and sum the corresponding normalized memory vectors over orthogonal record labels with coefficients $\sqrt{q_L}$ or $\sqrt{q_R}$. The two outputs are orthogonal unit vectors by path preservation and normalization. Extend this first map on the ready subspace by completing bases with blank auxiliaries. The same pair of late maps acts by direct sum on the memory blocks, leaving every record label intact.

For a sign prepared in advance, start with a fair sign independent of the input, on an isolated register with a correlated internal memory label. One purification uses $\sum_z |z\rangle_{\rm store}|z\rangle_{\rm internal}/\sqrt2$. Within each internal block the first map sums over $b$ with coefficients $\sqrt{2q_L}$ or $\sqrt{2q_R}$. Those squares sum to one. The contact maps act as identity on the isolated register. They may use sign-correlated surviving memory. The hidden label is unavailable to the selector and reader. Neither a route tag nor access to the isolated wire is needed. Realizing such correlations with the particular mechanical marker would need a further argument.

Copy the orthogonal outcomes to blank registers for delivery and use. Suppression leaves the sign unobserved and sums orthogonal weights. Requested delivery gives the finer law. This works with the same first instrument and return maps for either request. For a coarse fit alone one may ignore the preparer's sign completely. The first instrument is arbitrary here. Success does not identify its microscopic interaction with the later one.

**What changes the verdict.** Give the contact a reliable indication of which return was selected. For either orientation separately choose two unit output vectors with overlap $c_{rs}/(m\rho)$ and extend the two maps from the one required unit input each. The individual tests suffice with this extra input, keeping the same first instrument for bypass. Even without such a tag, either return alone can accompany bypass. With bypass data omitted, take $\hat u,\hat v$ orthogonal, take $e,f,g$ orthonormal and choose $k$ in the span of $e,g$ with the required exchange overlap. Then $k\perp f$ as required. Thus it takes all three programs to expose the sharing conflict in the two strict examples.

## 5. Error margin

Take **any** completion within the [stated error envelope](FORWARD.md#L32), with $\epsilon=10^{-5}$. For each $r$, an arm mass changes by at most $\epsilon$, a port difference by at most $2\epsilon$ and a complex coefficient by at most $2\sqrt2\epsilon$. This uses raw joint probabilities and includes reassignment of ambiguous events within that allowance.

If a common ideal realization fit such a completion, write $n=\sqrt{q_Lq_R}$ for its new norm product, $\alpha'=|c_{r0}|/n$ and $t'=\sqrt{1-(\alpha')^2}$. In the same unit-vector notation, projecting $k$ along $f$ gives

$$
x=|\langle k,e\rangle|\le t'+|\langle e,f\rangle|
=t'+|c_{rS}|/n .
$$

Suppose $\alpha'\ge t'$. For $x\le t'$ the argument of section 3 applies to these moduli. For $x>t'$ only the linear term in $\alpha' x+t'\sqrt{1-x^2}$ can increase above its value at $t'$, by at most $|c_{rS}|/n$. Hence

$$
|c_{rE}|\le 2|c_{r0}|t'+|c_{rS}| .
$$

Since $m\ge1/4$, each arm mass divided by $m$ changes by at most $0.00004$. The original factors sum to two, so $|(n/m)^2-\rho^2|<0.000081$. Each $c_{rs}/m$ changes by less than $0.00012$.

For both sharing conflicts at $D=2/3$, these bounds give $0.74<n/m<0.75$, $\alpha'>0.94$ and $t'<0.342$. The last inequality on the exchange coefficient would require $|c_{rE}|/m<2(0.708)(0.342)+0.00012<0.485$. The data require more than $0.635$. This excludes sharing uniformly. The individual overlap inequalities also have slack since each $|c_{rs}|/m<0.708$. Arbitrary errors can still spoil exact affine identities. Individual feasibility is proved for the nominal tables. The exclusion compares completed probabilities to the stated ideal interface. It gives no bound for uncalibrated changes of input, path mixing, route leakage or a new failure mechanism outside that interface.

## 6. Which spread matters?

The bound constrains the circular moment of the impulse remaining uncertain in each record. It gives a necessary condition in ordinary mechanical units too. At fixed $r$, subtract the conditional mean of $T$ inside the exponential. Its modulus is unchanged. Using $\cos w\ge1-w^2/2$ gives

$$
1-\tfrac12\operatorname{Var}(T\mid r)
\le |\gamma_r|\le\Lambda<1-D^2/2 .
$$

Thus for the initial marker spread $\sigma_X=A/\sqrt3$ and copying impulse $\Delta P=-Hp$,

$$
\sigma_X\,\sigma_{\Delta P\mid r}>\frac{J}{2\sqrt3}.
$$

For the uniform stock $\sigma_{\Delta P\mid r}$ is $\beta/(\sqrt3G)$ before sign resolution and $\beta/(2\sqrt3G)$ after it. Section 1 gives the stronger sharp thresholds. The initial marker momentum spread is already fixed at $\pi/(4G)$. The probe product $\sigma_x\sigma_p$ equals $a/(HA)$ times $\sigma_X\sigma_{\Delta P}$ for the unconditional law. Making $a$ small leaves the sign probabilities unchanged within the unsaturated range. No positive universal lower bound on the probe product follows.

**Matched alternative.** With the [second stock](FORWARD.md#L28) fixed in advance the positive-sign phasor becomes

$$
\tfrac12 e^{i\beta/2}\frac{\sin(\beta/2)}{\beta/2}
+\tfrac18 e^{i\beta}+\tfrac38 e^{i\beta/3}.
$$

The coarse phasor is its real part. Even the conditional mean and variance match the uniform stock. The discrete magnitude divided by $\beta$ has mean $1/4+(3/4)/3=1/2$ and second moment $1/3$. Thus $\mathbb E[T\mid z]=z\beta/2$ and $\operatorname{Var}(T\mid z)=\beta^2/12$ for both laws.

Take $D^2=369/994$ and $a=HA/6$, so $\Lambda=16/25$ and $\rho=25/\sqrt{994}$. At $\beta=\pi/2$ the coarse value is $B=1/\pi+3\sqrt3/16$. At $\beta=\pi$ the positive-sign value is $1/16+iB$. In the corresponding uniform tests each magnitude is $2/\pi$. Since $2/\pi<16/25<B<0.65$ and $\sqrt{(1/16)^2+B^2}<0.7<\rho$, both alternative tests pass individually and fail sharing where the uniform laws pass sharing. Equal support and variance do not suffice.

These two exclusions also survive section 5's envelope. Using $3.14<\pi<22/7$ and $1.732<\sqrt3<1.74$ gives $B-0.00012>0.6428$. But $n/m<0.7932$, $\alpha'>(1/\sqrt2-0.00012)/0.7932>0.891$ and $t'<0.4541$. Sharing would give $|c_{rE}|/m<2(0.70723)(0.4541)+0.00012<0.6425$.

**Physical consequence.** $D$ and the impulse distribution could be calibrated separately from return data, by the single-arm tests and independent measurements of $p$ or of the compensating support impulse. No such preparation or calibration has been demonstrated. At fixed $D$ the local equations, finite digital storage and work bounds in [the model](FORWARD.md#L65-L96) allow arbitrarily small positive $\beta$. The support can take the opposite momentum for each individual kick. Conservation alone in this model provides no floor. A relation inferred by imposing the quantum fit would leave its physical origin unexplained.

## 7. Status and remediation

This is an analytical test of a conditional model. Its unsettled physical interface makes the explicit construction and its controls the first verification target. The [Gram extension][gram] covers a step with specified equal inner products. The bound for partially specified overlaps and the physical identification are paper arguments. No new kernel proof, native realization or empirical test is claimed. Independent scrutiny of both directions, the detector assumptions and [the history controls](HISTORIES.md) is required.

For [#914](https://github.com/amaybaum/incompleteness/issues/914), the first missing physical input is a common forward preparation and observation interface. The [native criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907) requires one update to realize preparation, contacts and recording, with statistics derived. An independently justified constraint on recoil, calibrated return isolation and a verified loaded reader would be needed to turn the bound into a physical explanation. Compare raw histories including failures with performed experiments within uncertainty. The [physical sector](https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304) must be defined independently of quantum outcomes and cover the observed phenomena. Its inclusion in the quantum sector remains open. Rows 1e, 17c, 20 and 21 remain open. Physical measurement sourcing **NOT PASSED**. P-C unresolved. F2-B deferred.

[separate]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/phase-histories-914/RESULT.md#L7-L35
[fine]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/history-consistency-914/D3.md#L66-L85
[cancel]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/readiness-transfer-914/ACCESS.md#L121-L135
[timing]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/report-timing-914/HISTORIES.md#L36-L69
[gram]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/lean-mathlib/OIBridge/TwoSidedGauge.lean#L629-L719
