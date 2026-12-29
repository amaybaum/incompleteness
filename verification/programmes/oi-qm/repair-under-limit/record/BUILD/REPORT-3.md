# BUILD 3: a row of 20 blocks, one observer, each answer chooses the next question
## Results first
1. **It works in one step map, on a prepared timetable.** 7 random arrangements of 20 blocks, 30,780 answers, 1,534 shifts, 4,300 to 5,300 particles, up to 2,929 ticks: 0 wrong (CALCULATED). One whole run went back exactly.
2. **Changes to the seven rules:** row 7 acts only while the carrier's count is 0..4 (NEW condition); one NEW particle, a messenger, with one NEW rule 8 (messenger and adder, or messenger and questioner, exchange facts). For the version with three copies, row 3 turns by the majority and row 8 writes the majority. Row 9 is only the noise on facts.
3. **Limit in the run:** no record digit is a fact before question 1, then exactly one more per question, one per block at the end (5 blocks, 2 runs, linear forms). The bound (n of 2n, also one of two per block) is PROVED for these rows too: 8 and 9 only move or shift facts, 7 shifts by facts.
4. **Three gaps, measured.** (a) A shift from 33 ticks before to 8 ticks after the questioner reaches the cell is not repaired. (b) Three copies carry one changed copy at every OTHER block; at every block they fail (my sheet expected 0 wrong). (c) Faults in probes, tokens and carriers are not covered.

## The arrangement (all in one line)
Blocks stand in row 0, distances 44 to 190, random. **One stream of probes serves all blocks:** each block's carrier makes them as new, and they fly on to the next. Period 64 ticks. Each block has its own column of tokens and its own carriers, flying left. A carrier starts with count minus (cells it will pass first), so it wakes at its own block and is spent after it. Block b is kept from tick 0 until its question, about 230 to 2,869 ticks.
**Observer:** questioner and adder ride 12 apart behind the last probes. Five tokens fall on the block between them; the adder sums. A messenger (speed 2, coming from behind) takes the answer from the adder, leaves it clean, and hands it to the questioner, taking the old question along. Direction 1 is read from an unread pair.
**Why at most 32 blocks at period 64:** carriers of two blocks on the same site block each other, so all places must differ mod 32. Longer rows need longer periods, hence rarer shifts.

## Tests (chain.py, tc.py, tl.py; SHEET-3 hashed first)
| test | wrong |
|---|---|
| 20 blocks, shifts at least 94 ticks apart per block, at any tick up to about 40 before the question | 0 of 30,780 |
| back exactly: 20 blocks, 2,929 ticks; 120 random crowds with all nine rows / CONTROL undone in wrong order | 0 / 12 of 60 |
| only block 1 changed, all else equal: share of later questions that change, block 2, 3, 4 ... 11 | .65 .48 .33 .24 .21 .14 .09 .06 .03 .01; all answers right |
| CONTROL no messengers: adder wrong after block 1, 2, 3 (of 243) | 0, 160, 160 |
| CONTROL shifts 30 apart / row 7 without its new condition (of 1,944) | 1,211 / 1,138 |
| one shift 60, 40, 35, 34 ticks before the question / 33, 20, 0, -8 / -9, -12 (of 432 each) | 0 / 184, 306, 316, 76 / 0 |
| three copies, one copy changed (adder, messenger or questioner, any moment) at every other block, 120 rows of 6; 2 rows of 20 | 0 of 6,480; 0 of 9,720 |
| same at every block, 60 rows of 6 | 168 of 3,240 |
| CONTROL one copy only, changed at every other block, 20 blocks | 2,462 of 4,860 |
Reason for (b): damage left in an adder just after the messenger went by spoils that copy at the next block; a second fault there makes two.

## The five properties, strictly
| property | shown | not shown / bought |
|---|---|---|
| reusable communication | the same questioner and adder carry facts through 20 blocks, clean each time | only along the prepared line, no two parties; one clean messenger and 5 unknown digits per question |
| rejection of physical faults | single shifts of a cell, any place and amount; one changed copy of the observer's fact per two blocks | gaps (a), (b), (c); cell facts between reading and adding are single; faults must be rare |
| durable memory | record exact for up to 2,869 ticks, 45 cycles | lasts as long as the supply: 8 unknown digits, 1 clean carrier per cycle and block; one question uses the record up |
| observer that renews itself | after each block clean facts again; probes serve block after block | NOT self-made: renewal means exchange with clean messengers and fresh tokens laid out at the start; nothing makes supplies or a new observer |
| limit on extraction | PROVED for every arrangement, no timetable needed | needs that all token digits and partner digits are unknown to everybody and independent, and an unlimited count |
**So:** all five appear together in one law, but only the limit is independent of the timetable. Function, renewal and durability are bought with clean carriers, unknown digits and exact starting places. This is not an autonomous observer from a general start.
**By hand:** the rows, the code in the role labels, the carriers' start counts (an address), the timetable, the row-7 look-up and the majority inside one particle, speed 2 as a jump over one site. The version with three copies starts with a known first question (X). 176 of 270 s used.
