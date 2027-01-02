# Unknown surroundings: final assessment

Rule: the unchanged rounded rule with two values per cell. No random errors are added. ρ is the share of wrong cells in the two start slices. Every line had an opponent except W7. The records stay as returned; corrections are listed in `README.md`.

Tags: **U** universal (all starts of the stated kind), **T** typical under a named distribution, **C** explicit construction, **O** open. *Lean* = kernel-checked, *proof* = on paper, *finite* = complete computation, *numerical* = runs.

## 1. Answer in short

1. **Errors need no added randomness.** Unknown wrong cells at the start act on a device like random hits, for a while and at one place. The statistics come from the preparation; the rule later multiplies and links the hits.
2. **No self-sufficient observer was found.** Every device that works lives on order prepared beforehand: exact order in a channel, or approximate order in a whole region. Within those conditions a device can keep and use a bit without end.
3. **Hidden information can return with certainty, in a prepared device.** What returns is a bit masked by a neighbour, not an erased one, and nothing inside the world has been shown to use it.
4. **Permanent incompleteness is not established as a consequence of observation.** Sustained observation was not shown to restrict the available preparations. The route stays open, for a stated reason (section 5).

## 2. Results by kind

**Universal**

| Result | Evidence |
|---|---|
| A difference that would not return in a reference world returns only if the start outside its cone differs from that world. A single random error is enough. This is the speed limit | Lean `return_needs_preparation` |
| Corner cells of a finite box, with any content, are open to influence from outside at every tick from 2 on | Lean `corner_open` |
| No box with sides up to 2 × 2 × 8 holds a cell that no surrounding can reach | finite; one depth by solver only |
| If a finite shield existed, its protected history would be periodic, and would fix the past as well as the future | proof |
| A place moved by arrivals that can always go either way leaves every window for some sequence of arrivals. Staying bounded for all words needs arrivals that depend on the past | Lean `leaves`; for this class only |
| A signal over distance D through empty space needs at least ⌊D/2⌋+2 occupied sites | Lean; `physical-selection/depth/D5` in draft #2148 |

**Typical under a distribution**

| Result | Distribution | Evidence |
|---|---|---|
| Wrong cells look like independent hits at one place, up to about 0.1/ρ ticks; never on a whole region | stripes with independent wrong cells | proof and numerical |
| Afterwards the hits multiply, become linked, and the background melts | same | numerical |
| Two calm backgrounds hold for at least exp(c/√ρ) ticks | calm with independent wrong cells | proof; containment in Lean |
| The reach of one bit is not limited to about 1/ρ. A random block starts a front that carried "sent" or "not sent" over 5/ρ cells at ρ = 0.002 and 2.5/ρ at 0.001 | calm zeros with independent wrong cells, periodic columns, one world each | numerical |
| Front speed about 3 to 3.8·√ρ for ρ from 0.004 to 0.000125; fitted exponent 0.44 | same | numerical |

**Explicit constructions**

| Construction | What was prepared | What it does not show |
|---|---|---|
| Endless exact ring of columns that keeps out every state beside it (Lean `wall`, `armour`) | the endless ring | protection by a finite body |
| Repeated AND for all endless words (Lean `and_in_any_world`). It already gives "new bit AND previous bit" without a counter, at ticks that depend on the word (Lean `new_and_previous_without_counter`) | endless exact rod and both words | memory in the device |
| A counter in a prepared channel that keeps one bit until the next answer, for every endless word, at fixed ticks (Lean `keep_and_any_world`) | twelve endless exact columns; the word twice, in step, as part of the start | intake of facts from the world beside the rod. Nothing beside it can be read. The forgetting is done by the second copy: with an independent second word 45 % of the answers are wrong |
| One word supplied once: a fixed cell shows the number of earlier ones modulo 3, for ever (from Lean `line_law`) | as above, one copy | a bounded device: the marker runs away |
| A masked bit that is unmasked with certainty at tick 4 (Lean `forgotten_and_returned`), in a block of 58 cells | the exact ring around it, and the bit | recovery of an erased bit. At ticks 2 and 3 the block holds nothing about the bit *if* the hidden cells are fair random bits; if one is 1 with chance 0.004 the bit stays visible in 99.6 % of cases |
| The same without end in an endless ring | endless ring | use: the stored bit changes no other cell of the world, ever (Lean `inert`) |
| A chosen bit shown again 64 ticks later while reading goes on | mirror and two helper signals | recovery of a bit nobody planned for |

