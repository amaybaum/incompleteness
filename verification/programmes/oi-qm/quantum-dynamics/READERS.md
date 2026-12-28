# What two readers can learn from one qubit

**C · #2088 and #1996 · research result for review.** Goal link to #1973 M2. Distinguish a fair comparison of predictions from a physical derivation of its resource restrictions. [Design and scoring contract](README.md). [Proof boundary and replay](VERIFY.md).

## 1. Split the second score

Let $W_B,W_C$ be success probabilities. Record $W_S$ for C when the questions agree and $W_X$ when they differ. Put $B,S,X,C=4(W-1/2)$ for the corresponding scores, so $2C=S+X$. All four question pairs have equal weight. The two source bits are independent and uniform.

**The entire three-score region is**

$$
  B^2+X^2\le2,\qquad S^2\le2 .
$$

The first answer competes with the second reader's information about the *other* bit. The same-bit score can be varied independently throughout its interval. At fixed $w=W_B$ the exact limits for $W_C$ are

$$
 \frac12\ \pm\ \frac{\sqrt2+\sqrt{16w(1-w)-2}}8,\qquad
 |w-1/2|\le1/(2\sqrt2).
$$

At equal weight on the worst of the two readers, the largest possible minimum is $1/2+\sqrt2/5$, attained at $\eta=4/5$ below. The decreasing upper arc above chance meets the diagonal there. A single classical bit gives at most $3/4$ per reader. Condition on all independent randomness. Each of two messages prescribes one guessed bit pair, costing at least two mistakes across the eight questions. For C, include B's random query in the randomized encoding. Sending the first input bit $x_0$ throughout achieves the classical limit for both.

**Assumptions.** Given the common seed, use four arbitrary single-qubit inputs $\rho_x$, CP branches $\mathcal I_{s|y}$ with trace-preserving sum $\Lambda_y$, and binary effects $F_{t|z}$ on the outgoing qubit. Signs $s,t=+1,-1$ encode answers 0,1. Only the qubit is passed. All fixed private ancillas and multiple Kraus terms per answer are allowed. Count every launch, with the fixed local fallbacks and no extra transmitted flags specified in the design. A replacement emission with branch effect $E$ contributes $\rho_{\rm default}\operatorname{tr}(E\rho)$. Logs of faults are extra data. No postselection, earlier access to the questions, external memory channel or shared entanglement.

## 2. Upper proof, without optimizing the source

Pull the second test through the first branch. The positive effects
$G_{st}=\mathcal I^*_{s|y}(F_{t|z})=p_{st}I+w_{st}\cdot\sigma$
sum to identity at each $y,z$. Thus $\|w_{st}\|\le p_{st}$, $\sum p=1,\sum w=0$, and their probabilities are $p+w\cdot R_x$ on input Bloch vectors $R_x$. This follows from positivity on every input, or by summing $K^\dagger F K$. Only the joint effects for each pair are required. In particular the **upper bound** works even for an arbitrary downstream apparatus whose two answers are a quantum test on the input qubit with B's marginal independent of $z$ for each input and first query. A higher-dimensional outgoing carrier changes the rigidity argument later.

Set $u=R_{00}-R_{11}, v=R_{01}-R_{10}$, of lengths at most two. For $y=0,1$ take $\varepsilon=+1,-1$ respectively. On crossed settings, uniform averaging gives

$$
 4(aB+bX)=\sum_{y,s,t}w_{st|y,1-y}\cdot W_{yst},\quad
 W_{yst}=(sa+tb)u+\varepsilon(sa-tb)v.
$$

B can be scored on these settings because its marginal is unchanged. Scalar parts cancel. For any signed weights,

$$
 \|W\|^2\le L_y=8(a^2+b^2)+2\varepsilon(a^2-b^2)u\cdot v,\qquad
 8 w\cdot W\le p(16+L_y).
$$

Use the squared norm of $4w-pW$, treating zero mass separately. The unwanted terms cancel between the two settings. Summing gives $2(aB+bX)\le2+a^2+b^2$. Take $a=B,b=X$. Apply the same first-coordinate argument to C on matched settings (swap answers) to bound $S^2$. The support inequalities are preserved by finite convex mixtures of whole strategies. No perpendicularity of raw contrasts, purity or extremality at fixed first score is assumed.

## 3. Every point is attainable

