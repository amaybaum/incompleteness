# K1, verdict on sheet 5 (OWN5.md fixed before D/REPORT3 and R5 were opened; K2's answers not read)

## 1.19
| No. | Verdict | Reason, exact change | Layer |
|---|---|---|---|
| 2.19 Theorem R | CONFIRMED | Same proof found independently. Induction runs over the word of laws (time), not over n. D3.lean recompiled, no sorry: `pure_real` (the lemma) and `step`/`words` (bookkeeping; that conditional states of a real vector are pure is a hypothesis there, true on paper) | Paper; Lean core |
| 2.20 two theories | **REFUTED AS WORDED, real branch; complex branch CONFIRMED** | See counterexample. Repair below | Exact algebra dimensions, paper |
| 2.21 three questions | CONFIRMED WITH CHANGE | Three lines in a plane: two at <=60 degrees. One-cell statistics suffice. Add: round cell with sharp questions (1+u.a)/2. It tests d>=3, it doesn't explain it | Paper |

**Answers to the special questions**
- Pure given results elsewhere? Yes: the model state is a real vector, a sharp product result leaves a real vector. The world's own pair state then follows from the lemma, not by assumption.
- Probability zero: joint readings are bounded by it, before and after (P4), so 0 = 0. Unsharp results: mixtures of sharp ones; not needed in the induction.
- P4 is used at every time, twice per step: "allowed pair state" and "acts in the ordinary way, same probability elsewhere". For the final body all words are used, so a weaker "at the start only" isn't enough.
- States not made from products: not covered; (c) excludes them. Without local tomography they could carry more. (c) is a premise, not bookkeeping.
- NC0+P4 weaker than n-cell local tomography? Yes, strictly: n real bits satisfy both and violate it. For d=3 equal afterwards.

**Counterexample to 2.20.** Discs, turns J, contact exp(t XxJ). Pair group U(2), 4 of 6 directions: transitive on real unit vectors, so the pair is the exact real pair, and NC0 holds.
Three cells, contacts XxJ on 12 and JxX on 23 (cell 2 always in the J place). Graph connected, P4 and (c) hold. All laws commute with J of cell 2: 7 of 28 directions, group SU(2)xSU(2)xU(1) on C^2xC^2, products stay product vectors there. So most real three-bit states never occur (own check: orbit of a general vector 6 of 7 dimensions; that of products is smaller). Four-cell star: 10 of 120.
D's Theorem R isn't hit: it assumes all of SO(4). D's "Consequence" and R5's last section are, because T18/K2 2.12 give the pair's STATES, not all of SO(4).
**Repair:** "in the real case each contact can also be used with the two cells exchanged" (or: both kinds of coupling occur). Then 28 of 28. (Sufficient, not necessary: the one-sided chain XxJ on 12, XxJ on 23 has only 11 of 28 directions but still reaches 7 of 7 at a general vector.) If "cells of one kind" is meant to include this, say so. In the complex case any non-local gate gives all of SU(4), no repair needed. With the three questions the real branch is empty, so **the complex result is untouched**.

R5: proof of (i)-(iii) is right; n-cell local tomography does follow from pairs + P4. Its P4 must hold after every word of laws, as its own note says. For n=2 orientation and antiunitary contacts stay open.

## 1.20 Shortest honest list for n>=3 complex quantum bits
0. Frame: finite dimension, affine probabilities, products, joint readings without order effects, no influence on others' statistics; all laws are made of one-cell and contact laws, all states come from products.
1. **Round cell, freely turnable** with all continuous turns, also beside others; each boundary state certain for one outcome.
2. **Three questions** on one cell, pairwise agreement strictly between 1/4 and 3/4.
3. **Nothing covert:** a pair law that looks like nothing, or like a turn of one cell, in all joint local readings is that.
4. **One reversible contact** that isn't made of one-cell laws and exchange, on a connected graph. A single step suffices. (With local tomography of pairs instead of 2 and 3, "never spoils joint sharpness" may replace "reversible".)
5. **A pair stays a pair**, given any results elsewhere, at every time.
Or, shorter by one: replace 2 and 3 by "pairs are fixed by joint local readings". Honest count: 5 (or 4) principles plus the frame; "four principles" alone hides the frame, which carries the closure under contacts.

| Premise | Known in the literature (memory, L's report, places checked in the texts) |
|---|---|
| Local tomography | Hardy 2001, Dakic-Brukner, Masanes-Mueller, de la Torre et al.; Hoehn-Wever as the extra principle that removes rebits |
| Transitive reversible one-cell laws | Hardy (continuous), Masanes-Mueller, Dakic-Brukner. The ball is derived there from other axioms, assumed in our short list |
| An interaction exists | De la Torre et al. (continuous, qubits); Masanes et al. (continuous). Single discrete step: corollary, not found |
| Nothing covert (NC0) | not found |
| A pair stays a pair | close to composition/subsystem conditions and to conditional states in circuit frameworks; this form not found |
| Three mutually nearly complementary questions | Hoehn-Wever have exactly complementary questions; they DERIVE "2 or 3", and drop 2 by local tomography. The tolerant test is elementary |

**Is "real or complex for n cells without local tomography" already in Hoehn-Wever? Yes, as a result.** Rules 1-4 (at most N bits of information; complementarity; information preserved; continuous evolution, and **every** consistent evolution realised) lead to rebits and qubits for all N, stated in 1412.8323 section 4 (state spaces, SO(2^N) and PSU(2^N)); a further rule on allowed questions gives the measurements and the trace rule; tomographic locality then removes rebits.
Different premises there: information limits, questions composed by logical connectives of one-cell questions, maximal set of evolutions, nine background assumptions. Ours: round freely turnable cells, one contact, NC0, P4. Neither list contains the other. Their rebit details were cited as separate work which L did not find published.
So the summary must not call the two-theory result new; new, as far as known, is the route.

## Most serious objection
P4 imports the pair theory into every conditional situation, and (c) forbids everything else. With these two, the step from pairs to n is close to bookkeeping; the physics sits in the pair result, hence in T18, NC0 and the ball. Labels: uniqueness, conditional. No enforcement.

## Exact wording
"Suppose cells are round and freely turnable, one reversible non-local contact exists on each link of a connected network, no pair law acts covertly, a pair remains an ordinary pair whatever is read elsewhere, and all states and laws are made of these. If one cell has three sharp questions that pairwise agree with probability strictly between 1/4 and 3/4, then three or more cells are exactly complex quantum bits; local tomography is a conclusion. Without the three questions real quantum bits remain possible; for all n-bit states to be reached it is enough that each contact may be used in both directions. That real and complex quantum bits are the two solutions is known from Hoehn and Wever under other premises. The result rests on result 18."
