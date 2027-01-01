# A. Repeated late choice, a physical clock signal and access to the discarded answer

Depth test for #2170 under #1973. The sealed first A account posed the stationary challenge and preserved the failed original-port tests. This account gives new proofs and experiments in the same candidate update. **A fixed station can operate for every finite sequence on one dynamical sector.** A continuous incoming data stream can also mark its own arrival and trigger the second part of a steering operation, if given local actuators. The same microscopic cell then reveals both bits if sampled at more times. The material, admissible observations and supplied actuators determine what this result means.

| Installed experiment | Literal response | Where the organization comes from |
| --- | --- | --- |
| Short station | Four ticks after the choice, at the origin, 4 for zero and 3 for one | A marker pulse before each fresh pair, coordinated stripe contacts, clock and quiet channel |
| Free stream without steering | Both bits pass the origin on a known cadence | Two preloaded slices of phase-coded packets and quiet space |
| Steered stream | A choice at tick 0, response at 22, repetitions at spacing 72 | The same initial packets, two prescribed turns or a first command and supplied local conditional actuators |
| Additional short-station test | OR of both prepared bits at the original deadline | Independent use of a subset of the same contacts, with no recovery guarantee |
| Two short stations | A pair of late choices with all old tables still readable | Two parallel preparations in the same cubic field |

These are exact statements about specified supplies. The finite-history theorems have no fixed length cutoff. The original #2167 single-site inputs, original deadline and 4/2 code differ from these stripe contacts, times and 4/3 code. The separate longer 4/2 construction in the first account is unchanged and outside the Lean claims here. Their same-sector restoration remains open. No part of this account builds the timing circuits, external sources, quiet material or the constructors of those circuits from ordinary unselected stock.

## Physical state and signal

At each site (i,j,w) retain the previous and current raw slices, with digits represented by 0 through 7. Start the ordinary construction at −6 and −5 with all digits 3. At t+1 the new digit is

    ( floor((1 + sum of the six neighbouring digits at t)/3)
       − old digit at t−1 + prescribed current addition at t+1 ) mod 8.

An experiment without a drive uses addition zero. Choose the stripe i+j=0 modulo 4. At axial position w a command of value a adds (−1)^j a on this stripe only. The stationary output is the digit at (0,0,0). The proofs use integer coordinates and periodic copies, so they also give the quotient with transverse circumference four. This quotient costs four contacts per stripe. Along the axis use an unbounded channel, or enough length to cover the required finite horizon. Interpret a single-sector displacement as one with constant parity of i+j+w+t. All nonzero commands and packet displacements in both main designs are even in this sense. No other sector is spent as a reserve.

Lift a row b by putting 3+(−1)^j b(w) on the stripe and 3 elsewhere. The transverse neighbours cancel in pairs. The signed update becomes R(b(w−1)+b(w+1)) minus the old value plus the drive, with R(k)=floor((k+1)/3), provided the result is a valid displacement. In the proved ordinary trajectories all displacements have magnitude ≤2. The phase code uses the pulse shape of the pinned ObservationCycle.lean. Here all the local identities are proved afresh.

    f(0)=1, f(2)=−2, f(4)=2, f(6)=−1, f=0 elsewhere.
    P_c(z,t)=(−1)^(t+1) f(3z−t+c−2).
    B₀(z,t)=P₃(z,t),    B₁(z,t)=−P₅(z,t).

The identity f(n−1)+f(n+1)=−R(f(n−3)+f(n+3)) follows from the thirteen possibly active n and vanishing outside. Both B waves travel right. Reflect z to send them left. At time −1 either code has a single value −2 at its center. At 0 its two right-going arms, left then right, are (d,d−2) for bit d. The left-going arms are (d−2,d). The difference (−2,+2) **does not require knowing d**. This is the reason a late setting can redirect a stored bit without a second copy of its content.

## 1. Short station proved from its launch

Use centers a=−3,+3 with respective bits d=x,y. At local tick −4 add +1 at a±1, at −3 add 1−d at a. This produces 2−d at a on −3, −d on both arms on −2, and −2 at a on −1. Just before the choice, the arms are d−1. For question q=0 choose s=+1, for q=1 choose s=−1. At 0 add +1 at a−s and −1 at a+s. No more drive is needed for this shot. Both resulting packets move in direction s. Only a=−3s can contribute at the center at 4. The answer is exactly 4 minus the requested bit.

