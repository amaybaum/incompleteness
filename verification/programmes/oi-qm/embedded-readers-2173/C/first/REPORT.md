# Reusing a nonlinear contact every 48 ticks

Independent first investigation C under #2175 and #1973. The question is
whether a joint effect and continued operation at the same location can
coexist, and which resources this costs. See PLAN.md for prior exposure
and predictions. I also consulted the predecessor A first plan. No other
current accounts, external search or comparison. The source for the
earlier experiments is qualified draft #2174, especially A depth, common
CODES and review/RESPONSE. I used the correction that a change in the
specified digit need not erase its information.

**A fixed station can keep doing nonlinear operations on new inputs.**
A timed script after the ordinary answer gives a choice among three
binary samples at one site. An adjacent address gives exact parity.
Two free outgoing packets carry away the information. The next ordinary
answer and the same service can both be guaranteed every frame, for
arbitrary loads and requests, interleaved with ordinary frames. The price
includes 204 extra delivered additions per operated frame and the open
channel. No old load or reference is needed for the script. I do not
have an internal producer of these additions or a recorder of the
samples.

**Maintaining the service is a different test.** A dropped addition
often leaves every scored contact right in that frame and spoils the
next one. With a reported omission, two rounds of corrective additions
restore the full trajectory. For many positions their values must take
account of the local state. The report and that dependence are physical
requirements for this form of repair. Counting the failed trials once
and charging all contacts matters even if the preparation is noiseless.

## Driven experiment

Use digits 0 through 7 on (i,j,w) with i,j modulo four and w integral.
The six neighbours change exactly one coordinate by one in either
direction. Sites outside the finite active set have digit 3. Given slices
t-1 and t the digit at p on t+1 is

    (floor((1 + sum of six current neighbour digits)/3)
     - previous digit at p + delivered addition at p on t+1) mod 8.

Start at -6,-5 about the first epoch on all threes. Epochs are 48 ticks
apart. Every time below is relative to its own epoch. In a stripe of
amplitude h at w, add (-1)^j h at (-j,j,w) for each j. For a station the
two arm centres are -3,+3 with loaded bits U,V respectively. Use request
q in {0,1}, s=1-2q, asked bit a and other bit b in that order. Thus a=U
for q=0 and a=V for q=1. For each centre c with bit d, add stripe +1 at
c-1 and c+1 on -4, stripe 1-d at c on -3, then stripes s and -s at c-1
and c+1 on 0. This is the ordinary drive. No other commands unless
specified.

In an operated frame deliver the table at the start of RESULTS.txt on
ticks 6 through 20. Each entry z mapped to h means a stripe of amplitude
h at **w=sz**. The same table works for every load. Neither the earlier
responses nor the future test select it. Direction is supplied to all
contacts. I grant the ordinary distributed commands and a synchronized
script. A late decision at one point has no implied distribution mechanism.

Here are all six scored contacts. P(z) means (0,0,sz), oriented for the
request. Columns within each string are in ab order 00,01,10,11.

| Site | Tick | Digit | Meaning |
|---|---:|---|---|
| P(0) | 4 | 4433 | 4-a |
| P(6) | 4 | 4343 | 4-b |
| P(1) | 7 | 3344 | 3+a |
| P(1) | 9 | 4434 | 4-a(1-b) |
| P(1) | 11 | 4343 | 4-b |
| P(2) | 12 | 3443 | 3+(a XOR b) |

An ordinary frame is scored on the first two only. Score every frame
without restarts. No requirement that a later ordinary packet visit at
22 be preserved. I do not obtain the predecessor four-level output at
the origin by 43. The earlier exclusion for 17 successful changes at a
single initial site and the failures on the next shot are compatible
with this script. This uses a larger class of drives and a different
joint service.

