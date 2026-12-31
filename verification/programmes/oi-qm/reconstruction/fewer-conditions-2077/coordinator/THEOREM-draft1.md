# The six-principle theorem: one proof from start to end

This page puts the pieces of round 2 together. It is a proof on paper. Steps marked **[Lean]** have their algebraic core machine-checked, not their physical reading. Steps marked **[published]** quote a theorem from the literature.

## Frame

- Finitely many numbers fix a state. States of a system form a closed bounded convex body. Probabilities are affine in the state. If a pair starts as a product, the final state is affine in each of the two starting states.
- All cells are of one kind, with body K. Independent preparation gives product states. Fresh cells are always available and can be brought into contact with any cell.
- Cells can be read jointly. What is done to some cells doesn't change the statistics of the others.
- All laws are made of one-cell laws and contacts of two cells. Laws can be composed, and limits of laws are laws. All states come from products of sharp cells by laws and mixing. Contacts as in principle 2 link all cells of the system, directly or through others.

## Principles

1. **Exact questions.** K isn't a segment. Every boundary state a ("sharp state") is the only state in which a certain question says "yes" with certainty. There is exactly one state a′, also sharp, in which it says "no" with certainty. The even mixture of a and a′ is the same state c for all a. Write e_a(x) for the probability of "yes".
2. **Records.** For every sharp a there is a contact g of the cell with a like partner that can be undone: it maps the pair's body one-to-one onto itself. It never changes the statistics of e_a on the cell, whatever the states of cell and partner. For one sharp start state r of the partner, a reading f of the partner afterwards tells a from a′ with certainty. For one sharp start state w, the partner afterwards is the same for a and for a′.
3. **A sharp cell is linked to nothing.** If a cell is in a sharp state, the whole state is the product of that state with a state of the rest.
4. **Nothing covert.** A sequence of half turns (step 3 below) that does nothing to a free cell does nothing to a linked one.
5. **A pair stays a pair.** At every time, and for every result of sharp readings on the other cells, a pair is in a state that a pair by itself can have. A contact acts on that state in the way it acts on a pair by itself, and leaves the probability of those results unchanged. The same holds for a one-cell law acting on a cell.
6. **Halving.** For one question a, the half turn is a one-cell procedure done twice, with nothing kept in between. Contacts with fresh partners are allowed in the procedure, and so are limits.

## Theorem

Three or more cells are exactly that number of quantum bits: the states are the density matrices, the laws reach every unitary law up to limits, and all readings built from one-cell readings and laws follow the trace rule.

## Proof

**Step 1. The contact on sharp cells.** If the cell is in a, e_a stays certain, so the cell is in a afterwards. By principle 3, g(a⊗y) = a⊗U(y). The same holds for the inverse of g, so U is a symmetry of K. Likewise g(a′⊗y) = a′⊗U′(y). Put V = U⁻¹U′. Symmetries of K fix c (every chord a–a′ passes through c with c in the middle, and symmetries carry sharp states and their opposites to such pairs), so they carry opposites to opposites.

**Step 2. Both recording states, and the neutral state.** f is 1 at U(r) and 0 at U′(r). So f(c) ≥ 1/2 and f(c) ≤ 1/2, and f is 0 at the opposite of U(r) as well **[Lean]**. K has no segment in its boundary, because each boundary state is the only one in which its question is certain. So U′(r) is the opposite of U(r), and V swaps r and r′: the opposite start state records too, with the answers exchanged.
V fixes w, so it fixes w′. Let z = U(w) = U′(w). After g(x⊗w), the probability of e_z on the partner is affine in x, at most 1, and equal to 1 at a and a′. So it is 1 at the inner point c, and therefore for all x **[Lean]**. By principle 3 the pair is B(x)⊗z. The same for the inverse, so B is a symmetry of K. It fixes a and a′. Likewise g(x⊗w′) = B′(x)⊗z′.

