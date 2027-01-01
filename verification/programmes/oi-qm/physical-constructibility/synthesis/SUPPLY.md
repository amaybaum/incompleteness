# Which score pairs are possible when the apparatus is imperfect?

This is a conditional resource theorem for **transparent export at one cut**. There are three distinct supply models below. In particular the smooth boundary is a consequence of specifying an entropy budget. There is no evidence the world imposes such a budget. All logs are base two and all systems in the proof finite. There is no single finite bound on equipment.

## 1. The units and physical assumptions

Use the [source-preserving map on differences](../receiver/CAPACITY.md), an apparatus on n sites, variation space V, dimension v and paired cost k. The random variables are S (the full source, uniform on the benchmark stock), E (initial apparatus), Z (the entire exported state). Initially take E independent of S. Use the smallest affine hull containing its support. The source is required to evolve passively, for every admissible joint start, at the cut. Linearity extends this identity to the product of the affine hulls. Differences give $Z=MS+NE$ up to an offset, with N injective on V, and at most $2^k$ distinct translates of $NV$ by $MS$. This counts all hidden registers and any discarded apparatus. Later decisions can use Z and independent resources. Reopening the source or consulting an omitted initial reference is a new experiment.

Charge preparation in either of two ways, separately from volume, time, layout, clock and total fixed checks.

$$
b_{\rm av}=k+v-H(E),\qquad
b_{\rm pk}=k+v+\log_2\max_e \Pr(E=e).
$$

Both reduce to k for uniform affine stock. A uniform apparatus on all slots also has k = 0. The new terms measure deviation from a uniform distribution on the affine hull, on average or at its most probable word. For this interpretation they are resource measures, not externally inserted gates or costs in energy. Since $k+v=n+\tfrac12\operatorname{rank}([\, ,\,]|_V)$, artificially enlarging the hull cannot make either cost smaller. Under closed affine symplectic preparation both costs are invariant and independent stocks add. Projecting to fewer sites cannot increase them. The new constraint rows are old constraints supported on the retained sites, so k cannot increase. The uniform reference projects to uniform with equal fibre sizes. Entropy lost in discarding is at most the log fibre size, and a fibre probability is at most its size times the largest original atom. These arguments say nothing about a nonlinear filter, free loading or recycling conditioned on uncharged outside records.

The [review extension](../review/CORRECTIONS.md) proves an exact balance on actual correlated supports. In the original argument for correlated supply a sufficient version requires the same passive identity on the **product** of allowed directions, established separately, with a common apparatus hull. Replace $H(E)$ by $H(E\mid S)$ and maximize the conditional atom over all source starts. This charges apparatus information about the source. Mere support on a smaller set of correlated pairs does not license the product argument.

## 2. Two bounds with sharp equality

Let U be m independent fair source coordinates, including the possibility of $m=2$ with X and Y. Put both guesses in one report $\hat U$ and denote its full binary error word by D. For the polygon and entropy regions require a definite word on every assigned trial. Misses are addressed separately. The upper estimates even allow arbitrary decoding of the entire exported state.

**Average information.** The support size of Z is at most $2^{v+k}$ and $H(Z\mid S)=H(E\mid S)$ by injectivity. Hence

$$
m-H(D)\ \le\ I(U;\hat U)\ \le\ I(S;Z)\ \le\ b_{\rm av}.
$$

For the first inequality, $H(U\mid\hat U)=H(D\mid\hat U)\le H(D)$. The middle step uses the actual information path, also valid for randomized postprocessing with independent coins. Thus $\sum_i[1-h_2(P_i)]\le b_{\rm av}$ for success probabilities $P_i$, using entropy subadditivity. Absolute knowledge cannot be inferred simply by counting physically present bits.

**Peak probability.** For a specified error d, fix all nuisance source bits and the external decoder seed. At most one U can give a given Z and this error, and then at most one E by injectivity. There are at most $2^{v+k}$ available words. Each successful pair weighs at most $2^{-m}\max_{e,s}\Pr(E=e\mid S=s)$ conditional on the nuisance bits. Average to obtain

$$
\Pr(D=d) \le 2^{b_{\rm pk}-m}.
$$

A timeout can earn zero and be omitted from the good list. A herald of probability p with guaranteed complete recovery therefore has $p\le 2^{b_{\rm pk}-m}$. More generally divide the bound by p for conditional hits. This rules out using a rare accepted result to certify good full-trial performance. It does not prove every herald can be built. For the entropy inequality complete any missing guess by an independent convention, which can only improve full-trial hits but need not preserve their exact values. Do not apply the exact word regions to a different failure alphabet.

**Lean.** [Paid.lean](Paid.lean) imports the scoped Capacity module. Its theorem paid checks the injective count with natural weights and the earlier sign-rectangle bound together. Use one representative per coset, the full V and its radical, good pairs for the specified error, and the decoder followed by adding that error. Repeated input weights are carried by a weight function. The conversion to normalized probabilities and the entropy argument are on paper. The linear-algebra instantiation has the same qualifications as [Capacity](../receiver/CAPACITY.md).

