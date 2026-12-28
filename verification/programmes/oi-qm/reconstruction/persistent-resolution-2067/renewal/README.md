# Can an observer renew hardware without renewing information?

**WP-2 • [#2076](https://github.com/amaybaum/incompleteness/pull/2076)
• non-blind research draft • WIP / unverified.** Codex is the sole
writer. The [continuation](https://github.com/amaybaum/incompleteness/issues/2067#issuecomment-8141118244)
preserves the separate scope and the [prior evidence](../wp2/README.md).
The starting checkpoint is d074aada056ddd73fc6ea357c03942be197041c5.
The question and decision criteria are recorded on the draft. No
adoption of an assumption, integration or special trial is proposed.

## Mathematical evidence

* [Encoding](ENCODING.md) treats the countable obstruction, necessary
  atoms in a decoder, a sharp finite error, the exact restricted-menu
  criterion and alternative translated densities.
* [Renewal](RENEWAL.md) proves the adaptive count criteria, quantifies
  the effects of stopping and tests the previous device under resampling.

## Replaying the first controls

Use Lean 4.33.0 with its standard library, and Python 3.12. No third-party
packages are needed. Run inside this directory.

~~~sh
lean -j1 -M2000 -DwarningAsError=true Encoding.lean
lean -j1 -M2000 -DwarningAsError=true Samples.lean
python3 -I -B check.py
~~~

The six dependency reports use subsets of propext, Classical.choice
and Quot.sound. Encoding proves a rational strip-array obstruction.
A grid row carries mass one in scaled units. A common finite truncation
must capture at least three quarters of each row, each label pays at
most once, and its payment is bounded by one and by the grid size
times its envelope. A summable envelope admits a tail below one
quarter. These hypotheses contradict grids of all sizes. The exclusive
payment calculation from the cross-product zeros is separate.
The proof passing from probability laws to arrays and the extensions
to real probabilities, closures and general densities are written.

Samples proves equivalence of uniform tail decay and vanishing gap for
rational arrays on the reciprocal integer mesh under the stated
predictable-hit inequalities. It also proves equivalence of all common
Lipschitz bounds and all truncated mean bounds. The hit supremum is an
input. The coupling and the extension to real laws, arbitrary spacings
and actual tests are written arguments.

The integer controls report 560 midpoint comparisons at sizes 1 through
16 on a grid of step $1/(4M)$, 53,248 setting cases across all nonempty
subsets of the 13-point unit grid, and 3,645 policy cases. The latter
enumerate all $9^3$ ternary decision trees requesting at least one and
at most three draws for each of five separations. A symbol records the
left exclusive strip, common part or right exclusive strip. One of
nine branches stops immediately or selects one of eight possible next
rules. A negative control rejects averaging over the wrong count law.
The scripts are local controls. Ordinary GitHub CI does not run them.
