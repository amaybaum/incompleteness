# Rival worlds against Result V
R, 28 December 2026. R3, R4: folders of Rounds 3 and 4.

**Short names:** P1 exact questions; P3 a sharp cell is linked to nothing; P5 a contact acts on a linked pair as on a pair alone; Rec a perfect record for every sharp question; Undo it can be undone; F1 strong links; F2 three balanced questions; Count the two rules (one hypothesis in Lean).
Plain entries: proved in Round 3 or 4 (see source). * = **new, unchecked**.

## 1. Worlds
| World | What it is | Breaks | Still satisfies | How checked | Source |
|---|---|---|---|---|---|
| Real quantum bits | quantum bits with real numbers only | **F2 only** | all else; Bell value 2√2 | paper with critics | R4 K2-V5; Q5/K/GATE1 |
| T, 3 numbers | bits whose sign is a direction in space; pairs hide a direction | **F1 only** | all else | paper with critic; exact for 3 cells | R3 D P7, K2-V3; R4 D §1 |
| T, 4 numbers | the same | F1 only* | all else | paper with critic; exact for pairs | R4 D §2, K1-V3 |
| T, 2 numbers | the same in a plane | F1, F2 | all else | paper with critic | the same |
| Y | quantum bits of which only Z and X can be read | P5, F1*, F2* | P1, P3, Rec, Undo | failure of P5 exact, rerun by K1; the rest paper | R3 B T5; R4 D §6 |
| R | real quantum bits with a tag that contacts overwrite | Undo, F2*, Count* | P1, P3, P5, records | paper with critic; exact in part | R3 A R, K2-V6 |
| H | quantum bits whose linked pairs may carry a flag that contacts clear | Undo, Count* | P1, P3, P5, records, F2 | paper with critic; exact in part | R3 D P8, K2-V5 |
| F | quantum bits; three cells share a hidden number | Undo when linked, Count* | P1, P3, P5, records, undoing of a free pair, F2 | paper with critic | R3 D P5 |
| Classical bits | two sharp states | P1 (a segment), F1, F2 | P3, P5, undoable records, Count | known | R3, R4 |
| Real three-state systems | real matrices with three distinguishable states | P1, in several clauses | P3, P5, Rec, Undo; F1*, F2* | paper, second reader | R4 D2 §4, C verdict |
| Idle hidden sign | quantum bits; a pair may carry a sign that no law touches | P3, Count* | P1, P5, Rec, Undo, F1, F2 | paper, one author | R4 D2 §4 |
| One-question bits | real bits, one flip contact for one question | Rec for every question, F2 | P1, P3, P5, F1 | paper, one author | R4 D2 §4 |
| Controlled by nothing | real bits whose contacts do nothing | Rec, F1*, F2, Count* | P1, P3, P5 | paper, one author | R4 D2 §4 |
| Round cells without links | three numbers; only mixtures of separate cells | Undo, F1 | P1, P3, P5, records, F2, Count; single-cell readings are enough | paper, one author | R4 D2 §4 |

**Three more worlds of Round 3**
| World | Breaks | Remark | How checked |
|---|---|---|---|
| E, copying cells | Undo, F1* | a record is "read and copy"; single-cell readings are enough | paper; K2 only read it |
| Leaking quantum bits | Undo, by any small amount | the states **are** those of quantum bits: no counterexample to the conclusion. | paper with critic |
| Smooth cell x⁴+y⁴+z⁴ ≤ 1 | Undo | F2 holds (three axes)*; Count holds*; whether F1 holds for one of its records: **not examined** | paper with critic K1 |

**Reasons for the starred entries**
- *Y.* Its cell is a disc, so two of three lines are within 60°: F2 fails. After g_a on x⊗r the part between a and a′ has exactly one Y in every term, and Y can't be read. What is visible is e_a(x) a⊗r + (1−e_a(x)) a′⊗r′, a mixture: F1 fails.
- *H, F, R, idle sign.* The flag, number, tag or sign shows only in a special joint reading, never after contacts in single cells. So two states that differ in it are "never told apart", yet different: Count fails.
- *Real three-state systems.* Three real unit vectors with squared overlaps 1/2 exist: their table of products has determinant (√2−1)/2 > 0. The contact |a⟩⟨a|⊗1 + (1−|a⟩⟨a|)⊗O makes a linked pure state from separate ones.
- F1 is formally false in every world without undoable records (R, H, F, E), since it asks for one. Without that clause it holds in H, F and R.

## 2. Hypotheses
| Hypothesis | Where the proof uses it (steps of A3, theorem 5 = step 1 of the plan) | A world that breaks only this one |
|---|---|---|
| P1 | everywhere | real three-state systems (P1 as a whole; Count not checked there). For no single clause |
| "not a segment" in P1 | directions n with e_a(n)=0 exist | none possible: F2 implies it (INVENTORY) |
| P3 | from a certain answer to a product: in every step | **none known.** Idle sign also breaks Count |
| P5, given results on the other cells | theorem 5, steps 1, 4, 6; half turns; groups | **none known.** Y also breaks F1 and F2 |
| P5 with cells left unread (`Coherent.part`) | theorem 5, step 1 (one further cell); groups | **none known**, never examined |
| Rec keeps the statistics | U, U′ exist | **none known**, never examined |
| Rec is perfect | V r = −r; disagreement 0 | **none known.** "Controlled by nothing" breaks F1, F2, Count too |
| Rec for every sharp question | word of theorem 5, step 2; round cell | **none known.** One-question bits break F2 too |
| Undo, free pair | one-to-one h(n); U, U′ symmetries | **none known.** Round cells without links and E break F1; H and R break Count. Smooth cell: F1 open |
| Undo, linked | word in step 2; half turns on hidden numbers | **none known.** F breaks Count too |
| F1 | theorem 5, step 5: gives the blank start | **T with 3 or 4 numbers** |
| F2 | theorem 6: at least three numbers | **real quantum bits** |
| Rule 1, every contact can be undone | theorem 7, group of pair laws | **none known** as a full world. An example with pairs only exists; groups not checked |
| Rule 2, counting | theorem 7, last step | **none known** as a full world. The same example, without its two extra contacts |
| Only cells | last step | quantum bits plus further systems; only the statement about those systems fails |
| Labels, finite count, closed bodies | throughout | **none known**, never examined |

## 3. Where the evidence is weaker than it looks
1. **Only F1 and F2 are known to be needed**, each by one world, and principle 1 as a whole with a reservation. For P3, P5, records, undoing and the two rules we don't know whether Result V needs them.
2. Rounds 3 and 4 said "H, F and R show that undoing doesn't follow". That is right, but all three break the counting rule too, so they don't show that undoing is needed in Result V. Without their never-seen parts, ordinary (H, F) or real (R) quantum bits remain.
3. A3 names world Y for P5. Y breaks both facts too, so it doesn't show that P5 is needed.
4. In Lean every fitting symmetry of the pair counts as a contact, available or not. One-question bits, "controlled by nothing" and leaking bits then have all contacts of real or complex quantum bits and are no counterexamples.
5. **No rival world is checked in Lean.** 
6. Idle sign, one-question bits, controlled by nothing and round cells without links rest on one author without a critic.
