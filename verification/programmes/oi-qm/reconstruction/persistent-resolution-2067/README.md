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

Run `lean -DwarningAsError=true Cells.lean` with Lean 4.33.0 and its
standard library. The file checks the disjoint integer refinement,
the covered-cell count and the reflection of microcell indices.
The probability law and the physical interpretation are written arguments.

The finite checks will compare the actual cell mixture to independently
computed interval overlaps, test reversal at both levels, and deliberately
expose metadata. Reject exact operational agreement on any unequal
rational probability. Check resource bounds against both saturating and
failing controls. A failed control invalidates any computational verdict.
This is exploratory work, with no special CI launch or acceptance decision.
