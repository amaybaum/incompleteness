# Task 2f: the basic rule forgets
`L2/BasicRuleForgets.lean` (Mathlib only) compiles: rc=0, no `sorry`, standard three axioms. Three failed runs came first. 44.1 s used.

1. `fronts` = Theorem A. Two different axes, contents in any abelian group. Finite supports of width at most W along both axes at two ticks T apart, 2T ≥ 3W: v is zero everywhere. Slightly stronger than asked (T ≥ 3W).

2. `box_independence`, on Z^d: any contents of one box now and any contents of another box T ticks later occur together in one run.

Not in Lean: tori, characters, averages. Paper step from 2: a homomorphism onto the pair of box contents makes them independent under the even count, so correlations of local quantities vanish.
