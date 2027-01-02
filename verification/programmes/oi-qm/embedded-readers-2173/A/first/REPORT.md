# A. Stop two moving pulses, then use their records together

First account for #2175 and #1973. The predictions, source exposure and
one refinement after viewing the ordinary pulse are in PLAN.md. I also
consulted the form of #2174 A's row recurrence in ReturnWake.lean. I saw
no current parallel account. This is an exploratory result on a supplied
instrument. It assumes control over additive contacts, including after
the original request. All interventions that exchange data below are
mathematical tests.

**With four timed stripe additions the ordinary service itself can write
two stationary records.** The departing signals cease to travel. The
records can remain as long as desired on a terminal quiet channel.
Another set of six single-site additions interrogates two selected
digits, yielding a joint response at 48 and a physical decision at 49.
The next ordinary answer at 52 survives. This construction uses the
ordinary pair of pulses underlying the two visits at 4 and 22. A
different construction starts with the qualified #2174 split at 43.
There I get separate local responses, with serious failures of reuse.
These are separate preparations.

## Material, trial and contact assumptions

Sites are (i,j,w) with i,j modulo four and w integral. The six current
neighbours differ by one step in either direction on one axis. From
t-1,t form at each site the digit at t+1

    (floor((1 + sum of six current digits)/3) - same-site digit at t-1
        + supplied addition at t+1) mod 8.

A stripe of amplitude h and index c supplies (-1)^j h at (c-j,j,w)
for j=0,1,2,3. Unless specified c=0. Initialize two consecutive slices
on 3 at -6,-5 relative to the earliest main frame, subject to the
explicit changes below. All unlisted drives vanish. At a main request
with epoch T and axial origin 0, at T-4 put unit stripes at d-1,d+1
for d=-3,3. At T-3 put 1-U and 1-V at the respective centres d.
At T put s,-s at d-1,d+1, where s=+1 for request U and -1 for V.
Let a be the requested load and b the other. Each launch is one
attempt with no retries or selection. Use tables in ab order
00,01,10,11. Let P(w)=(0,0,w). The ordinary answer is 4-a at P(0)
at 4 and the port six layers out P(6s) gets 4-b at 4 and 4-a at 22.

Two provisional physical assumptions govern this calculation.
Contact access means prepared devices can deliver specified changes
at specified sites and ticks. Earlier stations motivate timed arrival
in this material, but delivery of this particular schedule is open.
The quiet channel means absent disturbances apart from the declared
preparation and drives. Finite cones suffice for finite deadlines and
give a consistent model. An unlimited quiet future is stronger. Neither
assumption has independent empirical support here. I test the dependence
on both with altered drives, defects and further launches.

## First challenge. Can the split be used after 43?

Use the #2174 central unit. Run a preceding main frame 000 (U=V=0,
request U) at -48. Put -1 at (2,0,0) on -54. Two more stations at
w=+/-24 launch once at -48 with stripe index 2, both loads zero and
requests inward. This is the known return 4-2a-b at P(0) at 42,
then 4-2a at P(-s) and 1+b at P(s) at 43. The review correction
matters. Substituting just the digit at 42 can leave both bits
decodable from the next update.

I start from actual slices 42,43 and exchange the two digits at 43
for those of any load pair uv. All other digits start in the
original context ab, except in the independent source variation. This is a two-slice diagnostic. Changing an
older source in that pair holds the later slice fixed. It does not
rerun 43. For a single-site decoder to work the outputs for distinct
answers must have disjoint sets over the four contexts. With no
further drives and request U, no single site gives both substituted
bits on any one tick 44 through 52. The script covers |w| at most
10. Farther sites cannot yet be affected by either substitution.
Two sites recover u at 49. No single site recovers v in that scan.
This leaves joint access to several outputs open.

**Exact split and later contacts.** Keep 43 unmodified in operation.
At 44 add 6 at P(0), 2 at (1,0,-s), 5 at (1,0,s). At 45 the tests
for membership in {3,5} at P(-s), P(s) now give u,v on 32/32
combinations of request, context and substituted pair. The old
digit participates directly. This is a very short retention test.
Setting the older central source in the diagnostic to 3 instead gives
18/32. Including the next ordinary launch 000 gives 6/32. The
result needs its context family.

**Alter the code at writing.** Instead add 4 at P(-s), 6 at P(s)
and 3 at P(3s), all on 43. The additions translate the two incoming
levels modulo eight. Apply substitutions before these translations.
With no following launch the following decoders all work.

| Tick | u site | Levels for one | v site | Levels for one |
| --- | --- | --- | --- | --- |
| 44 | (1,0,-s) | 2,3,6,7 | P(2s) | 3,5 |
| 47 | (1,3,-3s) | 3,6 | (1,1,3s) | 3,5 |

