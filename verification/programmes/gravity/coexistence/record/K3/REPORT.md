# K3. Can information survive disturbances?

Rule unchanged, q = 2, background: the stripes (prepared, infinite). "Mark" = cell that differs from the stripes. "Flip" = one wrong cell.
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

## 1. Answer
1. **Yes, for a finite number of errors, if the message is prepared with redundancy.** With 2k+1 copies in columns three apart, any k errors, anywhere and at any ticks, leave at least k+1 copies exactly right for ever [Lean].
2. **One line can also protect itself, but only against an error in its own column.** Such an error inserts exactly one symbol into the message. A checksum of about log2(n) bits repairs the reading [Lean]. One error in the *neighbouring* column can defeat this code [finite].
3. **The background heals; the message on the line does not.** It stays altered for ever [Lean]. Only a decoder brings it back.
4. **The world can take a majority vote itself** [Lean, exact on Z³]. Built into a chain, one bit survives one wrong copy in every period [finite]. It needs fresh prepared signals each period. Against arbitrary single cells it is *worse* than a bare signal.
5. **Lasting errors everywhere are not beaten.** The copies give a finite time of order 1/√p, not an unlimited one [proof].

## 2. Definitions
* **Message** on a line: bits x_0..x_{n-1}; x_j = 1 means a right mover on ray z − t = −2j. No two ones in a row. One sublattice.
* **Reader O** (outside observer): knows the tick and the stripes, compares cells of one column. **Reader W**: an outcome of the world's own dynamics.
* **Errors**: a cell takes another value at some tick. The class (place, tick, number) is named each time.
* **Preserved** (for O): two different messages, each with any allowed error, never give the same reading.
* Three levels: (a) background restored in a window; (b) message recoverable by O; (c) message restored by W.

## 3. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| 1 | A 3×3 block of columns with its message in the middle column never notices anything done to other blocks, at any ticks, however often | [Lean] `clean_blocks` | whole prism is one unit; density 1/9 |
| 2 | 2k+1 copies in different blocks, at most k cell errors at any ticks and places, also between copies: k+1 copies exact | [Lean] `majority_right` | outside reader; total number k, not a rate |
| 3 | Such copies cannot influence each other. The world cannot vote among them | [Lean] `no_exchange` | – |
| 4 | One flip in the message's own column, any place, any tick: exactly one symbol is inserted, the part behind is set back by 2 cells, one left mover leaves | [Lean] `one_flip_inserts` | column error only |
| 5 | Checksum Σ(j+1)x_j mod n+1: any such error is decoded. Readable from tick z0+2n+2 on (tick 1 = error) | [Lean] `code_survives`, on Z³ `message_survives` | one error per line |
| 6 | Unless the flip lies behind the whole message, the stream differs from the sent one for ever | [Lean] `never_restored` | – |
| 7 | Error tick unknown: about log2(n) extra bits are also necessary, even for a reader who sees the whole world. Tick known: one parity bit is enough for that reader | [proof], [finite] | asymptotic, constants not optimised |
| 8 | k flips on one line at any ticks change the number of right movers by at most k. Numbers that are multiples of 2k+1 survive | [proof], [finite] | poor rate, column errors only |
| 9 | Majority gate (with one input fixed: AND) and copying of one signal to two more columns: exact solutions on Z³ | [Lean] `vote_exact`, `majority`, `copy_gate` | inputs must arrive at the same tick |
| 10 | Self-voting travelling bit, period 26 ticks, 9 fresh signals. One whole copy wrong per period: all 512 cases over 4 periods right | [finite] | one kind of fault, see section 6 |
| 11 | Standing bit ("lamp"): stripes = off, a lasting emitter = on. Off heals from every single error [Lean, earlier]; none of 504 single flips switches this lamp off | [finite], 110 ticks | on-state grows at one cell per tick |
| 12 | A self-repairing memory cannot be written by steps as small as the faults it repairs; its messages are more than 2k cells apart | [Lean] `no_slow_write`, `far_apart` | nearly a restatement, but decisive for design |

