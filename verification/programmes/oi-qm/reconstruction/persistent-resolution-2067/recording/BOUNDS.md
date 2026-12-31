# How much distinction can imperfect records retain?

There is no single recovery curve without a choice of tests, calibration and local state space. This note gives two sharp curves **at each entire answer table**, an instrument attaining each, and controls outside their scope. Assume single trials with complete counts. For each input write
$$
 P=\begin{pmatrix}p&q\\r&s\end{pmatrix},\qquad
 (p,q,r,s)=\Pr(00,01,10,11),\quad e=q+r,\quad u=p+q,\quad v=r+s.
$$
Entries are nonnegative and sum to one. Rows are the left answer. With only these two classical bits the best gap is the TV of the two tables. For the same two marginals this is $|e_+-e_-|$. For any table define
$$
 T(P)=4\min\{\sqrt{ps},\sqrt{qr}\},\qquad
 G(P)=2(\sqrt{pr}+\sqrt{qs}).
$$

| Test | Assumptions in addition to a separable output | Sharp bound |
|---|---|---|
| Absolute signed product mean $\lvert\langle XY\rangle\rvert$ | Two calibrated complementary readings in disks | $T(P)$ |
| Absolute signed left mean $\lvert\langle X\rangle\rvert$ | Left disk, condition on the right answer in the product model | $G(P)$ |
| Probability gap between opposite input phases for **any** test on the pair | Qubit input, qubit left register, a fixed quantum channel copying its basis answer exactly to the left, same input weights | $G(P)$ |

For the first two rows an opposite sign on the other preparation converts the mean bound to the same numerical gap for the positive event at equal tables. For unequal tables take half the sum of the two caps as an upper bound. If discriminating by the whole pair of complementary results, a product-mean bound alone is insufficient. A signed product is one particular statistic.

## 1. Separate readings

On each local state assume the recorded bit has probability $a$ of one and the complementary reading is signed with mean $x$, where $x^2\le4a(1-a)$. On the right use $b,y$ analogously. These are disk conditions. They are additional calibration laws for all local factors, including unobserved components. They are not consequences of unique endpoints. A separable preparation mixes products with the same weights for all questions.

For each product, $|xy|\le4\sqrt{p_i s_i}=4\sqrt{q_i r_i}$ where the four cells are those of that component. Averaging and applying Cauchy–Schwarz to each pairing gives the two bounds in $T$. [Bounds.lean](Bounds.lean) checks their squared form and the mismatch consequence on all finite rational mixtures. Also $|x|\le 2\sqrt{a(1-a)}$. Split that term with weights $1-b,b$ and apply Cauchy–Schwarz on each column to get $G$. The formal column split in the same Lean file bounds the two pieces of the left half-score. The right complementary coordinate packaged with each row can simply be set to zero for this argument. Both bounds hold at zero cells without division. In particular
$$
 T(P)\le 2\min(e,1-e),\qquad
 G(P)\le \min\{2\sqrt{uv},2\sqrt{e(1-e)}\}.
$$
Use arithmetic–geometric means for $T$ and the two ways to pair the square roots for $G$. At $e=0,1$ both vanish. Balanced tables $p=s=(1-e)/2,\ q=r=e/2$ attain both caps in their respective experiments. The linear and square-root dependences near zero are different.

**Attaining $T$ on every table.** If $ps\ge qr$, hold $q,r$ fixed and replace $p,s$ by the two nonnegative roots of
$$
 t^2-(p+s)t+qr=0 .
$$
Use the two orders. Since $p$ lies between the roots, a random choice gives mean $p$ and hence the desired table. At a repeated root take just that table. Each table has zero determinant and unit mass, hence is a product of its marginals, also with zeros. For $ps<qr$ exchange the roles of the two diagonals. Use real pure qubits with nonnegative amplitudes equal to square roots of the local marginals. Each saturates its disk. The signed product is exactly $T(P)$ in each branch. One may additionally flip both transverse signs at random to hide the individual means. For $G$, take the right bit classical and, conditionally on it, the pure left qubit with the prescribed conditional probabilities and positive amplitudes. Empty columns cost nothing. This reaches $G(P)$ by a left $X$ test alone.

