# X2: attack on lines B2, B4 and B6

*Research record by one AI participant, no second reader. Nothing adopted.* Tags as in the common brief. All seven Lean files of the three lines were compiled again: no gaps, standard axioms. Their three `check.py` pass.

## 1. Verdicts
| Claim | Verdict |
|---|---|
| B2 A1 few pure states | Holds. **Can be stronger**: certainty (E) is not needed (2.1) |
| B2 A2 finite carrier is a digit | Holds, not vacuous (a two-valued digit meets the hypotheses [proof]). Two theorems, joined on paper only (2.1) |
| B2 C1 copying, C2 | Hold as stated |
| B2 C3 forgetting | Proof holds. **The verdict "dead" is too strong**: a reversible law can postpone the harm as far as one likes (2.2) |
| B2 C4 half-known carriers | Holds only if *all* pairing-keeping contacts are available. "Needs a linear law" says more than that |
| B2 law W | Holds. "384 of 396" is right [finite, own program]. **Composition is not covered** (2.3) |
| B2 "one place cannot decide" (P1, P2) | True for one group of fixed size. **False for growing groups** (2.4) |
| B4 price of copies | Theorem holds. **"Too expensive" needs copies that never end and split equally** (3.1) |
| B4 content, n ≤ 2vb+1 | Holds. Excludes bounded carriers with free links, not quantum matter (3.2) |
| B4 linear laws | Holds as stated; Lean read, checks rerun, no own program |
| B6 two or four | Holds if the sign rule depends on B's *own* question only. **Otherwise 3 occurs** (4.1) |
| B6 "does not lead to quantum values" | Holds for two wings. **Too strong for three wings** (4.2) |
| B6 relative signs, census, control from 1/4 linked pairs | Hold. Census of values 3 and 4 repeated independently: 32 silent rules at 4, none at 3 [finite] |

## 2. B2
**2.1 A1 and A2.** T, E, R, G are those of #2148 D7. G is used in a weaker form (same question on both carriers), which makes the theorem stronger. T is not a named hypothesis; it sits inside R and G, which speak of all tests. The Lean theorem needs finitely many *pure states*. The way there from finitely many *contents* can be shorter:
- *Finitely many contents and T alone give at most C(N, N/2) pure states* [Lean `few_pure_states_from_T`, U]. Hypotheses: states form a closed cone; every test without negative chances is realised by chances on the contents. Reason: if state j uses only contents of state i, then p_i − c·p_j passes every test for some c > 0, so i is not pure unless i = j.
- So with T the state space is always a polytope, and each corner of it has a question that is certain only there. "E fails" is therefore no separate way out. What must hold in addition is that this question has no corner (R).
- The real way out is T: a law that refuses tests.

**2.2 A reversible W** [proof, C; finite]. Let the used digit carry away what was lost, and give it a counter with M steps. It may act back only at its M-th later meeting with an answered device and a carrier.
- The contact is one-to-one on all 92,598 cell contents (four levels, M = 3), so the law is reversible.
- Records and labels equal those of W for *every* visible pattern in which no used digit has M such meetings. Fewer than M+1 carriers suffice, because each used digit passes each carrier once. Checked digit by digit for 150 patterns.
- Cost: log₂M bits per cell. So reversibility is no obstacle for any bounded range. Exact silence for *all* patterns stays O.

**2.3 What W leaves out.** My own program finds the matrix rule exactly for 60 random patterns. Each tape digit serves once. A known tape digit breaks W (as said). But all carriers move at one speed, so two carriers in different cells never meet. No contact links them, and a joined pair cannot be taken apart. The owner's demand "joint experiments and composition" is met only inside one cell.

**2.4 A criterion for one place.** Fix the cells per carrier and let the group grow.
- Under B4's hypothesis (c) its content theorem already does this, with all carriers in one place.
- Without (c), one record and chance allowed: the memory needed for all Pauli questions on n two-level carriers grows like n² [memory: Karanjai, Wallman, Bartlett 2018; to be looked up]. With v cells of b bits each, n is then bounded by a constant times vb. This excludes a class **without any Bell assumption and without parted wings**.
- Own check for n = 2 [finite]: one content can serve at most 5 of the 60 states, if all repeated and compatible questions are to come out right. So at least 12 contents are needed, although one question set tells only 4 values apart.
- Exponential advantage [proof, standard]: let the law reproduce all quantum circuits on n carriers in volume and time polynomial in n, from a start that can be drawn quickly. Then an ordinary computer with coins does so too. If quantum computers have a real advantage, no such law exists, whichever Bell assumption it avoids. This is conditional on that conjecture.

