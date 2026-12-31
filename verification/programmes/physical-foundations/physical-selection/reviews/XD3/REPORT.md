# XD3: opponent's report on D3 (law M+)
Research draft, nothing adopted; one AI referee. Tags [proof] [finite] [numerical] [reading]. "Open box" = D3's trial setting: fresh random gas and signals enter at the faces.

| D3's claim | Verdict | Replacement wording |
|---|---|---|
| S2: reversible, conserves everything, "cells changed together never touch" | **holds**, condition missing | "... on boxes whose sides are multiples of 4 (or without boundary)." At sides 5, 6, 10, 14 the run back fails; the sums are still kept |
| S3: weight exp(−energy/T) is stationary | **holds, but it is not the state of any run** | "The number of signals is conserved too, so exp(−energy/T)·z^(signals) is stationary for every T and z. The runs have 0.02 to 0.2 signals per place; z = 1 would give about 0.45 at T = 1.1." |
| "under errors", "errors everywhere" | **ambiguous** | "with a share w of wrong cells placed **once**, at the start; pulses and entering particles have wrong shares too" |
| Bodies and a cleared vacuum form by themselves | **holds, also sealed, also in 48³ (one run)** | "Matter gathers and the space between clears in a sealed deterministic world, from a cold start" |
| ... with one spin direction (12/20, 9/10, 4/4) | **needs help from outside** | "One direction for the whole body was found only when colours are redrawn at the box faces. Sealed, by D3's own three criteria: 0 of 5 in 24³, and 0 of 1 in 48³" |
| "as if the box lay in a larger random world" | **not shown** | "The redrawing is a noise source from outside. It is not part of the law and breaks its conservation of colour." My larger sealed world ended with two halves |
| Free signals over 400 to 500 / 150 cells | **range too narrow; chosen lines** | "mean distance 310 to 540 (w = 0) and about 120 to 155 (w = 0.15), on lines clear of the body, three worlds each; two of the three worlds at w = 0 and one at w = 0.15 had not met all formation criteria" |
| Write, hold, read, rewrite 320/320 | **holds in the open box only** | "on **prepared** cubes, source 6 cells away, fresh gas and balanced colours supplied" |
| Self-formed bodies 60/60 | **holds, but rules differ and are not stated** | "20 worlds × 3. Only 1 of the 20 met the three formation criteria when writing began. The pulse filled the whole cross-section (288,000 signals, about 140 per matter cell). Reading compared an up with a down pulse" |
| AND, OR 157/160, copy 80/80 | holds for prepared cubes | add: "each gate needs a reset; no output was fed into a second gate" |
| Life like exp(c·R²) expected | **only if colours are balanced** | "with exactly balanced surroundings; not shown" |
| "The proposition holds" | **too strong** | see section 5 |

## 1. S2 and S3
- I wrote the law again from its description. Both programs agree state by state: 9 random dirty worlds, 24 ticks, boxes 4×4×4, 8×4×12, 4×8×4 [finite].
- Touching: spin cells need even sides. In a swap group the numbers (a + 2(b + c) + h) mod 4 of the neighbours of a pair are 2 or 3, those of the pair 0 and 1. So pairs never touch [proof], provided every side is a multiple of 4. All of D3's boxes with hopping matter satisfy this.
- Two undeclared conserved things: the number of signals, and an **idle spin bit that vacuum cells carry** and that swaps with matter. It has no energy; matter spin + colour is conserved separately. Harmless, but the cell is not "vacuum or matter with a spin".
- S3 follows from S2 plus a count. It proves neither that a run reaches this weight nor that order forms. "Typical at its energy" must read "at its energy, matter, signal number and colour".
- Matter carries no momentum. "Momentum conserved" speaks of gas and signals only.

## 2. Hidden help in the trials [numerical]
- **Reading threshold.** The margin is wide near the source: up body 0.94 to 1.00, down body 0.35 to 0.49. It is no universal number. With the source 206 cells away and w = 0.15 both bodies exceed 0.75 (1.27 to 1.32; 1.09 to 1.15), because the counting time grows with the box and noise is counted. The two are still distinct.
- **Distance.** Writing from 106 and 206 cells: 71 of 72. Good for D3.
- **Sealed deterministic world** (pulse 5 to 305 cells away, 300 ticks long, reading pulse 360 cells away): w = 0: 0 of 2 changes completed (−0.28, +0.17); w = 0.02: 2 of 2 (0.74, 0.69); w = 0.05 and 0.10: 4 of 4. Reading with the rule "0.75" fails: an up body passes only 0.18 to 0.44 at w ≥ 0.02. The values up (0.18 to 0.44) and down (0.04 to 0.13) are ordered correctly at each w, so a threshold set for each setting would work. Two changed records (w = 0.05) then held 4,000 ticks sealed; the surplus colour left by the pulse favours them, so this is an easy test.
- **Errors that keep coming** (each 50 ticks a share e of cells replaced, prepared cube, open box, 5,000 ticks): spin kept at −0.7 or better for e ≤ 1 %; at e = 3 % it fell to −0.44 in the worst case. D3 did not claim or test this; two seeds each.
- **Fresh gas** at the faces carries heat and the old colour away. The energy and order of the pulses come from outside in all device trials.

