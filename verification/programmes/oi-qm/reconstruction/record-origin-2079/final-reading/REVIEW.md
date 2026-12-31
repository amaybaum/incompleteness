# Final reading, round 3

I took no part in the round. I read the five texts in `OUT/`, the critics' verdicts 2 to 5, all reports, parts of the proofs, and the Lean sources by eye. I ran nothing.

**Overall.** The main answer ("no, not by itself"), the three Lean statements, and "no physical derivation" are supported. Rows 1 to 8 need a change before publication: each is a sentence that is wrong or stronger than its evidence. Rows 9 to 20 are smaller. Short names: AS = ASSESSMENT.md, LE = LEAN.md, CO = CORRECTIONS.md, LI = LITERATURE.md.

## A. Must be changed

| # | Place | Problem | Evidence | Proposed wording |
|---|---|---|---|---|
| 1 | AS, Labels, "Blank start from joint readings: weaker assumption"; also AS, answer 1 | The label is the wrong way round. The critic says the new assumption is **stronger** than the blank start it replaces. Real quantum bits have a blank start but fail joint readings. | K1 V2: "LT is strictly stronger than d given the rest"; K1 V3: "strictly stronger than d"; V2 label for 2.9: "Assumption traded, not a physical derivation" | Label: "one assumption traded for another, stronger one; not a derivation". Answer 1, add: "This isn't a saving: the new assumption is stronger than the one it replaces." |
| 2 | AS, Labels, "Three conditions": "so neither list is weaker than the other" | Misleading. The Lean proof derives all six principles from the three conditions and then applies the six-principle theorem. So every world that meets the three meets the six. The converse isn't in Lean. "Doesn't contain the assumption" doesn't give the "so". | `CellsFew.lean`: `Full.six` gives `Principles W`; `three_conditions` ends with `six_principles P Z`. K1 V2: "a shorter list, not a weaker one" (K1 V3 is looser: "in general wording") | "sufficient conditions, not a derivation. The list is shorter than Round 2's, not weaker: the three conditions imply the six principles (Lean). Whether the six imply the assumption about joint readings for every system isn't shown." |
| 3 | AS, answer 2 | Hypotheses are missing that CO itself says must be named: principle 5 and the exchange of cells. Also missing: undoing when linked, statistics kept, a world made only of these cells. "Quantum bits" means states and one-cell probabilities, not laws. | CO row "Three conditions (2.11)"; K1 V3 3a and 3e ("'three conditions' is a bundling, not a count"); `Plain`, `Contact.natural`, `Regroup`; K2 V4 5.2 | "**Three conditions are enough** for the states and one-cell probabilities of any number of quantum bits (Lean): exact yes/no questions; joint readings of single cells that reveal everything; and for each such question a contact that keeps its statistics, records it perfectly and can be undone, also when the cells are linked. Each condition is a bundle. The frame adds: a world made only of like cells, which can be listed in any order; and a contact acts on a linked pair as on a pair alone (principle 5)." |
| 4 | AS, "Undoing needs links. In a world where cells can't be linked, no record can be undone." | False as worded. Classical bits can't be linked, and their records can be undone; the table on the same page says so. Principles 1 and 3 are needed. | D P2: "Principles 1, 3; … contact with b, c, e … (D>=2)"; K2 V2 3.12 | "If a cell meets principles 1 and 3, a perfect record that can be undone needs links between cells. (Classical bits don't meet principle 1.)" |
| 5 | AS, "A lasting copy forbids undoing … the exact case is in Lean" | Two faults. The exception of the classical bit is missing, although CO lists it. Lean covers only three independent sharp states; the case of one question (a and its opposite) and the bound are on paper. | CO row "A, lasting copy"; K2 V2 3.7: "exact case Lean for a, b, c independent …; a, a' and the bound: paper"; A REPORT, Lean section | "If a cell isn't a classical bit and a copy of the answer stays behind outside the two cells, the contact can't be undone. Lean covers the exact case for three independent states; the case of a single question and a bound for small leaks are on paper." |
| 6 | AS, six requirements, row b: "exchanging the two cells passes everything else" | Wrong: the exchange fails d. The recorder always takes over the cell's state, so no start stays blank. | K1 V3 3d: "It has a, c, e, f and 5"; C REPORT, table row b: "Swap of the cells has c, e, f, not b, d" | "Assumed. Without it, exchanging the two cells passes a, c, e and f (d fails too)." |
| 7 | AS, table of worlds, F: "f only"; same for H: "e" | F also fails principle 4, and joint readings don't reveal everything there. H also fails f; indeed no recording contact in H can be undone. | D REPORT table row F, column 4: "-"; D P5: "4 fails"; K2 V5: "no contact with b and c can be undone at all" | F: "f only, among a to f; also principle 4. Joint readings don't reveal everything." What holds: "a to e for the isolated pair; principles 1, 3, 5". H: "e, and so f; no recording contact can be undone, although contacts add no uncertainty …" |
| 8 | AS, table of worlds, "Leaking quantum bits" | An essential limit is missing. The world breaks e only for the contacts it makes *available*. In the Lean frame every symmetry of the pair's states counts as a contact, so there this world does **not** break principle 2. D says so; OUT doesn't. | D REPORT, opening "Caution: … real bits … and Q_eps don't break principle 2 in the Lean sense … E and F do break it there" | Add under the table: "In the row on leaking bits, 'fails' refers to the contacts available in that world. The Lean frame counts every symmetry of a pair's states as a contact. In that sense this world isn't a counterexample; E, F, H and T are." |