Fix q=0 for a binary comparison. Choose exactly one sample at P(1)
at 7, 9 or 11 independently of the complete preparation, controller
and any shared randomness after the ordinary launch. At 7 report digit
minus 3 as U. At 11 report 4 minus digit as V. At 9 report 4 minus digit
as the estimate of XOR. This last test misses exactly load 01. Under
independent fair original labels and one independent common flip of
probability 3/20 per pair the loads remain uniform, giving original
scores 17/20, 17/20, 3/4. This is an average parity score. Conditional
on original 01 the hit probability is only 3/20. Substituting P(2)
at 12 for the parity test gives certainty. Joint use is a further
resource. For a common unassisted qubit across the cut and a fresh
unknown test the squared biases of three separate estimates sum to
at most one. Indeed at a fixed shared seed, each bias is a Walsh
coefficient of the four label-indexed Bloch vectors dotted with a
measurement direction of norm at most one. Parseval bounds the sum
of their squared norms by the mean squared Bloch norm. Convexity
handles independent shared seeds. The single-port scores give 1.23,
so the availability of just this sample would matter. The script has
no dependence on the test. It does not choose the test or extract
the sample.

A physically distinct contact need not be an independent record. In
the exchanges I flip just the specified incoming digit between 3 and
4 while retaining every other operand. At 7 the next origin changes
for every load. At 9 the next P(2) changes except for 01. At 11 that
neighbour changes only for 10 and 11. At 12 none of the six next
neighbours changes, though two ticks later the input site differs in
every case. Thus a centrally observed parity can be invisible in that
next shell. These are mathematical interventions. The changes do not
give an operation for exchanging an autonomous memory. Traces of the
data remain elsewhere and the departures deliberately carry them away.
A further physical interaction to read, retain or exploit any contact
may itself spoil the service.

## Construction and transfer

For a signed stripe with displacement r from 3 at P(z), opposite
displacements at transverse neighbours of any off-stripe site cancel.
On the stripe the free displacement is

    R(r(z-1)+r(z+1)) - old(z),     R(h)=floor((1+h)/3).

This uses oddness of R, the sign pattern, and the absence of raw wrap
after the drive. The isolated rows are bounded by three and independently
replayed with all six neighbours. Reflection of w with the swapped
loads is the q=1 installation. This proof is for a transverse quotient
or its four-period repetition. A repeated stripe in open three-space
uses the corresponding array. A lone set of four additions there lacks
the cancellation argument.

To find a cycle, subtract the all-zero-load evolution at each site.
If the sum of the two neighbour differences is D, a controllable common
baseline changes the rounded difference to floor((D+r)/3), with
r=0,1,2. This implements a threshold or passes a unit difference.
route.py tries pairs of side differences and a middle one. For each
difference write its three entries on loads 01,10,11. Starting with
side bits a,b and zero in the middle, advance the middle, then the
sides, subtracting the old difference at each step. Retain spans at
most four in the middle and two on the sides, including the zero
entry. The search found no four-valued middle in its twelve rounds
and did find a six-round path through parity back to the inputs.
The middle differences on that path are AND, negative OR, XOR, AND,
negative OR and zero. Independent threshold choices overstate the
physical freedom. The search only supplied a candidate.

waves.py embeds that path at z=1,2,3. Outer copies make a second trip
via -3 and 7 to return in phase. For each current row it finds a
baseline for load 00 whose adjacent sums give all the required next
differences, checking compatibility from left to right. It then solves
for the delivered additions using only the 00 trajectory and verifies
them unchanged on all other loads. Trying to begin at tick 4 instead
of 6 failed in two designs. The earlier arms still depended on the
bits in the preceding slice. In the first trial the requested step
at z=3 would require a change by two under a single unit shift of the
rounded input. Retaining an outer baseline at 8 also risked meeting an
older packet, so I restricted the baseline to -4 through 7. An initial
direction check on the substitution counted the two axial offsets in
opposite list order under reflection. Comparing sorted offsets resolves
that check without changing the trajectory.