Let $(\eta,h,k)=(B,S,X)/\sqrt2$, $q=\sqrt{1-\eta^2}$, and $h_i=(-1)^{x_i}/\sqrt2$. Use square preparations with Bloch vectors $h_0 e_0+h_1 e_1$ for orthonormal axes. Write $Z_i=e_i\cdot\sigma$. Use the positive Kraus operators $\sqrt{(I+s\eta Z_y)/2}$. In the basis of $Z_y$ they preserve populations after summing and multiply transverse components by $q$. Then independently choose signs of the two output components along $e_y,e_{1-y}$, with means $h,k/q$ respectively (choose zero for the second mean if $q=0$). Implement each sign pair by the identity or a Pauli rotation. C reads $Z_z$. This randomization is local to B.

The resulting joint probabilities, **without renormalizing the branches**, are

$$
 p_{st|xyy}=\tfrac14[1+st\eta h+(s\eta+th)h_y],\qquad
 p_{st|xyj}=\tfrac14[1+s\eta h_y+t k h_j]\quad(j=1-y).
$$

Indeed diagonal effects commute with the square root. For the other axis the sandwich of $Z_j$ is $qZ_j/2$ by anticommutation. Hence the requested scores. The corresponding input effects have scalar and vector parts
$(1+st\eta h,(s\eta+th)e_y)/4$ or $(1,s\eta e_y+tk e_j)/4$. These are the tables in [Attain.lean](Attain.lean).

## 4. What equality certifies

At the **largest possible average second success** $W_C$ for a fixed $W_B$, every positive-weight seed must have $S=\sqrt2$ and the same disk boundary point $(B,X)=\sqrt2(\eta,q)$. A boundary point of a Euclidean disk is extreme. For the smallest such average flip C's output sign. Work at one seed.

**Source and same-bit transfer.** Write $m_i=(u+(-1)^i v)/4$, $H_{yz}=\Lambda_y^*(F_{+|z}-F_{-|z})$. With $\vec H$ the vector part,

$$
 S=\sum_y m_y\cdot\vec H_{yy}\le\|m_0\|+\|m_1\|
 \le\sqrt{2(\|m_0\|^2+\|m_1\|^2)}\le\sqrt2.
$$

Both diameter bounds saturate and both lengths equal $1/\sqrt2$. Equality in the diameter of the unit ball gives pure antipodes. Equal diameters imply $m_0\perp m_1$, so the actual source has the square form of §3. Each $H_{yy}=Z_y$ since a binary observable of unit vector length has zero scalar part.

**Crossed effects.** Write $p_y'$ for the projection of B's signed observable vector onto $e_y$, $q_y'$ for the projection of $\vec H_{yj}$ onto $e_j$, $j=1-y$. Then

$$
 (p_y')^2+(q_y')^2
 =\sum_{s,t} w_{st|yj}\cdot(sp_y' e_y+tq_y'e_j)
 \le\sqrt{(p_y')^2+(q_y')^2}.
$$

Their two-vector average is $(\eta,q)$, so each equals it. Equality forces $w_{st}=p_{st}(s\eta e_y+tq e_j)$ also for zero mass. If $\eta\ne0$, $\sum w=0$ forces B's sign bias $\alpha_y=\sum s p_{st}$ to vanish.

**Lift to the actual CP maps.** C's observable for $y$ must reach both extrema on outputs of the two eigenstates of $Z_y$. In output dimension two it is sharp along some unit $f_y$ and those outputs must be the pure corresponding eigenstates. Each Kraus matrix of each branch therefore has diagonal entries $A_{si},D_{si}$ in these input and output bases and no off-diagonals. Positivity of each summand rules out cancellation outside a pure ray. Thus the branch effects are

$$
 E_{s|y}=[(1+s\alpha_y)I+s\eta Z_y]/2.
$$

Writing $a_s=\sum_i|A_{si}|^2$, $d_s=\sum_i|D_{si}|^2$ for their diagonal entries,

$$
 |\lambda_y|=\left|\sum_{si} A_{si}\overline{D_{si}}\right|
 \le\sum_s\sqrt{a_s d_s}=q.
$$

For $\eta=0$ this uses $a_s=d_s$. The image of the transverse input $e_j$ has length $|\lambda_y|$, is perpendicular to $f_y$ and projects to $q$ on $f_j$.

* If $0<|\eta|<1$, then $f_0\perp f_1$. Choose the single unitary $U$ carrying the ordered input axes into these output axes (complete the oriented frames). In that frame $\lambda_y=q$ since the transverse direction is correct. Equality in complex Cauchy and triangle makes the two lists within each branch proportional with aligned phase. Every branch map is $U\sqrt{E_{s|y}}\,\rho\,\sqrt{E_{s|y}}U^\dagger$. This fixes its action also off the preparation plane. The unique table is §3 with $h=1,k=q$.
* At $\eta=0$ the same reasoning gives $w_{s|y}U\rho U^\dagger$ with arbitrary coin probabilities $w_{s|y}=(1+s\alpha_y)/2$, including a zero branch. The table is $(1+s\alpha_y)(1+t h_z)/4$. Always answering zero and tossing a fair coin can have exactly the same scores.
* At $|\eta|=1$ one diagonal entry in each effect vanishes. B measures the eigenvalue $s\eta$ and sends the corresponding eigenstate along $f_y$. Both output axes are arbitrary, even identical. The complete law is