## B. Should be changed

| # | Place | Problem | Evidence | Proposed wording |
|---|---|---|---|---|
| 9 | AS, answer 3 and row e | "Never turns a fully known state into a mixture" leaves out the strong parts: also beside one further cell, and in the limit of repetitions. With the plain sentence alone there is a counterexample (one question, isolated pair). CO names these hypotheses. | CO row "A, undoing (A3)"; K2 V4 5.2, 5.3; `Clean.known`, `Clean.known_beside` | Add: "This must also hold beside one further cell and in the limit of many repetitions." In row e: "'adds no uncertainty' (as defined in point 3)". |
| 10 | LE, result 1 | Hypotheses missing: exact questions, a sharp cell is linked to nothing, and the contact keeps the question's statistics. `blank_of_trace` doesn't assume joint readings at all, only that one trace stays visible. | `blank_of_local (X : W.Exact) (hU : W.Unlinked) … (keep …)`; `blank_of_trace … (tr : ∃ x …)` | "Assume exact questions, principle 3, and joint readings that tell the states of a pair apart. Then a contact that can be undone, keeps the statistics of its question and records it perfectly from one sharp start has another sharp start from which it records nothing (`blank_of_local`). `blank_of_trace` needs only that what the cell loses shows in some joint reading." |
| 11 | LE, row 2 and results 2, 3 | Row 2 should name exact questions for principle 3; principle 4 is worded through records, so it presupposes them. Results 2 and 3 use `Regroup` and principle 5 but the table doesn't say so. | `unlinked_of_exact (X …)`; `covert_of_LT … (G : ∀ {a}, W.Sharp a → Record X a)`; signature of `three_conditions` | Row 2: "Under the same assumption for a cell and any system, exact questions give principle 3; and principle 4, which is worded for worlds with records, holds automatically." Results 2 and 3: add "(with `Regroup`)". |
| 12 | LE, `Plain` | It doesn't say that the contact on a *linked* pair can be undone too (requirement f), nor that it is onto. Principle 5 holds given results of one-cell readings. | `Contact.ext` is a `≃ₗ` with `ext_mem … ↔` | "a contact that maps the states of the pair one-to-one onto themselves …; it is also available, and can also be undone, when the pair is linked to anything. Given any result of one-cell readings there, it acts on the pair as on the pair alone (principle 5)." |
| 13 | LE, `Clean` | "And so do those of the pair and one further cell" reads as if limits were included there. Lean asks for one use only. | `known_beside` has no limit | "States of the pair and one further cell that aren't mixtures stay unmixed under one use of the contact (`known_beside`)." |
| 14 | LE, "Reviewed by" for `clean_iff_plain`, `clean_hold` | K1 is both author and reviewer, so no second person has reviewed them. The last line of LE admits the authorship. | LE last line; K1 V5 (`Eqv.lean`) | "written by K1; checked by Lean, no second reviewer" |
| 15 | LI, rows "Joint readings of single parts", "Nothing hidden beyond pairs", "Laws that keep unmixed states unmixed" | "Not found" is defined as "not in these searches", but LIT.md has no search on these three subjects. K1 and K2 only say "not known to me". | E/LIT.md: table and consequences contain no such row | Replace the entries in the last column: "not searched; not known to the critics". Say in the introduction which rows were searched. |
| 16 | LI, row on worlds with all no-signalling links | A close paper that E found is missing. | E/LIT.md row 3: Kleinmann 1402.3583 "already treats cells given by any norm and reports strong post-quantum correlations in toy models" | Add to "Known": "Kleinmann 1402.3583: cells of any norm shape, with post-quantum links in toy models." |
| 17 | AS, table of worlds, E: "Checked by K2" | I found no verdict on world E itself. K2 checked A's related world (3.3) and cites E as stronger; K1 confirmed the same kind of contact in 2.8. | K2 V2, row 3.3; K1 V2, row 2.8 | "K2 (a close relative; E itself read only)", unless K2 confirms a full check. |
| 18 | AS, "Most of principle 1 follows" | CO asks for two additions that are missing here: more than one state, and all of principle 2 including the blank start, for every question. | CO row "E, E1 (2.5)"; K1 V2 2.5 | "…: a cell has more than one state, one exact question for each boundary state, all of principle 2 (blank start included) for each of them, principles 3 and 5, and exchangeable cells. These already make the cell round." |
| 19 | AS, "Where the distinction goes" | (a) The helper result also needs: reversing a cell twice does nothing, also when it is linked; repetition and limits; any two cells can meet. (b) "No helper that is returned unchanged gives one" holds for laws built from contacts and turns. (c) K1 checked the result; B proved it. | K1 V4, 4.2 and 4.3; CO row "D, world T" | "If it can only be found in pairs, one helper cell gives a blank recorder, under some further conditions (paper, B, checked by K1; for states made from products). If it is hidden deeper, as in world T, no law built from contacts and turns that returns its helpers unchanged gives one." |
| 20 | CO, last sentence on world H ("says nothing about worlds without such states"), and AOPEN | A's fourth report gives a world for exactly this case (tagged real bits). It was under review while I read. | A/REPORT4.md, world R; K2/STATEMENTS6.md exists, no verdict seen | Update together with AOPEN once the verdict is there. If confirmed, state its limit: two-number cells only, and a joint reading must see the tag. |

