# Loading, timing and repeated use

Depth A for #2175. Use the law and coordinates of REPORT.md.
There are three distinct additions to the service. The first
removes the steering drive at the price of advance orientation.
The second uses two idle channels for timing. The third result
keeps the driven stop and release of the first account.

## Input as the last drive

Prescribe direction s before installation. The two signed stripes
at 16s and 20s are those of the oriented store in REPORT.md. For
each centre d=-3,+3 add -2 at d-s on -6 and +1 at d-2s on -5.
Replace the ordinary commands by a **single loading event at -3**.
For each bit x separately use one stripe, +1 at d for zero or -1
at d-2s for one. There is no other drive. This is a positional
alphabet, with eight individual site contacts in total on -3.
The initial two slices are independent of both bits. The prescribed
changes beyond background occupy 24 individual initial digits
including the receiver.

The changes relative to the ordinary experiment are easy to follow.
In each arm group, on -4 the marker is +2 at d-s only. On -3
the centre remains at displacement 2-x and the extra displacement
at d-2s is -x. On -2 the displacements differ from the ordinary
ones by -1 at d-s and +1 at d+s. By -1 and 0 the two histories
agree everywhere. StripeLoad proves the full physical rule and
identity from -1 onward. No control after the data are physically
delivered is needed. The steering decision is prearranged.

## Two neighbouring clocks

Time need not be supplied by a contact at 98. In a finite version
one may initialize two extra signed channels on the same -6,-5
pair as the last-load experiment.

* On stripe c=2 prepare the receiver's two initial changes, +1 at
  16s and -2 at 20s. With no data on that stripe this is a material
  oscillator. The entire pair of slices repeats after 20 ticks. At
  (2,0,16s) and (2,0,20s) the raw pair is 4,2 exactly at times
  congruent to 18 modulo 20. This includes 98 and earlier false
  starts. It costs eight specified changes.
* On c=1 place a rightward pulse in directed coordinates. At t=-6,-5
  use the profile below with bit zero and centre -17. This means
  one stripe at z=-18 on -6 with amplitude -2, then two at -19,-17
  on -5 with amplitudes +1,-1 respectively.
  The site (1,0,16s) sees a 5 only once, on 98. The two slices of
  the pulse cost twelve specified changes.

Every signed stripe cancels in the transverse sum at all sites,
even beside another signed stripe. For a transverse neighbour
there are either no contributors from that stripe or exactly two
with opposite signs. Thus the three signed trajectories coexist
when they remain in range. The periodic clock is checked by a
full pair equality, the single pulse by translation, and the
receiver by the kernel proof. checks.py verifies co-presence
through 239 in the actual apparatus. The clock signals occupy
different addresses and the first marker and joint digit are
in different spacetime parity sectors. This is physical timing
information. There is no mechanism here for translating the
marker into a sampling decision or a shared clock instruction.
The free memory and gate also work with both clocks absent.
The exchange tests of REPORT.md concern the installations without
these two optional channels. Using the ordinary decoder one tick
early or late gives only 2/8 joint successes on exact loads.

## Sign disturbances and a simpler source

In the positional installation keep the delivered label contacts
at -3 identical. Independently choose one of two initial stocks.
Mode zero is the specified stock. For mode one reverse the signs
of both receiver changes. At each centre replace the two earlier
preparations by +2 at d-s and -1 at d-3s on -6, then +1 at d and
-2 at d-2s on -5. This mode uses 40 specified initial changes.
The -1 at d-3s cancels spreading from the -2. On -4 the marker
is -2 at d-s. On -3 the displacements at d,d-2s are -1-x and
1-x, just the negatives of mode zero with bit 1-x. At every
later free tick all deviations are the negatives of the
complemented experiment. The rounded signed update is odd and
the positive experiment is in range by the oriented store proof.
The raw script checks the conjugacy from -1 through 239.

At 98, Q(18) is 4 in mode zero and 2 in mode one. In the latter
case decode 6 minus the digit at Q(16) with the ordinary table.
The resulting answer is the complement of the delivered pair.
The test L different from 3 at 99 still gives disagreement.
An independent mode-one probability 3/20 thus gives that common
error law on the declared readout with identical label drives.
The distribution and correlated preparation of the two possible
stocks are supplied. The mode is also physically detectable. A
reader allowed to exploit it to undo the inversion gets the
original pair exactly. This construction cannot justify a premise
that the noisy loads are the only information reaching a reader.
Mode-dependent initialization is separate from the main
independent common-flip benchmark.

