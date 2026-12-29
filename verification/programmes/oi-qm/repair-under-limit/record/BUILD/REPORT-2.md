# BUILD 2: law KICK as one step map; places and speeds alone decide who meets whom
## Results first
1. **It runs.** One uniform, one-to-one step map on a plane lattice (7 contact rules + move). A standing block is repaired by passing streams, with nobody choosing meetings. A shift may come at ANY tick. A late question, whose direction is a digit the same law has just read from an unread pair, is answered exactly.
2. **Tests:** ALL 729 contents x 40 shifts x every tick of one period (933,120 runs, kicks and token digits random): 0 wrong. 60 cycles with random shifts at least 62 ticks apart: 0 wrong (306 records, two batches).
3. **Limit:** at most n of 2n digits become facts, for every start arrangement that meets the start conditions (PROVED: every contact belongs to KICK's class, REPORT.md Theorem 2). In 12 runs of the machine: 0 record digits before the question, 1 after it.
4. **Supply stops:** the function is lost, the limit stays. **Repair tokens on a closed ring, unlimited count:** the function fails at the first return; the limit never. **Question tokens on a ring, count mod T:** the limit fails in pass 2T+1 (T=1..4 tested).
5. **A clock is hidden in the geometry:** starting places and equal speeds are the timetable. It is prepared, not made by the law.
6. *Against my sheet:* repair tokens that are always active (T=1) can circulate on a ring and the repair keeps working with 8 tokens in all (3 to 8 cycles run; it has to, because at T=1 row 5 always reads and the reading doesn't depend on d). That machine showed no extra digit (one run), but the law no longer protects: returning question tokens give both digits.

## The law (q=3)
**Particles**, each with a place (x,y) and a fixed speed: *pair* (role label; fact c; hidden x,p), *token* (digit d, whole-number count t), *fact carrier* (eight facts r[e][k], count m), *disturber* (a,b). Roles of pairs: cell j=1..5; probe (kind k=1..4, round e=1,2); questioner; adder.
**One tick:** sub-steps 1-7, then everybody moves by its speed. A sub-step acts at a site if exactly one particle of each of its two types is there; others on the site don't matter.
| | meeting | effect |
|---|---|---|
| 1 | disturber, cell | (x,p) += (a,b) |
| 2 | probe, cell | probe x += the part of S_k at cell j; the cell is kicked by the probe's p (B1) |
| 3 | questioner, cell | cell turned by the questioner's fact c: c=0 not, c=1 x->p, p->-x, c=2 x->x+p |
| 4 | adder, cell | adder c += cell c |
| 5 | token, any pair | if t=0: c += x, then p and d change places. Always t += 1 |
| 6 | carrier with m=0, probe | probe x -= c, then c and r[e][k] change places: the probe is as new |
| 7 | carrier, cell | if both rounds agree and stand for a single shift at this j: take it out. Always m += 1 |
**One-to-one (PROVED):** a sub-step changes neither places nor types, so the same pairs are found going back; in each row the amounts depend on what the row leaves unchanged (row 5: the count tells; rows 6, 7: m). *Check:* 60 crowds of 40 particles of all types, random places, speeds and counts, also mod 2 and 3, 25 ticks and back: 0 not restored; 60 more on rings: 0. All seven rules occurred. CONTROL, sub-steps undone in the wrong order: 13 of 60 not restored.
No forces: nobody changes speed. The cells stand because they start at rest; bonds, energy and pushes of RC are not included.

## The arrangement
Cells at (0,0)..(4,0). Period 32 ticks. In cycle m:
- eight probes fly right in row 0, two apart (kinds 1..4, round 1; kinds 1..4, round 2), first at cell 1 at tick 32m+10;
- eight fresh tokens fall down column 6, each arriving with its probe: the four combined digits become facts, twice;
- one fact carrier flies left in row 0, meets the eight probes behind the block (last one first), takes their facts, then crosses cells 5..1 and repairs. It leaves with eight facts. Later carriers meet old probes harmlessly, since those are already clean; a carrier that has crossed the block does nothing to the next probes (m not 0).
**Why two rounds:** a shift in the middle of a round gives a wrong partial reading; then the two rounds differ (or both are 0) and nothing is done until the next cycle. A shift is gone at most 60 ticks later.
**Question:** a questioner (both digits unknown) meets a token in column -3; its x becomes the fact c. It crosses the block and turns every cell. Five tokens fall on the five cells at once; an adder crosses and sums. The sum is X, P or X+P for c=0,1,2. The adder's fact could steer anything further (not shown).

## What must be prepared
- **Contents:** S_1..S_4 = 0, the other digits uniform, independent of all else. **Unknown to everybody, uniform, independent:** p of all probes and helpers, d of every token. **Known and clean:** probes x=0, c=0; carriers all 0; counts 0.
- **Order in the streams:** probes spaced 2; token i arrives in column 6 with probe i; carrier starts at the place that meets probe 8 just behind column 6; period at least 30. These offsets are the clock. Order among kinds inside a round doesn't matter (they commute), order of rounds does.
- **Disturber:** one cell per shift, not closer than about 60 ticks; its digits must not depend on hidden contents.
**Bill per cycle:** 8 tokens (8 unknown digits), 1 carrier (8 clean facts), 8 probes. The probes leave as good as new, but in this arrangement they fly off; on a closed row they could serve again (not run). Out: 8 spent tokens, the carrier with 8 facts. The question: 6 tokens, 1 questioner, 1 adder, the block.

## Tests (move.py, tm.py, tn.py; SHEET-2 hashed first)
| test | result |
|---|---|
| ALL contents x 40 shifts x 32 ticks, 4 cycles, then question; digit asked 0/1/2 about equally often | 933,120 runs, 0 wrong |
| 60 cycles, gaps at least 62 / 50 / 40 / 20 ticks (CALCULATED) | wrong: 0 of 306 / 0 of 72 / 58 of 216 / 33 of 54 (control) |
| record digits that are facts, before and after the question, 12 runs with a shift (linear forms) | 0 and 1 in all |
| CONTROL supply of repair tokens ends after cycle 10; question after 12, 14, 16, 20, 30 cycles | share wrong 0, .72, .72, .72, .56; facts about the record still 1 digit |
| repair tokens: ring of 8, unlimited count | from the first return on, tokens show nothing: shares wrong .66 to .84; at most 1 digit is a fact (one run; PROVED above) |
| same, count mod 1 | 0 wrong after 3..8 cycles, 1 digit (one run). Mod 2, 3: by the rule it repairs only in cycles with count 0; shares wrong 0 to .72, depending on the cycle asked |
| question tokens on rings, one questioner per pass, 20 runs each, digits that are facts | unlimited: 1 in passes 1..10. Mod 1: 2 from pass 3. Mod 2: from pass 5. Mod 3: from pass 7. Mod 4: from pass 9 |
**So: function first or protection first?** Unlimited count: function only. Count mod T>1: the repair pauses in pass 2, the limit fails in pass 2T+1 (one active pass brings the partner back into the cell, the next one shows it). T=1: the function doesn't fail, the limit fails in pass 3: a law that recycles its waste without a count keeps working and stops protecting, and the repair itself gives no sign of it.

## Limits
- By hand: the table of rows 1-7, role labels and what each kind collects (so the code sits in rows 2 and 7, not in hooks), the look-up of row 7 as one contact with a carrier of eight facts, the count, the timetable, endless streams.
- Row 7 reads eight facts of ONE particle; "facts may be computed freely" is used inside the particle.
- Not covered: shifts hitting probes, tokens or carriers; lost or late particles; more than one shift per 60 ticks; forces and bonds holding the block; how blocks, clean carriers and unknown digits come about. A random start would not run.
- The limit concerns facts. Insiders holding a cell and its spent token hold both digits; no rule shows them while the count is unlimited.
- First ring run counted correct answers as wrong, because a ring token touched the questioner after the answer; the comparison (not the law) was corrected and the function part rerun. One run (gap 20) was cut off by the time limit and repeated with fewer records. The one-to-one check got its rings and its control after the first version of this report. 132 of 200 s used.