The next preparation starts 48 ticks later. Every nonzero axial point satisfies t−16 ≤ 3|w| ≤ t+16 relative to its own stage. For two stages with spacing at least 48, any simultaneous active sites are therefore more than two apart axially. Two packets in the same stage are separated by the six-site center spacing, with possible phase offsets accounted for. No two stages contribute to a common rounding operation. This proves superposition in this specific family. Both slices over |w|≤7 at −6 and −5 of the next stage are flat. The arbitrary finite list proofs include all previous and future scheduled interactions.

At any stage's deadline an earlier pair h stages back still has digits 4 minus its selected and other bit at w=16hs and w=(16h+6)s. Here s belongs to that earlier command. Four ticks later w=16h+6 shows 5 if q=0 and 3 if q=1. Thus a fixed space-time menu can record **every data bit and every question**, including when the launch region is quiet. One may sample both possible directions first and identify the relevant records after reading q. A further physical reader or return channel is not included. These actual readings refute replacement of the whole carrier by a reset patch for any interface containing the extra contacts.

### Remove the marker supply

Omit all −4 marker drives. Permit each bit an arbitrary ordered pair of distinct raw amplitudes on its single data stripe on −3. Keep the directional contacts, deadline, codes, quiet slices and geometry. The digit at the launcher center at −1, in order by input amplitude 0 to 7, is 3,2,2,1,4,5,4,4. Only one input gives the required −2 displacement, so no pair of distinct amplitudes supplies the two exact phase states. This table is from raw modular evolution, including the wrap case.

The exact pulse form is stronger than a correct digit. Of 56²=3,136 independent encoding choices tested in [bare.py](bare.py), **36** give every correct first answer. None gives every second answer at spacing 48 over all 64 ordered launches. The best minimum of the two second-question scores is 18/32. For example codes (2,7) and (2,0) give 21/32 and 18/32. No first word in these 36 builds cleared both slices of |w|≤7 at 43 and 44. This excludes only this bounded family. The marker has a demonstrated use. Its optimal cost is unknown.

## 2. Steering a moving supply without new markers

This second installation changes the input law. For a finite file of pairs indexed j from 0, place both B packets of pair j on the two starting slices at −2 and −1, with local argument t−72j and centers −3 for x, −9 for y. Equivalently shift centers left by 24j at fixed time. There is no request in this preparation. Each bit can be an independent fair draw, but future bits are already in the complete starting stock. A law requiring all future inputs independent of the *entire* current stock is inappropriate here.

Set t=0 locally at each late request. For the y request do nothing. For the x request add −2 on the left arm and +2 on the right arm of each center a at 0. At 9 make the same additions on both arms about a−3. The resulting trajectory of either bit at z=w−a is

| Local time | y requested | x requested |
| --- | --- | --- |
| t<0 | B_d(z,t) | B_d(z,t) |
| 0≤t<9 | B_d(z,t) | B_d(−z,t) |
| 9≤t | B_d(z,t) | B_d(z,t−18) |

At 8 the reversed and delayed-rightward profiles coincide at the older slice. At 9 their required difference is the second pair of additions. Hence each x request delays both packets by 18 ticks, and everyone exits rightward. The support band −48≤3w−t≤−4 contains both packets for all t. At spacing 72 different stages stay separated by at least 28 in this coordinate, enough to protect every threshold. Both finite launch slices and the entire command sequence project separately from the data and question lists. No recourse to an old source is needed.

### What the same cell can tell

| Requested at 0 | 4 | 8 | 22 | 40 | 44 |
| --- | --- | --- | --- | --- | --- |
| x | 3 | 3 | 4−x | 4−y | 5 |
| y | 4−x | 5 | 4−y | 3 | 3 |

The scheduled output at 22 is perfect. **The same cell at 4, 8, 22 and 40 determines the complete triple.** Tick 8 identifies the order. This is an access change in time only. The observations at 40 and 44 are after both commands. Before this test the claim that reading the scheduled answer exhausts the usable record would already require a restriction on sampling times. Even without a choice drive, repeated paired readings are a genuine free evolution of the prepared stream. The spatial record theorem gives the chosen and other digits after h further periods at 24h and 24h±6 respectively, plus the question four ticks later at 24h+6. Access to those records retains the usual charges for storage, comparison, timing and communication.

### How much timing is present in the matter?

