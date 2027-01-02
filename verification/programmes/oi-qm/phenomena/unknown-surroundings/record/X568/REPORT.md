# X568. Opponent of W5, W6 and W8
Rounded rule, q = 2. Tags [Lean] [proof] [finite] [numerical] [reading]. U universal, T typical, C construction, O open.

## 1. Verdict
1. No theorem is wrong. The meaning given to three of them is too large.
2. **W5**: the place really keeps the bit. But the forgetting is done from outside, by a second copy sent in later. Nothing from the world outside the rod can ever be read (`rod_safe` proves this).
3. **W6**: the bit is masked, not forgotten, and the stored bit acts on nothing: no other cell of space ever depends on it [Lean `inert`]. "In any surroundings" holds for the return, not for the loss.
4. **W8**: one bit does cross, far beyond a mark's reach. I extended the way to 40 times 1/(8ρ). It is reach for one bit written at the start, not the life of a device that takes in news.
5. No restriction of preparations by observation in general. For one class (a place moved by arrivals) there is one: a bounded place needs arrivals that still know the past [Lean `leaves`].

## 2. W5
**(a) Who remembers?** Test: reverse the later copy of bit 8. Answers 1 to 9 stay right; from answer 10 on 55 % of the words are wrong, for ever [numerical]. So the *place* keeps bit 8 until answer 9, and the copy is only an eraser. "Keeps and uses" is fair. "Without outside help" would not be.
*Is the counter needed?* Not for this function. The older repeated AND, fed with x and with x one place later, already gives "new AND previous" for every endless word in any world outside [Lean `new_and_previous_without_counter`, a corollary of W2]. There the stream remembers. Difference: its reading tick depends on the word; W5 reads at fixed ticks. Two such streams in one two-column line without source gave no fixed reading place (12 settings tried).
*A function that shows memory without a copy* [proof from `line_law`; checked on 300 words]: only up signals, each once. Flash number n of a fixed cell z comes at tick z + 3(n+1) + F(n). So a fixed cell shows the number of all earlier ones mod 3, for ever. Price: the source runs away, and the reader needs a clock mod 3. This is a stronger example of memory than `keep_and`, and it already lies in W5's theorem.
**(b) Bounded?** Only because both words are the same. With an independent second word 45 % of the answers are wrong [numerical]. If every step allows two different net arrivals whatever came before, some word leaves every window [Lean `leaves`]. For independent fair bits it is a random walk: every window is left with probability one [proof, standard].
**(c) Prepared:** 12 endless exact columns, source, class and spacing, both copies in step, all in the two start slices. "Any world outside" means beside the rod. It does not cover its two ends. With a rod of half-length M all this is safe for about M ticks only.
**(d) Unknown facts:** no. The word is part of the start of the rod. Whoever prepares it writes each bit twice. `rod_safe` says the inside is the same for every outside, so the device learns exactly nothing about the world beside it. It is a reader of its own channel.

## 3. W6
**(a)** The pairing is exact, for all cells and for *all three slices together*. So notes of slices 1, 2, 3 do not help. The README sentence "works only if the observer keeps no notes in between" is wrong for the block. Harmful are a note of slice 0, and in the ring notes of both kinds of slice (4j and 4j+2).
*Loss needs a fair hidden cell.* If n is 1 with chance p, then s still shows b with chance 1 − p at tick 2, and 1 − H(p) bits remain [proof; numerical]. For p = 0.004 that is 99.6 %. In the calm worlds of W1, W2 and W8 practically nothing is lost. In a known outside nothing is lost at all.
*Forgetting or echo?* Neither side alone knows b, but observer plus one cell always does. Fair name: **masking by a neighbour that is taken off again after two ticks**.
**(b) Narrowest true wording.**
1. "On runs that can be recognised, a masked bit can be read again with certainty": yes, C. The box (3/16) is the honest case. In the block the hidden cell lies in a pit inside the observer.
2. "The chance can be made one": yes, C, with a prepared block, one use. It says nothing on bits not placed there beforehand.
3. "With probability one in a fixed finite observer": once, at tick 4. Endlessly: O.
4. "For every admissible start while observing goes on": **not answered**. `stream` proves that a clean prepared word travels unchanged. "Forgotten" there means: is passing cells that were not counted as observer. This is a delay line. An unprepared hidden stretch is only [finite], L = 4 in 3-D.
**(c) Use at tick 4.** First obstacle: all six neighbours of s are forced to flip, whatever s is. That is what makes the ring exact. Reverse all stored bits at will: no other cell of space differs at any tick [Lean `inert`]. So "the decoder is s itself" means a reader outside the physics. The second obstacle: if the use leaves a trace of b in the observer, b is no longer lost afterwards. In the block, the exact part has also shrunk to one layer at tick 4.

