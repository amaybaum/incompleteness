# A plainer record principle: "neutral" and "both start states" are conclusions (coordinator)
## Premises
(Q) as in R7 (cell and partner of the same kind; K not a segment).
(CU) a cell in a sharp state is linked to nothing.
(Rec') For every sharp question a there is a **reversible** contact g (one-to-one and onto on the pair's states) that never changes the answer statistics of e_a (for any states of cell and partner), and
 (record) for ONE sharp start state r of the partner, the partner afterwards tells a from a' with certainty;
 (no record) for ONE sharp start state w of the partner, the partner afterwards is the same whether the cell was in a or in a'.
Not assumed: that anything stays unchanged at w; a second recording state r'; roundness; turning; local tomography.
## Theorem R9. (Rec) of R7 follows, up to a fixed symmetry of K. So K is a ball and all turns are finite sequences of such contacts and their inverses.
1. x=a: e_a stays certain, so the cell is in a afterwards; by (CU) g(a⊗y)=a⊗U(y). g^-1 keeps e_a too, so U is onto and one-to-one: a symmetry of K. Likewise g(a'⊗y)=a'⊗U'(y). Put V=U^-1 U', a symmetry of K. Symmetries of K fix c and carry opposites to opposites.
2. (record): U(r) and U'(r) are told apart with certainty by some reading f: f(b)=1, f(b2)=0. f(c)>=1/2 (opposite of b), f(c)<=1/2 (opposite of b2), so f(b')=0. The whole segment from b' to b2 has f=0, so lies in the boundary; K has no segments in its boundary (each boundary point is the only place where its question is certain), so b2=b'. So V r = r', hence V r' = r: **r' records too, with the answers exchanged.**
3. (no record): V w = w, hence V w' = w'. Let z=U(w)=U'(w). The probability of e_z on the partner after g(x⊗w) is affine in x, at most 1, and is 1 at x=a and x=a', so at x=c, an inner point; so it is 1 for all x. So the partner is in z and by (CU) g(x⊗w)=B(x)⊗z. The same for g^-1; so B is a symmetry of K that fixes a and a'. **The contact is neutral at w up to the fixed symmetry B, which can be undone.** Likewise B' at w'.
4. Partner in r: after g the partner answer f=yes means the cell is in a: D_a(x) as in R7. r+r'=w+w'. So B' = E_w' = 2D_a - B. D_a B = D_a (B fixes a, a' and keeps e_a: e_a∘B is 1 at a; and e_a statistics are unchanged by g). So B' B^-1 = 2D_a - 1 = S_a. A half turn, made of g with w' and g^-1 with z. Then R7 steps 3 to 5. QED
Linked cells: same proof with the pair in place of the cell, given (N) "what looks like nothing is nothing"? For hidden numbers: B, B' act on them somehow, D_a kills them (CU). So B' = -B on H, B'B^-1 = -1 on H: **R8 holds without assuming that a linked pair is unchanged at w.**
## So principle 2 reads
"Every sharp question of a cell can be recorded in a like cell by a contact that can be undone and doesn't change the answer. There is a start state of the recording cell for which the record is perfect and one for which none is made."
## To be checked
- Step 3 for a linked pair: g acts on cell 1 and partner; partner in z after g for all x (visible), so cell 1+2 and partner are unlinked (CU with the partner as the sharp cell against the pair 12: needs CU for a sharp cell beside a pair: "linked to nothing").
- Is (no record) needed? For balls with pairs fixed by joint local readings C's Theorem 7 gives it (Fix(V) is one line). For general K: open. V could have no fixed sharp state.
- K1's counterexample (r' off) is irreversible, no conflict.
