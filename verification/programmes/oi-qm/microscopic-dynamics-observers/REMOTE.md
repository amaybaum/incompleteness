# Where can an exact wave get its information?

**A × B × C · #2096.** A sharpening of [the velocity argument](A/FIRST.md#2-speed-separates-arbitrary-real-wave-readouts-from-microscopic-information) after the five independent returns. This is a theorem about information in *any* calibrated wave observable, including a family of arbitrary-precision readings. An invariant ensemble is an important hypothesis. The spatial lattice has no wraparound.

## 1. Two oblique observations

Choose an oriented lattice axis e and a half-space $H_a$ of sites $x\cdot e>a$, with both time slots known at every such site. Use the same symbol for the generated completed sigma field. At the adjacent plane $x\cdot e=a$, write C and L for all current and lag letters. Assume a finite alphabet, stationarity under time T and spatial shifts X, and the closed nearest-neighbor dynamics of [APERTURE](APERTURE.md#1-when-space-can-play-the-role-of-time), permutive in the lag and in both axial neighbors. This includes unit modular coupling and many nonlinear rules. No independence assumption on the preparation.

Let $W_\pm=X_e^t T^{\pm t}$ shift the query t sites along e and t ticks forward or backward, $t\ge1$. Different lengths can be used for the two signs. Let $P_H$ be conditional expectation onto $H=H_a$. Then for every square-integrable variable f of the microscopic world,

$$
\boxed{\|f-P_H f\|_2^2\ \le
\|(I-P_H)W_+ f\|_2^2+\|(I-P_H)W_- f\|_2^2.}
$$

Equivalently, the two fields $W_+^{-1}H$ and $W_-^{-1}H$ contain H and are conditionally independent given H. To see the equivalence, project off H. The inequality says the sum of the two squared projection norms onto the extra subspaces is at most the original squared norm. This holds exactly for orthogonal subspaces. Orthogonality gives the conditional statement by multiplying one test by any bounded H-test.

**The crucial physical property.** $W_+$ sends $H_a$ and L into $H_a$. Each finite vector $C_F$ of boundary letters is sent to a permutation of itself given $H_a$. The backward dependency cone touches that plane through exactly one current path per output, with all other data strictly inside. The inverse update has the same property with C and L exchanged. For example, solving the old lag from the next letter with the current fixed preserves neighbor permutivity because the forward equation is separately bijective in the lag and in each neighbor.

Write $\mathsf h$ for conditional Shannon entropy. By stationarity,

$$
\mathsf h(C_F\mid H_a,L)
=\mathsf h(W_+ C_F\mid W_+H_a,W_+L)
\ge\mathsf h(W_+ C_F\mid H_a)
=\mathsf h(C_F\mid H_a).
$$

The opposite inequality is automatic. Equality gives two facts. First C and L are independent conditional on $H_a$, by exhaustion of finite vectors. Second, the conditional law of $W_+C_F$ given $H_a$ equals its law given the smaller translated conditioning field, since equality in conditioning for a finite alphabet is conditional independence. Thus $W_+$ sends every variable on $(H_a,L,C)$ centered given $(H_a,L)$ to a variable centered given $H_a$. First use finite F, multiplying its indicator tests by functions of the conditioning field and subtracting their conditional means, then use density. The reverse statement holds for $W_-$ with L and C exchanged.

**Split the missing information.** Expand $f-P_H f$ into successive orthogonal differences from $H_b$ to $H_{b-1}$ for $b=a,a-1,\ldots$. These fields exhaust the world. In each difference split off its mean given $H_b$ and that plane's lag. The remainder Z is sent by $W_+$ to a variable orthogonal to $H_b$, hence to H. The split-off mean Y is centered given $H_b$, and also given $H_b$ and that plane's current by the first fact. It is sent by $W_-$ to a variable orthogonal to H. All the pieces are mutually orthogonal before translation. Projecting $W_+ f$ off H leaves at least the sum of the squared norms of the Z pieces, by taking inner products with their orthogonal translates. Do the same with $W_- f$ and Y. This proves the inequality.

## 2. Exact normalized waves are already present in distant matter

Take $d\ge2$. Suppose a square-integrable scalar f of both complete microscopic slices satisfies

$$
(T+T^{-1})f=2Af,\qquad A=(2d)^{-1}\sum_j(X_j+X_j^{-1}).
$$

No hypothesis is made on the aperture, output alphabet or regularity of f. Then f, **and all joint information carried by all such observations everywhere and at every time**, is measurable in

$$
\mathcal T_e=\bigcap_{a\ge0} H_a
$$

for every direction e satisfying §1. The intersection uses completed sigma fields. For each translation of each observation the same equation holds, so it suffices to prove the assertion for one f.

**Proof.** Use the spectral theorem for the commuting translations and T. The measure of f is supported on $\cos\theta=c(k)=\sum_j\cos k_j/d$. Away from $c=\pm1$ split the two sheets with $\theta=\pm\omega(k)$, $\omega=\arccos c$. On each,

$$
|\nabla\omega|^2=\frac{\sum_j\sin^2 k_j}{d^2(1-c^2)}\le1/d.
$$

Fix $1/\sqrt d<v<1$. On a sheet use a smooth spatial cutoff $\chi$ valued in $[0,1]$ away from both endpoints. The spatial Fourier coefficients at $|n|>vt$ of $\chi e^{\pm it\omega}$ are $O_N((|n|+t)^{-N})$ for any N. Divide the phase by $|n|+t$ and integrate by parts along its gradient divided by its squared norm. The normalized gradient is bounded away from zero and the derivatives needed are uniformly bounded. Thus discarding the tail costs $o(1)$ in operator norm, including for singular measures.

Approximate the fixed sheet component by a finite cylinder in $L^2$. The cutoff multiplier has norm at most one. Its truncated action on this cylinder shifted by te is eventually in $H_a$. Now exhaust the sheet away from the endpoints. On the endpoint atoms T acts by a fixed sign, so approximate those components by cylinders directly. It follows that both distances on the right of §1 tend to zero. That proves the assertion. The speed inequality alone would not have proved it.

**Consequences and limits.**

1. Triviality of one such tail forces every exact reading to be constant. This covers independent sites and finite-dependence ensembles under the stated stationarity. A nontrivial tail is possible, for example in [diagonal trains](BEAMS.md) with shared plane data. Even perfect remote predictability does not give a physically constructed receiver.
2. The entire exact wave factor has zero **spatial** entropy density. For a finite partition of the output, tile a large cube with its translates and call this list B, with the original two-slot cube A. In decreasing lexicographic order beginning with the chosen axial coordinate, the conditional entropy of each input letter pair given earlier pairs and B is at least its entropy given the whole infinite earlier half plus earlier sites of the same plane. Indeed B is already measurable in just the strict half. This last entropy is the input entropy rate by the chain rule and finite truncation of the earlier sites, with negligible boundary. Hence $I(A;B)$ per unit volume tends to zero. Also $H(B\mid A)$ per unit volume tends to zero by fixed-window approximation of a finite partition, conditioning and then enlarging the window. Thus the rate for B vanishes. This allows positive temporal novelty at a single site. It excludes faithful recovery of a positive spatial entropy density by **any** such collection. A field of spatially constant bits in two independent time slots that swap under the binary law illustrates the converse failure. The tail contains the slot order, but a bounded spatially constant exact wave must be constant over time.
3. In one dimension a local difference can travel at unit speed and violate the conclusion. On a finite torus every infinitely lifted half-space sees the whole configuration. Time-dependent preparations and an extra log carried by the observer can change the hypothesis about the observed variable.

## 3. A finite accuracy test

Let f be measured in a graph ball of radius R on the two slices. Set $\delta=\|(T+T^{-1}-2A)f\|_2$. With $t\ge2$, $u=8$, $G=1+(u+1/u+2d-2)/d<u$, one has

$$
\|f-P_{H_a}f\|_2
\le\sqrt{2}\left[2u^{a+R+1}(G/u)^t\|f\|_2+\binom t2\delta\right].
$$

Indeed use $S_{-1}=0,S_0=1,S_{j+1}=2AS_j-S_{j-1}$, so $\|S_j\|\le j+1$. Up to an error of norm at most $\binom t2\delta$ by summing the forced recurrence,
$T^{\pm t}f=S_{t-1}T^{\pm1}f-S_{t-2}f$. The sum of absolute stencil coefficients of $S_j$ weighted at offset z by $u^{-z\cdot e}$ is at most $G^j$, by the recurrence and multiplicativity of the weight. After shifting by te only terms with $z\cdot e\le a+R+1-t$ might need data outside $H_a$. Their total coefficient bound is $2u^{a+R+1-t}G^t$. Use stationarity, the triangle inequality and §1. The estimate is not optimized.

Consequently an RMS innovation bounded below by a fixed fraction of the RMS signal at depth $a\ge0$ requires relative defect at least of order $(a+R+1)^{-2}$, choosing t a sufficiently large multiple of $a+R+1$. It holds without a product preparation. It quantifies one reading at fixed resolution in mean square. A decoder using arbitrarily small digits of an approximate real reading could see other information.
