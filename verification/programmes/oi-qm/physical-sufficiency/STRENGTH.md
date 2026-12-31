# A sharpness ceiling for two sequential qubit readers

**Technical assessment for independent evaluation · E · #2092 · #1996 · #1973.** The upper inference in K. Mohan, A. Tavakoli and N. Brunner, [New J. Phys. 21, 083034 (2019)](https://doi.org/10.1088/1367-2630/ab3773), §4 (14), Appendix B (B4) and (B5), fails under the stated common-length assumption. The corresponding [preprint v2](https://arxiv.org/abs/1905.06726v2) has the same problem. Their optimal tradeoff between the two readers' successes and high-side lower inference (13) survive this test. The issue had been identified in [#2089](https://github.com/amaybaum/incompleteness/pull/2089) at `5f4f2856f33b39883ebae7c83616a6425119ca92`. Here we give a fresh analytic check, exact cell calculations, a kernel-checked finite converse and further equality conditions.

## Experiment and verdict

Encode two uniform independent bits into a qubit. Readers B then C each try to report the bit indexed by their own uniform independent question $y,z\in\{0,1\}$. B can use arbitrary binary quantum instruments, forwarding one qubit only. C has no other information about B's query or answer. Allow independent finite shared classical randomness and ordinary private ready auxiliaries. No additional wire, shared entanglement, postselection or correlated initial memory. Denote successes by $W_B,W_C$. Let $W_S,W_X$ be C's conditional successes given matched and different **questions**, so $2W_C=W_S+W_X$.

The first signed effects have form $a_y I+\eta n_y\cdot\sigma$ with each $n_y$ a unit vector. Sharpness is the Bloch length of that observable, **per setting and per seed**. Allow bias $|a_y|\le1-\eta$. Write $q=\sqrt{1-\eta^2}$. The sharp answers are

$$
\boxed{\max W_C=\tfrac12+\tfrac14\sqrt{2-\eta^2}},\qquad
\boxed{\max_{n_0\perp n_1} W_C=\tfrac12+(1+q)/(4\sqrt2)}.
$$

The second expression is (B4). The two differ strictly for every positive strength since $2(1+q^2)-(1+q)^2=(1-q)^2$. Appendix A removes transverse components in passing from (A12) to (A13) at fixed (A10), a **first-score** constraint. Removing those components can change the Bloch lengths. Appendix B uses the resulting optimum as if the lengths themselves had been fixed. Equation (B5) then inverts (B4), yielding (14) in the text. The journal references Appendix C near (13) and (14), while the actual derivation is headed Appendix B. No orthogonality requirement appears in the equal-length definition there.

A simple saturating device uses the same axis $e_0$ twice, with unbiased positive square roots as Kraus operators. Prepare the four vectors $[(-1)^{x_0}e_0+q(-1)^{x_1}e_1]/\sqrt{1+q^2}$ for orthonormal $e_0,e_1$ and read C along $e_z$. The average channel transmits parallel contrast completely and multiplies the transverse one by q. The optimal second success follows by summing the two weighted contrasts. First and second **orthogonal** axes refer to different devices. In this example C's axes are orthogonal.

## Two counterexamples with both scores above 75%

Use $K_{i|y}=\sqrt{(I+i\eta n_y\cdot\sigma)/2}$ for signs $i=\pm1$ and final directions $f_z$.

1. Take $\eta=\sqrt3/2$, square source $[(-1)^{x_0}e_0+(-1)^{x_1}e_1]/\sqrt2$, $n_y=(\sqrt5 e_y+e_{1-y})/\sqrt6$, $f_z=(9e_z+\sqrt5 e_{1-z})/\sqrt{86}$.
2. Take $\eta=2\sqrt2/3$. For orthonormal u,v prepare $u,v,-v,-u$ in bit-string order. Set $n_y=(3u+(-1)^y v)/\sqrt{10}$, $f_z=(7u+(-1)^z3v)/\sqrt{58}$.