All other levels decode as zero. Varying the central 42 source
independently over 1,2,3,4 while holding 43 and the rest of 42 as
specified gives 128/128 successes. Those sites at 47 are five
steps from the origin. A perturbation of the older digit first
affects the centre at 44, too late for this route. These responses
still need cooperation to become one comparison. In the 64 actual
two-launch tests the 44 pair remains readable with v's levels
changed to {4,6}, but 52 succeeds only 4 times. The unshifted
baseline is 8/64. I do not transfer the 47 table to that schedule.

## Alternative. A stationary store on the ordinary channel

Omit both auxiliary stations and the central unit. All commands in
this section are in the ordinary experiment. The orientation s
must be available at the side apparatus. For each d=10,16 use
directed positions w=sz. The bit x in the corresponding pulse is
a,b respectively. On the even-j member write signed displacements
from 3, with opposite signs at odd j. The ordinary row at 40 has

    z             d        d+1        d+2
    row 40       -1-x       0         1-x
    row 41         0       -2          0       before intervention

This is the directed pulse at a later phase. The script evolves it
from the ordinary launch and verifies these entries. Transverse deviations cancel off stripe.
Along a signed stripe the update in these ranges is
R(left+right) minus the older displacement, with R(h)=floor((1+h)/3).

* At 41 add stripe +2 at d+1 for each pair. The pulses there vanish.
* At 42 add stripe -1 at d for each pair. Since row 41 is blank the
  new entries at d and d+2 are x and x-1. Exactly one is a unit.
  Nothing else remains from the two pulses in the isolated field.

Each unit is stationary because every axial neighbour sees at most
one unit, which rounds to zero. The transverse sum cancels. Blank
ticks alternate with occupied ones, and the latter reverse sign
each time. This proves period four and arbitrary retention given a
quiet continuation. An earlier prediction that each bit differed
at just one position at a suitable phase missed the second position
in this construction. The offset separates them into mutually
exclusive occupations. It also leaves competing copies that require
testing. The original preparation sites are now blank. The data are
physically moved, with no irreversible deletion assumed.

**Release instead of interrogating.** Choose a delay D that is any
positive multiple of four. At 41+D add -2 at d+1. At 42+D add +1
at d. Just before release the two entries are -x and 1-x. The
centre rounds their sum to zero, so the supplied -2 recreates row
41. The next row at d,d+2 becomes x,x-2, exactly the ordinary row
42. Both consecutive slices match. The free moving output therefore
resumes with delay D. The script checks D=4,12,24 through 82. The
induction uses an isolated terminal pulse pair. No other label
source enters that test.

## A joint contact and a decision

Use the stored field without the release. Let Q(z)=P(sz). The
two designated memory digits at 46 before any additions are
Q(12)=2+a and Q(16)=3+b. Equivalently their signs are reversed
on 44 and the 45 slice is blank. In the following schedule only
the specified single digits receive additions.

| Tick | Address and addition |
| --- | --- |
| 46 | Q(12) +5, Q(14) +1 |
| 47 | Q(13) +4, Q(15) +4 |
| 48 | Q(14) +4, (2,0,14s) +2 |

Before adding the last row, the Q(14) response would be 3042.
Including it, the raw record M at Q(14) at 48 is **7406**.
At 49 the free digit L at (1,0,14s) is **5435**.
The decision L at most 3 selects precisely a=1,b=0.

Here is the causal account. At 46 exchange only the two designated
digits before their translations for 2+u,3+v. At 47 Q(13), Q(15)
give 1+5u and 7-7v. For example the first sum of deviations at 46
is 5 or -2, and the old site is blank. The four transverse neighbours
of Q(14) at 47 are 3. The six-parent update at 48 has old digit 4
which the addition of 4 cancels. Thus

    M = floor((13 + (1+5u) + (7-7v))/3) mod 8.

The other copies on 46 are outside this two-tick cone. This gives
independent use of each designated digit, even against arbitrary
values of those other copies at that instant. Other parents in
the cone need the specified blanks and timing.

At L the older digit is 3 and the sum of the five parents besides
M is 18+u-2v on the tested contexts. It lies in [16,19]. Hence
exchanging M for any valid code independently of those parents
gives L at most 3 exactly for M=0. This further step tests use of
the joint response, including when the competing paths carry
different information. All 32 memory exchanges and 128 subsequent
code substitutions pass. My first digital check required L equal
to 3 after arbitrary exchanges, which failed on 8/128 exchanges. For example M=0
and sum 16 give L=2. The corrected decision uses the threshold.
No physical swapping machine or subsequent reader of L is assumed.

The write alone costs 16 individual contacts in four stripes.
The read and decision cost six more. These are synchronized
additions independent of the loads. A known launch schedule and a
copy of the request are supplied. Spatially separated contacts can
be specified in advance or would need control lines. No inhabitant
clock distribution or equipment for delivering the additions has
been derived. The activation at 46 and 47 can be delayed by the
same multiple of four as the contact at 48 on the terminal quiet
store. The check includes a delay of 88. Shifting only the read
one tick late gives 0/8 at the original deadline. Omitting writing,
delaying writing one tick or omitting the second write row gives
0, 0, 4 successes out of 8 respectively. A one-tick delay also
changes the active spacetime parity.