## 3. B4
**3.1 Copies may end.** Theorem `price` numbers the copies once and for all. If copies can end, the price disappears [finite, C; proof by induction]:
- A has four copies (c, g): c is a bit, g a guess of the far setting. They write c + x·g. B has two copies and they write c. When the far setting arrives, copies with a wrong guess end and the others split in two.
- All surviving notebooks agree with their partners in every round, with value 4, for all 4⁶ lists of 6 rounds and in a run of 3000 rounds. Never more than 4 and 2 copies. Both sides stay silent.
- If wrong copies only stop splitting, 2 + 2n copies suffice for n rounds, and 2 of them are satisfied. The formula of `price` is then violated at n = 40. So B4's hypothesis "all split equally" cannot be dropped, and its proposal for depth fails when only a share of about 1/n must be satisfied. The case "no copy ends, *all* satisfied, unequal splitting" stays O.
- This is no rescue. Copies that end are runs that are not counted, so assumption (4) goes as well, and value 4 is as easy as any other.

**3.2 Content.** The Lean statement is a counting argument for *any* function "content → frequencies". It asks for: all n(n−1)/2 links free, a gap at 3/4, and everything in c cells.
- c must include the medium between the carriers. At a spacing of ℓ cells the bound is about 2ℓᵈb + 1. For fine lattices it is far beyond any test. The general bound, content ≥ const·2ⁿ bits, is the sharper one: with 10⁷⁵ bits per carrier it bites near n = 250. It holds under (c), and only if all sign states can be made and tested.
- (c) fails in every world with one record and chance in the start. For those use 2.4.

## 4. B6
**4.1 The value 3** [Lean `three_is_possible`]. In `two_or_four` the sign rule of B's mark does not depend on A's question. Yet the line studies influences of A's question. Take two hidden fair signs h, k. A's mark is h. B's mark is h, but k if both second questions are asked. Every single mark is fair, all turns are symmetries, and the correlations are 1, 1, 1, 0: S = 3. So the true list is "≤ 2, 3 or 4". The conclusion survives: with entries 0, +1, −1 a table is quantum only if ordinary [proof: marks tied by certain products have vectors equal up to sign, so they form groups, each with one fair sign].

**4.2 Three wings: symmetry alone gives quantum behaviour** [finite, U within the class]. Class: one two-valued mark for each of two questions per wing, sign rules of the own question, every single mark fair, any hidden influence on the signs.
- All sign rules over three independent signs (7⁶) and all sign lists for certain pairs and triples were gone through. More independent signs give nothing new [proof]. Suppose the only certain products are four triples with an even (or odd) number of second questions. Then there are 16 sign lists: 8 are ordinary, 8 are the GHZ table. **Nothing beyond quantum theory fits.** [Lean `three_wings` for the ordinary half.]
- For all other sign rules each nonclassical list is impossible in quantum theory (exact sign propagation, no numerics).
- So "the sign must be written in" is too strong here: any sign list will do. But it is a coincidence of size. With four wings the same pattern has 256 lists, 16 ordinary, 16 of GHZ type [finite; that the other 224 are impossible rests on Werner and Wolf, memory].
- It avoids assumption (3). It still needs three fresh, independent, unreadable signs per triple. The relative-sign theorem and the finite-speed theorems (three or four parties, literature) apply unchanged. It is not a candidate for natural matter.

**4.3 Orbit preparations.** "All neutral facts can be prepared" is an assumption on access. The report says so late (objection 1). It belongs in the answer.

