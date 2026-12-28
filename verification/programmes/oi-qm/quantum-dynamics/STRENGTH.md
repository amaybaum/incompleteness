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
