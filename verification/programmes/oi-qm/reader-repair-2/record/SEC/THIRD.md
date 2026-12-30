# Third task: what can be said for any T and any surroundings
Lemma 0 (proof). A flip of an older cell at tick t equals a flip of the same cell at t+1, when it is just written: in that step its neighbours aren't rewritten and its old value enters only itself. So the fault list covers a flip of every box cell, just written or older, at every tick 0..T-2.
**(a) Two values.**
1. Proof, any T >= 2, points 1 and 2 only: A and B differ in at least 3 cells. With one or two differing cells a flip in A's run and a flip (or none) in B's run give the same state, which would have to end as A and as B. So 1x1x1 and 2x1x1 are impossible. One known state has no such bound. Against l flips at once: 2l+1 cells. The bound is reached: 3x1x1 with all three cells different. Small check: 1x1x1 T4 impossible, proof files accepted.
2. Refuted by a design, T4: "the cells next to the store are normal again at the end of round 2" is possible for two values with points 1 to 4: 3x1x1 o1 with inversion twist (3x1x1_T4_o1_e_r1_sh1_twI.json). So distance 1 has no general obstruction.
3. Small check, T4 o0, point 4, any surroundings (no crystal), proof files accepted: that demand is impossible for 2x2x1 with F+C2 twist and with MM, and for 2x2x2 with C2x+C2 twist. For 2x2x1 it is so even without exchanges. For one known state it is possible (2x2x1 MM, FF). I have no short reason.
4. Proof: B is a bounded change of A that returns for ever. A medium in which every bounded change of A spreads without limit can hold one state, never two.
**(b) Damage.**
5. Proof: the rule is reversible, so flips of different box cells at one tick (0..T-2) give different states for ever. When the box is right again, these |box| patterns and the undamaged one all differ outside: together they touch at least log2(|box|+1) cells (3 for 2x2x1, 4 for 2x2x2), each single one at least 1.
6. Proof: if a flip never recurs, the states after 0..K rounds are all different, so by round K the damage has touched at least log2(K+2) cells.
**(c) No medium that returns exactly is ever repaired as a whole.**
7. Proof: one round is a one-to-one map and the undamaged state is its fixed point. A damaged state never becomes the undamaged one.
8. Proof: if the damage stayed in a bounded region for ever, only finitely many states would be possible, and a one-to-one map on them comes back to its start: the original flip would return, again and again. So a store right at every later round end needs damage that reaches arbitrarily far. "Stays harmlessly put" is impossible, and so is "for ever" on any finite torus.
9. Not decided: whether damage moves away or also fills the space behind it. Guess: a medium with free paths for moving damage is needed, and a dense crystal of stores is a bad one.
