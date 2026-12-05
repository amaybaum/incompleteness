# Entangled-reference bounds for a common two-state measurement interface

At preparation trace radius $1/4$ and zero record tolerance, the minimum common-interface instrument radius satisfies

$$
\frac23 < r_* \le 2\lambda \simeq 0.6885398769,\qquad 2\lambda<69/100 .
$$

The lower bound covers every allowed menu. The upper endpoint is the full, unhalved diamond error of one explicit menu on the four preparations, two flagged reads and active Hadamard of $W_1$. It uses the same classical operations on every adaptive continuation. The earlier endpoints were approximately $0.653709$ and $0.696733$. The interval width falls from about $0.04302$ to $0.02187$. An exact minimum remains open. [Accepted comparison](./01-ENTANGLED-INPUT-PLAN.md) · [Earlier bounds and conventions](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L3)

## Necessary geometry of every menu

Suppose a menu has error $t\le 2/3$. Reuse the common preparation plane $e\cdot r=c$ and the orthogonal unit vector $d$ invisible to both first reads. Each branch $J_s$ of either read satisfies $J_s^*(e\cdot\sigma-cI)=\lambda_s(e\cdot\sigma-cI)$ and $J_s(d\cdot\sigma)=\mu_s d\cdot\sigma$. At least one nominal read axis $n$ has $g^2+h^2\ge1/2$, where $g=|n\cdot e|$ and $h=|n\cdot d|$. Calibration gives $c+g\le1/2$ and $h\le t$. Orient $e$ so $c\ge0$, label the positive flag so $n\cdot e=g$, and orient $d$ so $n\cdot d=h$. Consequently

$$
\frac12\le h\le\frac23,\qquad
g_0(h)=\sqrt{1/2-h^2}\le g\le1/2,\qquad
0\le c\le C(h)=1/2-g_0(h).
$$

These necessary conditions come from the common record laws and the fixed preparation tolerance. They cover displaced planes, unequal outcome probabilities and arbitrary completely positive instruments. [Derivation of the common plane and invisible direction](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L11)

Put $k=\sqrt{1-c^2}$, $u=kh$ and take pure calibration inputs with Bloch vectors $r_s=ce+s k d$, $s=\pm1$. The actual plus probability on either input is $(1+b)/2$ by invisibility of $d$. For flag $s$ on input $r_s$ the actual and nominal masses are $q_s=(1+s b)/2$ and $p_s=(1+u+s c g)/2$.

## Two sign-sensitive tests on the same read

For nonnegative $\ell,v$ with $\ell^2+v^2=1$, write $W=1+\ell g+v\sqrt{1-g^2}$ and $Q=1+vk$. On the selected flag test the residual Bloch vector in the signed direction $s[\ell e+v(n-ge)/\sqrt{1-g^2}]$. The nominal expectation is $(W-1)p_s$. The actual plane output has normal component $cq_s$ and tangential length at most $kq_s$, so its signed expectation is at most $(s\ell c+vk)q_s$. The opposite flag contributes at least $p_s-q_s$ by its trace. Thus $t\ge Wp_s-(Q+s\ell c)q_s$ on each input. Taking both signs gives

$$
2t\ge W(1+u)-Q-\ell cb+|Qb+c(\ell-Wg)|. \tag{1}
$$

Since $Q>\ell c$, the right side is minimized over unrestricted $b$ at the zero of the absolute value. In particular

$$
2t\ge W(1+u)-Q+\frac{\ell c^2(\ell-Wg)}{Q}. \tag{2}
$$

Write $p(h)=\sqrt{1/2+h^2}$ and
$L(h)=(1+h)[1+\ell g_0(h)+v p(h)]-(1+v)$.
We use $(\ell,v)=(\sqrt3/2,1/2)$ and $(3/5,4/5)$. In both cases $W\le2$ and $W$ increases on $0\le g\le1/2$ because $\ell>v/\sqrt3$. The factor $w=1+\ell g_0+v p$ decreases and is concave on our interval. Indeed $w'=h(-\ell/g_0+v/p)<0$ and $w''=(-\ell/g_0^3+v/p^3)/2<0$ there, since $g_0/p\le1/\sqrt3$. Hence $L''=2w'+(1+h)w''<0$. Also $C$ is nonnegative and convex, so $L-(13/25)C^2$ is concave.

