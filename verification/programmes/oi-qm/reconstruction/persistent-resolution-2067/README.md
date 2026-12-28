# Persistent resolution and signal control

**WIP / unverified. Separate non-blind investigation under #2067.**
The [owner instruction](https://github.com/amaybaum/incompleteness/issues/2067#issuecomment-8130621974)
names Codex as writer. It leaves the existing blind exercise untouched.
This writer has seen prior candidate reasoning. This work cannot serve as
an independent first attempt for that exercise.

**Goal link.** Can one finite-alphabet interface admit finite preparation
against a common background, repeatable shifts, a reversible signal control
and detection of large separations? Determine which resources are supplied
by an external controller and which could be produced inside the model.
No adoption of a premise or change to the manuscripts is proposed.

## WP-2 recording and recovery

[Where a recorded distinction can return](recording/README.md) compares
a snapshot, its continued physical evolution and a receiver formed
earlier. It includes calibrated separability tests and their limitations.

## WP-2 microscopic continuation

[Renewing hardware and access to a setting](renewal/README.md) studies
initial preparation laws, repeated sampling and physical limits on
replacing an apparatus in the same non-blind workstream.

## WP-2 continuation

[Records available to an embedded observer](wp2/README.md) tests
statistical sufficiency, noisy timing, physical transmission and
renewal under the separate continuation of this non-blind draft.

## What can be built

| Physical supply of a reference | Result |
|---|---|
| Continuing access to digits of a setting | All real shifts in one restricted measurement interface. Each call finishes almost surely. The actuator is supplied. |
| Finite signed dyadic command | Exact reversible updates of the complete stored variables. The command length has no common bound. |
| Fresh independent record per call, each made by finitely many changes to one common background | The full real group is impossible in this model of programming. Distinct exact shifts require mutually singular program laws. |
| Fixed additive pulses after a common update on a finite-exponent field | Even two distinct shifts cannot both yield the full preparation laws for every real label. |

[The model and counterexamples](MODEL.md) specify the operations, cost,
dense subgroup, approximate affine bound and irreversible clipping.
[The reference obstruction](REFERENCES.md) gives the quantitative proof
and tests the fixed-pulse mechanism on the lattice. The source of
continuously variable controls and the physical isolation of the
readout remain open. The examples supply signal coordinates and do
not reconstruct them from OI or establish quantum mechanics.

## Follow-up on terminating preparation

The [prefix proof and clock obstruction](PREFIX.md) give a sharp
alternative to supplying real shift commands. With exact repeatable
dyadic shifts, the stopping tail at one anchor bounds every test on
every sufficiently close pair. For the unit-interval calibration the
minimum mean number of fractional setting digits is two. A publicly
visible preparation deadline can invalidate the shift assumption.
With just one comparison deadline, the [optimal shift error](PREFIX.md#exact-price-of-exposing-just-one-deadline)
is zero for grid-aligned shifts. For every other dyadic shift, the
worst-case error equals the grid spacing in units of the sample width.

The [controller construction](CONTROLLER.md) enumerates and renews
finite commands using internal counters. It distinguishes a clean
handoff from the retention of a past comparison. One retained timing
bit enables a reversible nonlinear transformation. The
[completion proof](COMPLETION.md) gives the hypotheses under which
the exact dyadic controls instead extend to affine isometries of a
common real inner product in finite dimension. The processor, its
preparation interface and isolation from the preparation clock remain
physical inputs. None is derived from a specific OI update here.

## First construction

A cell consists of an integer $k$ and a nonnegative depth $m$. It stands for uniform measure on
the half-open interval $[k2^{-m},(k+1)2^{-m})$. A record is observed only
through that measure. Give the controller a target interval $[L,L+d)$
with dyadic length $d=2^{-m}$. Supply successive binary digits of $L/d$
after its integer part, using floor also for negative numbers. Put
$s_j=d2^{-j}$ and $b_j=s_j\lfloor L/s_j\rfloor$.

The interval $C_j=[b_j+s_j,b_j+d)$ is inside the target. It is empty
at depth zero. Each additional digit adds exactly one grid cell of
length $s_j$, on the left for a zero and on the right for a one.
The missing mass fraction after depth $j$ is $2^{-j}$.
Consequently, selecting the first head of a fair coin sequence, at
index $j\ge1$, and returning just the new cell produces the desired
uniform measure when averaged over the returned cells. The expected count of
additional digits is two. No zero-probability endpoint test is required.

Preparation uses $d=1$ and $L=x-1/2$. A shift by $a$ reruns the same
procedure on the translated current cell. Reflection of cell $k$ at
fixed depth gives cell $-k-1$. The decoder is a restriction on access.
It is essential to distinguish equality of future readings from equality
of the laws of stored records. In particular, access to the depth distinguishes a shift and
its inverse from leaving the record alone.

## Verification scope

Run these checks in this directory with the Lean 4.33.0 standard library
and a modern JavaScript runtime. No additional packages are needed.

~~~sh
lean -DwarningAsError=true -j1 -M2000 Cells.lean
lean -DwarningAsError=true -j1 -M2000 Counts.lean
lean -DwarningAsError=true -j1 -M2000 Pulses.lean
lean -DwarningAsError=true -j1 -M2000 Prefix.lean
node verify.mjs
node prefix.mjs
~~~

The thirteen expected axiom reports use only subsets of propext,
Classical.choice and Quot.sound. Cells checks the disjoint integer
refinement, the covered-cell count and the reflection of microcell indices.
Counts concerns the two-count identity, moment and rational score
inequality. Pulses concerns the periodic obstruction and binary offset.
Prefix proves replay, coupling and a count bound on finite tape
ensembles, an integer placement lemma, the finite cost sum and the
step-function lemma for visible deadlines. It takes the refined
continuity bound as input to that last lemma.
The probability laws, embedding assumptions, continuous limits and
interpretation are written arguments.

**Original author replay.** The first three modules and verify.mjs
passed with Lean 4.33.0 and Node 24.22.3 after fetching the published
sources. The eight reports met the axiom restriction above.
The script rejects any failed control before printing the result. Its
expected counts are 3,136 truncated refinements, 1,216 three-operation
compositions, 943 oriented shift cases, 20 ordered program comparisons
and 336 rounding cases. It checks all density jumps for each composition,
including the infinite aligned tail as a single interval. It tests the
stored depth separately without that collapse. It enumerates ordered
erasure observations before comparing to the count formula. Both equal
and disjoint program laws are controls. All comparisons use small
integers, exactly representable dyadic numbers or BigInt.
The finite examples cannot establish the unbounded statements.

**Follow-up checks.** Prefix passed Lean 4.33.0 with five axiom reports.
The prefix.mjs controls passed under Node 24.22.3. They throw before
reporting on any mismatch. On grids of depths zero
through seven they compare 21,845 setting and threshold pairs and
1,793 tail counts for each reader. A separate grid tests 2,176 TV
comparisons, 2,048 flag decodings and nonlinear inverses, and 32
incorrect decodings out of 64 after the quarter turn with the old flag.
Tests of the one-flag bound use 124 aligned and 516 unaligned cases.
There are 5,280 checks of a forward word, a threshold and exact renewal
on the stored triple. These examples check the data operations. They
do not simulate the autonomous head or clock dynamics.

These are author checks. Independent review, physical sourcing and
empirical confirmation are outstanding. Routine repository CI does
not run these files directly. This is exploratory work with
no special CI launch or acceptance decision.
