# R11: BasicRuleForgets.lean

**Verdict: faithful, not vacuous.** Basic rule, factor 1, any q, d ≥ 2. Read, not recompiled. T is ticks between the boxes, W their width along the same two axes, needing T ≥ 3W/2 (paper: 3W). Boxes lie anywhere.

**Averages: the argument is right.** The later box depends on finitely many starting cells. So start ↦ (box now, box later) is a homomorphism of finite groups, onto by `box_independence`. Equal fibres give exact independence. After removing means, every term of a plane-wave correlation vanishes, at every wavelength.

**Sentence:** "On the infinite net with d ≥ 2, if all starts count equally, the contents (both slices) of two finite boxes at most W cells wide along the same two axes are exactly independent under OI's basic rule once T ≥ 3W/2 ticks separate them, wherever they lie."

**Lean:** `fronts`, `box_independence` (every pair occurs). **Paper:** independence, zero correlations (finite sums, or per cell).

**Not covered:** d = 1, tori, special starts, growing windows, products of distant cells, the rounded and wave rules.
