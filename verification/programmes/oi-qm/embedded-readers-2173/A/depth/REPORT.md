# An autonomous four-level record with a recurring use

Depth account A under #2175 and #1973. See PLAN.md for predictions
and exposure, VERIFICATION.md for proof boundaries and reproduction,
and TRAFFIC.md for the timing and repeated-service tests. I also
consulted the qualified #2174 Receive, ReceiveSplit and ReturnWake
proofs. The lane arithmetic and expanding-row method draw on them.
All claims here concern one preparation and rule, or explicitly
identified alternatives. There is no outside comparison.

**A moving pair can write a periodic memory and keep using it.** In the
rounded world, prepare two transverse stripes on the older initial
slice. The ordinary service can still give both its outward samples.
At tick 98 one site holds both loads, and at 99 its neighbour reacts
to disagreement. Every 20 ticks both events recur indefinitely on a
terminal open channel. The apparatus needs no special drive after
initialization. With a different way to deliver the loads in a preset
direction, *all* drives can end at loading.

These statements include a test of the memory's independence. Keeping
just four axial layers around it and replacing the entire rest of the
world by quiet matter on two slices at any phase from tick 97 onward
leaves its whole future local trajectory unchanged. The material
already follows this trajectory before intervention. Conversely,
changing only the joint digit changes the next decision with the other
inputs fixed, and two steps of free evolution preserve enough to
identify the replacement. These are mathematical interventions. The
construction does not supply a machine performing the replacements.

## Launch, coordinates and hypotheses

Use (i,j,w) with i,j modulo four and w integral, digits 0 through 7.
From the slices t-1 and t compute at each site

    next = (floor((1 + sum of the six current neighbours)/3)
            - same-site previous digit + addition at t+1) mod 8.

The neighbours are one step in either direction along any one axis.
A stripe of amplitude h at w adds (-1)^j h at (c-j,j,w) for every j.
The stripe index c is zero unless specified. Start on two slices
-6,-5 of threes with the installations specified below. Other drives
vanish. An ordinary launch at epoch zero puts +1 stripes on both
sides d-1,d+1 of each centre d=-3,+3 at -4 and 1-x at each centre
at -3, for the respective actual bits x=U,V. At zero put s,-s
at d-1,d+1, with s=1 for request U and -1 for V. Later launches
translate all three times by multiples of 48. In the finite tests
000 means loads U=V=0 and request U.

Write a for the requested load, b for the other. All strings below
use **ab order 00,01,10,11**. Axial offset z means w=sz. Write Q(z)
for (0,0,sz). Python tuples in the scripts use axial coordinate
first. Positive-oriented statements transfer by w reflection with
the load order and steering exchanged. The reflection commutes with
the six-neighbour sum, old-site subtraction and reduction.

The following are provisional physical assumptions.

* **Prepared stock.** The material can have the specified joint state
  and phase. These are legal finite initial patterns on the quotient.
  A resting pattern has an actual periodic mechanism, tested below.
  Availability, manufacture and independent survival in a noisy
  environment are unestablished. Exact sparsity is an input.
* **Launch access.** Supply synchronized changes at the named sites.
  A propagating state can deliver timing, but manufacture and
  distribution of the launch and of a free request remain open.
  The oriented installation assumes direction available in advance.
  Explicitly mirrored tests below remove this need over a finite
  interval. The alternative loading alphabet fixes orientation first.
* **Isolation and access.** An open quiet channel or a paid finite
  backward region shields the experiment. The law supplies physical
  timing and reactions. Scoring the joint digit grants the indicated
  readout. No further external sampler, observer or clock-driven
  comparator follows automatically. No assumption has independent
  empirical confirmation here.

## Storage and action without later control

For the storage experiment install stripes **+1 at z=16 and -2 at
z=20 on -6**. On a fresh oriented installation, use the ordinary
launch and then no further launches. The following table is kernel
checked in StripeWake, StripeBins, StripeRun, StripeReader and
StripeUse. Each k is an arbitrary nonnegative integer.

| Time | Address | Raw digit |
| --- | --- | --- |
| 4 | Q(0) | 4433 |
| 4 | Q(6) | 4343 |
| 22 | Q(6) | 4433 |
| 97+20k | Q(15), Q(17) | 4323, 4444 |
| 98+20k | Q(16), Q(18) | **5324**, 4444 |
| 99+20k | Q(17) | **3223** |

