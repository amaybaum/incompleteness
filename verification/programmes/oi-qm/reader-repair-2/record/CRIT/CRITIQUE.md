# Critic's list on out/REPORT.md (read 13:07 to 13:12 UTC, 30 December 2026)

Own runs: `mine.py`, `col.py` (own code and own simulation; I had already read `forever.py` and `endless.py` when writing it, so it is a separate program but not a blind one), `rows.sh` (reruns copies of `lazy.py`), reruns of `medium` and `rate`. 52 of 80 seconds used.

**Confirmed.** One-value crystal: returns after 4 ticks; eight cases; four changed cells; shift by 8 cells per 8 ticks (already from two ticks after the flip); store right at round ends 2 to 20; smallest distance 5 for flips in rounds n and n+2. 1,024 / 258 / 766 / 2 / 116 reproduced. All rows of the box table and the 2x2x2 case with three rounds reproduced with the first program (3x3x3 not rerun; the argument by hand is right). The three Lean statements match their description, with the scope limits in 5.

## Must be corrected

1. **The table's first two-value crystal contradicts the box table.** Row "repair demanded for two rounds, conditions 1 to 4" is `x_2x2x1_4_0_MM_..._R2K1D0`: a 2x2x1 store, 4 ticks, diagonal mirrors. The box table says exactly this is impossible under conditions 1 to 4. Reason: that crystal was made with K = 1. The swap of condition 3 touches only cells beyond the store's direct neighbours (`cry.py`, `case`, `r<dist(p)`), so the value may sit in neighbouring cells during a round. Condition 3 as printed in the report isn't met. The same holds for `L888` and `L10108`. The three-round crystal (K = 0) is not affected.
   *Wording, table:* "repair demanded for two rounds; conditions 1, 2 and 4, and condition 3 only for swaps beyond the store's direct neighbours". *Below the box table:* "The exclusion depends on where the swap is made. If the value may also sit in the direct neighbours during a round, the 2x2x1 store with diagonal mirrors has a design."

2. **The main limit of the one-value store is missing, and "two of the 1,024" hides it.** Pulses from elsewhere hit the store. In the four columns through the store I followed all 424 flips from 26 cells below to 26 above. Every one ends as four changed cells. 180 of them make the store wrong at exactly one later round end, at every distance from 5 to 26: half of all flips there. By the exact repetition this goes on at any distance. The count of two arises only because the unit cell used reaches four cells down and three up. SEC/FOURTH.md point 6 reports the effect (a flip in a copy 8 or 16 cells below makes the store wrong once); the report doesn't. So the pulses that save one store damage its copies.
   *Wording, for the sentence "In those 12 rounds only two ...":* "Pulses from other places can hit the store. Of the flips in its four columns, half of those five or more cells away make it wrong at exactly one later round end, however far away they start. Then it is right again. So one store is safe from flips in itself, but not from flips in the medium, and not all copies are right at once."
   *Answer, first bullet, add:* "It isn't protected against flips elsewhere in the crystal."

3. **"In all of them ... the waste comes back and destroys the value" and "In each of them the changed cells fill the neighbourhood" are too strong.** (a) In `loc_s0-0-0_r5R4D1` one value is never wrong up to round 15 and its waste leaves; only the other value fails. (b) In `loc_s0-0-4` and `loc_s4-4-4` the second value has few changed cells that don't fill the neighbourhood (at most about 5 and 9 percent of the cells in any distance range up to round 12). (c) The logs show waste that stays or grows, not waste that returns. (d) The four-round design has no surroundings beyond round 4, so it wasn't followed further.
   *Wording:* "In all seven designs that we followed further (`firstwrong.txt`), at least one of the two values is first wrong at the end of round 3, 4, 5 or 6, because changed cells remain near the store. In most of them they spread; in one design one of the two values survives all 15 rounds."

4. **"New limits, proved": the three-cell limit isn't new, and its condition is missing.** The first report already has it ("Distance (proved, core in Lean)"). It needs equal surroundings for both values at the start; the Answer states it without that.
   *Wording:* "Limits, proved: if the surroundings start equal for both values, these differ in at least three cells (known from the first round, now fully in Lean). New: ..."

5. **"Must travel" is stated too widely in the Answer.** The Lean theorem needs a state that is wrong at a round end. A flip in the middle of a round can be healed before the round ends (the four at ticks 1 and 2 in the crystal are), and then the theorem says nothing about it. It also needs surroundings that return exactly.
   *Wording:* "In exactly returning surroundings, damage from a flip at a round end must travel without limit if the store is to stay right for ever. Such flips are among those every store here must survive."

6. **Box table: "the second program agrees" isn't documented.** Proof files and answers for all rows are SEC's. `answers.txt` has no two-value run of the first program for any of the listed rows. I reran it: all nine cases (3x1x1 with both offsets) and 2x2x2 for three rounds come out impossible, so the claim is right but the record isn't.
   *Action:* put these runs into the record. *Wording:* "Proof files come from the second program and were accepted by its checker. The first program gives the same answers without proof files."

