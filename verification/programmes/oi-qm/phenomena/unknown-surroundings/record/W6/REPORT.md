# W6. A forgotten bit that returns with certainty
Rounded rule, q = 2, unchanged, Z³, no noise added. "Slice t" = values at time t. The observer at tick t holds slices t−1 and t of its own cells.
Tags [Lean] [proof] [finite] [numerical] [reading]. U universal, T typical, C construction, O open. The owner's construction file was not available. Nothing here checks that file itself.

## 1. Answer
1. **The finding is right in kind, and a stronger form holds.** A block of 58 known cells loses its bit completely at ticks 2 and 3 and shows it again at tick 4, **in every run**, whatever the rest of space is [Lean].
2. **It can be repeated for ever.** In an endless ring of 8 columns the bit is lost and returned every 4 ticks, for all hidden values and all surroundings outside the ring [Lean]. The price is a prepared ring as long as the working time.
3. The bit is not destroyed in between. It sits in the *relation* between the observer's cell s and one unknown neighbour cell n. Neither side alone knows anything. The rule itself puts the two together again.
4. `never_certain` (W4, C2) stays true, but its assumption "every arrival has a chance ≥ δ" fails in the rounded rule. It must not be used as a law of this world.
5. No act of finding out is involved. The observer waits, and must not have kept a copy.

## 2. Results
| | Statement | Label, support | Weakest point |
|---|---|---|---|
| R1 | A cell with two known ones and two known zeros among its six neighbours must flip. With three or more unknown neighbours nothing is ever forced | U [Lean `forced`, `need_four`] | – |
| R2 | For every start and every cell n there is a partner start whose slices 1, 2, 3 are the same in all of space except at n. Partner of partner = start | U [Lean `only_n`, `partner_partner`] | – |
| R3 | Block of 58 cells: b lost at ticks 2, 3, returned at tick 4 on every run | C, every surroundings [Lean `forgotten_and_returned`] | one use guaranteed |
| R4 | Endless ring: s shows b at slices 4j, and b xor h₁ at 4j+2. The observer is independent of b at all slices ≠ 0 mod 4 | C, every surroundings [Lean `returned`, `lost`] | ring exact and endless |
| R5 | Convex observer (box): certificate with chance 3/16, never wrong, same chance for both bits | C, T for uniform surroundings [proof 3.4, numerical] | one use; best only in the class tried |
| R6 | Stream of new bits: each bit is read, is absent from the observer, and returns L+1 ticks later, without end | C [Lean `stream`]; hidden stretch with any content [finite] | each bit returns once; incoming word must be orderly |
| R7 | The exact floor for the error after a loss is the overlap of the arrivals possible after the two pasts | U [Lean `floor`, `reached`, `certain_iff`, `speaks`] | short |
| R8 | Finite ring, heights −M to M: right up to tick M+1 for sure. In random space s first fails at about 14 M (medians 40, 88, 204, 432 for M = 3, 7, 15, 31) | C [Lean `shown`]; T [numerical] | small samples, narrow box |

