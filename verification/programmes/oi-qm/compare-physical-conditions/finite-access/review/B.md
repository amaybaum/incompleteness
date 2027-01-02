# Independent adversarial AI review of B and the ternary comparison

Reviewed #2177 at `b5e14c6d533d2aff95409e8681d2bb40c74138b4` against SM section 4.2 and successor III at `46d6c5d3ff651a854656e11e2c66137551ff8cca`. I did not author these results.

**Verdict. Accept the finite construction and conditional simulation after one correction to the table.** In [B/REPORT.md](../B/REPORT.md#exact-preparation) lines 31 and 36 of the reviewed revision, ticks 12 and 36 give current representatives **2−2a and 2−2c** at rows 2 and 32. In particular the complementary pointer for a one is zero. Both the displacement code and the dense computation give these values. The tick-24 transmitted values 2−a and 2−c are correct. This error leaves the gate and recovery claims intact.

## Checks and attempts to falsify

I ran B/replay.py and Double.py, then compared every in-box value on both slices across the two implementations through tick 48 for each of eight blank histories. They agree. An independent enumeration updating alternate site parities reproduced the strip search counts (1,0), (1,0), (29,2) for trajectory preservation and exterior distinction. I checked the sparse update covers every possible newly nonconstant site. For the dense boundary, a single neighboring displacement of magnitude at most one cannot alter the rounded background.

For each blank history I replaced only the two current complementary pointers at tick 12 by each of the four valid pairs. In all 32 continuations both tick-24 records and the tick-27 gate followed the replacements. The separate replay intervention at tick 24 also passes. The receiver's remaining backward cone at that time excludes both squares. These controls establish causal use on this preparation. They require no intervention in the actual scheduled evolution.

All 32 histories varying the initial targets restore both two-slice codes at 24. With arbitrary targets the requested gate agrees in only 13 of 32 cases. The initial targets themselves reach the gate at 15. The first disturbance at 43 on an active blank arm, failed return at 48, earlier disturbance for a local (1,1) and q=8 counterexample all survive replay. The tick-36 read repeats the same input.

## Generalization and limits

For the delay proof, the next copy of rows 13–16 begins like the p=0 central row and follows the same zero row as the original block. Four more ticks restore the phase. Each block has incoming reference totals 5 and next central displacements (1,1,0,0). Lowering the total to 4 decreases the rounded value by one without wrap. No slower disturbance can catch this front. The final join and receiver are unchanged up to translation and phase. This gives arbitrary finite delay in increments of four at 24 extra sites per increment, plus the stated isolation cost. The finite backward box suffices. The two-tick permutation and common recurrence bound rule out perpetual distinction in initially independent exterior memory in this closed fixture. Lean's conditional front and receiver statements leave the preparation and timing argument to the paper and computations. Kernel replay is separate.

For the entire pair as one message, I recover I3 values 5 and 7/2. The three-label trace bound and trine decoder match at worst-history TV max(0,(2v−1)/3) under the specified common conditional dynamics and accessible trit. The uniform shared pair also gives conditional probabilities (2/3,1/6,1/6) up to permutation. The tick-28 intervention demonstrates local influence. Multiple routes remain possible, and the field values alone do not implement independent trial preparation, a readable statistical score or renewal. No single-record qubit exclusion or general R3 follows.
