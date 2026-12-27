# Which quantum comparison is justified?

**Q3 · [Scope](SCOPE.md) · [Physical law](LAW.md)**

**Goal link (§A.47).** For #914 and #1973 M2, compare with a well specified operational restriction. This note checks the external benchmark. No quantum rule enters the travelling classical device.

## 1. What the benchmark assumes

Each link passes one qubit. No shared entanglement, memory of a correlated environment carried outside that qubit, correlated input seed, extra timing flag, or prior access to a question. Input-independent shared randomness can choose complete strategies. Four arbitrary qubit states encode independent fair bits. B receives an independent uniform request and applies a binary completely positive instrument with **any** number of Kraus operators per output. Its sum for each request is trace preserving, with qubit output. The only input-dependent system for C is that output. C receives a fresh independent uniform request and uses an arbitrary binary POVM. The requests can agree. Use all attempts. Local ancillas in fixed states can be absorbed into these maps.

The law is $\operatorname{Tr}(F_{c|z}\mathcal I_{b|y}(\rho_x))$ with the **subnormalized** output. To score C sum over B's records and average the first choice. In [Mohan, Tavakoli and Brunner](https://doi.org/10.1088/1367-2630/ab3773), [preprint v2](https://arxiv.org/abs/1905.06726v2), use the final expression of (8), retaining the $x$ dependence suppressed in the intermediate branch probability. If there is a null outcome, a fair local binary fill of each failure does not decrease either score provided it preserves the channel and introduces no additional transmitted distinction. Positive support bounds below then apply. A distinguishable vacuum, changed delivery or extra output system needs another comparison. No conditioned sample is scored.

## 2. Proof audit