$$
 p_{st|xyz}=(1+s\eta h_y)(1+ts\eta D_{yz})/4,\qquad
 D_{yy}=1,\quad D_{01}=D_{10}=f_0\cdot f_1\in[-1,1].
$$

The exceptional formulas survive mixing by replacing $\alpha_y,D_{01}$ by their means. They exhaust all optimizers. The maps are per seed, up to frames, with no identification of their particular dilations or fault records. At the sharp endpoint even the table with mean dot product zero need not come from orthogonal axes in each seed. One crossed sign product has mean $\eta D_{01}$. It distinguishes the two fixed hypotheses of coincident versus perpendicular axes. A mixture of coincident and opposite axes in equal weights is indistinguishable here from perpendicular axes. At zero strength one B marginal detects nonzero mean bias for its question. For a calibrated interior strength, compare the square-root instrument to one that additionally dephases in its question basis. The first score and all matched tables agree. One binary C effect at a fixed crossed setting on a specified square input changes success by $q/(2\sqrt2)$. These are single event probabilities estimated in repeated trials.

**Near equality.** A global uniform inference to the exact interior tables fails. Mix a deterministic-coin optimum at zero with a vanishing fraction of an interior strategy. The scores approach the continuous optimal curve at nonzero strengths, yet B's bias tends to one. Likewise mix coincident sharp output axes with a vanishing fraction of zero strength, obtaining a persistent crossed sign correlation. In contrast, at any compact interval of strengths strictly between the exceptional values, table stability follows qualitatively by compactness, continuity and interior uniqueness. Quantitatively if $\Delta=4(W_C^{\max}-W_C)$, then $\sqrt2-S\le2\Delta$, $\sqrt2 q-X\le2\Delta$ and for seed disk points $v_\ell=(B_\ell,X_\ell)/\sqrt2$,

$$
 \mathbb E\|v_\ell-(\eta,q)\|^2\le 2\sqrt2\,q\Delta .
$$

Expand the square using $\|v_\ell\|\le1$ and the exact mean first score. This bounds score variation, without estimating laboratory gate error.

## 5. All tables and what can break the comparison

Away from the boundary the full feasible set has an exact finite parametrization. Use states $\rho_x$, effects $0\le F_{+|z}\le I$, their complements, and positive $4\times4$ unnormalized input-first Choi matrices $J_{s|y}$ whose sum over $s$ traces over output to $I$. Take the convex hull of the tables

$$
 \operatorname{tr}[(\rho_x^T\otimes F_{t|z})J_{s|y}].
$$

Factoring the matrices gives the converse. At most 41 terms suffice by Carathéodory, since the first moment has 8 coordinates independent of $z$, and the second and product moments have 16 each. This gives compactness, with no claim of a single convex program in all parameters.

An entangled pair shared with the encoder lets B decode two bits perfectly by dense coding through the same nominal input qubit, violating the region. Another input mode, trial memory correlated with the source, prior knowledge of queries or discarding faults can also change the benchmark. For example classical guessing of both questions by sending just the first input bit $x_0$ scores one on both when keeping only $y=z=0$. The two readers' imperfections alone are not a test of microscopic linearity.

## 6. Independent audit of the comparison

