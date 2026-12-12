# Paper inputs to the finite collective-readout result

**Goal link (§A.47).** Preserve the calibration, scoring convention and weak-gain implication used in [§4 of the result](RESULT.md) for #914. The following passages are verbatim excerpts from the two accepted paper records. Each heading identifies a separate passage. They carry the original physical assumptions. The [independent review](RESULT-REVIEW.md) sets the boundary of the [finite Lean proofs](CollectiveReadout.lean).

## [Collective readout, Nodes 0–2](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7655309811)

Here $C$ is the touched set, $x$ and $z$ denote the two inputs, V0 omits the kicks and V1 includes them. The [apparatus definition](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md#L276) gives the reciprocal update and registration assumptions. The extract below specifies the binary contact. Its stock, timing and access to the records are stipulated.

### Scoring convention

**Decision rule.** A averages within calibration arms, with loss $d_A=1-t$ for reread correlation $t$. B distinguishes held records $H$ and uses loss $d_B=1-\rho_H$, where $\rho_H$ is the magnitude of the conditional residual bias. Use $r$ for the corresponding acquisition bias and $d$ for the corresponding loss. For $r\to0^+$ take the supremum over sequences of $\liminf\log d/\log r$, counting zero cost as infinite. G0 means no sequence, Under means below two, Second means two, and Free means above two. At Second, report $\lambda=\limsup r^2/d$. A G0 or Under site gives absence. Free prevents selection. Production requires both readings and the frozen two-site conditions. This unit stops at site one. Node 3 requires a separate owner decision.

### Calibration and the common table

Take $F$ sign-valued, balanced on the uniform cube. The two sign variables use the same truth table on independent $x$ and $z$ slices. The preparing read for each calibration fixes the corresponding sign. There is no claim that one holder sharply prepares both slices. We use the common independent-bit law to compute the prescribed marginal tests.

For a touched site write $(u_i,v_i)=(x_i,z_i)$ and $(u_p,v_p)=(k_i,a_i)$ with independent fair $k_i$ and arranged $a_i$. The tick gives
$$
(u_i',v_i',u_p',v_p')=(z_i\oplus k_i,x_i,x_i\oplus a_i,k_i).
$$
Untouched cells swap. After removal of the known offsets the V0 record is $x_C$. The later slice retains the $z$ values off $C$ and resamples the rest independently. V1 would also hold the kicks.

Write $U$ for a uniform touched block and $V$ for its independent complement. Let $U'$ be a fresh copy. Put
$$
a(u)=\mathbb E_V F(u,V),\qquad b(v)=\mathbb E_U F(U,v).
$$
The arm-averaged gain is $r=\mathbb E|a|$, attained by the sign of the posterior mean. The residual is $t=\mathbb E[F(U,V)F(U',V)]=\mathbb E b^2$. Write $d=1-t$ for the cost. This is twice the flip probability. The optimal split read of $V$ alone would give $\mathbb E|b|$ in the second coordinate.

### Initial conditioning

Let $u=x_C$, $v=z_{\bar C}$ and $\sigma=F(z)$ on the input. Under the full sharp preparing read the held pair is $(|a(u)|,|b(v)|)$. Its unconditioned law is the product of the two histograms. In a fixed $Z=\sigma$ arm the column weights relative to uniform are $1+\sigma b(v)$, and analogously the $X=\tau$ arm weights the touched rows by $1+\tau a(u)$. No later output is used in this conditioning. The keep probability given the held input is $(1+\sigma b(v))/2$. On the full run the keep indicator is $(1+\sigma F(z'))/2$, always zero or one. In particular an absolute residual bias near one need not certify retention of the correct sign on every history.

### Partial majority

Let $S_j$ be the sum of $j$ independent fair signs, $m=|C|$, $\ell=n-m$. Define
$$
B_j(q)=2^{-j}\sum_{i=0}^j {j\choose i}\operatorname{sgn}(q+2i-j).
$$
Zero sign denotes a fair tie. There is no tie for the odd whole label. The two B histograms are exactly $|B_\ell(S_m)|$ and $|B_m(S_\ell)|$, with the binomial weights. The second residual in A squares before averaging. Symmetry and opposite parities give
$$
r=\Pr(|S_m|>|S_\ell|),\qquad
\mathbb E |b|=1-r,\qquad r\le d\le 2r .
$$
Indeed, conditional on the partial sum, only completions of smaller absolute size contribute to its signed bias. Use $1-|b|\le 1-b^2\le 2(1-|b|)$ for the bounds. For $m=1$ one recovers the recorded central tie mass $\binom{n-1}{(n-1)/2}2^{1-n}$ for both $r$ and $d$. For $m=3$, $n=11$, the held residual takes $0,3/4,1$ with masses $35/128,7/16,37/128$. Thus the optimal split and the sharp reread already differ.

The scaling passage uses the notation $R_{n,l}=\Pr(|S_l|>|S_{n-l}|)$. The last sentence supplies the implication used here. The nonlinear contact that motivated this calculation is outside the finite proof.

### Fair-sum comparison

**Scaling.** For $l\to\infty$ and $l=o(n)$,
$$
R_{n,l}\sim\frac{2}{\pi}\sqrt{l/n}.
$$
Indeed, at $S_l=s$, the opposite parity leaves exactly $|s|$ lattice points strictly between the endpoints for the other sum once $l<n-l$. By Stirling their individual probabilities are asymptotic to $\sqrt{2/(\pi(n-l))}$ uniformly for $|s|\le M\sqrt l$ at fixed $M$. The tail contributes $O(\sqrt{l/n}/M)$ by the maximal atom bound and $\mathbb E S_l^2=l$. Use $\mathbb E|S_l|\sim\sqrt{2l/\pi}$ from the fair-sum limit and bounded second moments after scaling. For fixed $l>0$ the scale is $n^{-1/2}$. A nonvanishing contacted fraction cannot give vanishing gain, by the same central limit comparison, including the limit of full contact.

## [OI-CA-1, §§1 and 6](https://github.com/amaybaum/incompleteness/issues/1912#issuecomment-7656200520)

In the scoring definitions $X$ and $Z$ are the initial signs in the two calibrations, $R$ the pointer word and $Z_T$ the later sign. In the restricted comparison $J$ plays the role of $C$. The central limit comparison above concerns the acquisition law, which remains fixed when only the disturbance varies.

### The two holdings

For clarity the following pushforward specifies all arm weights even when we only bound a statistic. Write $\nu$ for uniform mass on the stated support for the chosen background. For $\epsilon,\eta=\pm1$ use
$$
P_X^\epsilon(y)=2\nu(R=y,X=\epsilon),\qquad
P_Z^\epsilon(\eta,y)=2\nu(Z_T=\eta,R=y,Z=\epsilon).
$$
Each input arm weighs $1/2$. No terminal word is discarded. Then $r_A=\mathrm{TV}(P_X^+,P_X^-)$ and $d_A=\sum_{\epsilon,y}P_Z^\epsilon(-\epsilon,y)=2\Pr(Z_T\ne Z)$. The unconditioned pointer mixture is identical in both experiments by construction. On each supported $(z,y)$ of mass $\nu(z,R=y)$ retain the two gains
$$
g(y)=|\mathbb E[X\mid R=y]|,\qquad g_+(z,y)=|\mathbb E[X\mid z,R=y]| .
$$
Only the latter uses cooperation with the preparing holder in the $Z$ experiment. Neither gives the receiver a sharp $x$ record. With $b=\mathbb E[Z_T\mid z,R=y]$ the B loss is $1-|b|$ and keep probability is $(1+Zb)/2$. The run indicator is $(1+ZZ_T)/2$. Thus even a certain reversal scores zero absolute loss. All tests charge the actual turnover, with no subtraction of a free baseline.

### The disturbance-only test

Retain exactly the original C0 majority, independent flat stock, raw individual $x_J$ writes up to known offsets, one flat independent kick slot per contacted cell, the full prior $z$ at the preparing holder, and unchanged $z$ outside $J$. Put $m=|J|$, $\ell=n-m$. Allow **any** disturbance confined to $J$ for this necessary test. No update is proposed.

If $|S_{\ell}(z_{\bar J})|>m$, every possible completion has the initial sign. The actual keep probability is one and $d_B=0$ irrespective of the kicks. For $1\le m<n/2$ the event has positive mass. Let $a_m=1$ for odd $m$ and $2$ for positive even $m$. Intersect it with $|S_m(x_J)|=a_m$. The exact mass is the product of these two fair-sum probabilities, and is strictly positive for every indicated $m$. Both B gains are then
$$
\Pr(|S_\ell|<a_m)>0,
$$
by the majority formula with opposite parities. This tends to zero as $\ell$ grows. The same argument survives irrelevant extra slots under the plan's conditional independence test.

All weak positive **average** raw-majority sequences require $m/n\to0$ by the accepted partial-majority law. Every such sequence eventually admits these protective holdings. Even if a change confined to the disturbed slots were to give second-order loss on A, both B tests would be Free. No chosen power law was used. This claim needs the frozen holder, outside slots and support. It leaves open other labels, other holdings and changed readout.

The limiting conclusion uses the paper convention even for very rare records of positive probability. Physical measurement sourcing remains **NOT PASSED**. No additional experiment or physical assumption is introduced by this preservation record.
