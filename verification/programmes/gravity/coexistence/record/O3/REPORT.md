# O3. Opponent's report on K3 (copies, code, voting chain)

Rule unchanged, q = 2, prepared infinite stripes. "Flip" = one wrong cell. "Mover" = travelling signal, 2 marked cells (one per time slice).
All numbers come from my own bit-parallel program of the raw 3-D rule (raw.cpp, checked against numpy). K3's code was read, not run.

## 1. Verdict in five lines
1. K3's Lean theorems stand. Two wordings around them are too wide ("no vote possible", "any tick" for the checksum).
2. **Copies are sufficient, not necessary.** Necessary is distance: two messages must differ in more than 2k cells [Lean]. A code reaches this with far fewer cells than copies.
3. **Clean supply is necessary for any repair that is reversible.** Every repaired round costs at least log2(number of distinct faults) clean bits, and they are never regained [Lean].
4. "Nine times more vulnerable" is right for K3's box and reading time only. With other fair choices the factor runs from 3 to 20, and it grows with the lifetime if the supply is prepared at the start.
5. The suspected obstruction "a 2-cell delay always breaks a later meeting" is **false** for the vote. Three separate voters contain every single error [Lean + finite]. A complete triplicated chain remains open.

## 2. Necessary or sufficient
| Statement | Status |
|---|---|
| 2k+1 copies in separate blocks | sufficient [Lean, K3] |
| Two messages differ in > 2k cells (two slices) at every tick at which k arbitrary cells may be wrong | **necessary**, for every method: gates, voters, supplies, a reader of the whole world [Lean `must_be_apart`] |
| M messages in N cells, one wrong cell: M(N+1) ≤ 2^N, so at least log2(N+1) spare bits | **necessary** [Lean `amount`] |
| Copies | **not necessary**: K3's checksum gives 67 words on 14 places with about log2 n spare bits, for one own-column flip [Lean, K3]; with known tick one parity bit is enough for a whole-world reader [finite, K3]. The lamp (4 marks against none) has no copies either [finite, 110 ticks] |
| Distance > 2k is sufficient | **false** if the tick of the error is unknown: words 00001 and 00010 are 4 cells apart and one flip each makes them the same world [finite, K3] |
| Redundancy must be prepared by hand | **not in general**: the copy gate makes it. The worlds of bit 0 and 1 differ in 2 cells at ticks 0–4 and in 8 after the gate [finite] |