* In the notation of Appendix A, (A10) has $8\alpha=4+|m_0|c_{01}+|m_1|c_{13}$. The lengths are $2\cos(\theta/2)$ and $2\sin(\theta/2)$ for the two sums and differences of unit vectors in the reduction. Both factors of two are needed in (A15). At the symmetric point the printed line gives $8\alpha=4+\sqrt2 c$ instead of $4+2\sqrt2 c$ implied by (A18).
* In (A17) the partial derivative with respect to $\phi_0$ at equality of the two angles is $-\cos\theta\sin(2\phi_0)$, generally nonzero. But the **inequality holds**. Set $\Delta=\phi_0-\phi_1$. The left side is the dot product of $(\cos\theta,\sin\theta)$ with $(-\sin(\phi_0+\phi_1)\sin\Delta,\cos\Delta)$, whose norm is at most one. This proves the inequality without the asserted stationary point.
* The polar factorization of one Kraus operator in (10) does not by itself cover a multi-Kraus outcome. Extremality of an unconstrained set does not by itself justify optimizing its extremal elements at fixed first score. The following support argument avoids both reductions. It proves no self-testing or uniqueness statement and does not rely on numerical bounds. Compare the supporting values in [Miklin et al.](https://arxiv.org/abs/1903.12533v3), Eq. (1) and Prop. 2.

## 3. Direct upper proof for general instruments

Let $B=4(W_B-1/2)$, $C=4(W_C-1/2)$ and take nonnegative weights $a,2b$, not both zero. We claim

$$aB+2bC\le\sqrt{2(a^2+b^2)}+\sqrt2 b. \tag{1}$$

**Source reduction.** For Bloch vectors $s_x$ let $m_i=\mathbb E_x(-1)^{x_i}s_x$. Binary-observable identity components make zero contribution because each bit is unbiased. The two scaled scores are sums of directional contrasts on $m_0,m_1$. The sum and difference of these vectors are $(s_{00}-s_{11})/2$ and $(s_{01}-s_{10})/2$, each in the unit ball. Conversely choose the two antipodal pairs from any such vectors. For a linear support at fixed readers, maximize independently over those two balls at unit vectors, also when a coefficient vanishes. Thus we can bound the optimum using orthogonal $m_0=r e_0$, $m_1=s e_1$ with $r,s\ge0$, $r^2+s^2=1$. Complete the frame arbitrarily at a zero length. We have not required the actual source to have this form at fixed $B$.

**What any one instrument can transmit.** For query $i$, write its two effects as
$E_\pm=((1\pm d)I\pm v\cdot\sigma)/2$ with $|v|\le1-|d|$. Let $t_i=|v\cdot e_i|$. First-reader contribution is at most $|m_i|t_i$. For the other bit $j$, write $H=e_j\cdot\sigma$ and $\Phi_i=\mathcal I_{+|i}+\mathcal I_{-|i}$. The best second contrast on that unit input direction is bounded by $\|\Phi_i(H)\|_1/2$ by trace-norm duality. Granting C different decoders for different $i$ only enlarges the bound.

For **each** outcome, the operators $K_l$ satisfy $\sum_l K_l^\dagger K_l=E$. On the support of $E$, factor $K_l=L_l\sqrt E$ using the support inverse. Every $K_l$ kills the kernel of $E$. The map with $L_l$ is positive and trace preserving on that support. Apply it to the positive and negative parts of $\sqrt E H\sqrt E$ and use the triangle inequality. Therefore

$$\|\mathcal I_{\pm|i}(H)\|_1\le n_\pm=\|\sqrt{E_\pm}H\sqrt{E_\pm}\|_1.$$

The zero effect is immediate. The Hermitian matrix inside this last norm has trace $\pm v\cdot e_j$ and determinant $-\det E_\pm\le0$. Hence

$$n_\pm^2=(1\pm d)^2-|v|^2+(v\cdot e_j)^2\le(1\pm d)^2-t_i^2.$$

The vectors $(n_\pm,t_i)$ have lengths at most $1\pm d$. Their mean has length at most one. With $z_i=(n_++n_-)/2$ this gives a cross-contrast bound $z_i$ and $t_i^2+z_i^2\le1$. The same-bit contrast is at most one by trace-norm contraction. Bias, nonunitary processing, local feed-forward and arbitrary output decompositions were allowed.

**Sum across requests.** Thus
$$B\le r t_0+s t_1,\qquad 2C\le r+s+s z_0+r z_1.$$
Pair $(ar,bs)$ with $(t_0,z_0)$ and $(as,br)$ with $(t_1,z_1)$. Cauchy on the concatenation gives $\sqrt{2(a^2+b^2)}$, and $b(r+s)\le b\sqrt2$. This proves (1). It survives mixtures by linearity. [Response.lean](Response.lean) checks the disk aggregation and this weighted step. Source coverage, operator factorization and the trace-norm calculation above are analytical.

## 4. Attainment and interpretation

Take square Bloch preparations $s_x=\sum_i(-1)^{x_i}e_i/\sqrt2$ with orthonormal axes. Use the positive square roots of $(I\pm\eta e_i\cdot\sigma)/2$ as B's two Kraus operators, $0\le\eta\le1$, and measure the requested axis projectively at C. In the measurement basis the summed map preserves the diagonal and scales each off-diagonal entry by the sum of two products of square roots, $\sqrt{1-\eta^2}$. This gives (11) of the reference:

$$W_B=\tfrac12+\frac{\eta}{2\sqrt2},\qquad
 W_C=\tfrac12+\frac{1+\sqrt{1-\eta^2}}{4\sqrt2}.$$

For every $\eta$, choose $a=\eta$, $b=\sqrt{1-\eta^2}$ in (1). The construction saturates the bound. At $\eta=1$ use the limit of (1) as $b\downarrow0$ at fixed $a=1$ after subtracting the first term and dividing by $b$. At $\eta=0$ take $a=0$. This establishes both attainability and the upper curve at each first score in the stated interval, including endpoints:

$$ W_C^{\max}(\alpha)=\frac{4+\sqrt2+\sqrt{16\alpha(1-\alpha)-2}}8,\qquad
\tfrac12\le\alpha\le(1+1/\sqrt2)/2. $$

The equal optimum has $\eta=4/5$ and value $(5+2\sqrt2)/10$. In contrast a classical bit splits the four inputs into at most two classes. With one decoded two-bit word per class at least two input words incur at least one wrong bit in total, hence each observer scores at most $3/4$. Randomizing such encoders or decoders cannot improve it. Forwarding the same fixed source coordinate permits both to attain $3/4$. An analogue carrier has no such communication guarantee from a binary answer alone.

The quantum proof uses the qubit state ball, the trace rule and completely positive instruments. These are external comparison assumptions. The proof imposes none of them on the [physical contact](LAW.md).
