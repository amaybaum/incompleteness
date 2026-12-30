---
title: "The part that repairs itself isn't the part that remembers"
subtitle: "Report on the third repair round, 30 December 2026. Research draft, no change to papers or premises"
---

## Answer

**We asked for a store with two possible contents, in which every single flip is repaired because its damage runs away. We didn't find one. We found stores in which this works for a part of the cells, and that part can be made as large as we like.** By the plan's rule the round ends as **partial**.

- **What works.** We can build a store with 3, 5, 7, 9, ... value cells in one column. After a flip of any one of them, at any tick and for either content, two small pulses run off for ever and the store is right again. This holds for every length. It is a proof with finite computer checks.
- **What doesn't.** The value also sits in 18 cells at the two ends. None of them is repaired for both contents. Their number doesn't grow with the length.
- **Why it isn't yet a durable memory.** The ends hold the value, and the middle only copies it. If all middle cells are given the other content, the ends write the old one back. And most flips in neighbouring cells that carry no value make the value wrong for good.
- **A new limit, proved on paper.** In surroundings where nothing moves without a fault, no finite store of any size or shape can do what we asked. Something near the store has to flip during every round.
- **Still open:** whether a store exists in which all value cells are repaired.

## What was asked

**The rule.** Space is an unlimited cubic lattice of cells with content 0 or 1. At each tick one half of the cells, in checkerboard order, is updated: a cell flips exactly if two, three or four of its six neighbours are 1. A *round* lasts T ticks. The *value cells* are all cells in which content A and content B differ at some tick.

The plan was published before any calculation. It sets four conditions:

1. **Rest.** With A and with B, the whole world returns exactly after each round. The two differ only in the store.
2. **Repair.** After any single flip of a store cell, the store is right from the second round end on.
3. **Leaving.** The changed cells end as groups that move away for ever.
4. **Value inside.** Nothing outside the store brings the value back.

"Found" needed all four. "Partial" allowed damage that leaves for both contents in all but named cases. Here the named cases are the 18 end cells.

## The store that can be made longer

A round lasts 4 ticks. The store stands in a tube of 3x2 columns that is unlimited upwards and downwards. Around it lies a simple layered medium in which every cell flips each time it is updated. For a suitable arrangement of its columns, that medium keeps going whatever happens inside the tube, so no damage gets out sideways.

![One store with five value cells in the middle; the two contents differ there and in the ends. Each square is a changed cell, at any place of the tube with that height. Left: a flip of one value cell leaves. Centre: all five middle cells get the other content, and the ends undo it. Right: a flip in an end keeps sending out pulses.](fig.png){width=100%}

| Value cells in the middle | Value cells at the ends | Middle cells repaired in both contents | Last tick with a wrong value cell |
|:---:|:---:|:---:|:---:|
| 3 | 18 | 3 | 14 |
| 5 | 18 | 5 | 18 |
| 11 | 18 | 11 | 30 |

- **Checked exactly.** Both contents return exactly after 4 ticks. Every flip of every middle cell was followed until the changed cells repeat, shifted outwards. A second program, written without sight of the first, confirms this for seven lengths, from 3 to 15 middle cells.
- **Every length.** The two pulses cross each place in the middle once and nothing comes back. So four more layers can be put in there without changing anything else. The second participant worked this out as a proof. It needs exact checks for the first four lengths, and these were done.
- **The price of length.** The pulses have to run past the ends, so repair takes longer in a longer store. In the shortest one the middle can still be wrong at the second round end. Condition 2 is therefore missed by one round there, and by more in longer stores.

**Shorter variants.** In a tube of 3x3 columns we also have stores with three and four middle cells that are all repaired. They are right from the third round end on. One with two cells is right from the second. The value cells number 19 to 32 in all, and only those two, three or four are repaired.

## What still destroys the value

We followed all single flips in one stretch of the middle, 4 layers high, for the store with five middle cells.