7. **"The symmetry is the obstacle: the same small stores without it have designs" is shown only for 4 ticks.** No design with condition 4 exists in the records for 6 ticks. The found designs also have a symmetry of their own (mirror image with 0 and 1 swapped).
   *Wording:* "For 4 ticks the symmetry is the obstacle: with another symmetry the same stores have designs. For 6 ticks we have no design with condition 4."

8. **Plan items without an answer aren't listed.** 3x3x1 and 3x3x2 were never tried; 8 ticks gave no two-value answer; 3x3x3 with only the threefold turn, and 3x1x1 and 2x2x1 with 6 ticks and less symmetry, gave none. Two faults four rounds apart were not tested for two values (only two rounds apart). First-program answers without confirmation (4x4x4; 2x2x1 with 6 ticks) are left out without a word.
   *Wording:* add a short list "Not answered or not tried" with these items.

9. **`RESOURCES` is still a placeholder.** Before the critic: 2,808 metered seconds (MAIN 2,176, SEC 631), plus about 20 by hand, plus the critic's.

## Should be improved

10. **Endless flips: right, but the reasoning has two gaps, and more is true.** `endless.py` checks distances of 1 to 6 rounds only. For 7 and more one sentence is needed: the older pulses are then only farther out. "At least two rounds apart" means round numbers differing by two or more, i.e. from 5 ticks. My run shows that any two flips three or more ticks apart keep a distance of three or more cells, so they never interact. Direct runs of all 64 ordered pairs in neighbouring rounds are also all repaired.
    *Wording:* "This holds already for flips at least three ticks apart. For flips closer together we have tests only: all 28 pairs within one round and all 64 in neighbouring rounds were repaired."
11. **"More than 40 cells apart"** is wrong for two of the eight cases: it is exactly 40. *Wording:* "at least 40 cells".
12. **"Independent check ... 200 random cases"**: those flips were four rounds apart, so they don't test the two-round claim. *Wording:* "200 random cases with two or three flips four rounds apart".
13. **"Right again" is undefined.** Two of the eight flips leave the store wrong at the end of their own round. *Wording:* "right from the end of the following round on". Also say that the store is zero only at round ends: inside a round its cells change.
14. **"Leave nothing behind", "without a trace"** contradict "Different flips leave different traces outside for ever". *Wording:* "leave nothing behind near the store"; "whether the waste can leave the neighbourhood for good".
15. **"The sharper demand fails so far"**: in two of the three searches value A was the crystal itself; only two positions of the store were asked; no proof file, no second program. *Wording:* add these three limits.
16. **Large patterns:** no log of these runs is stored. My reruns with `rate` give means of 27 to 52 rounds for the best patterns at flips every four rounds; with one flip the weaker value of the best pattern lasted 50 of 60 rounds on average. *Wording:* give program options and numbers, or "roughly 30 to 50 rounds", and drop "many ... survive one flip for 60 rounds" unless a log shows it.
17. **"Exactly repeating surroundings aren't [the problem] either"** is shown for one value only. *Wording:* "For a single fixed content, neither repair nor exactly repeating surroundings are the problem."
18. **Next step:** "quiet" means at most eight changed cells after 12 rounds, not that the pulses miss the store. Add as a condition that pulses must not hit the store, or only between round ends.

## Verdict and forecasts

"Partial" follows from the plan: conditions 1 to 3 for two rounds are met by `2x2x1_T4_o0_F_r1_twC2` and others. The forecasts are scored fairly. The Answer should name the partial design first, because the verdict rests on it and not on the one-value crystal.

## Language

Explain at first use: crystal, store and box (both are used for the same thing), unit cell, solver, proof file, closed world. Say once in plain words what condition 3 is for. "Value only inside the store at round ends and at every swap" can't be understood; write "every swap exchanges all cells outside the store". Replace "`core.py`" and "OI's sense" by plain words. The title asks a question that the Answer doesn't answer directly; begin with "With one fixed content no, with two values so far always".

## Second look

Read only, 13:13 to 13:15 UTC, on the rewritten REPORT.md and the stored logs. The 18 points are taken in, except for the rest of point 15. Four corrections remain.

1. **New error.** "These designs live in crystals, so they can be followed further" is wrong. The designs named just before it (three, four and eight cells, the four-round design, 18 of 128) have a finite pattern as surroundings and can't be followed further. *Wording:* "The designs above have surroundings fixed only for the rounds asked for. Seven other designs live in crystals and can be followed further."
2. **Sharper demand, limit missing (point 15).** In three of the four excluded cases one value was fixed as the crystal itself, and only two positions of the store were tried (w4, w6, w8). *Wording, add:* "In three of the four cases one of the two values had to be the crystal itself, and only two places for the store were tried."
3. **"So if flips happen everywhere at a constant rate, ever more pulses arrive"** is an estimate, not a result: collisions of pulses and the spreading damage weren't followed. *Wording:* "So if flips happened everywhere at a constant rate, we would expect more and more pulses to arrive; this wasn't calculated."
4. **"The time limit of 60 minutes was kept"** can be stated only at the end (limit 13:35 UTC). Check it then.

For the record, the first program on 2x2x2, rotations, three rounds, without condition 4 (critic's run at 13:10:02, not in rows.txt): `2x2x2_4_0_T_0_R3 -> impossible | proposals 4, cases used 18 of 32, variables 6005, clauses 302088, 3.2s`.
