# C depth verification

These are research checks for the hypotheses and trial definitions
in REPORT.md. The calculations use integer values throughout.
Use this directory, Bash, standard Python 3.9 or later, and Lean
4.33.0 with Std.

```bash
set -eo pipefail
sha256sum -c SHA256SUMS
python3 -IB replay.py | cmp - RESULTS.txt
python3 -IB survey.py | cmp - SURVEY.txt
for unit in ReadersMemory ReadersRepair ReadersService ReadersStream ReadersSupply
do
    lean -j1 "$unit.lean" || exit 1
done | cmp - AXIOMS.txt
```

All five modules import only Std. AXIOMS.txt inventories every
declared theorem in the modules. The only dependencies reported are
propext, Classical.choice and Quot.sound or no axioms. The executable
checks are serial. Each Python entry point adds this directory to
the isolated import path to find its helper files. No downloads or
external data are needed.

## How to find the program

These steps explain the search, including where the simpler approach
failed. Only the realized table is needed for replay of the physical stock.

1. Subtract the displacement on load 00 from that on each other load.
   The difference has three entries. At a given position and time a
   fixed drive cancels from this difference. The only controllable
   residue in the rounded term is r, the remainder modulo three of
   one plus the two adjacent baseline displacements. This gives
   floor((r+left difference+right difference)/3) minus the previous
   difference. Choose r independently at first. Requiring the four
   entries including 00 to span at most one is useful for changing a
   single copy without leaking large differences to transverse sites.
2. model.py searches an auxiliary system in this representation. With
   only a left record, a middle site and a right record it closes on 108
   reachable states. Its middle lists no individual bit and its left
   lists no exact parity. This is a restriction of that small transition
   system only. Five sites give more freedom. Store the newest two
   staggered slices together, updating only one parity on each step.
   Start with a at 1 and b at 3 and no differences on the other three.
   Since the previous difference is subtracted, updating the same parity
   with the same thresholds is an involution. Search forward from this
   state and backward from its negative. Look for the desired difference
   at 1 with zero differences at 2 and 3, followed by the same desired
   difference at 2. At offsets 10 and 11 on a path of length 20 all
   three queries work. Time zero in this search is physical tick 11.
   The direct three-address path with the extra old operand and the
   side operand both fixed at the next relay, tested by line.py at
   offset 10, had no candidate for any test.
3. In build.py assign absolute baseline values along the row by dynamic
   programming. Each new baseline fixes a threshold involving the site
   two positions earlier. Require consistency for all loads. The
   exterior copies oscillate independently. Insist that the boundary
   at -1,5 cannot pick up their varying data. Choose a feasible row of
   least absolute baseline amplitude with a lexicographic tie break.
   This objective simplifies the search. The eventual actuation
   price is counted separately. Restricting the baseline to -3 through 7 failed at 22 for
   the second setting. Widening it yielded the present witness.
   The delivered commands are the residuals of the actual recurrence
   on load 00. The test can select a program without knowledge of any
   load. The dependence on the setting is generally spread out over
   several positions and times.
4. probe.py simulates that short installation with a sparse open grid.
   It already transfers to site 2 on 22. However testuse.py found no
   common later on-stripe site and time with one decoder for both
   replacements of that digit over all loads and settings, searching
   ticks 23 through 34 and positions -4 through 8 on the even-j
   member at j=0. This held both naturally and with the old response
   clamped. later.py preserves the individual tables for nine selected
   representatives of the short designs. Different programs or other
   decoders are outside the negative test.
5. The added use stage has a common schedule for all settings.
   At 22 normalize even-site displacements with alternating signs.
   At 23 cancel the old unit at 3 and leave the negative answer at 1.
   At 24 begin the release. cav.py searches two simultaneous transfers
   on the right with differences kept to single signed bits. It checks
   the path in use.py taking positions 4,6 to 6,8 and back. During
   the middle operation allow a difference of two at position 3.
   Enforcing a unit span also here was overly restrictive for this
   path. The use.py baseline solver checks the operation with the
   source independent of the answer through the action and correlated
   on the normal return. The first attempt to apply the controls only
   after the 24 slice failed to open the right-hand transfer. The
   solution supplies -1 at 8 on that slice.
