# L: Lean

**Tasks 1 and 2 are done; task 3 is at the end.** No `sorry`; every main theorem uses only propext, Classical.choice and Quot.sound. 79 s of processor time used for tasks 1 and 2. The Lean files are the proofs; there is no PROOFS.md.

## 1. BasicRuleIndependence.lean (preferred form: product measure and `IndepFun`)
*Proved in Lean, basic rule on Z^d, `ZMod q`, every q >= 1:*
- `theorem1`: Theorem 1, both slices, any shape. It uses `box_independence` from the packet (compiled object, not rebuilt here).
- `theorem1_any_start`: the same between moments t and t+T.
- `corollary1`: mean of a product = product of the means.
- `proposition1`: present values, d >= 1, T >= 1, any finite regions.
- `even_count_invariant`, `even_count_unique`.

*Not formalised:* Corollaries 2 and 3 (weak disturbances, periodic nets), Fourier transforms.

## 2. LinearLawsSlide.lean
*Proved in Lean.* Contents: a finite abelian group. Law: a measurable homomorphism of the states onto themselves that commutes with all shifts.
- `core_finsupp`: the algebraic core as set; additivity wasn't needed.
- `eventually_independent`: no sliding character with window B' => one T0 such that contents of B now and of B'+n after T steps are independent, for all T >= T0 and all n. `eventually_uncorrelated` follows.
- `sliding_dependent`: the converse. `independent_iff_no_slide` joins both for one window.
- `velocities_finite`: on Z^d, finitely many velocities -s/N per window.

## Limits
- Only the even count. Not covered: other starting distributions, three or more moments, windows that grow with time, non-linear laws (the rounded rule).
- T0 exists, but no bound is given.
- The number of velocities is finite for each window. Nothing is proved about all windows together.
- The basic rule isn't formally connected to file 2 as an instance.

## Failed attempts
None mathematical. Compiles that failed on details: two for file 1, one for file 2.


## 3. TwoObservers.lean (Theorem A of S2)
**Done, with constant 7 instead of 6.** No `sorry`, standard axioms only, 59 s for this task.

*Proved in Lean:*
- `relation_splits`: the algebraic core, coefficients in any abelian group.
- `occur_together`: contents possible on U and contents possible on U' can occur together.
- `values_independent`: `IndepFun` under the even count, d >= 2, any two axes including the tick axis (so slabs too), values in any finite abelian group.
- `two_records`: complete records of two regions of width W, offset >= 7W along one of two spatial axes, during any two finite sets of ticks; `ZMod q`, every q >= 1.

**Different proof.** It keeps steps 1 and 2 of S2 and replaces steps 3 and 4 by one path of non-zero places. That path leaves the narrow strip (sheet 3). So K2's repair of step 4 isn't needed here. I didn't check steps 3 and 4 themselves.

**Not covered:** constant 6; infinitely many ticks as one random variable (every finite set of ticks is covered at the same distance); Theorems B and C; three or more observers.

**Failed attempts:** two compiles, details only.

## Task 4: every finite pattern spreads for ever

**Accepted, no sorry, standard axioms only.**

- `SpreadsForever.lean`, `spreads`: S1's Theorem A in full (d >= 2, every q >= 1, any values of finite exponent). For every K, at most K cells in two consecutive slices happens at finitely many ticks only, forwards or backwards.
- `RandomStarts.lean`, `mean_to_zero`: for independent cells with every non-trivial pair character of mean size <= 1 - eta, every non-trivial finite character's mean tends to 0.
- `window_to_even`: then the probability of each content of each finite window tends to its even-count value.

**Different proof** (sheet 4), no function fields. Modulo p, the ticks pt + r and cells pn + s of a solution form a solution. Its fronts give a bounded integer k. Few cells at a late tick T force 2T = k modulo a high power of p. T and T - 1 can't both satisfy this. So S1's steps are not checked here.

**Not covered:** a rate (S1's Theorem A'); one slice alone; uniformity in the window's position; correlated starts; waves at all wave numbers (S1's Corollary 2); d = 1.

**Failed compiles:** one, then two; details only, statements unchanged.
