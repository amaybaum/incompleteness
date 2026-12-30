# Can a reader repair its own memory?

*Report on the repair round, 30 December 2026. Research draft, no change to papers or premises*

## Answer

**Not found, and not ruled out.** Under the rounded rule we have no memory that meets the plan's conditions, and no proof that none exists. The round ended because the computing time was used up.

- **Partial success:** for a store of three or four cells, incoming patterns exist that restore either of two stored values after one flip in the store, whichever cell and tick of the first round it hits.
- **What's missing:** in every such design the value also steps out into neighbouring cells during the round. Flips out there can destroy it, or a copy left outside may be what brings it back. The plan demands protection against the first and excludes the second.
- **Not reached:** more than three rounds, a complete test of a tool (step A), requests, two faults four rounds apart, and the price of parity.

## The question

The law is OI's rounded rule for digits 0 and 1 on the cubic lattice: a cell flips its earlier value exactly if two, three or four of its six neighbours are 1. A reader sits in a finite box. The same supply arrives every round. One cell flips at an unknown time and place. Can the box keep an unknown stored value and return to normal?

## What the search found

A logic solver looked for incoming patterns. Rounds had 4 ticks, and two rounds were followed. "Destroyed" means that the stored value is still wrong at a round end at least four ticks after the flip. In all three designs no flip in the store itself destroys the value.

| Design | Surroundings after an undisturbed round | How far the value spreads | Flips outside the store that destroy it |
|---|---|---|---|
| Three cells in a row | as at the start | one cell, back at the round end | 31 of 56 next to the store |
| Square of four cells, first | as at the start | one cell, back at the round end | 16 of 64 next to the store |
| Square of four cells, second | changed, and different for the two values | four cells, 26 cells still differ at the end of round 1 | none of 208 at distance 1 and 2, but 18 of 256 at distance 3 |

"As at the start" was checked once, after round 1 without a flip, up to four cells away. The second square looks best but proves least, because the surroundings may act as a backup copy. In the other two the surroundings hold no copy at the round ends, but the value isn't safe in between. A separately written program confirms these designs.

**The full demand** puts all of this together: surroundings that return to their start, a value that never leaves the box, and protection in every cell of the box. We asked for it with the square and its neighbouring cells, and with a cube of eight. With strong symmetry it is impossible for rounds of 4 ticks, according to the solver. This covers two rounds only. It is also stricter than the plan: the waste must be the same for both values, and the neighbouring cells of the box must start equal for both. With weaker symmetry, or with 6 ticks, the solver gave no answer in the seconds we had.

## What a memory must have

1. **The two values can't differ everywhere (proved, Lean).** Suppose the surroundings, waste included, never differ between the two values, and the two values differ in every digit of the box at every tick. Then the surroundings never react to anything in the box, and no wrong content is ever repaired. An outside cell touches only one cell of a solid block, and a flipped digit simply looks like the other value. So some digit of the box must at some tick be the same for both values. This holds for every reversible law with two-valued digits and contact between neighbours only.
2. **Distance (proved, core in Lean).** If the whole difference between the two values lies inside a fully protected box, it covers at least three cells at every moment.
3. **Traces must meet (proved on paper).** If the trace of every single flip leaves the box and no two traces ever touch a common neighbour, the stored value is lost with them.
4. **Active surroundings (proved on paper).** In blank surroundings no fault is ever forgotten. In each half of space-time, a fully restored box of 12 x 12 x 12 needs at least 96 ones (counted by cell and tick) and 11 open exits within every repair time.

Points 2 to 4 come from the opponent, who worked separately. Points 2 and 3 and the count of exits assume that waste never comes back.

## What helps a tool

Lines sweeping through space can clear a stray digit whose place nobody knows. In one search five supplies of 2,062 brought every one of 4,096 contents of a small box to one fixed content. That is a first part of resetting a tool to a known state. It isn't step A: flips came only at the start of a round, waste was dropped rather than followed, and no request was answered.

## What this means for OI

