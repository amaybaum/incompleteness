# X1: opponent of B and C

## 1. Answer
Both counterexamples to COPY-1 stand. They meet its hypothesis exactly. "Amount only, never type" does not stand as worded.
On Z^3 the two slots c (newer) and p (older) of a cell lie in two parity worlds that never meet. Known capital is conserved in each world separately and cannot be exchanged. So a question that depends on both p and c costs a copy in **both** worlds: the parity p xor c (1 bit) needs 1 bit in each world, as much as the complete state.
New counterexample: a four-cell device in exactly known quiet surroundings copies a, copies b and copies their parity, each at some tick, but never the pair (a,b), for ever. This is a limit by type with no shortage. It is wiring: a five-cell device copies the pair. Both devices renew themselves, so sustained observation does not force the limit.
No unavoidable, quantum-like limit was found.

## 2. Claims and verdicts
| Claim | Verdict | Exact wording or reason |
|---|---|---|
| C Half.lean, B HalfKnown.lean, B one tick, B six cells: counterexamples to COPY-1's limit in the rounded rule | **holds** | At most one known slot per site off S. No condition on S. True for every filling, so also for independent uniform noise. Parts disjoint, same tick (older and newer slot of tick 2, or of tick m+2 in B). f=p, g=c have bracket 1. Checks of B and C rerun: green |
| Is the bracket meaningful in the rounded rule? | only at tick 0 | Hypothesis and conclusion of COPY-1 speak of f, g and the known slots at tick 0, so the comparison is fair. Pulled-back pointers are not linear; "commuting pointers" has no meaning there |
| B: "half-knowledge alone does not limit copying" | **narrow** | "It does not limit two copies of (p,c) for a suitable choice of the known slots." Few choices work: row of six, 4 of 1024 laws for S at the third cell, none for S at the first two (N5) |
| B: "COPY-1's limit needs a symmetric additive back action" | **narrow** | COPY-1's proof uses linearity and a symmetric coupling. The rounded rule contains an exactly additive sector (N4) where the limit returns for parts made of whole diagonals |
| B 12: "the price depends on H(f), not on the kind of function" | **false on Z^3** | The bound is right but only necessary. See N2 for the price per world |
| B 11 and corollary (one world random) | **holds**, stronger | The proof needs only that every filling is possible. So any noise with full support, however weak, forbids every EXACT copy. Exact copying means events of probability zero are excluded; with weak noise only approximate statements make sense |
| B 9 snapshot law, ticks 1 and 2 | **holds** | proof rechecked by hand |
| B 10, 14, C's search counts | not rechecked | - |
| C `Info.budget`, `budget_card`, `second_copy`, `Budget.errors` | **hold** | An inequality, valid for every question U, one tick, injective step, all parts counted |
| C: "limits how much, never which question is copied" | **narrow** | True of the inequality. False of devices (N1) and incomplete on Z^3 (N2) |
| C: "E V <= d < E N: can go on reading any chosen f but not copy the complete state" | **narrow** | Granted any permutation. On Z^3 it fails for f = parity, which costs as much as the complete state |
| C `one_budget` | **holds** | Needs exact return of the memory to one fixed state in every round, the same step each round, exact holders. It says nothing about approximate repair |
| C R4 `any_function` | **holds** abstractly | On Z^3 no single raw slot ever equals p xor c: a slot value depends on one world only (known, #2117 round 9) |
| C R7 (uniform world) | **holds**, not robust | A quiet half-space beside a random one stays quiet for ever, and a reader works there for ever (N6) |

## 3. New results
**N1. A limit by type without shortage.** [Lean] Types.lean `solves`, `never_both`, `a_copied`, `b_copied`, `parity_copied`; second program (raw 3-D, sparse, no boundary) agrees.
Rounded rule, q=2, whole Z^3, everything exactly known except two bits. Cells 0,1,2,3 on a line. a = newer slot of cell 0, b = older slot of cell 3. Older slot of cell 1 = newer slot of cell 2 = 1. All else 0.
- a is copied at tick 1 (cell 0 | cell 1, which holds not a). b is copied at tick 10 (cell 3 | cell 2, which holds not b). a xor b is copied at tick 6 ({0,3} | {1,2}, by decoder, not raw).
- (a,b) is never determined by two disjoint sets of cells, at any tick, with any decoders.
- The device returns exactly every 12 ticks. Nothing leaves the four cells.
- Five cells 0..4 with three middle bits 1 also return after 12 ticks, and copy the pair (first at tick 1). [finite]
- Same type limit in rows of 4 to 9 and boxes 3x2, 3x3; none in 2x2 and 2x2x2 (all laws with known/unknown slots; for rows 8, 9, 2x2x2 and 3x3 only fully known apparatus; full period). Row of six: 28 laws with the limit, 98 that copy the pair. [finite]
- Weakest point: the limit belongs to a chosen preparation. The source is two cells. Other apparatus removes it.

**N2. Price per world.** [Lean] `splits`, `parity_gives_all`, `both_or_one`; [proof] for the capital.
Suppose the two worlds are prepared independently, every combination being possible. If a part determines f(p,c), then its slots of c's world alone determine the whole function f(c,.), and its slots of p's world determine f(.,p). Proof: fix the other world.
- q=2: every question about one cell is either about c alone, about p alone, or copying it copies the complete state in the same two parts at the same tick.
- Price: m copies of f need known capital >= (m-1)H(f(c,.)) in c's world and >= (m-1)H(f(.,p)) in p's world. (C's `second_copy`, used in each world.) Capital of one world is conserved and is of no use in the other.
- Exhaustive test, rows of 4 and 5, all known/unknown slots, both rules, full period: "parity without the complete state" occurs in 0 laws. [finite]

**N3. What COPY-1's limit is on Z^3.** [proof] In one world an even cell contributes only c and an odd cell only p (or the reverse). Each term f_p g_c - f_c g_p of the bracket is then 0. So within one world everything commutes, and COPY-1 forbids nothing there. Its limit always relates two worlds that never meet. "One known slot per cell" ties their preparations. No dynamics on Z^3 of this form (new value = function of the neighbours, minus the old value; any q) can enforce such a tie: independent worlds stay independent, and correlation between them is constant.
- c, p **and** parity each copyable but never the pair (one-cell source) therefore needs an apparatus already correlated between the two worlds. Such laws exist: 20 and 200 (rounded, rows of 4 and 5), 328 and 7076 (additive). [finite] One was checked again in raw 3-D: cells S, (p=c, value unknown), (1,1), (0,0).
- Weakest point: Z^3 is bipartite. On graphs with odd cycles the worlds merge and this argument fails.

**N4. An additive sector inside the rounded rule.** [proof, checked in 3-D] Older and newer slices: all 1 for z>=1, all 0 for z<=-1, anything in the plane z=0. The two half-spaces never change (sums there are 5, 6 or 0, 1). A plane cell toggles iff 1, 2 or 3 of its four plane neighbours are 1. If the plane depends only on u=x+y, then Y(t+1,u) = Y(t,u-1)+Y(t,u+1)+Y(t-1,u) mod 2, exactly and for ever. COPY-1 then applies to whole diagonals. But each bit is present all along its diagonal, so ordinary parts copy everything. It is a limit only for readers that are themselves constant along diagonals.

**N5. Is half-known apparatus sustained?** [finite runs] In c's world: noise in x<=-2, B's rail in x>=1. In p's world: noise everywhere. After waits of 0, 40 and 200 ticks the rail was intact and carried c without error for 20 ticks (24 runs). The rail can therefore stand beside unlimited noise. How it is made is still open. Choice of slot: row of six, exactly one known slot per cell, independent worlds, full period: S at cell 0, 1, 2 gives 0, 0, 4 of 1024 laws that copy the complete state. (C found 2, looking at 40 ticks only.)

**N6. Reader and noise.** The row S,P,A,E (#2142) in a quiet box of half side 4, 7, 10, 13 inside a random sea first fails at about tick 12, 18, 24, 34. [numerical, 10 runs each] It cannot fail before the noise arrives, one cell per tick. Beside a random slab at distance 3 or 4: no failure in 1200 ticks (6 runs each); the reason is confinement [Lean, B `quiet_half_space`].

**N7. Unknown global flips.** [proof] F(6-m)=F(m), so flipping all slots of one class (parity of the site, parity of the tick) is a symmetry, four in all. If the apparatus is known only up to such flips, a part without a slot of c's own class cannot determine c: the flipped worlds give it the same view. So a pointer for c must sit on the sublattice of S, or a reference cell must be read with it. This limits the place of a pointer, not the type of question.

## 4. Owner's priority: strongest honest statement
- Conditions for sustained observation do not by themselves limit copying by type: a renewing device with the limit and one without it both exist (N1).
- They act on each world separately. If only c's world has known matter and p's world is uniformly random, then c can be copied without limit, while p and every question that depends on p can never be copied, at any tick, whatever the capital in c's world. This law keeps itself exactly for ever (B 11). But no single raw pointer in c's world ever depends on p. This is a hidden, unrelated half of the state, not a readable state protected from copying.
- From dynamics: two separate currencies, confinement, wiring limits of closed devices. From preparation: which slots are known, noise in one world, correlation between worlds.

## 5. Corrected wording, ready to use
"Known capital bounds the number of copies. On Z^3 it is conserved separately in the two parity worlds, so copying a question that involves both slots of a cell must be paid in both. The bound is necessary, not sufficient: exactly known closed devices of the rounded rule copy each of two bits and their parity but never both bits. Other devices copy both, so no unavoidable limit follows. COPY-1's limit is correct for the additive rule; on Z^3 it expresses a tie between the preparations of two worlds that never interact, and the rounded rule breaks it even when that tie is granted."

## 6. Limits and next step
Searches: closed rows and small boxes in quiet surroundings, exact copies, q=2. Next: a two-cell source inside ONE world and all known apparatus up to a given size and renewal time. Is there a size-independent reason why some pair cannot be copied? If not, type limits are wiring only.

Files: Types.lean (core Lean 4.37.1), check.py (7 s), dev.py, world.cpp, cell2.cpp, explore.py (N4, N5), patch.cpp (N6).
