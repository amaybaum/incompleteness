# Can a finite observer test quantum compatibility?

**OI quantum foundations · #2053 successor and #2055 · #1973 · Private decision report · 26 December 2026**

> Yes, given fresh settings, reliable records and a place to compare them. A finite experiment can reject the quantum limit without knowing any outcome of an unperformed measurement. Whether one physical law supplies the source, apparatus and controls is still open.

The central result is a separation. A single operational model can pass the reciprocal disk tests, the calibrated Born probability tests and the CHSH bound under every approved finite adaptive wiring while failing a five-setting quantum comparison. This closes the earlier coexistence question on its specified domain. The model supplies its probability rule and restricts access to the devices. It does not reproduce quantum mechanics on every experiment.

| What changed | Decision significance |
|---|---|
| Five and eight settings | Both comparisons survive independent reconstruction. Five needs fewer labels. Eight needs far fewer trials in the conservative tests here. |
| Global compatibility | Two extra experimental abilities recover the exact quantum criterion for finite binary product expectations. Neither has a demonstrated origin in OI. |
| A necessary correction | The five-setting quantum endpoint is attainable for single signs. Demanding all the proposed two-sign readings at that endpoint would exclude quantum mechanics itself as a control. |
| Three values | Lean closes the signed-table classification and the positive operator step for the specified tests over an abstract ordered field. The two maximal families overlap. Physical selection remains open. |

### Recommended decision

Retain the mathematical results within the scopes below, subject to independent owner checks. Give the completed classification its own verification and originality decision. Prioritize the physical origin of calibrated collective access over adding more measurement labels. Keep N1 apparatus work paused.

No physical experiment, autonomous detector, viable microscopic law or new OI premise is reported. This cycle ends here. Scientific follow-up, literature review and any comparison with the physical programme need separate decisions.


---

## 02  Comparisons  Two finite tests of one common geometry

Each wing chooses one label and records one sign. For labels i,j write Cᵢⱼ for the expected product AB. With unbiased signs the whole law is (1 + AB Cᵢⱼ)/4. Take t ≥ 0. All benchmarks below use one common state or hidden population independent of the chosen setting pair. The score sums over ordered cells without averaging.

| Sign table at scale t | Local range for t | Quantum range for t | Score at t = 1/2 | Quantum cap |
|---|---|---|---|---|
| Five, J − 2I | 0 to 3/7 | 0 to 5/11 | 55/2 | 25 |
| Eight, Walsh H | 0 to 5/16 | 0 to 1/√8 | 32 | 8√8 |

<!-- ROUTE -->

**Five.** Let J be all ones, I the identity and W = 2J − 5I. Then WᵀW = 25I and the score is 55t. For any quantum table the common state turns the binary observables into two lists of real vectors of length at most one, by taking real inner products on the state. Cauchy bounds the score by 25. With Q = W/5 and G = (10I + J)/11, G is positive with unit diagonal, QGQᵀ = G and QG = 5(J − 2I)/11. Acting by Q on a list with Gram matrix G supplies the endpoint vectors.

The local comparison 5J − 13I scores 140t and has deterministic maximum 60. At 3/7 use identical fair constant signs with weight 2/7. Otherwise use opposite lists drawn from a uniform sign word whose sum is ±1. This gives exactly the four probabilities in each cell.

**Eight.** Index by three-bit strings, with Hᵢⱼ = (−1) to the power of the binary dot product. Orthogonality gives the quantum bound, attained by axes and H columns divided by √8. Walsh parity and the sum of squares give local maximum 20. A translated maximizing pair with a common sign attains the entire endpoint table.

A Clifford construction using anticommuting sign matrices on entangled pairs realizes both vector solutions with the required unbiased signs. Independent sign noise fills the intervals. The direct proofs in global/Benchmarks.md require neither named paper.


---

## 03  Comparisons  What survives adaptive use?

Call either half-strength table D. The earlier #2053 menu adds a second, independent source T. Its only nonzero block has rows (1,1) and (1,−1) divided by √2. This distinction changes the answer.

A local carrier has biases z with every pair in the unit disk. A read of k = 1 or 2 distinct labels returns signs with probability (1 + w·z)/2^k. The vector w holds the reported signs times their gains, with sum of squared gains at most one. On a shared source C the density relative to independent uniform signs is 1 + wᵀCw′. Each read consumes its port. Later actions may use its record.

| Permitted supply | CHSH maximum | Guarantee for a binary product table |
|---|---|---|
| D alone, single signs | 2 | Quantum if either side has at most four final settings |
| D alone, two-sign reads allowed | 2 | The same four-setting guarantee |
| D and T, with both kinds of read | 2√2 | Quantum through two settings on either side by this argument. Four remains open. |

### Why the proof covers controllers

Condition first on independent private random tapes and pre-input shared advice. The nonconstant part of each port couples orthogonal sign coordinates. Its squared coefficient sum is at most 1/4 for D and 1/2 with T. This bounds the centered correlation of arbitrary functions of that port by 1/2 or 1/√2, respectively.

