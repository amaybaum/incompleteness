# What one reversible contact setting can reveal

**Goal link.** #2170, #1973 M1–M5. Test one physical implementation across A–D. The carrier dynamics are deterministic. The user of the experiment supplies preparations and commands. The theorem about this implementation concerns those available control options. It is not a statement that the world manufactures such a user. The word “reverse” below refers only to changing the sign of one drive.

## 1. Same site, same deadline, one altered instruction

Take the short schedule in [A](../A/first/FIRST.md), transverse circumference four, axial integer coordinate w, a flat background of digit 3 and the rounded update on two consecutive slices. At axial positions −3 and 3 load bits U and V. A stripe of amplitude h at w adds (−1)^j h on the four sites (−j,j,w) modulo the transverse circumference. Digits are taken modulo eight. The clock and synchronous drivers are supplied.

| Tick | Prescribed operation |
|---|---|
| −5 | Quiet current slice, with a quiet preceding slice |
| −4 | Unit stripes at −4, −2, 2, 4 |
| −3 | Stripes of amplitudes 1−U and 1−V centered at −3 and 3 |
| 0 | Request U using stripe amplitudes (+1,−1,+1,−1) on the four sites in the axial list above, or V by reversing all signs |
| 4 | Observe digit 4 for bit 0 or 3 for bit 1 at the origin |

For the **additional query**, take the U command and change its +1 to −1 at just (0,0,2). Keep the other fifteen contacts. No new port, changed data, later deadline or interpreting calculator is needed. Independent control of one polarity is a new right if an earlier apparatus can only switch its whole command. All other local data and phase conventions must be held fixed.

| U,V | U request | V request | Extra request |
|---|---:|---:|---:|
| 0,0 | 4 | 4 | 3 |
| 0,1 | 4 | 3 | 4 |
| 1,0 | 3 | 4 | 3 |
| 1,1 | 3 | 3 | 3 |

Thus the new digit 4 is exactly the event U=0,V=1. [Junction.complete_cone](Junction.lean) checks this full four-by-four transverse raw calculation by kernel reduction. At axial index 8 the fourth pre-request and fourth post-request layers reach down to index zero, never below. An artificial boundary cannot enter the calculation. Markers are loaded onto a constant background, a fixed point of the undriven update. The earlier port-only theorem starts at the two slices of the request. The application after a history uses A's clearance argument separately.

**Search and adverse evidence.** [search.py](search.py) and [search.json](search.json) count the precise searches. A signed-row test ranges over 6⁴ additions with and without seven center values, reporting exits from the lift separately. Direct modular tests at L=4 range over all 8⁵ full-stripe choices on those five positions. Single-site changes at times 0 through 4 on the same sector within the radius-four cone give 728 choices on each ordinary request. The remaining sites cannot affect the endpoint by locality and sector parity. Flipping one through four of the sixteen signs gives 16, 120, 560 and 1,820 masks relative to the U command. Only one of the sixteen single flips gives the last column. None of these particular searches yields exact parity or its complement at the literal code. This does not exclude other patterns, including separate amplitudes at several individual sites. The single-flip test is sufficient for the claims below.

**Cost of enlargement.** An independent raw replay in [bench.py](bench.py) checks 32 following ordinary trials for each preceding command type. Both slices in the radius-seven axial window at −6 and −5 of the next trial were quiet in 32/32 after the ordinary U command, 0/32 after the probe. At the next deadline 32/32 versus 11/32 were correct. The latter breaks the short renewal certificate. It does not exclude repair. Use the enlarged query on a final trial of a batch, or pay again for a fresh setup. An early failed replay inverted the same site at the preparation tick as well. The corrected test changes only tick zero. The setup and trial counts are explicit in [bench.json](bench.json).

## 2. A test for the one-qubit interpretation

Encode independent uniform bits i,j as U=i XOR g, V=j XOR h. Supply noise independent of the labels and query, with marginal flip probability 3/20 on each side. Set b=P(g=h=1), so the weights on 00,01,10,11 are 7/10+b, 3/20−b, 3/20−b, b. The entire interval 0≤b≤3/20 is allowed. Both ordinary accuracies are 17/20. Under each parity mixture either single digit is uniform. Even an unknown bias in the shared flips does not affect the ordinary scores. These two readings alone have the real-plane qubit representation in [C](../C/first/FIRST.md).

Use the extra output bit U OR NOT V as a guess for **equality** of i and j. For equal flips this succeeds on three of four labels, and for unequal flips on one of four. Its accuracy is 3/5+b. With balanced labels the squared biases for i,j and equality sum to

    2(7/10)² + (1/5+2b)² ≥ 51/50 > 1.

