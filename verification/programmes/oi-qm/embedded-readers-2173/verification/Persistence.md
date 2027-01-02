# What is still there after a record is used?

**Goal link** — #2175 A+C+D. During opposition the synthesis reviewer suggested checking both the information left after an actual use and the cost of a change that starts a lasting reading. These two tests strengthen different parts of the [joint proof](../common/joint/PROOF.md). The count does not depend on this particular reader.

## Evidence after use

Consider the prescribed combined experiment with either orientation, any of three questions, any original load pair and any recurrence i ≥ 0. At tick 158+20i replace just the one recorded digit, in its canonical transverse cell, by the valid joint word for an independently chosen (u,v). Keep the other cells of that slice and the entire older slice. Use the actual update twice, without further commands.

**Theorem.** At 159+20i the digit at directed position 17 is 3+(u XOR v). At 160+20i the digit at 16 modulo two is u. At this second deadline the pair of **new** slices suffices to determine both replacement bits. The previous substituted slice is no longer one of the two required slices.

[AfterUse.retained](AfterUse.lean) and AfterUse.injective establish the result. The intervention uses the 4×4 transverse quotient. Its periodic lift would replace the same member in each copy. The no-edit case is included since Unified.delivered already gives the prescribed word at the intervention site. For the raw check, the helpers StripeWake.memory and StripeWake.inner give the inner neighbours of the complementary reference trajectory at all phases of interest. The combined field at that stage has the reflected signed phase. Write m for its current word, m′ for the replacement, and L for the older digit at 15. In 00,01,10,11 order L is 3,4,3,2. The other older axial parent at 17 is 2. Directly evaluating the two updates gives

    left  = floor((16 + m′)/3) − L
    right = 3 + (u XOR v)
    transverse = 3 + floor((1 + m′ − m)/3)
    centre = (floor((1 + left + right + 4 transverse)/3) − m′) mod 8.

The last quantity has parity u in the 16 original and replacement contexts. The formal proof uses the field definitions directly after reducing to this recurring neighbourhood. A separate [raw control](response.py) tests 192 combinations at two visits. This is a mathematical decoder on the two slices. An inhabitant able to interrogate the two sites, compute with both recovered bits independently on demand and manufacture the receiver has yet to be demonstrated. Replacing one operand in an intact neighbourhood differs from changing the whole past. The diagnostic does not claim an arbitrary substitution leaves the archive stable for future use.

## Sharp stationary bound for this signature

Fix h ≥ 2 and a sequence of readings X, including blanks and failures. Define an event at slot i by

    X[i] differs from X[i+2], and X[i+2] through X[i+h+1] all equal X[i+2].

This is exactly Entry.freshFor h shifted to i. A change at one of the first two boundaries must precede the h equal readings. The author result gives 2/h using stationarity of the individual starts. Now assume stationarity for the **event itself** across h+1 candidate slots. Full stationarity of the process implies both premises.

There can be at most two event positions among 0 through h. Two successes separated by at least two slots must be at least h apart, because the later change cannot happen within the earlier constant run. Hence three successes among these h+1 positions would have to be consecutive. For i,i+1,i+2, the first two force X[i+2]=X[i+3]=X[i+4], contradicting the last change. This argument includes h=2.

[Window.pack](Window.lean) proves the pathwise count. Window.sharper proves (h+1)n ≤ 2N for a finite list of N paths when each of the h+1 slots has n successes. Integrating the pathwise count against the stationary reference Q gives

    Q(event at slot 0) ≤ 2/(h+1).

It is sharp in the class of stationary processes. Alternate binary values in runs of h+1 slots and sample the phase uniformly. Exactly the last two positions of each run qualify. This exhibits extremal timing, without proving the existence of a reader of arbitrary lifetime in a particular medium. The small control enumerates every binary string of length 2h+2 at h=2 to 7, and checks all phases of that example. Lean treats all h ≥ 2 with natural-valued readings, without a bound on the number of distinguishable symbols.

Apply the event to the fixed 20-tick samples beginning at 118 in the nominal installation. Entry.acquired proves the event at slot zero for every h. If the actual stock P is dominated by 2^b times Q, then success probability s satisfies s ≤ min(1, 2^(b+1)/(h+1)). For certainty,

    b ≥ log₂(h+1) − 1.

For example, h=127 requires at least six bits of this likelihood-ratio budget. The same necessary cost at certainty follows for relative entropy from data processing. These are population statements for a fixed clock and reader. They impose no new prior on matter. A newly changed permanent reading at these times is Q-null and remains null under any absolutely continuous P. Preinstalled records, one-off external writing, a growing catalogue of addresses or unrestricted waiting alter the event or the applicable count. The supplied infinite quiet background is singular relative to independent uniform stock.
