# C · A stronger test at the stationary port

**The first two readings can fit a qubit exactly while one more reading at the same place and time excludes every such qubit.** At A's short station, change the sign of one of the 4L choice contacts, with data and preparation unchanged. On the four loaded pairs 00, 01, 10, 11 the field at the usual deadline returns **5, 4, 4, 3**. The event “digit 4” gives parity. The three distinct raw levels give a stronger test. Reprogram three contacts instead and **one digit gives the entire pair**, as 6,5,4,3. For this reading the three old additions at j=0,+1,−1 on w=2 change from +1,−1,−1 to +2,+2,+2. This needs extra amplitude and two more changed contacts than the three-level test. A separate choice uses only the four j=0 contacts of the old stripes, with all other contacts off. It returns literal parity in the old 4,3 code. These are terminal tests. The original clearance fails after them.

The result applies to an **unassisted** qubit proposed as the complete carrier of the label-dependent preparation, with other inputs independent of the label. A hidden preparation tag, a second carrier or an entangled reference already in the receiver's hands changes that premise. The test leaves the existence of a qubit elsewhere in the same world open.

Under the common-flip law below, here is the change in best possible approximation for one and several uses. The distance is the largest total variation (TV) over input labels and allowed experiments. Classical randomization independent of the label can be shared. For each row the competing encoding and its controls must work simultaneously for that row's entire menu.

| Accessible records | Exact least distance through one qubit per pair |
|---|---|
| One of the two ordinary replies on one pair | 0 |
| Menu containing the three-level reading **and** all 16 terminal binary tests of the pair, one setting per launch | 7/30 |
| Both stored bits on one pair | 7/20 |
| All n stored pairs, independent common flips across frames | TV between the binomial laws with parameters (n,3/20) and (n,1/2) |

The 7/30 lower bound uses the three-level reading. Removing that setting leaves the upper simulation but no 7/30 lower bound from this argument. The next row requires a **joint** record. The fourth row allows arbitrary collective coding on n qubits. The joint one-shot result uses the old port alone if the four levels are resolved. For repeated ordinary operation a fixed additional detector visited twice per frame suffices under a stated access assumption. With 100 frames the last distance exceeds 0.999919833. These are conditional law comparisons. Neither an observation of nature nor construction of that detector is claimed.

## 1. Same acquisition and later choice

Use the raw rounded update and A's short schedule on the cylinder with i,j modulo L and axial coordinate w in the integers, L=4 or 12. At each site sum the six current neighbouring digits. Add one, divide by three taking floor, subtract the previous digit and reduce modulo eight into 0 through 7. All drives below add to the current digit modulo eight before the next update. Each signed stripe of amplitude b at w adds b times (−1)^j at (−j,j,w) for every j. Initially both slices are 3, on the required finite cone or throughout the cylinder.

The loaded bits are x,y. At a=−3 take d=x and at a=3 take d=y. Apply the same pre-choice construction at both launchers.

* At −4 supply +1 stripes at a−1 and a+1.
* At −3 supply 1−d on a. No drive at −2 or −1.
* At 0 issue exactly one of the following choices. Nothing else acts before the reading at (0,0,0) at tick 4.

| Choice | Tick-zero drive | Four actual digits in order 00,01,10,11 |
|---|---|---|
| Left | +1 stripe on a−1 and −1 stripe on a+1 | 4,4,3,3 |
| Right | Negate the left drive | 4,3,4,3 |
| One contact | Use left, changing only (−1,1,2) from −1 to +1 | 5,4,4,3 |
| Four equal amplitudes | −1 stripe at each of −4,−2,2,4 | 5,4,4,3 |
| Literal parity | +2 on (0,0,±2) and −3 on (0,0,±4), all other contacts off | 4,3,3,4 |
| Joint reading | Use left, replacing the three additions at (−j,j,2) with +2 for j=0,1,−1 | 6,5,4,3 |
| Whole second stripe | Use left, replacing every addition on w=2 by +2 without alternating signs | 6,5,4,3 |

The one-contact choice needs individual addressability. The equal-amplitude variant works with whole stripes if their signs can be set independently. Both use amplitudes already supplied in the ordinary choices. Literal parity changes the amplitude range and switches off other contacts. The joint reading leaves the left request unchanged except for the three stated sites, whose former additions were +1,−1,−1. The whole-stripe version supplies +2 even at the more distant sites. These cannot reach the tick-four answer but can affect later clearance. All probes are independent of the data. They stay in the original spacetime parity sector. No table reassigns a missed mandatory symbol as a hit. If the task requires exactly 4 and 3 at output, 5 is a failure. Comparing the **raw** output laws still includes that event, even if it appears only as a separate failure flag.

