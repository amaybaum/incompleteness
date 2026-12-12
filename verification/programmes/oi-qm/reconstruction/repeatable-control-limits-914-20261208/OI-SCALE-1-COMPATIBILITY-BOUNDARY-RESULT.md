# Directional preparation laws constrain two retained measurement gains

Nonnegative complete record probabilities give a compatibility bound when physical preparations have a common calibrated center and an independently calibrated first-harmonic law. Four exact diagonal directions give \(g_Z+g_X^Z\le\sqrt2\). Dense exact directional calibration gives \(g_Z^2+(g_X^Z)^2\le1\). In the jointly sharp two-contact control, the proposed positive diagonal law has a negative mass of magnitude \((\sqrt2-1)/4\). An abstract balanced record table satisfies the calibration conditions and gives gain sum \(\sqrt2\). There is no matched native diagonal preparation or sequential instrument established by this comparison. [Exact accepted plan and review](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7533009670) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7533162923)

## Complete-record calibration and the finite-direction bound

Fix an admitted paired policy \(P\), its resource limits and its finite complete record alphabet \(\Omega\). Write \(p_{R\pm}\) for the outcome law on the declared preparation \(R_\pm\), for \(R=Z,X\). All laws use the same policy and readout calibration. They retain failures, missing records, the availability of the early \(Z\) result at the late read, and any accessible preparation or control fields. The bounded signs \(s_Z,s_X\) score the retained outcomes, using zero for the corresponding failure. The two calibration contrasts and their scores are

\[
v_R(\omega)=\frac{p_{R+}(\omega)-p_{R-}(\omega)}2,\qquad
g_Z=\sum_\omega s_Z(\omega)v_Z(\omega),\qquad
g_X^Z=\sum_\omega s_X(\omega)v_X(\omega).
\]

The common-center hypothesis is \(p_{\mathrm c}=(p_{Z+}+p_{Z-})/2=(p_{X+}+p_{X-})/2\) on complete records. Each \(\theta\) considered below requires one actual preparation shared by the declared protocol menu. Its coefficients \(u_\theta=(\cos\theta,\sin\theta)\) refer to an independently calibrated preparation control. The following error condition is on complete laws, with \(v(\omega)=(v_Z(\omega),v_X(\omega))\):

\[
e_\theta(\omega)=p_\theta(\omega)-p_{\mathrm c}(\omega)-u_\theta\cdot v(\omega),
\qquad
\tfrac12\sum_{\omega\in\Omega}|e_\theta(\omega)|\le\epsilon_\theta.
\]

