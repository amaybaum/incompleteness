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
