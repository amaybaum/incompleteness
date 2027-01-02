# Overall assessment: can an observer supply, know and use its own resources?

**Research record. Draft, not for merging.** No manuscript, premise or status change. A1 stays retired.

Rule: the rounded rule on Z³, unchanged, with two values per cell unless stated otherwise. Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

This report replaces the first reports in `record/` wherever they differ. Quantum no-cloning, the Born rule and restrictions on knowledge were not assumed.

## 1. Answers

1. **Supply.** On a regular background a few wrong cells make a device that reads, copies and combines unknown incoming streams for ever. It makes its own clock, helper signals and resets. It does not make the background, and repair was not reached.
2. **Self-knowledge.** Every limit found that holds for all observers of a class concerns the amount of knowledge, or comes from the preparation. The strongest one needs random errors: an observer whose surroundings do not react to it forgets everything after a time that grows only with the logarithm of its size.
3. **Copying.** No condition of sustained operation that was tested restricts which questions can be copied. One known cell among six is enough to copy a complete state.

**Side test.** With many values per cell and weak signals there is no ban on copying, only a limit on precision. Very weak signals are undecided.

**Main lesson [reading].** Lasting observation needs an outlet, not only a supply. The route from missing self-knowledge to a quantum-like copying limit has found no support.

## 2. Supply and renewal

| Device | Result | Support | What must be prepared |
|---|---|---|---|
| Endless reader, three wrong cells | takes up an arbitrary unknown column for ever; every isolated bit is used once and leaves as two copies | [Lean]; long messages [proof], [finite] | an endless rod of 5×5 columns, the three cells, the incoming column |
| Endless AND of two unknown streams, six wrong cells | right at every use, for signals that arrive isolated | [Lean] `and_for_ever`; that spacing of 20 ticks or more keeps signals isolated is [proof], and [finite] for all 65,536 pairs of 8-bit words | an endless rod of 7×5 columns, the six cells, both streams in step |
| Complete states that arrive by themselves | copied twice, original kept, each at its own gate, without end | [Lean] `clones` | four helper signals per use, stripes everywhere |
| One copy gate used again and again | works for all words of 8 bits | [finite], two programs | two helper signals per use |

The regular rod carries no information and is not used up by the device. It must be about as long as the working time, because a finite rod decays from its ends, one cell per tick [finite].

**Link to #2142.** Its detector reads two retained bits again and again and returns every six ticks, but takes in no new information. Its receiver handles any prepared finite sequence. The devices here handle endless new input. The price is an endless rod and a growing exported record.

**Not reached:** repeated majority, repeated NOT or OR, a device that repairs itself. One extra wrong cell near the AND gate spoils later uses in 336 of 1,584 cases, and near the reader in 195 of 660. With two copies of a message in a two-slot code one damaged signal is ignored or reported, never misread. That is detection, not repair.

## 3. What an observer can know about itself

**3.1 Hidden symmetries, harmless.** The only renamings of cell values that respect the rule hide 4 bits, or 2 bits for three or more values per cell [Lean locally]. The relative clock of the two halves of the lattice is hidden without bound [Lean]. No comparison inside the world depends on any of this, and it does not limit copying.

**3.2 A closed device cannot learn itself from nothing** [Lean]. A part can determine the whole only if the possible states at launch are no more than the states of that part. A completely unknown closed device never learns anything about itself. No reset in it is permanent.

**3.3 Known order and an outlet remove ignorance.** On stripes, unknown cells in suitable columns become exactly known by themselves, and their content leaves as signals [Lean for one cell per column, proof for any finite number]. A third of all columns can do this, and no more [Lean, proof]. The other columns stay exact. A later fault beside such a column can start a growing disturbance (26 of 288 cases).

**3.4 The limit from random errors** [Lean] `record/Y1/Forget.lean`. Assume that every value written in the n cells of an observer is replaced by a random one with probability d, independently. Assume that everything outside follows a schedule that does not react to the observer. Then for every reversible rule of this second-order type, even one that changes at every tick, the knowledge left after t ticks (t even) is at most

- (1−d)^t · 2n ln 2 for two values per cell,
- (1−d)^(t/2) · 2n ln q for q values per cell.

| Example, d = 1 % | Certain answer possible for at most [Lean bound] | Two answers in three right [Lean and a short proof] |
|---|---|---|
| a million cells | about 1,440 ticks | about 1,690 ticks |
| a billion cells | about 2,130 ticks | about 2,380 ticks |

What this says and does not say:
- Perfect incoming signals, voting and repair *inside* the observer do not break the bound.
- Read the other way round: an observer with such errors that keeps a record much longer must act on its surroundings. They have to take up its disorder.
- For the rounded rule it is an upper bound only. Real structures melt much sooner.
- The errors are an assumption. The rule itself is deterministic and does not supply them. Errors that push cells towards the background, or that hit whole classes of cells together, are not covered, and there the bound fails.
- It does not contradict #2143 or #2130 to #2134. They treat a limited number of errors with clean surroundings that react.

**3.5 Available and usable are different.** A completely unknown box of which only one parity is known has one bit available, and no cell ever shows it [finite, small boxes]. In the opposite direction, a device of which no single cell is known can be fully usable [Lean, `correlated/`].