## 4. Statements and proofs
**Law of the marks** [Lean `law_iff`]. n wrong z-neighbours, k wrong side neighbours: the mark changes iff n > k or k ≥ n+3.
**Blocks (1–3).** A cell of a clean block that is not in the middle column always has two clean side neighbours in its own block, so k ≤ 2, and n = 0. It never changes. So the middle column has clean sides and obeys its own line rule. ∎
An error spoils at most the one block it lies in. Columns two apart are not enough: one error between two copies spoils both [finite].
**With a rate** [proof]. Let every cell go wrong with probability at most p per tick, independently. A message of length ℓ is read after T ticks. Only errors in the backward cone matter, at most 9T(ℓ+2T) places per block. So a copy is hit with probability at most ρ = 9pT(ℓ+2T). The majority of 2k+1 fails with probability at most ½(4ρ)^(k+1). This is useful while 4ρ < 1, so for T up to about 0.12/√p (if T is much larger than ℓ).

**One line (4).** Follow one ray: D_u(t) = cell u+t at tick t. The rule gives D_u(t+2) = D_{u+2}(t) xor (D_u(t+1) or D_{u+2}(t+1)).
After a flip every ray behind it has a history of one shape only: old value a up to a tick τ, the opposite of a at τ, then a new value b. The new value of a ray is the old value of the ray before it. Here τ grows by 1 per ray, and by 2 if the ray carried a mover. ∎
The inserted symbol is 1 iff the hit ray and the ray in front of it were empty.
**Checksum (5).** Two words that lose their inserted symbol from the same received word differ in the checksum by at most n in absolute value. Equal checksums mod n+1 then force them to be equal. ∎ (Known code of Varshamov, Tenengolts and Levenshtein, from memory; proved here.)
*Rate.* There are F_{n+2} legal words (Fibonacci). Some checksum class has at least F_{n+2}/(n+1) of them. So the rate tends to 0.694 bits per ray place, as without protection. n = 14: 67 of 987 words.
**Necessity (7)** [proof]. A word with m ones has at least m+1 different outcomes, one for each gap. All lie among F_{n+3} words. Words with fewer than n/10 ones are exponentially rare. So a code has at most about 10·F_{n+3}/n words.
If the tick is unknown, seeing the left mover does not help. Its ray gives place plus tick, and the tick is free. So two such errors can end in *exactly the same world*. Example: words 00001 (flip at tick 0, z = −6) and 00010 (tick 3, z = −7) [finite].
If the tick is known, words with an even number of ones differ in at least 4 cells on two slices. One flip on each side cannot bridge that.
**Counting (8)** [proof]. Write two slices as one zigzag row. Right movers = neighbouring pairs of ones that lean right + isolated ones. In one tick this number changes by Σa − Σa = 0 over the ones a of the common slice. A flip touches at most two pairs and the isolation of two neighbours; all cases give −1, 0 or +1. ∎
All 1,024 rows of 10 cells agree. In these tests one flip in an *arbitrary* state (movers both ways) changes the late right stream by at most two lost and two added symbols [finite].

**The vote (9).** Around an empty column take right movers in (1,0), (−1,0) and left movers in (0,1), (0,−1). They meet at height 0 at one tick. If at least three are present, the empty column fires for one tick, and each present signal gets a partner in the opposite direction, two ticks late. Otherwise nothing happens. With the fourth always present, the new right mover in (0,−1) exists iff at least two of a, b, c do. ∎ [Lean, all 16 inputs, all ticks, all of Z³]
Three right movers alone do not vote; they start an emitter that was still growing after 80 ticks [finite].
With one signal and two helpers the gate copies the signal into two more columns. Signals can therefore move sideways too. No NOT was built.
**Memory theorems (12).** Holds(m) = all world states in which the memory shows m. Assume every allowed fault is healed within τ ticks. Then no state is one fault away from two messages. Any number of interventions, each no larger than a healed fault and at least τ ticks apart, leaves m. ∎ `outside_remembers`: two different faults healed to the same memory leave two different outsides.

## 5. The chain that votes on itself
One bit = right mover present or absent. Per period: copy to three columns (2 fresh left movers), turn one copy round (2), vote (1), two sideways steps (4). The carrier moves by (−1,−5) in (x,y) and is set back by 8 cells.
* Undisturbed it works for any number of periods [proof from a finite check: 7 neighbouring rows repeat exactly after one period, at all ticks].
* Fault = one of the three copies wholly missing or added at the vote. All 4⁴ sequences, both bits, right after *every* period. 20 random sequences over 12 periods right. Two wrong copies in one period: wrong, as expected.
* If only the one counted mark of a copy is flipped, the vote is right, but the rubbish spoils a later period in 72 of 512 cases.
* **Arbitrary single flips near the carrier: 36 % destroy at least one bit value (436 of 1,200). For a bare mover it is 4 % (50 of 1,200).** Reason: the gate needs exact timing, and a passing error delays signals by 2 cells. So this is a proof of principle, not a gain.
* A first design passed the undisturbed run and failed after the first missing copy. The present one came from a search with the fault test built in.