The transcript proof follows each party's local order. Pad unused calls. Before Bob queries a port, cut each Alice history immediately before its query to that port. Conditioning on Bob's answer changes just the transition there, after the previous Bob replies are fixed. Summing the changes in forecast variance preserves the coefficient bound. A separate projection proof checks different adaptive orders.

This covers every bounded finite schedule with independent fresh supplies, local memory and no rejected trials. Each local transcript is independent of the opposite external setting. Common hidden device seeds, newly granted access to unused systems, communication and selective pooling are outside the guarantee.


---

## 04  Comparisons  Three, four and five settings answer different questions

For final sign means aᵢ,bⱼ and product Cᵢⱼ the fixed-tape D bound is

> abs(Cᵢⱼ − aᵢ bⱼ) ≤ √[(1 − aᵢ²)(1 − bⱼ²)] / 2.

Put dᵢ = √(1 − aᵢ²). Use left vectors aᵢ e₀ + dᵢ eᵢ and right vectors with component bⱼ on e₀ and (Cᵢⱼ − aᵢ bⱼ)/dᵢ on each eᵢ. At zero denominator use zero, since the covariance vanishes. The extra squared length is at most m(1 − bⱼ²)/4 for m rows. For m at most four, pad to unit length. Interchange wings for few columns. Convexity permits averaging the resulting tables over advice. The covariance estimate itself need not survive averaging.

| Shorter side | Strongest checked result |
|---|---|
| Through three, bare D | Even the full distribution is local. Use three independent hypothetical Alice signs. Bob returns the majority after correcting their signs by the requested matrix entries. Each agrees with the majority with probability 3/4. Omitted parties contribute fair signs. This extension composes through the finite schedules. |
| Four, bare five source | A four-by-five restriction scores 30 against local maximum 28, with coefficients −4 on its four diagonal positions, 2 elsewhere in those four columns and 5 in the last. Orthogonal row axes realize it quantumly. |
| Five by five | D itself exceeds 25. Five on each side is minimal for nonquantum binary product expectations obtainable from this five-source supply, including its two-sign service. |

The two-sign service has a separate two-Alice extension giving locality through two inputs on one side. The majority argument is for bare ports. With T, a two-setting experiment already reaches 2√2.

**Bias matters.** Zero means upgrade a product table to the complete binary law. Arbitrary biased outputs at four settings, and at three with two-sign reads, lack that upgrade in this proof. No setting minimum for all physical theories, all probability tables or the enlarged D and T supply is claimed.

---

## 05  Finite observers  A comparator built from actual records

Imagine two stations that never share an input during a trial. Each keeps the chosen label and the one sign actually returned. Once both signs are fixed they send those records to a common location. A counter there adds an integer and, at a preset total number of trials, a threshold changes a flag. That flag can route a later signal. No table of simultaneous answers is required.

| Fixed resource | Five labels | Eight labels |
|---|---|---|
| Score X per trial | Wᵢⱼ AB | Hᵢⱼ AB |
| Add to counter | 3 + X | 1 + X |
| Trials N | 60,000 | 4,096 |
| Flag at total at least | 243,000 | 5,888 |
| Accumulator and count | 19 and 16 bits | 14 and 13 bits |
| Ordered record log | 480,000 bits | 32,768 bits |
| With local fault and fallback flags | 720,000 bits | 49,152 bits |
| Source pairs including fresh coins | 2,940,000 | 28,672 |

Each packet needs three setting bits and one sign. The log assumes fixed order or predetermined slots. An unordered link needs identifiers. The local controller also needs latches and logic. These are sufficient resource bounds for the specified operations, without a bound on total physical storage, energy or fabrication.

### Inside the supplied world

Use disjoint fresh sources for the target and the two stations’ fair bits. Read one sign from each coin source and ignore its other wing. Eight labels need three bits per station. For five, take eight three-bit groups, latch the first value below five and default to zero if all fail. Keep every trial and a fixed schedule. The mean error allowance for this fallback is at most 12(3/8)⁸, less than 0.01.

A preloaded finite sequence of stages, ready signals, protected latches and a later comparison can replace an external operator during the run. All supplies can be fresh, avoiding a reset of any measured carrier. Their **availability, trusted independence, calibration, timing and causal isolation** are physical inputs still to be explained.


---

## 06  Finite observers  How much can the records establish?

Precommit to one test. Conditional on each completed past, require fresh settings independent as a pair of the current response law, a single allowed quantum strategy for all current choices under the null, and a record in every slot. Under the alternative require the promised conditional score floor. Uniform independent draws give the ideal means. The conditional bounds allow drift, memory and earlier feedback after isolation is restored.

