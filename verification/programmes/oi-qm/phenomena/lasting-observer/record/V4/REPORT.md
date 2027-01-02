# V4: opponent of the one-bit memory (U1)
q = 2, Z³. d = chance that a written value is replaced by a random one. H = height of the bundle. n = noisy cells. τ = longest stay of one error. T·d = lifetime in units of 1/d. Bound = ln(24.5 n)/d'.

## 1. Answer
1. **The crossing is real.** An independent program gives T/bound = 1.03 (H = 256), 1.43 (384), 1.83 (512). "1.4 times" and "1.9 times" stand; better write 1.4 and 1.8 [numerical].
2. **It holds only with 94 % of the device free of errors.** At H = 256 the error rate of the quiet cells must be about 30,000 times smaller than that of the live ones, or bit 0 falls below the bound.
3. **It holds for a randomly filled device, not for a written bit.** Bit 1 written by a short train of signals lives 0.07 to 0.4/d, 25 to 150 times less than the bound, and does not get longer with H [numerical]. A train of length about 1/d is needed. A signal that erases an unknown bit 1 was not found.
4. **The 4×4×2 box in stripes is not a memory of the box.** The clean outside holds bit 1. Without it the bit is lost at about 0.2 of the bound.
5. Bit 1 is a fire that keeps itself going. No observer, no logic, no repair of data is shown.

## 2. Verdicts
| Point of U1 | Verdict |
|---|---|
| Lifetimes of bit 1, bundle | confirmed, 512 worlds per run (3.1) |
| Reading rule | fair. Fixed beforehand, same threshold for both bits. The bound asks for 2/3 right for **both** bits, and so does the test. 24.5 = 2 ln 2/(ln 2 − H₂(1/3)) = 24.48. This step is [proof]; the Lean theorem `one_bit` treats certain decoding only, and with the factor (1−d) per two ticks |
| "Every cell that can ever be wrong is noisy" | true only because the others are assumed exact. Say "6 % of the device cells" beside it |
| "Every single error leaves" | true for D8_3 (all H tested), D8_4, D7_5. **False for D10_4**: 48 of 180 cells keep the error for ever at H = 16 (its closed rings). "At most 4 slots wrong" is right |
| Quiet cells | much worse than stated (3.2) |
| Bit 0, bound 4/(3n²d²τ) | proof has a small gap: two errors in the same tick are left out. With them τ must be **τ + 1/2** (3.4). Harmless |
| "Lost mainly from the two ends" | weak. The whole profile falls together; the ends are only about 1.2 to 1.5 times lower. A half-filled bundle fills up within 0.05/d. The law T ∝ H has no explanation yet |
| Box in stripes: "3, 6 and 23 times" | bit-0 numbers carry a **program error** (a reflecting wall 64 cells away). True loss is slower, about 7 times fewer misreadings. Bit 1: the outside holds it (3.3) |
| Lean `closed`, `background`, `outflow`, `load` | recompiled, usual axioms. Statements match the wording. Hypotheses must stay visible: off the live set the law holds without errors; lanes start empty and have no errors. That the device fulfils the hypotheses is [finite], rechecked for H = 256, 384, 512 |
| Majority spoils itself | confirmed on the raw 3-D rule: use (1,1,1), then (0,0,0): 32 marks instead of 9, the same for spacing 8, 12, 16, 24, 32 |
| NOT, ring, half-mirrors | U1's check.py rerun: passes (36 s). NOT is an exchange of two wires, a relabelling. No own second program |

## 3. Evidence
**3.1 Bundle, own program** (`bundle.cpp`, `life4.cpp`; agrees with full raw 3-D arrays at 15 ticks). 95 % intervals of one run are about ±4 %.
| H | n | d | bit 1: T·d, runs | bound·d | ratio | bit 0 |
|---|---|---|---|---|---|---|
| 32 / 64 / 128 | 184 / 312 / 568 | 1e-5 | 1.6 / 2.7 / 4.9 | 8.4 / 8.9 / 9.5 | 0.19 / 0.30 / 0.52 | H = 64, 128: > 40 |
| 256 | 1,080 | 1e-5 | 10.4, 10.2, 10.8, 10.6 | 10.2 | 1.03 | > 40 (13 % misread there) |
| 384 | 1,592 | 3e-6 | 15.3, 14.7, 15.7 | 10.6 | 1.43 | > 27 |
| 512 | 2,104 | 1e-6 | 19.8 | 10.9 | 1.83 | > 25 |

- *All device cells counted* (16,768 / 24,960 / 33,152): bound·d = 12.9 / 13.3 / 13.6. H = 256 fails, H = 384 (1.15) and 512 (1.46) still pass. So the count of n is not the weak point; the freedom from errors is.
- *Window.* Bit 0 needs small dH. It fails at H = 256, d = 3e-5 (T·d = 0.5), at H = 384 and 512, d = 1e-5 (0.9; 0.25). It holds at dH ≤ about 0.003. There bit 1 is short unless H ≥ 256. So with the fixed 10 % rule nothing tested beats the bound clearly above d ≈ 6e-6 (H = 384 there: 1.7). A 20 % rule, chosen afterwards, would give 1.5 at H = 384, d = 1e-5. **At fixed d the lifetime of the pair does not grow with n without end; it has a maximum.** "In proportion to n" needs d falling with n.
- Errors on the outer lanes, 300 cells long, change bit 1 not measurably at H = 64; bit 0 is misread in 4 % instead of 1 % at 15/d.