## 4. W8
**(a) One bit sent?** Yes: with and without seed, same density, clearly apart. Errors are not known well: at ρ = 0.004, 2 of 10 failed (own rule missed); in the full box at 0.002 one world each. The receiver needs no exact tick. It needs a window: after arrival, before self-ignition or a neighbour's fire. The eight bits were all written at tick 0 and were right for 1.2 to 2.2/ρ ticks only. A bit written *later* was not tested.
**(b) Is it more than a better constant?** W8's longest way is 1.25/ρ at both densities. That alone shows a constant ten times better, not another law. Own runs with W8's program, narrow periodic columns, one world each: ρ = 0.002, way 2,500 = **5/ρ**, arrives at tick 18,000, no fire without seed in 19,000; ρ = 0.001, way 2,500 = 2.5/ρ, arrives at tick 26,000 [numerical]. So the claim gets stronger. The quiet side is proved (W2 3.4); the moving side is numerical for ρ ≥ 0.000125.
*√ρ*: local exponents 0.42, 0.42, 0.36, 0.56, 0.46; overall 0.44 over a factor 32. Compatible with √ρ, not a law. *exp(0.36/√ρ)*: three points, and the constant drifts 0.36, 0.39, 0.40. The free exponent of the same points is 0.82, not 0.5. The horizons 3,000 and 90,000 are extrapolations and must not be quoted as measured.
**(c) Calm zeros are prepared.** At ρ = 0.002 the run box has about 4.7·10⁹ bits of order; the cone of W8's own account 2.8·10⁹ cells. An exact ring of the same life (4,500 ticks) needs 2·10⁵ cells. Against fair random starts the calm region is therefore *far more* improbable than the ring. Its merit is another one: it is typical under "zeros with independent errors", where the exact ring has chance zero. So question 2 gains tolerance to errors, not freedom from preparation.
**(d) Second message.** Tested: a block of side 24 in the burnt region set to calm zeros. It melts within 40 ticks. The difference does cross 30 cells in about 56 ticks and half of the cells differ then, but the reader's count of ones is 0.500 in both cases (8 worlds) [numerical]. So the burnt region carries the message only for a reader who knows the whole state. Not proved impossible: if the uniform start is mixing, every local reader forgets it (mixing is open). By reversal, special starts exist in which a burnt region calms down.

## 5. Together
| Result | Needs exactly | Fails under |
|---|---|---|
| W5 | endless exact rod, the word twice in step | one ring error, one wrong copy |
| W6 block / ring | 58 cells / endless ring; fair hidden cell for the loss | one ring error; notes of slice 0 |
| W8 | calm order at density ρ in the whole region, bit at the start | burnt region, too large ρ |

**Strongest supported statement.** "Every working device found so far lives on prepared order: exact in a channel (W5, W6), or approximate in a whole region (W8). In the class of places moved by arrivals, staying bounded for all words needs arrivals that depend on the past. So there the surroundings must still hold what the device drops." This is a relation between function and preparation for *that class*. The one-copy counter shows that it is no general law: it remembers for ever with independent new bits, but runs away.
Survival does not restrict recovery in anything shown here.
**Most dangerous overclaims:** (1) "observer in any world" for a device that cannot see that world; (2) "forgotten bit recovered with certainty" for an inert masked bit; (3) "question settled in the stronger form"; (4) "life of 1/ρ is no limit" read as sustained observation; (5) "lost if nothing above was prepared", where exact calm above *is* the preparation.

