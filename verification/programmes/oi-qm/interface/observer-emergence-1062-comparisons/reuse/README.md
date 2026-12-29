# Reuse of the physical selector

Run `sh replay.sh` with Python 3.10+, GNU g++ with C++17, diff and sha256sum.
No network, data download, random seed, SAT solver or project checkout is needed.
Keep assertions enabled. The scripts use a temporary directory for build products.

- selector.py contains the prior physical rule and one-shot tests from the
  selector study, PR 2098 at 0d2aee46572dcd404a726de9c70fb99740f63c25.
- check.py reproduces the history counts, the complete state closures, the
  constructions, independent message choices and negative controls.
- closure.cpp independently recomputes both finite closures by enumerating
  every outside mask. An independent routine in Python uses only unions of
  witness diagonals. The counts agree. Neither is a Lean proof.
- check.txt, closure.txt and baseline.txt are expected output, verified by diff.
  All programs and expected outputs are listed in SHA256SUMS.

## Rule, ports and timings

The infinite exterior is blank. In each 4 by 4 slice, bit 4y+z denotes a
filled site. A unit cube fires if either parity class of vertices is full.
A vertex takes the parity of incident firing cubes. A blank plane stays blank
under that rule. The central firing is tested on the state at tick t, before
that firing changes vertices on the update to t+1. Every test uses the same
cube with lowest corner (0,1,1). Mirroring reverses x and y.

The four central slices at x = -1,0,1,2 begin at 6FF6 1FF8 8FF1 6FF6.
They are always updated by the rule. Only the sources outside them may be
written. In the six-slice experiment, two additional slices at -2 and 3
evolve freely during all messages. The source writes the two outer masks
at -3 and 4 before each step. The packet experiment loads four input
slices per arm, just once per message, at -5 through -2 and 3 through 6.
No input is read by the supplying source. Source resetting and timing
are external resources, including replacement of residual packet material.

A decision slot carries one bit. It can be chosen after the preceding
cycle. The positive protocols use duplicate copies on the two arms.
The tests with conflicting copies evaluate a stricter requirement.
The old selector's ability to reject a marked bad arm is not preserved.

## Why the results extend beyond the displayed histories

A central blank plane is absorbing. The finite closure starts at tick 1
and explores every possible pair of later input masks, pruning a branch
once a central slice is blank. Every nonfiring state has a nonfiring next
state. For the original one-fault case at least one central slice becomes
blank on that next step. For the mirrored check perturbation experiment
the same nonfiring property is enough. The two enumerations differ in
their admissible starts and later controls, not just their state counts.

In each positive construction both equal-arm inputs return all protected
slices to precisely the same ready state, making repetition a direct
induction. There is no claim that the outgoing residue is also restored,
that packets can be concatenated in an autonomous unbounded stream, or
that a future message can be chosen on one arm regardless of the other.

The witnesses were found by state graph search and finite constraint solving.
All scientific conclusions here follow from the displayed masks, finite
enumerations and reductions. No failed search or solver timeout is treated
as evidence of impossibility. The two checks were developed in this study.