### Physical proof

The signed row has amplitude 2−d at a on −3, then −d at its two arms on −2, then −2 at a on −1 and d−1 at its arms on 0 before choice. To check this, opposite transverse contributions on adjacent stripes cancel. On the stripe use the signed rounding R(s)=floor((s+1)/3) and subtract the older displacement. These values stay in the signed range [−3,3]. This reduction is used only through acquisition. Independent contact changes or wrap can break it. The terminal calculation uses the full three-dimensional field.

[RegimeGeometry.lean](RegimeGeometry.lean) proves these statements. In namespace RegimeGeometry.Station, preparation proves the pre-choice slices. Theorems station_table and trit_table reduce the raw four-step update in the kernel. Theorems finite_quiet and trit_finite connect the entire eight-step experiment for arbitrary exterior values, given equality with the quiet field on the two initial cubes of radius eight in the periodic lift. The two initial slices are −5 and −4 just before the marker addition. This sufficient cube need not be minimal. The full-period interpretation uses the periodic lift of the contacts too. Theorem trit_parity identifies the event digit 4 exactly. Theorems joint_table and joint_finite prove the two versions of the four-level answer 6−2x−y at both periods, including the finite readiness condition.

Thus for a final query after an ordinary successful history, the conclusion needs only agreement on the release patch (the two radius-four cubes in station_local or fourth_local). A's outgoing packets are beyond that patch. The claim does not assume they vanished. In particular, the literal result does not require the decoder to know a mathematical table of incompatible responses.

### Original two-tick comparison

In RegimeGeometry.Direct, direct_local and direct_table check the first C account's two-tick selector and the four extra diagonal controls, with the opposite code 3+bit. The prior and current slices are an imposed input and the query is on the current slice. Theorem centre_only proves the eight possible central levels only select one bit up to a known shift in this model. The short stationary test above moves the data earlier and uses a different geometry. It establishes that the issue of physical access also arises at the driven station.

## 2. Calibrations and quantitative exclusion

Label the attempted preparation by two bits u,v. Use x=u XOR g and y=v XOR h. The launcher loads only x and y. No controller exposes an additional label-dependent seed. The two alternatives below specify the launch weights before any request.

| Law | Weights on (g,h) in order 00,01,10,11 out of 20 |
|---|---|
| Separate errors | 14,3,3,0 |
| Common flip | 17,0,0,3 |

All trials count. Both give 17/20 accuracy for each ordinary bit, for every label. As an explicit comparator, the Bloch vectors with coordinates (0.7 times the sign of u, 0.7 times the sign of v, 0) have length less than one. Measuring the first two axes reproduces those laws. This is an imported quantum comparator. The rounded dynamics here supplies neither the distribution of errors nor a quantum law.

### Three binary tests

Write p,q,r for mean correct probabilities over the four equally weighted labels for u, v and u XOR v. Orient signs so that the third test returns its positive sign on even parity. For four density matrices and three binary effects on a single qubit,

    (2p−1)² + (2q−1)² + (2r−1)² ≤ 1.

For a qubit this is the complete region of the three mean scores. Write each state as a unit-ball vector and each signed response as an offset plus a scalar product against a slope of length at most one. Offsets cancel against the three balanced sign patterns. The four-point orthogonal transform on labels bounds the sum of squared sign correlations by the mean squared state length. Conversely take unit-ball vectors with three components (2p−1),(2q−1),(2r−1) signed respectively by u, v and their parity, and measure the coordinate axes. The inequality is convex in the biases and survives independent shared classical randomization. Fixed independent ancillas or classical processing of one outcome can be absorbed into the effect. A separate discarded failure can always be filled with some fixed answer for upper bounds on mandatory hit rates.

In [RegimeBound.lean](RegimeBound.lean), H2 gives two real diagonal entries and the real and imaginary upper off-diagonal of a Hermitian matrix. State2 and Binary2 impose the usual diagonal and determinant inequalities for a normalized state and for an effect and its complement respectively. These are hypotheses on the comparator. Matrix multiplication here is expanded in trProduct. Theorems state_vector, effect_vector and trace_identity derive the affine bounds from those entries. Theorems matrix_possible, three_scores and ball_iff connect the three trace-rule tests to the exact vector score region. The sufficiency direction of ball_iff constructs vectors and axis effects. Their usual real qubit realization follows by the Pauli formula. The Lean arguments work over a linearly ordered commutative ring, without a finite grid assumption.

