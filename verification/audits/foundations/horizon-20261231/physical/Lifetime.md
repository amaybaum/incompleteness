# B. How many measurements can one apparatus complete?

Goal link to #1973 M1–M4 and #2141. Separate the number of physical uses, the number of fresh alternatives that can affect them, and the number of distinguishable decisions still held. The input stage, the gate that uses the record and the time required to get ready again are part of the experiment. No external observer with a movie of the trials is assumed.

## Breadth comparison

| Proposed resource | What it bounds under stated conditions |
|---|---|
| A finite pointer | Simultaneous indication. It can participate in repeated actions. |
| A finite initial battery | Finite uses if each completed use has a positive lower bound on net unrecovered cost and lifetime recharge is bounded. |
| A finite geometric horizon | A deadline for replies from comoving sources. Repeated queries require additional assumptions about the protocol and distances. |
| A finite collection of independent samples | The number of fresh inputs available from that collection. Cycling through it need not generate a new input. |

## A finite device that uses what it reads

In a local classical circuit model, prepare a sample register x, a zero pointer r and a binary actuator a. Each is a pair of rails with one excitation. Prepare a three-phase controller at phase 0. The controller advances cyclically, one tick of positive duration per contact. At phases 0 and 2 the sample controls a swap of the pointer rails. At phase 1 the pointer controls a swap of the actuator rails. A controlled swap preserves excitation count and is invertible. The three components sit in a row with the pointer between the others. The phase can be a local three-state rotor. All operations are fixed in advance.

The first contact leaves r=x for one tick. The second routes the actuator token to the opposite rail if x=1, so blocking that contact changes a later material output. The third clears the pointer using the still present sample. The phase is again zero and the full state is (x,0,a XOR x). Thus a second cycle on the same sample restores even the actuator. At any finite number of cycles this is a finite device and an explicit local update with an action at every cycle. It needs a prepared pointer, a clock, a retained sample and reliable controlled swaps. It has exact binary discrimination for either value of the prepared sample. A dirty pointer can reverse the decision.

The closed circuit repeats one measurement with no fresh information after the first. It represents an ideal isolated permutation law with a periodic clock. Excitation conservation in this model is not a demonstration that real hardware can run indefinitely without maintenance. If a fresh sample is exchanged in before each round, charge the samples, the transport and the outgoing registers. A finite implementation for m rounds can use a loop of m equally spaced sample slots advanced by a shift, one slot per cycle, with the old sample leaving on the same loop. A shift of one slot at the cycle boundary and local three-phase contacts suffice. The initial positioning and all slots count. At most m independently supplied bits are provided by such a loop even if it spins many times. With a fixed actuator start, its final position records only parity. For m ≥ 1 exactly half the words give each rail, by toggling the first sample. The returned samples may still carry the full word. Reading them again would use further physical contacts. For a lifetime decision based only on the receiver, there are two final actuator values. A counter that reports the number of cycles or a verifier that stores every outcome would require extra registers.

## A cosmological limit for serial replies

Use the exact de Sitter illustration of GR §§2.2–2.3, with a(t)=a₀ exp(H(t−t₀)), H>0. Assume a comoving receiver, comoving targets and physical signalling speed at most c relative to the comoving frame, including any microscopic route used. In radial comoving coordinates the remaining light travel distance is

    R(t) = integral from t to infinity of c/a(u) du = c/(H a(t)).

A radial light trip of comoving length x spends x of R. A local wait of proper duration τ at either comoving endpoint divides the remaining R by exp(Hτ). Take a serial experiment in which the new request must leave after the previous answer has been registered, used and the meter prepared again. Set minimum target turnaround τs and receiver processing time τr. The latter includes the three contacts and any time to unload the sample. Let b_s=exp(Hτs), b_r=exp(Hτr), b=b_s b_r. For a target at distance x, starting at R, the most remaining reach before the next launch is

    R' = ((R−x)/b_s−x)/b_r = (R−(1+b_s)x)/b.

This upper envelope allows ideal radial signal fronts. A finite packet, gate latency or missed detection can only reduce the number of completions when its costs are added. Writing d_i=(1+b_s)x_i, **every realized path** of n completed requests needs

    d₁ + b d₂ + … + b^(n−1) d_n < R(t₀).

Multiply the recurrence at the i-th step by b^i and telescope. The inequality is strict because a return with zero remaining reach would occur only at infinite time. Conversely the inequality gives a finite schedule for the ideal timing model using exactly those waits and light legs. It does not construct an ideal lossless cosmological detector. The test applies even if a response physically selects the next target. Any such selector, address line or target bank consumes additional resources.

If x_i ≥ x_min > 0 and d=(1+b_s)x_min, b>1, then

    n < log(1+(b−1)R(t₀)/d) / log b.

For b=1 the test is nd < R(t₀). The logarithmic dependence is on the initial reach relative to a fixed minimum separation, at fixed b. In the small Hτ limit over short times the geometric sum is close to n. For R(t₀)=63, x=1 and b_s=b_r=2, the first three bills are 3, 15 and 63. Two replies fit. The third can never finish at a finite date. With an earlier finite deadline T the earliest-schedule test for all n processing cycles to finish by T is the weighted sum plus b^n R(T) at most R(t₀).

**Controls.** Parallel prearranged emissions do not pay a serial round trip per sample. For b_s=1 and b_r=b>1, x_i=(2b)^(1−i) permits every finite prefix at R(t₀)=4. The timing inequality then has no uniform cap. These targets would require an ever denser supply, so this is only a control on the geometric implication. A bound apparatus of fixed proper size does not have to maintain any positive minimum comoving separation. The local cyclic circuit requires no remote queries at all. No conclusion about the total number of all possible local measurements follows from the remote bound.

## Renewal and energy

Give the finite apparatus a working reserve w covering installed hardware and the ready state. Suppose an additional net cost e per cycle is irrecoverable after any energy recycling. In an ideal battery model with exactly this loss and no recharge, a stock E supports n cycles exactly when w+ne ≤ E. With e a lower bound and a total of at most G additional usable energy arriving over the lifetime, w+ne ≤ E+G is necessary. Delayed recharge may arrive too late. For the serial experiment both the reach and energy inequalities must hold. Transport, signal energy, ready targets, discharged hardware, cooling and replacement costs must be included before evaluating e or G. The model gives no universal positive price per measurement. A reversible local action and a destructive reset have different accounts. At e=0 the battery count alone gives no lifetime limit if the reserve is present.

**Decision.** Finite remote reach plus nonzero minimum comoving separation bounds this class of physical questions. Bounded total usable energy plus a uniform positive net price bounds even local uses. Each inference needs its own physical premises. Neither proves that all measurement procedures available in OI have finite lifetime information capacity. The proposed next check is to identify a physical cost of refreshing a genuinely different source at the same meter, including the spent carriers and the clock.

## Evidence

Lifetime.lean checks the integer scaled timing equivalence, minimum and uniform costs, geometric identity, battery equivalence, measurement action, reversal, period two and an explicit pair of histories with identical final actuator. The scaled recurrence uses remaining reach r/s and updates numerator to r−sd and denominator to sb. General real travel times, adaptive interpretation, finite deadlines, resource accounting and physical extrapolations are paper arguments. The circuit is a local engineered model. No realization in the rounded OI rule or identification of a physical cosmological horizon is asserted.

Run `python3 -I -B lifetime.py`. The exact controls compare separate outward, turnaround, inward and processing stages against the weighted test for 4,680 routes immediately below, at and above the threshold. They also check 45 shrinking routes, 9,600 battery cases, all eight meter inputs, broken and dirty controls and 2,046 acted words.
