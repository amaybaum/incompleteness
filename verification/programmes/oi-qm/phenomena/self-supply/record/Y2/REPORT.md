# Y2: opponent of S3 (sustained operation and kinds of copying)
Rounded rule on Z³, q = 2, unless "additive rule" is said. p = older slot, c = newer slot. S3's devices were rebuilt with my own program (sparse, infinite lattice, all cases at once).

## 1. Answer
1. S3's devices and Lean theorems hold. His main verdict stands: no class of sustained observers tested forces a limit by kind.
2. Three central sentences do not stand as worded: the comparison with the additive rule uses two different classes; "the same bits were useless at once" is false; "a limit by kind can only exist where reading disturbs" needs two more conditions and concerns reading, not copying.
3. S3's most important open case is closed for a prepared world. On stripes, sources arrive **by themselves**, and each complete state is held by three cells for ever. One initial state serves infinitely many uses, each at its own gate [Lean]. One single gate also works again and again [finite, numerical].
4. If the two half-worlds are prepared independently and members can be combined freely, a class that copies c and p by the same parts at the same tick also copies the pair [Lean `no_tie`]. A limit between the two slots then needs a tie put in by preparation. Running alone never makes one [proof, #2144 X1].

## 2. S3's claims
| S3 claim | Verdict | Corrected wording |
|---|---|---|
| 1 One known cell, 11 ticks, pointer and rest | **holds**, rebuilt | "One known cell in the box **and** exactly known quiet surroundings." The rest needs a decoder |
| "No smaller seed can work" | **holds** [proof checked] | for copying the pair from quiet surroundings. It rests on his own argument. The cited `no_copy_without_known_slots` is about a wholly unknown world |
| 2 "Nothing known, ever renewed" | true device, **misleading title** | "No single apparatus cell known." The apparatus has 4 possible states, 10 of 12 bits are known, and each cell fixes all others |
| 2 "serves any number of new sources"; table: signals out "none" | **incomplete account** | Loading overwrites the old source state by hand every 60 ticks. An outside hand removes 2 bits per use. So it is not autonomous, and it keeps no record |
| Classes (a), (b), (c) "no" by result 2 | **holds** for two holders at one tick | not for "use with a lasting record" |
| Class (d) "no" | **holds**, but easy as defined | The definition allows a fully known seed, so any ordinary device is a member. The content is the *small* seed |
| "The same class definition does force a limit in the additive rule. So the limit comes from linearity" | **reason wrong**, conclusion can be kept | The cube (result 4) stands in quiet surroundings: every outside cell has *two* known slots, so it is not in the class. The same cube preparation copies the pair in the additive rule too, at tick 2 [finite]. The right witness is the rail of #2144 B: at most one known slot in **every** cell except S, all others arbitrary, pair copied [Lean, there] |
| "The same two known bits were useless at once and usable after 11 ticks" | **false** | At once c is copied at tick 1, part {(-1,0,0)} against the rest. "At once enough for c, not for the pair; after 11 ticks enough for the pair" |
| 10 `limit_disturbs`, `no_limit` | Lean right, **reading too strong** | see 3.3: closure is needed; empty preparation must be excluded; it speaks of reading, not copying |
| 6, 9 additive k-tuples and criterion | **hold** [checked by hand] | - |
| 7 k = 2, 3 | argument **holds** | conditional on a measured rate (12 failures in 19,200) |
| 11 one wrong slot | class reading **narrow** | one random apparatus, fault at tick 0. Faults further than 2 cells from the box never interact with it [proof], so the margin is enough |
| 12 c at tick 1, p at tick 2, never both | **holds as a search**, not rerun | an effect of timing and wiring |

**Do the class definitions mention the question?** No. But "limit by kind" as defined in COMMON.md is already met by mere shortage: with a memory of two states every yes/no question can be copied without any disturbance and the pair cannot [Lean `amount_only`]. A useful definition must add: *the limit survives any number of fresh members of the same class.* This is the closure that S3's theorem assumes.

## 3. Statements and proofs
**3.1 Complete.lean** (core, uses #2143's `vote_exact`, `copy_gate`). Background: stripes everywhere. Use k (any integer) has its gate at x = 5k, y = 0. The source is a cell moving up the column (5k+1, 0) at one cell per tick. Its complete state (a', a), deviation from the stripes, is arbitrary. It reaches height 0 at a freely chosen tick m(k) >= 2.
- `exact`: the formula solves the raw rule at every cell of Z³ and every tick, for all sequences a, a', m.
- `prepared`: in the initial state only the source columns depend on the sources. Nothing is set by hand later.
- `source`: the source cell carries (a', a) at every tick, also after reading.
- `clones`: from tick m(k)+1 on, for ever, the cells (5k, 1, t-1-m) and (5k, -1, t-1-m) carry exactly (a', a).

Reason: older and newer slot of the carrier belong to different half-worlds. A gate for one bit, repeated one tick earlier, serves the other half-world, and the two never meet. So here the gate that copies one slot, shifted by one tick, also copies the other; only timing has to fit.

**3.2 One gate, many uses.** Sources come up column (1,0) every P ticks, two helpers per half-world come down (0,1) and (0,-1). When a mark fires the gate, its partner runs back down and delays every later source by 2 ticks. The clones delay every later helper of the same half-world by the same 2 ticks. So source and helpers still meet: the gate sets its own time. Law: use j fires at m(j)+1+2·(earlier ones fired in the same half-world).
- All words: 8 uses for P = 3..12, 10 uses for P = 3, 4, 6. Both clone columns and the source column each tell the whole word, and nothing stays within 12 cells [finite].
- 768 random words of 40 or 60 uses obey the law without exception [numerical]. Four uses with complete states, 256 cases [finite]; three cases also on the dense raw rule.
- P = 2 fails. No proof for all words yet.
- The delays differ in the two half-worlds. So the two bits of one state leave at different heights: decoder needed. In 3.1 the clones are raw.

**3.3 What the disturbance theorem really says** (Kind2.lean).
- `copy_limit`: class closed under working one after the other; if the pair (f,g) is never *copied*, there is no copier of f that spares g together with a copier of g that spares f.
- `amount_only`: without closure this fails, see section 2.
- `empty_reads`: a device that can never be made ready "reads" everything in S3's model. Add "ready is not empty".
- S3's `limit_disturbs` assumes that no member even *reads* the pair. In the additive class that is false: with two known slots, newer of (1,0,0) and older of (-1,0,0), and everything else unknown, the world without S determines (p,c) at tick 2 [finite linear algebra, exact for Z³]. So his theorem does not apply to his own example of a limit.

**3.4 `no_tie`.** Let the two half-worlds be prepared independently, and let a class allow the first half of one member with the second half of another. If one member copies c and one copies p, by the same parts at the same tick, a member copies the pair. "At most one known slot per cell" is exactly a tie: knowing one half forbids knowing the other. Independent halves stay independent under the rule [proof, X1 N3]. So this kind of limit must be put in at the start.

## 4. Controls and negative results
- Gate without helpers or with one helper: the clone columns tell nothing.
- My first firing law counted both half-worlds together and failed for odd P. The law above was fixed after that; the random words were run afterwards.
- One wrong cell near the gate, any of 4,788 places and ticks tried: both clones still raw right in 4,410. No correction, and the share depends on the region tried.
- S3's check.py reruns green. Not rerun: his results 5 (all choices), 11, 12 and the rate in 7.

## 5. Resource account
| | S3, 2x3 patch | 3.1, one gate per use | 3.2, one gate |
|---|---|---|---|
| Prepared | 10 of 12 slots, quiet space | stripes everywhere; exact times m(k) | the same |
| Signals in per complete state | source, set by hand | source by itself + 4 helpers | the same |
| Signals out per use | old source erased by hand (2 bits) | source, 2 clones, their partners, helpers | the same |
| Record | none after 60 ticks | three holders for ever, all moving away | three columns for ever |
| Finite / indefinite | needs a hand each time | indefinite; space and helpers grow with n | uses tested to 60; helpers grow with n |
| Left at the gate | nothing | nothing | nothing (tested) |
| Tolerance | 1 of 12 slots | poor, see 4 | not tested |

## 6. Dynamics or preparation
- Dynamics: two half-worlds that never meet, exact copying at the gate, self-timing, export along z.
- Preparation: stripes in all of space, helpers and their times. Both half-worlds must be supplied. If one is unknown, its slot cannot be copied (Y1 `no_copy`).
- The helpers are a prepared supply, not made by the observer. This answers which questions can be copied, not where the supply comes from (S1's question).

## 7. Open
- A proof of 3.2 for all words; self-made helpers for both half-worlds; fault tolerance.
- A limit by kind between two bits **inside one half-world**, for a class closed under adding members. No example is known; X1's four-cell row is removed by one more cell. `no_tie` does not cover it.
- S3's open points: k-tuples for all k in the rounded rule, larger q.

Files: Complete.lean, Kind2.lean, lean.log (Copies.lean and Vote.lean are unchanged copies from #2143 K3); check.py + check.log (7 s), bits.py, gate.py, seq.py, long.py, addread.py.