## An entangled reference for \(1/2\le h\le6/11\)

Let $E=e\cdot\sigma$ and $\rho(r)=(I+r\cdot\sigma)/2$. Use the normalized pure input $(I\otimes R)|\Phi\rangle$, where $|\Phi\rangle$ is the normalized maximally entangled pair and $R=(I+cE^{\mathsf T})^{1/2}$. Its norm is one since $\operatorname{tr}R^2=2$. At $c=0$ this is exactly the maximally entangled Choi test. The offset-dependent input tests the very same diamond norm on a displaced plane.

Use output-first unnormalized branch Choi matrices. The probe output on a block $C_s$ is $(I\otimes R)C_s(I\otimes R)/2$. For ideal branches $P_s=\rho(s n)\otimes\rho(s n)^{\mathsf T}$. Simultaneously spin-flip the minus block on both qubits, which interchanges its nominal axis with the plus axis and sends $E^{\mathsf T}$ to $-E^{\mathsf T}$. Pool the two transformed nominal blocks into $A$ and the actual blocks into $B$. Both have trace one. Trace norm invariance and the triangle inequality give $t\ge\|A-B\|_1$. This is a proof about the two flagged residuals and makes no physical spin-flip assumption on the observer or instrument. With $P=P_+$, $V=I\otimes E^{\mathsf T}$ and $a=(1+k)/2$, averaging the two opposite filters cancels their cross terms and gives

$$
A=aP+(1-a)VPV.
$$

In the product basis of output $e$ and reference $d^{\mathsf T}$, the diagonal of $B$ is $(1+\eta,1+\eta,1-\eta,1-\eta)/4$, where $\eta=cb$. In fact $R\rho(\pm d)^{\mathsf T}R=\rho(ce\pm k d)^{\mathsf T}$. Both branch masses are independent of that input sign. Each unflipped branch has output normal component $cq_s$, and the minus-block spin flip reverses its output normal. These facts determine the four diagonal entries even when the branches have different masses.

Choose basis phases to align with the plus target vector and let $y=(6,1,1,0)^\top$. Define
$$
F(g,h)=\big[6\sqrt{(1+g)(1+h)}+\sqrt{(1+g)(1-h)}+
\sqrt{(1-g)(1+h)}\big]/2 .
$$

Then $y^\dagger A y\ge aF^2$. Positivity gives $|B_{ij}|\le\sqrt{B_{ii}B_{jj}}$, so $y^\dagger B y\le(7\sqrt{1+\eta}+\sqrt{1-\eta})^2/4\le16+12\eta$. Applying the rank-one projector along $y$ to the traceless $A-B$ gives

$$
19t\ge aF(g,h)^2-16-12\eta, \tag{3}
$$

since $\|y\|^2=38$. It remains to control the bias and $F$ uniformly.

For $h\le6/11$, $c\le1/2-7/(11\sqrt2)<0.0501$, $k>0.9987$ and $a>0.99935$. Use $(\ell,v)=(\sqrt3/2,1/2)$. By concavity, $L(h)\ge\min\{L(1/2),L(6/11)\}>1.2990$, from $L(1/2)=3\sqrt3/4$ and $L(6/11)>1.3377$. Also $W(1+u)-Q\ge L(h)-(1-k)(2h-v)$. Keeping the signed linear lower bound for the absolute value in (1) yields

$$
(Q-\ell c)b\le 2t-[W(1+u)-Q]+c(Wg-\ell)
<4/3-1.2990+0.0013(0.592)+0.0501(1-\sqrt3/2)<0.042 .
$$

Here $Wg\le1$ and $Q-\ell c>1.45$, giving $b<0.03$. Only this one-sided estimate is needed in (3).

The function $F$ is jointly concave as a sum of geometric means of nonnegative affine functions. It increases in $g$ on this interval, since $6>\sqrt{(1+g)/(1-g)}$. As $g_0(h)$ is concave, $F(g,h)\ge F(g_0(h),h)$ and the latter has its minimum at one of the two endpoints. At $h=1/2$ it equals $(9+\sqrt3)/2$. At $h=6/11$ the three square roots in order exceed $1.49695$, $0.81183$ and $0.92196$, by squaring with $g_0=7/(11\sqrt2)$. Thus $F>5.3577$ throughout. Using rational decimal bounds in (3) gives