| Conditional quantity | Five | Eight |
|---|---|---|
| Ideal quantum cap on mean X | 1 | 1/√8, bounded by 3/8 |
| Ideal mean on target D | 11/10 | 1/2 |
| Allowed cap and required floor | 1.01 and 1.09 | 31/80 and 39/80 |
| False flag, upper bound in a million | 2,394 | 2,734 |
| Miss, upper bound in a million | 2,200 | 1,995 |

For an increment g between 0 and K, convexity gives r^g ≤ 1 + dg with d = (r^K − 1)/K. A conditional mean cap u gives a tail bound (1 + du)^N / r^T at threshold T. Use r = 201/200 or 21/20 respectively. Reverse X for misses. Two exact rational computations and the Lean induction support the figures. Each error probability is below 0.003 under its own assumptions. These are not posterior probabilities.

**Controls that matter.** A hidden common shift between apparently uniform settings lets a classical device recognize equality. A persistent hidden coin mixing whole runs at t = 0 and 1 leaves the single-trial average at 1/2 but destroys guaranteed detection. Dropouts must receive a local default before comparison, or invalidate the run. Do not condition the guarantees on delivery, repeated attempts or coincidence selection. All systematic error must fit the stated slack.

The 5/11 and 1/√8 singleton endpoints are null controls with identical coin, packet, timing and comparison resources. With only isolated local records the target and a legitimate unbiased quantum control can be indistinguishable. With a reliable comparator the source may still be impossible to build. A common deterministic sampler need not obey separated causal conditions. Finiteness alone settles none of these supply questions.


---

## 07  Global compatibility  A measurement that would connect the settings

> Replace one unknown slot in a batch of identical blank systems. Can one fixed local procedure retain the small response to every possible replacement without adding much noise to any of its records?

A blank gives zero mean for all m individual sign readings. For each tested bias vector z supply two preparations with biases z and −z. A fair hidden choice between them must give that same blank under the whole batch operation. Their old singleton statistics alone cannot establish this.

On n independent slots obtain one centered m-component record X. Its blank covariance K has each variance at most 1 + δ, in units where the sum of n fair signs divided by √n has variance one. Define d(z) as √n/2 times the difference of the two record means with one uniformly hidden replacement. Require every component of d(z) to agree with z within ε.

### What this buys

Choose a separate actual experiment for each z. Populate all slots with independent fair signs selecting its two preparations. Let U be the normalized sum of these tags. The blank law of X is common, U has variance one, and averaging one tagged position at a time gives E[XU] = d(z). Therefore K − d(z)d(z)ᵀ is positive semidefinite. The tags for different experiments never have to be jointly observable.

For errors tending to zero, all tested vectors lie in one ellipsoid, the image of the unit ball under the positive square root of K, with every diagonal entry of K at most one. Conversely any such sector has some quantum realization with arbitrarily accurate finite procedures. Compactness gives the limiting criterion, including singular K.

### The identifying step

Apply this to the actual preparations conditional on each remote singleton sign. When they pass the same calibration and their forgotten mixtures give the common blank, the criterion is exactly quantum realizability of the centered binary table. Indeed K supplies the local vector lengths and its ellipsoid supplies the partner vectors. This is an existence statement about a possible implementation. It grants no procedure to a closed device. A bare postulate of the ellipsoid restates the target.


---

## 08  Global compatibility  Finite controls and a class of failed mechanisms

For the singleton columns the common blank gives these necessary bounds on the two rays.

| Table | Necessary condition | Ideal limit |
|---|---|---|
| Five | t ≤ (5/11)√(1 + δ) + ε | 5/11 |
| Eight | t ≤ √((1 + δ)/8) + ε | 1/√8 |

Pair each column with the corresponding column of the normalized orthogonal score matrix. The average squared directional variance is at most 1 + δ by its trace. The replacement error costs the sum of absolute coefficients. For five, Lean proves the linear relaxation 22t ≤ 10 + 5δ + 22ε, including the hidden-slot moment step under explicit bridge assumptions.

### A positive control with finite batches

In a quantum realization using anticommuting sign matrices, the maximally mixed state is the blank. Probe each collective sign count with a finite sine-shaped window. A discarded result preserves the blank and attenuates off-diagonal terms between adjacent counts by cos(π/N), with N the window parameter. Randomize the order before probing. Measuring every individual sign and blurring the final count would disturb the input differently.

With N = 20 and 625 systems the resulting variance excess is below 54/625 and the five mean error below 1/40. Even the linear bound rules out t = 1/2 at those tolerances. A correction using earlier raw count records and their known channel law gives exact population calibration at N = 16 with **361 systems per batch**, variance below 1.199 in five and 1.304 in eight. These are mathematical controls. Calibration needs separate repetitions and uncertainty bounds.

### Why ordinary use cannot supply it

For the original one-read menu the response is a linear map determined by a transcript score whose expected squared length is at most one, even with adaptive ordering. Axis calibration requires m(1 − ε)² ≤ 1 + δ for 0 ≤ ε < 1. Vanishing errors are impossible on a spanning sector for m greater than one. One label works and loose tolerances can work. This obstruction includes quantum singleton tables confined to the same ports. It rules out an implementation route, without selecting a law of nature.