The Q(15) entry also uses StripePair. The two outward pulses
underlying the visits at Q(6) enter an initially oscillating body.
At the decision the four transverse neighbours are all 3, the
other axial neighbour is 4 and the old digit is 4. Thus for the
memory digit m the next digit is

    L = (floor((17+m)/3) - 4) mod 8.

The physical change to 2 selects precisely disagreement. All other
operands are fixed across loads. Substituting any valid m before
taking this update selects the disagreement of that replacement,
regardless of surviving copies.

**Both substituted bits can survive the use.** On the two-slice cut
at 99+20k and 100+20k, the first digit L gives disagreement and the
second, at Q(16), is even exactly for requested bit one. This works
with just Q(16) at 98+20k exchanged, keeping even the other transverse
copies unchanged in each context. StripePair.readPair proves it for
positive orientation and a substitution repeated every four transverse
sites. Reflect for the other direction. To use both digits operationally
requires a reader of those two slices. The immediate L event alone
is a single binary task.

In the first cycle an additional effect reaches (2,2,18s) at 106
with table 2442 for the substituted loads. In 32/32 cases including
both directions it survives replacing Q(16) by 3 on every tick from
101 through 106. Starting this clamp at 99 gives 26/32. Separately,
exchanging the digit at Q(17) at 99 for 2 or 3 gives exactly that
digit again at 119 in all 16 natural contexts including the two
replacements. Enlarging the test by independently replacing Q(16)
at 98 first drops the last score to 32/64. A successful transfer
need not accept every upstream disturbance.

## How much constitutes independent memory?

**Remove the source.** On any two consecutive slices starting at
97 or later, retain just the four layers z=15 through 18. Set all
other digits on both slices to 3. In the free continuation those
layers agree with the live installation forever, the exterior
remains blank, and the entire clipped state repeats after 20 ticks.
StripeStore proves this from the launch. The stored object occupies
four sites per layer on one signed stripe, with the rest of each
layer blank. At 97,98 the only potentially nonblank digits are
one stripe per layer, on the alternating slices in the table.
There are eight potentially label-dependent digits at 15 and 16
and eight fixed digits at 17 and 18 in this description. In quiet
matter exchanging the two variable stripes suffices for the entire
future. Both other pulses and all later visits to the original
load sites can be dispensed with.

**Vary the bypasses.** In the intact setup take any context ab on
97,98 and transplant entries of another such history uv. The table
counts successes on all 16 combinations in positive orientation.
The corresponding directed tests are identical by reflection.
The old positions are 15 and 19, the newer ones 16 and 20. A
single-site replacement acts at Q alone. A stripe replacement
includes all four signed copies.

| Exchanged material | Correct M at 118 | Correct L at 119 | Both |
| --- | ---: | ---: | ---: |
| Q(16) only | 10 | 8 | 8 |
| Whole stripe 16 | 10 | 9 | 8 |
| Stripes 15,16 | 14 | 12 | 12 |
| Q alone at 15,16,19,20 | 8 | 10 | 8 |
| Stripes 15,16,19,20 | 16 | 16 | 16 |
| All active stripes 15 through 22 | 14 | 14 | 14 |

Every row gets 16/16 for the immediate joint digit and decision.
The last row demonstrates interference from extra transplanted
material. Omitting any one stripe of the successful four spoils
the guarantee in this test. It gives no general minimum. For the
four-stripe exchange, exchange.py also checks the expanding-tail
conditions of VERIFICATION.md over all 16 contexts. The resulting
analytical induction gives the transplanted record and decision
at *every* later recurrence. The mixed-history finite premises
are checked by integer computation outside Lean.

Consequently autonomously clipping the world has not been shown.
The diagnostic establishes closure of the small periodic body in
blank surroundings. The larger transplant shows that this encoding
can also dominate competing signals in its own unaltered family.
The distinction explains why exchanging a single digit after it
forms and testing only one step would have overstated retention.

**Check what was acquired.** Exchange the values at Q(6) on 4 and
22 in succession, using each edited slice with the following
unaltered slice as a pair and evolving to the next intervention.
Substitute levels for a new b and a respectively. That alone gives
10/32 correct target records at 98. Changing all four transverse
copies at z=6 gives 10/32 too. Instead exchange the two whole
stripes at z=4 and 6 each time. In each packet both are shifted
by old bit minus new bit. The fields at 22,23 now coincide everywhere
with launching the new pair, and the record and use pass 32/32.
Starting each intervention from the preceding slice gives only
10/32 even with both stripes exchanged. This receiver uses moving
packets. A point sampler of those two visits is a stronger device.