For a source with just two possible values at one initial digit,
start on mode zero with exact labels. Choose independently between
leaving (1,0,23s) alone on -6 and decreasing it by one, each
with probability 1/2. This consumes one supplied binary initial
choice. It is a disturbance of the apparatus and requires no
lookup or conditional pulses after initialization. I selected it
after screening unit insertions of each sign at (1,0,z) on the
active parity of the initial pair for positive direction, z=12
through 23. Of the 24 settings, 7,11,5,1 respectively got
0,1,2,3 exact joint successes out of four. The selected change
keeps the ordinary visits but yields 5344 at 98 and 2312 at
99. Including absence, both directions and all loads gives
14/16 correct joint records and 8/16 exact gate levels. These
are different errors from a hidden common flip.

## Travelling profiles and the price of distance

For one free ordinary pulse in directed coordinates, write u for
offset from its centre and x for its bit. Its displacement at even
j in the active stripe is

    p(x,t,u) = (-1)^(t+1+x) f(3u-t+1+2x)
    f(0), f(2), f(4), f(6) = 1,-2,2,-1

with f zero elsewhere. The pair from centres -3 and 3 has these
profiles at -1 and 0 and at all later free times. Verify the
recurrence on next ticks 1 through 6 for the two-pulse sum.
All active sites and their neighbours are then within [-12,12].
The supports, separated by six centre layers, have disjoint
rounding neighbourhoods. Taking six ticks later translates the
profile by two layers, so the verification repeats. This uses
the qualified #2174 packet identity with an independent finite
check in traffic.py. For the separate clock pulse this formula
defines the extension through negative times as well by translation.

Take any R a positive multiple of 20 with R at least 100 and let
D=3R. Translate the oriented store outward R layers, with the
same initial phase. Give a target launch at zero, relative to
which all directions below are specified. Allow earlier launches
directed opposite to the target, and require the first five
subsequent launches to be opposite too. After that, directions
are arbitrary. The loads are unrestricted. Start at -6 before
the earliest frame, adding empty earlier frames to make the
interval to the target a multiple of 240 if necessary. This
aligns the period-20 receiver. Then Q(R+16) at D+98 gives 5324
and Q(R+17) at D+99 gives 3223. Ordinary origin answers up to
this deadline survive.

Here is a cone proof. Before D, the dormant receiver is supported
from R+16 outward. Its inner and outer sites at rest are checked
over a full period in checks.py. The ordinary target's outer edge
is at most (t+16)/3, at most R+5 through D. Earlier opposite
launches go away from the equipment. The remaining ordinary
traffic at these times is also clear of the dormant receiver.
Thus through D there is disjoint superposition. At D-1,D the
target pair and apparatus match the isolated installation at
-1,0 translated by R. The pulse identity and the idle period
give this with signs intact. Compare to the isolated experiment
after that cut. All opposite-going launches lie at directed
positions at most 5. Any same-way later launch present by D has
age at most D-288. Its outer radius is bounded by
(D-288+16)/3 or by 4 for fresh contacts. The furthest inward
point in the backward region of either target output at the cut
is no nearer than R-84. No subsequent drive near the origin
enters it. Hence the isolated outputs transfer. Conversely the
extra material at the cut is at least R+16 from the origin,
outside every subsequent central reply cone until the stated
deadline. Taking R larger buys any specified finite number of
later launches before collection subject to the five-direction
restriction.

In traffic.py eight examples use R=100 with five earlier and
eight later launches, including both orientations. All pass.
Changing just the direction of the next launch to the same side
leaves only four complete record-and-use successes in those
eight examples. Arbitrary previous ordinary histories cannot be
inserted without checking their route through the apparatus.

## Repeated powered stop and release

This last construction uses the supplied contacts of A/first.
The former late joint gate and the following release are alternatives.
Use a separate choice between ordinary continuation and a delay
of four at each frame. For d=10 and 16 put +2 at d+1 on 41,
-1 at d on 42, -2 at d+1 on 45 and +1 at d on 46, in directed
coordinates. These eight stripes cost 32 site contacts per
delayed frame. The two pulses form the stationary pair of the
first account and rejoin their original free trajectories four
ticks late. The undelayed frame uses none of these extra contacts.

Measure time t relative to each frame. The marker, packet
formula and checked finite stop leave every nonblank digit and
addition within -20 through 16 in 3|w|-t. In particular the
delayed part translates the ordinary band by -4. For neighbouring
frames, at equal physical time the gap is at least 48-36=12
in three times axial radius. Thus their occupied regions are
at least four layers apart and no rounded sum combines different
frames. At the same address the older term and new digit lie
at most two ticks apart, still strictly within this separation
margin. The same argument applies to commands. Induction from
the earlier blank pair gives disjoint superposition for arbitrary
finite histories and hence at every finite deadline of a stream
starting at a first launch. The script independently checks all
256 adjacent delay and launch combinations through 101 on full
fields. This is repeated storage and release with paid drives
and an open sink, without a cumulative archive or renewed
autonomous receiver.
