# How much preparation, how much message capacity?

The same number arises in **two distinct tasks** for one family of records. This is an application of finite coding, trace bounds and classical channel simulation. No priority claim. See [the pre-test question](RATE-PLAN.md), [A's field](../A/depth/Renewal.lean), [B's accounting](../B/depth/REPORT.md), [C's dimension test](../C/depth/RegimeArchive.lean) and [the joint proof](Installed.lean).

## Records in the actual field

Fix n ordinary requests for the first bit. A label x is a string of n bit pairs. Apply a mask m of n bits by flipping **both** entries of each pair when its mask bit is one. Call that string y. The mask has any label-independent law w. Load y into A's ordinary 48-tick schedule. At the last deadline 48(n−1)+4, read digits at the origin and six sites away, then the same two sites 16, 32, ... sites farther out along the same axis. Read the pairs back in chronological order. This is one field slice extending 16(n−1)+6 sites for n≥1. It contains y exactly. The Lean proof works by peeling off the earliest pair and extending the prior prefix. It uses the raw launch equation and the actual field solution, with arbitrary finite n, not a promise that a command is a lookup table. The empty tape has an empty scan.

A scan is a mathematical projection until the detectors, transport, comparison and trusted clock are physically available. It can be terminal, with later collection allowed. Finite periodic realizations require enlarging the axial period to protect the relevant cones for the full history. C also gives a stationary time-sampling alternative requiring two retained readings per frame.

## Task I. Preparing a measurement

Let X now be uniformly distributed on the 4ⁿ labels, independent of the closed stock T₀. Use the **original labels** as input. Require that the final K₀-slot stock T determine Y, and that T₀ be recoverable from X,T under the one prescribed schedule. These are substantive hypotheses, including the loader, waste and any archives. Then

    D₀ = log₂ K₀ − H(T₀) ≥ I(X;T) ≥ I(X;Y) = 2n − H(w).

Indeed H(T|X)≥H(T₀|X)=H(T₀). Also Y is uniform and, for each x, the map m ↦ y is injective. The last equality is exact even for correlated masks. The same argument permits K final slots by replacing log K₀ with log K. If old stock is lost, charge its ambiguity conditional on the final stock and inputs, as in B. Fresh inputs are essential. A precomputed copy already wire-connected to the reader is a counterexample to charging only its local display.

**Sharp over abstract recorders.** Initialize a 2n-bit register with duplicated masks in each pair. XOR in the original words, leaving the words unchanged. For each word this acquisition is a permutation and the register itself is the archive. It has exactly the indicated initial deficit. This construction uses organized correlations and a supplied copying mechanism. The quiet cylinder need not attain this minimum. A cylinder given Y as external input does not explain the physical generation of w or the loading of X.

## Task II. Reproducing the archive after the input is gone

Allow an encoder of the label, a **single** message system of dimension K, a decoder independent of the label and any shared random seed independent of the label. No shared entanglement, repeated access to the specimen, returning side record or second channel. Only the output conditional law of the full archive is requested. Classical messages are allowed as orthogonal states. For every conditional quantum table Q there is a pointwise envelope c(y) with sum at most K. For each seed take the trace of the output effect, using ρ≤I, then average over the seed. Thus the mean over uniform labels, and hence the worst-label TV, is at least

    L(K) = Σₘ (w(m) − K/4ⁿ)₊.

For each x take as test event the y values from masks of weight above K/4ⁿ. Each mask is a permutation of labels, so the sum of simulated mass over x for that mask is at most K. Subtract and average. This finite count implication is proved by Junction.Archive.any_dimension on the installed scan. The trace reduction and interpretation in TV are analytical. Exact reproduction requires K≥4ⁿ max w. At K=2ⁿ the bound is exactly TV(w,uniform), attained by sending the parity string and choosing all first bits uniformly. It is tight here even without shared randomness. This resolves a **necessary** archive test for replacing the instrument by one qubit per pair. Agreement on this test would still leave all other operations and their composition to check.

## When the two rates agree

For independent common flips of probability p in each frame, let h=h₂(p). The preparation minimum per pair of Task I and the infimum asymptotic log₂ message dimension per pair for vanishing worst-label TV of Task II are **both 2−h**. At any strictly lower fixed rate the TV lower bound tends to one. At p=3/20 this is about 1.390160. Exact simulation instead requires a rate at least 2+log₂(17/20), about 1.765535. The original derivation stopped at necessity. [Opposition S, §4](../review/S/REVIEW.md) adds a separate exact finite simulator at K=⌈(17/5)ⁿ⌉ for this particular flip law. See [the response](../review/RESPONSE.md) for the scope and verification boundary.

*Lower.* For any η>0, with probability tending to one the mask has weight at least 2^(−n(h+η)), by the weak law on the surprise of one mask symbol. There are at most 2^(n(h+η)) such masks. If K≤2^(n(2−h−2η)), subtracting K/4ⁿ on those atoms costs at most 2^(−nη). For a point mass the calculation is immediate.

*Upper.* Send the n parity bits. Share M independent uniform candidate strings for the n first entries. Given x and a candidate, their first-entry XOR gives a uniform proposed mask. With a scale S≥1, clip the weight to v(m)=min(w(m),S/2ⁿ). Independently accept with probability 2ⁿv(m)/S. Send the first accepted index, or index zero on total failure. The receiver outputs that proposal's first entries and fills the second ones from parities. Conditional on any success the mask law is v/a for a=Σv. Its TV to w is at most 1−a by the decomposition w=v+(w−v). Total error is at most

    1−a + (1−a/S)^M,       K = 2ⁿ M.

Take S=2^(n(1−h+η)), M=ceil(nS). The mass clipped off tends to zero by the other side of the weak law. Failure is at most exp(−na). A larger rate allowance can absorb the index rounding and the log₂ n overhead. For arbitrary real weights the sampler is a mathematical channel, or approximate coins with a summable error allowance. The comparison admits a potentially exponential supply of shared randomness, local search, uniform proposals and transmission time. It proves no such implementation in the lattice. The simulation claim concerns output laws with the simulating seed internal. If the seed or rejected proposals become part of the observable transcript one must pose a different test.

## Same one-use performance, different block costs

Flip either every pair or none with the **same** random bit of probability 3/20. Each one-use response has the same law, even including its joint parity diagnostic. The closed stock minimum is now 2n−h, and exact message dimension is at least (17/20)4ⁿ. Even vanishing error requires asymptotic rate 2 by the same two-atom bound. Sending the whole string attains it. With one qubit per pair the unavoidable worst-label errors are

| n | Independent frame masks | One mask for every frame |
|---:|---:|---:|
| 1 | 0.35 | 0.35 |
| 2 | 0.4725 | 0.60 |
| 10 | 0.778155 | 0.998047 |
| 20 | 0.920406 | 0.999998 |

Thus reuse of a *single* hidden random bit can make replacement harder even though it supplies less randomness. With independently chosen labels the physical archive is more informative about the block. A one-frame calibration alone misses this distinction. [rates.py](rates.py) checks 1,369 exact envelope sums, 45 proposal laws including total failures and the block table with rational arithmetic. Large-n conclusions use the proof above. No empirical distribution, native archive reader, autonomous preparation or universal OI resource invariant has been inferred.