$$
19t>0.99935(5.3577)^2-16-12(0.0501)(0.03)>38/3 .
$$

This contradicts $t\le2/3$ throughout the entangled-reference part of the geometry.

## The remaining orientations

For $6/11\le h\le2/3$, $C(h)\le1/2-1/\sqrt{18}<0.27$, so $k>24/25$. Apply (2) with $Wg\le1$, $Q\ge1$ and $1-k=c^2/(1+k)$. This gives

$$
2t\ge L(h)-\left[\frac{2h-v}{1+k}+\ell(1-\ell)\right]c^2 .
$$

The coefficient is below $13/25$ on $[6/11,3/5]$ with $(\ell,v)=(\sqrt3/2,1/2)$, and on $[3/5,2/3]$ with $(\ell,v)=(3/5,4/5)$. Indeed it is bounded above by $0.7/1.96+0.12$ and $(4/3-0.8)/1.96+0.24$, respectively. The concavity of $L-(13/25)C^2$ reduces each interval to its two endpoints. Substitution into the displayed radicals for $L,C$ gives these strict rational lower bounds.

| $(\ell,v)$ | Left endpoint value exceeds | Right endpoint value exceeds |
| --- | ---: | ---: |
| $(\sqrt3/2,1/2)$, $h=6/11$ to $3/5$ | $1.336$ | $1.352$ |
| $(3/5,4/5)$, $h=3/5$ to $2/3$ | $1.337$ | $1.361$ |

