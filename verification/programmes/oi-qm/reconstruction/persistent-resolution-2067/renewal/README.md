# Can an observer renew hardware without renewing information?

**WP-2 • [#2076](https://github.com/amaybaum/incompleteness/pull/2076)
• non-blind research draft • WIP / unverified.** Codex is the sole
writer. The [continuation](https://github.com/amaybaum/incompleteness/issues/2067#issuecomment-8141118244)
preserves the separate scope and the [prior evidence](../wp2/README.md).
The starting checkpoint is d074aada056ddd73fc6ea357c03942be197041c5.
The question and decision criteria are recorded on the draft. No
adoption of an assumption, integration or special trial is proposed.

Start with the [scientific assessment](ASSESSMENT.md).
The [review record](REVIEW.md) distinguishes initial arguments,
criticism, corrections, failed tests and residual assumptions.

## Mathematical evidence

* [Encoding](ENCODING.md) treats the countable obstruction, necessary
  atoms in a decoder, a sharp finite error, the exact restricted-menu
  criterion and alternative translated densities.
* [Renewal](RENEWAL.md) proves the adaptive count criteria, quantifies
  the effects of stopping and tests the previous device under resampling.
* [A fixed starting radius](COPIES.md) treats exact, occasional
  and approximate second draws. [Random provisioning](PROVISION.md)
  proves a contrasting construction and a full-line criterion.
* [A sharp bound at a chosen cutoff](CUTOFF.md) treats the
  two-draw question on the bounded domain. It extends the fresh
  reader's result and postdates the reviews.
* [Linear targets](VISIBILITY.md) shows why raw linear data and
  the choice of target matter. [Physical setup](SETUP.md)
  gives a uniform bound from a compact, terminating setup class.

## Replaying the first controls

Use Lean 4.33.0 with its standard library, and Python 3.12. No third-party
packages are needed. Run inside this directory. The summary
below covers all seven Lean modules, 29 dependency reports and
five Python scripts.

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
Lipschitz bounds and all truncated mean bounds. No assumption of convergence
of the hit masses to the gap is needed. The coupling and the
extension to real laws, arbitrary spacings
and actual tests are written arguments.

The first integer controls report 560 midpoint comparisons at sizes 1 through
16 on a grid of step $1/(4M)$, 53,248 setting cases across all nonempty
subsets of the 13-point unit grid, and 3,645 policy cases. The latter
enumerate all $9^3$ ternary decision trees requesting at least one and
at most three draws for each of five separations. A symbol records the
left exclusive strip, common part or right exclusive strip. One of
nine branches stops immediately or selects one of eight possible next
rules. A negative control rejects averaging over the wrong count law.
The scripts are local controls. Ordinary GitHub CI does not run them.

## The microscopic tests

* [Causal access to a retained quantity](CONE.md) gives the
  unedited ensemble, fixed-radius theorem, growing-radius attack
  and a distinction between a steeper slope and a second draw.
* [Native update](NATIVE.md) derives the readout coordinates,
  finite-edit preparation laws, random quotas and examples of
  unrestricted access.
* [Unknown handoff time](HANDOFF.md) tests full-state protection
  by recovering a countable list of possible past values.
* [Loading and release](LOADING.md) distinguishes the native
  law from an extension with irreversible control.
* [Return paths](RETURNS.md) prices repeated echoes, distinguishes
  them from independent exposure, and tests reciprocal, irreversible
  and nonlinear laws.

## Replaying the microscopic controls

Use the same environment. No network or generated files are required.

~~~sh
lean -j1 -M2000 -DwarningAsError=true Recovery.lean
lean -j1 -M2000 -DwarningAsError=true Wave.lean
lean -j1 -M2000 -DwarningAsError=true Cone.lean
python3 -I -B wave.py
python3 -I -B cone.py
~~~

The twelve additional reports use subsets of the same axioms.
Recovery checks finite scores, a countable cover and cancellation
of a known inverse. Wave checks the leading path, parity, the
cubic neighborhood and odd-time invariance. Cone checks linearity
of the binary tick, the outgoing profile, invisibility and preservation
for paired interventions on a growing half-space. The probability
laws, prices, choice of target, installation conditions and readout
are paper steps. No Lean claim covers the existence of a physical
observer.

* `wave.py` compares staggered activation against a closed polynomial
  formula on 2,318 initial basis bits through tick 9. It tests 3,400
  site-times, three power-of-two shell identities, 30,720 quota
  instances, 60 TV comparisons and 61,440 loader terms on the
  specified finite projections. These tests use two backgrounds
  outside the varied ray and include an aggregated prefix tail.
* `cone.py` uses ordinary synchronous propagation through tick 8.
  It computes the joint law of seven selected bits by convolving
  1,666 independent initial coordinates. All 128 outcomes occur
  equally often. On the discrete conditional problem it checks
  144 comparisons over nine settings and four prefix sizes and
  48 instances of the remote reset test. A further nonlinear
  intervention schedule compares eight coupled profiles over 4,953
  site-times on one patterned background. The finite grid conditions
  discrete variables directly. Passage to real labels is analytic.

## Replaying the final extensions

~~~sh
lean -j1 -M2000 -DwarningAsError=true Visibility.lean
lean -j1 -M2000 -DwarningAsError=true Tiling.lean
python3 -I -B copies.py
python3 -I -B cutoff.py
~~~

The eleven further reports use subsets of the same axioms. Visibility
checks translation between fibers, disjointness and finite chains
under the XOR hypotheses. Tiling checks exact integer coverage,
the set of distinct powers in the partition, uniqueness of the
shifted minimum, three rational inequalities conditional on
the indicated mass or error comparisons, the squared bound
from trimmed budgets, and a completed square for end cells.
The last two components come after the fresh reading.
They do not formalize
Haar conditioning, kernel disintegration, phase integrals or
the statistical constructions.

The script `copies.py` tests 5 pairs of exact shifted mixtures at
$1/h=2,4,8,16,32$, the corresponding 10,912 triangles in the
phase integration, 38,812 ordered grid tuples of lengths two
and three, and 252 digit weights for the continuous formula by
rational polynomial integration. For the grid experiment the
all-equal tuple requires an extra units bit. Its probability for
two draws is $1/W$ on a grid of size $W$. This atom vanishes
in the continuous model. The script tests the discrete partition
and finite integral calculations, leaving the channel proofs to
the paper.

The final check `cutoff.py` sums the contribution of each early
and late placement by cell, integrates endpoint changes over the
opposite half and directly sums both clipped distributions. It
uses rational arithmetic at two values of the affine parameter
and two points on each fractional half. Through cutoff 7 there
are 86,360 placement contributions, 1,976 central density checks,
455 boundary and capacity checks and 7 stationary identities.
The code also compares both coefficients of the radical at the
stationary point. These are bounded checks. The extension to all
cutoffs, disintegration, atom placement, quantile coupling and
construction of a positive residual channel are written arguments.
All five scripts fail closed on their stated checks.
