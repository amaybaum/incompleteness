# Reply to the opponent of line O

Every correction was checked against the Lean statements or with an own run (`hands.py`, `raw3.py`, lane programme and raw rule, output in `check.log`).

| # | Verdict | Why |
|---|---|---|
| 1 | accepted | The Lean hypothesis says that the column holds this one signal and nothing else. In the AND device the signal does run on; the trace is the echo. "Common reason is proved" was too strong. I didn't recheck #2144; the report only says that resting cells aren't covered |
| 2 | accepted | `and_all_words` needs no equal number of answers. The code serves clocks fixed in advance. Necessity isn't shown |
| 3 | accepted | Spacings 238, 240, 242 are in the code of `chain.py`. Own test with equal spacings: no answer after the first cycle in 256 random histories |
| 4 | accepted | Own run: hand 5 cells below, selection wrong in 0 of 512, record wrong in 448 of 512. The figure 297 of 512 for the chain was not repeated and isn't quoted; my count for single cycles is 32 of 128 |
| 5 | accepted, with credit | Own run: hands at 10 below and 50 above, 0 bad in all 16,384 pairs, shield conditions never broken; raw rule with random surroundings 0 bad in 4. Plan hand at 10 or 20 cells: 16 of 128 wrong, at 30: 0. The 512 pairs with random surroundings are quoted as the opponent's. The range 6 to 12 cells wasn't repeated and isn't quoted |
| 6 | accepted | Own run over all 128 cycles: smaller distance 12 means answer 1, 14 means answer 0 |
| 7 | accepted | Own run: with all four slots asked both facts come out in 512 of 512 histories. It is a choice between carriers |
| 8, 9 | not mine | They concern the Bell part |

Remark on "the widths are printed by no program": right. They are counted from the code: questions 0…45; echoes from 11 to at most 115. The report says so.
Nothing was rejected.