On both 19 and 20 the isolated configuration equals the negative in
displacements of the ordinary one with **complemented** loads, delayed
14 ticks. This choice fixes a possible seam collision. For example on
-4 of the next frame an older outgoing deviation at radius 6 can be
-1, cancelling the +1 near it at 4 in the intervening threshold. A
positive unit instead would cross that threshold. The exact pair test
covers the whole overlap. The two moving packets preserve information
about the old inputs. They also preclude treating the channel as clean
stock again.

For completeness the infinite continuation follows from the finite
checks in field.py.

1. In each isolated frame, for t at least 19, the free row at t+6 is
   the row at t translated by 2s. Check this at 19 and 20 and use
   uniqueness and translation invariance from that pair onward. The
   script tests extra periods. In the late rows both 3|w|-t and
   3sw-t on nonzero deviations are between -26 and 14. It suffices
   to check the first six rows for the signed bound. The radial
   quantity under these translations never increases and is bounded
   below by the signed one. Early defects in -4 through 18 obey
   -26 through 16 in the radial quantity.
2. Distinct ages differ by multiples of 48 in these bands written in
   a common time coordinate. Even in the closest case the gap is at
   least 48-26-16=6. No two deviations share a site. When the younger
   row is late the gap is at least eight, too large for a shared
   current rounding neighbourhood. Nonadjacent frames never share
   one. Thus only two consecutive frames, with the younger early,
   could interact there.
3. For all four consecutive mode pairs, all 64 ordered words in
   each, the full raw two-frame histories coincide with the disjoint
   unions of isolated rows on younger ticks -6 through 32. This
   includes every potentially mixed rounding and its output. In
   the sum of the stripe recurrences the old term and drives are
   additive and the actual outputs are in range. A mixed current
   threshold sees only the tested pair. Equivalently one can
   subtract the two isolated recurrences modulo eight from the
   pair check to verify the local rounding identity. Induction
   therefore gives the same superposition for every finite prefix.
   Each finite deadline in an infinite supplied stream is covered.

At the scores the previous bands lie beyond the read sites. The result
holds with arbitrary earlier ordinary or operated frames from the given
initialization. It does not allow uncontrolled earlier damage. Sparse
raw updates use no axial wrap. For a finite experiment through tick T
from start S=-6, two complete initial slices through radius T-S+8
suffice by unit speed for the named contacts within radius seven.
This costs six bits of specification per site against independent
base-eight stock. Include the full transverse quotient. Larger open
transverse boxes similarly need periodic initial data and drives in
the past cones. No transfer to unprepared exterior inflow at late
times follows.

## Faults and exact maintenance

The controls first recover the predecessor next-answer counts. The
central and side designs use one earlier 000, auxiliary zeros, the
earlier unit or pair at -54, commands at both main epochs and all
ordered subsequent word pairs, scoring 8/64 and 16/64 at 52.
K has no earlier frame here and takes the first request to be 0,
scoring 9/32. The new driven station gives 64/64 for every mode
pair. If I omit the new script, orient it incorrectly, or deliver it
one tick late, none of the four q=0 loads passes all six contacts.
One tick late excites only the other spacetime parity. Arbitrarily
large faults confined to i+j+w+t odd cannot alter an even-sector
event in this law with the same even-sector drives. This follows
from the dependency arrows and need not indicate repair.

In the deletion trial omit a **single** one of the 204 additions
in an operated q=0 frame, starting fresh. Test every omission on
every load then use the ordinary command 000 on the next frame.
The test at 52 here is only for that word.

| Criterion | Hits out of 816 |
|---|---:|
| All six contacts | 759 |
| Both full nominal slices at 19 and 20 | 0 |
| Next origin response | 237 |
| All six and next origin | 226 |

The exact-state failure is forced. Given next and current digits,
recover each previous one by subtracting the next digit from the
rounded sum plus the known addition, modulo eight. A single omitted
nonzero contact changes one delivered slice. Fixed subsequent drives
cannot merge the different pairs anywhere on the complete field.
This does not preclude restoring a smaller region, export into
unwatched degrees of freedom, or maintaining selected scores. A known
correlated second error can even cancel a first one, as follows.