- Under the additive law, forgetting every single flip means forgetting everything (Lean). For the rounded rule the same argument fails for the store, because two values can be restored there. This doesn't show that a lasting memory exists.
- Whether OI's law supports a lasting observer stays open.
- Even a success would show a memory kept by a well-ordered supply. Where that supply comes from would be the next question.

## What the critic changed

- **An error in the solver program.** Some flips at tick 1 were entered twice, the second time with only three ticks for repair. Three answers "impossible" were wrong: those designs exist. The program is corrected, and the annex shows which answers were repeated.
- The first version said that a memory needs separate work cells. The theorem shows less, as stated above.
- The supply was called "the same in every round". It has been followed for two rounds only.
- Several counts of harmful flips were missing or wrong.

## Forecasts

Step A was given two chances in three and wasn't reached. Step B was given one in four and wasn't found. The price of parity couldn't be measured, because there is no finished device.

## Recommendation

Accept this as conditional research and keep the draft open and unmerged. One further round is reasonable, because no question got more than 12 seconds of solving. We don't know whether a real obstacle stands behind the missing answers.

1. **Repeat the annex** with the corrected program, and have a second program check every "impossible".
2. **Ask for the full demand** with the square and its neighbours and one size larger, with 4, 6 and 8 ticks per round.
3. **Only if a design appears:** follow it for at least four rounds with all waste, then two faults four rounds apart, then faults in the supply.
4. **Stop** if these sizes are impossible or unanswered. The question should then rest until there is a new idea.

Our guess: a design about one in five, a checked impossibility for these sizes about one in three, otherwise no answer. Cost: at most 60 minutes, 3,000 processor seconds, three participants.

## Annex: solver answers

All answers cover rounds of 4 ticks, two rounds, and flips at any tick of the first round, unless stated. The named symmetry is demanded of the surroundings and of both values. The surroundings start equal for both values. "Impossible" rests on the solver alone. "Full demand" means: the surroundings return, the value never gets beyond the store and its neighbouring cells, flips are tested in all these cells, and only the store must recover.

| Store and symmetry | Extra demand | Answer |
|---|---|---|
| 2x2x1, 3x1x1, 2x2x2, none | one round, flips only at the start | found |
| 2x2x2, none | flips only at the start | found |
| 3x1x1 mirror; 2x2x1 half-turn and mirror, or full; 2x2x2 half-turn and mirror, threefold turn, or twelve rotations | none | found |
| 2x2x1, half-turn and mirror | three rounds, flips in two | found, value spreads up to six cells |
| 3x1x1 mirror; 2x2x1 diagonal mirror, or half-turn and mirror | surroundings return | found |
| 2x2x1, half-turn and mirror | flips up to distance 2, only the store must recover | found (second square) |
| 2x2x2 and 3x3x3, full | none | impossible |
| 2x2x2, twelve rotations | flips next to the store too, all must recover | impossible |
| 2x2x2, twelve rotations | full demand | impossible |
| 2x2x1, full | full demand, even if the value may spread further | impossible |
| 2x2x1, half-turn and mirror | full demand | no answer |
| 2x2x1, full, 6 ticks | full demand | no answer |
| 2x2x1, half-turn and mirror | value never outside the store; or flips next to the store too, all must recover | no answer |
| 2x2x2, threefold turn | surroundings return, value never outside the store | no answer |
| 3x1x1 mirror; 2x2x1 diagonal mirror | value never outside the store, or versions of the full demand | no answer, not repeated |
| 2x2x2, none | none | no answer, not repeated |
| 2x2x1, none, 6 ticks | one round, flips only at the start | no answer, not repeated |
| 3x1x1, mirror | surroundings return, flips next to the store too, all must recover | impossible only with the stricter first program, not repeated |
| 3x3x3, full, 6 ticks | one round, flips only at the start | impossible only with the stricter first program, not repeated |

**Used:** about 17 of 30 minutes, 198 of 200 processor seconds, three participants. The shares of the participants were changed within the total.
