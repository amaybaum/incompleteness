# REUSE: independent check of the reusable receiver (#2098 at 29bd5fb6)
**Every number I checked agrees.** `own.py` was written from the two reports and run before I opened their programs; two versions of the rule (slices, and cubes in space) agree on 300 random states. Then their replay: all outputs match, files unchanged.
**But the receiver is a pass-through, not a memory.** It answers bit after bit and returns exactly, as long as the source writes every tick, on both sides, in step. A 0 followed by silence ruins it, and so does more than half of all single damages.
## 1. Agreement (all exact)
| Claim | Mine |
|---|---|
| Relay, four orders of two bits: outputs 1 1 1 **b** 1, exact return of six slices | same; also 20,000 random bits, 0 faults (induction makes this PROVED for all sequences, given the two return cycles) |
| 0-1 and 1-0 table; state after step 4 of a 0; relays held fixed suppress the 0 | same |
| Short startup reaches ready; 10 of 32 one-site flips pass | same, 10 of 32 |
| Common startup: 17 x 17 header errors into one state after two steps | same, 1 state; long startup reaches ready |
| Packets (four ticks), one-site version: right answers, exact return | same; both conflicts give 0 and no return |
| Relay conflicts: output 1, then a blank central slice | same |
| One-use selector: 67 / 65 split, cut after 0, blank healthy entrance after 1 | same for the word W and the tagged word; timed version only in their replay |
| 53,226 and 10,048 states | only their replay (two programs, agree). Not rebuilt by me |
## 2. What the source really supplies, per message
| | Relay | Packet | One-site |
|---|---|---|---|
| Sites overwritten | 160 (2 sides x 16 x 5 ticks) | 128, once | 160 |
| Writing | every tick | every fourth tick | every tick |
| Copies of the bit | 2, must be equal | 2, equal | 2, equal |
| Clock | period 5, both sides in step | period 4 | period 5 |

- **Silence** (ALL CASES listed in `forget.py`, `last.py`): after a 1 the ready state stands with no writing (checked 30 ticks; it's a fixed state, so for ever). After a 0, one single tick without writing and the receiver then answers 0 to both bits and doesn't return. So the source must follow each 0 at once by the next message.
- A 1 is the idle state: the receiver can't tell "1" from "nothing new".
- One side one tick late: a 0 ends with a blank centre (dead). A 1 does no harm, since its drive is constant.
- Written in by hand: the drive masks, the prepared receiver, the blank surroundings, the two matching sides, the clock.
## 3. Is "return to the same state" a reset?
Yes for the six slices, no for the world. **After step 5 the old bit still stands outside, in the slice where the source writes: CA53 after a 0, CC33 after a 1.** The source erases it by writing the next mask. So the last step of the reset is an external overwrite, at least one bit per message; the study says the source replaces its masks, but doesn't name this as the place where the message is forgotten.
The rule itself also forgets, massively:
- PROVED (one line plus 512 cases): each gap between two slices adds one of 512 patterns to both. So eight slices with blank surroundings (2^128 states) have at most 2^63 successors: at least 65 bits of room are lost in one step.
- About 2^54 of the 2^96 six-slice states become the ready state in ONE step under the drive 4812 (counted by transfer; method agrees with brute force in 2 small cases).
- Within one cycle: the ready state and 44 (bit 0) or 52 (bit 1) damaged ones end in the same state of the whole world, 5.5 to 5.7 bits forgotten.
This forgetting is what heals. A one-to-one law can't do it: there the difference must leave as waste or meet a clean digit.
## 4. One damage in the ready state, all 96 sites (ALL CASES)
| | Message 0 | Message 1 |
|---|---|---|
| right answer, back to ready | 44 | 52 |
| right answer, then dead (blank centre) | 40 | 0 |
| right answer, other state | 8 | 12 |
| wrong answer, dead | 4 | 32 |
- Every "other state" never finds back and gives wrong answers later. **Over all later message sequences: 44 sites healed completely, 52 lead to wrong answers and, for some sequence, to death.** In between there is nothing.
- The 44 heal within one cycle: such a flip before each of 5,000 messages, 0 faults (CALCULATED). Per slice 6, 8, 8, 8, 8, 6.
- Packet and one-site versions, 64 sites: 36 healed in each, 28 not. After a conflict neither ever returns by later equal messages (all sequences).
- Damage later in the cycle: between 28 and 66 of 96 return within that cycle, depending on step and bit. A flip in a mask just written returns in 12 to 24 of 32.
- So "exact return" is no fault tolerance. The one-use selector chooses the healthy side but works once; the reusable one works for ever but can't choose. The study says this openly.
## 5. Beside law KICK (N7 report, sections 4 to 6; read, not recomputed)
| | Receiver | KICK |
|---|---|---|
| Kind of law | not one-to-one, forgets | one-to-one, forgets nothing |
| Enters | per message 128 to 160 written sites, all known | per 32-step cycle 8 tokens with *unknown* digits, one carrier with 8 *clean* digits; per question one clean messenger and 5 unknown digits |
| Leaves | nothing: 1 message bit is overwritten by the source, damage is forgotten by the rule | all spent tokens and carriers; must never come back active |
| Clock, layout | period 4 or 5, two sides in step, prepared receiver | timetable, block at rest, prepared line |
| Must be unknown | nothing | token digits, partner digits, hidden digits of the block |
| Single damage | 44 of 96 sites healed, the rest fatal sooner or later | every damage to hidden digits, if about 32 steps before a question and 50 apart |
| What others can read | everything; the bit stands openly in two copies. No limit on extraction | at most n of 2n digits |
| Lasting memory of the message | none in the receiver | 45 repairs, 2,869 steps |
**They don't add up by placing them side by side.** The receiver is cheap to clear because its law forgets; KICK's limit rests on a law that never forgets. To use the receiver under a one-to-one law, each cycle would have to put out what is now forgotten. GUESS: at least the message bit plus the healed difference, about 1 + 5.5 bits per cycle if one of these 45 cases can occur each time.
What it does show: with a forgetting law, clean parts need not be *stored* beforehand. Fresh order still flows in with every message.

**Used:** 24.7 of 80 s, about 20 of them in one check that was set up too large and stopped. Programs own.py, dmg.py, forget.py, last.py. **Not checked:** minimality of the two-site change, the two closures by own code, the 40-of-64 bound of the selector study.