---

## 09  Global compatibility  A change of apparatus changes the benchmark

The exact limiting thresholds below concern one common replacement procedure on a single wing, with a single blank for all preparations tested. Singleton steering means the preparations left after a single remote sign. Pair steering includes every allowed remote two-sign gain direction. Adding axes requires actual balanced preparations at the unit coordinate vectors.

| Preparations sharing one calibration | Five cap | Eight cap |
|---|---|---|
| Singleton steering | 5/11 | 1/√8 |
| Singleton steering and axes | 1/√5 | 1/√8 |
| Pair steering | 1/√5 | 1/√8 |
| Pair steering and axes | 1/√6 | 1/√8 |

Axes force K to be the identity by positivity. The largest squared length of (J − 2I)w for a two-coordinate unit vector w is six. Without axes, pair steering in five can use K = (4I + J)/5. A finite weighted set of sum and difference directions proves its optimality. Pair transfer needs each pair of opposite outcome vectors to prepare the same blank on average. Averaging all four outcomes is insufficient.

**An important correction.** Even without any transfer assumption, a quantum realization of the five singleton endpoint cannot also provide the full two-sign shared law. A quantitative necessary bound for that larger measurement menu, including its closure, is

> [121 + (√122 − 11)²] t² ≤ 25.

Keep the same state and fixed local measurements across opposite choices. Form the five linear combinations of Bob observables specified by Q. Their second moments sum to at most five. Alice’s singleton response bounds the mean absolute value of each from below. Her extra two-sign read with gains (11,1)/√122 forces a larger conditional value on the equal-sign half of its outcomes. The resulting second-moment cost gives the strict gap. See global/Endpoint.md and review/response.md.

Five such extra Alice settings suffice. Sharpness is open. The full shared law is achievable at least through 1/√6, while eight admits the full shared law at its singleton endpoint. The whole original local preparation body also fails the batch condition for more than two labels. Applying it indiscriminately would change the physical question.


---

## 10  Global compatibility  A second route through exclusive records

For any nonzero finite rectangular binary product score W, let L be the sum of absolute coefficients and B its largest quantum score. Consider conjunctions of actual sign-pair events and a yes outcome of an independently prepared reference. Two entries conflict if one wing requires opposite signs for the same local setting, or if their reference rays are orthogonal.

The construction assigns reference probabilities so the sum is

> (L + observed score) / (L + B).

The sum uses probabilities conditional on the specified settings. Multiplying by the probability of scheduling each setting would produce an entirely different, automatically normalized experiment. Two complementary sign choices in every active cell have equal reference weight, so the formula uses product expectations even for biased outputs.

### Where the number enters

At a maximum over unit vectors, perturb every direction toward a common unused axis. The second derivative gives a positive block matrix with diagonal budgets from the maximizing vectors and off-diagonal block −W. Split a reference vector into row and column contributions and complete the residual Gram matrix. This gives two unit rays per active cell, each with yes probability twice its coefficient magnitude divided by L + B. The explicit construction is in global/Reference.md.

Requiring the sum for each constructed pairwise-conflicting list with both complementary events per cell to be at most one characterizes the finite quantum product tables. A nearest-point separating score detects any exterior table. The test uses quantum references tailored to the score. Invoking all these inequalities by itself supplies no physical reason for the quantum set.

| Independent test | Sum at the excluded point | Additional check |
|---|---|---|
| Five at half strength | 33/32 | 50 entries, at most 35 reference dimensions |
| Eight at half strength | 96/(64 + 8√8) | Independent Walsh comparison |
| Weighted three by four | 121/120 | Every proper rectangular subtable admits a quantum realization |

The last control uses another source. It does not violate the four-setting guarantee on the approved D supply. Independent classical flags respecting orthogonal exclusions satisfy the bound for any bipartite no-signalling law. They cannot discriminate.


---

## 11  Global compatibility  When can the exclusive events be added?

Suppose an apparatus can interrogate the conjunctions while keeping the systems needed for later tests. On every reached branch after earlier negative results, a negative answer to one test must leave the **unnormalized** yes weight of each later conflicting test unchanged. Stop at the first yes.

Each first-yes probability then equals its original standalone weight, by iteration. The outcomes of this one procedure are disjoint and their sum is at most one. With K entries and per-step error η the excess is at most K(K − 1)η/2. At five, η below 1/39,200 preserves the distinction in the absence of other errors.

| Test of the principle | What survives |
|---|---|
| Quantum projective control | Orthogonal event projectors permit the required negative update on the unmeasured composite. Separate destructive readouts and classical comparison do not guarantee this update. |
| Pairwise checks on fresh starts | Fail. Three yes tests can each have probability one half initially. After a no, every other test may certainly say yes. Every two-test check passes but the original weights sum to 3/2. |
| Independent reference alone | Fails. Sampling the reference and the wings separately normalizes each context without realizing a common outcome list. |
| Universal controller using only ports | Excluded for the nontrivial comparisons. This includes fixed independent auxiliary resources under the stated calibration requirement. |