| Correct probabilities supplied by the test | Allowable loss on **each** accuracy that still leaves a contradiction | Theorem in RegimeBound |
|---|---|---|
| 17/20, 17/20, 3/5 | 1/320 | one_contact |
| 17/20, 17/20, 3/4 | 1/32 | one_contact_common |
| 17/20, 17/20, 7/10 | 1/50 | parity |
| 17/20, 17/20, 1 | 3/25 | parity_common |

The first two rows are numerical tests for the coordinator's distinct single-contact XNOR statistic, orienting its sign appropriately. The last two are the literal parity results here. In RegimeGeometry.Certified, three_native_gap takes the actual 80-weight totals from the stationary field and proposed trace-rule means. It proves the common additive shortfall bound e must satisfy 50e>1 or 50e>6 respectively. Equivalently, an approximation within the listed tolerances on all three laws is impossible. These rational margins are conservative. For symmetric target probabilities on each label the exact worst-label TV for these three binary tests is the first ε at which the displayed quadratic holds after lowering all three accuracies by ε. Necessity follows from the means, sufficiency from the signed coordinate construction. A fourth outcome or a joint record needs its own analysis.

### The three-level result alone

Use only the three labels 00,01,11 for a witness, asking whether the respective digits are 5,4,3. These are three disjoint events of one setting. Their probabilities are 7/10,7/10,7/10 under separate errors, and 17/20,1,17/20 under the common flip. Any one-qubit realization has sum at most two. For positive measurement operators Mⱼ with sum at most I, each tr(Mⱼρⱼ) ≤ tr Mⱼ, and the traces sum to at most two. This works even if other outcomes are available. It is a bound on the conditional rows and does not discard any event from the measured laws. The fourth label has the same three-level law as 01.

Consequently the worst per-label TV is at least **1/30** or **7/30** respectively. The same bound applies to the mean over the named three labels. It is unaffected by initial shared randomness independent of the label. RegimeBound.hit_trace and trit_budget prove the trace comparison from entry inequalities. RegimeGeometry.Certified.trit_native_gap connects the actual noisy raw laws to that bound for both physical controls and periods. It assumes additive shortfall at most e on each of the three specified events.

### Sharpness with a shared classical random choice

Here and in the next section the simulator is an abstract comparison on the declared observations. Its internal seed, scratch and randomized decoder are not extra outputs. The lower bounds survive additional access to physical records. An upper bound requires matching any such extra records as well.

The following simulator needs only one transmitted bit, hence also works with two orthogonal qubit states. Share an absent digit J in advance, independently of u,v. A binary message selects one of the other two possible digits D. Under separate errors choose J uniformly from 5,4,3. Under common flips choose it with weights 23,14,23 out of 60. Let d=5−u−v. If d is present, send d. Otherwise use these rules.

* If d=4, send 5 or 3 with equal probability. Implement this with an independent shared fair sign bit s, sending 5 for u XOR s = 0 and 3 otherwise.
* If d is 5 or 3 and absent, under separate errors send 4. Under common flips send 4 with probability 14/23 and the opposite extreme with probability 9/23.

Reading D gives exactly the minimax distances above. For example in the common-flip case the correct masses for the three labels are 37/60,46/60,37/60 and the absolute shortfall on each is 14/60. The total variation on each row is that same number.

For the common-flip case the **same encoder** also handles every single binary event of x,y. To obtain two auxiliary guesses z, when J=4 recover the bit u suggested by D and s and use it and its complement. Otherwise use 00 for D=5, 11 for D=3 and a fair choice of 01 and 10 for D=4. Answer the event of each even singleton from D alone, and odd or even parity by D=4 or its complement. Use z for all other singletons and coordinate questions. Take logical complements for sets of size three. [access.py](access.py) checks all 16 subsets and all four labels exactly. The worst error remains 7/30. Stochastic binary tests are mixtures of these maps. This is a menu of single terminal events. The different binary tests are not required to be the marginals of a single joint recovered pair. Indeed the next bound rules out that stronger interpretation at this error.

## 3. Joint access at a single terminal port or by ordinary pulses

### One raw digit can deliver both bits