## 6. README sentences that say too much
| Sentence | Replacement |
|---|---|
| Heading "A device that takes in, keeps and uses, without end" | "A counter in a prepared channel that keeps one bit until the next answer" |
| "in any world outside its rod" | "with any state beside the rod. The rod is endless and exact, both words are part of its start, and nothing beside it can be read" |
| "each bit is supplied twice (…)" | add: "Without the copy, or with an independent second word, the place drifts away and the answers fail. The same function follows without a counter from `and_in_any_world`, at ticks that depend on the word" |
| "A reader exists whose used bits cannot be met again by any later action, if nothing above it was prepared" | "…, if above it there is exactly the calm pattern and what the device sent". Exact calm is itself a preparation |
| "A difference returns only if something was prepared outside the cone" | "A difference that would not return in the reference world returns only if the start outside the cone differs from that world. A random error is enough" |
| Heading "A forgotten bit that returns with certainty" | "A masked bit that is unmasked with certainty" |
| "the bit is absent from the block at ticks 2 and 3 and is back at tick 4, on every run and in any surroundings" | "is back at tick 4 in any surroundings. At ticks 2 and 3 the block holds no information on it if the surroundings are fair random bits; with a biased hidden cell part or nearly all of it stays visible" |
| "The effect works only if the observer keeps no notes in between" | "Notes of slices 1 to 3 do not help; a note of the start does. The stored bit influences no other cell (Lean `inert`), so nothing inside can use it yet" |
| "A life or reach of about 1/ρ is not a limit of the rule" | "The reach of one bit is not limited to about 1/ρ (seen up to 5/ρ, numerical). The life of a device that takes in many bits is open" |
| "travels at about 3 to 3.8·√ρ" | add "for ρ from 0.004 to 0.000125; fitted exponent 0.44" |
| "ignites by itself at about exp(0.36/√ρ) cells" | "half of the boxes of side 64, 128, 256 burn at ρ = 0.0075, 0.0065, 0.0053; the law beyond is a guess" |
| "In calm zeros with random wrong cells everywhere" | add "calm zeros in the whole region are a preparation, of more cells than an exact ring of the same life" |
| "Each place works once" | "No second message was found; a coarse reader sees nothing of it" |
| Q1 "Can a forgotten bit …? Yes" | "Yes for a masked bit, in a prepared device" |
| Q2 "The question is settled in the stronger form: it is already one" | "Yes, by construction, for one use of a prepared block and one bit placed there beforehand" |
| Q4 "Partly. A stream in which every new bit is forgotten and returned once exists (Lean `stream`, `lane`)" | "Not answered. Lean proves a delay line: a clean word passes unchanged, and part of the line is not counted as observer" |
| "Permanent loss needs prepared surroundings" | "The one proved permanent loss uses exactly calm surroundings. That every permanent loss needs preparation is not proved" |
| "no such restriction was found" | add "in general; one class has one: a bounded place moved by arrivals needs arrivals that depend on the past (Lean `leaves`)" |

## 7. Limits of this review, files
One seed per long run. The narrow columns favour neither side in theory, but full space was not run. `inert` is proved for the endless ring only; for the block it follows for the exact part [reading]. Lean lemma `leaves` is elementary.
check.py, check.log; lean.sh, lean.log (Bounded, Inert, Trivial; standard axioms); line.py, w5.py, w5b.py, w6.py, second.py; far.log (W8/front, arguments: 128 64 2500 0.002 18500 21 1 16 500; same with seed kind 0; 64 64 2500 0.001 27000 31 1 24 1000).
