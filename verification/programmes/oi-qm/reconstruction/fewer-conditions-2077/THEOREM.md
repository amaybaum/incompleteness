# The six-principle theorem: one proof from start to end

This page puts the pieces of round 2 together. It is the proof on paper. **What it says about states and probabilities is also proved in Lean as a whole, without any published theorem as an input** (`LEAN.md` gives the statement, the hypotheses and the differences). What it says about laws is on paper only.

The marks below belong to the proof on paper. Steps marked **[Lean]** have their algebraic core in the small Lean files of this directory. Those files work with rational numbers and take the facts found on paper in the same step as hypotheses. Steps marked **[published]** quote a theorem from the literature. The Lean proof of the whole takes another way there.

## Frame

- Finitely many numbers fix a state. States of a system form a closed bounded convex body. Probabilities are affine in the state. Laws are affine maps of the states of the whole system: they respect mixtures.
- All cells are of one kind, with body K. Independent preparation gives product states. If two systems of any number of cells are prepared independently, the joint state is affine in each of the two. Given a possible result on some cells, the other cells are again in one of their states. Fresh cells are always available and can be brought into contact with any cell.
- Cells can be read jointly. What is done to some cells doesn't change the statistics of the others.
- All laws are made of one-cell laws and contacts of two cells. Laws can be composed, and limits of laws are laws. All states come from products of sharp cells by laws and mixing. Contacts as in principle 2 link all cells of the system, directly or through others.

## Principles

1. **Exact questions.** K is neither a point nor a segment. Every boundary state a ("sharp state") is the only state in which a certain question says "yes" with certainty. There is exactly one state a′, also sharp, in which it says "no" with certainty. The even mixture of a and a′ is the same state c for all a. Write e_a(x) for the probability of "yes".
2. **Records.** For every sharp a there is a contact g of the cell with a like partner that can be undone: a second contact restores the state of the whole, also when the two are linked to others. So g maps the pair's body one-to-one onto itself. It never changes the statistics of e_a on the cell, whatever the state of the pair, linked states included. For one sharp start state r of the partner, a reading f of the partner afterwards tells a from a′ with certainty. For one sharp start state w, the partner afterwards is the same for a and for a′.
3. **A sharp cell is linked to nothing.** If a cell is in a sharp state, the whole state is the product of that state with a state of everything else.
4. **Nothing covert.** A sequence of half turns (step 3 below) that does nothing to a free cell changes nothing in the whole state when the cell is linked.
5. **A pair stays a pair.** At every time, and for every possible result of sharp readings on the other cells, a pair or a cell is in a state that it can have by itself. A contact acts on that state in the way it acts on a pair by itself, and leaves the probability of those results unchanged. The same holds for a one-cell law acting on a linked cell.
6. **Halving.** For one question a, the half turn is one and the same one-cell procedure done twice, with nothing kept in between. Contacts with fresh partners are allowed in the procedure, and so are limits. Each run uses its own fresh partners, and nothing from the first run is used in the second.

## Theorem

Three or more cells are exactly that number of quantum bits: the states are the density matrices, the laws reach every unitary law up to limits, and all readings built from one-cell readings and laws follow the trace rule.

## Proof

**Step 1. The contact on sharp cells.** If the cell is in a, e_a stays certain, so the cell is in a afterwards. By principle 3, g(a⊗y) = a⊗U(y). The same holds for the inverse of g, so U is a symmetry of K. Likewise g(a′⊗y) = a′⊗U′(y). Put V = U⁻¹U′.
By principle 1, K is symmetric about c. A bounded body has only one centre of symmetry, so every symmetry of K fixes c and carries opposites to opposites. The state c is an inner point of K; otherwise it would be sharp and equal to its own opposite.

**Step 2. Both recording states, and the neutral state.** f is 1 at U(r) and 0 at U′(r). So f(c) ≥ 1/2 and f(c) ≤ 1/2, and f is 0 at the opposite of U(r) as well **[Lean]**. K has no segment in its boundary, because each boundary state is the only one in which its question is certain. So U′(r) is the opposite of U(r), and V swaps r and r′: the opposite start state records too, with the answers exchanged. For f one may take the question of the sharp state U(r).
V fixes w, so it fixes w′. Let z = U(w) = U′(w). After g(x⊗w), the probability of e_z on the partner is affine in x, at most 1, and equal to 1 at a and a′. So it is 1 at the inner point c, and therefore for all x **[Lean]**. By principle 3 the pair is B(x)⊗z. The same for the inverse, so B is a symmetry of K. It fixes a and a′. Likewise g(x⊗w′) = B′(x)⊗z′.

