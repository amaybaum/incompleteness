# Directional preparations and the measurement compatibility boundary

**Goal link (§A.47).** Under #1838, test whether a physically calibrated family of directional preparations could explain the compatibility boundary for two retained read gains. Seek the physical structure needed both to exclude the jointly sharp two-contact point and to permit paired gains beyond the classical one-route bound. The qubit disk is the external target. The owner approved preparation and one independent plan review. Execution requires a separate decision. [Owner decision](https://github.com/amaybaum/incompleteness/issues/1838#issuecomment-7532863516) · [Reviewed predecessor](OI-SCALE-1-INCOMPATIBILITY-RESULT.md)

## Shared calibration and one candidate physical condition

Keep the predecessor's fixed two-read task, same four named calibration preparations \(Z_\pm,X_\pm\), retained \(Z\) result and same later \(X\) read. Fix the finite horizon, settings, baseline readout calibration and all admissible adaptive policies in the declared resource class. For each policy use a finite complete record alphabet, including failures, lost records, selector fields and timing wherever accessible. A different resource class can change the available preparations and protocols. The earlier classical joint-bit refinement applies to its own comparison. It need not be imposed on a new physical candidate.

For each admitted paired protocol \(P\), let \(p_{R\pm}^{P}\) denote its complete record laws from the two \(R\) preparations. Test a **common calibrated center** \(p_0^{P}=(p_{Z+}^P+p_{Z-}^P)/2=(p_{X+}^P+p_{X-}^P)/2\). Its interpretation as the law of a physical mixture requires executed branches and calibrated weights. The equality is a condition across the full declared record menu. Set \(v_R^P=(p_{R+}^P-p_{R-}^P)/2\).

The candidate condition is an active physical preparation control at an independently calibrated angle \(\theta\), tested on the *same* paired protocol and fixed readout calibration. Its record law should have the first-harmonic dependence

\[
p_\theta^P=p_0^P+\cos\theta\,v_Z^P+\sin\theta\,v_X^P
\]

or a specified uniform bound \(\epsilon_\theta\) on half the \(\ell^1\) error in that relation over the declared \(P\). The right-hand side has mass one as a signed measure. For each \(\theta\), require one physically specified preparation shared across the declared protocols, with coefficients fixed by a separate calibration of the preparation control. An algebraic signed combination, a relabelling of settings or a fit to the measured joint gains supplies no such branch. Accessible control or preparation labels can break the relation and must be counted. Test the four axial and four diagonal angles first, allowing only the angles for which the condition is actually justified. [Earlier preparation-equivalence scope](https://github.com/amaybaum/incompleteness/pull/1837)

## One bounded mathematical target

For a finite set of certified directions covering the circle with maximum distance \(\Delta<\pi/2\) to a certified direction, use the positivity of each complete-record probability to bound the two record contrasts. For each record \(\omega\) choose a certified direction close to the negative of its contrast vector \((v_Z^P(\omega),v_X^P(\omega))\). Sum the resulting inequalities over records. Test the outer bound

\[
\sqrt{g_Z^2+(g_X^Z)^2}\ \le\
\frac{1+\sum_\theta\epsilon_\theta}{\cos\Delta}
\]

using only scores in \([-1,1]\), the normalized record laws and the calibration relation. The error sum must cover the directions used in the proof because different records can select different directions. With the four diagonal directions, test the tighter balanced-gain diagnostic \(g_Z+g_X^Z\le \sqrt{2}(1+\sum_{\theta\ {\rm diagonal}}\epsilon_\theta)\) by choosing the diagonal opposite to the signs of the record contrasts. The full disk would require a dense exact family or an appropriate limit of certified directions and errors at specified resources. A finite calibration gives a finite bound.

Reuse the previous exact and robust one-route bounds. For the two-contact control, the two sharp retained read signs reveal both calibration bits. Test the required diagonal law on the complete record with both signs opposite the chosen diagonal. The center can agree and the axial laws can be calibrated while the extrapolated diagonal assigns a negative mass. Quantify the minimum half-\(\ell^1\) error for that control. The physical source of a preparation-extension constraint is therefore distinct from adding or removing a final record cell.

For attainability, check one normalized four-record response family as an abstract consistency witness. For paired signs \(a,b\in\{-1,1\}\), use

\[
q_\theta(a,b)=\frac14(1+a\,g_Z\cos\theta+b\,g_X^Z\sin\theta),
\qquad
(g_Z,g_X^Z)=(1/\sqrt2,1/\sqrt2).
\]

Check its positivity and the balanced scores. This table is a mathematical feasibility comparison with the external Pauli benchmark. To explain attainment physically requires a native preparation and actual sequential instrument with the same calibrated later read and an accessible earlier record. A table of desired probabilities or two decodings of an earlier outcome cannot certify that mechanism. Keep the upper-bound and attainable-gain obligations explicit. [One-route and two-contact controls](OI-SCALE-1-INCOMPATIBILITY-RESULT.md) · [Independent review](OI-SCALE-1-INCOMPATIBILITY-RESULT-REVIEW.md)

## One native source check and stop

Use the archived two-slice wave control as a source check for a shared native phase variable. Its homogeneous \(\mathbb F_3\) pair evolves by \((U,V)\mapsto(-V,U)\). Reuse this four-step cycle to distinguish a signed exchange of the algebraic axes from a physically executable intermediate preparation. Assess whether the preserved source supplies an independently calibrated non-axis control on a matched physical preparation with the same accessible readout. A physical candidate needs a coupling from the phase control to the record probabilities, including failures. Linearity of the unprobed wave update does not establish that coupling. Identify the first missing link among matched preparations, an actual diagonal control with independently determined coefficients, and the retention and later-read interface. Use the existing TUNE-1 distinctions between finite access, available dynamics and approximate continuous control. The scope is the new record-law condition on this interface. [Preserved wave comparison](OI-SCALE-1-CONCENTRATION-RESULT.md) · [TUNE-1 source limits](https://github.com/amaybaum/incompleteness/issues/1236)

Track the ratio of the time for a preparation change to the available control and retention horizon. Record how added stock, contact routes or causal reach affect the certified angular coverage and error under the same observable normalization. For disturbance, keep the predecessor's matched omitted or stock-matched sham comparison where it is physically supported. A lost later record from a missed contact does not establish change to its carrier. Leave relativistic identification of equivalent active controls and passive frame descriptions under #1602. A sample of physical phases or an axis symmetry does not by itself establish any continuum spacetime property. [Earlier disturbance and stock comparison](OI-SCALE-1-INCOMPATIBILITY-RESULT.md) · [#1602](https://github.com/amaybaum/incompleteness/issues/1602)

This is one proposed paper-first unit, limited to two hours of research and up to fifteen minutes of local CPU. Use the existing Lean tools if productive, with a paper fallback. Stop after the finite-direction implication, the one diagonal two-contact check, one abstract balanced witness and the specified source check. Record derived conditional implications, physically supported inputs, missing conditions and scoped incompatibilities separately. Neither a native disk nor a native joint operation is assumed. A future execution requires one independent result review. Physical measurement sourcing remains **NOT PASSED**. Horizon PC stays open, posit (xv) stays in force, R-SEL remains conditional on D1 and NONCLASS-ORIGIN remains unauthorized.