* [Mohan, Tavakoli and Brunner](https://doi.org/10.1088/1367-2630/ab3773), [preprint v2](https://arxiv.org/abs/1905.06726v2), Results 1 and 2 and Appendix A. The upper curve agrees. Use the final joint expression of (8). A polar decomposition of one Kraus operator per answer does not settle the general branch. In both versions A5's raw signed Bloch sum needs a factor $1/2$ to give the Pauli coefficient of the density sum. Our $m_z$ is the raw sum divided by four. A10 with lengths $2\cos(\theta/2),2\sin(\theta/2)$ needs factors of two on both terms inside A15. At equal angles in A17 the partial derivative in the first angle of the left expression is $-\cos\theta\sin(2\phi_0)$, generally nonzero. The bound still follows by dotting the unit vector $(\cos\theta,\sin\theta)$ with $(-\sin(\phi_0+\phi_1)\sin(\phi_0-\phi_1),\cos(\phi_0-\phi_1))$. At full strength the transverse input sandwich $\sqrt E_s Z_j\sqrt E_s$ vanishes (the actual crossed pullback may have a longitudinal term), so choosing a unique maximizing eigenvector for it in the argument leading to A20–21 is unjustified. At zero strength arbitrary biases are invisible to the score. The unqualified endpoint extension of the common-frame, unbiased characterization fails even with single Kraus branches. These observations refer to the versions checked.
* [Miklin, Borkała and Pawłowski, v3](https://arxiv.org/abs/1903.12533v3), Proposition 2. Optimizing $\alpha W_B+(1-\alpha)W_C$ over the cylinder gives exactly $1/2+[1-\alpha+\sqrt{(1-\alpha)^2+4\alpha^2}]/(4\sqrt2)$ for $0\le\alpha\le1$. Their text describes numerical upper checks. Here the analytic upper argument allows arbitrary Kraus lists.
* The [previous repository proof](../reconstruction/sequential-measurement-914/BENCHMARK.md) uses the polar factor on each effect's support, contraction of the ensuing trace-preserving map and the scalar support estimate. Its bound agrees. Limiting to exposed supports before maximizing source contrasts avoids assuming an extreme source at fixed first score. The proof above avoids that reduction too. Miklin et al. also discuss the joint pullback (Appendix E) and the dephasing score (Appendix C). The new parts of this audit are the separated scores, explicit table classification and broader formalization. No priority claim.

### Two negative controls from independent review

On the square source let $P_{s|y}=(I+sZ_y)/2$ and take matched effects $G_{st}=\delta_{st}P_{s|y}$.

1. With crossed $G_{st}=P_{t|z}/2$, the crossed scaled first score is zero and $S=X=\sqrt2$. Averaging the first answer over both choices of $z$ would give $B=\sqrt2/2$, an apparent disk value $5/2$. B is uniform after averaging over inputs at either setting, but the fixed-input marginal depends on $z$.
2. With crossed $G_{st}=P_{s|y}$ for $st=(-1)^y$ and zero otherwise, B's marginal is unchanged at every input. The scores are $B=S=\sqrt2,X=0$. The two crossed sign products have opposite means. This is impossible with the common qubit-output devices of §4 even after mixing.

Both are valid lists of effects. These failures of causal or device compatibility show exactly why the effective Lean theorem certifies scores and why the physical table proof is separate.

### Check of A11 to A12

Also checked the [journal article](https://doi.org/10.1088/1367-2630/ab3773), Appendix A (PDF sheets 9–10 including the cover) and Result 2. A8 defines $|\vec c\rangle$ by the **direction** of $\vec c$. Thus for $\vec c\ne0$

$$
 |\vec c|^2(1-\langle\vec c|\hat m\cdot\sigma|\vec c\rangle^2)
 =|\vec c|^2-(\hat m\cdot\vec c)^2 .
$$

It is zero at the origin by continuity. With the bias and out-of-plane component zero, the first A12 radical, for $\hat m_0$ along coordinate one, is $\sqrt{1-c_{13}^2}$, **independent** of $c_{11}$. A12 instead prints $\sqrt{1-(c_{11}^2+c_{13}^2)(1-c_{11}^2)}$. At $c_{11}=3/5,c_{13}=0$ A11 gives 1 and the printed factor gives $\sqrt{481}/25$. The second radical similarly reduces to $\sqrt{1-c_{01}^2}$. A13's upper value survives. As a pointwise formula for the optimization, A12 cannot establish a unique extremum in the unconstrained coordinates. When the subtracted constant in A11 is zero the bias maximization can also be flat. This says nothing against interior rigidity, which follows separately in §4. A15 also has the scale discrepancy above in the journal version.

Reproduction identifiers for the sources directly consulted, SHA-256 of PDF bytes. Journal `febb97cadcea68bdc212ea43b75466a4d459e16224f492caee8bfdbe7fd20a0e`, arXiv 1905.06726v2 `d4ca9b26ed9b23209983be42bd71430bc1bb61e9cb1c2c0f4798e1a2b85e4684`, arXiv 1903.12533v3 `0660a5b5fcb39318d7319a38124c6b9ea4741e949e50678f17002d2697ccc5f4`. Re-hosted PDFs may differ in metadata. No article bytes are redistributed.

### Separate issue in the inference of measurement strength

[STRENGTH](STRENGTH.md) gives two counterexamples to (B4), (B5) and (14) under the stated equal-length premise of the journal article and preprint. It supplies the sharp replacement using both readers and explains a sufficient additional alignment hypothesis. This concerns a different optimization from Result 1. The unrestricted upper curve above survives.
