# REUSE, second card. Both tables agree, once two gaps in the text are filled
Programs two.py, two_b.py, swap.py, written from the two reports only; I didn't open BUILD's or OPP's programs. 1.3 s used.
## (a) BUILD, "ALL PLANS, memory 1 bit, 4 steps": agrees
Exact optimum over all 24 one-to-one maps of (memory, window) at each of 4 steps (up to a flip of the memory bit). p is in the window at the start, the rest of the store is even.
| N | BUILD | mine, memory starts as a known 0, new map each step | one fixed map |
|---|---|---|---|
| 4 / 5 / 6 (12, 12, 8 draws) | .63-.88 / .50-.63 / .38-.47 | .62-**1.00** / .50-.62 / .31-.50 | .62-1.00 / .56-.62 / .34-.59 |
| 7 / 8 (3, 2 draws) | .25-.33 / .21-.23 | .28-.34 / .21-.23 | .30 / .17 (1 or 2 draws) |
- Controls: shift register N=4: 0, 0, 0, **1.0**; N=5: 0 through step 4. One fixed linear map, N=4: 1.0 in 12 of 12.
- **Unclear 1: how the memory starts.** If it starts with an unknown bit, all values are lower: .50-.75, .31-.50, .19-.31. The table fits only a *clean* bit. Say so: one clean bit is part of the attack.
- **Unclear 2: "linear" control.** It holds for ONE linear map repeated. With a new linear map each step only 7 of 12 draws reach 1.0 in 4 steps (N+2 steps may be needed).
- The ranges are ranges of few draws: at N=4 some non-linear stores are completely open. Write "seen in k draws", and don't read a law from N=4 to 8: the values about halve per two digits, over a very short range.
## (b) OPP, section 3: agrees
Forms over three values, five-cell code, one probe used again, one contact per stirring, random linear store, one loose cell.
| N | 1 | 2 | 4 | 8 | 16 |
|---|---|---|---|---|---|
| OPP | 3-7 | 4-6 | 5-7 | 3-8 | 11-12 |
| mine (12 runs each, 5 for N=16) | 3-8 | 4-7 | 4-6 | 5-8 | 10-12 |
- Controls: fresh digits: never in 60 rounds (3 runs). No exchange after round 1: never in 40 (N=4 and 8, 4 runs each). Kicks known: 2-5 rounds (OPP 3-8).
- The exception holds: all cells with x known, target p: never in 40 rounds, with the store and with known kicks.
- **Unclear 3: the start.** I assumed: block of own cells, four with x and one with p known; the foreign pair, both digits unknown, is the loose cell. N = the store, the probe's partner extra. The text should say this. N/2 holds for large N only; about 4 rounds come on top.
## For the final report
**BUILD's "(f) finite: exponential" and OPP's "(f) finite: linear, any mixing" aren't the same observers.** BUILD's have R digits in all, notes included. OPP's have a finite region but keep every fact and compute without limit; that is BUILD's (a). Both can be true; under one name (f) they contradict each other. Name them by *memory*, not by place.
