# SEC, first report (N26). Q3, R2, R6. No authority of the owner; no second participant has checked this yet
Labels: **[Lean]** kernel-checked, **[exact]** exact computation on the endless lattice, **[proof]** on paper, **[search]** no hit in the stated family, no proof files.

## Q3. Main finding: for K = {0,2} a full store exists. **Candidate gem**
**Statement [exact; two simulators of mine that share no code, both written after the design search].** Rule: endless cubic lattice, two values, checkerboard halves in turn, an updated cell flips iff 0 or 2 of its six neighbours are 1. There is a medium at rest and a store of **three cells**, (1,0,0), (0,1,0), (0,0,1), with contents 111 and 000, such that
1. *Rest:* with either content no cell of the world ever flips. The contents differ in these three cells and nowhere else, at any tick.
2. *Repair:* after a flip of any of the three, in either content, at a tick when it is about to be read, the store is right again from tick 2 on. (In a resting world a flip at the other tick is the same case one tick later.)
3. *Leaving:* the damage is then exactly two pulses of two cells, running straight away one cell per tick for ever. The medium is constant along the pulse lines, so one shift settles all later times.
4. *Value inside:* nothing outside the store differs between the contents. So the exchange test can't fail.

The same for **K = {4,6}** (exchange 0 and 1). All four conditions of the N25 plan are met, for another counting rule, with one flip at a time.

**The medium.** All cells are 1 except: the lines (x,0,1), (x,1,0), (x,2,1) for x <= -1; (0,y,1), (2,y,1), (1,y,0) for y <= -1; (0,1,z), (1,0,z), (2,1,z) for z <= -1; and the seven cells (1,1,1), (0,1,2), (1,0,2), (0,2,1), (1,2,0), (2,0,1), (2,1,0).
**Why it works.** Each pair of store cells has a common neighbour, a *detector* ((1,1,0), (1,0,1), (0,1,1)), which reacts if exactly one of the two is wrong. A wrong cell sets off both of its detectors, a right one only one. A store cell flips back only if two detectors changed. Each detector then gets rid of its own change along a line of 1s that leads away. It is a three-cell majority store. Its waste leaves.

**More, all [exact] unless marked**
- *Many stores.* Copies shifted by (6,6,6): 3 stores, all 8 contents rest, all 72 flips repaired. For any number [proof sketch]: the lines of different copies always keep apart.
- *Repeated flips.* Second flip 1 to 8 ticks after the first, all 144 cases right. One random store flip every 2 ticks for 80 ticks: 60 of 60 runs right and clean; every tick: 34 of 60. Two flips at the same tick give the other content, as they must.
- *Limits.* Medium cells aren't repaired: of 680 single flips in the cube -3..3 around the store, 655 leave something changed near it for good, 1 leaves the value wrong. After one medium flip, a store flip 20 ticks later is still repaired in 1,884 of 2,040 cases; 41 of 340 cells are harmful. **So this isn't a memory under faults everywhere.** Pulses arriving from elsewhere weren't tested.
- A second design with 4 store cells in a square also passes (simp_5_sq_out.json).

## Q3. Which K? Classification so far
| K | Result | Basis |
|---|---|---|
| empty, {0..6} | no repair: every flip stays for ever as one wrong cell | proof |
| {1,3,5}, {0,2,4,6} | two contents with a finite difference can't both return, any T | proof (a) |
| {0..k}, {k..6}, 12 rules | impossible in resting media | proof (b) |
| {2,3,4} | impossible in resting media | N25 proof; my 3x3x3 box check agrees |
| **{0,2}, {4,6}** | **possible, in a resting medium** | exact |
| the other 109 | open | search |

(a) The difference obeys D(t+1) = D(t-1) + sum of the six neighbours, mod 2. Return after T ticks (T even; else double it) needs a nonzero finite solution of (M^T - 1)v = 0. But det(M^T - 1) = trace M^T is a polynomial of degree T with leading coefficient 1 in the sum of the six shifts, so not 0.
(b) At rest all neighbour counts lie outside K. If F ("K contains n") only rises with n, only a 0 turning to 1 can set off a neighbour; the content that has a 1 at that cell keeps the flip for ever. If F falls: exchange 0 and 1.

**Two theorems for all 128 rules (assumptions exposed)**
1. **Exit lemma [Lean, `ExitLemma.lean`: `confined`, `no_repair`; any graph, any two-valued reversible law, counting or not, also time-dependent].** U = cells in which A and B ever differ. If every cell outside U has at most one neighbour in U, and A and B differ in that neighbour whenever it is read, then no change made inside U ever leaves U, and *no change at all is ever repaired*. So **boxes, slabs and unbroken columns with a constant difference are excluded for every law**, not just for {2,3,4}. A store needs an outside cell with two store neighbours (a detector), or a difference that comes and goes. The N25 middle has them: its value cells are every second cell of a column. *Conditions that matter:* two values per cell, reading of neighbours only.
2. **Gap lemma [proof].** Let g(K) be the length of the shortest inner block of 0..6 on which F is constant (inner: it touches neither 0 nor 6). A cell outside U that reacts to the same store cell in *both* contents touches at least 1 + g(K) differing cells. *Proof:* with i, j ones among its other neighbours in A and B, F must jump in opposite directions between i,i+1 and j,j+1, so |i-j| >= g. This is N25's top-end lemma ("three beside") for all K. g = 3 for {2,3,4}; g = 1 for {0,2}: two store cells are enough. Counts: g = 1: 86 rules, 2: 16, 3: 6, 4: 4, 5: 2, never: 14 (monotone and constant). **So {2,3,4} is among the 12 worst non-monotone rules; the difficulty of N25 is partly the choice of rule.**

