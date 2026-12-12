# Admission | Ordered detector response (#914)

**Admit the ideal comparison only.** Decision on 12 December 2026 at 08:37 UTC, within the [first ten minutes](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7648361232). [Preregistration](PREREGISTRATION.md) · [Exact controls](https://github.com/amaybaum/incompleteness/blob/441787e999ca11ac78262dbad310e8d6fd93a66a/verification/programmes/oi-qm/reconstruction/ordered-response-914-20261212/detector/PLAN-r1.md#L1). This is a conditional two-contact paper calculation. No instrument has been physically sourced.

## Source screen

- [Clerk et al., Eqs. 2.5–2.7 and Appendix B](https://arxiv.org/abs/0810.4729) supply the signed-frequency transition comparison in its rate regime. [Wang and Clerk, Eq. 12](https://arxiv.org/abs/2104.02047) distinguish symmetric noise and retarded response for quench sensing. Neither rate substitution nor a dephasing phase alone gives the five control laws here.
- [Wiseman, Phys. Rev. A 49, 2133](https://doi.org/10.1103/PhysRevA.49.2133) concerns continuous monitoring and feedback. Only the publisher abstract was accessible for that article. For the explicit feedback generator use [Chia and Wiseman, Eq. 42](https://arxiv.org/abs/1102.3098). Its measurement noise, feedback noise and causal commutator are the relevant structure. Compare [Metelmann and Clerk, Eqs. 13–15](https://arxiv.org/abs/1610.06621) for distinct commuting subsystems and [Kafri, Taylor and Milburn, Eqs. 14–15](https://arxiv.org/abs/1401.0946) for the noise tradeoff.
- The feedback structure is established. The sources inspected do not directly certify simultaneous calibration of the **fixed binary** instrument, the dummy-bit and scalar replacement arms and the pooled outputs in this finite same-detector protocol. In particular, agreement of an unconditional generator alone leaves these interventions unspecified. Proceed with that narrow specialization. No priority claim or exhaustive literature claim.

## Common witness before testing the flips

Write $A=\langle B_1^2\rangle$, $B=\langle B_2^2\rangle$ and $C+iJ=\langle B_1B_2\rangle$. Use a three-dimensional carrier initially in $|0\rangle$. For orthogonal unit vectors $|1\rangle,|2\rangle$ perpendicular to it, set
$$
 w_1=|1\rangle,\qquad w_2=\tfrac{1-i}{4}|1\rangle+\sqrt{7/8}|2\rangle,\qquad
 B_j=|w_j\rangle\langle0|+|0\rangle\langle w_j|.
$$
These centered bounded variables give $A=B=1$, $C=1/4$, $J=-1/4$. The rival uses fixed $m=1,b=1/2$ and independent fair signs $\epsilon,\eta$ with $u=\epsilon/\sqrt2+\eta/2,\ v=\epsilon/\sqrt2-\eta/2$. Its kick variances are $3/4$ and covariance $1/4$. Both moment matrices are strictly positive. There is no singular zero-response limit.

Here and below match coefficients through order $g^2$. With ideal herald and signed binary readout the mean fixes the complete readout law in each arm. The off baselines are common. Single-kick rotations change the $Z$ mean by $-2g^2$ times their second moment. The rival's first transverse coherence also has the square-root factor $\sqrt{1-g^2m^2}$, and the second-only fair bit adds $b^2$ to the variance. Thus the two single-contact changes are both $-2g^2$ on either side. In the transverse arm the two rotations transfer $rY$ through $Z$ to $X$, giving $4rs g^2 C$ or $4rs g^2\mathbb E[uv]$, here $rs g^2$. The scalar intervention moves the second field mean by $iag\langle[B_1,B_2]\rangle=-2agJ$ and the rival's bit moves the mean by $agmb$. The same calibrated meter multiplies these by $2sg$, giving $as g^2$ on either side. The off-source meter rotations used for calibration are identical. The comparison is nonempty without using a test flip.

The strictly specified ports expose all heralds, chosen settings, switch commands, timing and binary outputs. No other port is present in this idealization. The same couplings are used under each prescribed substitution. This transfer and the absence of extra readable channels are supplied restrictions. Physical transfer, access to controller records and nonideal branches outside this specification remain open. The example is an algebraic witness within the permitted bounded model, without a field-theoretic vacuum or a native preparation law.