The pulses contain their own marks. These are differences from 3 on the positive copy, with the opposite sign on the negative copy. On the x lane w=−3 a displacement −2 occurs at −1 and 17 and additionally at 35 when delayed. At the y lane w=−9 these times shift 18 ticks earlier. The lists hold exactly for the finite stream, including across successive launches. An instantaneous test would retrigger.

* At the x lane require a mark now and none 18 ticks ago.
* At the y lane require a mark now and 18 ticks ago and none 36 ticks ago.

Each condition identifies exactly the tick preceding a new first turn. The two detectors use their local center only. A controller with a 36-tick shift register can consume one fresh question symbol at that mark. For a finite implementation start the quiet history of the detectors before the first possible mark, for instance with the freely incoming profiles at −39 and −38. Every earlier mark in the finite list is then known absent. The proved trajectory satisfies the raw recurrence also at those earlier times.

For the second turn, consider each arm of each center c=−6 or −12. At time t require a displacement of 2 at c and, at that arm's own previous slice, a nonpositive displacement for the left arm or a positive one for the right arm. Each local test holds **exactly at t=8 of delayed rounds**. At t+1 the arm can use the fixed −2 or +2 addition accordingly. This substitutes a continuing physical signal for a second external copy of the choice. The event uses a present neighbour and the site's previous value, with the signs reversed on odd transverse copies. The axially separated pulses give a finite 45-phase truth table per lane and arm and a disjoint induction over all other times.

Three levels of implementation must be distinguished. The clock marks and direction-dependent signs are generated by the actual pulse dynamics. The second turn with a local conditional actuator satisfies a proved controlled recurrence. A stationary stream with both detectors and externally supplied queues then follows by induction on time from these tests and was checked on all 64 ordered pairs. No detector delays, queue routing, signed comparators or conditional drivers were manufactured in the free lattice. In particular a naive irreversible actuator is costly. At an active left contact with the adjacent center at displacement 2 the two possible old raw levels 3 and 5 produce exactly the same new value under this conditional rule. Fix all other current and old digits. The remaining updates use the same old digits at their own sites. Thus a memoryless version is many-to-one on unrestricted stock. An implementation preserving reversibility would have to retain a distinction somewhere or exclude one history by a supported-input constraint. Lockout, scratch bits and their renewal cannot be silently omitted.

## 3. Common material and qubit comparison

### A third terminal test without a new contact or deadline

Use the short experiment. Replace only its final command by one unit on each outer stripe at w=−4 and w=+4, with no inner drive. Each contact already appeared among the two ordinary commands. Independent combination and omission are additional rights.

At time 0 the four arm values in order are x,x−1,y−1,y. The relevant values at ±3 after one step are 2 and at ±1 they are zero. At 2 the two inner arms are 2−x,2−y and the center is flat. At 3 the inner neighbours are 1−x,1−y. The signed center response at 4 is R(2−x−y). The raw code is **4 minus (x OR y)**. The proof follows every raw update in the terminal cone after an arbitrary ordinary prefix. In the 32 dense launches followed by this test all 32 passed. Starting instead with this test, all 32 first answers passed, no pair of checked idle slices passed and the next ordinary use got 8/32. Treat this setting as a terminal intervention.

A second, later terminal reading gives XOR. At 0 send both waves inward by the offsets (+1,−1,−1,+1) at (−4,−2,2,4). At 42 the output is 3+(x XOR y). This changes the deadline and reverses the bit code. The signed axial check through 46 retains all nonzero sites and bounds the largest value of 3|w|−t by 16. The same bound below the oldest possible ordinary packet is at least 32 for the immediately preceding stage. The gap exceeds 6, ruling out a shared threshold. Thus earlier ordinary words preserve this terminal calculation. [terminal.py](terminal.py) also verifies all 32 raw pairs with one earlier shot. The later test is a finite computation and a separation argument. It is outside the Lean theorem for the OR deadline. No clean next trial is claimed.

### What the access change costs a proposed qubit

Adopt C's comparison law explicitly. Starting from independent uniform labels u,v, encode x=u XOR g and y=v XOR h, with (g,h) of weight 14,3,3,0 over 00,01,10,11 out of 20. Supply exactly these two encoded bits to the station, with no label or seed made available to the receiver. The prior calibration and the short station have different geometries. The mapping here is a new implementation of the same classical *table distribution*.

| Actual experiment | Target | Hits of 80 |
| --- | --- | --- |
| Short or stream ordinary choice of x | u | 68 |
| Short or stream ordinary choice of y | v | 68 |
| Short terminal OR in the ordinary port and code | u XOR v | 48 |
| Short late terminal XOR, or interpretation of both encoded records | u XOR v | 56 |
| Joint record of x and y | Both labels correct | 56 |