**But the dynamics cannot help before it has acted.** The smallest message "one mover or none" cannot survive one error, for any reader and any later machinery that does not know the tick.
Proof: no mover, cell 0 wrong at tick 1, and mover, cell −1 wrong at tick 2, are the same world from tick 2 on. ∎ [Lean `same_world`, on the bare stripes]
So: redundancy must exist *before the first error may strike*. Either it is prepared, or an error-free start is assumed. The copy gate also needs two fresh signals that do not depend on the message.
Copies from one gate lie two columns apart. One flip between them can spoil two or three (201 of 24,288 cases after the gate, ±12 cells, 16 ticks) [finite]. They must first be moved to separate blocks (two more signals per step).
Kept apart: *prepared by hand* (K3's copies, code word), *produced by the dynamics from fresh signals* (copy gate), *restored by the dynamics from fresh signals* (vote).

## 3. Copies.lean: exact scope
* Errors: at most k cells in total for all time (not a rate), any place, any tick including both starting slices; a wrong cell takes 0 or 1. Everywhere else the raw rule holds.
* World: stripes on all of Z³; apart from errors the *only* marks at any height are in block centres. One foreign signal anywhere in the wall columns voids the hypothesis.
* "Right" = equal to the undisturbed run at every tick. The message may have its own dynamics. The reader must know the tick, compare cell by cell, and make no errors.
* "The world cannot vote" is true only in that setting. **General form** [Lean `islands`]: let W be the set of columns that ever carry anything, prepared at any height. If every column outside W has two free side neighbours in the sense of `Free2`, nothing enters it. A part A of W that touches no other part never notices the rest, even if voters are inside W.
* **Voters switched on later:** they come down along their own columns, so their columns belong to W from tick 0. If W joins the copies, the theorem does not apply and a vote is possible (K3's gate is one). A signal can never enter a protected column later. So a voter must be prepared at the start in bridging columns, or put in by hand.

## 4. The voting chain, recounted
Own rebuild: five gates, nine signals, 26 ticks; right after six periods. All 200,070 flips of one period (10 × 19 columns, heights within 40 of the carrier, no sampling), both bits; the same flips on a bare mover in the same relative place.
| Comparison | chain | bare mover | factor |
|---|---|---|---|
| K3's sample (95 %) | 36.3 ± 2.7 % | 4.2 ± 1.1 % | 8.7 |
| K3's box, all 14,586 flips | 35.7 % | 3.7 % | 9.5 |
| K3's box, read at the end of the same period | 18.8 % | 3.5 % | 5.4 |
| Wide box, heights within 8: fatal cells per tick | 324 | 21 | 15 |
| Wide box, heights within 40: fatal cells per tick | 1,079 | 101 | 11 |
| the same, read at the end of the same period / two periods later | 216 / 1,496 | 64 / 101 | 3.4 / 15 |
| Bare mover, reader accepts a delay of up to 6 cells (heights 8 / 40) | 324 / 1,082 | 16 / 80 | 20 / 14 |
| Three copies in blocks, outside reader | – | 0 | – |

* A percentage "per flip in a box" depends on the box. The count of fatal cells per tick is the honest quantity. The factor is not a constant.
* **Where:** evenly over the period (234 to 280 fatal cells per tick, first box of 8 × 13 columns, heights within 8). No single gate is to blame. Fatal cells lie in 58 columns; for the bare mover in 5 (its own and its four neighbours).
* **Which bit:** almost only "present" is lost (6,141 cases against 507). Reason: most disturbed meetings do not fire, and nothing is read as 0. In 74 % of these losses the flip also starts lasting extra activity; 62 % are flips ahead of the carrier (both bits).
* **Single-copy stretch.** From the vote to the next copying (14 of 26 ticks) the carrier is one mover. At 8 of these ticks I checked it directly: one flip on each side gives the same carrier for both bits in all later periods. The vote cannot repair this; it is the obstruction of section 2.
* **Hidden complexity.** Seven gate columns fire in a running period, four of them designed. Rubbish from the period before makes the others fire. The chain is right with it, by exact repetition, not by its design drawing.

## 5. Costs
| Item | Per period | For n periods, T = 26n |
|---|---|---|
| Fresh signals | 9 (18 marked cells) | 9n, prepared in 9 new columns per period (one shared with the next) |
| Height of the supply | 44 cells | 44n |
| Error-free way of the supply | – | 117n² + 13n column-ticks in total |
| Missing or on the other sublattice (1 cell off) | fatal for 8 of 9 | bit 0 is never harmed by a supply error |
| 2 cells late | fatal for 6 of 9 (both "turn", all four "hop"); harmless for "copy" and "vote" | |
| Wrong cells in front of one signal on its own way of t ticks | t(t+1)/2 cells; 50–100 % fatal for 8 of the 9 signals in period 4 (300 flips each) | about 700 n³ fatal cells; bare mover about 340 n² |
| Rubbish | bit 1: 26 more movers per period; bit 0: the 9 unused signals | 202 and 54 movers after 6 periods |
| Rubbish meets later periods | yes: it fires extra gates in the next period | carrier leaves by (−1,−5), later harm small when undisturbed |
| Least cost of any reversible repair | log2 E clean bits, E = distinct faults | n·log2 E |

[finite] except the last row [Lean]; the n³ law is an extrapolation from two distances.
**Consequence** [estimate, first order in p]: with a constant error rate p per cell and tick and a supply prepared at the start, the chain lives about p^(−1/3) ticks (times a constant), a bare mover or K3's copies about p^(−1/2). Prepared supply makes long lifetimes *worse*, not better. Supply made close by, just in time, would avoid this; nothing in the rule is known to make it.

**The counting bound** [Lean `outside_pays`]. One round = one injective map of (memory, outside). Fault e gives memory bad(e), all different. The outside starts in one of A states that nobody can tell apart. If the memory is back in the same state after every round, then A·E^n ≤ number of outside states.
Proof: memory good + outside determine the last fault and the outside before it; go back round by round. ∎ With n_out outside cells: n_out − log2 A ≥ n·log2 E.
* K3's fault class (none, or one of three copies): E = 4, 2 bits per period. One arbitrary wrong cell among 14,586: 13.8 bits per period. K3 supplies 18 definite cells plus clean columns for 2 bits.
* So a fixed finite supply ends. "Clean" is needed: unknown content (A large) reduces what can be repaired one to one.
* Scope: exact restoration of the memory state, faults on the memory only, one instant per round. A memory that merely keeps its *reading* (lamp) is not covered.

## 6. Three voters
* **Contained** [Lean `islands`; proof for the geometry]: gates in 3×3 prisms with two free columns between them, inputs prepared separately. One flip anywhere spoils at most one output. Test: 205,800 flips on four inputs, 3,129 spoil one output, none spoil two [finite].
* **Delay is not the obstruction.** One own-column flip delays a mover by 0 or 2 cells. If all four movers are present and any one is late by 2, the output is right *and on time*: the vote removes the delay [finite, exact from the moment all marks are free movers]. In the copy gate a late signal gives equally late copies. Control: late by 4, or early by 2, can fail; a late *helper* of a copy gate loses the bit.
* **What does stand in the way:** a next round needs every voter to hear all three carriers. Then W is connected, and `islands` protects nothing. Containment must then come from timing, against growth beside signals: 25 % of all flips in the wide box start lasting extra activity.
* Not an obstruction by itself: signals move only along z, so wires are plane figures and three carriers to three voters cannot be drawn without crossing (K3,3). One crossing of wires A→i and B→j costs one input at two different voters, which both can bear [proof sketch].
* I built no closed triplicated chain. Its existence is **open**, in both directions.

## 7. Checksum on one line
* Hypotheses: word without neighbouring ones, right movers on one sublattice, nothing else in or beside the column, *one* flip in the message's *own* column, reading late enough on n+1 rays. The reader must know an upper bound for the tick.
* `code_survives` and `message_survives` put the flip at tick 1 for both words. Different unknown ticks follow by shifting time and height, but this step is [proof], not in Lean. The left mover that leaves is [finite], not in `one_flip_inserts`.
* Neighbour column: K3's counterexample is in its raw replay; I did not repeat it.
* **k = 2 fails** [finite]: words 000101 (flips at −6, −4) and 001000 (flips at −12, −10), equal checksum, same tick, same reading. No code for k > 1 with stated rate is given; "multiples of 2k+1" covers own-column flips only.
* Necessity of log2 n for a whole-world reader needs unknown ticks over a long enough range.

## 8. Claims
| K3's claim | Verdict → replacement |
|---|---|
| 1, 2 (blocks, majority) | holds. Add: "at most k wrong cells in total; no other signal anywhere in the walls; error-free outside reader who knows the tick" |
| "if the message is prepared with redundancy" | narrow to: "Copies prepared before the first error are sufficient. Necessary is only that two messages differ in more than 2k cells whenever k errors may strike; codes do this without copies." |
| 3 "The world cannot vote among them" | narrow to: "As long as only block centres carry signals, no copy influences another. A vote needs signals in bridging columns; these must be there from the start, and they remove this protection." |
| 4, 5 "any tick [Lean]" | narrow to: "[Lean] for a flip at tick 1; any ticks by shifting time [proof]; k = 1, own column only" |
| 6, 8, 11 | not attacked; 7: see section 7 |
| 9 (vote, copy, AND) | holds; inputs of the vote may include one that is 2 cells late |
| 10 (chain) | holds for "one whole copy wrong at the vote". Add: "not for one wrong cell in the stretch with a single carrier" |
| "36 % against 4 %" | holds for that box. Replace "nine times" by: "In every comparison made, the chain has 3 to 20 times more fatal cells per tick than a bare mover; the factor depends on window and reading time and grows with lifetime if supplies are prepared at the start." |
| "Reason: exact timing, delay by 2" | narrow to: "Reasons: a stretch with one copy only, six of nine supplies that must be exact, 58 instead of 5 sensitive columns, and lasting activity after flips beside signals." |
| "a passing error shifts every later meeting" (next step) | false as an obstruction: the vote removes a delay of 2 |
| 12 (memory) | holds; it assumes repair of *every* allowed fault within a fixed time |

## 9. Weak points of this report
"Growth" means more than 20 extra marks 52 to 78 ticks later. The window is cut at 40 cells, five gates and three periods; counts are lower bounds. One expectation in check.py (gate columns firing) was a miscount of mine and was corrected after the first run (7, not 9). The lifetime law is first order and not simulated.

Files: Islands.lean, Mover.lean (core, lean.sh, use K3's Copies), Needs.lean (Mathlib), lean.log; check.py (7 s, "all as expected", check.log); raw.cpp, w.py (world, chain), scan3.py, scan_wide.py (6 min), ana.py, scan_8.npz, scan_40.bin and scan_40.pos (packed, read by table.py), costs.py, supply.py, fires.py, late.py, late2.py, single.py, extra.py.
