# NL-DEPTH F-COH two-slice paper result

**Standing.** Bounded writer-side paper analysis for #1010 and draft #1699, awaiting independent non-author review. The plan, Stage 1 result and its independent review are pinned at 6694d12a. The corpus comparison is pinned at 0503c587. This analysis uses the approved one-bit-per-slice readout at one site. Stage 2 and Lemma RED remain deferred. [Owner decision][authority] · [Plan][plan] · [Corpus pin][main-scope]

**Goal link (§A.47).** Determine whether the two-slice realization has Level-two coherence and whether the declared comparisons attribute it to interaction between recursive levels. Identify what physical access would be needed to interpret that channel operationally.

## Result and scope

The native rounded rule N3 at $q=4$ has a non-entanglement-breaking one-step channel for both the low-bit and high-bit two-slice readouts. The matched nonlinear level-preserving P1 control also has a non-entanglement-breaking channel for the low-bit readout. Thus Level-two coherence **COEXISTS** with level interaction in that N3 instance under the plan's binary test against P1. The analyzed linear instances N1, N2 and the 1-D analogue are entanglement-breaking for the one-site two-slice readouts. The zero-dimensional Z0 controls can retain Level-two coherence under either level structure. These are statements about specified finite permutation dilations under the maximally mixed hidden preparation.

The two-slice question therefore has a positive presence result and a failed low-bit depth attribution. The high-bit attribution and the overall explanation claim remain **INCONCLUSIVE**. The Stage 1 single-slice **NEGATIVE-SCOPED** result remains scoped to that prior readout. Physical sourcing of the two-slice interface remains open. [Stage 1 result][stage1] · [Plan decision rules][decisions]

## Readout and channel

Use $\mathbb Z/q\mathbb Z$ with $q=2^n$, presented by $0,\ldots,q-1$, and let $M=q/2$. The rule is the finite bijection
\[
\phi(u,x)=(x,F(x)-u).
\]
At the chosen site $o$ write the visible bits as $(a,b)$, from $u_o$ and $x_o$ respectively. In L-dig write each value $z$ uniquely as $c+2r$ with visible bit $c$ and hidden index $0\leq r<M$. In L-amp write it as $cM+r$. The latter is the highest-bit cell map on the subgroup grid. In both cases the two indices $r$ at $o$ and both full slices at every other site form the hidden factor. This is a bijective labeling of the configuration basis as $V\times H$ with $|V|=4$. The hidden input is the plan's independent $I_H/|H|$. Under basis sampling this gives uniform independent residuals at $o$ and uniform independent full hidden sites. [Definitions and prior][definitions]