Each ordinary single choice sees no parity information in the mixtures over labels of fixed parity. Access to the continuing raw stream changes this conclusion. The table turns the three short fixed-deadline tests into a witness even when no joint read is authorized. For a single unassisted qubit, write the four states as Bloch vectors rᵤᵥ and the signed mean of each binary effect as c+m·r with ‖m‖≤1. The three balanced label signs for u,v,u XOR v are orthogonal along with the constant. The sum of squared contrasts (2p−1)² is bounded by the sum of squared corresponding vector coefficients, at most the mean squared norm ≤1. Randomizing independently among such protocols preserves the upper bound. With the OR test the installed scores give 51/50. Even losses of 1/320 in each accuracy leave the lower bound 25603/25600. This is a tolerance on each observed accuracy, also implied by a joint label and answer total variation tolerance per test. The arithmetic and the pulse response are formalized, while the qubit representation argument is on paper.

The unassisted joint version is stronger. A single measurement giving both guesses on dimension d can identify all four labels with probability at most d/4 by summing the traces of the four effects against the bound ρ≤I. Our joint success 7/10 exceeds 1/2. On the stream the joint record needs observations at several times on **one site**. Temporal aggregation still needs an apparatus. The extra tests disqualify a particular representation of this accessible carrier. They cannot rule out a protected qubit subsystem with an independent restriction on later probes, or prove that inhabitants can use every interface postulated here.

### A shared field for two laboratories

Use the short schedule in two parallel planes i+j=0 and 8 modulo 16, with transverse circumference 16. Apply independent stripe commands on the two planes. Each signed pair cancels transversely, and no site lies on both. Both experiments run in one raw cubic solution for arbitrary finite histories. Current settings at time 0 reside at least eight edges from the opposite plane and cannot affect its time-4 outputs. At equal stage numbers the two literal answers and both other records are simultaneously present. This realizes response tables at separated fixed stations under any chosen joint distribution of these supplies and settings. It supplies no independent random source. A physical comparison across the separation must occur later.

For instance, let the commands be independent fair bits and fix both laboratories' two-bit tables and any prior history before them. The four equations requiring the XOR of the replies to equal the product of settings have inconsistent parity, so at most three hold. The all-zero tables attain 3/4 under these settings. An imposed distribution depending on the settings can change that result. The geometry does not establish the required statistical independence, and agreement with a correlated Bell table would not establish a qubit. The repeated use of carried records in D's tests likewise needs a specified access and separation hypothesis.

## 4. Resource and robustness checks

### Counting the complete stock

For a fixed drive word the finite torus update is invertible, since subtraction of the new digit from the same rounded neighbour sum plus the known drive recovers the previous digit. A finite prefix of the short program through the last reply and its marker check needs only a finite backward cone. With n stages and transverse size L, fixing both slices for |w|≤48n+9 already covers the larger quiet check in the first account. This sufficient full prescription costs 6L²(96n+19) bits of departure from uniform, without implying minimality. The active parity alone suffices for the specified raw reads. The stream instead needs a growing field of aligned packets. For either finite prefix a sufficiently long axial ring includes all active packets and their travelled support. A finite stock theorem on that ring must include the full ring or an equivalent closed extension.

There is a sharper price for the specified archive. On any finite closed carrier of K stocks, let F be the family whose every n-word output includes both earlier data digits **and the request flags**, as given by the short spatial archive. The scheduled archive times are after the last drive. The final two-slice state mathematically determines these earlier reads by inverse unforced evolution. This inference is for counting only. The 8ⁿ maps from F to final stock have disjoint images because they reveal different triples. Each is injective, even if the family has many physical variants. Therefore |F|/K≤8⁻ⁿ. Any law freely concentrated on F costs at least 3n bits of departure. The stronger bound uses this particular archive requirement. The ordinary two-answer task alone gave 2n in the first account.

