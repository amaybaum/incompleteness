# Plan: can waves, error containment and information live in one world?

**Research only.** No manuscript, premise or status is changed, and A1 stays retired. The rule is the rounded rule on Z³, unchanged, with q values per cell:
`X(t+1,r) = (R(sum of the six neighbours of X(t)) − X(t−1,r)) mod q`, `R(m) = floor((m+1)/3)`.

This round starts from #2140, which found a striped background at q = 2 that carries signals and recovers from every single error, but not from all groups of errors.

## Three investigations
1. **Waves and containment.** Can isotropic waves and contained errors exist together at one fixed number of cell values?
2. **Interacting errors.** Can the dynamics itself prevent growth, or make every collision harmless?
3. **Information.** Can observation and memory stay reliable under disturbances, also beside useful signals? A restored background need not restore the information it carried.

## Rules of work
- Keep apart: prepared and dynamically maintained conditions; local recovery and preservation of information; finite computation and general results; sufficient constructions and necessary conditions.
- Results that give necessary conditions or decisive counterexamples come first.
- Three investigators work independently. One opponent for each then tries to break or narrow the claims.
- For information the final assessment includes: whether prepared redundancy is necessary or only sufficient, the cost of the fresh signals a repair needs, and the weakness of the voting mechanism.
- "Stable" always names the class of errors, the region and the time.
- Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading] interpretation.
