# Sharp recovery gains for one retained binary report

**Paper result under #914 and #1723.** The maximum qubit gain is $2/9$ for the aggregate channel and $1/9$ when both normalized report branches must return the same channel. These gains multiply the input Bloch vector. The binary simplex and affine square each attain gain $1$ in both tests with the stated reversible reflections. [Accepted plan](RETAINED-REPORT-RECOVERY-NEXT-PLAN.md) · [Independent plan review](RETAINED-REPORT-RECOVERY-NEXT-PLAN-REVIEW.md)

**Scope.** This is the paper execution under the 2026-12-09 decision approving exact plan SHA-256 `a745c69186aaee7cf58f560750d5f5c6c939fcde0ec6301994a8e839b94165b3`. The common ready support, contact menu and one retained control bit are those in the plan. The normalized carrier maps, their source-independent weights and the control operations are benchmark inputs, with physically available implementations to be qualified separately. One independent result review applies to this paper calculation.

## Exact qubit upper bounds

Write the state as $\rho=(I+x\cdot\sigma)/2$. The affine representations of the normalized encoding branches and the corrections are

$$C_+(x)=Tx+t,\qquad C_-(x)=-Tx-t,\qquad B_\pm(x)=S_\pm x+u_\pm.$$

The opposed blocks of $C_+$ and $C_-$ follow from their half-weighted sum $D_0$. The corrections are fixed maps of the corresponding report value on the one delayed carrier, with no other shared variable controlling their choice.

Use the nuclear norm $\|A\|_* = \sum_i \sigma_i(A)$ on real Bloch blocks. Two estimates hold for general qubit CPTP maps, including nonunital ones.

1. **Opposed blocks.** If $A$ and $-A$ are both linear blocks of CPTP qubit maps, $\|A\|_*\le 1$. To discard translations for this estimate, conjugate any channel by the qubit spin flip on both sides. The spin flip on states sends $x$ to $-x$. If the original Kraus operators are $K_j$, the conjugated channel has Kraus operators $\sigma_y\overline{K_j}\sigma_y$. Thus averaging with the original map gives a unital CPTP channel with the same linear block. A signed singular-value decomposition, with proper rotations on both sides, reduces a unital block to $\mathrm{diag}(d_1,d_2,d_3)$. The Pauli weights are $(1+d_1+d_2+d_3)/4$ and the three versions with exactly two minus signs on the $d_i$. These are its Bell-basis Choi weights. For opposite blocks the weights impose all eight sign inequalities $1\pm d_1\pm d_2\pm d_3\ge 0$, which give the estimate.
2. **Difference of correction blocks.** $\|S_+-S_-\|_*\le 4$. The unital representative argument and the Pauli weights express each block as a convex combination of proper rotations. A difference of two proper rotations in three dimensions has singular values $0,2\lvert\sin(\theta/2)\rvert,2\lvert\sin(\theta/2)\rvert$ for their relative rotation angle $\theta$. Expanding two convex combinations with product weights gives the bound by convexity. The unital representatives here only establish constraints on the original linear blocks.

For the **aggregate** test the linear part of the required returned channel obeys

$$\tfrac12(S_+-S_-)T=\lambda I_3.$$

When $\lambda>0$, $T$ is invertible and $\|T^{-1}\|_*\ge 9/\|T\|_*\ge 9$ by the arithmetic and harmonic mean inequality on its three singular values. Consequently $4\ge 2\lambda\|T^{-1}\|_*\ge18\lambda$, so $\lambda\le2/9$. The exact target also requires the aggregate output translation to vanish. The linear-block bound is necessary regardless of the translation, and the attaining maps below satisfy the translation condition.

For the **branch-consistent** test the equations are $S_+T=-S_-T=\lambda I_3$. For positive gain $S_-=-S_+$ and $S_+=\lambda T^{-1}$. The opposed-block estimate applied to the corrections gives $1\ge\|S_+\|_*\ge9\lambda$. Thus $\lambda\le 1/9$. The zero-gain case meets both upper bounds.

## Attainment and complete channels

Use $C_+=D_{1/3}$ and $C_-=D_{-1/3}$, both unital. The Pauli weights of $D_a$ are $(1+3a)/4$ and three copies of $(1-a)/4$. This verifies complete positivity for all the nominated maps. Each instrument branch is $C_r/2$, so its probability is exactly $1/2$ for every input and the common unflagged intermediate channel is $D_0$.

| Test | Corrections $(B_+,B_-)$ | Normalized returned channels by report | Aggregate gain |
| --- | --- | --- | --- |
| Aggregate optimum | $(D_1,D_{-1/3})$ | $D_{1/3}$ and $D_{1/9}$ | $2/9$ |
| Branch-consistent optimum | $(D_{1/3},D_{-1/3})$ | $D_{1/9}$ in both branches | $1/9$ |

In each case the correction is selected by the retained report before the verification setting is chosen. The branch channel together with the probability $1/2$ specifies the complete returned qubit and report law. These examples make the two ceilings sharp without a shared axis choice, extra hidden carrier or acceptance conditioning.

## Retained histories and source-blind decoding

For the attaining qubit devices, write $z=\operatorname{Tr}(\rho\sigma_j)$ for the chosen late verification axis and $y\in\{-1,+1\}$ for the recorded sign. All three arms keep $r$ and the fixed or accessible setting, timing and readiness fields. Every ideal ready trial supplies its declared read. In the calculated laws the missing-record, refusal and other failure fields have zero mass. Physical failure probabilities and side records require their own source test.

For each live device the law after verifying axis $j$ is