## 3. Statements and proofs
**3.1 The mechanism.** s has five known neighbours, exactly one of them 1 in slice 1. The sixth, n, is unknown: value h in slice 1. Then s flips iff h = 1. So slice 2 of s is b xor h. Suppose that n is forced to flip, so slice 3 of n is not h. In slice 3 four of the five known neighbours of s are 1. So s flips again iff h = 1. Slice 4 of s is b. ∎
**3.2 Exact loss (R2).** Flip n in slice 1. Correct slice 0 wherever slice 2 would change. Then slice 2 is the same everywhere, so slice 3 is the same everywhere except at n. If s is the only observer cell that reacts to n, the correction inside the observer is just "b reversed". The map changes slice 0 by a function of slice 1, so it keeps the uniform measure. Hence surroundings pair off, equally likely, with opposite b and the same view: **exactly no information, for all cells and both slices**. Only fairness of n in slice 1 and of those outside neighbours of n that must be corrected is used. ∎
**3.3 Block and ring (R3, R4).** Cross-section 3×3 columns, rows y = 0, 1, 2, period 4 in height z, the same in slices 0 and 1:
`z=0: 100 / 0s0 / 001`  `z=1: 111 / 0n0 / 111`  `z=2: 001 / 0?0 / 100`  `z=3: 101 / 1p1 / 101`, p = 1.
Each ring cell has two known ones and two known zeros *inside the ring*. So the ring repeats itself for ever, against everything inside the hole and outside. n and p are forced by the ring alone. s takes up n at every second slice: b, b xor h₁, b, … ∎ Block: the ring for heights −3 to 3 (56 cells), p below s, and s. The hole above s may be open to the outside. A SAT search gave this pattern at once in a 3×3 cross-section. No period-2 pattern exists there.
*Assumptions of R4:* exact ring: needed (control). n obeys the rule: needed. The outside of the ring need not. h₁ fair and unknown: needed for the loss only, not for the return.
**3.4 Box (R5).** n lies on a flat face. Its side cells q₁…q₄ and the cell above it are unknown. The four cells beside s are prepared so that three of them show "qᵢ and a" and one shows "neither q₄ nor a" in slice 3, where a = slice 2 of s. If exactly one of the three shows 1, and the fourth shows 0, then a = 1, and n saw 2, 3 or 4 ones. So n flipped, and s now shows not-b. Chance ½ · 3/8 = **3/16** for either bit. ∎ Otherwise abstain.
- Best of all settings of this kind (what the five cells around s can show): 6/32 [finite, flat.py]. Even with full sight of q₁…q₄ and a the chance is at most 22/32: if a + Σq is 1 or 4, the unseen cell above n decides.
- **1/256 is not reproduced.** It is what one gets if a fixed pattern of eight fair bits is required [reading]. The larger number does not contradict the owner's.
- m far separated copies: 1 − (13/16)^m. With the block one copy is enough.

**3.5 New bits (R6).** A ring of eight exact *stripe* columns around one lane. For every lane content and every outside, the lane obeys exactly w(t+2,z) = w(t,z) xor (w(t+1,z−1) or w(t+1,z+1)) [Lean `lane`]. This is a known one-line law (Rule 54, from memory). A word with no two ones two places apart runs up unchanged for ever [Lean]. The observer holds the ring and the lane at heights −1, 0 and L+1, L+2. The L cells between are not part of it. A bit is in the observer at slices e−1, e, then nowhere, then at e+L+1, e+L+2.
*Unknown stretch:* every content of up to 11 cells leaves the stretch within 2L ticks [finite]. For L = 4, all 256 contents, raw 3-D: the delay is exactly L+1 and the word intact from tick 12 on. Hidden signals only delay the word before it reaches the first window. ∎ Here the bit is simply stored next door, not masked by an unknown key.

## 4. Attack on the own result
- **"Forgotten" in what sense?** The observer's whole state is independent of b. That is complete loss for the observer. It is not loss for the pair (observer, n): s together with n gives b. At tick 2 the outside alone also knows nothing of b. "Statistically inaccessible" is right for each side alone. Best wording: *the bit is masked by an unknown neighbour and unmasked by the same neighbour*. It resembles an echo.
- **It holds only without records.** Whoever compares the slices 4j and 4j+2 of s learns h₁. After that n hides nothing, and the loss is over. An endless series of losses needs an observer that keeps no notes on s.
- The unknown cell above n carries the same key. An observer that knows its start value never loses b (control).
- With p = 0 the bit is returned, but it was never lost (control). One unknown or wrong ring cell spoils the return (control).
- "Certain" means: certain under exactly this law and an exact start of the block.

