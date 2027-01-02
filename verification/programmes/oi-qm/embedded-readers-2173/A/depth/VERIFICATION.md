# How to check the recurring record

Depth A, #2175. The physical setting and limits are in REPORT.md
and TRAFFIC.md. No prior module is imported. The only Lean library
dependency is Std, distributed with Lean 4.33.0. All source names
below are local to this directory. Use Bash, Python 3.12 with
assertions, and the specified Lean executable on PATH. The commands
below build into a fresh scratch directory so no prior object files
are needed.

```sh
set -eo pipefail
sha256sum -c SHA256SUMS
python3 -IB screen.py | cmp - SCREEN.txt
python3 -IB checks.py | cmp - RESULTS.txt
python3 -IB exchange.py | cmp - EXCHANGE.txt
python3 -IB traffic.py | cmp - TRAFFIC.txt
lean --version
out=$(mktemp -d)
export LEAN_PATH="$out"
for name in StripeWake StripeBins StripeRun StripeReader StripeUse StripePair StripeStore StripeLoad
do
  lean -j1 -o "$out/$name.olean" "$name.lean"
done
lean -j1 StripeAudit.lean | cmp - AXIOMS.txt
```

## Kernel inventory

StripeAudit.lean requests the axiom list of all 69 named theorems.
AXIOMS.txt reports only the usual propext, Classical.choice and
Quot.sound or subsets, including empty ones. Finite reduction in
the proofs uses kernel arithmetic. The physical law and conclusions
are exposed in integer coordinates.

* **StripeWake** defines an oriented launch with a,b Boolean, time
  index n corresponding to physical n-6. The positive copy of the
  active stripe is a row of raw digits x(w). Other active copies
  use x or 6-x. All others use 3. Transverse displacements cancel
  in pairs. The positive update has numerator 13 plus the two axial
  neighbours, followed by subtraction and any drive. fieldRule
  lifts this representation to the physical update on the full
  integer lattice when the positive digits lie from 0 to 6.
  eternal is an open-axis extension lemma.
* **StripeBins** packs only this one row in 256 lanes, 16 bits each,
  with axial offset 128 and exterior value 3. It proves arithmetic
  on the lanes, division and masking, and the guard interpretation.
* **StripeRun** implements the exact initialization at 16,20 and
  launches. verified, cross, initOK and driveOK check finite premises.
  The row-validity guards include the two end digits. The overlap
  check includes 20 additional blank positions beyond each end.
* **StripeReader** proves that the packed prefix agrees with the
  unbounded row recurrence. In particular a step immediately outside
  the packing sees a blank outermost digit. checked assembles the
  hypotheses for eternal, including both full overlap rows.
* **StripeUse** lifts the result with no residual range assumption.
  visits covers the ordinary checks. physical and mirrorLaw give
  the rule in both orientations. memory and atGate give the operands
  for every k. jointUse applies to any trajectory satisfying that
  initial pair and driven law. It includes a one-step local update
  with the memory slot replaced independently. decode proves
  injectivity and the parity map.
* **StripePair** checks two full six-neighbour updates with just the
  current Q(16) input replaced in the four-period transverse field.
  readPair proves the parity and evenness tests for every original
  context, substituted pair and recurrence number in positive
  orientation.
* **StripeStore** proves the clipped trajectory repeats at period
  20. sameCore verifies the restriction of 141 rows. clipped extends
  the identity by the established expansion. localTest checks the
  recurrence on the four retained layers and both neighbouring
  layers for a period. Elsewhere it is constant. erasure proves
  equality to the clipped trajectory at every later time for any
  free field with those clipped initial slices at any restart phase,
  including reflection.
* **StripeLoad** checks an alternative material preparation and
  positional drive. smallCheck verifies its early rows, far and
  later give the unchanged exterior and subsequent trajectory.
  independent applies to the initial pair for each fixed orientation.
  passive establishes the physical law and afterLoad transfers any
  realization of the prescribed setup to the ordinary path from
  physical -1 onward.

## Why the finite check extends

Let r(t) be the entire row on the open axis. Define E by reading
from w+20 at w at most -14, from w-20 at w at least 42, and from w
elsewhere. Check

    r(t,-14) = r(t,6)       r(t,-13) = r(t,7)
    r(t,41)  = r(t,21)      r(t,42)  = r(t,22)

on physical times 178 through 237 and the full equalities
r(t+60)=E r(t) on 178 and 179. These are identities of fields,
without a periodic axial boundary condition. At each of the four
sites where a neighbour crosses a seam, the displayed equality
makes reading the neighbouring expanded row the same as reading
the neighbour of the selected original site. The older digit uses
the same selected address. Consequently E commutes with the free
update on these rows. It preserves the seam conditions and the
range bound. Induction from the two overlaps now propagates the
row equalities indefinitely. In the central region E acts as the
identity. Thus checking three consecutive 20-tick visits throughout
a repeated block, plus all earlier designated visits and the older
gate operands, is sufficient.

The same argument applies independently to the mixed four-stripe
transplants from 97,98. exchange.py verifies the seam and full
overlap equalities, all transverse copies, range, endpoint guards
and designated operands for every mixture. For this extension the
finite hypotheses and their application are outside Lean. The
natural-launch proof has the kernel-checked finite premises as
well.

## Discovery, controls and corrections

A one-dimensional search tried resting signed units, then compact
initial profiles on up to six consecutive positions. It preferred
four distinct levels near a constant-context gate or two input
positions with a common child. Lengthening the observation window
exposed the recurring gate. Some apparently quiet early candidates
hit a signed overflow later. A preliminary ranking could assign
a quiet score to a truncated trajectory. The corrected search
required reaching the tested rows. Neither rank nor an extrapolation
from passing a screen supports the claims.

screen.py gives a reduced, deterministic post-discovery test on
480 profiles with one or two nonzero entries from -2,-1,1,2 at
positions 13 through 20. Entries go on the active parity of the
two initial slices. It rejects overflow or boundary activity and
requires the ordinary visits. It then looks for the selected pair
pattern at 43, a four-level site at 46 or a recurrent candidate
at 98 and 118, with nonconstant neighbouring use. These times
were selected after exploration. Offers are hypotheses, without
a general optimality inference. The full checks start afresh
from physical slices.

checks.py steps all 16 transverse rows on the open axis in 12-bit
lanes with blank exterior. Every step asserts both outer planes
are blank. This suffices for extension by 3 on the infinite axis.
The division multiplier is checked on all numerators and a scalar
control tests all six operands including the exterior. The raw
continuation, noise and clock checks and the exchange and traffic
tests share this implementation. Their simulation is distinct
from proof of the signed recurrence in Lean. The long traffic
example initially hit the axial guard with radius 180. Increasing
to 256 covers the old traffic and all asserted endpoints. An
earlier exploratory end-200 scan of unrelated obstacles on a
70-radius axis likewise hit a guard. No empirical score uses a
failed boundary check. A provisional expansion cut at time 158
failed the right seam on load 10. Moving it to 178 and verifying
all four seams over the full block resolved that challenge.

The quotient repeats in the transverse directions. A finite
open-space version through a finite deadline can copy the periodic
initialization and contacts throughout the backward cones of the
specified observations and tests. Each predecessor changes axial
or transverse position by at most one per tick. Charge the resulting
copies, including any diagnostic replacements. A single isolated
set of four contacts in unbounded transverse space lacks this
argument. No finite padding justifies an infinite-time result.
