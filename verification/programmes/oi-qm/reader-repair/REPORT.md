# Can a reader repair its own memory?

*Report on the repair round, 30 December 2026. Research draft, no change to papers or premises*

> **Work in progress.** First version, not yet read by the critic.

## Answer

**Not found, and not ruled out.** Under the rounded rule we have no memory that meets the plan's conditions. We also have no proof that none exists. The round stopped early because no design met the conditions and the computing time was nearly used up.

- **What works:** incoming patterns exist that restore either of two stored values after a flip in the store at any moment of a round, even a pattern that is the same in every round.
- **What's missing:** in all of these, the value also steps out into neighbouring cells during the round. Either a flip out there destroys it, or a copy outside may be what brings it back. The plan excludes the second and requires protection against the first.
- **What we learnt:** a memory needs work cells besides its storage cells. That has a short proof, checked in Lean.
- **Not reached:** the full test of a tool (step A), requests, two faults four rounds apart, and the price of parity.

## The question

The law is OI's rounded rule for digits 0 and 1 on the cubic lattice: a cell flips its earlier value exactly if two, three or four of its six neighbours are 1. A reader sits in a finite box. The same supply arrives every round. One cell flips at an unknown time and place. Can the box keep an unknown stored value and return to normal?

## What the search found

A logic solver looked for incoming patterns. Rounds had 4 ticks. "Restored" means right at every round end at least four ticks after the flip. All rows cover the store itself, both values and every tick of the first round.

| Found design | Same supply every round | Where the value is | Flips next to the store |
|---|---|---|---|
| Three cells in a row | yes | up to two cells outside mid-round, back at each round end | not tested apart |
| Square of four cells, first | yes | one cell outside mid-round, back at each round end | **16 of 64 destroy it** |
| Square of four cells, second | no, two rounds only | up to four cells outside, also at the round end (26 cells) | none of 208 at distance 1 and 2 destroy it |

The second square looks best but proves least. After round 1 the surroundings still differ between the two values, so they may act as a backup. The first square is honest at the round ends but not protected in between. A separately written program confirms both squares; a slower one confirms the row of three.

**The honest version** asks for all of this at once: the same supply every round, the value never beyond the box, and protection in every cell of the box. For the square with its neighbouring cells the solver gave no answer in 12 seconds. Several smaller or more symmetrical versions are impossible according to the solver (annex). We have no separate certificate for those.

## What a memory must have

1. **Work cells (proved, Lean).** Suppose the surroundings never differ between the two values, and the two values differ in every digit of the box at every tick. Then the surroundings never react to anything in the box, and no wrong content is ever repaired. Reason: an outside cell touches only one cell of a solid block, and a flipped digit simply looks like the other value. So some cells of the box must at times be equal for both values. This holds for every reversible law of this kind, not only the rounded rule.
2. **Distance (proved, core in Lean).** The two stored values must differ in at least three cells at every moment.
3. **Traces must meet (proved on paper).** If the supply sweeps the storage cells one by one, so that the traces of single flips never touch a common neighbour, the memory is lost with the faults.
4. **Active surroundings (proved on paper).** In blank surroundings no fault is ever forgotten. A box of 12 x 12 x 12 needs at least 96 ones and 11 open exits within every repair time.

Points 2 to 4 come from the opponent, who worked separately. Points 2 to 4 for finite boxes assume that waste which has left never comes back.

## What helps a tool

Lines sweeping through space can clear a stray digit whose place nobody knows. In one search five supplies of 2,062 brought every one of 4,096 contents of a small box to one fixed content. That is the core of resetting a tool to a known state. It isn't yet step A: flips came only at the start of a round, waste was dropped rather than followed, and no request was answered.

## What this means for OI

- The rounded rule isn't in the position of the additive law. There, forgetting every single flip means forgetting everything (Lean). Here two values can be restored in the store, so that proof can't be carried over.
- Whether OI's law supports a lasting observer stays open. Nothing here is evidence against it beyond the very small boxes named in the annex.
- The surroundings do much of the work. Even a success would show a memory kept by a well-ordered supply, and where that supply comes from would be the next question.

## Forecasts

Step A was given two chances in three and wasn't reached. Step B was given one in four and wasn't found. The price of parity couldn't be measured, because there is no frozen device.

## Recommendation

Accept this as conditional research and keep the draft open and unmerged. One further round is worth it, because the limit was computing time and not a known obstacle:

1. **Honest small box.** The square of four with its neighbouring cells, and one size larger, with 4 and 6 ticks per round. The aim is a design or an impossibility with a certificate that a second program can check.
2. **Only if a design appears:** follow it for at least four rounds with all waste, then two faults four rounds apart, then faults in the supply.
3. **Stop** if all these sizes are impossible or unanswered. Then the question should rest until there is a new idea.

Cost: at most 60 minutes, 3,000 processor seconds, three participants. Requests, two stored digits and parity would come after that.

## Annex: every solver question

Round of 4 ticks and flips at any tick of the first round, unless stated. The symmetry is demanded of the supply and of both stored values. "Honest box" means that flips are tested in the store and the cells next to it, and all of these must return to normal.

| Store and required symmetry | Extra demand | Answer |
|---|---|---|
| 2x2x1, 3x1x1, 2x2x2, none | flips only at the start | found |
| 2x2x1, none, 6 ticks | flips only at the start | no answer |
| 2x2x2, none | none | no answer |
| 2x2x2 and 3x3x3, full | none | impossible |
| 3x3x3, full, 6 ticks, flips only at the start | one round | impossible |
| 2x2x2, twelve rotations | none; honest box | impossible; impossible |
| 2x2x1, full | none | impossible |
| 3x1x1 mirror; 2x2x1 and 2x2x2 half-turn and mirror; 2x2x2 threefold turn | none | found |
| 2x2x1, half-turn and mirror, three rounds | flips in two rounds | found, value spreads up to six cells |
| 3x1x1 mirror; 2x2x1 diagonal mirror | same supply | found |
| 2x2x1, half-turn and mirror | same supply | impossible |
| 2x2x1, half-turn and mirror | value never outside | impossible |
| 2x2x2, threefold turn | same supply, value never outside | impossible |
| 3x1x1 mirror; 2x2x1 diagonal mirror | value never outside, with and without same supply | no answer |
| 3x1x1, mirror | same supply, honest box | impossible |
| 2x2x1, half-turn and mirror | honest box | impossible; no answer with a longer repair time |
| 2x2x1, half-turn and mirror | flips up to distance 2, only the store must be right again | found (second square) |
| 3x1x1 mirror; 2x2x1 diagonal mirror | same supply, flips next to the store or further, only the store must be right again | no answer |

**Used:** @@T of 30 minutes, @@S of 200 processor seconds, three participants. Shares between participants were changed twice within the total.