| Example | First | Second | (B4) ceiling | Actual length | (B5) upper inference |
|---|---:|---:|---:|---:|---:|
| 1 | 77.95085% | 77.32266% | 76.51650% | 86.60254% | 83.80437% |
| 2 | 79.81424% | 75.38591% | 73.57023% | 94.28090% | 89.99254% |

The exact pairs are $(1/2+\sqrt5/8,1/2+\sqrt{43}/24)$ and $(1/2+2/(3\sqrt5),1/2+\sqrt{58}/30)$. Both C values lie in the reported domain of (14). [cells_exact.py](cells_exact.py) uses real Pauli matrices and the positive square root $(E+\sqrt{\det E}\,I)/\sqrt{\operatorname{Tr} E+2\sqrt{\det E}}$. Every conditional joint probability for signs i,j is evaluated by a matrix trace and independently compared to

$$
\tfrac14[1+i\eta n_y\cdot r+j f_z\cdot(D_y r+i\eta n_y)],\qquad
D_y=qI+(1-q)n_y n_y^T
$$

for input r. Each of the 16 groups of four sums to one for each design. Both examples use one matrix per outcome, no shared seed and no outcome-dependent correction. [Equality.lean](Equality.lean) also gives a **different** single trial violating (B4) with both successes above 75%.

## The entire score and strength region

Write $\beta,\sigma,\xi,\gamma$ for $4W-2$ at B,S,X,C respectively. Let Q be the seed average of the sum of the two squared first lengths. Thus $Q=2\eta^2$ in the common case. Exactly the following simultaneous conditions are needed with finite shared randomness,

$$
\boxed{\beta^2\le Q\le2,\quad \sigma^2\le2,\quad
\beta^2+\xi^2\le2,\quad \sigma^2+\xi^2+Q\le4.}
$$

Even if one allows unequal strengths at fixed Q the same region holds. Sufficiency always uses common lengths. The projection to the two overall scores is

$$
\boxed{\beta^2/2\le\eta^2\le
\min(1,\ 2-\gamma^2-(|\gamma|-\sqrt{2-\beta^2})_+^2)},\qquad
|\beta|\le\sqrt2.
$$

Here $(x)_+=\max(0,x)$. With variable lengths interpret $\eta^2$ as Q/2. At fixed $2\gamma=\sigma+\xi$ minimize $\sigma^2+\xi^2$ by clipping $\xi$ to the nearest allowed value to $\gamma$. The $\sigma$ bound follows in the clipped case by $\beta^2\le Q$. With only C the answer is $\eta^2\le\min(1,2-\gamma^2)$. An empty interval excludes the model. The journal example $(0.7138,0.7826)$ treated as exact permits approximately $[0.60472,0.84981]$. Statistical uncertainty in observations needs separate treatment.

Putting $Q=\beta^2$ maximizes the upper second score at fixed first score and gives $2\gamma\le\sqrt2+\sqrt{2-\beta^2}$, with equality achievable. This recovers the aggregate benchmark. If the observed first score already attains its maximum at the claimed strength, (B4) holds as well.

### Upper proof for arbitrary finite instruments

For a fixed seed let $m_i$ be the input Bloch vector averaged against target sign i. Then $m_0+m_1$ and $m_0-m_1$ are half differences of opposite input pairs. Both lie in the unit ball and may be chosen independently. Decompose both into unit vectors. The scores are linear in the two vectors, and the stated region is convex. It suffices to use $m_i=A_i e_i$ with orthogonal $e_i$, $A_i\ge0$, $\sum A_i^2=1$. Zero terms allow any completion. Write $M_y$ for the linear part of the nonselective channel, $c_y=\eta_y n_y$, and $f_i$ for C's signed effect vector of norm at most one. Scalar biases and channel translations drop from the scores by symmetry.

$$
\beta=\sum_i A_i c_i\cdot e_i,\quad
\sigma=\sum_i A_i f_i\cdot M_i e_i,\quad
\xi=\sum_i A_i f_i\cdot M_{1-i}e_i .
$$