**A two-tick repair with feedback.** Suppose a delivered digit at p
on t differs from nominal by modular increment e. Every neighbour r
can compensate on t+1 by adding, modulo eight,

    rounded sum at r using the nominal current slice
      - rounded sum at r using the faulty current slice.

Each rounded sum includes the usual +1 before division. Use ordinary
scheduled drives as well. Then the entire t+1 slice is nominal. At
t+2 add e at p, since the old faulty digit entered with a minus sign.
Both slices now agree. For a missing d, e=-d. For several simultaneous
faults use the joint sum in each affected neighbourhood and the vector
of errors two ticks later. Individual neighbour compensations cannot
in general be added by linear superposition. A second fault before
completion is outside this test.

If the controller must restore **that pair at that time**, each of
these additional residues is also necessary, by the update equation.
This gives an information bound within the specified class. Suppose
only the failed contact and request are reported and there is no
information about the load or local state. Instructions can be fixed
for that report only when the entire neighbour compensation vector is
the same across all four loads. Computing those vectors from the six
actual neighbours for every location and tick gives the following
counts in either direction.

| Distinct vectors needed on the four loads | Locations among 204 |
|---|---:|
| 1 | 44 |
| 2 | 120 |
| 3 | 20 |
| 4 | 20 |

In 24 of the 44 constant cases all neighbour corrections vanish.
Thus issuing just the opposite of the missed addition at the same
address two ticks later works there. Those cases need a local alarm,
a two-tick delay and one extra contact. In the 20 four-way cases a
single controller choosing the complete correction vector must
distinguish four alternatives at fixed fault. A load-independent
alarm by itself cannot do so. A distributed implementation might use
local measurements instead. All repairs pass in 816 trials per
direction with the computed commands. Prior undamaged traffic cannot
change these vectors. In the relevant times 6 through 20 its closest
possible radius is at least (t+22)/3, hence at least ten. The faulty
site is at radius at most seven and the sums use at most two more
steps. After repair the superposition proof applies again. A failed
sample already due on the faulty slice remains a miss. In the extra
control named flip, add +1 to P(2) on 12 regardless of its digit.
This spoils all four exact parity levels without changing the three
earlier P(1) contacts. Only one of the next four 000 deadlines passes
when this control goes uncorrected. This additive fault is separate
from the two-level exchange test. The repair is
a statement about the future state.

This uses an externally reported omission and, in the general case,
timely access to the six operands at each of six recipients, the error
value and the nominal rule. A recipient can reconstruct the nominal
digit by modular subtraction given the report. A physically available
actuator that does so within one tick is an additional hypothesis.
The simulator compares trajectories to implement the commands and
charges up to seven extra delivered additions, plus alert generation,
transport, processing, timing and disposal of the report. It has no
field realization for those latter operations. In a closed reversible
realization, if m distinct fault histories at a common script are
distinct points of the entire system and the restored target is the
same complete two-slice state of the plant, the remaining degrees of
freedom must admit at least m states. This follows by injectivity.
It yields at least n log2(m) bits for n independent full-support
choices among m alternatives when all their sequences must be kept
distinct. A common repeated choice need have only m alternatives
overall. Counting unknown faults as additional hidden randomness
without including their source in the closed system would not justify
the bound. The result is a cost of that exact restoration, with no
corresponding ban on a single successful observation.

## Physical assumptions and open alternatives

* **Maintained inflow.** Supply a quiet array at the start, uninterrupted
  space for the departing waves, the commands, their phases and access
  to each address. Per frame the ordinary apparatus costs 16 initial
  marker additions, up to eight load additions and 16 directional
  additions. The script adds 51 stripes on 15 ticks, 204 site additions
  with total absolute amplitude 252. These count contacts, not energy.
  The script may be prearranged on each side with request selection
  already distributed. No old-data dependence, replaceable receiver
  bank or waste deletion enters it. The constructed trajectories
  establish mathematical sufficiency. Repeated synchronized pulses
  and outward transport suggest a mechanism for disposal. Internally
  replenished pulse sources, production of suitable quiet matter and
  their empirical support in this world remain open. This is a
  positive rate of physical responses, one service per 48 ticks in
  that supplied regime. It is no measured rate for observers. Even at fixed q this installation must
  supply that extra program each time. A period-48 actuator network
  that could eject it from quiet stock forever would require its own
  field trajectory. A variable q would additionally require timely
  steering of that network.