## 2. All tests for a calibrated recording channel

Here assume complex quantum states, tensor products, the usual probability rule and a fixed completely positive trace-preserving channel. Test it on
$$
 |\psi_\pm\rangle=\sqrt u\,|0\rangle\ \pm\sqrt v\,|1\rangle .
$$
The left qubit records the input computational basis perfectly on **both basis inputs**. The right record may be noisy. Use any fixed binary right measurement. For the decomposition argument take finite-dimensional registers, or pass to limits of finite product mixtures in trace norm by continuity. Trace distance is half the trace norm and equals the best probability gap under unrestricted quantum effects.

In a dilation each basis input goes to $|i\rangle_L |e_i\rangle_{R E}$ since the indicated left outcome is certain and nondegenerate. Therefore the two outputs on $LR$ are related by conjugation with the left phase flip $Z$ and have identical diagonal blocks in this basis. In particular they have the same table. It suffices that **one** is separable. Write it as a mixture with local states $\ell_k,\tau_k$ and weights $\lambda_k$. The off-diagonal block $C=\sum_k\lambda_k(\ell_k)_{01}\tau_k$ satisfies
$$
 \|C\|_1\le\sum_k\lambda_k\sqrt{a_k(1-a_k)}
 \le \sqrt{pr}+\sqrt{qs}.
$$
The second inequality is the two-column argument above. The difference of the two outputs has off-diagonal blocks $2C,2C^\dagger$ and zero diagonal. Singular values give $D=2\|C\|_1\le G(P)$. Sharpness below optimizes over compatible devices with suitable measurements. An independently fixed right measurement can lower the attainable value. This bound includes any joint decoder with independent ready equipment, any filter when all outcomes are counted and any final event. Deleting failures and comparing only the normalized survivors is outside this bound.

**Physical attainability with one channel.** The optimizing mixtures above do more than fit a table. Take a chosen optimizing plus-state ensemble with weights $\lambda_k$, real pure left amplitudes $(l_{k0},l_{k1})$ and right states $\tau_k$. Use the diagonal instrument
$$
 K_k=\sqrt{\lambda_k}\operatorname{diag}(l_{k0}/\sqrt u,\ l_{k1}/\sqrt v)
$$
and prepare $\tau_k$ on the right conditional on $k$. For $uv>0$, $\sum K_k^\dagger K_k=I$ by the row sums. One realization maps each basis input to itself times a unit vector of the corresponding diagonal coefficients in a ready meter. Read that meter, prepare the right state, and discard its outcome record. The two columns on the combined system are orthonormal. The isometry extends to a unitary on ready equipment. This device copies basis answers to the left, gives separable outputs on **every** input and realizes the chosen plus ensemble. Switching the input phase applies the left phase flip to that ensemble, reversing the scored sign. No preparation label enters the device. With zero row mass the inputs coincide up to phase. Prepare the appropriate conditional right state on the occupied branch and choose any independent action preserving the unused basis answer.

The $G$ device can use just two outcomes with Kraus diagonals $\sqrt{p/u},\sqrt{r/v}$ and $\sqrt{q/u},\sqrt{s/v}$ and orthogonal right flags. It attains the unrestricted bound without a joint gate. The $T$ device can use the two roots and a fair sign. The output ensembles maximizing the two tests need not coincide. These channels need not be reversible on the tested pair. For example, when $ps=qr$ and $uv>0$, the $G$ construction appends a right state independent of the input and leaves the input intact. Discarding the right system restores it. When $G<2\sqrt{uv}$ the two input states themselves exclude exact restoration by contraction. The outcome meter, rejected systems, implementation of the rotations and garbage must be supplied or retained in the environmental account. Nothing establishes these resources in the binary lattice.

