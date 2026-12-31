# K2, verdict on 3.1 to 3.14
Own work first (OWN2.md, 05:17), then folders A, C, D. OWN2.md wasn't changed afterwards. "Known?" is from memory.

| | Verdict | Reason / corrected wording | Layer | Label | Known? |
|---|---|---|---|---|---|
| 3.8 | CONFIRMED WITH CHANGE | Say **"onto"**, and say the cell comes out in one definite sharp state for a AND for a' (C's own text has both; the bare statement hasn't). With "one-to-one but not onto" it is false: t·(do nothing) + (1-t)·(3.3), any K. Proof read line by line; I had a second proof (axes of nearby group elements form one orbit) | paper; cores of Steps 2 and 3 in Lean | weaker assumption, see objection 1 | group facts yes, theorem not known to me |
| 3.3 | CONFIRMED | g^3 = g, rank 4 of 9, survivors a,a' x r,r' with controlled-NOT. Add: every start here, blank ones too, blurs the cell, so d holds only in the letter. D's world E (start w does NOTHING, start w' records perfectly) is the stronger counterexample to e | paper + my exact check at x^4+y^4<=1 | counterexample (e and f don't follow from 1, 3, 5, a to d and observers) | measure-and-prepare: yes |
| 3.7 | CONFIRMED WITH CHANGE | Principle 1 must include "not a segment" (a classical bit can be copied). "Give back" = cell marginal exactly a. The constant can be improved: **4·sqrt2·sqrt(eps)**, or 8·sqrt(p0 eps), p0 = chance of the answer at the centre (proof below) | exact case Lean for a, b, c independent (recompiled); a, a' and the bound: paper | theorem, no explanation of e | "no information without disturbance": yes |
| 3.10 | CONFIRMED WITH CHANGE | Curvature condition: |p|^2/(1-x3^2) bounded near a for K, **or** for the polar body. Contact is for like cells; readings of all sharp states count; one-cell laws act on linked cells. Normal form, J, (P1), (P2), (**) and duality checked by hand; for 2 numbers I had an independent proof. It gives the shape only, no turns | paper | weaker assumption (one question for a), shape only | not known to me |
| 3.12 | CONFIRMED | "Can't be linked" = the pair body is the hull of products | paper, own proof the same | theorem: c and e together force links | yes in spirit |
| 3.11 | CONFIRMED | EVERY sharp start must be reversed; with a mere mixture of behaviours it says nothing. For the classical bit m-1 = 0 | paper, own proof the same | theorem | not known to me |
| 3.4 | CONFIRMED | "Span the pair space" includes hidden numbers. S must be one and the same law for all starts, and a law on all pair states | Lean (statement read, recompiled) | **reformulation** of e, testable from inside if "nothing hidden" is granted | elementary |
| 3.13 | CONFIRMED WITH CHANGE | "For every finite number of tests there is an eps > 0 they can't exclude." Any fixed eps shows up after enough tests | paper | counterexample to e; f fails with it | yes |
| 3.9 | CONFIRMED WITH CHANGE | For the whole family of 3.8. b comes back on products; on all pair states only after "nothing hidden" is shown. Odd dimension needs the published list of transitive groups. Not for a single contact (120-degree quantum example) | paper | sufficiency | group list yes |
| 3.14 | CONFIRMED | Checked exactly in 3 dimensions: linear on the numbers, b, all sharp starts reversed; 3 by hand. **Two cells only**; a third cell breaks 5 | exact computation + paper | counterexample to d, limited | unclear |
| 3.5 | CONFIRMED | (i) needs that the linked contact maps states to states. (ii) is the pair version of "nothing covert", stronger than principle 4 as written | paper | (i) theorem; (ii) weaker assumption | yes |
| 3.6 | CONFIRMED | A's triple state read; D's world F is a second one. Hidden number put in by hand | paper | counterexample | no |
| 3.1 | CONFIRMED | compact semigroup | paper; one direction Lean (not recompiled) | "nothing fades" = **reformulation** of e | yes |
| 3.2 | CONFIRMED | Dirichlet, m counts angles | paper | theorem: the inverse needs no separate law if limits are laws | yes |

## Better constant in 3.7
For one answer of M let p(x) = p0 + pi.x be its chance and l(x) = l0 + Lx the vector part of the unnormalised cell state (unit ball). |l(x) - p(x)x| <= 2 sqrt(p(x) eps). l(a)+l(a') = 2 l0 for every a. For a perpendicular to pi: |l0| <= 2 sqrt(p0 eps). For a along pi: |l0 - |pi| a| <= sqrt(eps)(sqrt p + sqrt p') <= 2 sqrt(p0 eps). So |p(a)-p(b)| <= 2|pi| <= 8 sqrt(p0 eps). Use the answer with p0 <= 1/2.

## Two-number case of 3.10, own identity (sympy)
Recorder boundary q = f(g), slope k, tangent reading: the growth factor of beta^2/(1-alpha^2) is P with P - 1 = (f g + k(1-g^2))^2 / [(1-g^2)((f-gk)^2-k^2)] >= 0, zero only if f = const·sqrt(1-g^2). Bounded curvature at a forces P <= 1. So K is an ellipse.

## Most serious objections
1. **3.8 doesn't touch d and e, and in a world closed under composition and limits it isn't weaker at all.** There 3.9 gives a to e back (b on products), and a to e give (W) at once. So (W) and a to e are then equivalent and test 3 fails. (W) is weaker as a demand on a single contact, and easier to test. Fair label: weaker assumption, never derivation.
2. **Nothing in 3.1 to 3.14 explains e.** 3.3, 3.13 and world E show that no reason valid for every world with working observers can give it. "Nothing fades" and the undo test are e in other words.
3. "Nothing hidden" (3.4, 3.5 i, 3.10 for three numbers) was derived in Round 2 from principle 2. Used to explain principle 2 it is circular; it must be listed as an extra assumption.
4. Exactness: e, d and b are assumed without tolerance; 3.13 shows e can't be tested exactly.
5. D's helper circuit (outside my list; identity recomputed exactly, true): with a third cell real bits get a sharp blank start. So "real bits show d is independent" holds only for contacts of two cells without a helper.

**Overall label: sufficiency (3.8 to 3.10) and necessity/limits (3.3, 3.7, 3.11 to 3.14). No enforcement, no physical derivation of principle 2.**

## Not done
nofade.lean not recompiled. The corollary "(W) + f replaces principle 2 in the whole paper theorem", C's Theorems 3 and 4 and the addendum that removes the curvature condition for two numbers: not checked, not endorsed. Transitive-group list taken from memory. No literature search.
