# Joint realization of calibrated detector coefficients

[Owner freeze](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651456498) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/56701fd0059b8e3fdacf4b93b60d355102eaba2a) · [Plan](PLAN.md) · [Independent plan review](PLAN-REVIEW.md) · [Lean proof](JointRealization.lean) · [Axiom reports](LEAN-CHECK.txt) · [Reproduction](BUILD.md)

**Goal link (§A.47).** For #914, which quadratic calibration data can one tuple of gains and kick moments reproduce across all specified controls? The answer changes when the first-contact instrument admits an outcome-dependent rotation. The proof concerns the real coefficient rows under the stated assignment.

## Kernel result

For real targets $A,B,C,J$ and first-contact gain $c$, `Realizes A B C J c` requires one tuple $U,V,W,x,b$ with $U,V\ge0$, $W^2\le UV$ fitting every sign choice. Here $U,V,W$ are the proposed residual second moments of the centered kicks, $x=m/2$ and $b$ is the return gain. Lean identifies the four supplied control rows with

$$
 A=U+x^2+c^2,\qquad B=V+b^2,\qquad C=W+bc,\qquad J=-xb.
$$

| Instrument restriction | Exact condition | Main statements |
|---|---|---|
| $c=0$ | $A,B\ge0$ and $\lvert C\rvert+\lvert J\rvert\le\sqrt{AB}$ | `zero_gain_iff`, `diamond_iff`, `diamond_witness` |
| There exists one shared $c$ | $A,B\ge0$ and $C^2+J^2\le AB$ | `fits_iff_moments`, `disk_iff`, `disk_witness` |

The second row allows the choice of $c$ to depend on the target. It stays fixed across arms. The kernel proves inclusion by $c=0$ and strictness at $A=B=1$, $C=J=3/5$ (`inclusion`, `strict_example`). This does not identify a unique gain from the data.

**Necessity.** The common bound `PSD.bound` controls $|W|+|pq|$ by $\sqrt{(U+p^2)(V+q^2)}$. It follows from the covariance determinant and the real two-variable square identity. Use $(p,q)=(x,b)$ at zero gain. With free gain use $(p,q)=(c,b)$ to obtain $C^2\le(U+c^2)B$, then $J^2\le x^2 B$. This covers the full specified covariance domain.

**Sufficiency and actual draws.** The diamond allocation splits the budgets in the fraction $|J|/\sqrt{AB}$ for $AB>0$. The disk allocation uses $b=\sqrt B$, $c=C/b$, $x=-J/b$, $V=W=0$ and $U=A-(C^2+J^2)/B$ for $B>0$. The zero-denominator cases are separate. `linear_moments` evaluates the two means and three moments over four equally weighted pairs of signs. `PSD.draws` includes the zero-pivot case. `Moments.calibrated` connects the draws to the actual control equalities. The disk witness uses only one fair sign with $v=0$. Coincident draws are allowed. The constructions cover zero returns, either sign, vanishing variances and saturation.

**Transfer.** `Fits.flips` takes the supplied flip expressions to $A+B-2sJ$ for relaxation and $A+B+2sJ$ for excitation. `Fits.transfer` and `zero_gain_transfer` give $[g^2]D=[g^2]R=-4J$ by the separate signed sums. The test flips are absent from the fit. These are quadratic coefficients, with no finite-strength error bound.

## What remains on paper

The [#1909 result](https://github.com/amaybaum/incompleteness/blob/484a366c21eb1b3522ff8d8e3e7e62d42c8fddeb/verification/programmes/oi-qm/reconstruction/ordered-detector-914-20261212/RESULT.md#L18-L149) and [reviewed E1 extension, §§1–7 and 9](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651122860) supply the instrument and operator expansions, control substitutions, reduction of arbitrary kick laws to moments, sign timing, pointer realization and complete ideal record argument. Both descriptions use a supplied quantum detector. In E1 the whole instrument belongs to contact one by definition. The single-pointer realization needs no additional operation conditioned on the classical bit at that contact. The ideal interface does not distinguish readout back-action from the stated coherent pointer description through order $g^2$.

The assignment matters. E1 §7 describes an alternative allocation to the return with different identified diagonals, and two-contact $X$ or $Y$ preparation and readout as possible discriminators. These observations, operating costs, additional ports and nonideal records are outside the proof. No new detector test was performed. Neither the physical supply of the resources nor the origin of quantum measurement follows from the coefficient theorem.

Preserve #1909 and the reviewed E1 evidence before or with dependent integration. Physical measurement sourcing remains **NOT PASSED**. Stage 1 and Q2R remain stopped. No new physical premise.
