# A common interval for future records and the instrument-error bound

At preparation trace radius $1/4$ and zero record tolerance, the least common-interface instrument radius for $W_1$ obeys
$$
\boxed{\quad 0.67<r_*\le U,\qquad U=0.6885398769\ldots\quad}.
$$
The upper endpoint is the full unhalved diamond cost of the previously constructed menu. The new lower bound covers all admitted orientations, preparation offsets, read instruments, classical updates and Hadamard channels. Feasibility at the specified interior point $17/25=0.68$ remains open. The interval argument eliminates the classical update matrices as independent unknowns. The quantitative improvement comes from a stronger test of the calibrated quantum maps. [Accepted plan](./01-COMPOSITION-FOLLOW-UP.md) · [Exact upper endpoint and previous bound](https://github.com/amaybaum/incompleteness/blob/e36e7eb954de5446f1cd91e24bc3fbe4608eeec8/verification/programmes/oi-qm/reconstruction/entangled-input-and-charge-calibration-914-20261204/01-ENTANGLED-INPUT-RESULT.md#L3)

## One interval for all future records

Spee, Budroni and Gühne compare the continuations of different histories over their common remaining horizon. Here histories may give distinct mixtures of two latent states. Use both first-read settings after the same prefix and retain the branch mass through the option to stop. The actual experiment allows both reads after a single read or the active Hadamard, repeated and crossed reads, and the omitted-middle control. [Definition of $W_1$](https://github.com/amaybaum/incompleteness/blob/f6ffd117a385818427485d72ba74c5ac2eef906d/verification/programmes/oi-qm/approximation/finite-precision-equivalence-914-20261202/PLAN.md#L176) · [Spee et al., Eq. 5](https://arxiv.org/pdf/2004.14854#page=4) · [Budroni et al., classical outcome matrices](https://arxiv.org/pdf/1902.06517#page=7)

**Necessity.** For a Hermitian qubit operator $\tau$, put $s=\operatorname{tr}\tau$ and $v(\tau)=\operatorname{tr}(\sigma\tau)$. Below $1/\sqrt2$ the two first-read effects have independent Bloch vectors and the preparation half-differences span at least two dimensions. The earlier common-plane proof gives a unit normal $e$, an offset $c\ge0$ and a unit $d\perp e$ invisible to both effects. The four preparations affinely span the normalized plane in
$$
S=\{\tau:e\cdot v(\tau)=c\operatorname{tr}\tau\},\qquad
D=\operatorname{span}(d\cdot\sigma).
$$
Every read branch preserves $S$ and $D$. The same necessity applies to the *actual* Hadamard channel. The linear dependence of the three classical rows for mass and the two plus outcomes holds after the Hadamard prefix, giving the plane equation on its outputs. Express $d\cdot\sigma$ as a real linear combination of preparations. The corresponding classical combination has zero mass and zero expectation for a varying first-read plus row, which together make the two-vector zero. Its image under the fixed classical Hadamard is zero. Matching mass and the two possible next reads therefore forces the quantum image of $d\cdot\sigma$ to lie in $D$. This argument uses shared continuations already admitted at length two. [Independence and common-plane proof](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L11)

**Sufficiency.** Suppose the calibrated preparations lie in $S$. Each read branch and the actual Hadamard preserve $S$ and $D$. Each branch is completely positive, each read sum preserves trace, and the Hadamard channel is completely positive and trace-preserving. Choose a unit $w$ perpendicular to $e,d$ and put $k=\sqrt{1-c^2}>0$. For $\rho(r)=(I+r\cdot\sigma)/2$, take
$$
\rho_\pm=\rho(ce\pm kw),\qquad
F_\pm(\tau)=\tfrac12\bigl(s\pm w\cdot v(\tau)/k\bigr).
$$
The preparations span a plane, hence $c<1$. For positive $\tau\in S$, the Bloch ball gives $|w\cdot v(\tau)|\le ks$, and both $F$ entries are nonnegative. The difference $\tau-F_+(\tau)\rho_+-F_-(\tau)\rho_-$ belongs to $D$. For each operation branch $B$, the two columns $F(B\rho_+)$ and $F(B\rho_-)$ therefore define a nonnegative matrix $T_B$ with $F(B\tau)=T_B F(\tau)$. The two flags sum to a column-stochastic read, and the Hadamard matrix is column-stochastic. The four $F(\rho_i)$ give the preparations. Induction gives every prefix mass, including empty branches. It gives exact agreement for adaptive leaves, stops, omissions and randomized policies by conditioning on the independent policy seed. The fixed maps extend the record identity to further repetitions as a mathematical consequence of this model.

For a varying anchor effect $E$, orient $w$ so $a=\operatorname{tr}(E\rho_-)<b=\operatorname{tr}(E\rho_+)$. On normalized plane states $x=\operatorname{tr}(E\tau)$ is affine in $w\cdot v(\tau)$. At either endpoint let $m_B$ be the output mass and $n_B$ its unnormalized anchor-plus expectation. Positivity in $S$ gives $a m_B\le n_B\le b m_B$, including $m_B=0$. The same two endpoints work for every operation. They are valid qubit states in the calibration domain of the channels. The experiment still uses the original four labelled preparations. Thus the planned common-interval inequalities are automatic for quantum maps meeting the two invariant-subspace conditions. For a fixed orientation the preparation-existence test can also be made exact. For each nominal opposite pair $\pm n$, put $g=|n\cdot e|$. The largest squared distance from the pair to the plane disk is
$$
(c+g)^2+\bigl(\sqrt{1-g^2}-k\bigr)_+^2.
$$
This follows by perpendicular projection followed by projection onto the disk rim if necessary. The preparation criterion is that each such value be at most $1/4$ in squared Bloch distance.

## A certified lower bound of 0.67

Assume a menu has instrument cost $t\le 67/100$. In the notation of the preceding calibration proof there is a nominal read axis with $g=|n\cdot e|$, $h=|n\cdot d|$, $g^2+h^2\ge1/2$, $g+c\le1/2$ and $h\le t$. Thus $1/2\le h\le0.67$, $g\ge g_0=\sqrt{1/2-h^2}$, and $c\le C=1/2-g_0$. Write $p=\sqrt{1/2+h^2}$. Choose the label of the read axis so $e\cdot n=g$, then orient $d$ so $d\cdot n=h$. The actual plus probability on the two calibration inputs $ce\pm kd$ is $(1+b_0)/2$. For nonnegative $\ell,v$ with $\ell^2+v^2=1$, define
$$
W=1+\ell g+v\sqrt{1-g^2},\quad Q=1+vk,\quad
L=(1+h)(1+\ell g_0+vp)-(1+v).
$$
We use the earlier signed-input inequalities (1) and (2). For the weight pairs used below, $W\le2$, $Wg\le1$, $W(1+kh)-Q\ge L-(1-k)(2h-v)$, and $L$ and $L-0.52 C^2$ are concave on the named intervals. For these weights $W$ increases with $g$ over this range. Writing $w_0=1+\ell g_0+vp$ gives $w_0'=h(-\ell/g_0+v/p)<0$ and $w_0''=(-\ell/g_0^3+v/p^3)/2<0$. The parameter $C$ is nonnegative and convex. Every finite decimal used as an inequality bound below is a rational number. [Signed-input and filtered-reference inequalities](https://github.com/amaybaum/incompleteness/blob/e36e7eb954de5446f1cd91e24bc3fbe4608eeec8/verification/programmes/oi-qm/reconstruction/entangled-input-and-charge-calibration-914-20261204/01-ENTANGLED-INPUT-RESULT.md#L23)

**Small $h$.** On $[1/2,5/9]$ use the preceding proof's normalized plane-dependent entangled input and its simultaneous spin flip on the minus flag. The pooled nominal and actual states $A,B$ have unit trace and $t\ge\|A-B\|_1$. In the product basis of output $e$ and reference $d^{\mathsf T}$, $B$ has diagonal $(1+\eta,1+\eta,1-\eta,1-\eta)/4$ with $\eta=cb_0$. The nominal state contains the positive term $a_0P$, where $a_0=(1+k)/2$ and $P$ is the ideal plus product projector. After phase alignment test $y=(16,2,3,0)^\top$. Its unequal middle coefficients account for the two different product amplitudes as $g$ and $h$ separate. Positivity and the diagonal give
$$
y^\dagger B y\le (18\sqrt{1+\eta}+3\sqrt{1-\eta})^2/4
\le (441+315\eta)/4.
$$
With
$$
G(g,h)=\tfrac12\left[16\sqrt{(1+g)(1+h)}+
2\sqrt{(1+g)(1-h)}+3\sqrt{(1-g)(1+h)}\right],
$$
one has $y^\dagger A y\ge a_0G^2$. Testing the traceless difference against the projector onto $y$, of squared vector norm $269$, gives
$$
(269/2)t\ge a_0G^2-441/4-(315/4)\eta .
$$
The sum of geometric means $G$ is jointly concave and increases in $g$ here since $16>3\sqrt3$. Thus $G(g,h)\ge G(g_0(h),h)$, whose minimum is at an endpoint by concavity. Its value at $1/2$ is $12+5\sqrt3/4>14.165$. At $5/9$ one has $0.43744<\sqrt{31/162}<0.43745$, and the three square roots in order exceed $1.49533,0.79928,0.93545$ by squaring. This again gives $G>14.165$.

With $(\ell,v)=(\sqrt3/2,1/2)$ the signed part of the earlier inequality (1) yields
$$
 b_0\le\frac{1.34-L+(1-k)(2h-0.5)+c(1-\ell)}{1+0.5 k-\ell c}.
$$
Endpoint substitution and concavity give $L>1.299$ through $h=0.54$ and $L>1.333$ from there through $5/9$. For the intermediate endpoint $g_0(0.54)>0.45650$ and $p(0.54)>0.88971$. Through $0.54$ one has $c<0.044$, $k>0.999$, hence $b_0<(0.041+0.001\cdot0.58+0.044\cdot0.134)/1.46<0.033$. In the second interval $c<0.063$, $k>0.998$, hence $b_0<(0.007+0.002(10/9-0.5)+0.063\cdot0.134)/1.44<0.012$. In the two intervals respectively,
$$
\begin{aligned}
a_0G^2-(315/4)\eta
 &>0.9995(14.165)^2-78.75(0.044)(0.033)>200.4325,\\
a_0G^2-(315/4)\eta
 &>0.999(14.165)^2-78.75(0.063)(0.012)>200.3870 .
\end{aligned}
$$
Both exceed $441/4+(269/2)(0.67)=200.365$.

**Larger $h$.** Here $k>0.96$ throughout. The earlier inequality (2) gives
$$
2t\ge L-\left[(2h-v)/(1+k)+\ell(1-\ell)\right]c^2.
$$
On $[5/9,0.61]$ take $(\ell,v)=(\sqrt3/2,0.5)$ and on $[0.61,0.67]$ take $(0.6,0.8)$. The coefficient of $c^2$ is below $0.72/1.96+0.12$ and $0.54/1.96+0.24$, respectively, both below $0.52$. The minimum of $L-0.52 C^2$ on each interval is attained at an endpoint. The listed lower bounds follow by insertion with $\sqrt3/2>0.86602$. The lower bounds for $g_0,p$ follow by squaring.

| $h$ | $(\ell,v)$ | Lower bounds for $(g_0,p)$ | $L-0.52 C^2$ exceeds |
| --- | --- | --- | --- |
| $5/9$ | $(\sqrt3/2,0.5)$ | $(0.43744,0.89924)$ | $1.342$ |
| $0.61$ | $(\sqrt3/2,0.5)$ | $(0.35763,0.93386)$ | $1.349$ |
| $0.61$ | $(0.6,0.8)$ | $(0.35763,0.93386)$ | $1.347$ |
| $0.67$ | $(0.6,0.8)$ | $(0.22605,0.97411)$ | $1.358$ |

All four exceed $1.34$. This exhausts the geometries and contradicts $t\le0.67$. The minimum is attained because the calibrated fixed-size menus form a compact set and the record equalities are closed. Hence $r_*>0.67$. [Attainment](https://github.com/amaybaum/incompleteness/blob/31c96ead37e5df5b7854ebc7032a4b5c2aa2473d/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-PLAN.md#L5)

## Where the comparison stops at 0.68

In the orientation of the earlier common-menu construction, with $c=0$ and $g=h=1/2$, the diagonal restriction in the pooled-reference proof admits an exact relaxed error below $0.68$. In the phase-aligned basis let $P=\phi\phi^\top$, $\phi=(3,\sqrt3,\sqrt3,1)^\top/4$, let $v$ contain its first three entries, and write $\mathbf1=(1,1,1)^\top$. The top eigenvalue $z$ of $vv^\top-\mathbf1\mathbf1^\top/4$ has an eigenvector $y=(u,w,w)$ with $u,w>0$. In the symmetric two-dimensional space the off-diagonal entry is $\sqrt2(3\sqrt3-4)/16>0$. Direct diagonalization gives
$$
2z=(3+\sqrt{393-192\sqrt3})/16=0.67341989\ldots .
$$
Every positive unit-trace $B$ with this uniform diagonal satisfies $y^\top B_{1:3,1:3}y\le(\mathbf1^\top y)^2/4$. Testing on $(y,0)$ gives $\|P-B\|_1\ge2z$. For attainment use $B_{1:3,1:3}=\mathbf1\mathbf1^\top/4$, $B_{44}=1/4$, and $B_{i4}=B_{4i}=s/4$ for $i\le3$, where $s=v^\top y/(\mathbf1^\top y)\in(0,1)$. This is positive, and $(y,0)$ is a $z$-eigenvector of $P-B$. Since $P$ has rank one, $P-B$ has at most one positive eigenvalue and its trace is zero. This proves attainment in the relaxation.

The two real off-diagonal contractions that express plane and invisible-direction preservation are additional requirements on the full Choi matrix. In the centered spin-flipped menu construction, restoring the local phase $e^{i\alpha}=(\sqrt2+i)/\sqrt3$ gives real coherences $\cos\alpha/4$ and $s\cos\alpha/4$ in the two pairs entering each cross-contraction. Their difference is nonzero. Thus the relaxed minimizer supplies no common menu at $0.68$. Conversely, this one geometry cannot exclude all menus at $0.68$. The remaining question is feasibility of calibrated, completely positive flagged reads and a trace-preserving Hadamard that simultaneously preserve $S$ and $D$. The common-interval test has exhausted its independent positivity content. The prior full-menu witness at $U$ remains feasible. [Full Choi contractions and flagged distance](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L96)

These are paper arguments about one qubit menu and a fixed two-state classical interface. Applying the threshold to a device requires calibrating its four preparations, both flagged instruments and its Hadamard on that device. Single-instrument tomography provides a complementary benchmark. Physical measurement sourcing remains **NOT PASSED**. [Instrument tomography](https://arxiv.org/pdf/2103.03008#page=4)
