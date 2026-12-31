# B6. Can a symmetry keep a hidden influence silent?

Research only. Bell assumption avoided in this line: (3), "the far question has no influence on the near answer in time". All others are kept.
Files: `Sym.lean`, `Extra.lean` (Mathlib, no gaps, standard axioms), `census.py`, `lattice.py`, `check.py` (10 s, all as expected).

## Answer
**A symmetry is a natural reason for silence, but only for one question to one pair. For two wings it does not lead to quantum values above 2. For three wings with one mark per question it can lead to the GHZ table (`reviews/X2`).**
1. If a sign symmetry is the *only* protection, each fully specified preparation of a pair has S <= 2 or S = 4, if the sign rule of a mark depends on its own question only [Lean]. Otherwise 3 occurs too [Lean, `reviews/X2`]. All silent values above 2 are beyond quantum theory. For two wings with one two-valued mark per question, such a preparation is ordinary or stronger than quantum, for any number of questions [proof].
2. The symmetry hides the sign of one charge, not the *relative* sign of two charges of one kind. If the relative sign of two carriers can be fixed, silence forces S <= 2, already with separate questions and ordinary notes [Lean].
3. With joint questions that agree with separate ones (the premises of #2118), the class falls to 2, not to 2 sqrt 2 [Lean, given #2118].
4. The smallest explicit law reaches S = 4 silently, but five prohibitions and a fair, fresh, independent sign per pair are put in by hand. Removing any one gives signals.

This is an exclusion for a class. It is not a proof that hidden influence can never be quantum-compatible.

## 1. What S > 2 without signals demands
Setting: definite marks; the start does not depend on the questions; allowed preparations are closed under sorting by records; A asks first. Let d(l) be half the change of B's mark, for hidden state l, when A's question changes: 0, +1 or -1.

- **Permanent fair coin** [Lean; U; core in #2125]. If no allowed preparation signals, then in *every* class sorted by *any* earlier record, d = +1 and d = -1 are equally likely. If S > 2, d is not always 0 for at least one of B's two questions (share of runs at least (S-2)/2).
- So the strongest property X found is: **a hidden sign, present in a share of at least (S-2)/2 of the runs, about which no record ever says anything.** If all records are kept, fresh unknown digits are used up: at least (S-2)/2 per pair on average (#2120, Lean).
- **If every hidden state can be prepared, X is impossible and S <= 2** [#2125].
- **"Every kind of cell can be read" is not enough to exclude X** [finite; C]. In a small world every hidden digit can be read, but the reading puts a fresh digit in its place. With a supply of M digits, S stays 4 and the shortest signalling plan has M + 2 acts (M = 0 to 3). The supply only postpones the end.
- **Reading that empties is preparing** [Lean; U]. Take a law that looks the same with time reversed. OI's form "next = f(surroundings) - before" does. If a known apparatus reads every content of a region and leaves the region and itself in a state that can be prepared, the reversed apparatus prepares every content. So for a time-symmetric law X needs readings that always leave an unknown behind, or cells that nobody can read.

**The dichotomy.** With S > 2 and no signals, the coin is either (a) turned over by a symmetry that turns the marks too, or (b) not protected by any symmetry. Case (a) is section 2. In case (b) exact evenness is a condition on the start and on all apparatus: fine-tuning, as already known.

## 2. Symmetry as the reason
**Setting.** A finite group G commutes with the law and leaves equipment, questions and blank notes alone. A two-valued mark can then only be kept or turned over, so each mark carries a sign rule. An **orbit preparation** fixes everything neutral about the start and leaves the rest to a fair element of G. "Symmetry is the only protection" means: all orbit preparations are allowed. An act that records a neutral fact without changing it makes them available, by sorting.

- **Certain or fair** [Lean; U]. In an orbit preparation, every product of marks is either certain or exactly fair. A single mark that turns is fair, whatever A asks. That is the silence.
- **Two or four** [Lean; U]. S <= 2 or S = 4 for every orbit preparation, if the sign rule depends on the own question only. If B's sign may depend on A's question, S = 3 occurs too [Lean `three_is_possible`, `reviews/X2`]. Reason: three correlations that are not fair force the fourth to be certain.
- **Quantum only if ordinary** [proof; Lean for the main step]. Two wings, one two-valued mark per question, any number of questions. The table contains only 0, +1 and -1. Group questions by their sign rule: products inside a group are certain, products between groups are 0. Quantum theory writes a product as an inner product of unit vectors. If all of these are +1 or -1, the vectors agree up to sign (Lean), so fixed signs times one fair sign per group give the same table.
- **Marks with d values, symmetry = all permutations** [proof; Lean for the count]. Each pair of questions gives "always equal" or "always different". Quantum vectors for k questions shared by both wings plus one further question per wing are mutually orthogonal, so their number is at most d. Then ordinary colours suffice too. Other symmetries on four or more values: **open**.
- **Relative signs** [Lean; U]. Let a second charge of B turn with the first. If no orbit preparation of both together signals through the product of B's two *separate* answers, the near answer does not depend on the far question at all, and S <= 2.
- **Counting** [proof]. A symmetry that acts alike in every cell with q values has at most K = log2(q!) independent sign rules. Among K + 1 pairs some product of answers is neutral, and the argument applies to it. So the symmetry of a homogeneous law protects a bounded number of pairs. Independence for more pairs must come from the start.
- **A neutral start stays neutral** [Lean; U]. The law cannot create a sign. Each pair needs a fresh, fair, independent sign from the start.
- **A separate symmetry at every place does not help** [proof]. If records are neutral under it, it protects nothing they show. If B's marks turn separately for each pair, B cannot compare two of his own answers; they are not records in the usual sense, and the value appears only at the meeting. That gives up assumption (1).

## 3. The smallest laws
**All rules for one contact** [finite]. A half carries +, - or nothing. The link shows the partner's last question. All 531,441 sign-symmetric rules, the same for both partners; question lists of any length; far questions at any time.

| Highest S of the rule | all rules | silent for one pair | silent when B knows one relative sign |
|---|---|---|---|
| 0 / 1 / 2 | 88,209 / 128,304 / 198,288 | 729 / 168 / 64 | 729 / 36 / 36 |
| 3 | 93,312 | **0** | 0 |
| 4 | 23,328 | **32** | **0** |

In all 32 the question takes the whole charge away. So the second question is excluded only because nothing is left, and asking again gives nothing.

**A law on a grid** [finite]. Reach two cells per tick, every cell the same rule, not reversible. A's question sends a hidden runner, one cell per tick. Its charge is A's sign, turned over if s = 1. B's half shows its own sign for x and the runner's charge for p. The far question exists only as the *relative* sign of two charges.
- S = 2 if B asks before the runner arrives (tick 1 or 3), S = 4 afterwards (tick 4 or 6). In a law of finite reach the far influence always shows such a limit.
- All 3,905 plans of up to five acts on two pairs are silent. Decisions add nothing, because each branch is one of these lists. Acts are applied as a timetable; the self-moving apparatus was not built.
- Quantum test: S = 4 is rejected. If a share w of the pairs is linked, the table is (1, 1, 1, 1-2w), quantum for no w > 0. **At w = 1/4 it is exactly the mandatory negative control.** So this symmetry does not reject the control; it produces it.
- A share 0.707 of linked pairs, the others with unrelated signs, gives 2 sqrt 2 with a quantum table. The share is chosen by hand, and whoever can read "linked or not" is back at 4 [proof].

## 4. What would stop at the quantum limit?
| Added to the symmetry | Result |
|---|---|
| nothing | 2, 3 or 4 |
| comparison of two carriers that shows their relative sign and spoils nothing | 2 |
| comparison whose second note is a coin toss | 4 can remain (#2126) |
| two equal pairs, two joint questions that agree with separate ones (#2118: S squared <= 8) | 2 |

- The last row holds for true and for untrue comparisons, since #2118 does not ask for truth. The control is then rejected, but so is every quantum pair with S > 2.
- **What the class leaves open.** Answers made of several marks, answers that depend on decisions, and three or more wings. The game of nine questions and the 2.5 of #2119 live there. They need many independent sign rules that depend on the question.
- If every shift of the hidden digits is a symmetry, the law is additive in those digits, given the neutral ones [Lean]. The quantum sign must then sit in the neutral part, that is in the link rule. In #2119 it was written there by hand.

## 5. How much is set by hand
| Set by hand in the grid law | If removed (two pairs, up to three acts) |
|---|---|
| the empty half still swallows the runner | signal after 1 act, certain |
| nobody stands in the runner's way | signal after 1 act, certain |
| the question destroys the other answer | signal after 2 acts, certain |
| a half's own two charges cannot be compared | signal after 1 act once the runner is there, certain |
| two halves cannot be compared | signal after 3 acts, certain |
| each pair has a fair sign | a bias of 1/10 gives an advantage of 1/10 |
| signs of different pairs are independent (no source used twice) | signal after 2 acts, certain |

- **The fifth line is the decisive one.** Both wings show their results only through *relative* signs: A's mark times B's. So the law must contain a contact that compares two charges. Used on two carriers instead of two notes, the same contact gives the signal. A rule that looks only at the content of a cell makes no difference between them.
- **A small change of the law** [finite]. Of 1,536 one-entry changes of the 32 good rules that keep the symmetry, 192 stay silent and 64 also stay above 2. Of 1,536 that break it, none stays silent.
- In a reversible law the destroyed answer would still be somewhere and would need its own secrecy.

## 6. Mechanisms examined (all avoid assumption 3)
| Mechanism | Does it follow from the dynamics? | Verdict | Killer |
|---|---|---|---|
| One sign symmetry and a link | fairness of a single mark: yes. Rest: no | 2, 3 or 4; one pair only | relative sign of two carriers |
| Separate symmetry at each place | yes | protects no record | answers become incomparable |
| Shifts of hidden digits (additive hidden part) | independence yes, but unreadable cells no | 2 or 4 per preparation | #2125: repeated question, second link, true comparisons |
| Hidden runner faster than visible carriers | delay: yes | 4, or 2 if asked early | catch the runner; for any finite speed the known results for 3 or 4 parties |
| Read digits replaced by fresh ones | replacement yes, fresh supply no | postpones the signal | supply of M ends after M + 2 acts |
| Larger symmetry, d values | fairness yes | no quantum gain for full permutation symmetry | orthogonal vectors |
| Reversal of time | yes | works *against* secrecy | reading becomes preparing |

## 7. Strongest objections to these results
1. **"Every neutral fact can be prepared" is a strong premise.** Without it the theorems say nothing. A law might hide neutral facts too. But then the symmetry is not the reason, and a second reason is needed.
2. The relative-sign theorem needs a comparison that leaves the link intact. A comparison that disturbs escapes it. The disturbance then needs its own hidden sign, and the question returns one level down.
3. The class does not cover several marks per answer or three wings. There quantum-compatible and nonclassical behaviour protected by signs exists, and in the examples of two wings the sign was written in. For GHZ triples every silent choice of signs is ordinary or quantum (`reviews/X2`).
4. The grid law has roles (A's half, B's half) written in and is not reversible.
5. That silence needs fine-tuning is known in general (Valentini; Wood and Spekkens) [memory]. We found no source for "two or four" in our records; novelty was not checked.

## 8. Recommendation
**Stop this line for two wings with single marks.** It meets the owner's second and third endings within its class: an exclusion theorem, and hand-tuning for what remains.
If depth is wanted, one proposition: *a homogeneous law with finitely many values, whose hidden part has an independent sign symmetry at every place, and in which every contact available for notes is also available for carriers, has a local hidden model for all silent preparations, also with several marks per answer.* Smallest case: the game of nine questions with four cells. Smallest counterexample looked for: a neutral link rule that wins it and that follows from the symmetry and not from a table. Stop at a proof, at such a rule, or when the sign has to be written in.
