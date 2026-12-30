# Repaired in the middle, but not at the ends

*Report on the third repair round, 30 December 2026. Research draft, no change to papers or premises*

## Answer

**We asked for a store with two possible contents, in which every single flip is repaired because its damage runs away. We didn't find one. We found stores in which this works for a part of the cells, and that part can be made as large as we like.** By the plan's rule the round ends as **partial**.

- **What works.** We can build a tall store with 3, 5, 7, 9, ... cells in its middle that carry the value. After a flip of any one of them, at any tick and for either content, two small pulses run off for ever and the store is right again. This holds for every length. It is a proof with finite computer checks.
- **What doesn't.** The value also sits in 18 more cells, nine at each end. None of them is repaired for both contents. Their number doesn't grow with the length.
- **Why it isn't yet a durable memory.** The middle can't keep a value against its surroundings. If all middle cells are given the other content, that change runs out as pulses too, and the old content is back. And most flips in neighbouring cells that carry no value make the value wrong and leave it wrong.
- **A new limit, proved on paper.** In surroundings where nothing moves without a fault, no finite store of any size or shape can do what we asked. Something near the store has to flip during every round.
- **Still open:** whether, under this rule, a store exists in which all value cells are repaired.

## What was asked

**The rule.** Space is an unlimited cubic lattice of cells with content 0 or 1. At each tick one half of the cells, in checkerboard order, is updated: a cell flips exactly if two, three or four of its six neighbours are 1. A *round* lasts T ticks. The *value cells* are all cells in which content A and content B differ at some tick.

The plan, published before any calculation, sets four conditions:

1. **Rest.** With A and with B, the whole world returns exactly after each round. The two differ only in the store.
2. **Repair.** After any single flip of a store cell, the store is right from the second round end on.
3. **Leaving.** The changed cells end as groups that move away for ever.
4. **Value inside.** Nothing outside the store brings the value back.

"Found" needed all four. "Partial" allowed damage that leaves for both contents in all but named cases. That is met: the named cases are the 18 end cells. Conditions 2 and 4 are not met.

## The store that can be made longer

A round lasts 4 ticks. The store stands in a *tube*: a bundle of 3x2 columns of cells, unlimited upwards and downwards. Around it lies a simple layered medium in which every cell flips each time it is updated. For a suitable arrangement of its columns, that medium keeps going whatever happens inside the tube, so no damage gets out sideways.

![One store with five value cells in the middle; the two contents differ there and in the ends. Each square is a cell changed against the undamaged content, at any place of the tube with that height. The picture is cut a little above and below the store. Left: a flip of one value cell leaves. Centre: all five middle cells get the other content, and this change leaves too. Right: one example of a flip in an end, which keeps sending out pulses.](fig.png){width=76%}

| Value cells in the middle | Value cells at the ends | Middle cells repaired in both contents | Last tick with a wrong value cell |
|:---:|:---:|:---:|:---:|
| 3 | 18 | 3 | 14 (right from round end 4) |
| 5 | 18 | 5 | 18 (from round end 5) |
| 11 | 18 | 11 | 30 (from round end 8) |

- **Checked exactly.** Both contents return exactly after 4 ticks. Every flip of every middle cell was followed until the changed cells repeat, shifted outwards. A second program, written without sight of the first, confirms this for seven lengths, from 3 to 15 middle cells.
- **Every length.** The two pulses cross each place in the middle once and nothing comes back. So four more layers can be put in there without changing anything else. The second participant worked this out as a proof. It needs exact checks for the first four lengths, and these were done. That no end cell is repaired was checked only for 3, 5 and 11 middle cells.
- **The price of length.** The pulses have to run past the ends, so repair takes longer in a longer store. The plan asked for a right store from the second round end on. The shortest store is right only from the fourth, longer ones later.

**Shorter variants.** In a tube of 3x3 columns we also have stores with three and four middle cells that are all repaired. All their value cells are right from the third round end on. The value cells number 24 to 32 in all, and only those three or four are repaired.

## What still destroys the value

We followed all single flips in one stretch of the middle, 4 layers high, for the store with five middle cells, over 30 rounds. "Right" refers to all 23 value cells.

| Flipped cell | Cases | Value right again, nothing left behind | Value right, other cells stay changed | Value still wrong, or again and again wrong |
|------------------------|:------:|:------------:|:------------:|:------------:|
| value cell | 16 | 16 | 0 | 0 |
| same column, no value cell | 16 | 0 | 0 | 16 |
| the five other columns | 160 | 0 | 64 | 96 |