The error has total mass zero because both axis contrasts have mass zero. Its positive part sums to at most \(\epsilon_\theta\), even if the affine prediction itself is signed. A bound certified only for a reduced readout menu applies to that menu. The preserved preparation-extension result exhibits why adding a read can break apparent equivalence of preparation laws. [Earlier complete-interface test](https://github.com/amaybaum/incompleteness/blob/d5dfeb3ddb6205c53703f3655ed94f05a1a1ba66/verification/programmes/oi-qm/reconstruction/prep-extension-914-20261208/RESULT.md#L34)

Let \(\Theta\) be a finite set of certified directions with covering radius \(\Delta<\pi/2\). For each \(\omega\) with \(v(\omega)\ne0\), choose \(\theta(\omega)\in\Theta\) at angle at most \(\Delta\) from \(-v(\omega)\). For \(v(\omega)=0\), choose any certified direction. Nonnegativity of \(p_{\theta(\omega)}(\omega)\) gives

\[
\cos\Delta\,\|v(\omega)\|_2
\le -u_{\theta(\omega)}\cdot v(\omega)
\le p_{\mathrm c}(\omega)+e_{\theta(\omega)}(\omega).
\]

Summing the selected errors is bounded by summing the positive error parts across all certified directions. For a unit vector \(w=(w_Z,w_X)\), \((w_Zs_Z(\omega),w_Xs_X(\omega))\) has Euclidean norm at most one. It follows that \(w_Zg_Z+w_Xg_X^Z\le\sum_\omega\|v(\omega)\|_2\). Taking the supremum gives

\[
\sqrt{g_Z^2+(g_X^Z)^2}\le
\frac{1+\sum_{\theta\in\Theta}\epsilon_\theta}{\cos\Delta}.
\]

The use of a different direction for each record requires a sum of the directional error budgets. If they are uniform over \(P\), the bound applies across that same declared menu. With all eight axial and diagonal directions exact, the covering radius is \(\pi/8\) and this radial bound is \(\sec(\pi/8)\), about \(1.0824\). Dense exact directions on the same calibration and menu give the disk by taking \(\Delta\) to zero. More generally, finite-direction bounds converge to radius one if both the covering radii and the summed errors vanish. A limit with changing resources concerns the gains under those declared resources and calibrations. It does not supply that limit or an exact disk at a fixed physical scale.

## Four diagonal preparations and the two-contact control

With the four directions \(u_\theta=(\pm1,\pm1)/\sqrt2\), choose for each record the signs opposite to the signs of its contrasts. Then \((|v_Z(\omega)|+|v_X(\omega)|)/\sqrt2\le p_{\mathrm c}(\omega)+e_{\theta(\omega)}(\omega)\). Summation and the bounded scores give

\[
g_Z+g_X^Z
\le |g_Z|+|g_X^Z|
\le \sqrt2\left(1+\sum_{\theta\ {\rm diagonal}}\epsilon_\theta\right).
\]

Thus exact diagonals already constrain the balanced gain sum to the quantum benchmark value. Together with the single gain limits of one, this diagonal bound gives an outer octagon in the gain plane. Full angular coverage has a separate role.

In the preserved two-contact classical control the sign record \((a,b)\) reports the two independent calibration bits exactly. Its center is \(1/4\) on each pair and \(v_Z(a,b)=a/4,\ v_X(a,b)=b/4\). At \(\theta=\pi/4\), the affine prediction assigns the pair \((-1,-1)\) mass

\[
\frac{1-\sqrt2}{4}.
\]

Any true probability law must raise this mass by at least \(m=(\sqrt2-1)/4\). The change has zero total mass, so the minimum possible half-\(\ell^1\) error on this sign marginal is at least \(m\). The lower bound is attained by setting the negative entry to zero and subtracting \(m\) from the positive \((+1,+1)\) entry, leaving the two mixed signs at \(1/4\) and the \((+1,+1)\) entry at \(1/2\). This is a minimum over true sign laws. A full-record law must have at least this error because summing over extra fields cannot increase half-\(\ell^1\) distance. The calculation is a quantitative obstruction to the diagonal calibration with both contacts sharp, even though the axial center agrees. It supplies no physical correction of the diagonal preparation. [Reviewed two-contact control](OI-SCALE-1-INCOMPATIBILITY-RESULT.md)

## One abstract balanced witness

On the four paired sign records use the table from the accepted plan,

\[
q_\theta(a,b)=\frac14\left(1+\frac{a\cos\theta+b\sin\theta}{\sqrt2}\right),
\qquad a,b\in\{-1,1\}.
\]

The independent sums over \(a,b\) give unit mass. The magnitude of the numerator's signed contrast term is at most one by the two-dimensional real Cauchy–Schwarz inequality, so the entries are nonnegative. The center is \(1/4\), with \(v_Z(a,b)=a/(4\sqrt2)\) and \(v_X(a,b)=b/(4\sqrt2)\). Scoring \(s_Z=a,s_X=b\) gives both gains \(1/\sqrt2\), hence a sum of \(\sqrt2\), above the exact binary-route bound of one. With the predecessor's joint-bit calibration and complete receiver-input comparison, its robust bound requires mean full-input total variation of at least \((\sqrt2-1)/2\) to reproduce these gains. That bound concerns the departure from the binary-route reference at the input boundary. The directional errors here concern output record laws across preparations.

This table meets the directional calibration and saturates its exact balanced bound in the abstract record comparison. It uses probability laws alone. The independent Pauli comparison gives the same gains for the calibrated qubit instrument. A physical attainment claim would require realized directional preparations, a first operation with a retained result, and the actual same later \(X\) read. The table does not source those operations. [Reviewed one-route bound and Pauli benchmark](OI-SCALE-1-INCOMPATIBILITY-RESULT.md) · [Independent review](OI-SCALE-1-INCOMPATIBILITY-RESULT-REVIEW.md)

## Native source check and disposition

The archived homogeneous \(\mathbb F_3\) wave pair evolves as \((U,V)\mapsto(-V,U)\). Iterating the same step cycles through the four signed axis actions. It supplies a discrete algebraic turn. The archive provides supplied preparation laws and site indicators for the unprobed concentration comparison. It does not establish a common physical center for the two retained-read calibrations or a coupling from a controlled physical phase into their complete record probabilities. The first missing link is a matched native prepared apparatus and calibrated readout for those axes. A calibrated diagonal action and the retained read sequence would then need their own witnesses.

Even granting the four axis laws and aligned timing, choosing delays with independent probabilities only mixes the four axial responses if no additional delay information reaches the readout. Such mixtures have contrast coefficients in the convex hull of the signed axes, so the sum of their absolute coefficients is at most one. A diagonal with coefficients \((1/\sqrt2,1/\sqrt2)\) lies outside that hull when the record contrasts are independent. The four-cycle and mixtures of its axes therefore give no general source of a diagonal law. This concerns the specified phase-control route. It leaves other active native interactions open. [Preserved wave control](OI-SCALE-1-CONCENTRATION-RESULT.md) · [TUNE-1 scope](https://github.com/amaybaum/incompleteness/issues/1236)

The variance result concerns supplied initial laws. The present proof concerns the positive complete-record laws of physically distinct preparations at a fixed interface. The predecessor's omitted-interaction and stock-matched sham comparisons remain the way to distinguish late loss of access from a change to the measured carrier in that interface. There is no sourced phase operation whose timing, interaction cost or read retention can be calibrated here. A change in available clock time, stock or causal reach can change the set of certifiable angles and errors. Identifying equivalent active controls across frames remains under #1602. Measurement-dependent partial environmental accessibility is a candidate for a subsequent investigation.

**Derived within the comparison.** The finite-angle and diagonal bounds, the two-contact sign-law error and the abstract balanced witness follow from the stated positive-law conditions. **Scoped incompatibility.** The jointly sharp two-contact control and exact diagonal calibration cannot hold together, while the balanced witness exceeds the exact one-route model. **Additional conditions and physical source.** A common calibrated center and physical directional laws across the full record menu require independent support. Both the native source and attainment remain unresolved. The proof uses the accepted paper fallback. No usable Lean executable was available. Physical measurement sourcing remains **NOT PASSED**. Horizon PC remains open, posit (xv) stays in force, R-SEL remains conditional on D1 and NONCLASS-ORIGIN remains unauthorized. [#1838](https://github.com/amaybaum/incompleteness/issues/1838) · [#1602](https://github.com/amaybaum/incompleteness/issues/1602)
