# Report A3: can "undoable" become "adds no uncertainty"?
**Answer: yes, if P is also asked beside one further cell and for the limit of repetitions. With P for the isolated pair alone, one question's contact can be irreversible (explicit example).**

| | Statement | Label | Checked |
|---|---|---|---|
| Theorem A3 | 1, LT, one-way contact, b, P(pair), P(limit), recorder not wiped (NW) ⇒ e | theorem | paper; half of L3 in Lean (half.lean) |
| L2 | b, c, P(beside one further like cell) ⇒ NW | theorem | paper |
| Corollary | 1 + LT + 5 (one-way) + for every sharp question a contact with b, c and P ⇒ e, f, and exactly n quantum bits | conditional theorem | paper, then `three_conditions` in Lean |
| CX | Pair of balls, 1, b, c, P(pair), P(limit), joint local readings fix the pair; every recorder start is wiped, rank 6 of 16 | **counterexample** to "P(pair) ⇒ e" for one question and an isolated pair | paper + exact check |

**1.** Proof in three steps: each slice is constant or a symmetry; if neither is constant, anything that fades fades in the cell alone; P for the limit forbids that too. c isn't needed for A3, only to rule out wiping.
**2. Weakest addition found to P(pair) and P(limit):** NW, "whatever the known answer, the recorder's end still depends on its start". Whether every question + principle 5 make it superfluous is open.
**UNEXPECTED.** CX isn't quantum: there P holds even on linked extreme states of the pair although the contact is irreversible. And P with a perfect record forces linked extreme states by itself, so the measure-and-note world is excluded without assuming them.

**3. Comparison with (K)** ("when the answer is known, sharp stays sharp").
| | (K) | P |
|---|---|---|
| Speaks about | four families of sharp products | all extreme states, also linked, one further cell, limits |
| Needs besides 1 and LT | one kept question on EACH side | only b on the cell, and c |
| Strength | **weaker**: with hidden pair numbers it allows a contact that erases them | P forbids that erasing |
| Test from inside | finitely many sharp starts and questions | linked extreme states can't be recognised by one certain cell question |
| Wording | speaks of the record | more general and natural: "full knowledge stays full knowledge" |

(K) is the weaker and better testable one. P is the better general principle.

**Is there a reason from inside?** "Nothing outside has learned anything, so nothing should be lost" isn't a consequence of being inside. In the measure-and-note world 1, LT, 5, b, c hold, there are working observers, nobody outside learns anything, and still differences vanish. So the sentence is an extra law of nature: isolated contacts neither throw dice nor forget.
**Is P just e?** e ⇒ P is one line. P ⇒ e takes 1, LT, b, c and about a page, and fails without the additions (CX). So P isn't a reworded e by a short argument, but given the other premises the two are equivalent.
Five tests: 1 yes ("fully known stays fully known"); 2 no independent reason found; 3 only in the weak reading above; 4 yes, if LT is assumed openly and not taken from Round 2; 5 yes (measure-and-note world). **Label: weaker assumption, not a physical derivation.**

**Attack.** LT carries much: L2, L3, the last step of A3, and f all use it. P(limit) is a real premise: without it g may pass P at every step while the cell fades in the limit; I have no example, and no proof that this can't happen. Limits of pure states are pure in quantum theory, which hides this premise there.

**From memory already published:** pure-to-pure maps of quantum theory (unitary, antiunitary, constant); "atomicity" or "purity" axioms in reconstructions (Chiribella, D'Ariano, Perinotti). The idea of P isn't new; its use for one recording contact is what is shown here.

**Lean:** `partner_kept` (half.lean; propext, Classical.choice, Quot.sound): P one-way, two slices give the partner back ⇒ every sharp partner comes back in a product. Not covered: L1, L2, Q_y=Q, the limit, CX.

**Next step.** A critic for L2 and L3; then Lean for A3, so that the corollary joins `three_conditions` without a gap. Second: settle whether NW follows from P(pair) for all questions with principle 5.
