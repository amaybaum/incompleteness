# Physical preparation, maintenance and the cost of hiding parity

## Decision

**The restrictions can be too strong or too weak. We found no selection of the quantum limit.** In the rounded binary law a recurring eight-site reader can appear to hide parity while retrieving either of two bits perfectly. The very same run can put the two answers in separate places. A slightly larger reader puts their parity at the same output and deadline used for the individual readings, and returns just as soon. A physical preparation with one initial site per bit also exposes parity, partly through information left outside the intended record.

**There is a finite obstruction in the other direction.** In all 218 tested partitions of the eight-site cube with one to five data sites, if every allowed one-site sample anywhere after loading hides parity exactly, average retrieval is at most 75%. The proof allows arbitrary stochastic preparation on those data sites. The assumption about which probes are available matters.

**Return after use, fresh service and repair differ.** The closed devices return exactly but repeat the same data. A local open device takes fresh requests indefinitely with a prepared stream and still exposes parity. A finite closed reversible device cannot attract genuinely damaged states back to an indefinitely correct service cycle. Repair in a larger open world remains possible in principle. No single construction here both repairs damage and enforces a quantum information limit.

For #2116, #1973 M2 and #914. One investigator using release 3.2.4 and earlier work on this branch. Independent calculations without consulting Claude's new investigation. The earlier comparison was known, so this is not a blinded replication. Exploratory mathematics and exact finite checks, no Lean or independent certification, no priority claim, premise or manuscript change.

## Question and benchmark

Take two independent fair bits x,p. Ask for one of them with an independent fair choice. The score is the probability of the correct answer. Parity is x XOR p. Exact hiding means the two parity classes, each equally mixed, give identical statistics for **every** admitted procedure, including parity probes different from the two retrieval settings.

