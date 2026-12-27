# #868 | Replay, access and resource account

The scripts require Python 3.9 or later and the standard library. No random seeds, simulations, external data or Lean runs are needed. From the original physical/ directory, the authorised metered replay uses

    python3 ../meter.py compute phys-replay-assay python3 -B assay.py
    python3 ../meter.py compute phys-replay-rx python3 -B receiver.py
    python3 ../meter.py compute phys-replay-controls python3 -B controls.py

`assay.log`, `receiver.log` and `controls.log` are the corresponding first-author evidence. The initial assay-1.py and assay-1.log are preserved. The second version drops a redundant unused assignment in the contact control and prints short probability summaries. No numerical discrepancy or unexplained control failure was observed. First-author agreement between algebra and code does not replace non-author criticism.

## What is external and what is generated

* Raw site values, the two entries of the same site, passive propagation, the later sensitivity of a neighbour and the conditional histories on G follow from the specified starts and law. The observed receiver probabilities require no note or clock to occur. Each target entry is used once in the four-tick calculation per site. Tick −1 counts as the other initial slice.
* The carrier at the diagonal neighbour contains two successive values at tick 4. Its past consists of 192 symbol positions at the initial time pair. For two copies take two disjoint translates, 384 positions. Both output values and their joint distribution are well defined. Each single scalar is available to the law as input. The full two-entry decision is an extra readout.
* The analyst supplies target labels, the initial filter on G or parity, a chosen observation point and time, the joint comparisons, a record of trials, retry and any fallback fair coin. The study pays the probability cost of these filters. It has no mechanism for supplying them to a physical subsystem. The optional copied input is a same-form exceptional source. The fixed U reference is independent only under the product conditions in the report.
* There are no arbitrary contacts, switches, overwrites, reverse updates on demand or protected notes in the passive trials. A maker and tester have identical access. If a reader is granted all its own past and present entries and arbitrary functions of them, the equality event is available at once for this small comparison. Granting a maker and tester arbitrary external access to the original pair also removes any parity ambiguity immediately. These are control resources, not conclusions from microscopic reversibility. The archive's more powerful known-own-cell protocols are not presumed here.

## Geometry and doubling

For the receiver comparison give both the one-sided and enclosing sets of cells the same size. For side s in 4,8,16 let K={1−s/2,...,s/2}. The one-sided set is {1,...,s} × K × K. This is a box wholly on the positive side of the target. The other set is K³ with the target removed and (1+s/2,0,0) added, so it surrounds the target and has the same count. Both contain R. The companion repeats that construction at a displacement of 64 in the third direction. Past sets through T=s are disjoint between the two translates. The margin for **every** site through time T can be taken as T extra layers in every direction on both initial slices.

| Width | Ticks | Apparatus sites per target | Upper bound on initial symbols per target |
|---:|---:|---:|---:|
| 4 | 4 | 64 | 4,394 |
| 8 | 8 | 512 | 31,250 |
| 16 | 16 | 4,096 | 235,298 |

The last column is 2(s+1+2T)³. The exact minimal **structural** initial patch for R at ticks 3 and 4 has 129 symbols on 0 and 63 on −1. A larger passive observation set includes the same early output. The single-sector support and equality arguments already cover every finite enlargement respecting their hypotheses. The enlarged sets and times do not turn an early mathematical output into a durable note. Nor is an event requiring an ideal full transcript silently allowed to a single cell.

For the overlap histories the maximum initial radius of the specified patch is 13 in Manhattan distance. Take observation radii 13,26,52 and horizons 5,10,20. The three balls have 3,303, 24,857 and 193,025 sites. The complete input bounds, two initial balls of radius R+T, are 16,946, 129,794 and 1,016,450 symbols. These checks count space and margins. Only the first five ticks of the explicit history are claimed. Enlarging the horizon preserves those initial facts by causality. It does not verify long-term note stability. No large simulation was run.

## Effort under supplied readout

For the binary receiver experiment let g be the probability of externally obtaining the requested class from a random attempt, and let delta be the separation in the corresponding binary output event. There are no extra selected surroundings in this table. The joint event with the reference uses a fresh target and independent reference in each attempt, under the uniform product law.

| Comparison | g for a specified class | delta | Sufficient accepted trials for 5% error |
|---|---:|---:|---:|
| Recorded single symbol versus a specified source bit | 1/2 | 243/32768 | 363,679 |
| Equality of the receiver pair, target parity class fixed | 1/2 | 59049/1073741824 | 6,613,093,166 |
| Equality of coordinate sums, target class and fixed U companion | 1/4 | 3486784401/1152921504606846976 | 2,186,650,060,838,282,365 |

The error column is an elementary upper bound on effort, not an optimum or a native repetition protocol. For one accepted trial and equal prior weight the appropriate sign or equality decision succeeds with probability (1+delta)/2. Its accepted and correct yield per random attempt is g(1+delta)/2. A fair fallback on failed selections gives (1+g delta)/2. If the unsorted source bit is merely to be guessed from its receiver there is no need to select it and g=1 for that different task. The listed comparison assumes analysis of conditional populations with the labels concealed from the decoder. A retained source label would trivialise the decision.

For independent accepted attempts with the same hypothesis, compare the mean event indicator with the midpoint of the two probabilities. Variance is at most 1/(4n), so Chebyshev gives error at most 1/(n delta²). The numbers use the ceiling of 20/delta², with expected raw attempts n/g. The postulated analyst uses one inversion for the scalar, one equality for the pair, or two binary additions and an equality for the companion. Counting needs an integer up to n, hence at least ceil(log2(n+1)) bits for a simple exact counter plus trial tracking. A single sample seen repeatedly is not an independent copy. No cost-free physical accumulator, reset, preparation or repeatability is established. For fixed common H the independent-patch effort must instead be conditioned on H, as in [HISTORY.md](HISTORY.md).

## Controls and failure conditions

[controls.py](controls.py) checks the biased and shared source laws, a positive supplied additive parity test, the complementary binary symmetry, local sensitivity, geometry and the exceptional copied input on a specified receiving field. [receiver.py](receiver.py) checks that the uniform reference erases the difference in the supplied sum comparison and that both L rows are uniform. Identical inputs give identical event laws by direct use of the same kernel. In [assay.py](assay.py) the one changed initial symbol and the two reflected mismatches are explicit counterexamples to automatic calibration.

The archived finite-cutoff control is rounds/3-negativity/D3/PROOFS.md C4, P=1, with the coding in dur.cpp. This is a programmed test control already in the archive. The 24 combinations of state and input letter have distinct images. Enumerating all words leaves the parity mixtures indistinguishable through letters 1 and 2, then four words separate them at length 3. For example 1,1,2 gives both original bits. A prefix of identical distributions can fail after one additional observation. It gives no evidence about occurrence of that clock in either lattice rule.

The quickest independent attack on the main result is to test the conditional independence of the four private groups, including the four slice-3 entries, and recompute the response before sorting the source. A discrepancy there blocks the delayed receiver claim. A joint decision actually obtained by the same law would require a separate carrier and access audit. The two-colour result cannot be used to dismiss correlations in physical tuples without that audit.

[replay.py](replay.py) checks all three outputs byte for byte. It also compares the occurrence formula with all 16 patterns under each conditional source, checks the outer intermediate input in the history, and verifies identical as well as distinct input controls. `replay.log` records the result. From this directory use the metered command below for the combined first-author replay.

    python3 ../meter.py compute phys-replay-all python3 -B replay.py