The four-level experiment is a different resource from testing one event. It uses no new site, clock or reading time, but it must distinguish 5 from 6 as well as 3 from 4. If all failures are one symbol, the old output contract does not suffice. For each label ask for its own joint digit 6−2u−v. The four probabilities are all 14/20 or all 17/20 according to the law. Once again their sum is bounded by two for an unassisted qubit. RegimeGeometry.Certified.joint_native_gap derives a worst-label TV lower bound of **1/5** or **7/20** from the four actual launch counts and trace conditions. As for the trit, the bound survives a shared independent classical seed.

These values are exact. Under separate errors take four pure states at the corners of a square on a great circle, with the two coordinates of absolute value 1/√2 signed by the two bits. Use the effects one half of the corresponding states, which sum to I. On any label the four probabilities relative to the label, two single flips and the double flip are 1/2,1/4,1/4,0. Their distance from 7/10,3/20,3/20,0 is 1/5. For common flips use two orthogonal states carrying only the parity and output either compatible stored pair with equal probability. The distance from 17/20,0,0,3/20 is 7/20. [access.py](access.py) checks both laws.

Feeding the sampled pair into the same downstream process preserves these upper bounds on full histories whenever the initial label influences everything accessible only through the stored pair. This includes the idealized controlled preparations in section 2. Thus one unchanged output site can certify the sharp distance for an entire family of continuations. If the new detector is restricted to reporting just one binary predicate per preparation, this proof of joint access fails. Conversely, giving it both bits allows every predicate at once and the shared-bit simulator of section 2 no longer suffices.

The four distinct responses also fix the full distribution of x,y under mixtures. Equality of those distributions is sufficient for every later test when all other variables have the same conditional law given the pair. Outside that family prior emissions and references can split equal pair distributions. The station proves that a controller may need more than a qubit to represent what it has actually prepared. It does not forbid storing a qubit in some other protected carrier.


### One detector at one additional site

Issue the ordinary left request every frame, spaced 48 ticks apart. Put the added readout at (0,0,6) and visit at ticks **4 and 22** relative to each request. The first digit is 4−y and the second 4−x. This does not require an array of increasingly distant contacts. It does require a reliable record of the first visit or an observer who can combine the visits.

In A's short travelling solution an unasked packet centres six sites ahead of the selected one. Advancing 18 ticks and six axial sites leaves both the profile argument and the alternating sign invariant. At the first visit the detector is six sites ahead of O, at the second it sees the earlier value at O. Older packets cannot contribute. At age at least 52 the argument 3(6−a)−t+c−2 is strictly negative even at a=−3, c=5. The next construction starts at 44. RegimeArchive.Detector.fixed_detector proves this for any list of earlier loaded pairs given the pulse formula. It does not prove the full propagation theorem, which is supplied conditionally in A's argument. The raw calculation in [station.py](station.py) checks all 16 ordered data histories for two ordinary left requests at each period, with 64 individual visits per period.

A second way to see the same archive uses the raw simultaneous sites at the last deadline as in A. The one-site variant reduces the spatial demand but adds a retention requirement. An actual added detector must not disturb later readouts outside the allowed error. I have not built such a latch. The field proof alone establishes the digits at their spacetime positions.

### Exact n-frame lower bound

Let X be the complete label word with n pairs. Give every label equal weight for the test. This is a lower bound on worst-label TV. Let M be a string of n bits, independent of the label, with any law w. Apply each bit of M as the same flip to both entries of the corresponding pair in X and denote the stored word by F(X,M). For each fixed mask this permutes label words. For each fixed label different masks give different outputs. The output set is the whole parity class of that label.

Assume one experiment can read the n stored pairs. A proposed replacement encodes the label into a single system of dimension at most d=2ⁿ with receiver resources independent of the label. Initial shared classical randomness is allowed when independent of the label. Entanglement **among** the n encoded qubits and collective decoding are allowed. An entangled system pre-shared with the receiver or another forward path carrying label information is outside this budget.

The proposal yields a stochastic channel Q(Y|X) for this experiment with

    Q(Y|X) ≤ C(Y),      sum over Y of C(Y) ≤ d.                    (A)

For a quantum measurement take the trace of each positive measurement effect as C(Y) and average over independent shared seeds. Outcomes assigned to failure can be left outside the sum. This uses the full measured record as the outcome Y. Local preprocessing, ancillas and the receiver's irreversible records are immaterial under this hypothesis.