## 6. Controls and negative results
* Without the checksum words collide. The code does not cover an error beside the line. In column (0,0), words 00000001 (error at height −23 in column (1,0)) and 10000010 (height 3) give the same reading for that column; replayed in the raw 3-D rule. The two worlds differ, so the difference sits outside the column.
* Of 990 places beside words of length 8: 367 leave the message unchanged, 135 insert one symbol, 488 do something else; 130 of the 990 start lasting growth.
* No finite resting pattern without growth was found: of 4,095 patterns in a 2×2×3 box 1,274 leave wholly and 2,821 still show many marks near the start after 100 ticks. In one column a resting memory is impossible, since everything leaves (earlier theorem `clears`).
* Small two-column emitters can be switched off by one flip. The lamp with marks (0,0,0), (2,0,0) on slice 0 and (0,2,−1), (1,1,−1) on slice 1 was not, in 504 cases within height 3 over 4 ticks (C++, followed for 110 ticks) and 125 cases (Python). It also survived 120 groups each of 2, 5 and 20 random flips.
* The lamp's off-state is safe against single errors only. Known groups of three, and 28 of 1,183 tested pairs at two times, start emitters. Its on-state showed no period within 900 ticks, so there is no proof that it stays on.
* Not done: a chain with three separate voters; k > 1 errors with an efficient code on one line; an in-world decoder for the checksum.

## 7. Prepared, maintained, exported
| Structure | Prepared | Maintained by the rule | Where the error goes | (a) background | (b) reader O | (c) restored by the world |
|---|---|---|---|---|---|---|
| 2k+1 copies | stripes, copies | separation of blocks | stays in its block or leaves along z | not always | yes [Lean] | no, impossible [Lean] |
| One line + checksum | stripes, code word | line, spacing behind and in front | one left mover, and one symbol inside the message | yes [Lean] | yes, own-column error [Lean] | no [Lean] |
| Voting chain | stripes, bit, 9 timed signals per period | the vote | old copies and partners fly off | yes, undisturbed | yes | yes, one wrong copy per period [finite] |
| Lamp | stripes, four marks at once | on and off | off: leaves; on: swallowed by the activity | no when on | yes (is there activity?) | the reading, not the exact state [finite] |

An error on a line has two coordinates, place and tick. Their sum leaves with the left mover. The rest stays in the message as the inserted symbol. That is why the background can heal while the message stays altered.
Restoration by the world exports the old copies. The vote does not delete them.

## 8. Meaning for the central question [reading]
* Local recovery and preservation of information are different properties, and here they are provably different on the same line.
* What protects copies (no exchange between blocks) also forbids the world to vote on them. A self-correcting world must open its walls, and then rubbish can travel through them.
* The stripes carry signals, copying, AND, OR and majority as exact solutions. This is much more than "signals along z". It all rests on prepared, exactly timed supplies.
* Nothing here arises unprepared, and nothing says anything about isotropic waves or larger q.

## 9. Best next step
Three voters in three separate prisms with crossed copies, tested against *all* single flips, not only wrong copies. Decision rule: every single flip must leave at least two of three carriers right after the next period. If the 2-cell delay always breaks the timing, prove it: "a passing error shifts every later meeting" would be a real obstruction to fault-tolerant logic on the stripes.

Files: Copies.lean, OneLine.lean, Message3D.lean, Vote.lean, Memory.lean (core Lean 4.37.1, no Mathlib; `lean.sh` builds all in 30 s; lean.log). check.py (7 s, "all as expected", check.log): raw 3-D rule in numpy against the formulae. Programs: line.py, manyflips.py, beside.py, t3.py, g2.py, chain.py, chain2.py, refresh.py (75 s), design.py, scan.py, still.py, lamp.cpp, lampper.py, many.py.
