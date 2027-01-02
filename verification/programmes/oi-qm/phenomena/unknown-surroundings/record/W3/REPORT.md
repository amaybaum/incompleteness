# W3. Active recovery and permanent loss in the rounded rule
Rule X(t+1) = (R(sum of six neighbours) − X(t−1)) mod 2, unchanged, no noise. "Wrong" = differs from the stripes. (a) something returns that differs, (b) information about the past bit, (c) a cell of a device shows the bit at a fixed tick. (U) universal, (T) typical for a named distribution, (C) explicit construction, (O) open.

## 1. Answer
1. **Recovery while reading goes on is possible, if a mirror stands ahead when the bit leaves.** A device returns a chosen past bit into its contact cell at a fixed tick (C).
2. **Without anything prepared ahead, no action brings it back.** We found a reader that sends nothing about its used bits downwards. For it the loss holds against every later action, with an endless unknown word still arriving [Lean] (C). The law behind it is the speed limit, nothing more [Lean] (U).
3. **Unknown surroundings return much less than known ones.** Example: density 0.1, 20 ticks, one column: 0.98 bit if they are known, 0.47 if not (T). Whether this grows to a full bit in the long run is open (O).

## 2. Results
| | Statement | Support | Weakest point |
|---|---|---|---|
| R1 (U) | A machine acts on any region, moving, growing or infinite, and adapts to all it has met. If two pasts differ only where its influence never arrives, it never meets a difference. For every second-order neighbour rule, any cells, any values, not only reversible ones | [Lean] `Reach.out_of_reach` | it is the speed limit, no more |
| R2 (U) | If a difference does return, the surroundings outside the machine's cone were already different from the free ones on the two start slices | [Lean] `Reach.return_needs_preparation` | says "something", not which cells suffice |
| R3 (C) | **Reader without downward echo.** Six wrong cells per slice in 4×4 columns, period 6. It reads any word endless in both directions, one bit every 12 ticks. The signal is turned from column (2,2) over the contact cell (2,1,0) into column (2,0) and leaves upwards. No second copy | [Lean] `Turn.runs`, `reads`, `archive`; raw rule checked by a second program | exact cells; endless regular trains above and below are part of the start |
| R4 (C) | For this reader: two pasts of any length that agree from bit J on. From tick 12J+L−4 on, whatever is done at heights ≤ L+n after n ticks, everything there is the same for both, for ever. The coming word may be endless, unknown, and changed on the way | [Lean] `Turn.no_trace`, `Turn.lost_for_good` | what stands above must be only what the device sent |
| R5 (C) | **Recovery on request.** Endless reader + gate of record U2 (six cells) 28 cells above + two helper signals from above per bit. The bit is shown again at the contact 64 ticks after its reading. All other bits are still read at fixed ticks | [finite] all 64 words of 6 bits, bits 0, 1, 2; two programs; 100 random words of 13 bits for bit 1 | not proved for all words. If two bits are asked back, both return, but some later bits lose their fixed tick |
| R6 (C) | Two readers face to face at distance h = 10 keep a bit going to and fro: contact at ticks 3, 25, 49, … every 2h+4 | [finite], 260 ticks | one bit alone; longer words mix |
| R7 (T) | Unknown surroundings: table in section 4 | [numerical] with bounds on both sides; case of one wrong cell [finite] | long times and wide windows not reached |
| R8 (T) | One device, random wrong cells ahead: recovery and survival exclude each other almost always (section 5) | [finite] and samples | one device |
| R9 (U) | A set of wrong cells with a clean half-space below always sends something downwards | [proof] | – |

## 3. Statements and proofs
**R1.** X(n+2,c) = F(n, c, X(n,c), X(n+1) at the neighbours of c). U(n) = where the machine acts, I = a set containing U and everything U influences. X, X′ = the two pasts left alone; Y, Y′ = the same with the machine. *Assumed:* outside U both start as X, X′; X = X′ on I and on the cells I reads; the machine does the same as long as it has met the same. *Then* Y = Y′ there, for ever. *Proof:* outside I the machine changes nothing (induction). Inside, a new value is computed from cells already equal. ∎ Needed: speed limit, equal treatment. Not needed: reversibility, stripes, finiteness, passivity. Randomised machines: fix the random choices first [reading].
**What must stand ahead.** Something different from the clean outside, at tick T, beyond the cone. What the machine sends after the bit never overtakes it. Whatever returns after n ticks was prepared within n cells of the place where it is seen.
**R3.** Explicit field: a picture of 6×4×4×5 cells; above height 2 all runs up, below −2 all runs down; signals as described. A finite check (12 ticks, 12 heights, 36 columns, 8 bit patterns) is done by the kernel. Shifts in time and height carry it to all cells and ticks. No `native_decide`.
At tick 12j+4 the contact differs from the stripes iff bit j is 0. Below height 0 only the signals still to come depend on the word (`no_trace`).
**R4** = R1 with U = I = {z ≤ L+n}. So the machine may be infinite and may chase at full speed. This removes the weak point of V3, where the echo of the old reader ran down against the stream and could be fetched.
**R9.** Take the lowest wrong cell. The cell below it has one wrong z neighbour and no wrong side neighbour, so it becomes wrong in the next tick. ∎ So a device cannot keep silent below. It can only see to it that what it sends does not depend on the word.
**Known surroundings.** If the two pasts differ in one cell, that cell already shows the bit or its opposite [Lean, trivial, `difference_is_decoded`]. So there (a) = (b) = (c) for a single unknown bit. The three separate only through ignorance: of the surroundings, or of the other bits.