## C. Can a reader without background follow ASSESSMENT.md?

Not yet. The tone is neutral, the spelling is British and the sentences are short. But the principles are never stated, although nearly every row refers to "principles 1, 3, 5", "4 and 6". Unexplained words, most important first:

- principles 1, 3, 4, 5, 6; "exact question"; "sharp question", "sharp start"
- cell, recorder, contact, record, linked, helper cell
- "joint readings reveal everything"; mixture; "fully known state"
- "condition 2", "point 2", "result 3" (`result 3` in row f is a number from LEAN.md)
- Bell value; "links that don't signal"; "phase"; "hidden sign"; "real quantum bits"
- "bits that carry a direction …, any number of directions from 2 up" (what is meant is one direction in a space of any dimension from 2 up)
- "patch of questions"; "half turn"; "Nothing fades", "undo test", "no recorder works from every start" (they appear only in the table of labels)
- "Layer"

Proposed section after "The answer":

> **Words.** A *cell* is the smallest system; all cells are alike. A *mixture* is a state in which chance decides between two different states; a state that isn't a mixture is *fully known*. A *sharp* state lies on the boundary of a cell's set of states: some yes/no question about it has a certain answer. A *contact* lets a cell and a second cell, the *recorder*, act on each other; it makes a *record* if the recorder afterwards shows the answer. Two cells are *linked* if their joint state isn't just one state for each. *Joint readings reveal everything* if two states of a group of cells never differ without some comparison of single-cell answers showing it. The *Bell value* measures the strength of links: 2 without links, at most 2.83 in quantum theory.
>
> **The six principles of Round 2.** 1: every sharp state has an exact yes/no question of its own, with one opposite state. 2: such questions can be recorded (a to f below). 3: a sharp cell is linked to nothing. 4: what does nothing to a free cell does nothing to a linked one. 5: a contact acts on a linked pair as on a pair alone. 6: some half turn of a cell is one step done twice.

For world T: "bits in which the hidden sign plus or minus is replaced by a direction in a space of 2 or more dimensions".

## D. Checked and in order