For a first length $\eta_y$, $q_y=\sqrt{1-\eta_y^2}$, define $D_y$ as before with $q_y$. We have $|M_y v|\le|D_y v|$. Factor each outcome into its positive square root followed by a trace-preserving channel on its support using the inverse there. Kraus matrices annihilate the kernel and the residual Kraus squares sum to the support projection. Trace norm contracts on Hermitian inputs by positive and negative parts. For $v\cdot\sigma_{\rm Pauli}$ each filtered output has determinant $-|v|^2\det E_i$ and trace $i c_y\cdot v$ for the indicated sign i. Hence

$$
2|M_y v|\le\sum_{i=\pm1}\sqrt{(1+i a_y)^2|v|^2-
\eta_y^2(|v|^2-(n_y\cdot v)^2)}\le 2|D_y v|.
$$

The last step is concavity in $1+i a_y$, strict when the subtracted constant is positive. For each seed let $u=\sum_i(c_i\cdot e_i)^2$ and $Q_s=\sum_i\eta_i^2$ at that seed. For the seed's scores Cauchy–Schwarz bounds $\beta^2\le u\le Q_s$ and $\sigma^2\le2-Q_s+u$. Orthogonality gives $\xi^2\le2-u$. Eliminate u and average using convexity, with Q the mean of $Q_s$.

### Simultaneous attainment

For common length take $z\in[0,\eta^2]$ with $\beta^2\le2z,\sigma^2\le2(q^2+z),\xi^2\le2(1-z)$. Such z exists by the displayed region. Choose a square code with $A_i=1/\sqrt2$ and $n_i=h e_i+k e_{1-i}$ where $h,k\ge0$, $h^2+k^2=1$ and $\eta^2 h^2=z$. For each first setting, $D_y e_y,D_y e_{1-y}$ have lengths $r=\sqrt{q^2+z},l=\sqrt{1-z}$ and dot product $\eta^2 hk$. Choose final unit vectors with mutual product $\epsilon_S\epsilon_X\eta^2 hk/(rl)$ for requested signs. This is possible since $r^2l^2-\eta^4h^2k^2=q^2$. A proper rotation after each square-root channel maps the pair to $\epsilon_S r f_y,\epsilon_X l f_{1-y}$ by equality of their Gram matrices. Extend in a free third direction to preserve orientation. For a zero length just map the nonzero member. Relabel both first outputs to flip $\beta$ independently. All signed corners follow. Mix at most eight corners to fill the box.

The maximum at fixed strength and first score has
$|2\gamma|_{\max}=u_*+v_*$, with $u_*=v_*=\sqrt{2-\eta^2}$ for $|\beta|\le\eta$, otherwise $u_*=\sqrt{2-2\eta^2+\beta^2}, v_*=\sqrt{2-\beta^2}$. These follow by maximizing the sum on the disk with the crossed-score constraint. The extreme signed S,X components must equal the correspondingly signed pair. Even the two-score projection needs no shared mixture. Above the threshold use the positive corner $2z=\beta^2$ with first sign chosen as required. Below it use the common-axis maximizing family in the next section and vary the direction between opposite bisectors to sweep the first score across the plateau by continuity. At strength one assign any axis to an unused meter when its transferred direction vanishes. Scale both final effects' vector contrasts together to interpolate between extremes.

