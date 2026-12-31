# K2 own work, assignment 1 (before opening B)
**1.1** True, but two hidden hypotheses. (i) LIKE cells: with unlike cells 2 configurations suffice (cell A has a constant reading, cell B shows its bit, contact copies A into B:
(0,0) and (1,0) read the same one by one, but differ after the contact). For like cells: if some one-cell reading f isn't constant on 2 configurations, 1 and f span all functions, products span all functions
on the list, LT holds; if all are constant, nothing is ever visible. (ii) What is a "reading of a cell"? If contact with a fresh cell isn't allowed as reading, there is a cheap example: X={0,1,2},
reading 0 vs {1,2}, contact shows 1 vs 2. Then LT fails already for ONE cell with a helper, which has nothing to do with groups. A serious example must fail LT with helper-assisted readings allowed.
**1.2** True. Give cell i the set S_i of all vectors n_v with v_i=1, each mixed one with a sign s of mean n.z; cell i answers with n_(e_i) times all signs. Joint reading of cells I:
signs with v.I=0 cancel, gives exactly N_f. Contact i->j: S_j := S_j sym.diff. S_i, swap (e_i),(e_i+e_j), new sign for the vector that leaves e_i. Other cells' S_k don't change as sets.
Which vector is at v is fixed by the past of the cells in v (tracked backwards v changes only at contacts i->j with v_i=1, and j's past then belongs to i's past). So a history list suffices.
Hypotheses: starts from separate cells; cells that touch may exchange everything; readings final.
**1.3** True only with: cells that look alike alone (also with helpers) are alike in every company. Else the cheap example of 1.1 refutes it: every configuration preparable, LT fails.
With it: point configuration = product of prepared cells; so products span; bilinear product + separating one-cell readings => LT. The second half is immediate. No linked pure states.
**1.4** True. Answer of each cell depends on its own part only, and the part doesn't depend on the choice of the other question: |CHSH|<=2. Real pair (|00>+|11>)/sqrt2, directions in the real plane: 2 sqrt2.
Gap finite, so approximations fail. "Anything" = any world whose joint probabilities are given in a definite order; one part may carry the whole state.
**1.5** Follows. Stronger: a list without signals is false for quantum bits themselves, where LT holds; so it isn't necessary, and by 1.1/1.2 not sufficient.
