# A delayed comparison becomes a dimension test

#2177 · #1973 M1–M5. After the independent starts, I combined B's double recorder with A's dimension question and C's common-history test. This is a second physical discrimination experiment. It uses q=3 throughout. No translation between binary and ternary universes is needed.

## Finite experiment

Two copies of the accepted square carry input bits a,b and blank targets. A strip between them is prepared as in [Double.py](Double.py), including one independent central program p. This separate dense implementation uses a flat background 1 on both slices. The rectangle has 105 positions in each slice. Every exterior site has at most one rectangle neighbor, so replacing the exterior by 1 is exact by induction. The strip and the outside carry no input label. The two input patches together are the specimen, physically a pair of binary codes. No fresh intervention after initialization.

| Tick | Internal event |
|---|---|
| 12 | Both targets record. The two values at (1,2,0) and (1,32,0) are 2−2a and 2−2b. |
| 24 | Both original squares including both slices are restored. Two separate locations (1,14,0), (1,20,0) hold 2−a, 2−b. |
| 27 | Site (1,17,0) becomes 2 minus AND for p=0 or 2 minus OR for p=1. |
| 28 | With p=0 the site (1,18,0) distinguishes all three tested preparations. |
| 34 | Site (1,20,0) equals the label a+b on those preparations. |
| 36 | Two sites (0,17,0), (2,17,0) both encode the label by the same cyclic permutation. |

A one-site substitution at tick 28 in each of the three runs can change (1,19,0) one tick later. This is an analyst's causal control. The later signals also have other paths from the preparation. They are not proved to be copies caused only by that substituted trit.

Use A=11, B=01, C=00. Count gate true as +1. With OR first and AND second the signed rows are (+,+), (+,−), (−,−). Thus I3=5 at one site and time, with a common two-setting apparatus. Replacing C by a uniform **two-bit** law gives 7/2 here, below the qubit bound. This is a useful negative control. The distinct binary parity apparatus gives 4. In both cases the input is larger than one bit. The hypothesis tested is whether a single unassisted qubit could stand in for that **entire** input. Two qubits encoding classical words can account for it. The two independent recording sites are not individually disqualified.

## Exact common fit for this cut

Keep the three labels i=a+b with a≤b. The physical conditional input word J is i with probability v, otherwise a uniform one of the three, 0≤v≤1. The preparation law is supplied. Grant arbitrary mixtures of labels. All preparation information available to the receiver must pass through the single sampled J. This includes waste, waiting times, fresh programs and correlations with future controls. It suffices for all further physical transcripts to be common stochastic maps of J and the same externally specified policy. These maps include adaptive interactions on the sampled input. No extra correlated access to the randomizer or sender is allowed. All later records including failures have to be simulated. Charge the receiver for simulating the finite conditional dynamics. The target allows arbitrary local classical processing after its one quantum message.

If the tick-34 trit is an accessible readout, the minimax worst-history total variation for one transmitted qubit, with or without independent shared classical randomness, is

$$
\Delta(v)=\max(0,(2v-1)/3).
$$

For the lower bound use uniform i. Any three-effect decoding has average success at most 2/3 because each probability is at most the trace of its effect and the sum of the traces is two. Conditioning on a shared random seed leaves this true. The physical trit succeeds with probability (1+2v)/3. At v=1 this is a one-third gap. More generally a checked readout error η loses at most η in this bound.

For the upper bound take three unit vectors nᵢ at equal angles in one plane and use qubit Bloch vectors min(2v,1)nᵢ. Use effects (I+nⱼ·σ)/3. They sum to I, and the probability of j is (1+min(2v,1)nᵢ·nⱼ)/3. This reproduces the physical input distribution at visibility min(v,1/2). Feed the result through the same conditional simulator for every policy. TV contracts, and convex combinations respect the label mixtures. The construction uses one common encoding and a single decoding for the whole family. For v=0 the encodings agree on identical source laws. For v>0 the original three laws are affinely independent. The numerical control checks 117 probabilities with fractions. An early arithmetic check used floating division at saturation and was replaced by rational division.

The upper bound applies even if an internal observer can only act on a subset of those records. The lower bound requires the specified trit or an equivalent accessible comparison. A local value followed by a physical consequence is demonstrated. Autonomous extraction, scoring over independently randomized runs and construction of the preparation laws by inhabitants are further requirements. A single-site value in the field is not a free declaration that inhabitants can measure it.

## Scientific boundary

This same law and device admits a noisy domain with an exact one-qubit simulation and a larger domain that defeats it. The simulator measures once and runs classical dynamics. It gives no simulation of arbitrary quantum interventions in the other direction. At v=1/2 the compatible fit can even use one classical bit with a shared random pair of distinct labels. Send the true label when present, otherwise choose uniformly from the pair. Lower visibilities add random replacement. With private randomness alone a classical bit cannot do this at any positive visibility because the three probabilities are affinely independent. The threshold concerns information resources, not a physical selection of quantum mechanics.

The restoring squares and the comparison use the **same** q=3 material. The noisier domain would require a physical reason why the cleaner preparations, the mixing flags and all independent routes to the source are unavailable. A program or factory supplying any three certain input words as above defeats it. A finite horizon alone supplies no such reason.