6. relay.py joins the procedure to the earlier exit. Its combine
   function is the authoritative signed list in the Python calculation.
   On 47,48 the isolated marked and activated procedure is back at the
   holding pair, without the initiating bias at 8. On 50 the original
   absolute baseline for 22 is restored and on 51 the missing old
   constant at 3 is compensated. From then on the original short
   procedure has a 28-tick delay. Both its earlier 28-tick displacement
   and the added one are charged in the 56-tick total. Delaying a
   terminal activation is separate from fitting it between requests.

## Checks and boundaries

* replay.py uses all 24 oriented words. For every nominal row through
  68 it compares sparse propagation to independent literal raw sums
  on every transverse digit in the active axial box including blank
  edges. It checks the signed unwrapped update and confinement with
  longer open tails. It compares commands generated by tables.py
  with the exact source table in ReadersService.lean. It tests
  interventions, additional waiting, a clock on another stripe,
  correction vectors, calibration, same-site reuse and a shifted
  installation. The substitution checks are exact finite enumeration.
  In a store intervention at 24, keeping a clamped previous slice and
  fixing the remaining current inputs is a two-slice diagnostic. The
  separate test starting with a changed response at 21 propagates
  every subsequent slice under the clamp.
* cadence.py gives a witness against each excluded spacing in the
  guarantee. For odd intervals, the intervening sector can be filled
  with arbitrary commands of the other frames. Order in the output
  is determined by the loops documented in REPORT.md. Search for a
  witness stops when one is found. No frequency can be inferred from
  the indices of successful counterexamples.
* supply.py counts direct additions by exhaustive enumeration of
  the exterior sums, realizes the simultaneous choices and tests the
  actual raw recurrence. A tie in the direct price is resolved by
  least total absolute displacement of the four pair sums from six,
  then their order. Splitting the sum prefers few shifted digits,
  then small absolute changes. The minimum concerns direct contacts
  on one exact path family. The exterior implementation and its
  intervention failures are examples. supply.joint uses the two
  initial stripe changes and extra wait supplied as a specific
  coordination test after the main calculations.
* ReadersService proves what each lane of the packed updates computes,
  that the accepted outputs have raw digits at most six, all eight
  observations, the finite support guard, the boundary values needed
  at the closest spacing, and the two shifted overlap rows for
  continued free propagation. There are 32 axial digits at offset
  16. The artificial boundary parents are threes. The verified blank
  rim allows extension by threes during the finite computation.
  At internal index n the physical time is n-5. The two inequalities
  in the guard come from multiplying the axial coordinate by three.
  Lane addition, subtraction, scaling and shifting arguments adapt the
  generic arithmetic in the qualified #2174 A depth Receive.lean.
  The statements and proofs needed here are included locally.
* ReadersStream proves the continuing shift and the superposition and
  reading lemmas for an arbitrary finite list of abstract frames
  satisfying the stated support, parity, evolution and two boundary
  conditions. The theorem named fastest verifies that 45 satisfies
  the separation hypothesis. Necessity of that interval for this
  script is a finite counterexample result. The interpretation of a
  pulse in the formal law is any integer representative giving the
  signed displacement recurrence. On the concrete traces the direct
  check also verifies the unwrapped form. Matching the finite packed
  row, the infinite axial row and the abstract frames uses the
  analytical argument in REPORT.md. In particular the overlap shift
  in the bounded array drops only blank digits. The packet tail and
  letter-by-letter translations outside the array are infinite-space
  claims.
* ReadersMemory proves free holding, the final local cone on every
  admissible choice of the operands, and the scalar marker shape
  identity. ReadersRepair proves two-slice restoration in both
  directions for arbitrary six-contact maps and scalar identities.
  ReadersSupply proves the whole-stripe obstruction, conditional on
  the balanced exterior sums. Identifying those sums with the
  geometric neighbours, using cancellation to lift the signed row,
  classifying the physical assumptions, and the probability and
  carrier comparison are analytical. The modules do not certify a
  physical manufacturer, a global model of observation or the
  empirical probability of the prescribed preparation.