**Step 3. Half turns.** Let the partner start in r. "The partner's answer f and the cell's answer e_a disagree" has a probability that is affine in x and 0 at a and a′, hence at c, hence for all x. So the answer "yes" leaves the cell in a and "no" leaves it in a′: the cell comes out in D(x) = e_a(x) a + (1−e_a(x)) a′. The same holds for r′. Since r and r′ have the same midpoint as w and w′, B + B′ = 2D. Also D∘B⁻¹ = D, because B keeps the statistics of e_a. So S_a = B′B⁻¹ = 2D − 1 **[Lean]**. It is made of two contacts: first g⁻¹ with a partner prepared in z, then g with a fresh partner prepared in w′. It undoes itself **[Lean]**.

**Step 4. K is a ball.** The S_a are symmetries of K and fix c. Take a scalar product that all symmetries of K keep, with c as origin. S_a keeps the line through a and a′ and is −1 on everything perpendicular to it. Every direction from c meets the boundary in a sharp state, so there is a half turn about every line through c. For two directions u, v there is one that carries u to v **[Lean]**, so K reaches equally far in all directions. K is a ball with d ≥ 2 numbers. Two half turns make a turn by twice the angle between their lines, so all turns in SO(d) are finite sequences of such contacts.

**Step 5. The number d is odd.** The half turn S_a has determinant (−1)^(d−1). By principle 6 it is the square of an affine map of the ball into itself. The linear part L of that map has det(L)² ≥ 0. So d is odd, d ≥ 3.

**Step 6. Pairs hide nothing.** The numbers that describe a pair split into two parts: T, the span of the products, and H, the part on which every joint local reading of the two cells is zero. Joint local readings tell all elements of T apart, so nothing is counted twice. A contact between cell 1 of the pair and a fresh partner changes the visible statistics as in steps 2 and 3, by principle 5 applied to each result on cell 2. An element of H shows nothing before the contact, so it shows nothing afterwards: H goes to H. If cell 1 is in a sharp state x, then with partner w or w′ it comes out in the sharp state B(x) or B′(x), whatever the state of cell 2. So by principle 3 the result is a product again, and cell 2's own state is unchanged. T is spanned by such products, so T goes to T. The same holds for the inverse contact. T and H together are everything, because the joint local readings of any state are those of some element of T.
With partner w the partner comes out sharp, so by principle 3 it is linked to nothing, and H changes by a linear map β. The contact can be undone while cell 1 is linked, so the inverse contact gives β⁻¹. With partner r or r′, the partner's answer leaves cell 1 sharp, so by principle 3 the pair is a mixture of products. That lies in T, so H is carried to 0. Since r and r′ have the same midpoint as w and w′, H changes by −β with partner w′. Hence S_a = B′B⁻¹ acts on H as −1 **[Lean, given β]**.
Now take the half turns about d perpendicular axes, one after the other. On the cell, each axis gets the sign (−1)^(d−1) = 1, so the sequence does nothing to a free cell. By principle 4 it does nothing to the linked cell. On H it is (−1)^d = −1. So H = 0 **[Lean]**. Joint local readings fix the state of a pair.

**Step 7. The pair is the pair of quantum bits.** Turns act on the linked cell only, by principle 5 and H = 0. The contact g is a reversible law of the pair. It isn't made of turns, reflections and an exchange, because it carries the product c⊗r to (a⊗U(r) + a′⊗U(r)′)/2, which isn't a product.
Suppose that g·(turn)·g⁻¹ were a law of single cells for every turn. Then g would permute the three kinds of numbers: cell 1, cell 2, correlations. These have d, d and d² members, so g would carry the numbers of each cell to those of one cell, hence sharp products to sharp products, and it would be made of turns, reflections and an exchange. So for some turns, g·(turn)·g⁻¹ is a continuous family of laws that aren't one-cell laws. Together with the turns it generates a connected group. For round cells with all turns, joint local readings that fix the pair, and products, the classification of Masanes, Müller, Pérez-García and Augusiak then gives d = 3, and the laws of the pair include all unitary laws, up to the orientation of one ball **[published]**. The body isn't larger than the quantum one: every question about one pure pair state is a product question preceded by a unitary law. Its probability can't be negative, so every state is a density matrix.