**A fixed apparatus can tighten the limit.** For a right qubit fix the zero effect to $\operatorname{diag}(1-\delta,\delta)$ with $0<\delta<1/2$. The balanced table at $e=\delta$ reaches the maximum and minimum right zero probabilities in the two rows. In a separable mixture every component contributing to row zero must use the upper eigenstate. Every one contributing to row one must use the lower eigenstate. No component can contribute to both. The left states are then certain as well. The only separable pair is the diagonal half-mixture. Its gap is zero although $G>0$. Thus the sharp calibration envelope cannot simply be assigned to every prescribed detector.

## 3. Calibration and incomplete information

If only the left calibration on basis inputs is approximate, let $\alpha=\Pr(A=1|0)$ and $\beta=\Pr(A=0|1)$. For the same pair of input phases, with both outputs separable,
$$
 D\le \min\left\{2\sqrt{uv},\
 \frac{G(P_+)+G(P_-)}2+
 2\sqrt{uv}\left(\sqrt{(1-\alpha)\beta}+
                         \sqrt{\alpha(1-\beta)}\right)\right\}.
$$
Here $u,v$ denote **input** weights. Use observed tables for $G$ even when their row sums differ from those weights. Pinching the left qubit to its answer blocks costs at most $G(P_i)/2$ per output by the off-diagonal argument. For each pinched outcome, project the two dilated basis vectors onto that outcome. The off-input cross operator between them has trace norm at most the product of their lengths, also after discarding the environment by trace-norm duality. The phase difference contributes the operator and its adjoint with coefficient $2\sqrt{uv}$. Sum and divide by two. Input contraction gives the first cap. This estimate is sufficient, with no general sharpness claim when calibration is imperfect.

For a signed score with apparatus bias bounded by $b_i$ on preparation $i$, add $b_i$ to the corresponding absolute-mean cap before converting to an event gap. For product scores, uniform local mean errors $\eta_L,\eta_R$ on bounded product responses cost at most $\eta_L+\eta_R$ by telescoping. If the table itself is uncertain, maximize the cap over all feasible normalized tables in its error region. At TV error at most $\epsilon$ a conservative substitution uses each cell's upper endpoint $\min(1,p+\epsilon)$ and likewise for the other cells, with the resulting bound clipped to one. For mismatch alone use $e$ closest to $1/2$ in its allowed interval. Measurement drift correlated with the chosen setting, a missed detection assigned to a preferred outcome or a bound inferred only on a few training inputs requires separate validation.

## 4. Which assumptions determine the optimum?

**Different shapes.** In a symmetric local model with signed recorded response $z$ and maximal complementary magnitude $f(z)$, suppose the boundary is attainable with either sign. Use $g$ on the other side. At fixed mean signed product $c=1-2e$, the exact separable supremum under free mixing and just this constraint is the upper concave envelope at $c$ of
$$
 k(t)=\sup_{zw=t} f(z)g(w).
$$
Each component supplies a point below that graph. Conversely mixtures of points approaching the upper boundary approach the envelope. For compact continuous shapes it takes at most two support points, by the top boundary of the planar convex hull. If the two shapes are even, flipping both recorded signs randomly preserves the product and makes both answers balanced.

Attainment needs care. Take $f(z)=1$ in the open interval $(-1,1)$ and zero at the two endpoints, and $g(w)=\sqrt{1-w^2}$ on $[-1,1]$. At $0<c<1$ the value $\sqrt{1-c^2}$ is approached by $z\uparrow1$ and $w=c/z$. Every individual product at that $c$ falls short. Strict concavity of $\sqrt{1-t^2}$ rules out equality via a mixture of different $t$. A supremum need not be a physical optimum.

For a full table and compact continuous shapes, optimize mixtures subject also to $\mathbb E z,\mathbb E w$. The same argument with three moments and normalization permits at most four support points at a maximum. This assumes the chosen tests and preparations exist.

