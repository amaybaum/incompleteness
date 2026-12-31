# Which measurement strengths explain two readers' data?

**C · #2088 and #1996 · independent derivations, Lean upper bounds.** Goal link to #1973 M2. Same trial contract, signed answers and scaled scores as [READERS](READERS.md). The first measurement's **sharpness** is the length of the Bloch vector of its signed observable. Its projection onto the encoded bit can be much smaller. It is important to distinguish those parameters in noisy data.

## 1. A specific correction to the benchmark

In [Mohan, Tavakoli and Brunner, journal §4 and Appendix B](https://doi.org/10.1088/1367-2630/ab3773) and [arXiv v2 §IV and Appendix B](https://arxiv.org/abs/1905.06726v2) let the two first observables have common length $\eta$. With $q=\sqrt{1-\eta^2}$, (B4) asserts

$$
 W_C\le\tfrac12+(1+q)/(4\sqrt2).
$$

**This fails at equal length alone.** Use orthonormal Bloch directions $e_0,e_1$, square source $R_x=\sum_i(-1)^{x_i}e_i/\sqrt2$, $\eta=\sqrt3/2$, and

$$
 n_y=(\sqrt5 e_y+e_{1-y})/\sqrt6,\quad
 K_{s|y}=\sqrt{(I+s\eta\,n_y\cdot\sigma)/2},\quad
 f_z=(9e_z+\sqrt5 e_{1-z})/\sqrt{86}.
$$

The second reader measures along $f_z$. Direct summation of the two Kraus terms gives the nonselective matrix $D_y=qI+(1-q)n_y n_y^T$. On $e_z$, the mean of these matrices gives $(9e_z+\sqrt5 e_{1-z})/12$. Hence

$$
 W_B=\tfrac12+\sqrt5/8,\qquad
 W_C=\tfrac12+\sqrt{43}/24\approx0.773227
 >0.765166> \tfrac12+3/(8\sqrt2).
$$

A second independent example uses $\eta=2\sqrt2/3$, $R_{00}=-R_{11}=u,\ R_{01}=-R_{10}=v$ with orthonormal $u,v$, the same instrument prescription, $n_y=(3u+(-1)^y v)/\sqrt{10}$, $f_z=(7u+(-1)^z3v)/\sqrt{58}$. The averaged factors on $u,v$ are $14/15,2/5$. Thus $W_B=1/2+2/(3\sqrt5)$ and $W_C=1/2+\sqrt{58}/30$ against the lower cap $1/2+\sqrt2/6$ in (B4).

Both first scores and both second scores exceed $3/4$. Both second scores lie inside the announced range for (14). Inverting (B4) gives (B5) and (14), which therefore also fail. Both examples use one positive square root per answer. There is no postselection, bias, additional communication or shared environment. Neither uses shared randomness.

The problem is the change of constraint. Removing transverse components to optimize at fixed first success can reduce the measurement length. The sharpness in the strategy attaining the maximum second score at that first score is the **least sufficient** length. Suboptimal devices need not have it. The fixed-first-score result and the high-side lower bound (13) survive this audit.

## 2. Exact data region

At each seed let $c_y$ be the first signed observable vector. Put $Q=\mathbb E_{\rm seed}\sum_y\|c_y\|^2$. In particular $Q=2\eta^2$ at common sharpness. Each score is scaled as $4(W-1/2)$, with $S$ for repeated questions, $X$ for crossed questions and $C=(S+X)/2$. The complete region with finite independent shared randomness is

$$
 \boxed{ B^2\le Q\le2,\qquad S^2\le2,\qquad B^2+X^2\le2,\qquad
 S^2+X^2+Q\le4 .}
$$

Every point is possible even with **one common length** $\sqrt{Q/2}$ at every seed and question. Consequently, when lengths vary the exact inference concerns the mean square. Neither a smallest nor largest individual strength is being measured by that quantity. The [Lean proof](Strength.lean) bounds the region for the finite matrix experiment. The following attainment proof is analytical.

**Which randomness is being conditioned on?** Fix the designated common seed before computing the lengths. For example randomly invert the sign of a sharp first measurement using a fair bit. If the bit is conditioned on as part of the seed, each length is one. If it is a private local coin, both answer maps are half the same dephasing channel and the signed lengths vanish. Ignoring that bit can give the same full answer table in both experiments. $Q$ indexes compatible implementations.

**Some triples genuinely require shared randomness.** At $Q=2$ mix the aligned sharp optimum and its first-label reversal with weights $3/4,1/4$. Then $S=\sqrt2$, $X=0$, $B=1/\sqrt2$. For a single fixed strategy maximal $S$ forces square bit contrasts $e_y/\sqrt2$ with unit matched transfer on each by the equality argument in [READERS §4](READERS.md). The transverse bound below forces $c_y$ parallel to $e_y$. Both lengths are one, so $B$ can only be $-\sqrt2,0,\sqrt2$. This differs from the two-score projection in §3.

### Upper proof

Any pair of jointly readable signed observables with Bloch vectors $c,d$ comes from four effects $(p_{st},t_{st})$ with $\|t_{st}\|\le p_{st}$ and $\sum p_{st}=1$. Use the pullback for B and the second answer. For a unit vector $e$, put $w=c-(c\cdot e)e,\ z=d\cdot e$. Then

$$
 \|w\|^2+z^2=\sum_{s,t}t_{st}\cdot(sw+tz e)
 \le\sqrt{\|w\|^2+z^2}.
$$

Here the index $t$ is a sign. Thus $z^2\le1-\|c\|^2+(c\cdot e)^2$. This holds also with arbitrary bias and multiple Kraus terms. With final direction chosen to maximize the signal it gives the same bound on $\|T_y e\|^2$ for the nonselective Bloch linear part $T_y$.

At a fixed seed, raw opposite source differences divided by two lie in the unit ball. The scores depend linearly on these two differences. Decompose each independently into unit directions by convex mixing. For each pair the bit contrasts $m_i=\sum_x(-1)^{x_i}R_x/4$ are then $a_i e_i$ for orthogonal unit directions with $\sum a_i^2=1$ by the parallelogram identity. Complete a missing direction freely. Let $u=\sum_y(c_y\cdot e_y)^2$. Cauchy–Schwarz on the two questions gives

$$
 B^2\le u,\qquad S^2\le2-Q+u,\qquad X^2\le2-u .
$$

Here $Q$ is the single-seed value. For the crossed inequality use $(c_y\cdot e_{1-y})^2\le\|c_y\|^2-(c_y\cdot e_y)^2$. Since $u\le Q$, the region follows by convexity over both mixtures. No claim about pure optimal sources subject to multiple fixed scores is needed.

### Attainment with common meters

Choose $u=\min(Q,2-X^2)$, $p=\sqrt{u/2},\ r=\sqrt{(Q-u)/2}$, $c_y=p e_y+r e_{1-y}$ and the square source. Use the positive square roots of the effects followed by a rotation depending on $y$. Before rotation let $D_y$ be as in §1 with $n_y=c_y/\eta$ (identity channel if $\eta=0$). The pair $D_y e_y,D_y e_{1-y}$ has lengths $a=\sqrt{1-r^2}, b=\sqrt{1-p^2}$ and dot product $pr$ for both questions since $D_y^2=q^2 I+c_y c_y^T$.

For any signs $s,t$ choose two unit meter directions satisfying $f_0\cdot f_1=st\,pr/(ab)$ if $ab>0$. This is possible by the Gram inequality. Rotate the above pair to $sa f_y,tb f_{1-y}$. The Gram matrices agree, and the isometry on the span extends to a proper three-dimensional rotation, hence a qubit unitary. Even parallel vectors work. With a zero length choose both directions freely and rotate the one surviving vector. This one common pair of meters gives $B=\sqrt u,\ S=s\sqrt{2-Q+u},\ X=t\sqrt{2-u}$. Interchanging B's labels changes just the first sign. The eight corners enclose the desired point. Independently mixing those signs realizes it at unchanged length.

## 3. Sharp inference with fewer reported numbers

At common sharpness and $|B|\le\sqrt2\eta$,

$$
 |C|\le
 \begin{cases}
 \sqrt{2-\eta^2},& |B|\le\eta,\\
 (\sqrt{2-2\eta^2+B^2}+\sqrt{2-B^2})/2,& |B|\ge\eta .
 \end{cases}
$$

Indeed maximize the sum first on the $S,X$ disk and then with $X\le\sqrt{2-B^2}$. Equivalently for $|B|\le\sqrt2$ the exact interval is

$$
 B^2/2\le\eta^2\le\min\{1,2-C^2-(|C|-\sqrt{2-B^2})_+^2\}.
$$

Minimizing $S^2+X^2$ clips $X$ to the allowed value nearest $C$. The resulting $S^2\le2$ follows from $Q\ge B^2$ in the clipped case. An empty interval excludes the model. With just $C$ the sharp high-side ceiling is $W_C\le1/2+\sqrt{2-\eta^2}/4$. For the journal article's reported example with both successes $(0.7138,0.7826)$ treated as exact, the allowed common strength is approximately $[0.60472,0.84981]$. Additional noise hypotheses could narrow it.

**No shared seed is needed for the pair bounds.** Above $|B|=\eta$ take $u=B^2$ and positive signs in §2 with the required first label convention. Below it choose both first axes equal to $n$. Rotate an orthonormal pair $e_i$ in a plane containing $n$, set $m_i=\|D e_i\|e_i/\sqrt{1+q^2}$ with $D=qI+(1-q)nn^T$, prepare $R_x=\sum_i(-1)^{x_i}m_i$, and measure along $De_i$ when nonzero. The source vectors have unit norm. The second score stays $\sqrt{1+q^2}$ while the continuous $B=\eta n\cdot(m_0+m_1)$ runs between $-\eta$ and $\eta$ at opposite bisectors. A zero-length direction allows any meter. Scale both final observables by any common real factor in $[-1,1]$ to realize smaller signed second scores.

### What extra assumption recovers (B4)?

Orthogonal first axes at every seed suffice. Here is a proof for arbitrary output rotations and noise. Set $N=\sum_z f_z m_z^T$ with $\|f_z\|\le1$ the final signed observable vectors. Use the same source reduction. Then $N$ has rank at most two and squared Frobenius norm at most one. Section 2 gives $T_y=L_yD_y$ for a contraction $L_y$ by defining it first on the range. Therefore $2C=\sum_y\mathrm{tr}(N^T T_y)\le\sum_y\|ND_y\|_*$ by nuclear norm duality and symmetry of $D_y$.

The two largest singular values of $ND_y$ have squared sum at most $q^2+\eta^2\|Nn_y\|^2$ and product at most $q/2$. The latter follows by submultiplicativity on the second exterior power, since the top pair of $N$ has product at most $1/2$, that of $D_y$ at most $q$. Thus $\sum_y\|ND_y\|_*^2\le2q^2+\eta^2+2q=(1+q)^2$ by orthogonality. Cauchy–Schwarz gives $C\le(1+q)/\sqrt2$, attainable with the aligned square. The equal-length assumption in the cited noisy inference does not impose this geometry.

These comparisons concern the indicated primary versions. See [READERS §6](READERS.md) for PDF identifiers and [VERIFY](VERIFY.md) for numerical and formal scope. No historical priority or experimental refutation is claimed.

## 4. How much alignment information is needed?

There is an exact interpolation between the two second-score ceilings. Suppose the absolute inner product of the first axes is at most $h\in[0,1]$ at each seed. Write $c_y=\eta_y n_y$ with $\eta_y=\|c_y\|$ and choose any compatible unit direction at length zero. For $x=Q/2$ the sharp bound **without prescribing B** is

$$
 2 C^2\le 2-x+\sqrt{4(1-x)+x^2h^2}.
$$

This permits unequal lengths. At $h=0$ the bound reduces to (B4) for equal sharpness. At $h=1$ it gives the strength-only ceiling of §3. For any positive common length, every relaxation to $h>0$ admits a strategy above (B4). This is a claim about the best possible universal bound over the specified devices. One device can still obey (B4) by a large margin with nonorthogonal axes.

**Proof.** Use a single seed, initially writing $x=(\eta_0^2+\eta_1^2)/2$. Put $a=(\eta_0^2-\eta_1^2)/2$, $q_y=\sqrt{1-\eta_y^2}$, and take $N$ as in §3. For the two largest eigenvalues $\mu_1,\mu_2$ of $M=N^T N$ write $t=\mu_1+\mu_2\le1$, $\delta=\mu_1-\mu_2\ge0$. The top two eigenvalues of $\sum_y c_y c_y^T$ are $x\pm R$ with $R^2=a^2+\eta_0^2\eta_1^2(n_0\cdot n_1)^2$ by its two-by-two Gram matrix. Thus its trace pairing with $M$ is at most $xt+\delta R$ by ordering the eigenvalues. Equivalently split $M$ into $\mu_2$ times its top plane projection and $\delta$ times its leading ray.

Use the product bound $q_y\sqrt{\mu_1\mu_2}$ on the two largest singular values of $ND_y$. Since $D_y^2=q_y^2 I+c_y c_y^T$, their squared sum is $q_y^2 t+\|Nc_y\|^2$. Thus

$$
 2C^2\le\sum_y\|ND_y\|_*^2
 \le(2-x)t+\delta R+(q_0+q_1)\sqrt{t^2-\delta^2}
 \le2-x+\sqrt{R^2+(q_0+q_1)^2}.
$$

Now $a^2\le(q_0-q_1)^2$ since $2a=q_1^2-q_0^2$, and $(q_0+q_1)^2=4(1-x)-(q_0-q_1)^2$. Also $\eta_0^2\eta_1^2\le x^2$. This proves the single-seed inequality. The radical in the claim is concave in $x$ by differentiation (second derivative has the sign of $h^2-1$), with endpoints by continuity. Jensen on both sides gives the same inequality at mean $x$.

**Equality.** Use equal lengths $\sqrt x$, $q=\sqrt{1-x}$, and orthonormal $u,v$ with

$$
 n_y=\sqrt{(1+h)/2}\,u+(-1)^y\sqrt{(1-h)/2}\,v,
 \qquad
 \delta=xh/\sqrt{x^2h^2+4q^2}.
$$

Use $\delta=0$ for a zero denominator. Choose $m_0=\sqrt{(1+\delta)/2}\,u,\ m_1=\sqrt{(1-\delta)/2}\,v$. Their signed sums give the four source vectors. The final meter axes are $u,v$. Now $M$ has the ordered eigenaxes of the preceding trace comparison. After each square-root instrument choose an output rotation maximizing its nuclear norm pairing, using a null direction in a singular-value decomposition to select determinant $+1$. The plane contains both axes, so both product bounds are equalities. Reflection through $u$ exchanges the two directions in this plane and commutes with $N$, so the two nuclear norms agree. The chosen $\delta$ saturates the last Cauchy–Schwarz bound, including the degenerate zero case. Thus a single strategy with no shared seed attains the ceiling.

### With the first score specified as well

At fixed $x$ and an **upper limit** $h$ on absolute overlap at each seed, intersect the pair region of §3 (at $\eta=\sqrt x$) with the ceiling of §4. This is exact. Even this pair needs no shared seed. Here is a simultaneous construction.

Choose actual overlap $t\le h$ and write $A(t)=\sqrt{(2-x+\sqrt{4(1-x)+x^2t^2})/2}$. Take the §4 axes with $h$ replaced by $t$, components $l=\sqrt{(1+t)/2},\ r=\sqrt{(1-t)/2}$. In the $u,v$ plane, the positive square-root instruments' matrices have diagonal $a=q+(1-q)l^2,\ d=q+(1-q)r^2$ and opposite off-diagonals $\pm b$ with $b=(1-q)lr$. Follow them by planar rotations $-\alpha,+\alpha$ respectively. Their mean $M$ in this plane is diagonal with entries $a\cos\alpha+b\sin\alpha,\ d\cos\alpha-b\sin\alpha$. Its squared Frobenius norm is the quadratic form on $(\cos\alpha,\sin\alpha)$ of

$$
 \begin{pmatrix}
 a^2+d^2 & b(a-d)\\
 b(a-d)& 2b^2
 \end{pmatrix}.
$$

Trace $2-x$ and determinant $(a+d)^2 b^2=x^2(1-t^2)/4$ give largest eigenvalue $A(t)^2$. Use a corresponding unit eigenvector. For any orthonormal pair $e_z$ in the plane let $m_z=\|Me_z\| e_z/A(t)$, use their signed sums as preparations and measure along $Me_z$ whenever nonzero. The preparation norms are one and $C=A(t)$. At $e_0=(u+v)/\sqrt2,\ e_1=(u-v)/\sqrt2$ the two lengths are equal and $B=\sqrt x(l+r)$. Rotate this pair continuously through a half turn to cover the interval between this value and its negative. Scale the two final observables together for every smaller signed second score.

Hence at this $t$ the whole rectangle $B^2\le x(1+\sqrt{1-t^2})$, $|C|\le A(t)$ is attainable. For $x>0$ and $B^2\le2x$ choose $t=\min\{h,\sqrt{1-[(B^2/x-1)_+]^2}\}$. The first inequality then holds, and substitution gives the smaller of the two upper bounds. At $x=0$ only $B=0$ is possible and either construction applies. This proves the intersection claim. It uses a per-seed angle constraint, independent of any calibration of the reported scores.
