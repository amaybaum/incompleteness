# K1, tenth round: the compactness theorem
**Verdict.** The theorem for ε-worlds is right after small repairs. The new step 5 is right. The last paragraph ("Stronger …") should go. On paper only.

## The limit world
- **Products: right.** Adding a group is one step, so x⊗y depends only on the classes, bilinearly.
- **Conditional states: right, if kept unnormalised.** A result whose chance tends to 0 gives 0.
- **Laws, undoing, relabelling: right.** A law before N steps makes N+1 steps, so laws act on classes.
- **Groups** may have infinitely many numbers. Harmless: steps 9 to 11 are algebra.
- **Cell: at most M numbers.** *Add:* what fresh cells help to show about a cell counts as a reading of it. Otherwise equal readings needn't mean equal states.
- **(1): right, for this reason.** If the cell doesn't flatten, boundary points of the limit are limits of boundary points, and the common δ applies. If it flattens, every point is such a limit, hence extreme. Then the cell is one point, against (2).
- **(4): right.** *Add:* chains with steps →0 fill, in the limit, a compact connected set containing 1 and V.
- **Limits of laws: right.** The slow choice j(i) fixes what the law does to *cells*.

## New step 5
Right. K=C₁⁻¹C has relative turn 1. So every sharp state is quiet for K, and the four-point argument of step 3 gives one B₀. Hence H_C and H_{C₁} are conjugate. If X_j→X, pick a subsequence whose B_j, B_j′ converge. The limit law has turn X, so the classes agree from some j on. G/G₀ is finite, the torus is connected, and the class at 1 is trivial.
The end of the proof is right too.

## Changes to the statement
1. **"Angle θ"** has no meaning before K is a ball. Say: some reading tells w from a, and some reading w from a′, by at least θ.
2. **δ:** take it increasing, with δ(0)=0. For quantum bits δ(t) must be of order √t.
3. **(3), (4):** say that every contact of the chain is undoable and acts in company, up to ε.

## Finite worlds
- **At most S corners: right.** ε also depends on δ and θ. M isn't needed, as m≤S−1.
- **"Stronger": drop it.** Exact (1) makes every boundary state extreme. A body with finitely many corners is then a segment, so (5) has no third state w. Such worlds don't exist, whatever the steps. If (1) is meant for corners only, step 1 fails and the proof doesn't apply.
- **Instead, with a number.** Let x, y lie in one flat piece of K. Exchange the cell in ½(x⊗a+y⊗a′) for a fresh one in ½(x+y). A reading f together with e shows a change of at least ¼·|f(x)−f(y)|·(1−2ε). So **on a flat piece of an ε-world, chances differ by at most 4ε/(1−2ε).**

## Shortest honest wording
> *For cells with at most M numbers: let the five conditions hold up to a small enough error, for procedures of bounded length, with a common rule for "nearly complete, so nearly without memory" and a quiet start clearly different from a and a′. Then the tables of n cells are close to those of n quantum bits. How small the error must be isn't known; it may depend on n.*

## Strongest objections
- No size for ε; M, δ and θ are put in.
- "All states" and "all procedures up to 1/ε steps" can't be tested one by one.
- My attempts to break it (flat cells, tiny chances, growing groups, chains) failed.
