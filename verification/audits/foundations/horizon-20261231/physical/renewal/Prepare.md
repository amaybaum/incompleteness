# A. A detector grows its ready signal from two excitations

Goal link to #2141 and #1973 M1–M4. Can a finite physical input produce the readiness needed for a physical action inside the binary rounded cubic rule? A **two-excitation seed**, together with an optional sample excitation, suffices. The older slice is entirely blank. The ready contact, pointer and target all begin blank. The complete apparatus and sample return exactly after 12 ticks. No clock, gate, reset, measurement transcript or intervention is supplied during this orbit.

## Breadth search and scope

A blank background stays blank. A single excitation with a blank older slice has no site with two active neighbours. The next slice is blank, then the initial excitation reappears. Such an apparatus cannot create a new ready excitation in the zero-sample branch. Two is minimal for this criterion with a zero older slice and zero input encoded by absence. The claim concerns excitation count, not total equipment cost.

[prepare.py](prepare.py) searches forward from every pair among the 61 sites in the radius-three taxicab ball around the target, excluding the pointer and target. The independent optional sample site is any remaining site at distance three from the target. The search requires the following.

- At tick 1 the pointer and target are blank. The pointer has exactly one active neighbour for sample zero, with the same neighbour and one additional neighbour for sample one.
- At tick 2 the pointer equals the bit and the target is blank. The only active neighbour of the target other than the pointer is a common enable.
- At tick 3 the target equals the bit.

Among 1,830 seed pairs the search yields 16 seed-and-port choices, counting distinct coordinates. A separate forward return check up to 36 ticks per sample gives common return periods 12 for four choices, 24 for eight and 36 for four. This is a restricted search over starts, with no inference about optimal timing for general devices. All dynamics are evaluated in three dimensions. The search never supplies a desired future state to an inverse rule.

## A minimal witness

Use the plane z=0. Every site outside the two apparatus ones and the optional sample one is zero on the current slice at launch. The older slice at tick −1 is all zero. The choice of geometry, phase, blank background and initial sample are explicit resources.

| Role | (x,y) | Activation |
|---|---|---|
| Left and right seed | (−1,−1), (1,−1) | Both one at launch |
| Sample | (−1,1) | b at launch |
| Ready contact | (0,−1) | One at tick 1 |
| Sample contact | (−1,0) | b at tick 1 |
| Pointer | (0,0) | b at tick 2 |
| Target | (1,0) | b at tick 3 |

At tick 1 the two seed cells excite their midpoint. The sample and left seed excite their midpoint exactly when b=1. No other site fires. The pointer then has 1+b active neighbours and an older zero. The rule rounds (1+b)/3 to b. At tick 2 the right seed is active independently of b, since its older one survives the single ready neighbour. It provides one neighbour of the target and the pointer supplies the other possible excitation. Thus the target applies the same threshold at tick 3. The pointer remains available in the older coordinate as the target acts.

The ready contact is causal. Replacing it by v at tick 1 while keeping everything else fixed gives pointer b AND v. Replacing the pointer alone by v at tick 2 gives target v, whatever the sample. These are diagnostics on the update equation. The actual measurement runs without replacements. Removing either seed loses the positive action in the direct tests. The contact is prepared during sample processing. Independent assembly long before the sample arrives remains open.

## Repetition and costs

Every exterior site has at most one neighbour in the 3 by 3 patch. Thus the patch in a zero exterior cannot send an excitation out. No wraparound or altered boundary law is used. The orbit for b=0 returns after four ticks and that for b=1 after twelve. At tick 11 both current slices in the two experiments are blank, while their older slots still differ. At tick 12 both experiments recover their respective initial ordered pairs. Determinism repeats the entire sequence. In particular at 12n+2 the pointer holds b, and at 12n+3 the target uses b. There may also be intervening activity. No independent gating of other dates is claimed.

- The active footprint uses nine sites and eighteen binary coordinates. At most three current excitations or five combined across the pair occur in this example. This counts cells and phase, without assigning a physical energy to an excitation.
- For one measurement it suffices to prescribe both initial slices inside taxicab radius three around the target. This is 63 sites or 126 binary coordinates. The six-neighbour dependency cone shrinks by one each tick and covers the pointer at tick 2 and target at tick 3. Exterior values are then arbitrary. Protecting the same result through a later finite date T by this argument alone costs a radius-T initial ball.
- Unlimited repetition here assumes the vacuum exterior, or an independently justified isolation condition. A finite set of nonzero initial values on a vacuum does not pay for shielding against an arbitrary active environment. The action is an internal change of another cell, which the dynamics later undo. No output remains in a permanent archive at the common return.
- Each repeated read uses the **same** sample. At a common return the only data-dependent coordinate is the sample port. Replacing its bit would allow a different query at the next cycle and would require transporting the old bit away. The example supplies neither such a physical exchange nor an infinite stream of independent samples. It neither self-assembles from homogeneous vacuum nor prepares the larger indexed reader.

## Verification boundary

[Prepare.lean](Prepare.lean) checks the full infinite-lattice orbit by proposing two 12-frame sequences, verifying all inside updates in the kernel and proving confinement for arbitrary patch masks. Bit index x+1+3(y+1) encodes a site of the patch. The masks certify a trajectory and are absent from the evolution rule. The file also proves exact two-slice return for every multiple of twelve, first measurement, both interventions and the single-excitation obstruction at the first tick. The search counts, first return times and deletions are computational. Cone accounting and consequences for reuse are written arguments. To replay run the standalone compiler with warnings as errors and run `python3 -I -B prepare.py`.