* **Fault indication.** An actuator might internally distinguish
  whether it fired. The two-step correction proves what such a
  signal plus the specified contacts and local processing could do.
  The existence and isolation of such signals are unverified and
  there is no empirical evidence for their error rate or availability.
  Two reported events need not be independent and a damaged clock
  could affect every contact at once. The table is a census over
  single failures, not an assumed noise distribution. Nearby
  distributed sensing at the stated times has a stricter deadline
  than collecting the samples later for comparison.
* **Statistics.** The common-flip ensemble is a preparation assumption.
  One implementation at the level of a supplied source is a uniformly
  initialized twenty-position register per trial. Flip on three of
  the positions, retain the register and use independent fair original
  labels. For example reserve two base-eight digits encoding 0 through
  19 with that law, plus labels and a request, and pay for the lookup,
  copying and scheduled delivery. Initialization already pays for
  the nonuniform base-eight stock. Alternatively use four new fair
  bits and flip on three of sixteen alternatives. The same menu
  then scores 13/16 per coordinate, still 3/4 on the one-port parity
  estimate and one on the nearby parity contact. It gives squared
  bias sum 1.03125 at one port. Neither source is manufactured by this
  construction. Their fairness, isolation and empirical relevance
  are unverified. The field calculation itself requires no ensemble.
* **Closed stock and replacement.** Finite paid banks can implement
  a fixed number of independent installations. Increasing distance
  buys a finite protection interval by unit speed. A fixed torus
  offers no indefinite outgoing sink by this argument. Even a
  perfect local reset cannot retain arbitrarily many independent
  past pairs in finite total space. At a common final cut the
  number of distinct field states must cover all words recoverable
  without a side record. This constraint is weaker for a service
  allowed to forget, reuse or export. It says nothing by itself
  about the one-frame scores. The driven construction keeps all
  ordinary history as outward traffic for unbounded time by consuming
  unbounded channel length. There is no discovery of spontaneous
  renewal or an autonomous population of readers.

## Depth tests

The tightest gap is the production of synchronized, possibly
state-dependent additions from a viable local population, including
an independent store and the consequences of using it. The following
tests are predictions for further work.

1. Try to realize one of the 24 zero-neighbour repairs by an actuator
   whose failure and opposite delayed impulse are correlated by
   construction. Expect cancellation even with arbitrary earlier
   traffic of the proved class. At one of the 20 four-vector sites
   expect the same scheme to fail. Check if relaxing the full-pair
   requirement to six correct contacts and the next answer allows
   recovery using much less state information.
2. Test whether additional row control transfers the full parity to
   the same address as the bit samples. The closing outer pulses look
   dispensable if one scores only through 12. Predict sharply reduced
   sustained service if they are omitted. Search for fewer contacts
   with the two-row exit and no rounding interference.
3. Prove in Lean the general six-neighbour repair identity, its
   necessity for exact two-slice restoration and a failure of uniform
   actuation using two concrete backgrounds. Separately seek a
   signed-row certificate for the driven operation, the crossing
   threshold at the seam and the translated tails. The checks here
   are exact finite computation and analytical induction.

Run `python3 -IB field.py` here and compare stdout bytewise with
RESULTS.txt. Standard Python 3.9 or later, no external packages.
Modes 0 and 1 in RESULTS.txt are ordinary and operated respectively.
The program includes the exploratory search, schedule synthesis,
independent sparse full-field updates, exchanges, omissions and
corrections. The search log is diagnostic. It is the raw replay,
together with the transfer argument, that supports reuse.
