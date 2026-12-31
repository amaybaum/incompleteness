# Independent first-hit calculation

I made this calculation before opening the authors' files or reading any proofs. The supplied SHA-256 manifest digest matched and its file checks passed. My starting data were the review instructions and the tick problem.

Take a common measure on runs and a fixed finite horizon of m ticks. Count each run at most once per tick. A run may have up to r repeat hits after its first hit. At each tick the correct mass is at most the incorrect mass, counting both first and repeat hits. I take the score to be the fraction correct among runs with a hit, judged only at the first observed hit. Misses can also count as failures if the score uses all runs as denominator.

Write f_j for first-hit mass at tick j, b_j for its incorrect part, q_j for all repeats at j. Then f_j ≤ 2 b_j + q_j. This allows every repeat to be wrong. Write F_t and B_t for the corresponding cumulative first-hit and incorrect-first-hit masses and set them to zero at nonpositive indices. A first hitter at j has used at most min(r,t−j) repeats by t. Therefore

    F_t ≤ 2 B_t + ∑_{j<t} min(r,t−j) f_j
        = 2 B_t + ∑_{a=1}^r F_{t−a}.

This prefix estimate allows deferring repeats. A direct pointwise claim that q_j is bounded by first hits within the previous r ticks would fail for deferred repeats.

Let A_t = 0 for t ≤ 0, and A_t = 1 + ∑_{a=1}^r A_{t−a} for t > 0. Induction using B_{t−a} ≤ B_t gives F_t ≤ 2 A_t B_t. With m > 0 and F_m > 0, first-hit accuracy is at most 1 − 1/(2 A_m). The same bound applies to unconditional success, multiplied by the probability of a hit. It is 1/2 for r = 0, 1 − 1/(2m) for r = 1 and 1 − 2^(−m) for r ≥ m−1. With no hit the unconditional score is zero and conditional accuracy is undefined.

To attain equality, start with one bad and one good first hitter. In each later tick, every run that first hit during the last r ticks repeats incorrectly. Introduce one fresh correct first hitter per repeat. Each nonempty tick ties, all allowed repeats are used as early as possible up to the horizon, and B_t = 1 throughout. This gives 2 A_m runs. Rescaling gives a probability model. For N positive equally weighted hitters, take ceil(N/(2 A_m)) bad starters, match as many as possible with good starters, replicate the schedule and truncate the fresh arrivals when N runs have hit. This gives the exact rounded optimum.

The witness uses freedom to change from correct to incorrect on a repeat and freedom to set hit schedules. Fixed persistent correct records, a stronger half bound within each history or an intervention that stops runs can change the feasible class. If correct first hits are themselves observable events, the scoring rule can be applied online. A restriction only on each separate tick still need not hold on the subset reaching that tick without an earlier hit. Physical realizability requires a separate argument.
