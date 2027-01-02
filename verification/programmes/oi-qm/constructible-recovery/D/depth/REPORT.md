# D · Which history can be discarded?

[Initial account](../first/REPORT.md) · [Exact independent construction](../orders/README.md) · [General finite resource comparison](TERMINAL.md) · [Four-pair experiment](FOUR.md).

## What is explained?

The same microscopic update admits many input populations. A measured probability for one shot does not fix their temporal law. There is a precise classical explanation for the agreement between a preparation cost and a simulation rate in #2171. In a wider class each comparison uses a different feature of the error distribution. Even at equal volume and equal weights on stock states, the locations of those weights matter.

These statements distinguish three tasks. In the first, a physical detector must deliver its result. In the second, an abstract stock retains information while allowing recovery of its old state given the original label. In the third, a sender simulates **one specified output law** from that label after the specimen is gone. Giving access to the simulator's own seed, allowing a new measurement after the message, or saving a reference to the actual error can change the answer. We infer no quantum dynamics from a successful simulation.

## Correlated common masks

For frame i let Xᵢ be a uniform pair of bits. In this section the n pairs together are uniform and independent of apparatus and masks. A word M of n bits, with arbitrary joint law wₙ, toggles both entries of frame i when Mᵢ=1. The full output Y is a permutation of the label X for every fixed M. For fixed X distinct masks give distinct outputs. Write N=4ⁿ. All the following costs are in bits. The label, loading and preparation must be included on the same side of the accounting boundary.

* **Mean organization.** Start with independent stock Z on J slots. Require output stock F on the same alphabet with Y readable and Z recoverable from X,F. Then H(F|X)≥H(Z), whence log₂ J−H(Z) ≥ I(X;F) ≥ I(X;Y) = 2n−H(wₙ). Equality holds over abstract recorders by initially duplicating each mask bit into a pair, then XORing X into the register without changing X. This repeats the qualified RATE argument for arbitrary dependence.
* **Peak organization.** For independent stock with input-controlled permutations and a common readout, the least log₂(J max Pr(Z=z)) equals log₂ B = log₂(N max wₙ), attained by the very same register. Each output column can be reached using a maximizing mask by a suitable label. See [TERMINAL](TERMINAL.md) for proof and the distinction from output simulation.
* **Exact output.** With the assistance and observation contract there, K lies between B and 2⌈2B ln(2N)⌉. The rate infimum with zero error at every n is consequently limsup log₂(B)/n. The integer optimum for the independent 3/20 case is ⌈(17/5)ⁿ⌉. For a single 3/20 mask reused throughout the word the exact minimum for n≥1 is ⌈0.85N⌉. Pair up complementary labels (toggle every bit). Give each orbit one uniform listed member and distribute the remaining K−N/2 slots to uniformly chosen orbits, adding the other member. The probability the true label is listed is K/N. In double orbits choose between the two to reduce that success to exactly 0.85, since uniformly picking a member everywhere gives 0.5. The complement is the only other output. The lower bound is B.
* **Vanishing error.** This rate is governed by the upper tail of the actual mask's log weight. Define Zₙ=log₂(N wₙ(M))/n on positive-probability paths. Then

      R = inf{r : for every δ>0, Pr(Zₙ > r+δ) tends to zero}.

  In particular this statement requires neither temporal independence nor stationarity. Precise block proof follows below.

### Smoothing controls both the rate and the error

For any proposed column budget B' between 1 and N define

    L(B') = Σₘ (wₙ(m) − B'/N)₊.

This is the exact least worst-label TV for an *envelope* of sum at most B'. For each x test masks whose weights exceed B'/N. Summing the competing probabilities over x for each such mask gives at most B' by permutation. Average over labels. Conversely clip each row to B'/N and use remaining capacity to refill it, including outputs outside its original support. Total capacity is B', sufficient for unit mass. The row TV is precisely the clipped mass. Thus any dimension-K simulator needs error at least L(K), and the corrected proposal construction in TERMINAL gives error at most L(B') using at most 2⌈2B' ln(2N)⌉ messages. These are different dimension budgets.

For B'=2^(nr), 0≤r≤2, L lies between (1−2^(−nδ))Pr(Zₙ>r+δ) and Pr(Zₙ>r). Taking r with any fixed rate slack proves the formula above, since the logarithm of the overhead divided by n vanishes. Send the whole word if the rate hits 2. A strong converse follows when Zₙ concentrates. It need not hold at every subcritical rate for mixtures. For example the clean/fair stream mixture in the first report has a persistent component that is cheap to simulate. At any fixed interior rate between 1 and 2 the limiting optimal TV is 0.7, because exact simulation of the fair component alone takes 2ⁿ and the clean diagonal gives the matching asymptotic lower bound.

The following four process laws all have the **same entire single-pair channel**. Rates are rounded to six decimals. The first column of costs is the limiting mean stock minimum per pair.

| Process | Mean | Vanishing | Exact |
|---|---:|---:|---:|
| Independent 3/20 flips | 1.390160 | 1.390160 | 1.765535 |
| One persistent flip for the whole block | 2 | 2 | 2 |
| Choose iid 1/10 or iid 1/5 once with equal probabilities | 1.404538 | 1.531004 | 1.847997 |
| Clean with weight 0.7, iid fair with weight 0.3 | 1.7 | 2 | 2 |