This matches B's accounting at the supplied short station. The two fresh fair bits are recoverable at the common request cut, and the final stock records a further bit about the independently chosen request. On the fixed finite carrier with all drives prescribed at their stated slots and a guaranteed archived family, final entropy increases by exactly 3n under independent uniform triples. A late data replay or an external eraser is absent. In contrast, for the *preloaded* stream on a large enough ring the 2n fair bits are already contained in its starting stock. The preloads are distinct, as follows from the record theorem with all settings fixed. With no other uncertainty, final stock entropy is 3n and the increase is n. Alternatively an accounting at a material entrance must explicitly charge the prepared pulses and any correlations they carry. Treating the same data first as a free part of stock and then as fresh independent bits would count them twice. The conditional comparator variant agrees on the nominal trajectories. Extending its information accounting to arbitrary hardware must account for its controller and possible losses.

For a truly uniform initial stock a selection event guaranteeing this archive can have probability at most 8⁻ⁿ. With bounded density C relative to uniform the bound becomes C8⁻ⁿ. Guarantees for all words differ from conditioning on actual successful histories. For the latter, the first account's inverse by an error word and unasked bits gives at most C2⁻ⁿ times the volume of the allowed binary error ball under the closed and fresh hypotheses. No positive-probability survival event by itself creates an indefinite above-chance fresh ability under those assumptions. None of these arguments identifies the physically correct initial measure.

### What fails on the next use

[raw.py](raw.py) independently propagates all raw sites of a 4×4×256 torus, except for the explicitly shorter rings. It stores axial digits in 16-bit fields. Multiplication by 171, right shift by 9 and masking implement floor division by three for every input from 0 through 43. The product fits 16 bits. The mask removes neighbouring fields, and adding 8 per field before subtraction prevents borrows. The checker compares 1,152 uncompressed updates before running the experiments. No disruption is absorbed at a boundary. Each row below counts all 64 ordered words of two uses, including ones where the prior attempt failed.

| Short controls | First hit | Idle at 42 and 43 within 7 | Second hit |
| --- | ---: | ---: | ---: |
| Full | 64 | 64 | 64 |
| Skip one marker site on the first use only | 64 | 0 | 2 |
| Skip that site on both uses | 64 | 0 | 1 |
| Omit its whole stripe on both uses | 32 | 0 | 40 |
| Delay both choices by two ticks, keep deadlines | 32 | 16 | 24 |
| Axial circumference 24 | 64 | 0 | 56 |

The missing site is (0,0,−4) on the marker tick. Both a time-local answer and a short quiet check have to be distinguished from continued capability. The narrow-ring result is a direct counterexample to ignoring returning material.

| Stream controls | First hit | Second hit |
| --- | ---: | ---: |
| Full scheduled turns | 64 | 64 |
| Mark recognition and local feedback | 64 | 64 |
| Fire on every mark until the choice file runs out | 40 | 33 |
| Omit restoration at tick 9 | 48 | 34 |
| Restore at 7 instead | 32 | 23 |
| Restore at 11 instead | 64 | 34 |
| Restore at 10 in the other sector | 48 | 34 |
| Axial circumference 32 | 20 | 23 |

The recognized and scheduled stream runs agree also on the full final two slices. The blind version removes the 18- and 36-tick checks and stops providing first turns once each contact has consumed two symbols. It keeps the local second-turn test. The simulation supplies perfectly correlated copies of one setting file to the first-turn contacts and a local history buffer per stripe copy and center, with the result applied on both adjacent arms. It discards old delay bits. The controls charge all scores but do not simulate an in-lattice realization or renewal of these external resources. The 32-ring can even interfere at preparation and is a changed geometry.

## 5. Verification and changes of direction

The first package is sealed. [PLAN](PLAN.md), [BRANCH](BRANCH.md), [STREAM](STREAM.md), [SENSOR](SENSOR.md) and [CLOCK](CLOCK.md) record the depth work in order. Before comparison I used only the earlier screened material listed in the first account. For this stage the prior manifest verified as stated in PLAN. I then used B's closed-cut accounting, C's rational masks, dimension comparison and separation test, and selected D timing and recovery arguments. No new external research or repository operations entered this work.

### Dependency ledger

[Renewal.lean](Renewal.lean) imports Std only. It is standalone. The prefix Renewal is omitted in this table. The exact statements are in the source. A schedule argument is a list of arbitrary Boolean triples in chronological order, with false selecting x. Time and coordinates are integers.