**Step 3. Half turns.** Let the partner start in r. "The partner's answer f and the cell's answer e_a disagree" has a probability that is affine in x and 0 at a and a′, hence at c, hence for all x. So the answer "yes" leaves the cell in a and "no" leaves it in a′: the cell comes out in D(x) = e_a(x) a + (1−e_a(x)) a′. The same holds for r′. Since r and r′ have the same midpoint as w and w′, B + B′ = 2D. Also D∘B⁻¹ = D, because B keeps the statistics of e_a. So S_a = B′B⁻¹ = 2D − 1 **[Lean]**. It is made of two contacts, g⁻¹ with a partner prepared in z and g with a partner prepared in w′. It undoes itself **[Lean]**.

**Step 4. K is a ball.** The S_a are symmetries of K and fix c. Take a scalar product that all symmetries of K keep, with c as origin. S_a keeps the line through a and a′ and is −1 on everything perpendicular to it. For two directions u, v there is a half turn that carries u to v **[Lean]**, so K reaches equally far in all directions. K is a ball with d ≥ 2 numbers. Two half turns make a turn by twice the angle between their lines, so all turns in SO(d) are finite sequences of such contacts.

**Step 5. The number d is odd.** The half turn S_a has determinant (−1)^(d−1). By principle 6 it is a square of an affine map of the ball, so its determinant isn't negative. So d is odd, d ≥ 3.

**Step 6. Pairs hide nothing.** The numbers that describe a pair split into two parts: T, the span of the products, and H, the part on which every joint local reading of the two cells is zero. Joint local readings tell all elements of T apart, so nothing is counted twice. A contact between cell 1 of the pair and a fresh partner changes the visible statistics as in steps 2 and 3, by principle 5 applied to each result on cell 2. So it carries T into T and H into H.
With partner w the partner comes out sharp, so by principle 3 it is linked to nothing, and H changes by a linear map β. The inverse contact gives β⁻¹. With partner r or r′, the partner's answer leaves cell 1 sharp, so by principle 3 the pair is a mixture of products. That lies in T, so H is carried to 0. Since r and r′ have the same midpoint as w and w′, H changes by −β with partner w′. Hence S_a = B′B⁻¹ acts on H as −1 **[Lean, given β]**.
Now take the half turns about d perpendicular axes, one after the other. On the cell, each axis gets the sign (−1)^(d−1) = 1, so the sequence does nothing to a free cell. By principle 4 it does nothing to the linked cell. On H it is (−1)^d = −1. So H = 0 **[Lean]**. Joint local readings fix the state of a pair.

**Step 7. The pair is the pair of quantum bits.** g is a reversible law of the pair. It isn't made of turns, reflections and an exchange, because it carries the product c⊗r to (a⊗U(r) + a′⊗U(r)′)/2, which isn't a product. For balls with all turns, joint local readings that fix the pair, and products, result 23 gives: d = 3, the body is that of two quantum bits (up to the orientation of one ball), and the pair laws reach all unitary laws. In short: g·(small turn)·g⁻¹ gives a continuous family of non-local laws, and the classification of Masanes, Müller, Pérez-García and Augusiak applies **[published]**.

**Step 8. From pairs to n cells.** By principle 5, joint local readings also fix the state of n cells **[Lean, abstract form]**. Orientations of the balls can be chosen one after the other along the links. If they didn't fit around a closed loop of links, or if a contact were antiunitary, a negative probability would appear with three cells (result 24 and its critics' proofs). So one orientation fits all cells. Starting from products, every state is then the quantum state with the same local statistics, and contacts act as unitary laws. Unitary laws of linked pairs generate all unitary laws of n cells **[published]**. They reach all pure states from products, so the body is the set of all density matrices. ∎

## What each principle does

| Principle | Used in |
|---|---|
| 1 Exact questions | 1 to 4 |
| 2 Records | 1 to 4, 6, 7 |
| 3 A sharp cell is linked to nothing | 1, 2, 6 |
| 4 Nothing covert | 6 |
| 5 A pair stays a pair | 6, 8 |
| 6 Halving | 5 |

Without principle 6, and with principle 4 for all laws and not only half turns, n real quantum bits remain as the only second solution. That version uses result 18 of round 1.
