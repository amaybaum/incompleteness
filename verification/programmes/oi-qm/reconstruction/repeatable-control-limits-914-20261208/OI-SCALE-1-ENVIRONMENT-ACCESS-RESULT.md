# Environmental access and angular response in an eight-slot travelling source

The native cubic wave has the proposed eight-slot travelling solution. Under the stated phase-transfer hypothesis, environmental offsets multiply each angular Fourier coefficient of the complete record law. A preparation-independent mixture of fixed and uniform displacement attenuates all nonconstant modes together. For the marked-slot control an independent hidden background can mask those modes, and access to that same background can restore them. Neither control selects a nonconstant first harmonic. Exact rational laws at the eight axial and diagonal phases cannot have a nonconstant first harmonic with all higher modes absent. Physical placement, matched readiness and later access to the original background still require witnesses. [Exact accepted plan and review](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7533720721) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7533931546)

## Native travelling phase and receiver

Write \(D\) for the sum of the six nearest neighbors in \(\mathbb F_3\), so the update is \(u_{t+1}=Du_t-u_{t-1}\). For \(j,h\in\mathbb Z_8\), use the two consecutive slices of

\[
u_t(x,y,z)=(-1)^y f(x+t+j+h\bmod8),
\qquad f(a)=\mathbf1_{\{a=0\}} .
\]