**Open**

- Does a finite shield exist? None found; the hardest contents of boxes of side 3 to 8 were reached after at most about twice the side.
- Is there a device that keeps itself in order in unprepared surroundings?
- How long can a device that takes in many bits live in calm surroundings with errors? The single-bit reach does not answer this.
- Can a second message cross a region that a front has burnt? A coarse reader saw nothing in eight worlds.
- Does an observer in unprepared surroundings recover its past infinitely often?

## 3. The three questions

**Physical origin of errors.** From dynamics: spreading, multiplication, linking of hits, the time and reach of each. From preparation: their density, their independence, and the calm between them. Structured errors behave differently from independent ones: a prepared pattern outside can protect, erase, or bring back a difference.

**Sustainable observation.** Preparation needed by each device:

| Device | Life | Order it needs | Fails under |
|---|---|---|---|
| Counter or AND in a rod | endless; for a rod of half-length M about M ticks | endless exact rod, exact words | one wrong ring cell, one wrong copy |
| Channel of single marks | about 1/ρ | calm line | marks that meet a wrong cell |
| Front through calm zeros | one bit | calm zeros in the whole region: for one run about 10⁹ cells, against 2·10⁵ cells for an exact ring of the same life | large ρ, or a region already burnt |
| Masked bit in a block | one return | 58 cells | one ring error, a note of the start slice |

Active repair without a prepared supply was not found. Auxiliary cells can be protected by the ring, whose own order is then the supply.

**Active recovery.** A returning disturbance, statistical traces and decodable information are different things. By reversibility every difference persists somewhere. Statistical traces in the observer can be exactly zero and come back. A physical decoder inside the world is missing for the certain return.

## 4. The four questions on certain recovery

| Question | Answer |
|---|---|
| With certainty on a recognisable part of the cases? | Yes for a masked bit in a prepared device. One block shows its own certificate in 3/16 of the cases |
| Chance towards one with more resources? | Yes, by construction, for one use of a prepared block and one bit placed there beforehand; more copies are then not needed |
| Eventually with probability one, fixed finite observer? | Once: yes, at tick 4. Endlessly in unprepared surroundings: open |
| For every admissible start while observing goes on? | Not answered. The Lean results on streams describe a delay line: a clean word passes unchanged, and part of the line is not counted as observer |

*Codex's constructions.* The certified return with chance 1/256, the AND/OR logic and the escape-speed theorem were described by the owner; their files were not received, so they have not been tested. The formula 1 − (255/256)^m for m copies is right only if the copies' certificates are independent. The block above reaches the same end without that assumption. *Can it be made autonomous and repeatable?* In the endless ring the bit is masked and unmasked for ever without any outside step. It is not usable, because the stored bit acts on nothing.

## 5. Does sustained observation restrict preparations?

**In general: no such restriction was found, and none is excluded.** For one class there is a relation: a bounded place moved by arrivals, right for all words, needs arrivals that still depend on the past. The surroundings then hold what the device drops. The one-copy counter shows that this is no general law: it remembers without such arrivals, but runs away.

The one permanent loss that is proved uses exactly calm surroundings, and exact calm is itself a preparation. That *every* permanent loss needs preparation is not proved. Working devices need preparation as well. So neither side excludes the other.

**The deciding object** is a device that keeps itself in order in unprepared surroundings. If it exists, one can ask whether it can also regain its past. If it cannot exist, observers in this rule always live on prepared order, and that order must be part of any account of incompleteness.

## 6. What must not be said

- "An observer in any world", for a device that cannot see that world.
- "A forgotten bit is recovered with certainty", without "masked", "prepared" and "nothing uses it".
- "Every finite device is reached after a time in proportion to its size": supported for small sizes, not a theorem.
- "An observer can live longer than 1/ρ", on the strength of one bit crossing.
- "Observation makes the past unrecoverable."

## 7. Recommendation

**Consolidate** the exact results. **Stop** building further exact channels in empty or striped backgrounds: they add constructions, not answers. **Redirect** to backgrounds that form by themselves and carry order at a positive error density; that is the vacuum question of draft #2148. If no such background exists for this rule, the rule serves as a test bed for ideas and not as a candidate law with observers.
