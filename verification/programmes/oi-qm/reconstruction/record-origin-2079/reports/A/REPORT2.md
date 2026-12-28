# Report A2: is a mutual contact undoable?
**Answer: no in general; yes for round three-number cells if nothing is hidden.**

| | Statement | Label | Checked |
|---|---|---|---|
| M1 | World of forgotten handedness: round three-number cells, every sharp question, 1, 3, 5 (one-way), a–d, perfect records in both directions, mutual, real entanglement (Bell value 2√2); 4 and 6 for free turns. The third direction of the partner is lost at each contact: e fails | **counterexample** | paper; b, c, d, loss, exchange exact in check2.py for two questions |
| M2 | 1, 3, one question kept on each side, and (K): "when the answer is known, sharp stays sharp". Then all products come back by repetition; with nothing hidden, e follows | **weaker assumption** ((K) is strictly weaker than e in the frame) | paper; core in Lean, in the frame |
| M3 | Ball with three numbers, joint local readings fix the pair, 5 one-way, 1, 3, normal form, perfect records on both sides ⇒ e | conditional theorem; **circular** as an explanation, since Round 2 got round, three and nothing-hidden from principle 2 with e | paper only |

**The measure-and-note contact is indeed not mutual** (checked): its recorder's side keeps no question, and the cell never stays sharp unless it is a or a'.

**UNEXPECTED.**
1. Mutual records force entanglement but not undoing. What a contact forgets can be exactly what no record of its own two questions shows.
2. M2 uses no roundness, no perfect record and no linked systems. Certainty on four slices (a, a', w, w') already carries all products.
3. Under (K) the turning procedure of a free cell exists without e: repetition brings products back.

**What this says about e.** Mutual removes d as an assumption but not e. The remaining gap is now narrow and plain: (K). In M1 the recorder gets blurred although the cell's answer is certain and no one learns anything. Tests for (K): 1 yes; 2 testable from inside with finitely many starts, though no reason from being inside is known; 3 yes (strictly weaker than e), but with nothing hidden it is equivalent to e; 4 yes; 5 yes (M1). So: weaker assumption, not a derivation.

**Attack.** M1's flags are a construction by hand; principle 4 and 6 are tested with free turns, not with half turns built from inverse contacts (these don't exist there). M2 needs the normal form: the turn from z to w must be a law. M3's step (1) is a first-order positivity argument on paper and deserves a critic. Whether (K) suffices for the whole reconstruction (linked cells, hidden numbers) isn't shown.

**From memory already known:** M1 is close to real quantum theory with extra local directions; that a unit cycle forces a rank-one correlation matrix is the quantum version of M2.

**Lean** (prod.lean): `products_survive`, `sharp_mid`; axioms propext, Classical.choice, Quot.sound. It covers: P one-way fixing the four slices fixes all products. Not covered: the limit P, (K)⇒slices, M1, M3.

**Next step.** Run the Round 2 proof with (K), one-way contacts and "nothing covert" in place of e and f, and see where it first needs more.