Let $U_\phi$ be the permutation in this basis and apply the retained Q0.2 formula for $\Phi(\rho)=\operatorname{Tr}_H[U_\phi(\rho\otimes I_H/|H|)U_\phi^\dagger]$. In particular, the input matrix unit between two visible states gets a term only if the two hidden outputs at the **same** hidden input coincide. The normalized Choi state is
\[
 J(\Phi)=\frac14\sum_{i,i'\in V}|i\rangle\langle i'|_{\!R}\otimes\Phi(|i\rangle\langle i'|).
\]
The split is $4\otimes4$ across $R$ and output, so $J$ has matrix size $16\times16$. A negative expectation of $J^{T_{\rm out}}$ certifies entanglement and hence non-EB. A positive-semidefinite partial transpose alone leaves separability undecided in this dimension. The EB results below use a measure-and-prepare decomposition. [Q0.2][channel] · [F-COH review][fcoh-review]

### A fixed-current-bit witness

Fix the reference label of the input current bit at $b$, leaving the input previous bit $a$ free. The first output bit is $b$ because the new previous slice is the old current slice. On this input block the channel has output $|b\rangle\langle b|\otimes\Psi_b(\rho_a)$. The corresponding principal part of $J^{T_{\rm out}}$ has weight $1/2$ times the partially transposed qubit Choi state of $\Psi_b$. Thus a negative expectation in the block also holds in the full matrix, regardless of the entries between distinct $b$ labels. This is compression of a witness matrix. It leaves the preparation and all hidden weights of the tested channel in place.

Write $X$ for the bit flip, $\mathcal D_Z$ for complete basis dephasing, and
\[
 |\chi_b\rangle=\frac{|0,b\rangle_R|b,0\rangle_{\rm out}
                         -|1,b\rangle_R|b,1\rangle_{\rm out}}{\sqrt2}.
\]

**Low bit, $n\geq2$.** For a shared hidden input and fixed $b$, the two inputs differing in $a$ change the new current value at $o$ from $y=F_o(x)-2r$ to $y-1$ modulo $q$. All other output coordinates agree, including the new previous slice. The hidden indices of $y$ and $y-1$ agree exactly when $y$ is odd. For even $y$ the borrow changes the hidden index, including wraparound at zero since $M\geq2$. In the coincidence case the new current bits are $1,0$, and in the other case the output bits are $0,1$ with their coherence erased. Consequently, with $p_b=\Pr(F_o(x)\text{ odd}\mid b)$ under the reference hidden preparation,
\[
 \Psi_b^{\rm dig}=(1-p_b)\mathcal D_Z+p_b\operatorname{Ad}_X,\qquad
 \langle\chi_b|J^{T_{\rm out}}|\chi_b\rangle=\frac{1-2p_b}{4}.
\]
Indeed the normalized qubit partial transpose gives $+1/2$ for $\mathcal D_Z$ and $-1/2$ for $\operatorname{Ad}_X$ on the displayed antisymmetric vector in the $00,11$ coordinates. The reference block weight supplies the additional factor $1/2$.

**High bit.** The paired outputs at $o$ differ by $M$ modulo $q$. The hidden residue is identical for the pair and the highest bit is complemented. Write $s_b=\Pr((F_o(x)-r)\bmod q<M\mid b)$, where $r$ is uniform on $0,\ldots,M-1$. Each hidden input contributes identity or bit flip on $a$ according to whether the new current highest bit is zero or one at $a=0$. Here
\[
 \Psi_b^{\rm amp}=s_b\,\operatorname{id}+(1-s_b)\operatorname{Ad}_X,\qquad
 \langle\chi_b|J^{T_{\rm out}}|\chi_b\rangle=\frac{2s_b-1}{4}.
\]
The identical hidden residues carry the off-diagonal terms in this formula.

## Native N3 and its controls

Use N3 on a finite cubic torus with six distinct neighbors at $o$ (side length $L\geq3$). In the $q=4$ member, $F_o(x)=\lfloor(S+1)/3\rfloor$ and $S$ is the sum of the six current neighbor values in $\{0,1,2,3\}$. All neighbor coordinates are hidden, and $F_o$ has no self term, so the distribution of $S$ is the same for both $b$ labels. The following coefficient count uses the pinned product law and holds for every such torus. [Fixed rules][rules] · [Rounded update][sm]

The mass numerator of $S=s$ is the coefficient of $z^s$ in $(1+z+z^2+z^3)^6=(1-z^4)^6(1-z)^{-6}$, with denominator $4^6=4096$. It is
\[
 c_s=\sum_{j=0}^{\lfloor s/4\rfloor}(-1)^j\binom 6j\binom{s-4j+5}{5}.
\]
In particular
\[
 (c_2,c_3,c_4)=(21,56,120),\qquad
 (c_8,c_9,c_{10})=(546,580,546).
\]
The last equality uses $c_s=c_{18-s}$, which follows by complementing all six neighbor values. The sums for raw $F_o=1$ and $F_o=5$ are both $197$. The sum for raw $F_o=3$ is $1672$.

- **Low bit.** The odd raw drive values are $1,3,5$, so $p_b=(197+1672+197)/4096=1033/2048$. The full Choi partial-transpose expectation is $-9/4096$ on $|\chi_b\rangle$. This certifies non-EB.
- **High bit.** Here $r\in\{0,1\}$. The event in $s_b$ reads $F_o\bmod4\in\{0,1\}$ for $r=0$ and $F_o\bmod4\in\{1,2\}$ for $r=1$. Thus
  \[
    s_b=\tfrac12\bigl[1+\Pr(F_o\bmod4=1)-\Pr(F_o\bmod4=3)\bigr]
       =\tfrac12\bigl[1+(394-1672)/4096\bigr]=1409/4096.
  \]
  The full Choi partial-transpose expectation is $-639/8192$ on $|\chi_b\rangle$. This certifies non-EB for this readout as well.

**P1, the nonlinear level-preserving control, low bit at the same $q=4$ and geometry.** The parity of the pairwise-product sum $F_o=e_2$ is the parity of $\binom K2$, with $K$ the number of odd neighbor values. Independent uniform neighbor parity makes $K$ binomial with parameters $6,1/2$. The odd values of $\binom K2$ occur at $K=2,3,6$, so
\[
 p_b=\frac{\binom62+\binom63+\binom66}{2^6}=\frac9{16}.
\]
The low-bit formula gives expectation $-1/32$ on $|\chi_b\rangle$. Both the interacting member and its level-preserving nonlinear control satisfy D-COH in the low-bit comparison. The outcome is COEXISTS. Level preservation fixes the forward coarse factor. Deep indices still belong to the hidden trace and can record a borrow even in that control. The N3 high-bit presence result leaves its corresponding depth attribution open. Comparing the high-bit channel against a low-bit control changes the visible interface.

**Linear N1 and N2, and N2-1D.** For N1 on L-dig, N2 on L-amp, and N2-1D on either structure, use the integer neighbor-sum stencil with distinct neighbors (also $L\geq3$ in 1-D). The drive at $o$ is uniform modulo $q$ because one independent uniform neighbor enters with coefficient one. For $b\ne b'$ and the same hidden input, a neighboring site sees a change of the current value at $o$ with coefficient one. Its next current value changes modulo $q$ by a nonzero bit stride, either $1$ or $M$ up to sign. That full output coordinate belongs to the hidden factor. Q0.2 therefore erases every term across distinct $b$ labels.

Let $\mathcal M_S^+$ measure the Pauli observable $S$ and prepare the same eigenstate, and let $\mathcal M_S^-$ prepare the opposite eigenstate after that measurement. The high-bit conditional channel is $\tfrac12(\operatorname{id}+\operatorname{Ad}_X)=\mathcal M_X^+$. For $n\geq2$ the low-bit conditional channel is $\tfrac12(\mathcal D_Z+\operatorname{Ad}_X)=\tfrac12(\mathcal M_X^++\mathcal M_Y^-)$. The latter identity follows from the respective common action $(I,X,Y,Z)\mapsto(I,X/2,-Y/2,0)$. At $n=1$ the two bit readouts coincide, with no hidden residue at $o$, and the uniform drive gives $\mathcal M_X^+$. Thus measuring $b$, then using the displayed conditional measure-and-prepare procedure on $a$ and appending output bit $b$, realizes the entire channel. The Choi state is separable for these one-site readouts. N2-1D is a MODEL-ONLY comparison. The cubic result extends the one-site convention used for N1 and N2 in the Stage 1 extension. It concerns that local readout on a finite torus. [Stage 1 extension][stage1-channel] · [Main's region and alphabet scope][main-scope]

### Z0 calibration

For the single-site rule $(u,x)\mapsto(x,A x-u)$ with $A\in\{0,1,2,3\}$, write the low-bit input as $u=2r+a$, $x=2s+b$. The hidden output of the new current slice is
\[
 As-r+\lfloor(A b-a)/2\rfloor\pmod M .
\]
The hidden output of the new previous slice is $s$. The visible output is the same permutation $(a,b)\mapsto(b,(A b-a)\bmod2)$ for every hidden input. Thus coherences survive within each common class of $\lfloor(A b-a)/2\rfloor\bmod M$. A two-state class survives for every listed $A$: take the pair $(0,0),(0,1)$ for $A=0,1$, the pair $(0,0),(1,1)$ for $A=2$, and the pair $(0,1),(1,1)$ for $A=3$. Each pair defines a two-dimensional subspace carried isometrically to the output and gives a negative Choi partial-transpose expectation. This control thus has non-EB even in the level-preserving L-dig structure.

For the high bit, use $u=r+a M$, $x=s+b M$. The new current hidden residue depends on $A s-r\bmod M$ alone. The visible map has the form $(a,b)\mapsto(b,a\oplus((A\bmod2)b)\oplus e)$ with a hidden-input-dependent bit $e$ common to all visible inputs at that hidden input. Encoding with $a=(A\bmod2)b$ carries the qubit in $b$ to the first output factor, with an independent state on the second factor. A reference entangled with that qubit remains entangled. This is another positive Level-two calibration, with the same conclusion at $n=1$.

The original K-COH+ remains the known positive at its declared $q=2$ region and preparation. The swap control K-COH− has a constant reduced channel with maximally mixed hidden input, which is measure and prepare. The cubic one-site calculation above uses Q0.2 directly, including at composite $q$. [Known-answer controls][controls] · [Main's Corollary 1 and scope][main-scope]

## Physical disposition and review

All probabilities above use the full reference hidden prior for the specified dilation. There is no future-record conditioning, phase-selected hidden prior, or discarded trajectory. The fixed-$b$ witness holds in the full Choi state with its original reference weight. CC-GAUGE is unused. The permutation already gives a finite classical realization of the basis records, so these one-step results yield no depth-resource claim. Their Level-two content is in the off-diagonal action of the chosen mathematical representation.

A physically available interface would have to let an embedded observer retain or acquire the two consecutive bits and implement the coherent preparations or interventions and readouts used to distinguish channel action. In particular a Choi witness requires a coherent reference and an identifying joint measurement. The copy into the previous slice gives an internal state variable. Its acquisition and the required operations are separate source questions under O-ACC/O-REC and the operational bridge. This record supplies finite paper results for the formal channels and leaves physical classification by the approved programme objective open. [Levels two and three][levels] · [Observer sourcing][observer]

**Independent review checklist.** Check the two canonical visible/hidden splittings and the fixed-$b$ partial-transpose weight. Check the low-bit borrow including mod-$q$ wraparound and the high-bit shift at the same hidden input. Verify the six-neighbor coefficient count, including $\binom65=6$ in the $s=9$ coefficient and reflection at $s=10$. Verify the P1 parity cases and the explicit Pauli measure-and-prepare decomposition of the linear controls. Check that the fixed-$b$ NPT claims do not require suppression of cross-$b$ coherences in N3 or P1. Confirm the readout-specific attribution, conditional prior and physical source limits.

[authority]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827
[plan]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md#L1
[definitions]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md#L40-L145
[rules]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md#L148-L175
[controls]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md#L265-L295
[decisions]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md#L318-L347
[stage1]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-STAGE1-RESULT.md#L25-L46
[stage1-channel]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-STAGE1-RESULT.md#L166-L190
[channel]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-STAGE1-RESULT.md#L65-L72
[fcoh-review]: https://github.com/amaybaum/incompleteness/blob/6694d12ac8a896505d718000ad1d07c7c3bac2b8/verification/programmes/substratum/nl-depth-1010-20261201/ND-STAGE1-REVIEW.md#L187-L195
[sm]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/SM.md#L294-L298
[main-scope]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L316-L328
[levels]: https://github.com/amaybaum/incompleteness/blob/0503c587dce4b9e305e706bc292184d929751ea6/papers/Main.md#L354-L364
[observer]: https://github.com/amaybaum/incompleteness/issues/1032
