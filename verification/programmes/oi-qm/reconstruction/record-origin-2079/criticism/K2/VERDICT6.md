# K2, sixth verdict: A's world R and "nothing covert" (NC) in place of LT

| | Verdict | Layer | Label |
|---|---|---|---|
| 6.1 | CONFIRMED, stronger than claimed; one scope sentence must be added | paper + exact (pair: check4.py; three cells: my own check) | counterexample in the frame |
| 6.2 | CONFIRMED | paper, own proof the same | theorem |
| 6.3 | CONFIRMED WITH CHANGE | paper + exact check for T | weaker assumption than LT; sufficient, not necessary for e |
| 6.4 | CONFIRMED WITH CHANGE | paper | limits; no derivation |

## 6.1 World R: points attacked
- **Linear.** The law reads all tag slots of the two cells alike and keeps the slots of the others. Every string of 1, X, Z, Y goes to one string, and Y's on other cells stay. Checked exactly for three cells with random vectors and tags: the linear map on the list gives the list of (C psi, new tags).
- **All n cells are defined,** not just the pair. Conditional states: after a one-cell reading only strings without Y on that cell count, and the rest is again a listed state with its old tags (proof and exact check). A reading that sees a tag gives mixtures of listed states.
- **Products.** An odd number of Y's on one part has mean 0 in real product states, so products are bilinear in the lists. A free cell shows no tag.
- **Extreme, closed.** Right: adding up slots fixes the real vector; a slot with a nonzero number fixes its tags; finitely many tags times a compact set.
- **3 and 5.** Right.
- **Made from products.** Right. Turns and C generate all real turns (I checked the pair by commutators; n cells: known). Contacting twice sets tags at will, in a suitable order for odd n.
- **Fresh application overwrites.** Yes, rank 10 of 13.
- **Observers.** Those of real quantum bits: records, memory, prediction, fresh cells.

**Stronger (own proof, UNEXPECTED): in R NO contact with b and c can be undone.** Over a linked real vector there are four extreme states (tags), over a product only one. So the extreme states are four sheets glued along the products. A symmetry of the pair body keeps the set where sheets meet, so it carries products of sharp cells to products; being linear, it acts on each cell alone, possibly after exchanging them. That gives no record, or breaks b. So R has no such `Contact` in the wide Lean sense either.

**Scope to be added:** the tags are never seen by single-cell readings, whatever laws are applied before. The failure of e is a fact only if the world has a joint reading of the tag, one not built from laws and single-cell readings. Without it R is, for everyone inside, real quantum theory, where undoing works.

**Corrected wording:** "In the frame, 1, 3, 5, a to d, P in full and 'all states are made from products by the laws' don't give e (world R, cells with two numbers). For cells with three numbers this is open." R settles the question left open by world H for two-number cells.

## 6.2
> "Principles 1, 3, 5 (one-way), and a contact with b, c and P for the pair, beside one further cell and for limits of repetitions: a limit of repetitions returns every product of sharp cells, also beside any number of other cells."
It says nothing about linked states. Principle 3 is now a separate premise.

## 6.3
- 6.2 + NC => e and f: right. LT => NC: right (products span). NC doesn't give LT: right (real quantum bits, reversible laws).
- **NC isn't e in other words. Neither gives the other by itself.** Copying cells (D's world E) have LT, hence NC, but not e. **World T has e and f but violates NC** (own exact check): contact, turn of the first cell about a, contact returns every product, yet turns the hidden vector of a linked pair about z.
- But the proof uses NC only for one law, the limit E of repetitions. "E does nothing" IS e, given 6.2. So the instance used is e in one line; the content lies in stating NC as a rule for all laws. Say this openly.
- NC is a wider form of principle 4: that one starts from "does nothing to a free cell" and speaks of half turns only. T meets principle 4 for free turning and violates NC, so NC is a real addition.
> **Corrected wording:** "In place of LT it is enough that a law, or limit of laws, that returns every product of sharp cells does nothing to any state. This is weaker than LT. It is sufficient for e and f together with 1, 3, 5, b, c, P, not necessary for them, and has no reason yet from being inside."

Tests: 1 passes; 2 fails (a violation can be found from inside only if some later test sees it; no independent reason); 3 passes for NC as a rule, fails for the one instance used; 4 passes; 5 passes (R, T).

**It replaces LT only for e and f, not for "quantum bits".** Real quantum bits meet everything in 6.3 and aren't complex quantum bits. The final theorem still needs LT or something else.

## 6.4 What may be said about the inside observer
- Differences that no available test sees can be divided out; laws, conditioning, products and regrouping survive. Right.
- P may fail to survive, as A says. **This matters less than A thinks:** 6.2 is proved before dividing and its conclusion passes to the smaller world. What is missing for e there is only NC, not P.
- LT is not obtained by dividing: in real quantum theory (1+YY)/4 and (1-YY)/4 agree in all joint one-cell readings, and one contact makes them differ openly. Right.
> **May be said:** "In R an inside observer with single-cell readings and the available laws can't notice that undoing fails. Whether in every such world the failure of undoing is unnoticeable is open."
> **May not be said:** that being inside implies LT, NC or e; or that R (or H) shows an observer who FINDS that records can't be undone.

## Most serious objections
1. R and H put labels on known theories; both live from a joint reading that nothing else in the world needs.
2. R has two-number cells; the target is three.
3. After four rounds of weakening, e has moved to P + NC, and complex quantum bits still need LT. None has a reason from being an inside observer.

**Known (from memory):** real quantum theory without local tomography (Wootters; Hardy and Wootters); generation of real turns. Tagging: not known to me.
**Not checked:** generation of all real turns for n >= 3 beyond citing it. No Lean here.