The argument also permits an ordered sequence of forward qubits interleaved with **classical** feedback, no other forward signal and fixed public timing. For each complete feedback transcript r, supply those classical replies to the sender as a fixed script. The sender then prepares a normalized joint density ρ(X,r) on the forward qubits, tracing out its own retained memory. Its maps must be defined on the script even if the actual transcript has zero probability. The receiver's instrument, with that transcript retained and with arbitrary input on the n forward slots, gives positive effects E(r,Y) summing over r,Y to I. Along a specified branch the sender's later maps on its private memory commute with earlier receiver maps on already delivered slots. Thus the actual branch mass is tr(E(r,Y)ρ(X,r)). Summing the trace bounds gives (A). This reasoning requires a fixed forward slot budget with no extra label-coded presence, routing or timing information. Reverse quantum communication is a different resource.

Set u=2⁻ⁿ and S={m : w(m)>u}. Test the event that Y=F(X,m) for some m in S. For each fixed m and each Y there is exactly one label X in this relation. By (A), averaging over all 4ⁿ labels, the proposed acceptance probability is at most |S|d/4ⁿ=|S|u. The true acceptance probability is the mass of S. Consequently the label-averaged TV, and hence the worst-label TV, is at least

    Δ(w) = sum over m of max(w(m)−u,0) = TV(w,uniform).            (B)

The event uses the label as a scoring reference. It need not be supplied to the receiver. In particular an additional accessible prep log at the receiver would be a different experiment. Conditional rows could be compared in separate controlled repetitions.

### Why this lower bound is sharp for the whole stated preparation family

Suppose every label-dependent part of the downstream apparatus, including any waste visible later, is generated from F(X,M), with the same conditional law given that word. A fresh independent auxiliary, an external program and cooperative strategies can all be included in that conditional law. This is true by construction when the input labels and masks are abstract indices of the supplied launch ensemble and only their masked data drive the grid, with no retained separate copies. It is an extra requirement on any physical builder.

Send the n parities of X in an orthogonal basis of n qubits. Sample a uniformly random stored word with those parities, then implement the same conditional process. This is the same as using a uniform mask. Every event in every allowed continuation has conditional acceptance in [0,1] given the stored word. Its probability can change by at most Δ(w). This proves the matching upper bound **uniformly over the continuations** when the conditional process is available, without imposing additional limits on observers' tests of that process. The full archive experiment is required for equality, and otherwise the same upper bound still holds. The construction can also be viewed as a stochastic simulation of the supplied grid drives. It does not realize the simulation as an autonomous laboratory under the grid dynamics.

[RegimeArchive.lean](RegimeArchive.lean) formalizes the combinatorial part over finite tapes. Theorems recover and orbit give distinct masks and parity classes. Theorem permute preserves the finite sum under each flip. Theorem archive_lower takes (A) as a scalar budget and proves the summed event discrepancy at least 4ⁿΔ(w), with the normalization 2ⁿu=1. Theorem uniform_upper bounds one sign of the acceptance discrepancy, with its complement giving the other sign for normalized laws. Theorems simulator_mass and simulator_attains verify the uniform parity strategy's mass and equality on the event. The reduction of arbitrary quantum instruments and feedback to (A), physical access and the statistical interpretation of the finite sums are paper arguments.

For independent flips of probability 3/20 the weight of a particular mask of Hamming weight k is 17^(n−k)3^k/20ⁿ. The maximizing event uses 17^(n−k)3^k>10ⁿ. Grouping the terms gives the binomial distance in the opening table. It tends to one by the weak law at any intermediate frequency between 3/20 and 1/2. Exact values in [RESULTS.txt](RESULTS.txt) are truncated downward when printed as decimals. Independence across frames matters for the binomial expression. For a correlated mask use (B) directly. At n=1, independent common flips give Δ=7/20. Uniform masks give zero, as then parity really is sufficient. A perfect archive changes an apparent one-qubit approximation into a discrepancy that can approach one under collective tests.

If the physical readout of the full tape has TV error η from its ideal law, the lower bound is Δ−η by triangle inequality. The same is true for a label-average error bound. A per-digit error bound alone may accumulate with the number of visits. Rejection, missed detectors and wrong time bins must remain in the joint law. For x,y labels that the receiver already knows, or masks later reopened to the decoder, the hypothesis of a single unassisted forward channel can fail. With two physical classical bits per pair the archive can of course be sent exactly. Entanglement assistance would also defeat the unassisted bound by dense coding.