**Symmetries.** K and 6-K always equivalent (72 classes). If K = 6-K, then K and its complement are equivalent, with 0 and 1 exchanged in the rhythm 0,0,1,1 (T a multiple of 4). So a resting medium of {0,1,5,6} is a medium of {2,3,4} in which every cell always flips. Useful for searches.

| Assumption of the N25 results | Verdict |
|---|---|
| rule is {2,3,4}, for "resting media can't" | **needed**: false for {0,2} |
| rule is {2,3,4}, for "damage at the top needs three beside" | not needed in the form g(K); the number 3 is special |
| rule is {2,3,4}, for the endless middle | unknown |
| nothing arrives from outside; one flip at a time | needed (named in the report) |
| difference is constant in time | **hidden** in many arguments; the exit lemma needs it |

**Without success [search]**
- The same detector idea in resting media, 10 layouts, period 2 far away, 62 classes (all but the monotone and constant ones and {1,3,5}, {0,2,4,6}): only {0,2}. With period 4, 3 layouts, 33 classes with pulse lines or near them: none.
- {0,1,5,6} at rest (= {2,3,4} always flipping), medium with the full symmetry of the cube: store within +-1 (up to 14 ticks) or +-2 (8 ticks): none. The store within +-1 with 8 ticks: none for all 62 classes.
- Resting crystals 4x4x2, store in 2x2x3, damage confined to the 2x2 tube, 6 ticks: none for all classes, {0,2} included. So these "none" say little: the store that exists isn't of that shape.
- Several larger runs without answer. T = 4 for general K was not reached.
- Hint for {2,3,4}: the purely local question "a wrong store cell is flipped back two ticks later and no other cell of its half is" has a solution (one half of a 3x3x3 box, 14 cells), whatever the medium. So nothing local forbids fast repair there. Whether a medium exists is open.

**Is it a gem?** By the plan's test yes: new fact, not a restatement, and it shows that the N25 obstacles depend on the rule. It changes sentences in the release text: "the question is what this simple rule allows" and the critic's made-to-measure law can be replaced by a plain counting rule. It doesn't solve the {2,3,4} question, isn't a memory under general faults, and says nothing about the physics. The idea (majority plus waste removal) is well known in kind; no literature check was made. **Please have it checked by someone else before use:** many.py and verify.py are both mine.

## R2. `exactly_two`: the four rows
| Assumption | Verdict |
|---|---|
| row X1, X2, P1 or P2, each singly | needed. Controlled-NOT followed by a fixed turn of one qubit breaks just that row (e.g. X2 -> X1Y2) and stays quantum, so no negative chance. **Already in the note, 4.4 (c)** |
| total row (`c0`) | needed as normalisation: rule + "total counted twice" keeps all chances >= 0 [proof: it adds an even pair]. Named in the note ("apart from 1 -> 1") |
| unlimited fresh cells, both orders, one matrix, bystanders, certain Y | all named in 4.1, 4.4 and 4.6; I found nothing hidden |

The Lean premise is weaker than B2 (only pairs of answers); the note says so. **Confirmed, not a gem.**

## R6. "If every answer reads at most K questions, at most 12K^2+3 halves"
| Point | Verdict |
|---|---|
| which questions are read depends on the start, on earlier readings, on the plan | covered: R(k, y) may be any function |
| the order of asking | covered as long as K holds; `R` is fixed per start, and it may differ from plan to plan |
| **"reads" counts every question the answer depends on, also through other answers or a passed-on record** | **hidden and needed.** Counterexample [proof]: halves are asked one after another and pass on two bits, the number of x-questions so far mod 4. The last answer alone makes every sum right, for any number of halves. Each half looks up two bits; but the last answer depends on all n questions, so K = n |
| same start and same notes for all plans, whatever is asked | hidden: used in `one`, `three` (same signs c). The choice of questions must not be linked to the start |
| certain sums in every run | needed for this form; an error version wasn't tried |
| K the same for all answers, all plans | **not needed [Lean, `Mean.lean`, edited copy of Adaptive.lean]:** n^2 <= 12 * (sum of K_k^2) + 3n, with K_k only for the n+1 plans "nobody asked for x" and "one half asked for x". So the *mean square* must grow; one all-knowing answer among n is allowed, as the counterexample shows |

(With signs c per half the two passed bits are n known digits for the last half, or one more passed bit for their sum.)
**Wording proposal:** "If every answer depends on at most K of the questions, directly or through anything passed on, ..." **View:** useful precision and a small strengthening; not a gem by itself, since the N22 notes already bound K by the ticks passed.

## Files and cost
q3.py, open1.py, line.py, relax.py, design.py, design2.py (finds the store), design4.py, simp.py, verify.py, many.py, after.py, fast.py, sym.py, ExitLemma.lean, Mean.lean. About 609 of 700 processor seconds.
