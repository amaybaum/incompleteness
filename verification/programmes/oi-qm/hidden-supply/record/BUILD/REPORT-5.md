# BUILD 5: is the fourth dimension unnecessary?
Paper work, no computing. Line numbers: text files in ../LIT. I read the parts named, not the whole papers. No proof of theirs was checked by me.
## Results first
1. **The new paper (2601.20818) can't be taken over as it stands.** Its storage needs the generalized Toffoli gate on *unread* pairs. My transfer doesn't cover this gate, and in our law it would destroy the limit.
2. **Another paper in the folder fits: 2412.19803** (Balasubramanian, Davydova, Lake; accepted in Quantum, 2026). Flat torus code; only checks, shifts chosen by nearby signs, discarding. That is exactly our kind of contact, and faulty readings are included.
3. **So three space dimensions are enough, on conditions:** the memory lies in a plane, the stream flows through it along the third. Life then grows like exp(a L^b), by their theorem plus my transfer. The rule can be the same at every place and tick. **The price: the timetable must be written into the stream beforehand.**

## 1. Why 2601.20818 doesn't transfer
- Shifts, sums, multiplications, phases, controlled phase, Fourier (turn), SWAP, RESET all have exact partners. Toffoli (x_c += x_a x_b) has not: it carries an error on x_a to x_c multiplied by the *content* x_b, so "error list independent of content" fails.
- Is Toffoli used only on facts? On the lowest level yes (majority, clock: lines 2110-2130). **But the rule simulates itself:** the whole state of a higher cell, "data, program and structure registers", lies in the lower level's data track (1531-1540, 2459), and that track is in the quantum code (1846 ff.). So the higher levels' majorities, clocks and choices run as encoded Toffolis on code blocks. Pure storage needs them too, for it is only the identity circuit under the same rule (2969). The gadgets themselves are quoted there from Aharonov and Ben-Or (1380 ff.), a text I didn't have.
- **The limit:** N6/S2, Theorem F: if all pairing-keeping gates are offered, one further two-cell contact opens everything. Toffoli with a known x_c or x_a is no danger; with unread digits deciding, it is a contact of the forbidden sort (that three-cell case: my reading, not proved separately).
- *Possible repair (GUESS):* keep the higher levels' clocks and programs as facts in repeated copies beside the pairs. Then only facts decide. This changes their construction; the size conditions and the threshold proof would have to be done again.

## 2. What 2412.19803 gives
Checks of the torus code; gadgets "nothing", "split" (shift two neighbours if a sign is wrong) and "match" (shift the edge between two wrong signs); signs are thrown away at once (Def. 3.1, 3.2). Any error inside a failed gadget is allowed, chance p for each, wrong signs included (Def. 3.3). Theorem 1.2: below a threshold, logical failure like exp(-a L^b) for a time exponential in L^b. At the end, reading every cell suffices, without any history: this is our late question.
Its weakness: the rule needs a hierarchical timetable at each site. Their way out is a stack of layers in the third dimension, unchanging in time but *not* the same at every place (Section 6). **Mine:** each stream cell carries one more digit, a fact that says which gadget is due here and now. It is used once and leaves. The law is then uniform in space and time, and a wrong instruction is just a failed gadget.

## 3. Theorem (conditional)
**Premises.** (P1) Theorem 1.2 of 2412.19803 is right. (P2) Discrete time. Each contact fails with chance eta, independently of contents and observers; a failure is any shift, wrong reading, spoilt x or wrong instruction. (P3) Stream along the third dimension, at every site and tick: cells with x=0, p uniform, independent, unknown to all; the right instructions; an empty outlet. (P4) Spent cells stay closed without fault. (P5) Start: torus code pairs with all signs 0, X and P unknown.
**Conclusion.** One local, uniform, unchanging one-to-one law in three dimensions keeps the record, for eta below some constant, for a time exponential in L^b; and at most n of 2n digits become facts, for ever, against full diaries.
**Quoted:** threshold and life. **Ours:** transfer (REPORT-4), stream as reset and timetable, one-to-one form, limit (N6 Theorem J; needs P3 for p, P4, P5, but neither small eta nor instructions). **Checked by nobody:** the step from our contact faults (4 gates per check) to their gadget faults; it needs only that one fault stays within a bounded neighbourhood, which I expect with a worse constant.
**Limit, point by point.** A stream cell has one known digit; a turn or gate chosen by facts keeps all known digits pairing to zero. Instructions, signs and clocks are bare facts; knowing them gives nothing. Whoever can make a spent cell act again gains up to one digit per cell. Hence P4 is serious: if closing itself fails at a rate, the *proved* bound n+m wears out with time. All our reports share this gap. Outlet without observers would replace P4.

## 4. Beside the four-dimensional corner rule
| | plane + stream (this) | corner rule in four dimensions + outlet |
|---|---|---|
| Space needed | 3 | 5 with the outlet |
| Proof of long life | published, for a rule of this kind | only our numbers, L=3 to 5 |
| Rule | uniform; timetable in the stream | uniform; only the order of six directions |
| Start and supply | cool cells **and** a hierarchical pattern, exact in place and time for the whole life | cool cells without pattern |
| Size | their proof needs up to 34 levels of 3 per step: L about 10^16; their first numbers suggest 2 or 3 | works in tests at L=4 |

## Said plainly
- The fourth dimension can be exchanged for a prepared timetable. OI provides neither: not the pattern, not the coolness, not the block. "Without specially prepared supplies" is **not** reached; the corner rule comes nearer to that wish, but not in our space.
- A uniform rule in our space without a pattern in the supply would need 2601.20818 with facts and pairs kept apart. That is the open question worth asking next.