For any unassisted single-qubit encoding the three nonconstant orthogonal sign components of its four Bloch vectors have total squared norm at most one by Parseval. Each binary effect reads a projection of norm at most one, and the constant part cancels. Convex mixtures with a label-independent shared seed obey the same bound. Equality differs from parity only by sign. Thus no such one-qubit representation accommodates the three tests, for **any** b in the interval. Independent extra carriers carrying label information, including pre-shared entanglement used in encoding, require a different dimension claim. The tests concern a proposed encoding, not every subsystem that could be realized in this lattice.

At the weakest separation b=0 the separating linear statistic 7β₀+7β₁+2β₂ is 10.2 versus at most √102 by Cauchy–Schwarz. Here β is twice accuracy minus one. A uniform TV tolerance below (10.2−√102)/32 on each labelled query distribution still leaves a violation. This can be TV on (label, response) with the common uniform label law, or a uniform conditional tolerance for each label. Unlabelled response frequencies alone can be matched by a constant state and a different biased coin on each query. Count all failures. [frontier.py](frontier.py) verifies disjoint, common and independent flip cases. The mixture and real-vector interpretation are analytical.

## 3. Install two stations and a first record

Use two stations at axial 0 and 128 in a 4×4×256 periodic lattice. The first station runs twice, 48 ticks apart. Its first inputs both give the early sign r. Choose the U direction for that first read. The second inputs are U,V. In sign equations bit 0 denotes +1. The distant station is fresh on the second cycle and its inputs give the two possible signs b_Z,b_X. The two commands are issued at the same tick. Their radius-four output cones are separated. The first sign occurs at positions 0,12,16 at times −44,−8,4 relative to the late requests. The first two precede those requests. The last is beyond their influence. [bench.py](bench.py) checks all 32 input scripts times three local commands times two remote commands on the full two-slice raw evolution. This is a travelling physical distinction. Archiving it together with the readings requires additional access. Merely declaring it stored in an external data set would not prove a native recorder.

One may thus prepare a concrete family of response tables at the same station that supports the first test. This installation **replays outcomes** of a proposed history experiment. It contains no derived optical phase, controlled marker unitary or physical Born rule. Distributed input loading and a common clock still cost resources. The exact ports and time of the experiment must be within the observer's construction powers for the following rejection to apply.

## 4. Six directly countable cells

Use D's raw benchmark with phase x=+ or −, remote query y=Z or X, local second response a and remote b. Put V₀=c=4/5, D₀=s=3/5, μ=V₀ c=16/25 and d=D₀ s=9/25. The four **target** joint laws on signs are

    p_xZ(r,a,b) = (1+b V₀ + a μ + ab c)/8,
    p_xX(r,a,b) = (1+a μ − rab x d)/8.

They are predictions to test, derived within the stipulated quantum comparison in [D](../D/first/FIRST.md). Write W=b for Z and W=−rb for X. This relabelling uses the fixed earlier record in the final comparison. The ordinary commands yield U or V, respectively. Hereafter use bits for W,U,V. Write qᵧ for the chance that the extra query gives digit 4. The installation enforces qᵧ=P(U=0,V=1|y).

**Critical assumption.** Within each y there is one law of (r,U,V,W) for all three local choices. The choices can be made after the preparation. The causal separation, prescribed response functions and independent local choice justify this assumption for the specified launches. We allow the two y values to have arbitrarily different hidden preparation laws. This relaxation admits a statistical cause for an apparent distant dependence. It does not license faster-than-light communication.

| Estimated event | Context | Target |
|---|---|---:|
| A = P(U=0,W=0) | +, X | 0.50 |
| B = P(V=0,W=0) | −, X | 0.32 |
| C = P(U=0,W=1) | +, Z | 0.01 |
| D = P(V=1,W=0) | −, Z | 0.09 |
| q_X | extra, X | unspecified |
| q_Z | extra, Z | unspecified |

In the X ensemble the first event implies either the second event or U=0,V=1. In Z that last event implies one of the two mismatches C,D. Hence

    A − B − C − D ≤ q_X − q_Z.

The left side is 0.08 at the target. This is a measurable inequality. It needs no cross-setting identification of hidden samples between Z and X. [SixCells.lean](SixCells.lean) includes the kernel-checked contact calculation through the flag identity and verifies the event inclusions and the finite histogram bound.

## 5. Sharp trade between matching the target and revealing the setting