### A support obstruction

At a full-support quantum endpoint the proposed list exhausts probability one. At white noise a remainder must sometimes occur. Every finite transcript possible at white noise is also possible at that endpoint with a fixed input-output controller and the same ancillary rules. Thus an exact remainder cannot have the required probabilities, even for almost surely terminating procedures. The bounded-copy polynomial argument covers more general scores.

This excludes a uniform implementation by ordinary access, including on legitimate quantum controls. It leaves intact the ability to **estimate** separate probabilities with the observer’s counter. A collective instrument acting before the records are destroyed is a stronger physical resource.


---

## 12  Three values  A complete classification for the stated tests

The independent mathematical branch asks which families of signed three-by-three tables can give nonnegative observable record probabilities under specified compositions. Each table has unit mass. Entries may be negative. The two coordinates on each wire belong to the field with three elements.

> The restricted tests pass exactly when every finite independent product passes every global split measurement. This happens precisely when the family lies wholly inside the ordinary family or wholly inside the quantum family.

**Ordinary** means every cell is nonnegative. **Quantum** means the associated trace-one phase-space operator is positive semidefinite in the usual complex interpretation. The disjunction applies to the whole family. The two maximal families overlap. Neither contains the other.

### What the tests actually require

1. The restricted homogeneous tests are all terminal records of the specified finite construction trees with the same table at every input. Start from a pair difference with one skip or a triple with both sums zero on separate wires. Join by an X or Y difference and close by a coordinate or comparison. Earlier marks remain in the event.
2. For distinct tables w,v use the ordered mixed tests with 3nm fresh copies of w and one fresh v. Use m groups of n zero-sum triples for n,m positive, X then Y agreements at zero differences. Include both orders of table roles and all nine offsets for probe minus retained x and probe plus retained y. Equal labels still require independent occurrences.
3. A global split sends x to Gx and y to its inverse-transpose transform. A terminal mask reads one x value, one y value or skips each output wire. The weight sums all signed products producing that record. The theorem covers arbitrary nonempty finite input lists. There is no division by a prefix probability.

The input field for weights in Lean is an Archimedean linearly ordered field with square roots for nonnegative elements and a chosen r satisfying r² = 3. Complex scalars use pairs over this field. The ordinary real and complex interpretation is supplied in writing. Lean does not instantiate a particular real-number library.

The conclusion is equivalence of **passing families**. It does not claim that every large circuit can be synthesized by one of the restricted trees, or that any of these operations arises in a physical world.


---

## 13  Three values  What the operator proof closes

**Inherited direction.** Earlier work converted terminal trees to global split matrices and proved necessity of the polynomial alternatives. Put S₂ and S₃ equal to the sums of squared and cubed cells. Let L be the sum of the twelve affine-line products. The quantum alternative is 3S₂ ≤ 1 and S₃ ≤ 3L. The prior argument that promotes the polynomial inequalities to a Gram matrix is reused, including its singular case.

**New closure.** A point (x,y) contributes an atom with matrix entry ω raised to (i − j)y when i + j = 2x, zero otherwise, with ω = (−1 + ir)/2. The table sum of atoms is the density, half the stored Wigner matrix. Products tensorize. Inverse-transpose transport is a permutation of the ket indices. Reading x takes a diagonal block, reading y contracts against a Fourier row, and skipping sums diagonal blocks. Each preserves positivity. On atoms the resulting functional equals the record indicator. Linearity gives the exact signed weight.

The positive Gram family now passes. Applying the inherited necessity result to that whole family and using a signed member rules out the ordinary alternative for it. This supplies the reverse polynomial identification. Each fixed pattern of marked axes sums to mass one over all its values, including zero branches. Changing the pattern changes the experiment.

| Non-vacuity or hostile test | Result |
|---|---|
| Overlap and separation | A uniform coordinate line belongs to both. A point is ordinary only. The table with −2 at the origin and 1 elsewhere, divided by six, is quantum only. |
| Two independent arithmetic encodings | All 48 invertible two-wire arrays and 49 masks agreed. Of 2,352 cases, 528 were zero. A wrong Fourier sign changed 960 answers and a wrong transpose changed 748. |
| Dependence | One comparison changes from −1/48 to 1/24 with the same marginals when copies share a hidden choice. This is a formal signed control. |

Lean checks Arrays.complete, Classification.gram_eq, overlap, maximal_families and RecordDistribution.normalized with their dependencies. Physical access, feasibility at large width, a preference for the quantum class and originality require separate evidence. No novelty assessment was undertaken.

---

## 14  Reciprocity  A physical route to a disk, under extra assumptions

