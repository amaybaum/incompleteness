# Bounds on the instrument error of a composing two-state interface

At preparation trace radius $1/4$ and zero record tolerance, the least unhalved instrument diamond radius admitting a fixed classical two-state realization of the complete $W_1$ records obeys

$$
 T=\frac{1+\sqrt{13-6\sqrt3}}4 < r_* \le 2z_0 < \frac7{10},
$$

where $2z_0$ is the exact error of the menu constructed below. In particular the preselected radius $3/5$ is excluded. The lower argument covers arbitrary preparation offsets, quantum outcome maps and classical updates. The upper construction uses one menu and matches continuations selected by earlier outcomes. The exact minimum within this interval is open. [Accepted plan and attained minimum](https://github.com/amaybaum/incompleteness/blob/d260b2de8526bdcb285843a72e30a2efedd8381e/verification/programmes/oi-qm/reconstruction/composition-and-dot-plan-reviews-914-20261203/01-COMMON-INTERFACE-THRESHOLD-PLAN.md#L5) · [Prior exclusion at $1/2$](https://github.com/amaybaum/incompleteness/blob/0e3b6dea93867098d2fd9b6b03b65ceec165517c/verification/programmes/oi-qm/reconstruction/three-plan-reviews-914-20261203/02-COMPOSING-INTERFACE-RESULT.md#L56)

## The affine plane forced by two reads

Let $t$ be a feasible radius below $1/\sqrt2$, and write $n_X,n_Z$ for the orthonormal nominal Bloch axes. The actual plus effects are $E_j=(c_j I+a_j\cdot\sigma)/2$. The flag-only necessary bound $|c_j-1|+\|a_j-n_j\|\le t$ implies that $a_X,a_Z$ are independent. Otherwise the distances of both nominal axes to one line would be at most $t$, while their squared distances to any line through the origin sum to at least one. The preparation half-differences $(r_{j,+}-r_{j,-})/2$ approximate the nominal axes within $1/2$ in Bloch norm. By the same sum bound they are independent, so the four preparations have affine span of dimension at least two. [First-read estimates](https://github.com/amaybaum/incompleteness/blob/4623b82d64fa1dfed20aefcc48bae4c350061f4c/verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/02-JOINT-ERROR-FRONTIER-RESULT.md#L9)

The two classical plus rows and the mass row are linearly dependent in two dimensions. The corresponding combination of $E_X,E_Z,I$ has nonzero Bloch vector by the independence above. Its expectation vanishes on each preparation and on each subnormalized post-read output from those preparations, by the one-read probabilities and the two possible next reads after a common prefix. Thus the preparations span a plane $e\cdot r=c$ with $\|e\|=1$ and $c\ge0$. Its normal belongs to $\operatorname{span}(a_X,a_Z)$. By linearity, every read branch sends every physical input in the plane to a subnormalized output $\tau$ obeying $e\cdot v(\tau)=c\operatorname{tr}\tau$, where $v(\tau)=\operatorname{tr}(\sigma\tau)$ is its Bloch vector with mass included. This extension uses the quantum maps on their calibration domain.

Choose a unit $d$ perpendicular to both effects' Bloch vectors, so $d\perp e$. Each branch also satisfies $J_{j,s}(d\cdot\sigma)\in\operatorname{span}(d\cdot\sigma)$. To see this, express $d\cdot\sigma$ as a real linear combination of the four preparations using their affine span. The corresponding classical combination has zero mass and zero first-read plus probabilities. At least one plus row varies on the prepared distributions, since otherwise both independent preparation half-differences would be perpendicular to both independent effects. A varying row and mass together determine a two-vector, so the classical combination is zero. The one- and two-read record identities now give zero output mass and zero expectation of both plus effects after the branch on $d\cdot\sigma$. This forces the claimed direction.

At least one nominal axis $n$ has $g^2+h^2\ge1/2$ for $g=|n\cdot e|$ and $h=|n\cdot d|$, since the two nominal axes have total squared projection at most one on the line orthogonal to $d,e$. Preparation calibration at both labels for this $n$ gives $g+c\le1/2$, and effect calibration gives $h\le t$.

## Opposite inputs to the same instrument

Orient $d$ so $n\cdot d=h$. The pure inputs $r_s=ce+s k d$, $k=\sqrt{1-c^2}$, $s=\pm1$, lie in the plane. The actual plus probability on both is $(1+b)/2$. Select flag $s$ on input $r_s$. Its nominal and actual masses are

$$
 p_s=(1+u+s c\,n\cdot e)/2,\qquad q_s=(1+s b)/2,\qquad u=kh.
$$

On each input the two flag probabilities alone give $2|p_s-q_s|\le t$, so $|b-c\,n\cdot e|\le t-u$. The opposite flags contribute at least $\sum_s|p_s-q_s|\ge u$ to the two output trace norms combined. For the selected flags, the trace norm of a Hermitian qubit block dominates the Euclidean norm of its Bloch vector. Subtract the minus-flag vector from the plus-flag vector. The nominal difference is $(1+u)n$. The actual difference has normal component $cb$ and tangential length at most $k(q_++q_-)=k$, by positivity and the plane equation. Writing $D$ for the distance from $(1+u)n$ to the unit disk in $e^\perp$ yields

$$
 2t\ \ge\ u+D-c|b|.
$$

First $u\ge1/2+cg$. Indeed $u^2-(1/2+cg)^2\ge1/4-g^2-cg-c^2/2\ge c(1-c)/2$ by $g\le1/2-c$. Hence $|b|\le t-1/2$. The tangential length $(1+u)\sqrt{1-g^2}\ge3\sqrt3/4>1$, so the closest point lies on the disk rim. With $p(h)=\sqrt{1/2+h^2}$,

$$
 D^2=u^2+2(1+u)(1-\sqrt{1-g^2})\ \ge\ u^2+2(1+u)(1-p(h)).
$$

### Uniform bound over translated planes

Assume $t\le T$ and put $H=21/32$, so $13/20<T<H$. Write $x=h-1/2\ge0$, $v=h-u$ and $A=c|b|$. Since $h\le H$, we have $g\ge\sqrt{71}/32>21/80$, $c\le19/80$ and $k\ge97/100$. The relation $c(1/2+g)\le1/4-g^2\le h^2-1/4$ gives $c\le(185/122)x$. Consequently

$$
 v=\frac{h c^2}{1+k}\le
 \frac{21}{32}\frac{19}{80}\frac{100}{197}\frac{185}{122}x\le\frac3{25}x,
 \qquad A\le\tfrac5{32}c\le\min\{\tfrac{19}{80}x,\tfrac3{80}\}.
$$

Set $f(h)=2(1+h)(1-p(h))$ and $G(h)=f(h)-4T(T-h)$. Then $G(1/2)=0$. Since $f''=-4h/p-(1+h)/p^3<0$, its secant gives $G(h)\ge 3x/4$ for $1/2\le h\le H$. For the secant slope, $f(1/2)<101/250$ follows from $\sqrt3>45/26$. With $w=1/2-H^2=71/1024$, the identity $2(1-\sqrt{1-w})=w+(1-\sqrt{1-w})^2$ gives $f(H)\ge(1+H)(w+w^2/4)>23/200$. Thus $(f(1/2)-f(H))/(H-1/2)<37/20$, and $4T>13/5$ gives the claimed slope.

On the other hand $D\le2T-u+A$. Squaring and using the disk lower bound gives

$$
 G(h)\le[4T+2(1-p(h))]v+[2(2T-u)+A]A
 \le\left[\tfrac{29}{10}\tfrac3{25}+
       (\tfrac{13}{8}+\tfrac3{80})\tfrac{19}{80}\right]x.
$$

Here $4T+2(1-p(h))<29/10$ and $2(2T-u)\le13/8$. The coefficient is strictly less than $3/4$. Thus $x=0$, forcing $g=h=1/2$, $c=0$, $u=1/2$ and $(u+D)/2=T$.

### Equality fails on the other flag

Equality would force the sum of the two signed actual selected Bloch vectors to be the unique closest point $n_\parallel/\|n_\parallel\|$, where $n_\parallel=n-(e\cdot n)e$. Its length is one, so each signed vector with positive mass points there with its full mass. The two signed residuals must also be nonnegative multiples of each other by equality in the triangle inequality. Their normal components both equal $(3/4)n\cdot e\ne0$, so the residuals coincide. Both nominal selected masses are $3/4$, forcing $q_+=q_-=1/2$.

Let $m$ be a unit vector perpendicular to $e,d$. Then $(m\cdot n)^2=1/2$. The actual plus branch on $+d$ has mass $1/2$ and normalized direction $n_\parallel/\|n_\parallel\|$. Its unnormalized $m$ coordinate is the same on $-d$, since $J_{j,+}(d\cdot\sigma)$ is a multiple of $d\cdot\sigma$. The plus branch on $-d$ has nominal mass $1/4$ and nominal direction $n$. Its actual-minus-nominal block has trace $1/4$. The squared length of its Bloch residual in just the $e,m$ directions is

$$
 (1/8)^2+\tfrac12(1/\sqrt3-1/4)^2
 =\tfrac{41}{192}-\tfrac1{4\sqrt3}>\tfrac1{16},
$$

since $29\sqrt3>48$. This opposite-flag block has norm strictly above its trace, contradicting equality in the summed two-input bound. No menu attains cost at or below $T$. Compactness of the feasible set at fixed preparation radius then gives $r_*>T$.

## A calibrated common menu

Let $m=(n_X+n_Z)/\sqrt2$, $\ell=(n_X-n_Z)/\sqrt2$. Choose orthonormal $d,e$ with $d+e=\sqrt2\ell$ and $m\times d=e$. Then $n_X=m/\sqrt2+(d+e)/2$. Take the actual preparations to be the orthogonal projections of the four nominal Bloch vectors onto $e^\perp$, each at trace distance $1/4$. The exact Hadamard fixes $m$ and negates $d,e$.

Use output-first Choi matrices, with $\operatorname{tr}[(A\otimes B^{\mathsf T})C_J]=\operatorname{tr}[A J(B)]$. In local output coordinates take the Pauli axes $(X_o,Y_o,Z_o)=(m,d,e)\cdot\sigma$, and in local input coordinates take $(X_i,Y_i,Z_i)=((m\cdot\sigma)^{\mathsf T},(e\cdot\sigma)^{\mathsf T},(d\cdot\sigma)^{\mathsf T})$. Both triples are right-handed because transposition reverses orientation. On both factors the nominal $X$-plus vector has local Bloch coordinates $(1/\sqrt2,1/2,1/2)$. Its product projector $P$ is the nominal plus Choi matrix.

Set $e^{i\alpha}=(\sqrt2+i)/\sqrt3$, and $U=\operatorname{diag}(1,e^{i\alpha},e^{i\alpha},e^{2i\alpha})$ in the ordered product basis $00,01,10,11$. After applying $U^\dagger$, the target vector is $\psi=(3/4,\sqrt3/4,\sqrt3/4,1/4)$. For the actual plus branch take

$$
 \omega=(12\sqrt2+i)/17,\qquad \delta=(10\sqrt2-3i)/17,
 \qquad \nu=\omega\delta .
$$

Here $|\omega|=1$ and $|\delta|^2=209/289$. On the orthonormal vectors $w=(1,\omega,\omega,0)/\sqrt3$, $f=(0,0,0,1)$ set

$$
 C_0=\begin{pmatrix}3/4&\sqrt3\bar\nu/4\\ \sqrt3\nu/4&1/4\end{pmatrix},
 \qquad C_+=U C_0 U^\dagger,
$$

where $C_0$ is extended by zero on the orthogonal complement. Its trace is one and its determinant on that support is $15/289>0$. Obtain $C_-$ by transposing $C_+$ in the local product basis and conjugating by $Y_o\otimes Y_i$. This operation applies the simultaneous qubit spin flip to the two factors. It preserves positivity. The spin flip sends a two-dimensional Hermitian $A$ to $(\operatorname{tr}A)I-A$, so the input marginals of $C_+,C_-$ sum to $I$. These Choi matrices specify a completely positive instrument with trace-preserving sum. Conjugate the $X$ instrument on input and output by the exact Hadamard to obtain the $Z$ instrument.

Each diagonal entry of $C_+$ in the product basis is $1/4$. Thus its contractions with $Z_o\otimes I$, $I\otimes Z_i$ and $Z_o\otimes Z_i$ vanish. Those with $Z_o\otimes X_i$ and $X_o\otimes Z_i$ vanish because the relevant real off-diagonal entries are $\operatorname{Re}(e^{i\alpha}\omega)/4$ and $\operatorname{Re}(e^{i\alpha}\delta)/4$, both $23/(68\sqrt3)$. All five zeros hold for $C_-$ under the spin flip. They imply that every branch preserves $e^\perp$ and that on this plane its output mass and $m$ component depend only on the input mass and $m$ component. Hadamard conjugation preserves these properties.

For any subnormalized plane state $\tau$, use the two entries $F(\tau)_\pm=(\operatorname{tr}\tau\pm m\cdot v(\tau))/2$. For each read setting and flag, define its classical matrix by the two columns $F(J_{j,s}(\rho(\pm m)))$, where $\rho(r)=(I+r\cdot\sigma)/2$. These columns are nonnegative, their masses sum to one across flags for each input, and by the two-component dependence $F(J_{j,s}(\tau))=T_{j,s}F(\tau)$ throughout the plane. Encode each preparation by $F$ and use the classical identity for the Hadamard. Induction on admitted words gives equal prefix and leaf masses, including zero branches, omissions, stopping and adaptive choices. Independent policy randomization follows by averaging.

## Full instrument distance

Write $K=P-C_+$. The Hermitian Choi matrix of the flagged difference has blocks $K$ and its simultaneous spin flip. The output partial trace of its absolute value, including the flags, is $\|K\|_1 I$ because the two partial traces are qubit spin flips of one another. For any Hermitian Choi matrix $M$, $\|\Delta_M\|_\diamond\le\|\operatorname{tr}_{\rm out}|M|\|_\infty$. Indeed an ancilla-assisted rank-one input dyad with unit vectors gives an output $(I\otimes B)M(I\otimes D^\dagger)$ with $\|B\|_2=\|D\|_2=1$. Factoring through $|M|^{1/2}$ and applying Hilbert–Schmidt Cauchy–Schwarz gives the stated bound, and singular-value decomposition covers general input operators. A normalized maximally entangled input here attains $\|K\|_1$ because the two blocks have equal norms. Hadamard conjugation gives the same distance for $Z$.

The trace-zero matrix $K$ has one positive eigenvalue $z_0$, since $P$ has rank one and $C_+$ is positive and differs from $P$. Thus $\|K\|_1=2z_0$. In the basis conjugated by $U^\dagger$ we have $K'=\psi\psi^\dagger-C_0$. The amplitudes of $\psi$ on $w,f$ are $(\sqrt3+2\bar\omega)/4$ and $1/4$, leaving squared norm $G=(2-\sqrt3\operatorname{Re}\omega)/4$ on the complement. On $\operatorname{span}(w,f,\psi)$ the characteristic polynomial of $K'$ is $z^3-P_2 z-P_3$, where

$$
 \begin{aligned}
 P_2&=\tfrac12\operatorname{tr}K^2
 =1-\tfrac{15}{289}-\langle\psi|C_0|\psi\rangle
 =\frac{1215-391\sqrt6}{2312},\\
 P_3&=\det(C_0|_{\operatorname{span}(w,f)})\,G
 =\frac{15(17-6\sqrt6)}{9826}.
 \end{aligned}
$$

For $P_3$, expanding the rank-one update of $-C_0$ along its one-dimensional kernel on that span gives the stated determinant. At $z=7/20$ the bound $\sqrt6>22/9$ gives $P_2z<16331/416160<157/4000$ and $P_3<35/9826<9/2500$. Their sum is below $857/20000<(7/20)^3$. The polynomial is negative at zero, so its unique positive root has $2z_0<7/10$. This is the full flagged-instrument distance of the composing witness. Its Hadamard error is zero.

## Remaining threshold and physical scope

The lower proof uses two inputs, the invariant plane and a direction invisible to later reads. Closing the interval requires a class-wide lower bound and a complete-record witness at the same radius. The full composing frontier and positive record tolerance also remain open. A physical device would require independent calibration of the four preparations and of the full flagged and Hadamard channels on the same menu. Physical measurement sourcing has status **NOT PASSED**.