Let ε bound worst-context raw triple TV from the four target laws. Let σ bound the TV between the two remote contexts of each ordinary local (r,a) marginal. Let δ bound |q_X−q_Z|. The least achievable ε in the **prepared script class** allowing arbitrary y-dependent input laws, for σ,δ≥0, is

    max(0, (4/25−2δ)/8, (4/25−2δ−2σ)/4).

The event inequality gives the first nonzero lower bound. For the second use B's parity comparison. In each y let Rᵧ=P(U=V). Then 1−Rᵧ=2qᵧ+P(U=1)−P(V=1). The sum of the four target win probabilities is 79/25. Replacement wins can reach at most 3+R_Z−R_X, hence at most 3+2δ+2σ. Each win rate differs by at most ε. This proves the lower bounds. [PortBudget.lean](PortBudget.lean) checks the integer implication with marginal charges. The TV translation and the following sharpness proof are analytical.

**Attainment with equal ordinary marginals.** Write G=4/25, t=min(1,2δ/G), e=(1−t)G/8. In the two target formulas change just the last coefficients c,d to c−4e, d−4e respectively. This costs 2e TV per context and leaves the local marginal unchanged. Couple U,V separately in each W bin, using minimum agreement at Z and maximum at X. The binary intervals in [B](../B/depth/REPLACEMENT.md) give R_Z=c−4e, R_X=1−d+4e, so q_X−q_Z=tG/2. Draw r independently fair in transformed variables. The joint law of (U,V) at each y is fixed by these agreements and common marginals. Supply both potential W values by drawing from their respective conditional laws given U,V with common arbitrary completions on null rows. Convert back to b_Z=W_Z and b_X=−r W_X in signs. The resulting scripts differ in TV by tG. When t=0 one shared law achieves ε=1/25 with fully independent choices. When t=1 the table fits exactly and the flag rates are 1/10 and 9/50.

**Attainment with marginal variation.** Use the original target. In Z increase each mismatch cell C,D by e within its own remote stratum, preserving W. In X decrease A and increase B by e in the W=0 stratum. All these moves are feasible for 0≤e≤1/50. In Z couple the answers to maximize the flag within each W bin. In X minimize it. This gives q_Z=1/10+2e, q_X=9/50−2e, ε=e and σ=2e. Again r is fair and independent in transformed variables. Mix this law with the previous one at weight min(1,σ/(2e)) on this law when e>0. The flag difference remains fixed, the ordinary mismatch meets the allowance and the resulting TV upper bound meets the lower bound. For e=0 use the first construction. This proves the formula. Restricting to rational coefficients permits finite seeds, with arbitrary reals understood as preparation laws or limits. [cells.py](cells.py) checks 81 exact rational points. [frontier.py](frontier.py) checks the common conditional completion construction. Its first version assumed every conditional bin existed. At the exact endpoint one bin has zero probability. The revised rule supplies an arbitrary fair unused answer on that bin without conditioning on a null event.

These are statistical optima for the stated menu. A richer station can recover both departing digits during ordinary reads. Joint access to U,V raises the minimum setting distance for an exact fit to 4/25 by B's agreement theorem, attained here by the first construction at t=1. If launches also depend on the local command, assign the requested outcome according to each target law and choose the unasked answer freely. On the extra command choose a common flag distribution. All raw ordinary tables and equal flag rates can then be achieved without the common-within-y assumption. That loophole is real. An unrestricted detector need not implement this contact truth table either.

## 6. How to try to invalidate it

Use six equally likely contexts in fresh randomized blocks, including the two extra commands. Award one for occurrence of A or the Z flag in its context, and for **nonoccurrence** of B,C,D or the X flag in theirs. Require valid, preassigned records also for the negative cases. Missing or invalid trials score zero, never a win by silence. This can only decrease the score relative to a completed script. The mean score is at most 2/3. Exact target triples with an unchanged flag give 0.68. With a conditional mean bound per block and independent context sampling as specified, the bounded-variable Hoeffding martingale inequality gives a one-sided tail at most exp(−2N/150²) at threshold 2/3+1/150. At 51,809 blocks it is below 1% on either side for those two simple mean bounds. A finite protocol must preassign outcomes for failures, bind the first sign before the settings, audit time/choice correlations, protect the distant cones and reset or replace perturbed stock between blocks. If calibration or selection could shift each hypothesis by κ in score, replace 1/150 by 1/150−κ when positive. No experimental data were collected. The flag is a proposed microscopic intervention, with no established optical implementation. This test can reject the candidate script mechanism. It cannot reject OI as a whole or identify quantum mechanics uniquely.