## 4. How much extra control, and what happens next?

### Failure to clear

Use the unforced continuation after the first request. Count offsets from background on both ticks 44 and 45 in the full transverse cross section with |w|≤7. Separately test the driven continuation with second markers already added at 44, data at 45, choice at 48 and reading at 52. The checks are deliberately separate.

| First choice | First data pairs passing joint unforced clearance, either period | L=4 second hits left, right out of 16 each | L=12 second hits left, right out of 16 each |
|---|---|---|---|
| Either ordinary choice | 4/4 | 16,16 | 16,16 |
| One contact | 0/4 | 2,0 | 4,0 |
| Equal stripe amplitudes | 0/4 | 8,8 | 8,8 |
| Literal parity | 0/4 | 0,0 | 0,0 |
| Joint reading | 0/4 | 2,1 | 1,1 |
| Whole second stripe | 0/4 | 3,5 | 3,1 |

In particular a later qubit test can be destructive. Testing in the last frame or on fresh stock makes this compatible with arbitrarily many earlier ordinary trials. No claim is made that a parity read can be followed by the original protocol indefinitely. The detector variant of section 3 uses only ordinary drives.

### Exact bounded control search

For the strict 4,3 code ask about all additional **amplitudes at the old choice tick on the four existing stripe locations**. Permit independent additions to their individual contacts. No other contacts or intervening drives are allowed in this test. For a central reading after four ticks, only eight additions can matter. On each side the outer position w=±4 allows j=0 only, and the inner position w=±2 allows j=0,±1. This follows from graph distance in both periods. The command counts below are for the distinct assignments on these eight sites, with all other additions set to zero. Here “contacts” in the search counts nonzero additions, not differences from the ordinary request.

The following reduction gives the census without enumerating the ambient field. Use signed displacements, M(z)=((z+3) mod 8)−3, and R as before. At each arm let u,v be its launch displacements on the inner and outer axial sites. Let l,r be those at j=±1 on the inner stripe after additions. Unchanged values would be d−1,d−1,1−d,1−d. At tick one set

    h=R(u),   k=M(R(u+v)+2),   L=R(u+l),   H=R(u+r),
    g=R(l),   b=R(r).

Here h,k are on-axis at distances 1,3. Each adjacent transverse contribution L,H at axial distance 2 occurs twice. The diagonal entries at axial distance 1 are g,b. Tick two gives the on-axis displacement q and adjacent transverse terms i,j at axial distance 1 as

    q=M(R(h+k+2L+2H)−u),    i=R(h+L+g),    j=R(h+H+b).

Denote the corresponding opposite-arm data by primes. At the centre tick two gives m=R(h+h′). Its two diagonal neighbours on the stripe at that time have R(g+g′) and R(b+b′). All other transverse distance-two contributions entering the terminal cone at that time are zero. The axial tick-three entry on this side and the two transverse values, each appearing twice, are

    z=M(R(m+q+2i+2j)−h),
    U=R(m+R(g+g′)+i+i′),    V=R(m+R(b+b′)+j+j′).

The raw result is 3+M(R(z+z′+2U+2V)−m). Every step uses the old slice. In particular the −2 displacement on the launcher produces the +2 in k. Terms written without M stay in the signed range. The derivation follows by counting the six physical neighbours in the four-tick cone. It uses no global stripe reduction after choice.

For each of the 8⁴ local assignments, [station.py](station.py) records (h,q,g,b,i,j) at both values of d, giving 1,032 classes. It combines all class pairs, carrying the multiplicities of the original 8⁸ assignments. There are **1,053** solutions for literal parity, plus 1,756 for the inverted code. For the literal code the smallest possible peak absolute signed addition is three. Exactly one solution has only four active contacts, the literal drive in section 1. Every other solution uses at least six. None of the literal solutions uses whole signed stripes alone. The three-level probes avoid this restriction because the 00 digit is 5. The code verifies every claimed literal hit again by full raw recurrence at both periods, 8,424 cases. The completeness of the small census depends on the arm reduction, which has not been mechanized. The particular probes have independent Lean checks.

For all 1,053 literal profiles at L=4, with the omitted contacts held at zero, even the 00 input alone fails the specified two-slice clearance test. The smallest count of nonbackground site-times in that window is 161. This is a direct sparse field evaluation. Drives too distant to affect the first reading can still affect cleanup. Silence of those drives, this timing, the limited aperture and the particular clearance criterion are essential to this negative search result.

