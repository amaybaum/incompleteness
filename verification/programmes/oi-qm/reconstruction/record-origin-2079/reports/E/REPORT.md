# E: what else in the framework is already quantum?
**Short answer.** Without principle 2 the framework hardly restricts the world to anything quantum: every flat-free cell with a centre of symmetry, with all no-signalling pairs, meets the rest, Bell values above the quantum limit included. And with principle 2 most of principle 1 is a consequence. So explaining principle 2 (with undoing) leaves no equally large obstacle. What stays is one clause, "every boundary state has an exact question", and, without local tomography, the exclusion of hidden pair numbers and the choice real/complex.
LT = joint local readings fix the state of cell + R. "Flat-free" = no boundary state lies inside a segment of the body.

## Results
| # | Statement (hypotheses in PROOFS.md) | Proposed label | Standing |
|---|---|---|---|
| E1 UNEXPECTED | **Most of principle 1 follows.** Principle 3; readings tell cell states apart; every boundary state a has one question that is certainly "yes" at a and certainly "no" somewhere; principle 2 (a to f) for every a. Then K is a ball of dimension >= 2 and a' is the mirror image of a. Uniqueness of "yes" and "no", sharpness of a', the common centre and "not a segment" are conclusions | weaker assumption | paper proof P4; Lean only for two small steps (Core.lean) and "not a segment" |
| E2 | **Principle 3 is the shape of the cell.** Under LT: flat-free => 3. If readings tell cell states apart: 3 => flat-free. So under LT principle 1 contains 3 | reformulation (given LT) | Lean, Flat.lean |
| E3 | Under LT principle 4 (as in Lean) is automatic | reformulation (given LT) | Lean |
| E4 | "K is not a segment" is redundant in the six principles: d excludes the classical bit | weaker assumption | Lean, for given a, contact, r, w |
| E5 | **K-max worlds**: any flat-free K with a centre, dimension >= 2, all no-signalling states: every entry of `World`, regrouping, 1, 3, 4 (for all cell symmetries), 5 | counterexample | paper P5 |
| E6 UNEXPECTED | One of them has Bell value 2^(7/4) = 3.364 > 2.828 (cell x^4+y^4+z^4 <= 1). A half turn there is a quarter turn done twice (6). At most 9 of its questions can have an undoable record in any world | counterexample | paper P6, P7; sympy for the identities |

With LT, principles 3, 4 and 6 are therefore idle: 1, 2 and 5 give the quantum bits (6 by round 2's results 23 and 40, not rechecked).

## E1. The entries (full table: TABLE.md)
- Harmless: finite convex bodies, readings, products, states after a result, joint readings, regrouping, like cells. Classical and quantum cells of any size and box worlds meet them.
- Restrictive, but classical or box worlds meet it: no influence; "can be undone" by itself; principle 5; principle 1; 3; 4; 6. Principle 5 (`Contact.natural`) isn't quantum composition: it holds in every K-max world.
- Quantum in substance: only the undoable record for every question (c and d joined to e and f).
- The word "boundary" in "sharp" matters: with "extreme state" instead, box cells pass principle 1.

## E2. Richest non-quantum worlds
- Round cells of any dimension d >= 2 with all no-signalling pairs: yes, all but 2 (6 for odd d). Non-round, smooth or not: yes, any flat-free K with a centre. Principle 1 alone is exactly "flat-free with a centre, at least two numbers, and those questions exist": far from a ball.
- **Observer test** (cell of E6). Laws: add "read the partner; if it says r, read the cell and write a/a' as r/r' into the partner; if r', do nothing". This keeps K-max pairs, also linked ones. An observer made of partner cells measures, keeps the answer (r or r' stays), predicts the next answer with certainty and uses a fresh cell for the next question. This contact has a, b, c **and d** (w = r'), for every question. Only undoing fails. So all quantum structure sits in e and f joined to c and d.
- With undoable linking contacts too: result 38 of round 2 (one recordable question, odd d). Between "one" and "all" questions: at most 9 for the cell of E6; whether these occur is open.

## E3. Would an equally large obstacle remain?
Ranking by what is still excluded once principle 2 is given:
1. **"Sharp" means every boundary state, and each has a two-sided exact question.** Excludes toy bits (result 47), all cells with three or more levels, box cells. Classical in spirit, but it speaks of infinitely many states and exact certainty, so no inside observer can confirm it. Round 2's result 39 needs finitely many questions.
2. **Hidden pair numbers** (3 beyond shape, 4, 6). Vanishes under LT. Without LT it leaves real quantum bits, a world with observers.
3. Finite, like cells, 5, regrouping: no quantum content found.
Does principle 1 contain part of d? The clause "not a segment" excludes the same world, but it's the other way round: d implies it.

## Own attack
- E1 uses principle 2 for **every** boundary state, with undoing and d. If only c or irreversible contacts are explained, nothing follows (observer world above). It relocates weight into principle 2; it doesn't explain it.
- E1 needs that the partner can be turned by contacts with fresh cells while linked (H5; from f, 5, regrouping). Needed since a "no" of f is not assumed unique. Critics should look at P4 steps 3 to 5 first.
- E2 to E4 are easy. E2's weight is that 3 isn't an independent physical idea under LT. LT is an extra assumption of mine; the six principles don't contain it.
- The K-max world has readings by definition; that they arise from contacts isn't shown.
- Principle 6 can't be stated without 2; I used a paraphrase.

## Failures
Toy case of an undoable record (c, not d) for a non-round two-number cell: not settled. No Lean model of K-max.

## From memory, as already published
Max/min composites, triviality of undoable laws in all-no-signalling worlds of boxes (Gross, Müller, Colbeck, Dahlsten); extreme marginal => product under LT is standard; exact questions allow all strictly convex shapes (Niestegge, in READ). E1: after the search (LIT.md), its last step (half turns about all axes give a ball) is known (Ayupov, Yadgorov 1110.0400, Lemma 4.7); the way from records to the half turns wasn't found.

## Next step
Put E1 into Lean: replace `Exact` by the short clause and rerun `cell_ball`. The six principles would then shrink visibly. In parallel: does principle 2 for finitely many questions still give the centre?