All four bounds exceed $4/3$. Thus $t\le2/3$ is impossible for the remaining orientations as well. The minimum is attained by the established compactness argument for the fixed-size interfaces with closed calibration and record constraints. It follows that $r_*>2/3$. [Attainment at fixed model size](https://github.com/amaybaum/incompleteness/blob/d260b2de8526bdcb285843a72e30a2efedd8381e/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-PLAN.md#L5)

## A common menu with smaller entangled-reference error

The Choi construction in #1749 sets one normalized coherence to unit modulus. Positivity then fixes the coherence between the first and last basis vectors. Reducing the first coherence releases that constraint. The new free entry can bring the Choi matrix closer to the ideal instrument while preserving the same two-state readout. The following single menu gives an exact feasible radius of approximately **0.688540**. [Previous menu and calibration](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L76)

Use the same orthonormal Bloch axes $m,d,e$, the preparations projected onto $e^\perp$, and the exact Hadamard fixing $m$ and negating $d,e$. Each preparation has trace error $1/4$. Use the earlier output-first local Choi basis, with $e^{i\alpha}=(\sqrt2+i)/\sqrt3$ and $U=\operatorname{diag}(1,e^{i\alpha},e^{i\alpha},e^{2i\alpha})$. In the basis conjugated by $U^\dagger$, use the symmetric subspace ordered as $00,(01+10)/\sqrt2,11$. The ideal plus branch is $P=\psi\psi^\dagger$ with $\psi=(3,\sqrt6,1)^\top/4$. Define

$$
B=\operatorname{diag}(1/2,1/\sqrt2,1/2),\qquad
R=\begin{pmatrix}1&\bar\omega&\bar\nu\\ \omega&1&\bar\delta\\ \nu&\delta&1\end{pmatrix},
\qquad C=BRB.
$$

Extend $C$ by zero on the antisymmetric vector and use $U C U^\dagger$ for the actual plus Choi block. Choose

$$
\kappa=49/50,\qquad
\omega=\kappa(12\sqrt2+i)/17,\quad
\delta=\kappa(41\sqrt2-10i)/68,\quad
\nu=\omega\delta+(-4+3i)/50 .
$$

Schur complementation at the middle diagonal of $R$ permits
$|\nu-\omega\delta|^2\le(1-|\omega|^2)(1-|\delta|^2)$. Here the left side is $1/100$. On the right, $1-|\omega|^2=99/2500$ and $|\delta|^2=(2401/2500)(3462/4624)<(2401/2500)(3/4)$, so the product exceeds $1/100$. Thus $R$ is positive definite and $C$ has trace one.

The four product-basis diagonal entries of the plus block are $1/4$. Also $\operatorname{Re}(e^{i\alpha}\omega)=\operatorname{Re}(e^{i\alpha}\delta)=23\kappa/(17\sqrt3)$. These are exactly the three diagonal and two real off-diagonal contraction conditions of #1749. The new $00,11$ coherence enters none of them. Use the simultaneous qubit spin flip for the minus block and Hadamard conjugation for the other read. Both reads have positive branches, and their outcome sums preserve trace since the two input marginals add to $I$. Every branch preserves the preparation plane, with output mass and $m$ component depending only on input mass and $m$ component. The encoding $F(\tau)_\pm=(\operatorname{tr}\tau\pm m\cdot v(\tau))/2$ therefore gives the common two-state matrices with columns $F(J_s(\rho(\pm m)))$. The Hadamard acts as the identity on this encoding. Positivity and trace preservation give nonnegative updates with conserved total probability. Induction gives the complete prefix, stopped and adaptive record laws, including zero-mass branches. [Five contractions and full-record proof](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L96)

Write $K=P-C$ in the symmetric basis. The spin-flipped opposite flag makes the output partial trace of the flagged absolute Choi residual $\|K\|_1 I$. The standard Choi trace-norm upper estimate and the normalized maximally entangled input therefore coincide at $\|K\|_1$. The same holds for the conjugate read. Since $P$ has rank one and $C\ge0$, the nonzero traceless $K$ has exactly one positive eigenvalue $\lambda$. The full menu's instrument cost is $2\lambda$, with zero Hadamard error. [Ancilla-assisted equality](https://github.com/amaybaum/incompleteness/blob/3099f7c138e4a3f8e9be4503d3e52b13ffbded35/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-RESULT.md#L102)

Here is an exact certificate that $2\lambda<69/100$. Set $z=69/200$, $A=4z-5/4=13/100$, $L=2z+1/4=47/50$, and $D=4z+3/4=213/100$. Conjugating $zI+C-P$ by $B^{-1}$ gives diagonal $(A,L,D)$ with successive lower entries $u=\omega-3\sqrt3/4$, $v=\delta-\sqrt3/4$ and corner $\nu-3/4$. Its Schur complement at $L$ is positive definite when $AL-|u|^2$ and $LD-|v|^2$ are positive and their product exceeds $|H|^2$, for $H=L(\nu-3/4)-uv$. Substitution with $14142/10000<\sqrt2<14143/10000$ and $17320/10000<\sqrt3<17321/10000$ gives

$$
AL-|u|^2>15/1000,\quad LD-|v|^2>9/5,\quad
|\operatorname{Re}H|<118/1000,\quad |\operatorname{Im}H|<102/1000 .
$$

The product lower bound $27/1000$ exceeds $(118^2+102^2)/10^6$. Consequently $zI-K$ is positive definite on the symmetric subspace and also on its orthogonal complement.

For an exact endpoint, $K$ has diagonal $(5/16,-1/8,-3/16)$ and successive lower entries $x=3\sqrt6/16-\omega/(2\sqrt2)$ and $y=\sqrt6/16-\delta/(2\sqrt2)$, with corner $l=3/16-\nu/4$. Its unique positive eigenvalue solves $t^3-pt-q=0$, where

$$
p=19/256+|x|^2+|y|^2+|l|^2,\qquad
q=15/2048-5|y|^2/16+|l|^2/8+3|x|^2/16+2\operatorname{Re}(xy\bar l).
$$

This gives $2\lambda\simeq0.6885398769$ for the explicit menu constructed here. Global optimality requires an all-menu lower certificate at the same radius.

## Scientific scope

Composition imposes a cost even after allowing the four preparations to move by trace distance $1/4$. Separate representations of complete protocols at this preparation radius first become possible at instrument radius $1/2$. The stricter exclusion above uses one pair of read instruments and one classical update for each available operation throughout all continuations. The entangled pair is a mathematical calibration input for that instrument metric. Neither endpoint assigns a physical error rate to an observer. Physical selection of a preparation law, changes in the allowed number of classical states and positive record tolerance remain separate questions. Physical measurement sourcing remains **NOT PASSED**. [Protocol-wise joint threshold](https://github.com/amaybaum/incompleteness/blob/4623b82d64fa1dfed20aefcc48bae4c350061f4c/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/02-JOINT-ERROR-FRONTIER-RESULT.md#L3)
