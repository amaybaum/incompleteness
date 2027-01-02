# Overall assessment: can a record be readable but not copyable?

**Research record. Draft, not for merging.** No manuscript, premise or status change. A1 stays retired.

Rule: the rounded rule on Z³, unchanged, with q = 2 values per cell unless stated otherwise. A cell's complete state is its value on both time slices. Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

This report replaces the first reports in `record/` wherever they differ. Quantum no-cloning, the Born rule and restrictions on knowledge were not assumed anywhere.

## 1. Answer

**No unavoidable limit on copying was found, and there are decisive counterexamples to the candidates tested.**

1. With exactly known surroundings the rule copies complete states. A device with two auxiliary cells keeps the original, makes two exact clones and then returns the whole world to its start [Lean for the clones, finite for the return].
2. The restriction of COPY-1 belongs to the additive rule. In the rounded rule half-known surroundings do not enforce it [Lean, found twice].
3. The conditions for sustained observation do not limit copying by kind of question. They limit how much can be *kept*.
4. A limit by kind does occur in single devices, but one more cell removes it.

So this route does not yet connect the limits of an observer to quantum mechanics. It narrows where such a connection can come from (section 7).

**Not decided:** whether *every* finite region can be copied. Blocks up to 3×3×3 can.

## 2. Copying with exactly known surroundings

| What | Result | Tag | Weakest point |
|---|---|---|---|
| Classical bit, read by two pointers, each used | positive control; returns at tick 12 | [finite] | – |
| Complete state of one cell | two exact clones at tick 4, original kept | [Lean] `keep` | one cell |
| Any pattern on a rectangle of any size | two disjoint parts determine it at tick 3, whatever the rest of the world does | [Lean] `plane`, `determined` | flat patterns; needs a decoder; the original is not restored |
| All 2⁵⁴ states of a 3×3×3 block | two disjoint parts determine every state; two different apparatuses do it | [finite], two programs for the first | needs a decoder; everything is scrambled afterwards |
| One cell with q ≥ 3 values | two disjoint parts determine the state at tick 2 | [Lean] `AnyQ` | needs a decoder |

**Different kinds of copying are not the same result.**

| Device | Answer present twice | State determined twice | State itself present twice | Original kept |
|---|---|---|---|---|
| Positive control | yes | no claim | no | world returns |
| One cell, two auxiliary cells | yes | yes | yes, two clones | yes |
| Rectangle | partly | yes | no | no |
| 3×3×3 block | no claim | yes | no | no |

A clone has the same state as the original. It behaves the same later only in the same surroundings.

**The open gap.** For blocks of every size the question is reduced to one statement about known patterns: can incoming plane pulses sweep every finite pattern away? This held for all 255 patterns of a 2×2×2 block [finite] and for 71 of 71 random patterns of a 3×3×3 block [numerical], checked near the block only. For 4×4×4 no working case was confirmed. No counterexample is known. Even then a further step is needed, because the reduction gives a separate tick for each pair of states [proof].

## 3. Copying with partly known surroundings

| Known about the apparatus | Rounded rule | Additive rule |
|---|---|---|
| everything | complete states are copied | complete states are copied (COPY-1) |
| at most one slot per cell, well chosen | the complete state is copied; all other slots of the world are arbitrary [Lean] | never two non-commuting questions (COPY-1) |
| only the newer slots | no exact copy of anything at ticks 1 and 2 [proof] | – |
| nothing | nothing is copied, not even a classical bit [Lean] | the same |

- **Well chosen matters.** In a row of six cells only 4 of 1,024 choices work for one position of the source, and none for two others.
- **Reason.** Rounding hides a single unknown neighbour. A pointer can therefore read a cell without pushing its own unknown value back. In the additive rule influence always runs both ways.
- **Where half-knowledge could come from is open.** The dynamics was not found to produce it. Limited noise in quiet surroundings never leaves its box. In random surroundings both slots are lost together.
- For q = 3 two disjoint parts hold the state and one yes/no question about it [finite]. The full case on Z³ is open.