The ordinary line a + b ≤ 1 constrains two guesses on the same trial when the accessible record hides the parity of two fair payload signs. Two alternative measurements alone do not define that joint event. For payload strengths x,y and gains u,v on a common hidden-parity trial, a = xu and b = yv. The probability e of two wrong guesses satisfies 4e = 1 − xu − yv. Perfect separate readings can coexist with an inaccessible relationship on a more restricted menu.

### A weaker way to obtain the calibrated geometry

Suppose two biases suffice to predict the transformed readings for every prepared input. Allow physical mixing, saturated axes, sign changes and exchange, and a repeatable reversible operation on this two-coordinate description. It must preserve mixtures in both directions. The signed domain is bounded, and its center is unique, so this operation acts linearly on the scores. This requires a stable operational description, without assuming linear microscopic evolution.

Choose a longest vector in the closure and its quarter turn. Their images cannot be longer. Summing their squared lengths gives a bound of two on the sum of squared matrix entries. The inverse has the same bound. The squared distance between the inverse and the transpose must vanish. Thus the operation preserves ordinary Euclidean length in the calibrated units.

If one such operation has infinite order, repeated action is dense in rotations. A saturated axis and mixing give the whole disk in closure. No longer vector can remain within the coordinate bounds. Random sign flips followed by a transformed sharp read and sign correction give joint gains dense on the circle. With protected terminal access the parity identity bounds every uniformly calibrated gain by the same disk.

### Limits of the explanation

A regular octagon admits mixing, sharp reads, matching gain and preparation sets and a reversible 45-degree change. It beats the line, yet misses most unit directions. Even an infinite dense orbit need not attain every extreme point exactly. Physical sourcing of an infinite-order change, the coins, terminal protection and common units remains unresolved.

Allowing every plane rotation while fixing all other readings would force a higher-dimensional ball. This is too strong. A five-setting singleton column at 5/11 has squared length 125/121 in those coordinates. It is a valid quantum column.


---

## 15  Synthesis  Putting the three properties in one theory

> Coexistence holds for the exact operational tests in this cycle. This is a new joint construction. The previous Option B findings remain separate in their frozen record.

Use the five-setting carrier and call its first two coordinates Z and X. Append Y. Every pair lies in its unit disk, and the Z,X,Y triple also lies in its unit ball. Supply all such lists. Every coordinate pair still projects onto the whole disk. The same terminal measurements apply to every input. Use both D and T from page 3, padded by zero on Y.

There are two genuine reversible operations. H sends (Z,X,Y) to (X,Z,−Y). A phase operation sends it to (Z,−Y,X). The remaining coordinates stay fixed. These actions preserve the domain and act also on the Bell sources. For example Bob's X is Z after H. No preparation label chooses which detector rules to apply.

### Where calibrated amplitudes enter

Supply every normalized complex two-by-two table. For a row (α,β) assign weight s = abs(α)² + abs(β)². Draw the row with this probability in the preparation, before Bob chooses a setting. Alice receives the corresponding Z pole. Bob receives the following triple, with spectator coordinates zero. Omit zero-weight rows.

> Z = (abs(α)² − abs(β)²)/s, X = 2 Re(α*β)/s, Y = 2 Im(α*β)/s. The asterisk denotes conjugation.

The triple has length one. Reading Z on both wings gives the two original squared magnitudes in that row. Applying H on Bob gives the squared magnitudes of the sum and difference divided by two. The phase operation realizes multiplication of β by i. Alice's population and row probabilities stay fixed. Equal real amplitudes expose actual within-row interference.

All triple-ball states are mixtures of these rows. After one Alice sign and erasure of irrelevant coordinates by forgotten random flips, a Bell preparation leaves a state in this same set. Its continuations agree exactly at equal coordinates. The equivalence concerns the remaining free system. It does not identify the complete bipartite sources across unperformed choices.


---

## 16  Synthesis  What the common model rules out

**Check the whole operational menu.** Every D outcome prepares a valid opposite list. Before relabelling, its active entries have absolute value at most √2/2 and the padded entry is zero. T contracts the active plane. Each available transformation before a terminal query amounts to signs and permitted permutations. Product-row sources supply local randomness after conditioning on their pre-input choices. Later feedback is treated as actual local control. No extra query to an unopened joint system becomes available.

| Requirement | What the same model achieves |
|---|---|
| Reciprocal local disks | Full projected preparation and joint gain disks. Every allowed transcript on a free signed payload is affine, with independent ancillary states. Parity stays hidden under that condition. |
| Conditional Born probabilities | The same rule f(t) = t on squared magnitude t works throughout the calibrated two-row experiments, including the anchors and coherent column mixer. |
| Adaptive Bell restrictions | Finite local processing and classical records retain no-signalling and the sharp CHSH ceiling 2√2. The half-strength five-setting singleton source remains outside the quantum set. |
| Stronger global demands | The calibrated batch test on its steered columns and the reference test with preserving instruments would each exclude it. The given one-read access does not supply either. |

### What is supplied or missing

