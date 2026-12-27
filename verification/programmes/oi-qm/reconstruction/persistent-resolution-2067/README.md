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

## First construction

A cell is an integer k and a depth m. It stands for uniform measure on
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
uniform measure on averaging the cell decoder. The expected count of
additional digits is two. No zero-probability endpoint test is required.

Preparation uses $d=1$ and $L=x-1/2$. A shift by $a$ reruns the same
procedure on the translated current cell. Reflection of cell $k$ at
fixed depth gives cell $-k-1$. The decoder is a restriction on access.
It is essential to distinguish equality of future readings from equality
of the laws of stored records. The precision of the input source, the
treatment of timing and the action of repeated controls require separate
checks.

## Verification scope

Run these checks in this directory with the Lean 4.33.0 standard library
and a modern JavaScript runtime. No additional packages are needed.

~~~sh
lean -DwarningAsError=true -j1 -M2000 Cells.lean
lean -DwarningAsError=true -j1 -M2000 Counts.lean
lean -DwarningAsError=true -j1 -M2000 Pulses.lean
node verify.mjs
~~~

The eight expected axiom reports use only subsets of propext,
Classical.choice and Quot.sound. Cells checks the disjoint integer
refinement, the covered-cell count and the reflection of microcell indices.
Counts concerns the two-count identity, moment and rational score
inequality. Pulses concerns the periodic obstruction and binary offset.
The probability laws, embedding assumptions, continuous limits and
interpretation are written arguments.

**Replay status.** The opening Cells file passed a local kernel check.
The Counts and Pulses proofs passed during development, but the executor
disconnected before publication. Those two sources were recovered from
the session. Treat them as awaiting replay at the published revision.
The repository's routine CI does not run these files directly.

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

These are author checks. Independent review, physical sourcing and
empirical confirmation are outstanding. This is exploratory work with
no special CI launch or acceptance decision.