For identical local unit balls $|z|^k+|x|^k\le1$ with $k\ge2$, the answer at fixed $c$ is $(1-|c|^{k/2})^{2/k}$. For each product use $(1-|z|^k)(1-|w|^k)\le(1-|zw|^{k/2})^2$. Equality holds at equal magnitudes. The resulting function is concave as the upper boundary of a unit ball with exponent $k/2$. For $1\le k\le2$ the answer is $1-|c|$, by disk containment and mixing matching or opposite poles with the transverse pair. These are operational examples. Symmetry of the local state set and access to those preparations are extra inputs.

**A two-dimensional failure of uniform stability.** Give the left system coordinates $(a,x)$ and the convex hull of $(0,0),(1,0),(\epsilon,\pm1),(1-\epsilon,\pm1)$ for $0<\epsilon<1/2$. Allow the answer probability $a$ and complementary event $(1+x)/2$. The right system is a classical bit. Draw it fairly. At zero use left $a=\epsilon$, at one use $a=1-\epsilon$, and set $x$ to the input sign. The two balanced tables coincide, the certain-answer states are unique and error is $\epsilon$, yet a local test is perfect. The shape changes with $\epsilon$. A single compact continuous shape with unique endpoints cannot sustain that discontinuity at zero. Even a **fixed** shape can do so if compactness is lost by taking the convex hull of the two endpoints and the open strip $0<a<1, |x|\le1$. One affine state dimension with both answers attainable and unique cannot support that local extra coordinate since the answer probability then determines the state.

**Unrestricted effects with arbitrary tables.** Take two separable preparations. For any fixed convex local model with separately affine products and all substitutions of a fixed partner inducing permitted local tests, let the distance from each local state with probability $a$ to its mixture of the two certain states of weights $1-a,a$ be at most $f_L(\min(a,1-a))$ and analogously on the right. Take nondecreasing concave majorants vanishing at zero, extended constantly past $1/2$. Compactness in operational distance, continuous readings and unique endpoints suffice for such moduli by taking upper envelopes and their concave majorants. Component mismatch dominates either minimum. Replace both factors by these chords, use the triangle inequality and average. The chord products mix to the observed table of deterministic endpoints, so
$$
 D\le \operatorname{TV}(P_+,P_-)
       +\sum_{i=\pm}\big(f_L(e_i)+f_R(e_i)\big).
$$
It suffices that the distance includes the tests induced by the allowed joint measurement. This is a general continuity guarantee, not a shape-independent rate. Without those tests in the metric, joint detectors can expose additional coordinates.

For two genuine qubits with arbitrary separable preparations, fixed computational tables and no input-channel promise, an exact **optimization** for the sharp full gap is as follows. Maximize $\operatorname{tr}H(\rho_+-\rho_-)$ over Hermitian projectors $H$ on the pair and mixtures for each input of at most four pure products with the indicated diagonal table. The maximum exists. Trace distance is attained by a projector. Use a finite pure-product expansion, fix that optimal projector and optimize weights for each preparation under the four cell constraints including normalization. More than four occupied columns give a null direction. Move to a weight boundary without worsening the score, then repeat. This gives the stated exact compact search and a sampler conditional on an orthogonal classical input label. No closed value of this general optimization or universal implementation on unknown nonorthogonal inputs is claimed.

The channel hypothesis for $G$ matters. Hold the left qubit at zero, send the right qubit as $(\sqrt{1-e},\pm\sqrt e)$ and read right $X$. The common table has $G=0$ while the right gap is $2\sqrt{e(1-e)}$. We also tried to exceed the calibrated $G$ curve with identical balanced marginals. Mix equally the pure products with identical left and right real Bloch vectors $(x,0,\pm z)$, $x=\sqrt{2e}$ and $z=\sqrt{1-2e}$ for $0<e<1/2$. Use the **same** choice of $z$ sign on both factors and reverse $x$ on both for the other input. The table is balanced. Here the density difference is $x(X\otimes I+I\otimes X)/2$ with eigenvalues $x,0,0,-x$, so even the full distance is just $\sqrt{2e}$. This attempted violation fails. Use the first, one-sided example for an actual violation. Whether the optimal full balanced two-qubit value exceeds the calibrated curve is distinct from its operational attainability by the exact-left channel.