**Step 8. From pairs to n cells.** Joint local readings also fix the state of n cells. To see this, repeat step 6 with all the remaining cells in place of cell 2, by induction on n: their state is fixed by joint local readings, principle 3 speaks of everything else, and principle 5 of results on all other cells. (If states that no reading tells apart count as equal, principle 5 alone is enough **[Lean, abstract form]**.)
Orientations of the balls can be chosen one after the other along the links. Suppose they didn't fit around a closed loop. The other links of the loop already generate all unitary laws of these cells. Some law of the one link that doesn't fit, for example its exchange of the two cells, then turns an entangled pair into one in which a single cell is reflected, and a reading gets the probability −1/2.
By Wigner's theorem a contact that can be undone is unitary or antiunitary **[published]**. Antiunitary means: a unitary law times a reflection of both its cells. The connected parts of the pair laws already generate all unitary laws of the linked cells. So one of the two cells can be entangled with a third cell, and the unitary part can be undone. What is left gives the probability −1/2 again. So one orientation fits all cells, and all contacts that can be undone are unitary. Other laws may exist; the last sentences of this step cover the states they produce.
Starting from products, every state is then the quantum state with the same local statistics. Unitary laws of linked pairs generate all unitary laws of n cells **[published]**. They reach all pure states from products and all questions about one pure state from product questions. Such a probability can't be negative. So the body is exactly the set of all density matrices. ∎

## What each principle does

| Principle | Used in |
|---|---|
| 1 Exact questions | 1 to 4, 6 |
| 2 Records | 1 to 4, 6 to 8 |
| 3 A sharp cell is linked to nothing | 1, 2, 6, 8 |
| 4 Nothing covert | 6, 8 |
| 5 A pair stays a pair | 6 to 8 |
| 6 Halving | 5 |

Quantum bits satisfy all six principles. For principle 2 take the gate that makes a half turn of the partner if the cell answers "no".

**Without principle 6**, and with principle 4 for all laws, one second solution remains: n real quantum bits. This page doesn't prove that. It is result 42 of the assessment and uses result 18 of round 1.

## When principle 4 can be dropped

For an odd number of parameters, principle 4 follows from the others if two entries are added to the frame: every contact of two cells can be undone, and states that no reading ever tells apart, after any laws and with any further cells, count as the same. It is kept above because it makes step 6 short and because contacts that can't be undone are then allowed.
Reason in brief: by step 6 without principle 4, every half turn reverses the hidden numbers, so turns leave them alone. A recording contact keeps the statistics of one question, and the partner's answer must depend on the cell. From this, the lemma named below and the published classification it follows that such a contact carries joint local readings into joint local readings. Any other contact that can be undone must do the same; otherwise a probability of −1/2 appears. So hidden numbers never show in any reading, and joint local readings fix the state of a pair. For n cells, the induction in step 8 uses principle 4; the remark in brackets there takes its place.
The proof is in `criticism/K2/OWN9.md`, with the condition on contacts in `criticism/K1/VERDICT10.md`. It uses an unpublished lemma of this round (statement 2.11 in `criticism/K2/OWN2.md`: for two or more round cells with three or more numbers each, hidden numbers that no turn changes can't be coupled to joint local readings by a connected group of laws that contains the turns). A second proof, by an investigator, uses results 18 and 26 (`reports/B/REPORT4.md`).

## How this page was checked

Both critics went through a first draft line by line. Neither found a wrong step. Both found the same gap in step 6: undoing a contact had to be required for linked cells too. One found a gap in step 8, which the induction closes. They also corrected steps 1 and 7. Their verdicts and the first draft are in `criticism/` and `coordinator/`. The present wording includes their changes in the coordinator's words. The final reader found one mistake that arose from joining the two critics' versions of step 6, and it is corrected (`final-reading/`).
