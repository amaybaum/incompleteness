# Overall assessment: waves, contained errors and information in one world

**Research record. Draft, not for merging.** No manuscript, premise or status change. A1 stays retired. Not part of release 3.2.5.

Rule: the rounded rule on Z³, unchanged. Unless stated otherwise there are q = 2 values per cell. "Wrong" means different from the undisturbed run. Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

This report replaces the first reports in `record/` wherever they differ.

## 1. Answer

1. **Contained errors and one-directional signals can live together, also when errors come in pairs.** One prepared background, called 8×8, carries signals, and no pair of single errors grows in it [finite, with a short proof that the cases are complete]. Some groups of three errors do grow.
2. **Isotropic waves are different.** If errors stay bounded on average, their mean effect cannot be an isotropic wave that travels ever more of its own wavelengths [Lean and proof]. This holds for every q.
3. **Information can survive, but it is not kept by a healed background.** Prepared copies protect it. The world can also vote, but each vote uses nine fresh timed signals and is easier to disturb than a bare signal.
4. **Exact repair for ever has a price.** It fills the outside with the record of the repaired faults.

No background was found that has all of it: isotropic waves, harmless groups of errors and lasting information.

## 2. Interacting errors: what changed

The earlier expectation was that signals force growing pairs of errors. **That is false.**

| Statement | Tag | Weak point |
|---|---|---|
| 8×8 solves the rule. An error on one of its lines becomes two signals that run away and leave nothing | [Lean] `Bg8.background`, `Bg8.signals` | only 2 of 64 columns are lines |
| No pair of single errors grows in 8×8, for any cells and ticks | [finite + proof] | one program made the full run. A second program, written separately, agrees on all 79,872 close pairs and on a random sample of wider ones (`record/OWN`) |
| Triples can grow: 1 of 20,000 random close triples is a certified eternal source, 5 are undecided | [finite] | sample |
| Two parallel signal paths of any shape, on which no other cell reacts, always allow an eternal source made of one signal and one wrong cell | [Lean] `two_wires_source` | hypotheses must be checked for each background |
| All 426 signal patterns found with repeat cell up to 14 satisfy those hypotheses | [finite] | the scan demanded harmless single errors |
| Every balanced background has two neighbours that can hold each other wrong | [Lean] `holding_pair` | necessary for growth, not sufficient |

**Corrections to the first report (K2).** Its scan missed at least 168 patterns with repeat cell 14. Its table on random errors must not be used, because the test world was too short. On a long world stripes with 0.2 % errors per slice are 8.9 % wrong after 400 ticks, not 0.94 %. The 8×8 background stays below 3 % for 40,000 ticks at 1 % errors, and melts at 1.5 % [numerical].

**What stays open.** Is there a background with signals in which *no* finite group of errors grows? 8×8 has to be prepared in all of space. Nothing shows how it could arise by itself.

## 3. Waves

- If the mean number of cells changed by one error stays bounded, the mean response of a bounded local observable cannot be an isotropic wave, damped or not, that travels ever more of its own wavelengths. Two or more dimensions, any q. The size bound is in Lean, the step from directions to distances is on paper.
- With ordinary damping the necessary number of changed cells grows like the square root of time.
- Not excluded: rare errors that spread, errors that do not excite the wave, waves of limited range. Nothing follows against stable matter or records on larger scales.
- Theorem B of #2122 speaks about the *diameter* of the damage, not about the number of changed cells. Its isotropic case is not a statement about "ever more cells". The number needs the theorem above.

## 4. Information

**Sufficient and necessary are different here.**

| | Statement | Tag |
|---|---|---|
| Sufficient | 2k + 1 separate prepared copies survive any k single-cell errors | [Lean] |
| Necessary | two messages must differ in more than 2k cells at every tick at which k cells may be wrong | [Lean] `must_be_apart` |

So copies are one way, not the only one. A code without copies works in a restricted case.

**The background can heal while the message stays altered** [Lean]. "The background recovers" and "the record survives" are separate claims.

**The world can take a majority vote itself** [Lean], and it can copy the result. The cost and the weakness belong to the result:
- One repeated vote needs nine fresh signals per round. Six of the nine must be exact. They have to be prepared and timed. Nothing in the rule is known to supply them.
- The voting chain has 3 to 20 times more cells per tick at which one error destroys the message than a bare signal, in the comparisons made. The factor depends on the window and the reading time.
- If all supplies are prepared at the start, a longer life costs more places at which an error can strike. Voting then does not lengthen the life of a message under a constant error rate [estimate].
- "Three voters where one failure harms at most one output" is proved for separate inputs only. A closed chain of three voters is open.

## 5. Two linked voters: two kinds of fault

| Fault | Result | Tag |
|---|---|---|
| **One cell flipped**, anywhere in the window (118,592 flips) | 1,015 extra failures at spacing 16, 24 and 32. A longer wait does not remove them | [finite] |
| **One incoming ray two ticks late** (test proposed by Alex Maybaum, 112 cases) | no extra failure for spacing 4 to 12, 1 at spacing 3, 30 at spacing 2 | [finite] |

Both results stand. They do not contradict each other. A late ray never adds a signal that travels with the answer: in 20 cases the number stays the same or falls. In a sample of 60 failing flips, 58 add such signals, and these arrive at the second voter together with the answer (`record/LINK/delay.py`).

Changing the direction or the column of the signal between the voters could separate the answer from its companions. That deserves a follow-up. It has not been tested here.

## 6. The price of exact repair

`outside_pays` [Lean]. One round is one injective step of memory and outside together. Each of E different faults may strike the memory in each round. After every round the memory is back in the *same state*. If the outside may start in A states, then after n rounds it needs at least

|A| · Eⁿ ≤ |outside|.

- **Uncertainty at the start counts.** Unknown content of the outside reduces what can be repaired, one to one.
- **Exact restoration is not functional recovery.** A memory that only keeps its *reading*, while its microscopic state wanders, is not covered by this bound.
- Also not covered: faults that depend on each other, faults on the outside, an outside that grows. No claim is made that the world must be finite.

## 7. What was prepared and what the dynamics does

| Prepared | Done by the dynamics |
|---|---|
| the background in all of space, on two slices | keeps its rhythm; errors on its lines leave; pairs of errors stay local in 8×8 |
| copies, or a code | carries them; no copy disturbs another while no signals run between them |
| nine signals per vote, with exact timing | votes, copies, removes a delay of two ticks |
| – | does not make fresh supplies, as far as known |

## 8. Recommendations

1. Search for a background in which triples are harmless too, on repeats 8×8 to 12×12. This is a direct continuation with existing programs.
2. Test voters linked by another direction or another column, with both kinds of fault.
3. Look for a supply of fresh signals made close by, at the right time. Without it sustained operation stays a preparation.

No premise change is recommended, and nothing here is ready for the manuscripts. If it is used later, the wording limits of sections 3 to 6 belong to the statements.

## 9. Checks

Every Lean file compiles with the standard axioms only and contains neither `sorry` nor `native_decide`. Each first report was attacked by a separate opponent (`record/O1`, `O2`, `O3`). The files are not part of the automatic checks. `record/OWN/check.sh` is the second program for section 2.