- "No argument that uses only 'there are observers inside' can give principle 2": supported by T (d) and E (e); no physical derivation: both critics agree.
- World T: numbers of cells and dimensions, failure of d alone, and the caveat on principles 4 and 6 (K2 V3).
- World H: caveat on flags and observers. Smooth cell: 2^(7/4) = 3.36 and what holds (K1 V2 2.8).
- Independence of the three conditions, with the classical-bit caveat (K1 V3 3d).
- LEAN.md on `Exact`, `Notes`, the conclusion of `three_conditions`, and `clean_iff_plain` agree with the sources. None of the nine files contains `sorry`. Their total is 2082 lines.
- The CORRECTIONS rows agree with the verdicts, apart from row 20. Not recorded there: K1's correction to 2.8 (the smooth cell's contacts aren't contacts in the Lean sense; principle 4 holds only in a natural reading) and K1's correction to 2.6 (needs more than one state). Both could be added.

## E. Not checked

- No Lean run and no program run; the axiom lists are taken from the critics.
- The Lean proofs themselves; I compared statements and hypotheses only. Not opened: `Mutual.lean`, `und.lean`, `nofade.lean`.
- The paper proofs of A, B, C and E beyond the passages quoted.
- That `clean_conditions` is word for word the statement K1 reviewed under the earlier name.
- Any paper cited in LITERATURE.md; results of Rounds 1 and 2; A's fourth report in substance; the links and folders in README.md.

# Second reading

Read again: ASSESSMENT.md, LEAN.md, LITERATURE.md, CORRECTIONS.md; new: K2/VERDICT6.md, A/REPORT4.md, A/PROOFS4.md. Nothing was run.

**Settled:** rows 1 to 20 are all applied, and the two extra corrections (2.6 and 2.8) are now in CORRECTIONS.md. World R in the table, in "Can the assumption about joint readings be weakened?" and in CORRECTIONS.md agrees with K2's sixth verdict, including its limits (two numbers per cell; a special joint reading must see the tags).

**Remaining or new, most serious first:**

| # | Place | Problem | Evidence | Proposed wording |
|---|---|---|---|---|
| 21 | AS, Words, principle 4: "a procedure with contacts that does nothing to a free cell …" | Wider than the Lean statement, which speaks of half turns only. AS later says principle 4 "follows (Lean)"; that holds only for the narrow form. My own proposal was too loose here. | `Principles.covert`: "a sequence of half turns"; K2 V6: principle 4 "speaks of half turns only" | "4: a sequence of half turns that does nothing to a free cell does nothing to a linked one." |
| 22 | AS, open question 1 | Two questions are merged. Leaving out unnoticeable parts is open **in general**, not only for three numbers. The question on three numbers is another one: whether "every state is made from products" is then enough. | A/REPORT4 "in general **open**"; K2 V6 6.1 and 6.4 | "1. For cells with three numbers: if every state is made from products by the laws, does 'adds no uncertainty' give undoing? 2. If parts that nobody inside can ever notice are left out, does it give undoing in general?" Renumber the rest. |
| 23 | AS, "'A law that gives back every product …' is enough for this step" | The other premises are missing. Principle 3 is now a separate one, and the rule must also cover limits of laws. | K2 V6 6.2 and 6.3: "together with 1, 3, 5, b, c, P"; "a law, or limit of laws" | "'A law, or a limit of laws, that gives back every product of sharp cells does nothing at all' is enough for this step, together with principles 1, 3 and 5 and a contact that keeps the statistics, records perfectly and adds no uncertainty (paper, checked by K2)." |
| 24 | AS, answer 1 | It reads as if joint readings alone gave the blank recorder. | `blank_of_local`; LEAN.md, result 1 | "**The blank recorder follows from exact questions and the rest of principle 2, if joint readings reveal everything** (Lean)." |
| 25 | AS, "A helper that isn't returned proves nothing" | The second sentence is hard to follow ("even a third linked cell"). | K2 V3, A | "If a helper may stay linked to the recorder, the recorder can look blank although the record is only blurred, not absent." |
| 26 | AS, open question 3 | Joint readings already exclude world T, so the question as worded has an answer. | K2 V3, C | "Which plain fact, with a reason from the position of an observer inside, excludes world T …?" |

**Not checked:** the figures in the resources line; the generation of all real turns in world R (K2 cites it as known).

**Verdict:** can be published after rows 21 to 23. Rows 24 to 26 are recommended.