The historical necessity theorem assumes nonnegative common radial weights, f(0) = 0, positive totals, ordinary addition of cell probabilities, the full quadrature and anchor family in common units, coherent balanced column mixing and unchanged remote rows. It fixes the normalized probabilities on those inputs. The raw value f(1) has a positive scale freedom. A retained path tag can let quartic weights pass a different experiment.

Here quadratic row probabilities are explicitly supplied. The row mixture loses inter-row coherence. For equal diagonal amplitudes the model gives XX product expectation zero, while a coherent two-wing array gives one. No common amplitude assignment across all Bell choices, arbitrary reversible plane changes, physical preparation process, detector recovery or universal measurement update follows. This sufficiency counterexample survives the approved common tests. Expanding the tests changes the conclusion to an open question.


---

## 17  Interpretation  What must a physical explanation supply?

There is a difference between a hidden list of all answers and a common physical constraint on the statistics of attainable alternatives. The former is unnecessary for the finite comparison. The latter remains a candidate requirement for a successful theory.

| Proposed source of admissibility | Finding and remaining obligation |
|---|---|
| Mathematical states | A common vector fit or ellipsoid characterizes the product tables. Putting it into the state definition assumes this part of the answer. |
| Realizable preparations | A forgotten steering mixture may be a true blank, or a larger apparatus may recover its label. Which actual preparations remain equivalent matters quantitatively. |
| Physical interactions | Collective count operations and negative tests preserving later event weights would restrict measurements. Their accessibility requires independent justification. |
| Observer access | A finite counter can detect a violation. Loss of reliable settings or later contact can defeat the comparison also for quantum sources. |
| Statistics | Independent preparation, calibrated settings and conditional renewal do real work. Matching one-site frequencies does not supply these conditions. |
| Identities of derived observations | Covariance and record normalization impose sharp constraints once physical operations provide the required common events. Agreement on separately chosen data does not supply them. |

**Owner hypothesis.** Admissibility of physical configurations and admissibility of observations could have one origin. These findings show where a restriction on physical operations would affect observed correlations. They provide no evidence of an identified common origin. The physical programme has not been consulted.

**Operational requirements for any future comparison.** Supply the same state preparation before alternative settings, the allowed instruments and their returns, what enlargement exposes, how independent starts arise, and which records can meet after causal separation. A finite deterministic sampler can implement a menu centrally. It does not explain separated production. The earlier fixed-neighbour Bell obstruction remains conditional on setting independence, separated local interventions and recorded outcomes. Nothing here rescues or rules out all uses of a microscopic model.


---

## 18  Assessment  How much of quantum mechanics follows?

| Stage of reconstruction | Position after this cycle |
|---|---|
| Deterministic representation | A seed-driven rule can sample actual histories on the specified menus. The earlier finite-horizon equivalence remains valid at its stated scope. |
| Consistency under extension | Enlarging the menu changes the comparison. Full finite classical control on the admitted independent ports still permits a nonquantum table. |
| Embedded physical realization | A conditional finite circuit is explicit. Neither its native production nor the construction of the two-wing source by one physical law has been shown. |
| Selection | Each of two additional operational conditions recovers the binary product boundary on its domain. No derivation from existing OI principles was found. |
| Specifically complex quantum mechanics | Real vectors suffice for these product tables. The use of complex matrices to realize a table or classify three-valued inputs does not force a common complex amplitude algebra. |

### Five strategic possibilities

1. **Existing OI principles select quantum mechanics.** Open. Their connection to the required common calibration or preservation condition is missing.
2. **One compatible law selects it.** Open. A law must permit legitimate quantum controls and explain both operational restrictions and resource generation.
3. **Additional principles are necessary.** A restriction excluding the combined countermodel is necessary for any successful refinement of the tested assumptions. No particular extra OI premise is proved necessary.
4. **OI admits incompatible operational theories.** The restricted operational requirements do. A result about every relevant OI commitment would need physical models satisfying them all.
5. **An OI commitment conflicts with quantum theory.** No new framework-wide contradiction is proved. A requirement can nevertheless be too strong, as the five-setting two-sign extension shows.

My assessment is that the programme has progressed most as a theory of operational representation and conditional reconstruction. The gap has become testable. The physical reason why nature supplies the right collective actions, and the right limits on them, remains open.

---

## 19  Evidence  How the decisions were reached

The approved balance was 45% global compatibility including #2055, 30% independently protected three-valued work, 15% reciprocal geometry and 10% Born assumptions and synthesis. These were scientific priorities. The operator chain used most of the Lean time. Work stopped as the discriminating claims and controls were resolved.

| UTC on 26 December | Decision |
|---|---|
| 17:24:00 to 17:25:31 | Conservative start and seal. Freeze definitions, question-only briefs, controls, claims and budgets. |
| 17:39:51 | Decision 1 after 15 min 51 s, before the 42-minute limit. Retain both constructions. Use five for smaller setting count, eight for the cheaper finite comparison. Continue the protected operator branch. |
| 17:45:44 | Decision 2. Two independent scouts proposed collective fluctuation tests. Merge them and retain the separate reference route. Both scored 9/10 for expected productivity. |
| After selection | Formalize decisive implications, stress the common model, challenge endpoint transfer and reconstruct computations. Preserve narrower outcomes and unsuccessful attempts. |

