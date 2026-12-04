# Which observations test the two missing coherence conditions?

Bounded paper plan under #1216. Start with the four labelled X/Z preparations, the two flagged reads, active Hadamard and the existing adaptive and stopped protocols in $W_1$. Keep preparation trace radius 1/4, zero record tolerance and instrument radius 0.68 in the unhalved diamond norm. For this menu, #1751 proves $0.67<r_*\leq U$, where $U=0.6885398769\ldots$. Its diagonal relaxation admits a matrix below 0.68 at one centered geometry. That matrix fails two requirements of a composing interface. [Reviewed result](https://github.com/amaybaum/incompleteness/blob/d9583622604780fcd1f4531cbdcb5a5b61c7aadb/verification/programmes/oi-qm/reconstruction/future-record-and-sign-symmetry-914-20261204/01-COMPOSITION-RESULT.md#where-the-comparison-stops-at-068)

## The observable contrasts

Fix the same geometry and the plus branch $B$ of the X instrument. Let $e$ be the preparation-plane normal, $d$ the direction invisible to the two first-read effects, and $m$ the remaining tangent direction. Write $\sigma_u=u\cdot\sigma$. The two required zeros are

$$
 K_{e\leftarrow m}=\operatorname{tr}[\sigma_e B(\sigma_m)],\qquad
 K_{m\leftarrow d}=\operatorname{tr}[\sigma_m B(\sigma_d)].
$$

The first asks whether varying the input along $m$ produces an out-of-plane Bloch component on that branch. The second asks whether varying the presently invisible direction $d$ changes a later $m$ read. For calibrated antipodal preparations along $u$ and a terminal binary analyzer along $v$, the measurable contrast is

$$
 K_{v\leftarrow u}=\sum_{j=\pm1}j\,[P(B,j_v\mid+u)-P(B,j_v\mid-u)] .
$$

Use the joint frequencies per eligible trial, with the flag probability included. These labels identify directions in a calibrated operator space. A physical analyzer needs an available reference. The same probability formula also admits a purely mathematical evaluation when a device model is supplied. In a device with misses or imperfect analyzers, keep those outcomes and propagate their independent calibration through the contrast. Outcome-resolved instrument tomography supplies an experimental method for this step. [Axis and Choi conventions](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#a-calibrated-common-menu) · [Rudinger et al.](https://arxiv.org/pdf/2103.03008#page=2)

## Smallest additional access

1. Test both contrasts first against the calibrated linear spans of existing preparations, effects and continuations. An inferable contrast requires zero additional operations only if the calibrations and coefficients can already be obtained from the embedded observer’s records. Identify any independent calibration needed to interpret that inference. Agreement in a fitted tomographic coordinate system alone leaves physical access open.
2. Where access is missing, allow only calibrated antipodal preparations along $m,d$ and terminal analyzers along $e,m$, or a verified rotation implementing the same setting. Test each contrast on its own and both together. Count the distinct new preparations, analyzers, transformations and shared reference actually needed. Claim minimality only within this list, with an indistinguishable pair of admissible responses or a proof for every smaller candidate set.
3. For each fixed physical menu, compare the full histories with their marginals. Preserve branch mass, adaptive choices, omissions, stops and failures. An added physical contact has its own disturbance under the same dynamics. Use the established common two-state construction at its actual radius $U=0.6885398769\ldots$ as the positive control on $W_1$. If the refined observations disagree with a two-state description, exhibit agreement on the coarse records of that very same physical menu before attributing the change to access.

For each proposed setting, identify the ordinary physical preparation, control, reference, read and retained record that an embedded observer could use. State which operations are admitted, independently supported on a device, or supplied in the mathematics. Treat any external reference or unavailable axis as a conditional resource. The observer has no direct probe of an invisible state coordinate. Report the smallest supported test and what it distinguishes. Detecting a nonzero cross-response, excluding every menu in that geometry, and excluding every allowed orientation at 0.68 require successively stronger evidence. An exact threshold still needs an all-menu lower bound and a matching construction. If the contrast lacks a physical preparation, analyzer or calibration, identify that missing operation. The comparison concerns the stated two-state interface.