## 3. Exact two-record regions, with joint score

Use the [77-vertex instrument](RETURN.md) at T = 6 with its finite protection and two mandatory physical output currents. The same construction also operates C and H on those currents. On the baseline 59-check subspace draw the two calibration errors according to any prescribed distribution a. Conditional on these errors use uniform material on the corresponding fibre. The fibres have $2^{69}$ elements. The uncalibrated apparatus has dimension 71. If some errors never occur, take the affine span of the remaining ones. In each case $k+v=71$, since fixing any independent combination of these two check values adds one paired unit per lost dimension. Therefore the actual prepared field has
$$
b_{\rm av}=2-H(a),\qquad b_{\rm pk}=2+\log_2\max_i a_i.
$$
The error law is identical on every XY. The physical currents themselves realize the bounds, without a decoder, layout lottery or choice of port after seeing the command. This is a **supply hypothesis**. Arbitrary likelihoods do not arise from fair independent blanks under the graph rule. Real-valued probabilities below denote mathematical ensembles. Dyadic ones require only finite sampling *if* such correlated loading is supplied.

For an error distribution ordered as 00, 01, 10, 11 the entries are
$$
a=(j,\ A-j,\ B-j,\ 1-A-B+j),
$$
where j is the probability both records are correct. Require all four nonnegative. The following are exact for the indicated material menus with sufficient hardware. The outer results hold on arbitrary symplectic transparent installations with the same information path, the witnesses on a single layout. A narrower budget also restricting material correlations need not attain them.

| Menu | Exact additional test on a | Exact marginal region |
|---|---|---|
| Uniform affine support, k at most 0, 1 or 2, direct affine currents | Uniform on an affine set of at least $2^{2-k}$ cells for $0\le k\le2$ | 1, 5 or 9 grid points respectively |
| Average cost at most b | $H(a)\ge2-b$ | $h_2(A)+h_2(B)\ge2-b$ |
| Peak cost at most b | $\max_i a_i\le c=2^{b-2}$ | $0\le A,B\le1$, $\max(A,1-A,B,1-B)\le2c$, $|A-\tfrac12|+|B-\tfrac12|\le c$ |

For the first row voltage errors are affine on a uniform binary space. Thus only four point masses, six uniform lines or the uniform plane occur. The peak bound prices them, even for a change confined to their correlation. For the second row independent errors maximize entropy at fixed marginals, and the constructed stock supplies them. For the third, the intersection of
$$
\max(0,A+B-1,A-c,B-c)\le j\le\min(A,B,c,A+B-1+c)
$$
is exactly the two polygon inequalities. The integer version, including achievability of the margins at a common denominator when the cap is integral in those units, is kernel-checked as projection. [Device controls](device.py) independently enumerate 7,314 probability quadruples and 36,099 projected membership tests at denominators 1 through 18. The real version follows directly by comparing each lower with each upper endpoint. With unrestricted exact weights the regions are already closed. Dyadic loading gives their closures by approximating an interior mixture with the uniform error law, including the isolated uniform point at b = 0. No free convexity or randomization of physical controls is being inferred.

### Why the shape matters

At b = 1 the peak menu gives the useful triangle $A+B\le 3/2$ while the uniform-affine menu at k = 1 permits only the centre and the two useful endpoints. The average menu admits equal accuracy about 0.8900, solving $h_2(A)=1/2$. The one-qubit comparison has diagonal $(1+1/\sqrt2)/2$ or about 0.8536 and the same useful axial endpoints. The curves disagree. For c = 3/8 the peak menu has separate axis caps at 3/4 and a sum cap at 11/8 in the useful quadrant. All these controls concern **two records of two assigned bits**. They are not a test of quantum mechanics on a one-qubit input. No hypothesis here limits all apparatuses to one unit of preparation. Unlimited independent clean supplies remove this price. Even a full two-record square is compatible with the selection failure.

## 4. Boundary tests

- With a prescribed favourable slice of a uniform supply, selection of probability p can raise the peak budget by at most $\log_2(1/p)$ using the old hull. Two exact checks from the uncalibrated twin stock cost a factor four. Actual selection and retention of a flag are separate physical tasks.
- Fair equipment **marginals** alone do not protect records. For example a source bit copied into an otherwise uniform exterior offset by correlating it with a second fair slot is readable by taking their parity. The identity world is transparent. The marginal charge would miss this. The conditional entropy charge counts one bit.
- A source can have its entire state exchanged into an equally large random receiver under a symplectic swap. The source output can even have the same marginal law as before when both are uniform. It fails pointwise transparency. Disturbance, injection of correlated references and admission of new source contacts all require a fresh test.
- Perfectly blank sides and exhausted equipment are physical opposites. Neither the geometry of the graph nor a mathematical choice of an error law explains which ensemble occurs. The surviving question is whether a specified admissible source of material actually supplies these constraints and usable programs together.