## Remove the aiming signal

On a fresh channel supply the write and read commands identically
on both sides. This doubles the contact count. The idle side
produces a spurious 4 on tick 48, coinciding with occupied 01.
To distinguish an idle unit, change +4 to +5 at Q(13) on 47
and +4 to +3 at Q(14) on 48 on both sides. The two fixed Q(14)
digits now give **6405** on the occupied side and 3 on the idle
side. The fixed pair identifies direction and both loads without
a request copy at the reader. The respective transverse outputs
on 49 are 5434 and 2. The old threshold would also fire on idle
material. For the actual path of this variant the test L=3 selects
just the occupied 10. The stronger substitution proof above is
for the first design alone. Both mirrored variants preserve the
ordinary deadline at 52 for all 64 current and next launches,
without a preceding launch. Joint inspection of two separated
digits at 48 needs further transport for a single central use.

## Continued service, scoring and scope

Return to the first, oriented read schedule. For every earlier
word, target word and next word (512 trials),
spacing 48 and a fresh start before the earlier launch, prior and
current ordinary answers, both port visits of the target, the
joint contact, decision and next ordinary answer all pass. The
read is destructive. From 46 the extra read contacts are at least
12 layers out and cannot affect the central reply by 52. Before
then the stopped units are stationary beyond the new launch.
The new drives start at 44 at most four layers out and cannot
reach Q(14) by 48 or the gate by 49. The qualified older packet
band 3|w|-t at least 32 separates any ordinary prefix from these
late local contacts. At 40 the older radius is at least 24, clear
of the writing supports through 18. Through 49 nothing from that
radius can reach the contacts relevant to L, and the earlier
pulses propagate ordinarily before writing. The script itself
checks one prior word exhaustively. With prior 000 and a repeated
installation on the next launch, the next joint record succeeds
36/64 times, and the third ordinary answer for launch 000 only
13/64. Old apparatus and debris matter.

Use uniform independent original labels, independent requests and
an independent common flip of probability 3/20 per pair. With the
declared decoder and s known, 7406 recovers the loaded pair
exactly. The original pair succeeds with probability 17/20, with
failure always its complement. Both marginal scores are 17/20
and their common-attempt lower bound on joint success is 7/10 by
the union bound. The decision scores the indicated event of the
loads exactly. For any accessible joint output of the originals
through just one qubit, each correct probability is bounded by
the trace of its guess effect. The four traces total at most two,
allowing invalid outcomes. Average success is at most 1/2, also
after averaging independent shared coins, absent entanglement or
other label paths. Thus even a worst-label total variation fit
needs error at least 7/20 if the joint record is admitted. This
does not make the single binary decision alone a dimension test.

A separate error experiment uses exact loads and two independent
fair binary defects. At -6 add each defect at (2,0,+/-14), with no
prior frame. This consumes two supplied binary initial choices.
A unit alone oscillates and stays dormant beside the cancelling
ordinary stripe. At interrogation the occupied-side defect, when
present, changes the code to 7517. The strict decoder scores
20/32, including 8 invalid outcomes charged as failures. Extending
the decoder after inspection to map 5 to 01 and 1 to 10 yields
28/32. These are preparation-dependent channel errors. No exact
3/20 generator is inferred.

The working geometry is the 4 by 4 transverse quotient. In infinite
periodic space each individual contact is replicated. For finite
copying into a larger open lattice prescribe the two initial slices
and all drives in the backward cones, widening by one graph step
per tick. The finite script evolves w from -70 through 70 with
blank exterior and asserts both edges stay blank. Induction
extends it by 3 on the open axis. It packs 12-bit lanes, checking
division through the maximum numerator 43 and 6,672 scalar updates
on independent varied rows. Run python3 -IB lab.py and compare
stdout with RESULTS.txt. The field checks, analytical extensions,
assumed preparations and operational interpretation are distinct.

## Depth predictions and first gap

The supplied apparatus has formed a physical record and used it
once. Ordinary drives alone offer moving samples. Fixed extra
impulses can instead stop and release them or let the memories
act together. Whether such impulses can be manufactured, timed
and repeated is the first unresolved implication for this route.
The finite reinstallation failure counsels against extrapolating
a sustainable observer. It does not exclude repair or a fresh bank.

I predict the delayed-release branch with delay four will work
for arbitrarily many ordinary frames on one open channel, using
new contacts per frame. Test adjacent packets for exact separation
and the cost of later destructive reads. Seek independent delivery
of the two stopping rows from ordinary earlier stations. A Lean
target is to derive the stationary invariant from the stripe law,
then prove the raw cone equations for M and L under exchanged
records, carrying forward the threshold correction and comparing
the stronger failed equality.
