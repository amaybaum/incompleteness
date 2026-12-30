# Does the waste ever destroy the store?

*Report on the second repair round, 30 December 2026. Research draft, no change to papers or premises*

## Answer

**With one fixed content, no. With two values, so far yes, in every design we followed further.** By the plan's rule the round ends as **partial**.

- **Two values (the plan's question).** Stores of three, four and eight cells exist that meet all four conditions of the plan, for two rounds and one of them for four. In the seven designs we followed further, at least one of the two values is wrong for the first time after three to six rounds, because changed cells remain near the store.
- **One fixed content (a new, exact result).** In one special medium, a four-cell store repairs every single flip in it, for ever. The damage turns into small pulses that run away in a straight line. An endless series of flips is repaired too. But this store holds no information. And it isn't protected against flips elsewhere: a pulse passing through can make it wrong for one round end.
- **A new limit, proved.** In surroundings that repeat exactly, a flip at the end of a round does damage that must travel without limit, if the store is to stay right for ever. It can't come to rest nearby.
- **Still open:** a store with two values whose damage leaves the neighbourhood for good.

## What was asked

**The rule.** Space is an unlimited cubic lattice of cells with content 0 or 1. A cell flips exactly if two, three or four of its six neighbours are 1. A *store* is a small block of cells that holds content A or B. A *round* lasts T ticks.

The plan, fixed before any calculation, sets four conditions:

1. **Undisturbed,** the store is back at its content after every round.
2. **Repair.** After one flip of any store cell in round 1, the whole store is right at the end of round 2.
3. **The value sits inside.** At any tick of round 1 all cells outside the store are exchanged for those that belong to the other value. The store still ends with its own content. So nothing outside brings the value back.
4. **Repeating surroundings.** After an undisturbed round the surroundings are as at the start.

"Design found" also needs four rounds with all waste, and two flips four rounds apart. We didn't get that. "Repaired" below means: right from the end of the round after the flip.

## One content, repaired for ever

The surroundings are a *crystal*: a pattern of ones and zeros that repeats every 8 cells in all three directions and returns exactly every 4 ticks. The store is a block of 2x2x1 cells in it, all 0 at the end of each round.

- **One flip.** There are eight cases (cell and tick). In each, four changed cells are left over. They form two pairs, which run up and down the column of the flipped cell at one cell per tick, the top speed. From round 5 on nothing within 12 cells of the store is changed.
- **For ever.** After round 6 the pulses repeat exactly, 8 cells farther out every 8 ticks, and the crystal looks the same after 8 cells. The two pairs are then at least 40 cells apart and can't influence each other. So the store stays right at every later round end. This is a finite, exact check, not an extrapolation.
- **Endless flips.** If a second flip comes two or more rounds later, the changed cells of the two always stay at least five cells apart, so they never influence each other. For longer gaps the older pulses are only farther out. So each flip is repaired as if it were alone, however many follow. The critic found that three ticks between flips are already enough. For flips closer together there are only tests, and all were repaired.
- **Independent check.** A second program, written without sight of the first, confirms the eight cases up to round 12 and 200 random cases with two or three flips four rounds apart.

**What this store can't do.**

- It has one known content, so it remembers nothing. At best it is a blank tool that stays blank.
- **Pulses from elsewhere hit it.** The critic followed the flips in the store's four columns, up to 26 cells above and below. Half of those five or more cells away make the store wrong at exactly one later round end, however far away they start. Then it is right again. So if flips happened everywhere at a constant rate, we would expect more and more pulses to arrive. This wasn't calculated.
- Most of the medium is fragile. Of all 1,024 single flips in one 8x8x8 block during one round, 258 leave at most eight changed cells after 12 rounds. The other 766 start damage that spreads.
- The crystal has to be exact and unlimited. Nothing here says how it could arise.

## Two values

**The conditions can be met.** Two separately written programs found designs with T = 4. One idea helped the second program: surroundings that are their own mirror image with 0 and 1 swapped. The rule allows this, because it treats two and four ones alike, and also one and five, none and six. One design works for four rounds after a single flip. With a second flip two rounds after the first, it ends right in only 18 of 128 cases.

**But the waste stays near.** The designs above have surroundings fixed only for the rounds asked for. Seven others live in crystals and can be followed further.

| Design (store 2x2x1, 4 ticks) | Right at round ends | First wrong |
|------------------------------------------------------------|------------------|------------|
| crystal, repair asked for two rounds; condition 3 only for exchanges beyond the store's direct neighbours | 2 | 3 |
| crystal, repair asked for three rounds; conditions 1 to 4 | 2, 3 | 4 |
| five designs inside the one-content crystal; direct neighbours normal again after three or four rounds; condition 3 not asked | 2 up to 3, 4 or 5 | 4, 5 or 6 |

"First wrong" is the earlier of the two values. In most designs the changed cells spread. In one, value A survives all 15 rounds and its damage leaves, but value B fails.

**A sharper demand fails so far.** We asked for everything within three cells of the store to be normal again after three or four rounds, for both values. Inside the one-content crystal the search program excludes this in four cases, all with strong symmetry and with patterns reaching at most four or five cells from the store. With patterns up to six cells, or with less symmetry, there was no answer. In three of the four, one value had to be the crystal itself, and only two places for the store were tried. These exclusions have no second confirmation.

**Large patterns decay slowly.** We also stored the value as a pattern of about 40 to 100 cells and read it by majority. This was in a closed world of 64 cells per side, where no damage can leave. After one flip, the weaker value of the best patterns lasted about 50 rounds. With a flip every four rounds it lasted 35 to 40. That is slow decay, not repair.

## What is proved in general

The core of the first three statements is checked in Lean, in abstract form. That the rule fits them is argued on paper.

- **Three cells** (known since the first round, now complete). If the surroundings start equal for both values and every single flip in the store is repaired, A and B differ in at least three cells. Otherwise one flip from A and one from B would give the same state. A store of three cells reaches this limit. For one fixed content there is no such limit.
- **Coming back.** The rule can be run backwards. If the damage after a flip stayed in a bounded region for ever, the flipped state itself would return, again and again.
- **Must travel.** So if a flip at a round end is followed by a store that is right at all late round ends, the damage reaches arbitrarily far. In a finite closed world this is impossible.
- **Telling flips apart** (paper only). Different flips leave different traces far away for ever. In the crystal, the column and the timing of the pulses tell the eight cases apart.

This suggests why two values are harder than one. The difference "B instead of A" has to rest for ever, while every damage to it has to leave.

## Excluded stores

With conditions 1 to 4 and two rounds, these are impossible. The second program produced proof files, which a separate checking program accepted. The first program gives the same answers without proof files.

| Store | Ticks | Symmetry demanded of surroundings and values |
|--------|------|----------------------------------------------------------------------|
| 2x2x1 | 4 | the two diagonal mirrors; the same with the top-bottom mirror |
| 2x2x2 | 4 | rotations of the tetrahedron; the same with mirrors; three-fold axis with mirrors |
| 2x2x2 | 6 | rotations of the tetrahedron; the same with mirrors |
| 3x1x1 | 4 | all three mirrors |

- **Without condition 4** two more are excluded: 3x3x3 with full cube symmetry (4 and 6 ticks), because all six neighbours of the centre cell are then always equal and it can't be repaired; and 2x2x2 with the tetrahedron's rotations over three rounds.
- **The symmetry matters.** For 4 ticks the same stores have designs with another symmetry. For 6 ticks we have no design with condition 4.
- **The place of the exchange matters.** If the value may also sit in the direct neighbours during a round, 2x2x1 with diagonal mirrors has a design.

**Not answered or not tried.** 3x3x1 and 3x3x2 weren't tried. Rounds of 8 ticks gave no answer for two values, nor did 3x3x3 with only a three-fold axis. Two flips four rounds apart weren't tested for two values. Two answers "impossible" have no second confirmation and don't count: 4x4x4 with tetrahedron symmetry, and 2x2x1 with 6 ticks.

## How the round went

- **Forecast.** Design: one in five, not reached. Partial: one in two, reached. An excluded store without symmetry: two in three, not reached for the plan's list. (Stores of one or two cells are excluded by the three-cell limit, but they weren't on the list.)
- **Errors caught.** The first crystals didn't return exactly far from the store. One checking program froze distant cells and reported "nothing found" everywhere, until a control with a known pattern exposed it. Both were corrected before use. One analysis contradicted known designs and was dropped.
- **Criticism.** A fresh critic found 18 points. The most serious: one table row claimed too much, and the pulses from elsewhere were missing. All are taken into account here.
- **The first round's list.** The answer for 3x3x3 with 6 ticks is confirmed. The others marked "not repeated" there remain so.
- **Resources.** About 2,920 of 3,000 processor seconds and three participants; the time limit of 60 minutes was kept.

## What this means

For a single fixed content, neither repair nor exactly repeating surroundings are the problem. The hard part is to hold information *and* send every damage away. We have media that do one or the other, and none yet that does both.

These are results about an ideal, perfectly ordered, unlimited medium. They say nothing yet about how such order arises, about observers in the sense of OI, or about quantum restrictions.

## Next step

I recommend one more round, because the question is now narrow and the search inside a known crystal takes seconds instead of minutes: **are there two resting patterns whose damage always leaves as pulses?**

1. Build two-value stores only from the quiet places of the crystal (116 of 512, where flips at every tick leave at most eight changed cells). Also search for crystals with more quiet places. Pulses passing through must not do lasting harm.
2. In parallel, look for a general proof that with two resting patterns some flip always leaves damage behind.
3. If neither works, the question rests.

Proposed limits: 60 minutes, 3,000 processor seconds, three participants, its own draft. No change to papers or premises, no merge.
