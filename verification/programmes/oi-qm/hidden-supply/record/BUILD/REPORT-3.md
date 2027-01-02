# BUILD 3: noise on everything that takes part (clock and look-up perfect)
## Results first
1. **My earlier device fails this test, the repaired one passes.** With the old look-up 24 of 1,248 single faults ruin the record for good, so in the end its life goes like 1/e. The repair needs **no flag cell and no new contact, only a larger look-up and a good order of the contacts.**
2. **New device: ALL single faults harmless** (every place, tick and shift of one cycle: 1,248 with one reading per check, 5,664 with three; error-free otherwise, back to a clean device within four further cycles).
3. **Life ~ 1/e^2 stands with noise everywhere:** about 0.0011/e^2 ticks. Independent estimate from pairs of faults: 0.00113/e^2 (CALCULATED).

## What takes part
Tick = one contact step. A check takes 5 ticks: four gates of the stream cell with block cells, then the exchange of its x with a register digit; after that it is closed. A cycle is 20 ticks (60 with three readings). In every tick, each with chance e: each of the five block cells and the stream cell gets one of the 8 shifts of (x,p); each of the 8 register digits (24 with three readings) gets a shift. Not noisy: the clock and the moment of look-up and shift.

## The faults that kill the old device (ALL CASES)
All 24 are of one kind: **the p of the stream cell changes just after its second contact** (4 checks x 2 amounts of p x 3 of x). The last two cells then get a wrong kick: an error in two cells. After the first or third contact the same change counts as an error of one cell only (up to a kick along the whole check, which is harmless). All faults in block cells, in the register and in x are repaired or ignored.

## The repair
Four checks mod 3 give 81 different signs; single shifts use 40, "nothing" one. So 40 are free. The dangerous two-cell errors are only 8. **If the contacts come in a suitable order, these 8 have 8 different signs of their own**, and the look-up simply takes them out. The other 32 signs get some two-cell error, so that the device never gets stuck.
- 16 of the 1,296 orders do this (only the split into first and last two contacts counts). Used, cells numbered 0-4: check 1: 0 3 | 1 2, check 2: 1 4 | 2 3, check 3: 0 2 | 3 4, check 4: 0 4 | 1 3.
- Still one-to-one (a shift chosen by facts). The limit holds as before (PROVED): contacts are the same, kicks still come only from unknown p; a noisy p is just as unknown, if the noise is independent.
- With two-valued digits this way is closed: 16 signs, all used by nothing and the 15 single errors. There one needs a flag cell that watches p between the contacts, a known tool of fault-tolerant codes (from memory). Whether the way without flag is known for three values, I haven't checked.

## Life (full.py; sheet hashed first; at least 435 losses each)
| e | .003 | .001 | .0003 | .0001 | life * e^2 |
|---|---|---|---|---|---|
| **new device, clean stream** | 222 | 1,353 | 13,341 | 110,092 | .0020 .00135 .00120 .00110: levels off |
| new, 10% spoilt stream cells, 3 readings | - | 747 | 5,481 | 40,789 | .00075 .00049 .00041: still falling slightly |
| CONTROL old look-up | 204 | 1,154 | 8,333 | 44,138 | .0018 .0012 .00075 .00044: keeps falling |
| bare cell | 333 | 1,000 | 3,333 | 10,000 | |
- **Pairs of faults** (120,000 random pairs per distance): share that kills, second fault in the same cycle or 1, 2, 3, 4, 5 cycles later: 12%, 11%, 6%, 0, 0, 0. No single fault kills, so losses per cycle are (number of pairs) x e^2, which gives life * e^2 = .00113 for e -> 0.
- The new device beats a bare cell below e of about .0013 (clean stream) or .0005 (10% spoilt).
- **CONTROLS, single faults that kill or stay:** new look-up with a bad order of contacts 18; without agreement of two cycles 280.
- A tick here is a fifth of the tick in REPORT-2, and register and stream cell are now noisy too, so the constants can't be compared directly.

## Limits
- Perfect: clock, order of contacts, look-up and majority as one step. A look-up built from noisy contacts isn't tested; it could bring back a rate ~e.
- Spoilt stream cells aren't rare faults of order e: with fixed m they set a floor of losses of their own when e -> 0, so m must grow slowly as e falls.
- Still one record, one block: 1/e^2 is the end for this size. Questions, preparation and motion on a lattice aren't included. Checked by one AI participant only. 19 s used for this card.