The formal equivalence and finite score classifications are in [SharpnessIff.lean](SharpnessIff.lean) and [Equality.lean](Equality.lean), with [exact scope](VERIFY.md#e--full-strength-converse). The following operator-level arguments are separate paper proofs.

## Which mechanisms reach the second maximum?

First consider $0<\eta<1$ and a positive maximum. Every positive-weight seed must itself be optimal.

* The two first axes agree as unoriented lines, say n. The coding plane contains n. Both instruments are unbiased square-root instruments followed by the **same** unitary channel, up to Kraus representation. Write O for its Bloch rotation, $D=q I+(1-q)nn^T$, $F=\sqrt{1+q^2}$.
* For an orthonormal frame $e_0,e_1$ in that plane, use $A_i=|D e_i|/F$, the four pure states $\sum_i(-1)^{x_i} A_i e_i$ and final projective axes $O D e_i/|D e_i|$. These choices suffice. The first outcome signs may be chosen independently.

**Necessity.** Every unit-pair component of the earlier reduction has to achieve the maximum. Equality forces $\sigma=\xi=F$, $u=\eta^2$, and both Cauchy–Schwarz steps tight with strictly positive source weights (all lengths are at least q). Equality on crossed projections puts both first axes in the coding plane. For each i, $M_0 e_i=M_1 e_i=F A_i f_i$ and $|f_i|=1$. Both positive forms $D_y^2-M_y^T M_y$ vanish on the frame and therefore on its span. The $D_y^2$ agree on that plane. Thus their parallel axes coincide as lines. On the common axis opposite pure input states must reach opposite pure outputs since $|M_y n|=1$. In their input and output bases every branch Kraus matrix is diagonal. Equality on a transverse direction forces zero bias by the strict concavity argument.

For each outcome the lists of the two diagonal entries have squared norms $(1\pm\eta)/2$ in some order. The total coherence multiplier is the sum of their inner products. Its modulus is at most q by Cauchy–Schwarz and triangle inequality. Equality on the transverse vector requires proportional lists per outcome and a common relative phase across outcomes. These give precisely the asserted branch maps. Agreement of the two rotations on two independent images fixes the same rotation. Finally the maximizing half-differences of the original pairs are unique unit vectors. Their linear objectives point along $(M_0+M_1)^T(f_0\pm f_1)$, both nonzero since the final axes are independent and the common map invertible. This removes the temporary unit-pair decomposition and forces the original pure antipodal code.

**Endpoints.** At zero strength equality requires a shared unitary carrying the two orthogonal directions to an arbitrary rotated orthogonal pair, with equal source weights. Diameter saturation and the preceding diagonal argument with unit coherence give branches proportional to that unitary with arbitrary probabilities that are constant across input preparations (they may depend on the setting and the shared seed). At strength one, write $M_y=v_y n_y^T$ where $v_y$ is half the difference of the two prepared Bloch vectors. By Cauchy–Schwarz on each unit-pair component, $\gamma\le\|(M_0+M_1)/2\|_{\rm F}\le1$. Equality requires identical unit-Frobenius maps $v n^T$, giving opposite pure outputs. On the original source exactly $|n\cdot m_0|+|n\cdot m_1|=1$ is needed with the two final meters aligned to v with corresponding signs whenever their coefficients are nonzero. The absolute sum is bounded by one by the two ball constraints. A zero term permits an unused query. Lower endpoints follow by final relabeling.

## Exact angle test for recovering the published ceiling

Let $h=|n_0\cdot n_1|$ and k the absolute overlap of C's two projective axes. With no fixed first score, the sharp value is

$$
2\gamma_{\max}^2=2-\eta^2+
\max_{k\le r\le1}\{\eta^2 h r+2q\sqrt{1-r^2}\}.
$$

This also bounds arbitrary final effects along the prescribed lines. Each can be given its best sign and full length to maximize the objective. With C unrestricted take k=0. The last term becomes $\sqrt{\eta^4h^2+4q^2}$. Thus **among constraints on the first axes alone**, orthogonality per seed is necessary and sufficient for a universal (B4) at positive common strength, with no fixed first score and all other choices free. Any allowed nonorthogonal pair admits a violating strategy. An actual nonorthogonal device need not violate. Opposite signs in different seeds can hide line overlap in a signed average.

With trusted line geometry on both readers there is a weaker joint condition. At $\eta>0$ the exact guarantee is

$$
\boxed{\eta^2 h\le\frac{2q k}{1+\sqrt{1-k^2}}.}
$$

Indeed for all positive r in the allowed range the requirement is $\eta^2 h\le 2q r/(1+\sqrt{1-r^2})$. The right side increases with r, with limit zero at zero. This also treats $q=0$. A bound above on h and below on k therefore gives a test from two line calibrations. It presumes these calibrations apply to the devices actually used, including each allowed shared seed.

**Proof of the angle formula.** Use the unit-pair reduction with $A_0^2+A_1^2=1$, and write $M_y=R_y D_y$ for a contraction by defining it on the range and extending by zero. The objective $2\gamma$ is at most the sum of the nuclear norms $L_y$ of $\sum_i A_i f_i (D_y e_i)^T$. Each bound is attainable by a proper rotation after the square roots. Match right and left singular vectors and extend orientation in the unused dimension. Both matrices have rank at most two.

Write $X_{yi}=n_y\cdot e_i$ and $C=f_0\cdot f_1$. Squaring the nuclear norm gives squared Frobenius norm plus twice the product of the first two singular values. That product equals $A_0A_1$ times the two parallelogram areas of the f pair and the D-transformed frame (take the two-dimensional determinant on their spans). Hence

$$
L_y^2=q^2+\eta^2\left|\sum_i A_i X_{yi}f_i\right|^2
+2q A_0 A_1\sqrt{1-C^2}\sqrt{q^2+\eta^2\sum_i X_{yi}^2}.
$$

Replace the last square root by one. The resulting upper bound on $L_y$ is convex in X, being the length of a linear image with a constant coordinate appended. Projecting the code frame onto a plane containing the first axes gives a two-dimensional contraction. Each contraction is a convex combination of orthogonal matrices by averaging signs of its singular values in singular coordinates. Since X depends linearly on this contraction, an orthogonal choice reaches at least the upper estimate for the original frame. There the dropped factor equals one.

In that plane form the symmetric matrix H with diagonal $A_i^2$ and off-diagonal $A_0 A_1 C$. Its eigenvalues are $(1\pm r)/2$ for $r^2=1-4A_0^2A_1^2(1-C^2)$. The whole interval $[k,1]$ is possible, and the frame can orient the principal axis freely. Now $L_y^2=q^2+\eta^2 n_y^T H n_y+q\sqrt{1-r^2}$. The average quadratic form is at most $(1+hr)/2$ by the eigenvalues of the mean of the two axis projectors. Align H with the line bisector after choosing nonnegative overlap. This attains equality with both $L_y$ equal. The mean-square bound on their mean is thus tight, proving the formula, including parallel and singular limits.

## What was checked against the literature?

The journal and preprint were inspected directly, including the constraint change and the definition of strength. A Crossref DOI and topical search and a Semantic Scholar citing-paper query returned no identified formal correction in the records examined. The latter returned 97 entries. This is a limited search and cannot certify absence or priority. The DOI record, search metadata and consulted PDF hashes are in the private evidence. We examined relevant sections of these further preprints.

* [2001.04768, Eq. (3)](https://arxiv.org/abs/2001.04768) uses the same upper inference for common length. Applying it on length alone faces the same issue. Extra device geometry can independently justify the formula. No laboratory data were refitted here. [2001.04885](https://arxiv.org/abs/2001.04885) tests the sequential tradeoff, a distinct question.
* [2309.16190, Eq. (38), Appendix C and Fig. 7](https://arxiv.org/abs/2309.16190) considers unsharpness, memory and numerical optimization with specified measurement operators. It is especially relevant prior work on fixed first success. Its chosen positive-square-root family and environmental process comparisons differ from an analytic region for all instruments. Neither direction of the memory certification experiment was retested.
* [2212.14207](https://arxiv.org/abs/2212.14207), [2605.16093](https://arxiv.org/abs/2605.16093), [2606.23647](https://arxiv.org/abs/2606.23647) and [2608.06726](https://arxiv.org/abs/2608.06726) concern related robustness, sequential resources or instrument incompatibility. In particular the last permits a further setting link and entanglement. No conclusion about those distinct models follows by inserting their scores into this interval.

This assessment concerns exact expectations with trusted resource restrictions. For a confidence set on the scores propagate the **whole** set through the region and project to the allowed strengths. Reused environments can invalidate iid error bars. No novelty, retraction, premise or priority decision is made.