**3.6 The half-knowledge that COPY-1 needs has no source in this rule.** It can last only as "one half of the lattice known, the other not", and that must be prepared.

## 4. Copying under sustained operation

| Class of observers | Does it force a limit by kind? | Support |
|---|---|---|
| returns exactly | no: a 2×3 patch shows the state twice at tick 7 and returns at tick 60 | [Lean] |
| many uses with new sources | no: section 2 | [Lean] |
| no single cell known | no | [Lean] |
| starts almost unknown and runs alone first | no: one known cell of six, the other ten slots arbitrary, 11 ticks alone, quiet and exactly known surroundings | [Lean] |
| any two, or any three, slots jointly unknown | no | [proof] with a measured failure rate |
| one wrong slot at an unknown place | no, for one use | [finite] |
| one half of the lattice completely unknown | **yes**: nothing in that half can be copied | [Lean]; comes from the preparation |

Ordinary copying of a bit works in each class without a forced limit.

**Two general statements** [Lean].
- If the two halves of the lattice are prepared independently, and devices of the class can be combined freely, then copying each slot of a cell gives copying of both (`no_tie`, same parts and same tick).
- In a class that is closed under working one after the other, suppose the pair of two questions can never be copied. Then the class cannot contain both a copier of the first question that spares the second and a copier of the second that spares the first (`copy_limit`). Without that closure the statement is false (`amount_only`).

So a limit by kind can come from shortage, from a tie put in at the start, or from unavoidable disturbance. Only the last would come from the dynamics. No example of it is known in the rounded rule.

**Many values, weak signals** (`record/S4`). In the additive counterpart the errors of the two halves of a state obey a product limit [Lean]. It vanishes when one slot per cell is exactly known. In the rounded rule an explicit device with one known slot per apparatus cell reads both halves in separate places with errors far below the signal [numerical, two programs]. The remaining limit depends on how the unknown values are distributed. It is not a constant of the rule.

## 5. The account asked for

| Item | Finding |
|---|---|
| Initial preparation | regular rod or stripes, 3 to 6 wrong cells; or a small seed in quiet surroundings |
| Correlations | a resource of their own: relations between cells replace known cells |
| Incoming resources | reader and AND gate: nothing but the unknown streams. Copy gates for complete states: helper signals |
| Exported information | all used input leaves. A device cannot return to one state and also erase what it used |
| Temporary storage | one contact cell, blank again after two ticks |
| Recycling | contact and held cells without limit; emitted signals not |
| Accumulated disturbances | none near the devices without errors. The source does not heal after one |
| Finite operation | rod about as long as the working time |
| Indefinite operation | endless rod, endless input, growing exported record |

## 6. Dynamics or preparation?

- **From the dynamics:** clocks, helper signals, resets, copying, AND, export, self-cleaning columns, two halves of the lattice that never mix, confinement in quiet surroundings.
- **From preparation:** the regular background, the positions of a few cells, streams that arrive in step, which half of the lattice is known.
- **Assumed:** independent unbiased errors in section 3.4.

## 7. Corrections made by the opponents

- Repeated AND was first reported as failing after three uses. It works for ever.
- "Incoming order removes ignorance" needs the addition "and an outlet".
- "A limit by kind needs disturbance" holds only for classes that can combine their devices.
- "The same two known bits were useless at once" is false. One slot could be copied at once.
- The comparison with the additive rule used two different classes. The conclusion stands on the device of #2144, `record/B`.
- "Nothing known, ever renewed" misled. In that patch 10 of 12 bits are known, and a hand replaces the source at each use.

## 8. What stays open

1. Can a region with errors inside clean stripes keep a bit longer than the bound of 3.4? This needs a repeated vote or a repeated NOT, and errors that leave.
2. Where does the regular background come from?
3. Is there a limit between two bits in the same half of the lattice, for a class that can combine its devices?
4. Very weak signals at many values per cell.
5. That spaced signals stay isolated is not yet in Lean.
6. The noise limit and the column dynamics resemble known results. The literature was not searched in this round.

## 9. Recommendations [reading]

1. **Next: a lasting observer with errors.** Build a memory whose errors leave through reacting surroundings, or prove that this rule has none. Section 3.4 gives the exact mark to beat. First steps: a repeated NOT, then a chain of gates that votes.
2. **In parallel, a theorem on the necessary export.** If an observer must keep handing disorder to its surroundings, how much information about itself and its past must lie outside it? That would derive a permanent incompleteness of observers from the conditions of lasting observation. It would not assume it. Such a result would be about amount, not yet about quantum behaviour.
3. **Stop** the search for a copying limit from missing self-knowledge in the bare rule, unless a mechanism of unavoidable disturbance is found.

Nothing here is ready for the manuscripts. No premise change is recommended.

## 10. Checks

- All Lean files compile with the standard axioms only and contain neither `sorry` nor `native_decide`.
- Four independent workers (`S1` to `S4`), three opponents (`Y1` to `Y3`). `S4` had no opponent of its own; its main device was checked by a separate program.
- `record/OWN` and `correlated` hold separately written programs for the correlated device, the reader, the AND gate, the one-known-cell device, the self-cleaning columns, the repeated copy gate, the noise bound and the weak-signal device. Each has controls.
- The files are not part of the automatic checks.