## 5. Consequence for W4
- `never_certain` and `dies` assume that each arrival has chance ≥ δ **given all earlier ones**. In R3 n has h in slice 1, and the value h in slice 3 has chance 0. The observer itself forces the flip. In R5 the certificate is precisely the sight of an excluded arrival. So the assumption fails for uniformly random surroundings, for the block and for the box with a flat face above. With δ = 0 the theorem says nothing. C3 (`silent`) needs "right under *all* arrivals" and does not apply either.
- **What survives** [Lean]: after a loss, the two error chances add up to at least Σ min(P(u), P'(u)), and this is reached. Certainty on every run ⇔ no arrival is possible after both pasts. With abstention, the chance to speak is at most that of the arrivals impossible after the other past. No positive floor follows from the rounded rule.
- What the rule does say: an arrival is excluded only at a cell with **at least four known neighbours** (R1). A cavity supplies them by construction, a flat face only by luck.

## 6. The four questions
| | Finite observer, random surroundings | Endless ring (or rod) | General reversible worlds |
|---|---|---|---|
| 1. Certain return on recognizable runs | **yes** C: box 3/16; block on every run | yes C | possible in some (W4 A1 too). U: only through arrivals excluded after the other past |
| 2. Chance → 1 with resources | **yes** C: already 1 with 58 cells; box 1 − (13/16)^m | yes C | not in all: with δ > 0 per arrival never exactly certain [W4 C2] |
| 3. Return with probability 1 in a fixed finite observer | once: **yes** C. A chosen number of times: yes C, ring length in proportion. Endlessly often: **O**. If the rule is mixing, the chance of a certificate at tick t goes to 0 [proof below] | endlessly often: yes C; endless preparation | mixing worlds: chance → 0 (T). Worlds with undamageable devices: yes (W4 A1) |
| 4. For every admissible start, while observing goes on | up to about M+1 ticks with a ring of half-length M: C. For ever: O; the known mechanism cannot do it (W2 3.2) | old bit for ever: yes C. New bits: each returned once, for ever new ones, given orderly input: C. Each new bit again and again: **O** in the rounded rule | bounded by W4 B1, B2: gaps must grow |

*Mixing.* If the uniform measure is mixing, the law of the observer's view at tick t tends to the same limit for b = 0 and b = 1. There are finitely many views. The chance of a view that is impossible under the other bit is at most the distance of the two laws. ∎ Mixing of the rounded rule is not known.
"Every admissible start" here means: every start outside the prepared part. The prepared part itself has probability 0 under uniform starts if endless, about 2^(−115) for the block at a given place.

## 7. Resource account
| | Block | Endless ring | Lane |
|---|---|---|---|
| Preparation | 58 cells, 2 slices | 8 columns + p; 16 cells per tick and end | 8 stripe columns; orderly word; lane above clean or finite content |
| Incoming | one unknown bit h | nothing | at most 0.69 bits per tick (no two ones two places apart) |
| Kept | b | one bit per 4 heights, half of the time readable | nothing beyond L+1 ticks |
| Decoder | the cell s itself. The ring shows t mod 4, so the observer sees locally when s is valid [reading] | same | the second window |
| Repair, renewal | none | exact layers arrive from both ends | same |

*Dynamics:* forced flips, pairing, ring, lane law. *Preparation:* ring, p, the word. *Assumption:* fairness of h only for "no information"; uniform surroundings only for R5 and the lifetimes.

## 8. Next step
1. Compare with the owner's file when it arrives. 2. An output cell that uses b at slices 4j without learning h₁. 3. A masked delay line: new bits masked by unknown cells, not merely stored next door. 4. Mixing, or a finite device that returns a bit endlessly. 5. Certainty on every run for a convex observer: not excluded in general, only for this mechanism.

Files: Return.lean (core), Overlap.lean (Mathlib), lean.sh, lean.log (17 theorems, standard axioms); check.py, check.log (11 s); flat.py, flat.log; life.py, life.log; search/ (rod.py needs CADICAL, need.py, lane.cpp, lane.log).