## 3. Does the background form by itself?
- **48³, sealed, 120,000 ticks (one run).** Order comes. For a long time (40,000 to 70,000 ticks) there are three bodies, each of one clear direction (+0.95, −0.95, −0.95). At the end one body holds 92 % of the matter, 1.6 % matter elsewhere, mean spin 0.03: two halves.
- **48³, colours redrawn, same start:** 75 %, 4.6 %, spin −0.96. All three criteria met, only near the end. So size is no obstacle in these two runs, but the time grows strongly.
- So "a background forms by itself" is **fair for body and vacuum**. It is unfair for "one stored direction". D3 states the sealed 24³ result in its section 3, but not in its answer.
- **Cold start.** It is a real condition: gas 0.30 and above gave 0 of 12 in D3's log (its table says 0/7 for 0.35 and 0.40; the log has 0 of 8). In sealed boxes the gas warms from T = 0.72 to about 1.1, so no refrigerator is needed. "Disordered" must always be said together with "cold".
- At w = 0.15 formation fails by D3's own rule (0/20). The signal and writing runs at w = 0.15 therefore start from worlds that miss it or use less matter (12 %).
- "Order ends near T = 1.8" is too sharp: at 15 % matter it is already partial at 1.52 and absent at 1.8.

## 4. Balance of the outside colours
- Down cube, w = 0.10, 8,000 ticks, three seeds each. 53 % up: no loss for sides 6 to 20. 56 %: only side 6 lost. 58 %: sides 6, 8, 12 mostly lost, 16 kept, 20 lost once. 60 % and 64 %: all lost. Larger bodies last longer (side 12 about 2,000 ticks at 60 %, side 20 about 3,500), but size does not rescue the record.
- **A self-formed sealed world does supply the balance, within limits.** Matter takes up the surplus. Start with 55 % or 60 % up: signals end at 52 %. Start with 70 %: they stay at 63 to 64 %, too far for a down record. The price: matter of the other direction must exist, or the surplus must be small. In 48³ the signals stayed at 49.6 to 50.2 %.
- **Writing spends the balance.** One pulse of 57,600 like signals leaves at most 56 % up only if about 420,000 other signals exist, that is about 10⁶ cells at w = 0.10. Writing alternately up and down cancels.
- Is the life of a record bounded by this? In principle yes. But a second, untouched down record survived 6,000 ticks at 57 % up (w = 0.05), and at 86 % up where signals were rare (w = 0). So the surplus times the number of arriving signals counts, not the share alone. No bound was measured.

## 5. What may be said for the central question
| Together in one run | Shown? |
|---|---|
| formation + exact reversal (sealed) | yes, but not all formation criteria met |
| formation, then free signals (forming with redrawn colours; then sealed, 20 copies of the box) | yes |
| formation, then write, hold 500 ticks, read, rewrite | yes, with outside pulses, new gas and colours |
| the same **plus AND**, also on bodies formed **sealed** | yes, new here: 24 runs from 12 starting worlds (24 of 24 all four cases right). With a narrower pulse (12 cells) one of 24 writes stayed below 0.5 |
| write + exact conservation in a sealed world | yes, prepared cube |
| the whole list sealed: form, send, write, read, gate | **no** |
| copy, OR, sound, long life, together with formation | separate runs only |

Fair summary: *"M+ is a hand-made classical, local, reversible law. From a cold disordered start, matter gathers and leaves a nearly empty space that carries signals. Given ordered pulses and fresh balanced surroundings from outside, such bodies can be written, read, rewritten and used for AND, in one run. So these services, supplied from outside, do not select quantum behaviour. A closed world that does all this alone has not been shown."*

Sentences of D3 to change: 1.1 "holds" → "holds with outside supply"; 1.2 add "one direction only with colours redrawn", "310 to 540"; 1.3 add "prepared cubes, open box"; 1.5 keep, with "supplied from outside"; §3 "as if ... larger random world" → delete; §4 "matter included" add "once"; §6 "Balanced surroundings are essential" keep, add the limits above; §7 "one that passes", "write, hold, read, rewrite, errors everywhere: yes" → "yes, open box, errors placed once".

## 6. Limits of this report
One or two seeds for each sealed setting and for 48³. My AND trials use D3's pulses. I did not check sound, the rounded rule, T = {3} or the Lean file beyond its tables. Computing about 25 minutes. Files: PLAN.md, own.py, big.py, bias.py, startbias.py, sealed.py, help.py, logs, check.py (11 s, "all as expected").
