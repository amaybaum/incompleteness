# F2 · What survives when both families touching the fresh pair are removed?

**Goal link (§A.47).** Can a perfect earlier record coexist with every conflict requirement away from the fresh pair? Yes, on one additive lift for the whole separated experiment.

Start with full R. Delete **A**, the opposite Alice answers between $(\ast,j)$ and $(\ast,\ast)$ with $j$ old, and **B**, the opposite Bob answers between $(t,\ast)$ and $(\ast,\ast)$ with $t$ old. Remove both orientations, all other answers and both guesses. Keep H, all other cross-context conflicts and all calibrated laws. The exhibited model is [the accepted H construction](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E2.md#L50). The new test is whether it satisfies *all* those remaining products on that same lift.

## One set of coordinates

In count units let $i=0,1$ denote the increasing members of $J_g$ and $i=2$ the residual. Total vector $q=\sum_i F_i$ with orthogonal squared lengths $8,8,4$. For each wing $w$ alone split $F_i$ into $E_i^w$ and $F_i-E_i^w$, exactly [E2's word and piece](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E2.lean#L29) divided by 20. The integer inner product is 400 times a count, hence 16000 times a probability joint with the guess. Index 0 means guess 3 or wing Alice, index 1 means guess 1 or wing Bob.

[Drop.diagonal](Reduction.lean) derives orthogonality and both squared lengths of the six pieces for fixed $w$ from the imported mixed Gram identities. A positive piece has count 6 on each active word and 1 on the residual if guess and wing indices coincide, otherwise 2 and 3. The negative piece has the complementary count. Drop.old shows the two groupings agree exactly when the fresh sign is ignored. Drop.shared_conflict proves zero product for arbitrary groups disagreeing on one shared Boolean test, even for different remote tests and answers. The following dictionary instantiates that lemma.

* Old Alice at $t$ tests membership of the label in $J_t$. Old Bob at $j$ tests equality to $j$. Both tests return false on the residual.
* A fresh question on $w$ reads the sign of its piece. To apply the lemma put the shared test first, even when it belongs to Bob.
* In a pair of old questions use either refinement. With exactly one fresh question use its wing. For each retained comparison the two cells can always be read in **the same** refinement.

| Shared test | Distinct remote tests | Refinement for both cells |
|---|---|---|
| Old Alice | Old / old | Either |
| Old Alice | Old / fresh | Bob |
| Old Bob | Old / old | Either |
| Old Bob | Old / fresh | Alice |
| Fresh Alice | Old / old | Alice |
| Fresh Bob | Old / old | Bob |

This exhausts the six retained families, in either direction. Within a context the same argument applies on the differing test, except at the fresh pair. No comparison of an Alice piece to an unrelated Bob piece has been assumed zero.

## Fresh pair, additive extension and score

The positive sums $P=\sum_i E_i^{A}$ and $Q=\sum_i E_i^{B}$ have squared lengths $(13,7)$ for guess 3 and $(7,13)$ for guess 1. Each overlaps $q$ by its squared length, and $\langle P,Q\rangle=7$ by the imported newPair. Put $M=Q$ in guess 3 and $M=P$ in guess 1. Take $M,P-M,Q-M,q-P-Q+M$ in positive-first row order. One difference vanishes. The remaining three vectors are successive increments along the chain $0,M,P+Q-M,q$. Each earlier vertex has inner product with each later vertex equal to its own squared length. Thus the increments are orthogonal and the two tables have counts $(7,6,0,7)$ and $(7,0,6,7)$.

The two margins therefore match the mixed groups as vectors. Use [the signed extension](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E2.md#L78) once per guess. Put each joint positive vector on its two-positive atom. On each one-positive atom put its marginal less all incident joint positives. Assign the remaining total to the all-negative atom, zero elsewhere. This gives every measured cell by summation and subtraction. Divide by $\sqrt{40}$ and use orthogonal guess sectors. The Gram matrix is positive semidefinite. The atoms carry no classical probability requirement.

The old positive counts sum over guesses to 16, 8 and $8\mathbf1_{j\in J_t}$. For fresh Alice with old Bob the positive joint count is 6 or 2 according to which guess contains $j$. For old Alice with fresh Bob it is $2|J_t\cap J_3|+6|J_t\cap J_1|$. The fresh positive margins sum to 20 each. Together with the fresh pair this is [the entire calibration](https://github.com/amaybaum/incompleteness/blob/f8c0f1878b801ba98383772cf04e1cd6b348c6ba/verification/programmes/oi-qm/reconstruction/history-boundaries-914/E2.md#L27). Each correct numerator is $16/40$, so $G=1$.

**Why the omitted products matter to this lift.** Drop.missing finds $-320/16000=-1/50$ at the registered A pair in guess 3. It gives the same value at the B comparison of $(B,Y=-1\mid 2,\ast)$ with $(X=+1,Y=+1\mid\ast,\ast)$ in guess 1. There $J_2$ singles out the first active word 2. These overlaps reject this lift under either restored family. A different lift requires a separate argument. The classification here concerns joint deletion alone.

The grouping, integer overlaps and inherited E2 identities are checked. The matching of tests to settings, common extension, normalization and resulting perfect model above are analytical. Neither the sign pieces nor the count weights have a native source in this comparison.