| Claim | Main declarations and ingredients |
| --- | --- |
| Pulse and short launch | f_identity, shape_step, finite_launch, shot_step. The local table checks 8 triples × 6 times × 13 positions. Outside the table lies a proof by support or the exact wave recurrence. |
| Short recurrence and records | shot_band, apart, split_round, row_step, prefix_out, drive_one, signals, transverse, realized, unique, select, cleared, archive, answer_and_question. These connect an actual raw recurrence to the explicit solution, in both existence and uniqueness directions. |
| Third access | possible gives existence for arbitrary prescribed controls. same_past, gate_start, gate_step, at_command, cone_step and terminal_or prove the changed terminal read, for any ordinary prefix. Masks.scores verifies the finite counts and integer comparisons. |
| Unbounded stream | Train.junction checks both interfaces of a turn. Train.track_step, duo_support, separate_belt, belt_step, load, current_command, operates and determined give the raw trajectory, split payload and commands and uniqueness from the initial two slices onward. Train.retained, stationary, timeline and decode_trace give the spatial and temporal readouts. |
| Timing from the field | Train.finite_events and ticks_finite use 45 possible relative ticks per local center, with the omitted ranges handled by support. Train.local_trigger, feedback and collision give the second turn and the lossy-map warning. Train.ticks, clock0, clock1 and synchronized identify the first marks. No logic hardware is postulated by the proof. |
| Two laboratories | Twin.cancel, separation, exists_field and joint show one complete solution with both records and both sets of contacts. The causal and probabilistic interpretation is on paper. |

[RenewalAxioms.lean](RenewalAxioms.lean) requests the dependency lists for all 107 named theorems. The [results](AXIOMS.txt) list 74 with propext, Classical.choice and Quot.sound, 26 with propext and Quot.sound, four with propext alone and three with no axioms. The release used Lean 4.33.0 with one thread and kernel decisions, with no native proof procedure, new axioms or placeholders. No prior Lean module was imported. These checks do not formalize thermodynamic cost, generic likelihood, qubit representation or the engineering of an actuator. Theorems are pointwise for every finite list. On an infinite channel the short picture extends by causal consistency. The one-way train extends by the band bound, since at each site and time only finitely many packet terms or commands occur. This last infinite-list extension is on paper.

### Failures retained

* The first support estimate for local tick 1 used |w|≤4, but a wave of bit zero can already reach 5. The final proof uses a larger window including its neighbours. Early attempted Lean case splits also left goals about integer casts, phase boundaries, branch simplification, equality instances and an overgeneralized clock condition. I used explicit junction equalities, finite checks and induction instead. The first dependency inventory missed the outer namespace on Masks.scores. It was corrected and fully rechecked.
* [collide.py](collide.py) showed that a simple inward command misses XOR at the intended deadline. [parity.py](parity.py) tried 6⁴×7=9,072 simultaneous even-site offsets on the five possible sites −4,−2,0,2,4, arm values −2 through 3 and central value −3 through 3. Only signed profiles staying within the lift bounds through tick 4 are considered. No pattern with exactly two different constant outputs on the XOR fibers passed. [nor.py](nor.py) tests alternative truth tables in that same family. The OR table had 203 settings and AND had 150. Checking the original contacts gave the two-outer-stripe choice directly proved above. No minimality claim. The later XOR success changed the read time and code.
* The exploratory OR via a single central −1 also gave the desired first table but attempted continuations of that signed-row calculation left the allowed amplitude range for 00 by 32 and for 11 by 34. I make no signed-plane claim about those continuations. The reported dense clearance controls use the two outer contacts and full raw arithmetic.
* The initial Python implementation of the preloaded packet reversed its sign. A displacement bound stopped the run. The repaired sign is positive precisely when t mod 2 differs from the encoded bit. The sparse [stream calculation](stream.py) tests all 8, 64 and 512 words through lengths one, two and three, with all old feeds and question records. The dense implementation checks every ordered pair under the stated perturbations. A one-pulse timing scheme for restoring rightward travel without any later actuator has not been established.

### Replay and next obligation

From this directory verify SHA256SUMS, then run `python3 -B reproduce.py` with Lean 4.33.0 on PATH, or pass its executable as the only argument. A fresh temporary build is compared to [AXIOMS.txt](AXIOMS.txt), and all seven deterministic controls to [RESULTS.txt](RESULTS.txt). This uses Python's standard library only. Replay timing varies.

The strongest next test is an actual repeating local gate in the unmodified field. It must exploit the incoming timing marks or a different physical source, retain enough information for a reversible update, deliver the requested pulses, and restore its own ability after every real input. Uniform matter and a rare subset of survivors are not interchangeable with this organized supply. No inference establishes an intrinsic access cutoff, universal quantum probability law or a common complete qubit realization.