The five criteria were precision, a rigorous route, an advance over earlier work, a consequential distinction and readiness for criticism. A universal prior and simply assuming the desired vector fit had no new discriminatory value. A proposal using all orthogonal changes lacked independent physical support. No third global mechanism was started.

### Independence and review

The coordinator saw the owner-supplied proofs, earlier assessments and broad physical programme summaries. Three first attempts were isolated from the proposed proofs. Subsequent authors knew the benchmarks. The independent critics checked the scope, historical interfaces, the two global proofs, arithmetic, the operator chain and the combined model. A fresh final reader checked the draft against the evidence. The separate reviews and corrections are in the review folder. All criticism was internal.

There was no inspection of the current physical programme, contact or cross-review. No new literature or empirical search was used. The two proposed external citations were replaced by direct arguments. Their texts and exact cited numbering were not verified. No conclusion about novelty follows.


---

## 20  Evidence  What the proof checker verified

Lean 4.33.0 compiled and replayed the deliverable dependency closure. The inventory lists 53 modules, including 21 new ones. There are 165 new named entries, of which 106 are theorems, and 306 inherited entries. The latter are dependencies and must not be counted as new results.

| Verified source group | What remains outside the formal theorem |
|---|---|
| Five, Short, Majority | Integer signs, vector inequalities, gain bounds and short-side completion are checked. Mapping quantum measurements to vectors, finite adaptive schedule arguments and the controller extension are written. |
| Finite | The finite-depth conditional tail induction is checked. The chord values, final rational powers, physical memory and setting assumptions have separate evidence. |
| Fluctuation, Dilute, Endpoint | Moment and calibration implications and the stronger numerical endpoint exclusion are checked. Correct preparation transfer, operator moments, the finite probe and exact limiting ellipsoid argument are written. |
| Preservation | The ordered negative-result argument, error cost and support inequality are checked given their inputs. Reference construction, score transfer and transcript domination are written. |
| Isometry, JointModel | The matrix rigidity step, row algebra, steering bound and admitted radial rule are checked. Existence of the physical changes and the full common theory are separate arguments. |
| Arrays, Decision, Normalize and dependencies | The classification, assembled operator implications and fixed-pattern normalization are checked. Usual complex interpretation, physical supply and scientific priority are separate. |

All printed dependencies are within propext, Classical.choice and Quot.sound. No admitted proof or new axiom appears in the deliverable closure. Each module had a clean build, type and axiom inspection and kernel replay. The exact types are in cert/Sig files. INVENTORY.tsv gives the source, direct module imports and axiom list per inventoried declaration.

Historical scheduling modules used for comparison were source-inspected separately. A redundant cubic proof attempt, failed runs and transient diagnostics are preserved outside the accepted proof list. Owner mathematical review, independent replay and physical assessment remain pending.


---

## 21  Decision  What deserves the next decision?

> Can one independently motivated physical process read several collective fluctuations with near-single-setting noise, while the different hidden preparations really remain the same blank under that process?

This question matters even on one wing. The calibrated procedure has a finite positive control, a strong impossibility result for ordinary reads, and a specific failure when demanded on too broad a domain. A physical answer would clarify which preparations and operations should enter the global quantum test. Access on a conveniently chosen mathematical sector alone would leave the main problem open.

### Decisions in order

1. Retain the two conditional characterizations and the restricted joint counterexample for owner verification. Use the five singleton benchmark and the eight-setting control as different tests. Preserve the correction about the larger measurement menu.
2. Keep the three-valued classification independent. Its completed proof chain justifies considering a separate verification and novelty assessment. Originality, feasibility and any publication decision are open.
3. Leave the physical scope of collective access unresolved. Do not require every quantum system to provide an arbitrary calibrated apparatus. The reference route remains a second test if an independent source of its preserving instruments can be justified.
4. Keep further N1 apparatus work, earlier Option C and all extended or successor investigations on hold. No cross-programme reconciliation has occurred.

### Resource closeout

Nine agents including the coordinator, peak four. The authorized ceilings were 180 minutes, 1,440 CPU seconds including 1,260 Lean and 180 other. Lean used 273.082 seconds including 22.186 in failed attempts and 57.971 in replay. The detailed ledger separates direct calls from the broader container charge.

**Accounting checkpoint.** At 18:23:28 UTC, 59 min 28 s from the conservative start, aggregate CPU was 344.472 s, including 71.390 s outside Lean. The separate receipt gives the last readings after packaging and transfer checks. Model inference, billing and work before the first CPU sample could not be metered. No balance is carried forward.

This report is for the owner’s explicit decision. The original Option B archive is unchanged. The record does not authorize a premise, manuscript, repository or publication change.