**Pulses from elsewhere.** We also flipped cells in the tube 24 to 27 layers below the store. From one of the six columns nothing ever reached the middle cells. From another the value was always destroyed. The other four gave mixed results. So the store isn't protected against its surroundings.

**This is no gain for a memory with faults everywhere.** The value cells are safe from hits on themselves, but they are few among many cells that aren't safe. In the stretch above, no flip outside the value cells was cleared away completely.

## Why it's hard here to clean and to remember

This section gives reasons, not a proof that a full store can't exist.

- **Simple reason.** Suppose a region clears away *every* change made in it, also changes of many cells at once. Then it can't hold a value: content B is itself a change of content A, so it would be cleared away too. A store has to clear single flips and yet keep the whole pattern. The middle of our long store clears both.
- **Example.** In the layered medium every single flip leaves as two pulses. But a finite set of changed cells can never come to rest there. A very clean medium remembers nothing.
- **Top of the store** (proof on paper; the counting step is checked by the proof program Lean). At the top of a column of value cells, damage can pass straight upwards in both contents only if A and B also differ in at least three cells beside the first unchanged one. This is a reason for the broad ends.
- **Resting media** (proof on paper). If no cell ever flips without a fault, some flip in the store stays for ever as one wrong cell. This covers rounds of 1 and 2 ticks, all shapes, and surroundings that don't repeat. The two decisive local steps were confirmed by a separate exact search, and the critic found no gap. The proof has had no outside review.
- **It depends on the law.** The critic wrote down a reversible law made for the purpose, in which a store of three cells and two contents repairs every single flip. All 70 cases tried work. So reversibility alone isn't the obstacle. The question is what *this* simple rule allows.

## Searches without a solution

Nothing here counts as "excluded" in the plan's sense, because there are no accepted proof files. The searches asked for tubes like the one above, rounds of 4 ticks, media that repeat every 4 layers, and value cells within three to five neighbouring layers. The damage had to be gone from the store and four layers around it by tick 12. **Slower repair isn't covered.** Our long stores need more time than that.

- **All value cells repaired, no solution:** in a 2x2 tube, and in 3x3 and 5x5 tubes if the pattern is its own image under all turns and mirrors of the square. The 2x2 and 5x5 cases also demanded that 0 and 1 are swapped after 2 ticks.
- **Value cells in a single column,** up to five cells high: the second program finds none, if the damage has to leave along that column within 10 to 18 ticks.
- **Endless stores in which every place of the tube is repaired:** no solution for tubes of 1, 2, 3 and 2x2 columns. Endless stores in which all value cells are repaired do exist.
- **No answer:** the same questions without symmetry in tubes of 3x2 or 3x3 columns. A full design could still be there.

**Not tried:** rounds of more than 4 ticks, two flips in a row, hits on the medium outside the tube, tubes in more than one direction.

**Quiet places.** In the layered medium every single flip leaves. In a simple crystal with one content, 16 of 64 places are quiet at every tick. For the long store we have only the stretch in the table above.

## How the round went

- **Forecast.** Found: one in five, not reached. Partial: two in five, reached. General proof of impossibility: one in ten, reached only for resting media.
- **Error caught.** The first ends we found acted as mirrors: the pulses ran back and forth between them for ever. The search had missed this, because it let the reflected pulse escape through the open side. The exact follow-up showed it, and the search condition was tightened twice.
- **Criticism.** A fresh critic checked the store with five middle cells with a separate program and confirmed it, and raised twelve points about the draft. The most serious: the question I had proposed next is already answered, by the made-to-measure law above. All points are taken into account here.
- **Lean.** Two small statements are checked: the counting step for the top of the store, and that a single flip never dies out or returns in a column where every flip leaves as two pulses.
- **Resources.** About 2,720 of 3,000 processor seconds, three participants, within the 60 minutes.

## What this means

Three rounds have now narrowed the question. One known content can be repaired for ever. Two contents can be repaired in as many cells as we like. But in the stores we found, 18 other cells hold the value unprotected. Whether that is necessary is open.

These are results about an ideal, perfectly ordered, unlimited medium, with one flip at a time. They say nothing yet about how such order arises, about OI's observers, or about quantum restrictions.

## Next step

I recommend that **the question rests now**, as the plan foresaw. I have no idea for a proof, and more searching of this kind would mostly refine the same picture. A new idea could reopen it.

The next question on the priority list of 29 December is the first one: **the physical origin of the quantum restrictions**. I would write a one-page plan for it, with one fixed question, a stop rule and costs. It would start from the synthesis of 30 December (#2129) and add no calculation before a decision.

