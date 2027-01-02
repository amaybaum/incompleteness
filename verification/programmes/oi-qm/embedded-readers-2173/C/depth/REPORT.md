# A stored answer can operate another site every 45 ticks

C depth under #2175 and #1973. This tests whether spending prepared
maintenance resources can change the observable alternatives, and
what it takes to keep that service going. See PLAN.md for the initial
depth tests and exposure. The new installation combines A's idea of
parking a pulse, B's late-choice and exchange tests and the threshold
construction of C first. Its exposures also include the generic packed
arithmetic of A in the qualified #2174 results. This is independent of
any other current depth proof. CHECKS.md gives the search logic,
negative branches, commands for reproduction, and the boundary
between kernel proofs, finite checks and analytical arguments.

**A setting supplied after the bits are stored can select either bit or
their exact parity.** The same site receives all three possible answers
at a common time. It writes the answer at its neighbour. The neighbour
can keep it for as long as desired on a quiet terminal installation.
A further site acts on that memory even when the first answer site
is held at background. With no interventions, the installation sends
away the spent signals and works again at the same addresses.

**The price matters.** This is an externally funded stream of physical
responses. The shortest uniform interval guaranteeing the last
action on every input for this fixed script is 45 ticks. Switching
to 48 can break the service. There is a working timing signal on the
same material, but its mere presence supplies none of the hundreds
of required pulses. An exterior apparatus of arbitrary complexity
cannot supply a missing stripe change of amplitude one or two by
transverse influence alone while preserving the specified stripe
history. Different equipment can reproduce the entire history on
that stripe at a smaller direct contact cost, yet fail tests that
exchange the memory.

## The experiment