For a useful quantum comparison take an isolated qubit whose Bloch vector has components ((−1)^x,(−1)^p,0)/√2. The two parity mixtures both have zero vector. Reading the requested axis succeeds with probability (1+1/√2)/2, about 85.36%. See the [single-qubit bound](../round9/REPORT.md#quantum-comparison) for the resource assumptions. Matching that number after tuning a noise rate would not explain it. Here a decisive positive example would need both a score above the parity-hidden classical ceiling and a physically justified restriction against the stronger readers, with an explanation for the upper limit. This is a single-system test, not a derivation of quantum mechanics.

## Local implementation

Use the rounded alternative in SM §§4.1–4.2 at q = 2 on the infinite cubic grid. Each bit one tick ahead equals the bit one tick back XOR the indicator that two, three or four of six present neighbours are one. No new links, changes between ticks, or special update sites. Two starting slices are supplied. A box of finite support is invariant in both directions because a site immediately outside has at most one neighbour inside. There are no reflecting walls in the calculation.

Use the sector in which i+j+k+t is even. The other sector is blank. List the sites of {0,1} × {0,1} × {0,...,h−1} by even spatial parity first, then odd, and lexicographically within each group. Number them from zero. A word s sets site i to bit i of s, at tick 0 for even sites and tick −1 for odd sites. All other bits are zero. One word step updates the odd sites and then the even sites. After n steps the odd positions represent tick 2n−1 and the even ones tick 2n. This distinction matters for the times below.

The program is an initial pattern, independent of x,p. Programs and preparations are specified on disjoint positions unless otherwise indicated. An output here is the value of an actual site at a preassigned time. No table lookup is needed at runtime. Admitting a site as an output is an access assumption. It does not itself implement a permanent note, a downstream decoder or a decision to run a different experiment later.

## One extra layer changes the verdict

First isolate the proposed record from its source. Put (x,x,p,x) on the four even positions of a 2 × 2 × 2 cube, in the order (000,011,101,110) of spatial coordinates. The four remaining sites carry any program. This triplication is supplied for the isolated test. Its physical generation is tested below.

The two-tick permutation on all 256 words has only periods 1, 2, 3 and 6. Every word is back after 12 ticks. Over every program, every odd site and the entire period, the possible single raw answers are just 0, 1, x, 1−x and p. This covers all times by recurrence, and every such answer hides parity. Program 0 gives x and program 48 gives p at the same site, index 6 at tick 3. The apparent score of 100% with hidden parity exceeds the quantum benchmark.

**What breaks the appearance?**

- Under program 48, sites 4 and 6 at tick 3 simultaneously contain x and p. A joint outcome already distinguishes the parity classes. Declaring only a single site readable is substantive.
- With program 0, the original site 2 carries the actual XOR at tick 2. Excluding source positions matters as well.
- Add a layer, making h = 3. Keep the four data sites at exactly the same coordinates. Their indices are now 0,2,3,4. In the expanded cube index 6 is at (0,0,1), outside the four data positions. The following settings all give the requested bit there at tick 3. All return the complete start by tick 12 on every input.

| Question | Program word excluding data | Replies in order 00,01,10,11 |
|---|---:|---|
| x | 0 | 0011 |
| p | 576 | 0101 |
| XOR | 738 | 0110 |

Thus the extra room removes the restriction even for a single physical output and the same return deadline. This experiment changes the number of sites. It is not a comparison at equal total volume.

## Generating the record in the same world

In the 2 × 2 × 3 box put x at index 7 and p at index 10, both on tick −1. Set all other positions from one of the following fixed words s. The initial integer is s+128x+1024p. Each label changes just one initial bit. At tick 2 the four data sites **always** have (x,x,p,x), irrespective of the program. The same update, without intervening, gives the results below at index 6 at tick 27.

| Program s | Output | Common return in ticks across four inputs | Wrong outputs after a fault |
|---:|---|---:|---:|
| 770 | x | 36 | 19/48 |
| 842 | p | 528 | 22/48 |
| 768 | XOR | 72 | 20/48 |

All twelve starts return at tick 1584. The raw answer is available much earlier. The request was encoded before the preparation finished. This is an autonomous input-to-output process, not an independent late choice. Fixed biases, a quiet exterior, phase and the initial labels are supplied. Generation from two primitive bits does not establish spontaneous assembly.

**Causal check.** The four-site pattern is insufficient to explain the result in isolation. At the cut (ticks 1,2) replace only the four-site record by each of the four legal patterns while keeping everything else. For program 768 the output truth tables for the four different residual states are 0010, 0101, 0110, 0110. A reader acting only on the pattern would have given 0110 throughout. The other programs also fail the substitution test. These diagnostic replacements do not occur in unmodified runs.

A separate control uses 768+128x+8p at the start. This changes the p source. The same pattern forms at tick 2 and index 3 gives XOR at tick 4 across **all 16** replacements. That site initially holds p itself. This is evidence of physical combination, not of output to a separate observer. Both controls make the source, intermediates and permitted outputs part of the resource accounting.

## When exact hiding forces a classical ceiling

Return to the smaller cube. Choose any subset D of one to five of its eight positions. The source may send **any distribution** over words on D for each label pair. All preparation dependence entering the experiment must be included in those words. Allow arbitrary independent program bits on the complement, and any one raw site reading at ticks 1 through 11, including sites originally used by the source. The complete word still returns at tick 12.

For a fixed D put one column per possible source word. For every program, site and tick put its 0/1 response across these words in a row. Add a constant row. The ranks are as follows.

| Data positions | Partitions | Rank for each |
|---:|---:|---:|
| 1 | 8 | 2 |
| 2 | 28 | 4 |
| 3 | 56 | 8 |
| 4 | 70 | 16 |
| 5 | 56 | 32 |

The replay uses exact elimination modulo the prime 1009. A nonzero maximal minor modulo that prime is a nonzero integer minor and proves full real column rank. Constant zero responses in the blank sector can be omitted. The rank test does not assume that an observer can physically perform matrix inversion.

Let d be the difference between the two parity-conditioned source distributions. Exact parity hiding implies every row has zero dot product with d. Full column rank gives d = 0. Thus even the entire input word has identical distributions for the two parity classes. This rules out a quantum advantage here **even if the retrieval decoder is later strengthened**, provided no additional preparation information enters.

For completeness, write a = (−1)^x, b = (−1)^p. Given the word, one can mathematically sample the two retrieval procedures with independent seeds to get guesses G,H in {−1,+1}. This argument bounds probabilities and requires no physical joint decoder. Pointwise aG + bH ≤ 1 + abGH. Since the word is independent of parity, E[abGH] = 0. Average success is at most 1/2 + 1/4 = 3/4. This is an exact-hiding result. It gives no uniform stability estimate for small nonzero leakage. It is not a theorem about larger cubes or a rule that forbids reading all former input sites.

## Self-maintenance requires a separate test

**Closed recurrence.** The programs above restore their initial cells. They also restore the old inputs. Repeating the same computation forever is weaker than replacing them with independent messages. A reversible autonomous finite system has only cycles. If a damaged trajectory differs from a healthy one in a specified service output at any phase, that difference returns after a common multiple of their periods. Thus it cannot permanently recover the same whole periodic service after a genuine error. The same argument applies to any finite-support rounded start after a finite disturbance, using a box containing both starts and the disturbance. It does not preclude finite-time repair, masking an error that never affects service, a change of phase judged acceptable, or recovery in an open system.

In the generated runs flip one of the 12 active bits at the preparation cut, one trial per position per input and program. There are 61 wrong answers in 144 trials. At tick 1584 none of the 144 restores all ten **non-input** bits. This is a scheduled test, not a claim that every transient deviation destroys every service.

**Fresh requests with a supply.** Use the [two-face construction](../round3/REPORT.md#exact-evolution) translated vertically by one. A ready bit at the origin is one at tick 0. For label x put a diagonal line i+j=t−(8+12x) on z=2, and for p use 8+12p on z=−2. All lines are specified on the two initial slices. At tick 26 the marker holds equality. A single hit clears it and a simultaneous pair restores it. At Q = 32,44,56,... send a pair with arrival Q+1−c for each fresh request c. At Q+1 the physical answer at (0,0,1) is c times the stored equality and at Q+6 the marker is restored. The fronts of distinct arrivals are separated by at least 11, so the single-encounter argument iterates. With c = 1 the reader can distinguish the parity classes perfectly. An indefinite run needs an unbounded prepared supply. No new choice generator is inferred.

The replay checks all eight three-request strings for each label pair, with and without a marker flip at tick 26. It retains |i| ≤ 70 on each line, enough by the unit causal speed through tick 62. The flip reverses the stored bit and the next probes keep the wrong value. We therefore obtain repeated use without autonomous correction. Keeping only the starts in which the enabled marker survives would select x = p and invalidate the independent-label test.

**Why the additive alternative does not rescue this test.** If the complete starting state is a sum of a data-dependent contribution, an independent program contribution and fixed apparatus, linear evolution keeps that split through every preparation and maintenance phase. A fixed binary output is f(x,p) XOR g(request). Its two possible answers have constant parity across input pairs, giving at most six successes out of eight as in [round 9](../round9/REPORT.md#where-physical-computation-really-is-limited). This argument does not apply to an external nonlinear decoder or to unrestricted changes of output location.

## Evidence and scope

Run `python3 -I -B replay.py` in this directory with standard Python 3.10 or later and compare the JSON with `expected.json`. The checker verifies all 256 and 4096 word transitions against direct sparse cubic evolution, with no wrap-around. The examples were selected by exploratory search. They establish existence. Only the stated enumerations are exhaustive. These are checks by the same author.

No step adds a state-dependent or distant link. For spacelike separated binary settings with independent choices and no communication the usual local bound also remains. For any fixed shared history the two products of a local sign A with B₀+B₁ and of A′ with B₀−B₁ sum to ±2. Averaging cannot exceed 2. This separate Bell observation does not decide the single-system question.

**Remaining test.** Can a finite reader maintained by a local stream restore its service after an unknown fault while retaining access to either bit and preventing parity extraction even through its supply and outgoing waste? Require fresh inputs, correct operation after damage and a bound against every probe in the same resource class. The closed example fails the repair test. The open example fails both repair and hiding.