### What the joint reading requires

For four distinct outputs in any order, count changed additions from the ordinary left request on the eight effective sites. Over all eight possible residues per site, the numbers of settings with 0,1,2,3 changes are 1, 56, 1,372 and 19,208 respectively. The corresponding counts giving four distinct digits are 0,0,0 and 53. All assignments with up to two changes were separately checked by raw cone recursion in each period, stopping for a profile as soon as two labels collided. So were all 3⁸ assignments of individual −1,0,+1 additions. None can separate the four labels. All 53 successes at three changes were checked again on all four labels and both periods. The simple joint choice in section 1 simultaneously attains minimum change count three and minimum peak absolute addition two in this control family. The result concerns distinguishing both bits in one digit at tick 4, with the specified acquisition, the same aperture and no other drives.

Uniform +2 across w=2 is not a signed stripe of amplitude +2. If only the original four signed stripes can be controlled, each with its own unrestricted amplitude from the eight residues, the reduction gives 192 injective assignments out of 8⁴. All require peak four. This last census uses the reduction, not an assertion of a physical source of those amplitudes or general restoration.

With the exact same integer drives and slots reduced modulo two, the matched unit-coefficient additive rule returns 1,0,0,1 on the four data pairs for either ordinary request, the one-contact test, the four equal amplitudes and the prescribed literal parity drive. The joint choices instead give 0,1,1,0. [access.py](access.py) evaluates this two-slice control on both periods. On this fixed hardware the request changes a data-independent offset by superposition. That mechanism cannot supply the pair of calibrated ordinary readings. The two alphabets do not resolve the same number of statuses. No hardware-independent statement about every binary apparatus follows.

## 5. Coexistence and transfer

### What lives in one world

A's repeated ordinary launches, the terminal probes here and their two alternative noise laws all use the same update, material alphabet, sectors and timing. They differ in the specified distribution of input drives and in the allowed request program. Comparing two controllers is meaningful after holding the preparation law fixed. The strongest example needs only the common-flip law for the ordinary, trit and joint settings. The old pulses are part of the same field and remain available under expanded access. No independent destructive reset, external simulator replacement or disposal of the old field is invoked in those native experiments.

The literal 4,3 choice implements XOR. The trit event digit 5 tests whether both bits were zero, a Boolean NOR, and digit 3 tests AND. This is evidence for operations on classical records. Physical gate composition still requires a circuit that makes a later drive from an earlier digit, with level conversion, timing, fan-out, blanks and an audited environment. A Boolean truth table alone gives no universal autonomous computer. The repeated field solution uses an initially quiet growing region, supplied synchronized contact additions and fresh launch choices. It does not produce its own clock, detect readiness at arbitrary stock or maintain a physically manufactured supply. Both false builds and failed contacts would have to enter a new launch law.

D's serial witness retains a sign before both remote settings and requires a common pre-setting law and no paths carrying either setting to the opposite readout. A prepared array of local responses could use the stationary launches to implement its final readout tables. That observation would give neither the earlier physical latch nor the claimed coherent phase contacts and state updates. The coordinator took the serial composition after the independent seals. There is no additional serial realization claimed here. If the settings are independent and separated as required, a deterministic apparatus still obeys the CHSH constraint even if it computes perfectly, retains every old pair and can change its program between trials. If some material carries a correlated copy of the future setting, or a signal crosses before the read, the bound needs a different premise. The fixed detector variant also requires that its own extra observations satisfy any claimed timing and causal restrictions.

### Why the quantum conclusion is still conditional

The input law in this packet is explicit. It is not an implication from a rounded rule, finite observation or computational cost. The three statistical coordinates one can extract from a distribution on four classical tables have a tetrahedral range. The qubit score restriction comes from explicitly imposing the two-level trace representation. The proof shows where **that** representation fails for the tested cut. It says nothing that excludes a quantum subsystem partnered with additional resources or protected from these probes.

In particular no argument here constructs the hypotheses of CellsTwo for a different protected carrier, shows that a transported real flow is physically executable at every level and time, or supplies the control, spectator extension and soundness used by DenseInstrumentBridge. Isolated preparations and effects alone do not fix measurement updates or controlled phases. Dense control would only escape the finite witness by changing physical timing, attainable precision, the carrier assignment or one of the access assumptions. The first C account discusses a protected machine in which quantum instruments are supplied as a law. It is a consistency example with imposed quantum operations. Neither it nor a classical simulator that merely fits the two ordinary tests proves selection of that law.