## 4. What copying costs

**One budget** [Lean, `record/C`]. For any reversible step, what separate parts know about a question adds up to at most the information in the question plus the readiness of the apparatus. A second copy of N bits needs at least N exactly known bits. This covers one tick and is a necessary condition only.

**Paid separately in two worlds** [Lean for the splitting, proof for the price]. The two time slices of a cell lie in two halves of the lattice that never influence each other. If the halves are prepared independently, copying the comparison of the two slices already copies both slices. The first report claimed that the price depends only on the amount of information. That is false on Z³.

**A device that returns keeps nothing** [proof]. When a closed device has returned exactly, everything outside the source is the same for all inputs. It has no lasting record. Copies made in between exist for a limited time only.

**So sustained observation has two forms with different prices:**

| | Fresh known material | What remains |
|---|---|---|
| Read, use the answer, return | none is used up while the device runs undisturbed | no lasting record |
| Read and keep every answer | needed in every round | the record |
| Repair exactly against E possible faults per round | at least E states per round (`outside_pays`) | repaired memory |

A shortage of fresh known material limits all of this, for ordinary records as well. That is a classical limit.

## 5. A limit by kind of question, and why it is not enough

Four cells in a row carry two bits a and b. Everything else is exactly known and quiet. Each of a, b and "are they equal?" is held by two disjoint parts at some tick. The pair is never held twice, at any tick, for any parts and any decoders. The device returns every twelve ticks [Lean, `record/X1/Types.lean`].

- It needs no shortage of material and no ignorance.
- It is due to the wiring. One more excited slot at one of 58 nearby places makes the pair copyable [finite]. A five-cell device copies the pair and returns just as well [finite].
- It is not hidden: the pair can be read together from the whole device. So the average-success bounds of 75 % and 85 % for hidden comparisons play no role here.

## 6. Dynamics or preparation?

| From the dynamics | From preparation or assumptions |
|---|---|
| two halves of the lattice that never mix; a clone needs the right parity of distance and tick | which slots are known |
| rounding hides one unknown neighbour | half-known surroundings |
| confinement in quiet surroundings (q = 2) | completely random surroundings |
| at q ≥ 3 one neighbour cannot show a full value in one tick | the number of cells in a device |
| a device that returns exactly keeps no record | noise in one half of the lattice only |

If one half of the lattice is known and the other is completely random, questions about the first half can be copied and questions that depend on the second never can, for ever [proof]. This is ignorance of an unrelated half. It is not a readable state protected from copying.

## 7. What follows for the search [reading]

- A physical ban on copying that rests on the rounded rule *alone* is not supported. The rule copies too well once the apparatus is known.
- A limit by kind of question must therefore come from a condition on the apparatus that **every** observer shares and that no additional cell can remove. COPY-1 shows that such a condition can work, in the additive rule.
- Two candidates remain worth testing. First, a derived reason why matter that has been running for a long time is only partly known to itself. Second, large q with weak signals, where averages obey a linear wave law: a COPY-1 type limit might return for averages, although it fails for single cells. Neither has any result yet.

## 8. Recommendations

1. **Stop looking for a copying ban in the bare rule with known apparatus.** The remaining gap (every finite region) is of mathematical interest and has lower priority.
2. **Next question:** can an observer built from the same matter supply itself with known cells for ever, and what does it know about them? This joins the open question of #2143 (fresh signals) with the condition that COPY-1 needs.
3. **Test the case of large q and weak signals** as a small separate step, with COPY-1 as the control.

No premise change is recommended. Nothing here is ready for the manuscripts. The release texts checked for this report contain no statement on copying that would need a correction.

## 9. Checks

- All Lean files compile with the standard axioms only and contain neither `sorry` nor `native_decide`.
- Three investigators worked independently. Lines B and C found the half-known counterexample separately. Two opponents attacked all lines (`record/X1`, `record/X2`).
- `record/OWN` holds separately written programs for the half-known device, the four-cell device, the clones and the rectangle.
- The files are not part of the automatic checks.
