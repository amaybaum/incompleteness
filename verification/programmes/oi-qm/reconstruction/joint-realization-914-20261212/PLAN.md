# #914 | One coefficient model for the diamond and disk

**Proposal for a separate owner decision.** [Scope and coordination](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651114960) · [#1909 paper](https://github.com/amaybaum/incompleteness/blob/484a366c21eb1b3522ff8d8e3e7e62d42c8fddeb/verification/programmes/oi-qm/reconstruction/ordered-detector-914-20261212/RESULT.md#L66-L139) · [signed review](https://github.com/amaybaum/incompleteness/blob/a9392492d1bfc65ed953ad343666db89613b9c41/verification/programmes/oi-qm/reconstruction/ordered-detector-914-20261212/RESULT-REVIEW.md#L1) · [Claude's reviewed E1 result and wording confirmation](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651122860).

**Goal link (§A.47).** Determine exactly which quadratic calibrations one common choice of centered kicks and gains can fit when the first-contact instrument admits an outcome-dependent rotation. Compare this set with the same model at zero rotation gain. The result would classify the specified real coefficients. Physical measurement sourcing remains **NOT PASSED**.

## Reuse and entry conditions

Extend the [reviewed restricted plan](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7649840101), SHA-256 `b2cb12d66d8d9cd6ccaae743326d3921d9ebb1c201e35c39cca1003c5b3965a6`. Preserve its control convention, covariance witness, boundary treatment and proof limits. It has not been implemented. Use one new module and one shared proof of each common step.

The [E1 result reviewer](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7651122860) confirmed that the fourteen wording changes were non-substantive. Three label fixes were also applied. The reviewed text is identified there by SHA-256 `ca04d3f276a159042f612b75627dced1ee38d570a62694fd47aaa45ff639b4a5`. Use §§1–5 and 9 of that record as the expanded paper input. The whole instrument belongs to contact one by definition. It enters the first-alone arm, is absent from the second-alone arm and contributes only a phase for the scalar substitution. Through order $g^2$, one pointer coupling and readout suffice without a separate bit-conditioned pulse at contact one. Readout back-action and coherent pointer control are indistinguishable at the specified ports. The classical bit is used by the return. No physical sourcing of these resources follows.

## Lean interface

Use arbitrary real targets $A,B,C,J$. Define $\mathrm{PSD}(U,V,W)$ by $U,V\ge0$ and $W^2\le UV$ for the centered kick moments $\mathbb E u^2,\mathbb E v^2,\mathbb E uv$. Put $x=m/2$, with signed real return gain $b$ and first-contact gain $c$. Define `Fits` as equality of the two rows below for every independent sign $r,a,s\in\{-1,+1\}$. The same $U,V,W,x,b,c$ must work throughout. The entries are the $g^2$ coefficients of the two single-contact changes of mean, the transverse read and the independent scalar meter, respectively.

$$
\begin{aligned}
T(r,a,s)&=(-2A,-2B,4rsC,-4asJ),\\
F(r,a,s)&=(-2U-2x^2-2c^2,-2V-2b^2,4rs(W+bc),2as(2x)b).
\end{aligned}
$$

Define `Realizes c` at the fixed target by existence of $U,V,W,x,b$ satisfying both PSD and `Fits`. No flip, disk, diamond or gain allocation enters this definition.

1. **Identification.** Prove `fits_iff_moments` for arbitrary parameters. Row equality is equivalent to
$$
 A=U+x^2+c^2,\qquad B=V+b^2,\qquad C=W+bc,\qquad J=-xb.
$$
Show that specializing the row to $c=0$ gives the original four controls, including the second-only substitute bit. The instrument may not vary by arm.
2. **Restricted realization.** Prove `Realizes 0` iff $A,B\ge0$ and $|C|+|J|\le\sqrt{AB}$.
3. **Expanded realization.** Prove $(\exists c,\ \text{Realizes } c)$ iff $A,B\ge0$ and $C^2+J^2\le AB$. This quantifies over one shared gain. The disk is not claimed for every prescribed value of $c$. Show inclusion by the zero-gain witness and strictness at the existing point $A=B=1,\ C=J=3/5$. A target outside the diamond can still lie in the disk. The restriction concerns feasible implementations, with no assertion that a target identifies a unique gain.
4. **Common transfer.** For both late signs, derive the two flip coefficient identities under `Fits` from the supplied expressions
$$
 U+V+x^2+c^2+b^2\ \pm 2sxb = A+B\mp2sJ
$$
with the upper signs for relaxation. Derive the signed contrast and the independently averaged meter coefficient $-4J$ using the [original weights](https://github.com/amaybaum/incompleteness/blob/484a366c21eb1b3522ff8d8e3e7e62d42c8fddeb/verification/programmes/oi-qm/reconstruction/ordered-detector-914-20261212/RESULT.md#L89-L99). Specialize once at zero gain. Keep this conclusion separate from full operational equality.

## Proof route and witnesses

* **One bound.** From the covariance conditions derive $|W|+|pq|\le\sqrt{(U+p^2)(V+q^2)}$ for real $p,q$ by two-variable Cauchy–Schwarz. Reuse [`selC5_cauchy2`](https://github.com/amaybaum/incompleteness/blob/9576246c81cfcefd1a20757bddc42078b1b35326/verification/lean-mathlib/OIBridge/RelcSelectC5.lean#L203-L208) if available, otherwise the same Mathlib or square-identity route as the restricted plan. At $c=0$ use $p=x,q=b$. For free $c$ use $p=c,q=b$ and the triangle inequality to bound $C^2$ by $(U+c^2)B$. Then $J^2=x^2b^2\le x^2 B$. Establish both diagonal signs from the equations.
* **Two explicit allocations.** For the diamond with $AB>0$ reuse $t=|J|/\sqrt{AB}$, $x=\sqrt{At}$, $b=-\operatorname{sgn}(J)\sqrt{Bt}$, $c=0$, $U=A-x^2$, $V=B-b^2$, $W=C$. Check $0\le t\le1$, $xb=-J$ and the residual determinant. For $AB=0$ derive $C=J=0$ and take all gains zero, $U=A,V=B,W=0$. For the disk with $B>0$ use $b=\sqrt B$, $c=C/b$, $x=-J/b$, $V=W=0$, $U=A-(C^2+J^2)/B$. For $B=0$ derive $C=J=0$ and take $U=A$ with all other parameters zero. Check PSD and the same row in each construction. Cover $A=0$, either sign, zero return, pure return, singular covariance and saturation uniformly.
* **One finite-support lemma.** For every admissible covariance use the average over the four equally weighted pairs of signs $\epsilon,\eta$. For $U>0$ take $u=\sqrt U\,\epsilon$ and $v=(W/\sqrt U)\epsilon+\sqrt{V-W^2/U}\,\eta$. For $U=0$ prove $W=0$ and use $u=0,v=\sqrt V\,\eta$. Prove both means vanish and all three moments agree from the actual four draws, allowing repeated atoms. Compose the lemma with both allocations so the resulting law and gains fit all controls. In the disk allocation, $V=W=0$. Exhibit the specialization $u=\sqrt U\,\epsilon$, $v=0$ using one fair sign, with the second sign redundant. No division by a zero variance and no assumed witnessing law. Necessity must cover all PSD moments.

**Assignment matters.** Keep E1 §7 as a paper limitation. Assigning the rotation to the return instead changes the identified diagonals to $U+x^2$ and $V+b^2+c^2$. The original arm relations alone do not fix the assignment. The alternative can give data outside the disk. The proposed two-contact tests preparing and reading $X$ or preparing and reading $Y$ can distinguish these assignments for nonzero $c$. No test or extension of the arm list is proposed here.

## Boundary and proposed resources

Lean starts with the displayed real coefficient rows and flip expressions. The weak instrument expansion, pointer realization, branch conditioning, assignment and transfer of the physical controls, reduction of arbitrary laws to moments, Hermitian benchmark, ideal flags, and passage to complete records remain external paper arguments. Both sides use a supplied quantum detector. The theorem supplies no operating mechanism, extra port, work budget, finite-strength equivalence, general classical exclusion or derivation of quantum measurement.

Propose one isolated module of at most 600 lines and 105 minutes including preflight for the combined target. Retain the 10-minute cumulative cap for local cache preparation, build and checking including independent reproduction, and 12 GiB peak resident memory. Use Lean 4.33.0, Mathlib `db584cd6d46c92f209a44c0f1c829460d327499d` and the [existing targeted cache procedure](https://github.com/amaybaum/incompleteness/blob/7166f8ef999a0bec60280cc5ab8c9ba95bf4ceff/verification/programmes/oi-qm/reconstruction/wave-span-1838-20261212/BUILD.md#L1). Check pins, cache and resources before proof work. No broad rebuild, new infrastructure, `sorry`, extra axioms or native shortcuts. Preserve source, command, exact strict kernel output, standard axiom reports and resource usage. Stop on a substantive mismatch, missing dependency or limit. Report the strongest checked subset and all missing directions explicitly.

One targeted review of the extension, separate owner freeze and execution authorization, then one independent result review if executed. Preserve #1909 and the reviewed expanded paper evidence before or with any dependent integration. Stage 1 and Q2R remain stopped. No new physical premises.