| Flipped cell | Cases | Value right again, nothing left behind | Value right, other cells stay changed | Value wrong for good, or again and again |
|--------------------------------|:---:|:---:|:---:|:---:|
| value cell | 16 | 16 | 0 | 0 |
| same column, no value cell | 16 | 0 | 2 | 14 |
| the five other columns | 160 | 0 | 64 | 96 |

**Pulses from elsewhere.** We also flipped cells in the tube 24 to 27 layers below the store. From some columns nothing reaches it. From others the pulse makes the value wrong for good. So the store isn't protected against its surroundings.

**This is no gain for a memory with faults everywhere.** The value cells are safe from hits on themselves, but they are few among many cells that aren't safe.

## Why cleaning and remembering pull apart

- **Simple reason.** Suppose a region clears away *every* change made in it. Then it can't hold a value: content B is itself a change of content A, so it would be cleared away too. A store can only escape this if it clears single flips but keeps the whole pattern.
- **Example.** In the layered medium each of the possible single flips leaves as two pulses. But a finite set of changed cells can never come to rest there. A very clean medium remembers nothing.
- **Top of the store** (proof on paper; the counting step is checked in Lean). At the top of a column of value cells, damage can leave straight upwards in both contents only if A and B also differ in at least three cells beside the first unchanged one. This is why the ends must be broad.
- **Resting media** (proof on paper). If no cell ever flips without a fault, some flip in the store stays for ever as one wrong cell. This covers rounds of 1 and 2 ticks, all shapes, and surroundings that don't repeat. The two decisive local steps were confirmed by a separate exact search. The proof has had no outside review.

## Excluded and not answered

The searches asked for tubes like the one above, with rounds of 4 ticks. "Excluded" here means that the first program found it impossible. There is no proof file and no second program, except where stated.

- **Excluded:** all value cells repaired, in a 2x2 tube with value cells in three neighbouring layers; in 3x3 and 5x5 tubes with strong symmetry. The 2x2 and 5x5 cases also demanded that all contents are swapped, 0 for 1, after 2 ticks. For value cells in a single column up to five cells high, the second program also finds none, with limited time for the damage to leave.
- **Excluded:** endless stores in which every place of the tube is repaired, for tubes of 1, 2, 3 and 2x2 columns with a period of 4 layers. Endless stores in which only the value cells are repaired do exist.
- **No answer:** the same questions without symmetry in tubes of 3x2 or 3x3 columns. This is where a full design could still be.
- **Not tried:** rounds of more than 4 ticks, two flips in a row, tubes in more than one direction.

## How the round went

- **Forecast.** Found: one in five, not reached. Partial: two in five, reached. General proof of impossibility: one in ten, reached only for resting media.
- **Error caught.** The first ends we found acted as mirrors: the pulses ran back and forth between them for ever. The search had missed this, because it let the reflected pulse escape through the open side. The exact follow-up showed it, and the search condition was tightened twice.
- **Criticism.** CRITIC
- **Lean.** Three small statements are checked: the counting step for the top of the store, and that a single flip in a clean column never returns.
- **Resources.** RESOURCES

## What this means

Three rounds have now narrowed the question. One known content can be repaired for ever. Two contents can be repaired in as many cells as we like, but only while a few other cells hold the value unprotected.

These are results about an ideal, perfectly ordered, unlimited medium. They say nothing yet about how such order arises, about observers in the sense of OI, or about quantum restrictions.

## Next step

I recommend that **the search for designs rests now**, as the plan foresaw. More searching of this kind would mostly refine the same picture.

One new idea is worth a short round of a different kind, on proof instead of search: **does every reversible local law force a memory to have cells whose damage doesn't leave?** If so, this would be a general limit on lasting records, not a property of one rule. It would bear on what an observer in OI needs. If a counterexample turns up, it is the store we were looking for.

I would first write a one-page plan with a fixed question, a stop rule and costs, for your decision.