## 5. The strongest positive road that was overlooked
**Threshold law** [proof in the smooth limit; numerical for finite lists; parts known, memory: Archimedes, Toner and Bacon]. A carrier holds a direction n. A question a meets a *fresh, unknown* direction ξ of the same length. The answer is the sign of a·(n+ξ). The carrier then points along ± a. A hidden runner sets the linked partner to the opposite direction. ξ comes from a finite list of directions, spread evenly.
- In three dimensions the chance is exactly (1 + a·n)/2, because the shadow of a sphere on a line is even. Without a table of chances this gives all repeated questions of one two-level carrier and the whole singlet table, S = 2√2. In the plane the same law gives S = 2, in four dimensions 3.27.
- So the value has a reason: three dimensions and equal length. With a longer ξ the table is weaker, with a shorter one stronger, up to 4.
- The control needs E = 1 three times, hence four parallel questions, hence E₁₁ = 1. The smooth law cannot produce it.
- For one pair the near answer is exactly fair, also for finite lists: only "ξ and −ξ equally likely" is used. But the table is only near quantum: S = 2.94 with 174 directions, 2.82 with 870 and 4350.
- *Bell assumption avoided:* (3). Range: one side must ask after the other's runner has arrived. If both ask before that, S ≤ 2.

**Decisive test, done: it fails as natural matter.** If ξ is matter of the same kind, B can use a carrier with a *known* direction as ξ. His chance then changes from 1 to 1/2 with A's question [finite, exact]. So a law natural enough to explain the value also signals. The cure is a supply that nobody can prepare, and that is again a prohibition by hand. Second gap: one direction per carrier cannot hold the linked states of two carriers in one place, so joint questions and more parties are missing.

**No better road found.** A bounded range can always be bought: a table law with full state lists in each carrier, a fast runner, and the counter of 2.2. It costs about 2ⁿ entries for n carriers, and the table is quantum theory itself. Remaining test for a later candidate: *does one contact, made only from its own kind of matter, serve as question, as supply and as joint question of two carriers without a signal?*

## 6. Sentences to correct
| Where | Replace by |
|---|---|
| B2 §1.1 "Finitely many contents and T, E, R, G exactly: the carrier is a digit" | "Finitely many contents and T give finitely many pure states [Lean, X2]. With E, R, G as well the carrier is a digit [Lean]. The step between the two theorems is on paper." |
| B2 §2, way out "E fails: no state is ever certain of its own question" | "Some pure state has no question without a corner (R). With T a certain question always exists." |
| B2 §1.3 "pairs that behave exactly like two quantum bits" | "single cells that behave like one four-level carrier under all Pauli questions. Carriers in different cells never interact." |
| B2 §1.4 "One place cannot decide the central question … Only parted wings discriminate" | "One group of fixed size in one place cannot decide it. With a fixed number of cells per carrier, growing groups in one place can." |
| B2 §5 P2 "can never be met in one place" | add "for a group of fixed size" |
| B2 §6 "impossible in a reversible law; dead" | "impossible for all patterns; possible for up to M meetings at log₂M bits per cell" |
| B2 C4 "So the restriction needs a law that is linear for this matter" | "If all pairing-keeping contacts occur, no other loss-free contact may occur." |
| B4 §1.3 "Copies are too expensive (exclusion)" | "Copies that never end and split equally are too expensive. If copies may end, four are enough for ever, but then assumption (4) is given up too." |
| B4 §1.4 | add "if frequencies are fixed by the content (no chance in the start), all links are free and the medium holds nothing" |
| B4 §8 proposition | restrict to "no copy ends and all copies are satisfied"; otherwise it is refuted |
| B6 headline "It does not lead to quantum values" | "For two wings it does not lead to quantum values above 2. For three wings with one mark per question it can lead to the GHZ table." |
| B6 §1.1 "S <= 2 or S = 4. Nothing lies between [Lean]" | "S ≤ 2 or S = 4 if the sign rule of a mark depends on its own question only [Lean]; otherwise 3 occurs too. All silent values above 2 are beyond quantum theory." |
| B6 §7.3 "but only with the quantum sign written in" | "in the examples of two wings with several marks the sign was written in; for GHZ triples every silent choice of signs is ordinary or quantum" |

## 7. What stands
None of the three lines contains a natural candidate, and my attack found none. The three exclusions stand within the corrected scopes. **Strongest objection to my own results:** 2.4 leans on a theorem from memory; my own check covers two carriers only. The gain in 4.2 is about perfect correlations of one triple and says nothing about where the signs come from.

Files: `X2.lean` (Mathlib, no `sorry`, standard axioms), `check.py` (own programs, about 8 s, "all as expected").