The first missing transfer for the stationary example is specific. Prove from the physical inventory whether a programmer can reverse one addressed contact, independently set all stripe signs, drive a chosen contact to +2, resolve the extra levels and record two visits on a translated port. If the answer is yes for any witness, its stated qubit gap applies to that encoding under the corresponding launch conditions. If the controls are unavailable, a sufficient obstruction must persist under **all** attainable construction, precision, cooperation, return paths and control improvements. Failure of one reusability test does not establish such protection. A claim of a complete qubit would additionally require positive control of suitable states, instruments, entanglement and references in the same world.

## 6. Changes of direction and assurance

* [PLAN.md](PLAN.md) preceded the depth calculations. My first aim was to cause two rounded thresholds to yield a parity contrast. A search on a one-dimensional row produced a putative five-stripe drive of amplitude four. The signed lifting hypothesis failed. Four and minus four both reach the same residue, so transverse terms no longer cancel. In the actual field the terminal digits are 4,6,6,0 at period four and 3,4,4,6 at period twelve, instead of literal 4,3,3,4. The failure led to a direct calculation on all neighbours. A first draft of the replay accidentally omitted the central drive in that negative control. Restoring the fifth drive recovered the period-four result. The period-four expectation then failed at twelve, so the distinct true outputs are retained.
* I first found a working single-row choice with an additional central contact. Returning to the old aperture gave the four-contact literal solution and its reachability limits. The later one-contact trit and the four-level joint reading arose by retaining all raw outcomes, including levels that would fail an old mandatory-code task. The coordinator's earlier single-contact score example used a different change. The original two-tick parity profile is still checked independently. No claim is made of a fresh physical mechanism for supplying any of these contact changes.
* [EXTENSION.md](EXTENSION.md) records the move to collective access and the later clearance test. The local detector result uses ordinary choices only. The four-level single-shot result provides another route when two visits cannot be retained. The unforced reset fails for the new terminal probes even when one slice happens to look idle. The two different +2 controls illustrate different later consequences despite identical immediate readings.
* During proof development the first ordered-ring probes needed the standard order namespace and the built-in arithmetic tactics. Imported-library syntax for splitting conditionals and contradiction was unavailable in a standard-library-only file. The proof now uses explicit splits and order lemmas. A first archive normalization induction accidentally retained its hypothesis at the shorter length. It was replaced by a ring power identity independent of that hypothesis. The trit field congruence originally left an unbound control parameter. The final proof fixes the same parameter on both sides and handles periods four and twelve. These corrections changed no target values. All final files compile without warnings under the stated toolchain.
* Exposure was restricted to the prior C packet and its declared pinned inputs, the three other independent accounts after their seals, and the coordinator's synthesis messages. I checked the supplied first-shot manifest with SHA-256 558748443e3ce6513f7ef77d7c93cf3c0af9e62853dbddbf3d5bdb2f401158b3. The control coverage, entropy and operational interpretations are conditional research results. No independent opposition or priority assessment is implied.

### Replay in this directory

Use Lean 4.33.0 with its standard library, and Python 3 with assertions enabled. The local import is RegimeBound from RegimeGeometry. RegimeArchive is independent. Run the compiler in the order below. Use a fresh build directory, or an equivalent empty temporary directory. Command output should match [AXIOMS.txt](AXIOMS.txt) and [RESULTS.txt](RESULTS.txt) respectively.

```sh
set -e
mkdir -p scratch/recheck
export LEAN_PATH=scratch/recheck
for unit in RegimeBound RegimeGeometry RegimeArchive
do
  lean -j1 -o "scratch/recheck/$unit.olean" "$unit.lean"
done > scratch/recheck/axioms.log
cmp AXIOMS.txt scratch/recheck/axioms.log
(
  python3 -B station.py
  python3 -B access.py
) > scratch/recheck/results.log
cmp RESULTS.txt scratch/recheck/results.log
```

The four exact raw tables reduce by kernel computation. The printed theorem dependencies range from none to the standard propext, Classical.choice and Quot.sound. No external mathematics package, native decision procedure or extra axiom is used. The Lean files certify the finite cubic geometry and its measured inequalities, ordered algebra and the finite mask comparison at its explicit dominance hypothesis. They do not certify general quantum probability theory, the physical existence of an auxiliary detector or the complete census from the arm reduction. The Python scripts use only the standard library. The second imports the first for the matched binary control.