**3.2 Errors on quiet cells** (`one.cpp`, `quiet.cpp`: every cell of the 8×8 period simulated, margins of 24 clean layers).
- Single quiet errors: 9 of 1,288 leave (H = 16). About 75 % freeze as one wrong slot for ever, about 2 % still grow after 1,000 ticks. Other backgrounds: 1 to 3 % leave.
- Lifetime of bit 0, rate e on quiet cells, d = 1e-5: H = 64: T·d = 0.015, 0.33, 2.0 for e/d = 1, 0.01, 0.001. H = 256: 0.51, 3.3, 9.3 for e/d = 1e-3, 1e-4, 3e-5. For e/d ≤ 0.01 that is loss after only two to seven quiet errors in the whole device. Bit 1 is not lost: everything fills with activity.
- To pass the bound at H = 256, e/d must be below about 3e-5. No cheap repair: the frozen errors never leave, so they add up. A pattern in which quiet errors leave too is needed. I did not search for one.

**3.3 Who holds the bit in the 4×4×2 box** (`box.cpp`, raw rule, d = 0.002, bound 3,331 ticks, 512 worlds per run).
- Bit 1 in open space: read 1 in 99 % up to 10,000 ticks (2 runs). Bit 0: misread 3 to 5 % at 7,500 ticks, 5 to 6 % at 10,000 (3 runs). U1 has 28 % at 7,500; its own program gives 3.5 to 3.9 % when the wall is moved out to 1,024 or 4,096 cells.
- *Box emptied* at tick 3,400: the outside lights it again, 99 %. *Outside emptied once*: the box lights it again, 98 %. Both hold it.
- *Outside emptied every 100 ticks*: 25 % at 425 ticks, 0 at 1,700. *Outflow directly at the box*: 46 % at 1,000 ticks, 0 at 5,000. With 2, 4, 16 clean rows on each side: 74, 96, 100 % at 8,000 ticks.
- So 32 noisy cells beat the bound easily once a few clean cells beside them may take part. **This is the trivial construction with clean parts**, on plain stripes. The bundle differs: its clean cells provably never carry the bit [Lean, with 3.1's finite check], and its lanes return nothing.

**3.4 Bit 0, repaired proof.** Hits come with p = d/2 per cell and tick. The expected number of pairs of hits at most τ ticks apart up to time T is at most T n²p²(τ + 1/2): n²p² for each distance 1 … τ, n(n−1)/2·p² for the same tick. So bit 0 is right with probability 2/3 up to T = 4/(3n²d²(τ + 1/2)). At H = 256, d = 1e-5 this is 42 ticks; to beat the bound it needs d < 4e-10. It says nothing at the tested points.

**3.5 What bit 1 is** (`mech.cpp`, `wr.cpp`).
- *Writing 0 → 1:* one signal on one lane passes through. One on each of the 8 lanes lights a lasting activity, too weak for the reader. Random trains of 200 ticks write a readable 1 in 80 % of the cases (H = 64, no errors).
- *But the written 1 is weak.* Best of 512 trains, H = 64, 128, 256, 384, d = 1e-6, four repeats each: T·d = 0.14 to 0.20, 0.18 to 0.37, 0.15 to 0.18, 0.16 to 0.21. No growth with H. With trains of 0.2/d: 0.7 to 2.6; of 1/d: 9.2; of 2/d: 12.3 (all counted from the start of writing).
- *Erasing 1 → 0:* no random train up to 20,000 ticks erased any of 512 random fillings at H = 64. At H = 8 one kind lowered the activity from 99 to 76 %. If the exact state **and** all that has left are known, the reversed history erases it [proof: the rule is its own reverse]. For an unknown state: none found in this class.
- *Content:* two different fillings under the same errors stay different until the activity dies. So the state is more than "active", but this needs the errors to be known. No second readable bit is shown.
- With the outlets closed the bit is lost (U1's control). The outlet does the work. The device by itself is an irreversible law on n cells; the bound does not speak about those.

## 4. The fair claim
> A bundle of n noisy cells, filled at random or left quiet, keeps this one difference up to 1.8 times longer than any device of n such cells with a prescribed outside could, because its activity can leave along eight clean, empty lanes that return nothing. This needs a specially prepared background whose other cells, 94 % of the device, are free of errors, and d of about 1e-5 or less.

Not shown: a memory whose parts all have errors; a bit written quickly by a signal and then kept; erasing; reading by a gate; a lifetime that grows without end at fixed d.

## 5. "A lasting observer with errors": what may be said
- May be said: export through clean outlets lifts the noise bound in the unchanged rule, by a measured factor below 2. Clean empty input is the resource.
- Must be avoided: "sustained memory", "observer", "repairs itself", "repair apparatus included" (the walls belong to the apparatus and are assumed exact), "all cells noisy", "lifetime proportional to size" without "with d falling", "the box outlives the bound 3 to 23 times", "logic and memory in one device".
- Question B: the bundle publishes its bit, but that is a property of this device. It proves no necessity.

## 6. Limits of this report
Bit-1 results are numerical; no proof of T ∝ H either way. H = 512 has one own run. Writing trains: random ones only. The outflow at the box is an absorbing rule put in by hand; the "emptied every 100 ticks" control does not use it. I reused U1's background files after checking them on the raw rule.

Files: bundle.cpp, life4.cpp, full.h, one.cpp, quiet.cpp, box.cpp, mech.cpp, wr.cpp, xchk.cpp, raw3d.py, maj.py, c.sh; check.py, check.log; b0.log, b1.log, bq.log, bq2.log, bb.log (its "outflow at distance" lines are invalid, replaced by bb2.log), wr.log.