$$\Pr(r,y\mid\rho,j)=\tfrac14(1+y\lambda_r z),$$

with the branch gains in the table. For the blocked control the normalized gain on report $r$ is $a_r=r/3$, interpreting the sign label $r$ numerically. In the independent control let $h$ be the charged fair bit selecting $B_h=D_{b_h}$. Its complete relevant law is

$$\Pr(r,h,y\mid\rho,j)=\tfrac18(1+y\,a_r b_h z).$$

The spare selector label is retained in the independent history. With either control the unflagged physical output is $D_0$. In the blocked case this is the encoding average. In the independent case it follows by applying the same average correction to the unflagged $D_0$; the attaining corrections are unital. The raw histories of both controls still carry preparation information through their conditional outcome laws.

**Blocked decoding.** Relabel the raw sign by $r$, giving a processed sign with gain $1/3$ in either report branch. This is a single source-blind rule for all axes and calibrated preparations. To reproduce the nominated lower branch gains as an abstract stochastic postprocessing, choose the sign of the relabelling with mean multiplier $\lambda_r/a_r$. For the aggregate optimum the two multipliers are $1$ and $-1/3$. For the branch-consistent optimum they are $1/3$ and $-1/3$. This matches the projected $(r,y)$ statistics. Those multipliers use a biased coin of probability $1/3$ or $2/3$. With just one accessible independent fair bit and a deterministic binary decoder of $(r,j,y)$ and that bit, exact branch attenuation to $1/9$ cannot be implemented by that rule class. At fixed $r,j$, the conditional mean of its output for each raw sign lies in $\{-1,0,1\}$. Matching the balanced preparation forces those two means to be opposite, so the achievable unbiased gains in that branch are $0$ and $\pm1/3$. This distinguishes the mathematical stochastic calibration from the counted tape.

**Independent-correction decoding.** Multiply the raw sign by $\operatorname{sgn}(a_r b_h)$, keeping all of $r,h,y$ in the actual history. For the aggregate trial this gives projected gain $2/9$ in each report branch after summing the independent selector, and hence the same unflagged outcome calibration as the aggregate live optimum. It cannot reproduce the live aggregate optimum's positive report branch with gain $1/3$ on that same report label. For opposite axial inputs and $r=+$, the total variation of the complete control pair $(h,y)$ is the average $\bigl(1/3+1/9\bigr)/2=2/9$. A source-blind decoder retaining the report value cannot increase that conditional distinguishability to $1/3$. For the branch-consistent trial, the same sign relabelling gives gain $1/9$ on each report and selector branch. It reproduces the live branch-consistent projected $(r,y)$ laws with the declared tape. These controls produce predictions with the stated gains while their physical output carrier remains the one computed above.

**Readback witness.** On the stipulated checkpoint contact menu the two opposite axial roots have equal complete accessible law at $s$, consisting of the fair first report and the matched setup and blank fields. The source label is the analyst's index. At a fixed verification axis after live return, their output signs differ in total variation by the positive aggregate gain. The matched full-history law therefore also distinguishes them. Apply Main's existing equal-prefix return criterion to rule out a stochastic right divisor for this rooted record family. Both controls can already give distinguishability in their *complete* late histories when the masked carrier reaches the reader, as the conditional laws show. The new bound concerns restoration of the carrier and branch calibration in the declared interface. It does not turn the mere existence of a complete-history return into a quantum diagnostic. [Main §2.3](https://github.com/amaybaum/incompleteness/blob/5d58ad542173f27601d11d406bafafc3efc559ab/papers/Main.md#23-p-indivisibility)

## Classical and square comparisons

For the binary simplex, take the normalized classical bias about its center as the state coordinate. For the square, take both coordinate biases. In both cases the identity and central reflection are physical reversible transformations in the respective local comparison theory. Use $C_+=I$, $C_-=\iota$, where $\iota(x)=-x$, and match $B_+=I$, $B_-=\iota$. The unflagged intermediate state is the center. The live conditional return is the identity in both branches, attaining gain $1$ in both tests. A higher isotropic gain would send an extremal state outside the admissible state space. These comparators use one nominated carrier of their own type.

For their blocked controls the normalized branch map is $\iota$ or $I$, and for independent correction it is one of these maps with sign given by the product of the two labels. The same sign recoding of the declared coordinate probes produces identity **outcome** laws from those controls using the retained label or labels, while the unflagged control carriers remain at the center. The simplex and square comparators are performance benchmarks under their own calibrated state and operation spaces. The stricter qubit bounds use the CPTP Bloch geometry with an actual binary correction index. They do not select quantum structure from the existence of a readback witness. [Square comparison](https://arxiv.org/abs/quant-ph/0508211)

## Native admission

The model holds the delayed carrier outside the earlier read menu and lets only the retained report choose its live correction. A native use must source and audit those contact conditions rather than infer them from an erased marginal. The shared-ring common donor load and its incident fields remain the first gate. The later return would additionally require a timed writer that creates both slices of the nominated traveling pulse from the actual retained report. The pulse-source check uses the reviewed adjacent two-slice transport family and the off-port freedom of the loading constraints. Any further visible field or shared control tag belongs in the actual checkpoint record and may change the readback test or correction budget. **Physical measurement sourcing remains NOT PASSED.** [Native launch](NATIVE-COMMON-LOADING-NEXT-RESULT.md#physical-sourcing-decision) · [Candidate later pulse](SELF-INCLUSIVE-FEEDBACK-COMPATIBILITY-NEXT-RESULT.md#native-gate)