## 4. Random unknown surroundings
Every cell ahead is wrong with chance ρ on both start slices. Window: one column, heights 0 and −1 (or 3×3 columns), its whole history from tick 2 to T. "Known" = chance that the bit changes the history. "Unknown" = lower bound by a decoder on fresh samples and upper bound by the plug-in value, whose mean is never below the truth.
| ρ | T | known | unknown | best guess right | one cell, one tick |
|---|---|---|---|---|---|
| 0.003 | 64 | 0.565 | 0.173–0.176 | 0.72 | 0.52 |
| 0.03 | 24 | 0.939 | 0.425–0.427 | 0.83 | 0.63 |
| 0.03 | 40 | 0.981 | 0.458–0.494 | 0.83 | 0.63 |
| 0.1 | 8 / 12 / 16 | 0.859 / 0.945 / 0.969 | 0.379 / 0.453 / 0.468–0.469 | 0.85 | 0.67 |
| 0.1 | 20 / 24 | 0.979 / 0.983 | 0.474–0.475 / 0.474–0.482 | 0.85 | 0.67 |
| 0.5 | 16 | 0.917 | 0.162–0.166 | 0.70 | – |
| 0.1, 3×3 columns | 10 | 0.969 | 0.520–0.608 | 0.86 | – |
| 0.1, also below | 16 | 0.916 | 0.286–0.293 | 0.78 | 0.65 |
- One wrong cell at an unknown place, exact law, T = 48: known 0.187; unknown 0.044 (one column), 0.115 (nine columns).
- At ρ = 0.1 the gain from tick 16 to tick 20 is about 0.006 bit. This looks like a limit near one half for one column. It is not proved, and wider windows show more.
- The best guess uses the whole history. No device in the raw rule that computes it was built. For (c) we only claim one fixed cell at one fixed tick.

## 5. Recovery and survival
Reader of R3, wrong cells ahead at heights 3 to 20, two pasts, then 8 further bits, 136 ticks.
| wrong cells ahead | sets | goes on reading, nothing returns | **goes on reading, past returns** | misreads, past returns | misreads, nothing returns |
|---|---|---|---|---|---|
| 1 (all places) | 648 | 445 | **0** | 160 | 43 |
| 2 / 3 / 5 (random) | 2,500 each | 1,221 / 780 / 295 | **0 / 1 / 0** | 1,063 / 1,513 / 2,051 | 216 / 206 / 154 |

What returns by chance hits the device and spoils it. For this device the preparations under which it survives are almost exactly those under which its past is lost. It is **not a law**: one set of three cells does both, and R5 is a construction that does both. "Misreads" includes answers that only come later.

## 6. Table asked for
| Surroundings ahead | (a) returns | (b) information | (c) decoded |
|---|---|---|---|
| clean | never, against every action [Lean, R4] | 0 | no |
| one unknown wrong cell | sometimes; endless for some places [Lean, U5] | about 24 % (one column) to 61 % (nine) of the known-case value | if its place is known: yes, by a fixed cell |
| finite number | often; may be endless or end | not measured for this window | as above |
| density ρ | very likely with time [numerical] | one column: values of section 4 up to T = 40; limit open | one cell 0.52–0.67 right; full decoder not built |
| prepared mirror | yes | 1 bit | **yes**, fixed tick, while reading goes on (R5) |

## 7. Resources
| | |
|---|---|
| Mirror | six cells that stay, used again and again; stripes up to it; two helpers per bit asked back, one of which is used |
| Decision | at the latest when the bit leaves: the helpers must meet it at the mirror and come from above, so they are prepared before |
| Set up by the observer itself? | only inside its cone, before the bit leaves. Then mirror, helpers and the way between belong to a larger observer [reading]. Building the mirror from below was not done |
| Bits that can come back | at most ln(number of states of that larger observer): counting. A delay line is memory, not an escape from the capacity limit |

**Dynamics:** speed limit, turning, echo, mirrors. **Preparation:** clean or mirror ahead, trains, helpers, density. **Assumption:** equal treatment of equal histories; exact cells.

## 8. Controls and negative results
- check.py (12 s) runs the raw rule; the searches and `recover.py`, `unk.cpp` use the law of the wrong cells. Same numbers.
- Failing controls: signals every 4 ticks; mirror without helpers; helpers without mirror; helpers 4 ticks late; a wrong cell ahead brings the past back (1 of 5 places). 12 sets of random later changes: nothing returns.
- Search with a SAT solver (`per.py`, `search.log`): periodic reader whose lower side does not depend on the word, a bit every T ticks, ±H heights, N×N columns. None in the classes (N, H, T) = (3,1,12), (3,2,12), (4,1,12), (4,2,10). Found for (4,2,12). "None" belongs to this class and to its extra conditions (no train in the signal's lane or beside it).
- My first search version accepted two false devices: falling trains can set off a cell beside a coming signal. `ver.py` caught them; the condition was added.
- A mirror that is always on (second reader) returns everything again and again; with free words fixed ticks are lost.

## 9. Next step
1. The limit for long times: is a full bit recovered in unknown surroundings of positive density? 2. R5 for all words in Lean. 3. Section 5 for other devices, above all one that repairs itself. 4. A mirror set up by the observer from below.

Files: Reach.lean, Turn.lean, lean.sh, lean.log; check.py, check.log; turn.json, lit.txt; per.py, ver.py, search.log; recover.py/.log; unk.cpp, unk.log; one.py/.log; survive.py/.log; lab.py.