For finite mixtures of fixed Bernoulli rates pⱼ with positive mixing weights, H(M) is between n times the weighted mean of h₂(pⱼ) and that quantity plus the finite mode entropy. In mode j, the mixture weight of the sampled word is at least its own component mass times the mixing weight. The probability under this mode of exceeding 2^(nδ) times its component mass is at most 2^(−nδ) by summation. The weak law applied to each component's one-symbol surprise now gives the concentration value 2−h₂(pⱼ) in that mode, including deterministic modes by inspection. The vanishing rate is the maximum of these values and the mean is their weighted mean. The peak exponent uses the largest of pⱼ and 1−pⱼ over modes. Hence all three costs can be strictly ordered despite identical one-frame statistics.

### Restrictions on the possible separations

For group-valued XOR errors uniform on S, N/|S| messages can reproduce the law **exactly** at this integer value iff translates of S tile the group. Every possible output word serves at most |S| labels, so an exact list must cover everything with disjoint translates. A tiling and its uniform random translations give each label uniform admissible errors. [FOUR](FOUR.md) gives a sharp finite comparison even when one permits arbitrary shared classical randomness and a quantum message.

Even for translation noise, fixed statistical organization need not bound exact dimension. In a binary group of order L choose a random half by independent fair inclusion, conditioned on exact size L/2. For any set of k words, at least L/k² disjoint translates can be chosen greedily since each chosen translate rules out at most k² shifts. Before conditioning, the probability that the random half meets all translates of that set is at most exp(−L/(k²2ᵏ)). There are at most Lᵏ sets and conditioning multiplies the bound by at most L+1, since the central binomial count is largest. Thus if

    (L+1) Lᵏ exp(−L/(k²2ᵏ)) < 1,

some half requires more than k outputs. Use k=floor(log₂ L−5 log₂ log₂ L) for sufficiently large L. An exact shared list has to hit every translated support. Even complete uniform calibration of every individual pair can be preserved by pulling this half back from the quotient by the four constant error words repeated across a block. Each fibre then makes each pair uniform, while a projected exact list still has to cover the quotient. A hyperplane half instead needs only two messages. These are manufactured populations with one bit of stock deficit. This is an existential count. Sampler complexity and physical access to a global comparison can grow much faster than the deficit.

## Operational test and physical origin

For the four process laws, two known identical label pairs and two first-bit requests give disagreement probabilities 0.255, 0, 0.25 and 0.15 respectively. Thus distinguishing persistent from independent errors needs no joint field scan **if** the observer can prepare or know repeated inputs, time, store and compare the replies. Without these resources, the complete loaded word of hidden independent uniform labels, even augmented by an independent choice sequence, has the same law under all four noise processes. Adaptive kernels acting on that word alone cannot change this equality. Access to the original specimen or a correlated reference breaks the hypothesis.

More generally for known probes, a deterministic rounded trajectory and any fixed adaptive testing policy define a kernel from the full hidden preparation to transcripts, including all failures. Equal laws of the full retained state **and all future inputs conditional on it**, including correlated witnesses, suffice for equality under every such policy. If every mask word can be decoded by one available experiment on the probes, the largest distinguishing TV is exactly the TV between the word laws by data processing in both directions. Restricted observation may attain less. Conditional laws after observed histories agree only on common positive-probability branches when the joint transcript laws agree. Conditioning can amplify tiny differences. For an event of probability at least a under both laws with joint TV δ, conditional TV is at most min(1,δ/a), by separating the excess within the event using the larger normalizer.

In the 0.7 clean mixture a run of r correct known probes leaves posterior clean probability 0.7/(0.7+0.3·2^(−r)). Conditioning on survival can generate the same bias if survival depends on that record. For an independent source, formation or maintenance measurable in an independent part of stock leaves the future unchanged. A fixed reversible update transports any choice of initial measure. Uniform product stock on finite padded cones is one invariant reference, conditional on the public script, with the restrictions of C. A special clock and functioning hardware can require a very different population.

The uniform base-eight obstruction in the first report concerns deterministic fixed finite cones. An explicit rational alternative is a source of independent 20-state cells with three designated states, or a single such seed reused. This is added material. In a binary supply, group independent digits into five-bit words and accept values below 20, labeling 0,1,2 as errors. Independent retries give failure (3/8)ʳ by r attempts. Conditional masks on success have probability 3/20 and are independent across disjoint blocks. Reuse of one accepted word gives the other law. Expected words per successful draw are 8/5. The selector, clock, evidence of success, rejected stock, references and comparison mechanism need physical accounts. This arithmetic supplies neither an endogenous measure nor an installed generator. The exact implementation of [FOUR](FOUR.md) uses a specified, correlated dyadic stock within the rounded rule. A proof of formation and maintenance of such stocks under that same rule is missing.

## Status and reproduction

[Stock](Stock.lean) proves finite counts and bijective assignment. [Orders](../orders/README.md) proves the sharp integer code core. The spectrum, asymptotic, physical transfer and support proofs are analytical with the separate [coverage boundary](FOUR.md). [channel.py](channel.py) checks ordered two-row tables for all widths 1–3 and denominators 1–5 (906 tables), three extra examples, the subset comparison through b=8 and 69 finite smoothing cases. Rates are numerical evaluations of the formulas, within one unit of the last displayed digit. See [CHANNEL.txt](CHANNEL.txt). These comparisons are conditional. No result selects a quantum sector or supplies its complete intervention set.
