# How many final records suffice for an approximate answer?

This is a joint test for #2168. Can a finite observer distinguish what matters to a specified precision even though exact recovery of the continuation fails? The precision below is in the paper's label coordinates. It is a mathematical choice of target, with no invariant gravitational interpretation assumed.

## 1. Specify the experiment before counting

Fix one common observer, one parallel axis and any nondegenerate compact interval J strictly inside the interval of Theorem 7.2 in [Vacuum gravitational collapse I](https://www.alphaxiv.org/abs/2612.cosmic-censorship.pdf), pp. 42–43 and 52–55. Use the entire Hilbert cube of labels x, indexed from 1. The selected maximal family in §7.5 also works, by density as explained below.

Write F(x,t) for the tidal reading. Use joint continuity on the cube times J and separation of every distinct pair somewhere in J. These are the only features of the construction used here. For the latter, equality times are locally finite. The former uses the continuous dependence on controls in §§7.2–7.3, with the axis and launch fixed. For the selected family use the same traces before maximal enlargement.

Ask for a decoded label within ε > 0 in the metric

    d(x,y) = sup over j ≥ 1 of wⱼ |xⱼ − yⱼ|,    wⱼ = 2^(1−j).

The observer may choose a finite sample schedule in J, finitely many quantization bins and some strictly positive tolerance η for independent worst-case absolute errors (all combinations allowed, no probability model). Count only distinct final answers, with arbitrary fixed decoding. The number of samples, internal storage, bin sizes, prior model and processing time are separate costs.

## 2. Exact count for the final answer

The minimum number of final answers, optimizing over designs and positive noise tolerances, is

    M(ε) = product over wⱼ > 2ε of (floor(wⱼ/(2ε)) + 1).

Empty products equal one. The minimum fixed-width output uses ceil(log₂ M) bits. For ε = 1/8 the active coordinates have widths 1 and 1/2, so 5 × 3 = 15 answers suffice and four bits are necessary. Width 1/4 needs no bit. This count includes the effect of requiring some robustness, however small. It does not price the apparatus.

**Lower bound, including adaptive measurements.** On an active coordinate of width w use the grid 0, 2ε, ..., 2ε floor(w/(2ε)) in scaled units. Take their product and fix all inactive coordinates at the midpoint. Feed the exact readings of each grid point to the procedure. By uniform continuity on the compact product, each such transcript is also possible throughout a whole relative neighborhood of its point, with errors below η even simultaneously over J. Thus its decoded answer must cover that neighborhood within ε. Distinct grid points cannot share such an answer. If the distance in a differing coordinate is greater than 2ε, even the two points cannot share one. At equality, at least one endpoint has room to move farther from the other because w > 2ε. The two neighborhoods then include points farther than 2ε apart. This is why rounding up the ratio alone can undercount. When w = 2ε the midpoint already covers the entire coordinate.

The selected labels of §7.5 meet every nonempty relatively open set, since each contains a compact arc. Even if a grid point was discarded, its entire exact trace is a valid noisy input for nearby retained labels. A procedure guaranteed to terminate on every allowed noisy input must terminate on this one. By density and the closed error criterion the answer covers the same neighborhood. No regularity of the decision rule is needed.

**Upper bound.** Divide each active coordinate into the specified number of equal pieces and take their centers. Use midpoints elsewhere. The maximum active half-width r is strictly less than ε. If there are no active coordinates, stop immediately. Otherwise put ρ = ε − r. The pairs with d ≥ ρ form a compact set. Each has a sample time in J with positive contrast. The open sets of pairs with contrast above a positive threshold at one time cover this set. A finite subcover yields finitely many times and a common positive contrast b for all such pairs, with the witnessing time allowed to depend on the pair.

Choose positive η and bin width h with 2η + h < b. Bounded readings on the compact product need only finitely many bins. Any two labels consistent with the same bin vector have distance less than ρ. For each attainable vector, take any one compatible label and return the nearest grid center on active coordinates. Error there is less than ρ + r, and on every inactive coordinate it is at most ε. This is an existence argument for a finite lookup table, without an algorithm for computing it from the field equations. A small enough timing jitter can be absorbed using uniform continuity if sampling stays in the permitted interval.

## 3. What the bound changes

At ε = 2^(−k) for integer k ≥ 1, log₂ M is k(k−1)/2 plus a sum of log₂(1 + 2^(−i)) for i from 1 through k−1, bounded above by 1/log(2) with natural log. Thus the output bits grow quadratically in requested binary precision under this metric. If a deterministic reader must decode solely from a register filled from admissible noisy evidence, that register needs at least M states. A register filled by direct access to the true label is a different task. A shift channel can carry the final code in that many distinguishable messages, but this does not generate the gravitational records.

Two checks limit the conclusion. With zero noise and a direct exact coordinate oracle, adjacent closed cells can share a boundary, removing the extra cell at integer ratios. With a prescribed noise floor, rescaling every trace by a sufficiently small positive constant preserves separation and makes a single common noisy record possible for all labels. This last control is a change of signal model, not a claim about a rescaled vacuum solution. The theorem therefore gives no guaranteed laboratory precision. Exact recovery with an infinite record and the finite-query obstruction in §7.5 are consistent with this result.

The compact-cover step is the claim in VisibleCollapse.Resolution.finite_margin. Its input is a compact set of comparisons with open strict contrast tests. The rest is a paper proof awaiting owner review, including the application to §7.5. Unknowns include calibrated detector bandwidth, an effective inverse, physically meaningful coordinates and their preparation.
