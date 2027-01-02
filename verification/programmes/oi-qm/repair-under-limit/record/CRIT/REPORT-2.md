# CRIT 2: KICK as one step map, the Lean files, the row of blocks
Own programs: $ROUND/N7/CRIT/m.py (machine written anew from the text), m2.py, ch.py (faults put into BUILD's chain.py), Kick2.lean. q=3. "Fatal" = the late answer is wrong in some run although three or more undisturbed cycles follow. All counts CALCULATED unless marked.

## A. Worst first
1. **"A shift may come at ANY tick" is too strong.** True for a shift followed by one full reading. Question at tick 138: shifts up to tick 106 are all repaired; from tick 107 to 146 (31 ticks before the question until the last cell is read) the share of wrong answers rises from .12 to .75. BUILD's test M2 only used shifts in cycle 2 of 4, so it couldn't see this. REPORT-3 gap (a) says it openly (33 before to 8 after); REPORT-2, result 1 should say it too.
2. **The fact c of a cell has no protection at all.** Changed by one unit at any time before the question: 480 of 480 cases fatal (nothing ever reads or cleans it; the adder adds it in). REPORT-2 doesn't list this; REPORT-3 calls cell facts single only "between reading and adding": it is the whole waiting time. In the row: that block's answer wrong in all runs, the later answers .4 to .7. Repair: clean c before the question, or read into a fresh fact.
3. **One wrong count breaks the limit, not the function** (algebra, exact): all five x read, ONE used token put back to t=0, meets its cell again, turn, fresh token: both protected digits are facts (2 instead of 1). So the protection rests on every single count of every spent token near the block, for ever. No contact of the law changes t back; a physical fault could.
4. **A probe whose p is changed between its 2nd and 3rd real cell** leaves a damage of two cells that is never repaired: 16 of 768 p-faults (8 probes, 48 ticks, 2 amounts), wrong share .67 after 3, 5, 12 and 25 cycles. In the row the same fault ruins only the block it happens in (.53 to .68 wrong there); later answers change because the question does.
5. **The observer in the row:** a messenger that starts with one wrong fact gives a wrong answer at the next block in all runs; a missing one spoils what follows (as BUILD's control without messengers). One tick late: harmless in 4 arrangements. A missing carrier: harmless in 4 arrangements.

## B. Single faults, compared with the first version
| fault, at every tick of a cycle | fatal now | first version |
|---|---|---|
| shift of a cell (x or p), cycle 2 of 5 | 0 of 960 | 274 of 1040 |
| probe x / p / c | 0 / 16 / 0 of 768 each | 38 of 208 in all |
| token digit d; token count t (+1, -1, +2) | 0 of 768; 0 of 1152 | - |
| carrier: one of eight facts; count m | 0 of 768; 0 of 144 | - |
| cell fact c | 480 of 480 | (not separated) |
| one probe, token or carrier missing, 1 or 2 places late, 1 early | 0 of 17 particles | - |
| same, plus one shift nearby (two faults) | 3 of 8 probes, 3 of 8 tokens; carrier 0 | - |
| one cell missing or 1 place off | wrong share about .67, all five cells | - |
Reading twice is a real gain: the large leak of the first version is closed. The function of the REPAIR tolerates a wrong t; the QUESTION doesn't (its tokens, questioner and adder are single).

**Safe distance:** all 40 x 40 pairs of shifts, all 32 phases, two runs each: wrong up to distance 49 (29 of 51,200 there), 0 of 51,200 at each of 50 to 62. So 50 ticks, not about 60, is enough for two shifts; 60 is a safe rounding.

## C. The limit in the machine
- By thought: every row either is a pairing-keeping step chosen by facts, a shift by facts, a motion of facts, or a one-use exchange. So the claim follows from Theorem 2 for insiders who set all places, speeds, roles and facts. A start count may be ANY whole number: a count below 0 only delays the single exchange. REPORT-2 asks for more than it needs here.
- 500 random crowds on a small closed lattice, counts 0 to -3, known facts at random: at most 1 digit (0 in 477, 1 in 23). CONTROLS: count mod 2: both digits in 17 of 150; mod 1: 34 of 150; p of all helpers known: 1 of 300. Few crowds learn anything, so this supports the proof, it doesn't replace it.
- Needed and to be kept in the sentence: p of ALL helper pairs (probes, questioner, adder) and all token digits unknown to EVERYBODY, uniform, independent; disturber digits not tied to hidden contents; unlimited counts.

## D. Lean
- Kick.lean, Known.lean, Swap.lean recompile, hashes match, no sorry, standard axioms only.
- **Kick does close the gap I named** ("they assume compatible digits"): `asked_compatible` proves it for every plan and branch, with the real exchange, and `kick_names` bounds every rule by q^-n over all starts. No hypothesis is hidden in a definition. Start conditions can be met: `crit_instance` (LEAN, mine).
- The control was only shown as a formula. I proved the real one (LEAN, `crit_known_token`): if ONE token digit is known, one rule names every message, always.
- Gap: the questioner's turn for fact 2 (x -> x+p) isn't in the list of contacts. Harmless: three gates with a second pair give it (LEAN, `crit_shear`).
- Kick is about plans, not about the machine: that every arrangement of the step map is such a plan is by hand. So is averaging over unknown disturbers.
- Swap.lean: true but thin. That the facts name the difference is a HYPOTHESIS (`repair`), so "the repair is the spy" holds for repairs by facts only; `block_is_fact` is about a defined list of differences, not about a repair. Known.lean: right; for one branch, in dimensions.

## E. The row (REPORT-3)
Four blocks, one-copy version, no extra faults: 0 wrong in 4 arrangements of 243 runs. The version with three copies I haven't tested. The strict table there is fair; add A2 and A5 to "not shown". "Renews itself" means: gets clean facts from messengers laid out at the start.

## E2. LEAN/REPORT-3 (one cycle repairs)
Honest: nothing certified (the last runs were cut off). So "repairs for ever" is BUILD's test plus an argument by hand, NOT a Lean result. I checked the hand argument for q=2,3,5,7,11 (ALL CASES, h.py): single shifts all have different, non-zero digits; the pairings are as said (X with P: 5). The four gates for X - 2sP are right only with the CELL in the role the probe has in row 2; the law's rows never allow that, but row 3 does the turn there anyway. The planned theorem puts shifts between whole cycles only, never inside a reading; that part would stay a test.

## F. The fairest sentence
One and the same reversible law, KICK (seven to nine contact rules put in by hand), carries all five functions together in tested arrangements: facts passed from block to block (two rules added), single shifts of cells rejected, a record kept as long as supplies last, an observer cleaned after every block, and at most half of the record's digits ever becoming facts. **Only the last is proved for every arrangement**, and only while all partner and token digits are unknown to everybody, uniform and independent, and spent tokens are never set back. The other four need a prepared timetable, an endless stream of clean carriers and unknown digits, faults at least 50 ticks apart (94 in the row, whose period is 64), never within about 32 ticks before or during a question, and no fault in cell facts, in probe partners inside the block, or in the question's own particles. So: compatible in one law, yes; arising from a general start or renewing without stored supplies, not shown.