## Earlier services and the next ordinary deadline

These are **different installations**. For the following finite
continuation tests put each pattern on both sides at the indicated
radii, with no advance knowledge of direction. Keep the ordinary
launches. Include every ordered pair of the eight possible launches
at epochs 0 and 48, with independent replacements. Each attempt
checks both original port visits as well as the ordinary reply.

| Pattern | Read | Free use |
| --- | --- | --- |
| Short. -1 at radius 18 on -6 | At 43, Q(13)=2+a and Q(15)=5-b | At 44, Q(14)=3+a(1-b) |
| Fast. -2 at radius 15 on -5 and +1 at 18 on -6 | At 46, Q(8) gives 3142 | At 47, Q(7) gives 3233 |
| Storage. +1 at 16 and -2 at 20 on -6 | At 98, Q(16) nominally gives 5324 | At 99, Q(17) nominally gives 3223 |

The short and fast installations preserve their full responses
64/64. All three get all 64 original visits and all 64 ordinary
answers at 52. For short, the older middle digit and the four
transverse neighbours are 3. For fast, the other axial digit, all
transverse neighbours and the older digit are 3. Exchanging the
two short inputs or the one fast memory across their entire code
alphabets with the rest of the trajectory fixed still gives the
designated use in every trial. This gives a joint record on
43 with a physical action on 44, or a four-valued single-site
answer on 46 with an action on 47,
with different apparatus from the original return in the first
account. It does not repair that original detector.

On a fresh terminal run the opposite side of short gives 3,3,
distinguishable from every occupied pair by the second digit.
The opposite fast site gives 3, confusable with 00. The opposite
storage site gives 4, confusable with 11. Decoding just the chosen
address uses direction. With cooperative
access to both sites one can recover U,V even without a request copy.
A digit different from the idle level identifies the occupied side
and its code. When both sites show the idle level the loads are
equal, 00 for fast and 11 for storage, so direction is immaterial.
This argument applies on the fresh terminal runs, which pass on
all eight launches for each design. The infinite result uses
the oriented installation.

With the next ordinary launch present the storage record passes
44/64, with four complements, four invalid digits and twelve other
misses. The gate is correct 50/64 and both pass 44/64. Opposite
later direction gives 32/32 for both. Same direction gives 12/32
for both, 18/32 for the gate and 20/32 for the separate gate
exchange test, which asks whether every substituted code elicits
the corresponding gate response regardless of the actual record. The following frame's own complete visit tests
pass only 40/64, 36/64 and 32/64 for short, fast and storage.
In another test install the hardware before a previous ordinary
launch at -48. The new record at the target time now succeeds
32/64, 18/64 and 16/64 respectively. This tests both phase and
traffic changes. The repeated use of a single answer and the
reacquisition of new answers have different costs.

## Joint scores and physical noise

Use independent fair original labels, independent requests and
an independent common flip of probability 3/20 per pair. Its
outputs U,V are the actual loads. Decode by the specified tables
and direction, charging every invalid digit as failure. All
perfect-load records give original joint success 17/20 and
disagreement exactly. With 85% marginal successes on the same
attempts the union bound alone guarantees at least 70% joint
success. On the 64 continued storage trials the actual original
joint score is (17 times 44 + 3 times 4)/(20 times 64) = 19/32,
including failures. The one-qubit joint ceiling remains 1/2.
For uniform originals each correct probability is at most the
trace of its guess effect. These traces sum to at most two,
including independent mixtures after conditioning on shared
coins, with no entanglement or other label path. Thus a worst-label
total variation approximation to the terminal joint law requires
error at least 7/20 under those conditions. This excludes the
representation only if the stated joint record is accessible.

TRAFFIC.md gives two source variants. In one the initial stock
implements a common inversion with a surviving mode reference.
In the other a fair single-site insertion gives 14/16 correct joint
answers on exact labels and just 8/16 correct gate digits. Scoring
a later reaction solely from the quality of the record can fail.

## Remaining implication

A four-valued record can be used recurrently by the same law, with
no read command or new information about the labels. The mechanism
pays for prepared matter, the initial orientation of the permanent
store and a quiet continuation. The next missing implication is
production and recurrent provisioning of such readers and transfer
of their results to an observer in a viable population. The record
itself can be small and persistent. The complete field still sends
material into an expanding region. No autonomous factory, open-ended
archive, regeneration after arbitrary damage or necessity of a
quantum description is established.
