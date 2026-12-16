# What the certificate checks

[RecordUse.lean](RecordUse.lean) uses only `Std`. Run from this directory with [the pinned Lean toolchain](../../../../lean-mathlib/lean-toolchain) (Lean 4.33.0).

```sh
lean RecordUse.lean
```

Expect exit 0, no warnings or errors, and four axiom reports. Each lists only `propext`, `Classical.choice` and `Quot.sound`. No Lake build, Mathlib, external solver or generated input is needed.

## Interpretation

In namespace `RecordUse.Service`, one rule picks a Boolean command per view. Each arm has its own view and complete trace for each command. `Works` requires availability and success on every arm, every directed contrast, and **one decoder** for all designated samples. Independent readers can use different tags. Two readings by the same unclocked reader must share a tag. Include failure in the trace and require all promised samples and deliveries in the success checks. An omitted obligation receives no test.

* `avoids_of_works` and `works_of_avoids` reduce this contract to exclusions witnessed by failed arms, failed contrasts or collisions. The reverse direction fills unobserved decoder entries using a nonempty label type.
* `closed_of_works` and `works_of_closed` connect the rule to paths. Selecting a command forces every command reachable from it. In particular `blocks` excludes jointly selecting x and y if x forces the opposite of y.
* `necessary` excludes mutual forcing between opposite commands. For the converse `sufficient` needs a list covering the decision views and a nonempty label type. `grow`, `complete` and `extend` build a consistent closed selection, including any compatible preassignments. Starts, traces and samples need no enumeration. With infinite supports this does not decide which edges exist.
* `pair_necessary` and `pair_sufficient` test a **single extra separation** from the paths for the original service. The converse requires that service to be feasible. For each separating pair of choices x and y, check the three potential paths from x to its opposite, y to its opposite, and x to the opposite of y. Reverse complementation covers the fourth. If any separating choice pair avoids all three, a common rule preserves this distinction. Different pairs may require different rules.

The decoder step uses [MeasRec.holdsRecord_iff_pairs](../meas-rec-914-20261206/lean/MeasRec.lean#L43-L56) mathematically with sample indices as states, full support, time zero, identity evolution, the realized observations and desired labels. Its argument is checked directly here. The earlier module imports dependencies unavailable in this standalone toolchain. No proof assumes an imported record theorem. The physical content of a trace, the admissibility of the intervention and the implementation of a policy and decoder require separate checks.

## Author invocation record

Two invocations of the command above used the pinned binary directly, with a 20 s timeout each. Elapsed times include failures and round up to milliseconds.

| Version | Exit | Seconds | Diagnostics |
|---|---:|---:|---|
| Working draft | 1 | 0.987 | Unavailable default-value name and unresolved endpoints in path reversal. Error recovery reported an extra axiom. No certification. |
| Corrected module | 0 | 0.685 | Explicit choice and typed edge reversal. All four reports as above. |

Author total 1.672 s of 160 s. Independent review has a separate 80 s limit.