Use sites (i,j,w), both transverse coordinates modulo four, axial
coordinate w integral. Each site has six neighbours, plus or minus
one step along each axis. The initial slices at -6 and -5 relative
to the first launch are all 3. The optional timing supply below has
its own initial changes. Every digit on t+1 is

    (floor((1 + sum of six current neighbour digits)/3)
      - this site's digit at t-1 + delivered addition at t+1) mod 8.

Each epoch has loads U,V and request q. Write s=1 for q=0, s=-1 for
q=1, and let a,b be the asked and other loads in that order. Use
directed position z=sw. Write P(z)=(0,0,sz). Supply stripe h at z by
adding (-1)^j h to (-j,j,sz) for all four j. Unlisted additions vanish.

* Use the ordinary launch. At centres c=-3,3 in the directed coordinate
  use bits x=a,b respectively. Put +1 at c-1 and c+1 at -4, put 1-x
  at c at -3, and put +1 at c-1 and -1 at c+1 at 0. These are stripes.
* On 6 through 9 supply four rows of extra stripes, identical for the
  three possible tests. The first pair of records is ready on 9.
* After that cut supply one of three programs. Settings 0,1,2 mean
  f=a,b,a XOR b respectively. The first setting-dependent additions
  are at 11. Deliver every row of that program through 62. The
  schedule is independent of the loads, including during cleanup.
  It requires the orientation, the chosen program and accurate
  timing at the indicated contacts. The distributed setting command
  is a supply. There is no assumption that an agent at one point
  can make the choice on 10 and signal every contact by 11.

For the complete list, relay.py function combine(k) returns the
additional stripes grouped by time, mapping z to h. The same tables
are printed as pulses0, pulses1, pulses2 in ReadersService.lean.
There, emit i v means the stripe at z=i-16, with v interpreted
modulo eight. A zero list entry means no additions. The ordinary
launch is separate. The common four rows are

| Tick | (z,h) pairs |
|---|---|
| 6 | (-2,-1), (0,2), (2,1), (6,1) |
| 7 | (-1,-1), (3,-1) |
| 8 | (-2,-1), (2,1), (6,-2) |
| 9 | (-1,1), (5,2) |

Each launch is one attempt. These are the eight required levels,
without optional waiting. Any wrong level is a failure of the full
service. For the separate binary experiment score just the last
action by digit minus three, with all invalid levels misses.

| Address | Tick | Required raw digit | Role |
|---|---:|---|---|
| P(0) | 4 | 4-a | ordinary origin |
| P(6) | 4 | 4-b | departing pulse |
| P(1) | 9 | 3-a | first stored bit |
| P(3) | 9 | 4-b | second stored bit |
| P(1) | 21 | 3+f | selected response |
| P(2) | 22 | 3+f | write at a different site |
| P(2) | 24 | 3-f | retained answer |
| P(3) | 31 | 3+f | downstream action |

In particular P(3) now depends on the selected answer, even if
the original occupant there encoded something else. No requirement
to preserve the ordinary visiting schedule at 22 is made. The
predecessor single-site exclusion for a joint digit at the origin
and the 8/64, 16/64 and 9/32 correct next replies remain intact. The first
account rechecked those baselines, found a driven partial parity
menu and kept the 48-tick spacing in that separate experiment.

## What actually enters the memory?

Use displacements from 3. On a signed stripe, opposite transverse
contributions cancel off stripe. Along it the next displacement is
R(left+right) minus the previous displacement plus the supplied
addition, where R(x)=floor((1+x)/3). For the nominal trajectory all
displacements stay in [-3,3]. Direct raw checks in RESULTS.txt cover
both directions, every setting and every load. No original label,
mask or second reading of the source is fed into the apparatus.

On 8 the only remaining displacements on the even member are -a
at -2 and -b at 6. On 9 they are -a at 1 and 1-b at 3. The second
uses an old loading address that was blank on 8. The original
input pulses have changed.
Earlier copies persist at -2 and 6. In each row
the sum seen by any axial update has magnitude at most one. The
undriven solution therefore alternates the two rows and reverses
the sign of each every two ticks. Delaying the entire remaining
schedule from 11 onward by a multiple of four resumes on the same
two slices. This gives a first terminal memory with a known phase.

At 21 the digit at P(1) enters the next update of P(2), which has
the other axial digit 4 and four transverse digits 3. In this row
the drive cancels any displacement of the older operand. Thus a
replacement 3+g at P(1) gives 3+g at P(2) for either g, without
knowing either load. This works at the same place and time in every
setting. Earlier information is still present at other sites.

The second stop occurs on 22 and 23. On 22 the displacements at
-2,0,2,4,6 are respectively a,-D,f,-E,b with D,E binary. Other
positions are blank. On 23 the only displacement is -f at 1.
For tests 0,1,2 the pairs (D,E) are (1,b), (1-b(1-a),1-a),
(1-b,1-a(1-b)), respectively. These residual copies are a
reason to test bypasses. The same holding argument applies. One can delay
every drive from 24 by H=0,4,8,..., at the same positions. The
release begins with -1 at 8, and 31+H is the new action deadline.
The waiting interval uses no pulse. The code also verifies H=4,64 for
every setting, direction and load. Keeping the program running with
other arriving data requires extra separation.

For the later use, the right-hand controls shift two competing signals
outward by two places. At 30 the two axial operands at positions 2
and 4 are 3+f and 4. At 29 the site at 3 was blank. The unforced
step puts 3+f at 3. This statement has an independent local check.
Starting with displacements -g,E,-b,-1,0 at 2,4,6,8,10 on 24 and
blanks at 3,5,7,9 on 23, allow arbitrary units or blanks at 1 on
25,27,29. With the specified right-hand drives and transverse
sums twelve this cone still puts 3+g at 3. No knowledge of D, E,
the competing bit b or a consistent history of the old source at
1 is needed by that calculation. ReadersMemory.action checks every
choice. The remaining pulses reverse the shift and restore a
travelling output. This is a physical use of the answer. Autonomous control
of future maintenance remains open.

### Interventions

Exchange a **single raw digit** per designated memory on the 4 by
4 cylinder, keeping everything else at the cut fixed. This is a
mathematical diagnostic. No exchange machine is supplied.

* On 9 replace just the two records by 3-u,4-v. In all 96 combinations
  of test, direction, actual loads and substitute loads, the levels on
  21,22,24,31 obey the substituted answer. At fixed u,v the other
  copies and preceding actual loads can vary.
* In those same contexts, replace only the response at 21 by 3+g.
  The copy at 22 follows g in all 192 cases. Holding P(1) at 3 from
  23 through the action gives 192/192 actions on g. The intervening
  P(1) at 22 is blank. This includes changes of both earlier records,
  the remaining bypasses and the response separately.
* Return to the two substituted records without the extra change at
  21. Replace only P(2) at 24 by 3-g. With and without holding P(1)
  at 3 from 23, all 384 actions follow g. Thus retaining the value
  only at the first response site is unnecessary for this last use.

These checks use the full raw update without extra waiting. The early substitutions need
not preserve exact stripe symmetry. The terminal operation and
the normal unexchanged cyclic service are separate claims. A
measurement or fault that changes a digit need not preserve the
later cleanup or the next launch.

## Which clocks work, and how often?

**For this fixed installation, no extra holding and a uniform positive
integer start interval, the guarantee for every script holds exactly
for odd intervals at least 45 and even intervals at least 90.** This
is also the threshold for guaranteeing just the action level. A
uniform guarantee includes arbitrary finite strings of launches
from quiet stock. For a continuing stream use the same initial
condition and all its finite deadlines.

Here is the proof. Write t relative to the frame in question. Every
nonzero displacement satisfies

    i+j+w+t even,    -68 <= 3|w|-t <= 16.

At equality on the upper edge it is tick -4 and the value on the
even stripe member is +1. At equality on the lower edge at tick
86 that value is -1. To see this, check through 68. From 61,62 the
two slices equal the negatives in displacement of ordinary pulses
for complemented loads at 5,6. No drives follow 62. The pair at
67,68 is the pair at 61,62 translated by 2s. The free law commutes
with translation, so the shift repeats forever by induction.
The signed lower bound 3sw-t at least -68 persists under the shift.
The radial quantity cannot increase under it. At 86, radius six
on the occupied side comes from z=-2 on 62, of displacement -1 or
zero. The other side would come from z=-14, blank. The outgoing waves retain both loads.

Opposite epoch parities contribute to different dependency sectors.
For same-parity gap at least 92, simultaneous supports differ by at
least eight in the radial coordinate multiplied by three. No current
threshold can see both. At 90 they can be exactly two sites apart.
This requires equality of both shell bounds. The older -1 on 86 and
the newer +1 on -4 meet at a threshold and give zero, equal to the
sum of their individual rounded contributions. A third frame cannot
share that sector and threshold. Old operands and delivered additions
enter linearly, so induction gives the disjoint sum of the trajectories
and preserves the desired levels even when the target digit is blank.
ReadersStream formalizes this argument for lists of frames satisfying
the given laws and bounds. Any deadline has only finitely many
relevant starts. Earlier ordinary histories at spacing 48 before
epoch zero also work. Their own lower band is -12 by the ordinary
pulse profile, giving gap at least 48-12-16=20 wherever potentially
on the same sector. The first account checked that profile.

Conversely cadence.py finds a failed action among the first two
same-sector launches for every even gap from 2 to 88. For odd start
intervals below 45 use that witness at twice the interval. Intervening
starts occupy the other sector. The witnesses include succeeding
starts through the deadline, so can be used in a continuing stream
or cut after that finite list. In SURVEY.txt, word order is the product
(test, a, b, s) with s ordered +1,-1 fastest, index starting at zero.
All later same-sector words are index zero. The printed levels are
raw action digits. These witnesses do not estimate a failure frequency.

At 43 the first two launches alone pass all 576 ordered cases.
Repeating the first as a third gives only 144 complete triples.
At 48 the second origin passes 114/576 and the second action 98/576.
No pair passes the full contract. An alternative interleaves two
stations by moving the transverse origin i by one on every other
launch. This switches dependency sector and gives spacing 96 within
each, so every 48 ticks works with alternating addresses. Four-repeat
controls confirm the change. With wait H a sufficient condition is
same-sector separation at least 91+H after a waiting frame. The
lower band widens by H. There is no claim of a sharp delay limit.

These results use a transverse quotient and open axis. Full periodic
repetition in the other coordinates preserves the updates and
replicates all contacts and exchanges. For a finite open-space
realization copy the initial data and drives throughout the past
cones, expanding one lattice step per tick. For example on the
quotient through T, initial time S, two complete slices of radius
T-S+12 cover the station contacts. Each fully fixed spatial site
costs six bits of specification relative to independent uniform
octal digits. This is a sufficient stock prescription. An unbounded
future uses an unbounded disposal channel. No permission to ignore
returns on a finite torus is implicit.

## Clock, collision and repair

A **physical clock signal** can arrive on the same material. Put the
following prepared train on stripe index 2, i.e. at (2-j,j,w).
Each packet with assigned peak m contributes displacement

    (-1)^(j+w) F(t-m-3w),
    F(-2)=-1, F(0)=2, F(2)=-2, F(4)=1, zero elsewhere.

Initialize both starting slices by this formula. There are no later
clock drives. ReadersMemory.packet verifies the scalar recurrence
for the shape. Oddness of R handles the signs. Use m=21+47n for
the nth launch, n starting at zero. Two such packets cannot share
a rounding neighbourhood because their arguments differ by at
least 47, while neighbours can close a gap by only six. The same
construction admits 45. Signed traffic on stripes 0 and 2 cancels
in the common transverse sums. Hence the nominal train and receiver
can coexist. There are at most two active axial positions per packet
on each initial slice, four digits per position. Phase, quiet path
and prearranged spatial length grow in aggregate with the service.

For example the marker at (2,0,0) reaches 5 at 21 and (2,0,2)
reaches 4 at 31. On a fixed clock member each selected nonblank
digit occurs once per passage. Every required offset from -4 to
62 has some such marker since -2,0,2,4 cover all residues modulo
three. The markers are spatially distributed. RESULTS.txt tests six
packets and 24 five-frame scripts in the joint field. A signal
visible to an external sampler is weaker than a connected trigger.
Indeed the exact cancellation proving coexistence precludes direct
timing control of this installation by this train. The single-cell
exchange and repair diagnostics use the installation without the
optional clock unless indicated.

The schedules are sensitive to phase. Shift all the extra commands
starting at 11 but keep the eight scoring times fixed. At shifts
-2,-1,0,+1,+2,+4 the complete pass counts out of 24 are respectively
0,2,24,2,2,4. Recalibrating just the action to the shifted time gives
10,12,24,12,10,24. Waiting a whole four ticks before the query is
consistent with the first oscillator. It need not preserve the old
service calendar.

For a reported omission of one additional command at tick t, restore
both full nominal slices at t+1,t+2. On t+1 each affected neighbour
needs the nominal rounded sum minus the actual one. On t+2 the
original site needs the increment by which the error changed its
digit on t. Add these to the planned commands modulo eight. This
restores the pair and is necessary for that exact target, by
ReadersRepair.exact_pair. A local alarm and known schedule suffice
to choose fixed corrections only for the contacts with one option in
this table.

| Setting | Extra contacts | One option | Two | Three | Four | Of the one-option cases, no neighbour changes |
|---|---:|---:|---:|---:|---:|---:|
| a | 396 | 108 | 236 | 28 | 24 | 88 |
| b | 432 | 72 | 272 | 68 | 20 | 52 |
| XOR | 416 | 68 | 248 | 84 | 16 | 40 |

Each contact was omitted on every load at s=1, a total of 4,976
fault trials. Count the different neighbour correction vectors across
loads for each contact position and time. All repairs pass. Reflection
gives the other orientation. No nominal shot is rejected. A sample
already missed on the faulty slice stays missed. The correction
needs up to seven extra additions, timely error identification and
local information. A controller choosing all commands in a four-option
case must distinguish four alternatives. The theorem covers arbitrary
backgrounds with full information. The table of required information
is for the stated isolated installations. A second simultaneous
error would require the joint rounded sums. Blindly summing corrections
can fail since R(1)+R(1)=0 but R(2)=1.

A perfect internal controller could not remove the information cost
by hiding the report in its own state. With one fixed subsequent script,
the two-slice update is invertible. Distinct complete fault histories
that label distinct physical states must finish in distinct complete
states. If the plant returns to one specific pair and there were N
such alternatives, other material must admit at least N states.
For independent full-support histories the counts multiply. A
persistent common fault may carry much less information. An external
command changing according to the error pays for the distinction in
its own machinery. This reasoning does not require equipment simply
continuing its service to return all degrees of freedom to one state.
A receiver may export waste.

## Can an exterior factory deliver the program?

The following obstruction allows arbitrary material and correlations
outside the driven stripe. Preserve its entire required trajectory
including all four members and the two axial parents. At a missing
nonzero stripe command can the transverse field alone provide the
needed change? **It cannot for any of the pulses of this program.**

At a given axial position let a' denote the sum of the two axial
raw digits of an even member. Odd members have sum 12-a'. Write
p,q',r,s' for the four sums of the other four raw parents, in cyclic
stripe order. Each sum is in 0 through 28. Each exterior neighbour
is counted once on an even and once on an odd member, so p+r=q'+s'.
Define

    change(x,y) = floor((1+x+y)/3) - floor((13+x)/3).

The four changes would have to be d,-d,d,-d modulo eight for the
intended stripe d. Alternating the four changes gives an integer
multiple of four. Each tripled change differs from y-12 by at most
two. The tripled alternating sum thus has magnitude at most eight,
so the alternating sum is zero. This excludes odd d. For d=2 the
even changes would have to equal 2 and one odd change would be 6
and the other -2. To increase by 6 requires y=28 and baseline residue
2 on that member. The even residue is then 0. The two even sums must
both be at least 18 and the other odd sum at most 6, contradicting
balance. Reversing the roles excludes -2. ReadersSupply.stripe
includes every modular possibility. A larger amplitude makes a
useful counterexample. Setting all eight exterior digits to six
realizes d=4. A single desired unit can also be made locally by
raising one exterior digit from 3 to 6, at the price of changing
another member's inputs.

### A sharp smaller aperture, at higher total cost

Keep the ordinary launch. Minimize the number of individual direct
contacts on its stripe for reproducing the exact signed histories
of one isolated frame. Grant arbitrary independent exterior actuation.
At a fixed setting and request the exterior initial state and all
additional commands must be independent of the loads. The exterior
is then load independent along a successful trajectory. Pairs of
transverse deviations from the signed stripe cancel there at each
step. In particular an exterior neighbourhood cannot secretly pick
different raw sums for different data.

| Setting | Original direct | Minimum direct | Exterior additions in the witness | Raw memory exchange hits at 21,22,31 out of 16 each |
|---|---:|---:|---:|---|
| a | 396 | 107 | 1,357 | 12,16,9 |
| b | 432 | 120 | 1,509 | 12,10,10 |
| XOR | 416 | 114 | 1,430 | 12,10,11 |

For the lower bound group the eight exterior raw digits into four
pairs. The two members of pair j are seen by both stripe members
j and j+1. Enumerate the 15 possible sums on each pair. The sum
y at j is the sum of pair j-1 and pair j. For each of the 15^4
offers evaluate change for every required axial residue across the
four loads. Subtract that change from the target command modulo
eight. Reject a residual requiring different direct additions at
the same location on different loads. Count remaining nonzero
residues and minimize. SURVEY.txt uses bit r of a mask for the
presence of even-member baseline residue r. The odd residue is
2-r. Each event belongs to one mask, and separate minima bound
the sum from below.

To attain all minima together, commit to one minimizing offer per
event and split its pair sums into raw digits. These prescriptions
at t-1 do not conflict between events. Specify the exterior elsewhere
as background. Subtract the free update from each desired exterior
digit to obtain the required addition. This uses just the exterior
target histories, since the signed inputs cancel there. Together
with the residual direct additions this realizes exactly the desired
signed trajectory in one field. The raw replay compares the complete
field with this prescription through 62. The reported exterior
counts are for this witness. They are not proved minimal. For this
variant the first exterior changes for the selected program can
begin a tick before the corresponding direct command, so select
the test after the tick-9 cut in time to supply them. No extra
clock is assumed present.

**Equal nominal histories need not define the same instrument.**
The last column changes only the two stored raw digits at 9 in
each actual context. The alternative exterior treatment changes the
response to these interventions, even though nominal levels match.
The table gives one cost-minimizing choice of programs. I have no
proof that every minimum fails. Starting assistance only at 32
instead preserves the tested prior interventions but raises the
direct counts to 234,260,246. The residual distinction matters for
any test of independent acquisition.

In a further combination proposed by the coordinating investigation,
take s=1, add stripes -1 at 16 and +2 at 20 on -6 and insert four
ticks of holding at the second store. The extra preparation is
charged separately. Both an assigned blank -5 slice and advancing
through -5 from that earlier change were tested. All the axial
parents of all the extra commands agree with those in the held
installation without the two preparation changes. The signed
condition persists and the direct and exterior counts in the table
are unchanged. The explicit lift in supply.joint compares the
resulting full fields through 66 for all loads. The comparison
only concerns these specified changes and the nominal history.

## Meaning and limits

Use independent fair original labels and one independent common flip
of probability 3/20 per trial. Fix q=0 for the alternative binary
experiments. The setting is independent of the labels, the flip and
the entire preparation and shared resources through the common cut.
No dependence on that setting before the cut, access to the old
source by the command supply, or assistance across the cut is
granted. The final action estimates the appropriate loaded quantity
exactly, so on original labels it gives 17/20,17/20,1. A common
unassisted qubit carrying all label dependence permits squared
bias sum at most one by the Bloch-vector and Walsh argument in
the first account. Here the sum is 1.98. A later external sampler
of the final act has not itself been manufactured. These results
exclude that carrier **if** the apparatus and this binary use are
operationally available. They neither select a unique representation
nor determine the accessible instruments of a population.

An explicit supplied source uses a uniformly initialized register
of twenty alternatives, toggling on three, plus two fair label bits.
Two octal digits suffice to hold a draw, with its nonuniform stock
law and lookup paid for. For a dyadic alternative use two independent
uniform octal digits, toggle for the first twelve values of their
combined 64-way number, and initialize independent labels from a
third digit. This gives 13/16,13/16,1 and squared bias sum 1.78125.
Registers, their preparation, decision logic, quiet sites, and
spent numbers count as supplies. No natural source law is inferred.

The assumptions are physical and separable.

* **Prepared paths and stocks.** A controlled quiet cylinder with
  outward transport and a timed program suffices mathematically.
  Moving packets, stationary oscillation and the marker train are
  explicit material mechanisms for transport and timing. The quiet
  extent and prepared inputs are environmental resources. A finite
  fresh bank can also pay for a prescribed number of trials, at
  increased material and collection distance.
* **Actuation.** The ordinary frame costs 16 marker additions, up
  to eight load additions and 16 steering additions. The extra
  direct tables cost the counts above, 464,516,488 unit increments
  respectively. A fixed setting permits prearrangement. A late
  setting requires paid selection and distribution. The actual
  interaction uses the ordinary law between contacts. There is
  no mechanism here to manufacture or regenerate that contact
  supply autonomously. The sharp aperture and explicit exterior
  replacement show why a timing reference alone is insufficient.
* **Monitoring.** A reported failure and feedback fast enough to
  alter six neighbours at the next tick are strong additional
  conditions. Their mathematical utility and cost are established.
  The alert mechanism, access to the needed operands, disposal of
  the report and independence of fresh commands are open. None
  of these physical assumptions has independent empirical support
  in this calculation.

The main unresolved step is producing, maintaining and operating
the timed sources from less organized inflow. No closed finite
stock has been shown to support an indefinitely growing independent
archive. Conversely a maintenance cost does not veto the one-shot
operation. The present case distinguishes a driven, reusable
record and later act from both preprogrammed replacement and a
regenerating observer.