The two \(y\)-neighbors contribute \(-2u_t\) and the two \(z\)-neighbors \(2u_t\). The two \(x\)-neighbors contribute \(u_{t-1}+u_{t+1}\). Therefore the formula satisfies the native update, and one tick advances the marked slot by one phase. This is an algebraic period-eight carrier with a fixed profile. For the unprobed equation, initial values agreeing on a finite backward cone suffice to reproduce the calculated field on the specified read sites and times. Controlled placement and registration at an independently calibrated clock are physical obligations beyond that cone calculation. [Native wave and finite cone](https://github.com/amaybaum/incompleteness/blob/f98b5970baaf5db3f5aeb71895c78d3ff0cb7f4b/verification/audits/foundations/infinite-lattice-stage2-1479-20261205/STAGE-2-RESULT.md#L7)

At a receiver \(d=(x,0,z)\), put \(a=x+t+j+h\bmod8\) and take \(S\) from the positive \(x\)-neighbor. On the pure wave, \(S=f(a+1)\) and the background term \(K\) in \(R=S+K\) is zero. The negative \(x\)-neighbor \(f(a-1)\) cancels the past-slot term and the transverse contributions cancel. The receiver pair changes from \((f(a),f(a-1))\) to \((f(a+1),f(a))\). Thus the pure carrier supplies a phase-dependent incoming value and already varies the receiver's pre-read pair across the phases. Bare sampling of the periodic wave fails to supply a fixed ready pair for all eight phases. A common ready predicate or law over receiver states would require its own phase-matched calibration.

An environment can contribute additional initial fields to the same linear update. Its contribution can change the signal, the background sum or the previous receiver state. The additive identity remains exact on the actual fields. Independent choices of phase shift, background and readiness need evidence on their joint preparation. In the access comparison, a retained \(R\) and a later read of its **original** \(K\) would determine \(S=R-K\). A fresh background read gives no such recovery guarantee. Fields outside the backwards dependency of a scored record cannot affect it within the declared horizon. Fields that can affect it need their own accessibility test. The extra route may require a contact that changes subsequent dynamics. [Preserved receiver transfer and background-access identity](https://github.com/amaybaum/incompleteness/blob/8ae22f3ea41d924fedb2dda7b1dae422c8bf5a84/verification/programmes/oi-qm/reconstruction/observer-access-20261106/ASSESSMENT.md#L88) · [Carrier change](https://github.com/amaybaum/incompleteness/blob/8ae22f3ea41d924fedb2dda7b1dae422c8bf5a84/verification/programmes/oi-qm/reconstruction/observer-access-20261106/ASSESSMENT.md#L144)

## Complete records under a phase-transfer factorization

Fix one policy \(P\) and retain its full outcome alphabet, including all failed attempts, missing records, visible timing and environmental fields. Let \(C\) be an environmental field in that record whose joint law with the unresolved displacement \(h\) is independent of the controlled index \(j\). Put the remaining record in \(\omega\). The following hypothesis requires that, conditional on \(C=c\), all further dependence on \(j,h\) enters through their sum:

\[
p_{P,j}(c,\omega)=\sum_{h=0}^{7}w_P(c,h)\,k_{P,c}(\omega\mid j+h\bmod8).
\]

The weights are from the common input preparation and actual access. The kernel includes every outcome of the continuation. If a changed readout makes \(C\) phase-dependent or opens another route from \(h\), the factorization must be established again on that larger record. The native receiver identity alone does not establish it.

With \(\theta_j=2\pi j/8\), transform a sequence by \(\widehat p_\ell=\tfrac18\sum_j p_{P,j}e^{-i\ell\theta_j}\), and likewise for \(k\). Reindexing by \(j+h\) gives

\[
\widehat p_\ell(c,\omega)=
\left(\sum_h w_P(c,h)e^{i\ell\theta_h}\right)
\widehat k_{P,c,\ell}(\omega).
\]

The test is on each joint outcome \((c,\omega)\). An exact first-harmonic law needs every such product at \(\ell=2,\ldots,6\) to vanish, and directional dependence needs some nonzero product at \(\ell=1\). Real probabilities supply the conjugate mode at \(\ell=7\). Thus access can change which products vanish by changing the recorded branches or the actual conditional kernels. Cancellation after summing out a genuinely accessible field only establishes a law for that marginal.

For angular agreement, use \(j=0,4\) for the \(Z\) calibration pair and \(j=2,6\) for \(X\), conditional on those identifications being physically supported. The truncated sequence \(q_j\) formed from modes \(0,1,7\) has a common midpoint and its axial half-differences give its cosine and sine terms. Let

\[
E=\frac12\sum_{\ell=2}^6\sum_{c,\omega}|\widehat p_\ell(c,\omega)|.
\]

Inversion and the triangle inequality give \(\frac12\|p_{P,j}-q_j\|_1\le E\) at each phase. For the actual axes, the half-\(\ell^1\) distance between their two midpoints is at most \(2E\). If they agree exactly, form their common center and both contrasts from the actual axial laws, with no fitting of \(q_j\). Each differs from its counterpart for \(q_j\) by at most \(E\) in half-\(\ell^1\). Hence the output error of the affine law anchored to the actual axes is at most \((2+|\cos\theta_j|+|\sin\theta_j|)E\). This can supply a directional error budget if it is certified across the declared policy menu. A mismatch of the actual midpoints leaves the earlier common-center condition unsupported. Even an exact pass at these eight phases would only supply eight directions for the finite bound. [Reviewed finite-direction and common-center result](OI-SCALE-1-COMPATIBILITY-BOUNDARY-RESULT.md)

## Classical masking controls and rational calibration

Keep the known \(K\) control fixed and align the phase origin to the marked arrival using the declared position and clock. The indicator that the signal is one has sequence \(f(j)\) at zero displacement. Its Fourier coefficients are all \(1/8\). Under an independently uniform hidden displacement its marginal is \(1/8\) at every phase, and every nonconstant mode vanishes. For a supplied preparation-independent mixture of zero and uniform displacement, with weight \(\lambda\) on the fixed displacement, the nonzero modes are multiplied by \(\lambda\). Thus retaining any first harmonic in this mixture also retains higher harmonics. If a record exposes the mixture branch, the fixed branch exhibits its own harmonics in the joint law. For the fixed marker kernel, a selective nonconstant first harmonic at this port would require the offset law itself to have that mode selection.

For a distinct additive masking control, stipulate a matched prefix and a background \(K\) drawn independently of the signal and displacement. With \(m_j=\Pr(S=1\mid j)\) and \(b(r)=\Pr(K=r)\), the raw receiver law is

\[
\Pr(R=r\mid j)=b(r)+[b(r-1)-b(r)]m_j .
\]

Uniform \(b\) masks all phase dependence in that slot. For nonuniform \(b\) at least one difference is nonzero, and for that outcome the nonconstant modes are all scaled by the same factor. In a matched mathematical comparison that also makes the original \(K\) readable, the joint law is \(b(k)\Pr(S=r-k\mid j)\). Retaining \(R,K\) recovers the signal law and all its remaining modes. Access can therefore change which angular information is present in a record using ordinary classical masking. These controls neither derive the background draws nor supply a physical path that retains \(R\) and resolves \(K\). The receiver's other slots and accessible prefix also have to match before a marginal masking statement can apply to a full record.

For the scoped rational control, suppose each axial and diagonal complete-record probability is rational, as with finite counting over a declared rational input law and deterministic record dynamics. A first-harmonic sequence would have rational center \(p_{\mathrm c}\) and rational contrast entries \(A,B\) from the axes. At \(j=1,3\) its differences from the center would be \((A+B)/\sqrt2\) and \((-A+B)/\sqrt2\). Both can be rational only when \(A=B=0\). This holds entry by entry. Exact diagonals therefore exclude a nonconstant first harmonic in this rational class. The argument places no bound on approximations or on preparations outside that class. An exact selective distribution of offsets cannot be inferred from the phase-independent mixtures or the receiver equation.

## Native source stop and disposition

**Derived within the comparison.** The cubic wave supports the eight-slot solution. The receiver relation is native algebra, and the Fourier product and error bounds follow from the declared complete-record factorization. The matched classical controls demonstrate masking and recovery of phase information when access changes. For this marker and these supplied environment laws, that change does not select just the first harmonic.

**Physical requirements.** The earliest unsourced stage remains a physically controlled displacement of the travelling preparation at an independent clock while retaining a matched ready receiver. The exact bare sampling comparison shows why the clock and receiver prefix require separate evidence. A phase-independent joint environment law for the chosen records and a later route to the original \(K\) with \(R\) still readable would also need sources. The rational control gives a scoped incompatibility with exact nonconstant harmonic calibration. No general obstruction to physical environmental mechanisms, and no new premise, follows from this unit.

This is a paper proof in the accepted scope. No usable Lean executable was available. The compatibility link remains conditional on the actual attained preparations, the complete readout family and its finite angular coverage. Changes to physical contact, reach and retention times are operational changes under #1838. The identification of equivalent experiments across frames remains with #1602. Physical measurement sourcing remains **NOT PASSED**. Horizon PC remains open, posit (xv) stays in force, R-SEL remains conditional on D1 and NONCLASS-ORIGIN remains unauthorized. [#1838](https://github.com/amaybaum/incompleteness/issues/1838) · [#1602](https://github.com/amaybaum/incompleteness/issues/1602)
