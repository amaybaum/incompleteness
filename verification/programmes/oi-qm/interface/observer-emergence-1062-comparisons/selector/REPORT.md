# Physical selection after a damaged check

**Independent comparison for #1062 · 29 December 2026 · WIP / UNVERIFIED**

See [the path study](../paths/REPORT.md) and [replay instructions](README.md). Keep outside ongoing independent investigations.

## 1. A damaged input can lose its vote

**One fixed cube can act on the next bit from the healthy side.** A single flipped site in either incoming check slice is enough to change which message controls the cube. The same local rule performs the check and the action.

### The decisive case is disagreement

Send 0 from the left and 1 from the right. With clean checks the central cube stops firing. Flip any one of the 16 sites in the left check and it keeps firing. Flip a site in the right check instead and it stops. Reversing the messages exchanges the two roles.

| Initial check condition | 00 | 01 | 10 | 11 | Meaning at tick 3 |
| --- | --- | --- | --- | --- | --- |
| Both clean | 0 | 0 | 0 | 1 | Both must say 1 |
| Left damaged | 0 | 1 | 0 | 1 | Right decides |
| Right damaged | 0 | 0 | 1 | 1 | Left decides |

Columns give left and right message bits in that order. An output of 1 means the central cube fires in the update from tick 3 to tick 4. It fires during ticks 0 through 2 in every tested case. The physical action is to continue firing or to stop.

### Three versions separate the claims

| Version | How the messages arrive | What remains |
| --- | --- | --- |
| Original word W | Present at the start | Correct decision at tick 3 |
| Tagged word | Present at the start | Decision and path status by tick 5 |
| Timed input | Supplied after the check | Decision and path status by tick 4 |

Each version passes all 132 histories, covering four ordered message pairs and 33 check conditions. Two implementations agree on the full evolution. The timed version isolates the physical effect of the stored check.

### Scope

This is a prepared, one-use device. It detects a specified kind of damage. It does not diagnose every broken path, reconstruct the route or process an indefinite stream. The rule is a research model. No claim about the selection of a fundamental law follows.

## 2. Two inputs meet at a fixed cube

On a binary cubic lattice, a unit cube fires if all four vertices of either alternating tetrahedron are occupied. Each site takes the parity of the incident firing cubes. A blank plane stays blank because each tetrahedron needs two sites on either face. This makes the finite calculation exact on a blank infinite exterior.

### Prepared state for the tagged version, with messages 0 and 1

`FD9F BBE5 9669 6FF6 1FF8 8FF1 6FF6 9669 6666 DDDD`

Each transverse slice has rows y and columns z from 0 to 3. Bit 4y + z denotes occupancy. Slice positions run from x = −4 to 5. The right arm reverses the slice order and the rows within each slice. The receiver occupies x = −1 through 2.

| Local masks, outside inward | Message 0 | Message 1 |
| --- | --- | --- |
| Original A, B | CA53, 33CC | 35AC, CC33 |
| Tagged A, B | FD9F, BBE5 | DDDD, 6666 |
| Check C, collar D, center M | 9669, 6FF6, 1FF8 | 9669, 6FF6, 1FF8 |

### How damage reaches the receiver

Write F(U,V) for the parity mask contributed to each face by the cubes between two slices. After one tick the left collar becomes F(C,D) XOR F(D,M). Its clean value is F99F XOR 3A5C = C3C3. A single toggle in C always produces one of eight other values. Neither message can yet affect this collar.

The cube with minimum corner (0,1,1) spans x = 0 and 1. Its two possible pairs of occupied diagonals have masks 0420 and 0240 in either order. Direct iteration gives the following action for at most one check fault.

`fire(3) = (left damaged OR a) AND (right damaged OR b)`

Here a and b are the left and right bits. This equation describes the outcome. No Boolean controller is added to the lattice. In a preloaded version, damage can also change the neighboring data slice. The next test isolates the collar.

## 3. A message supplied after diagnosis

Start each arm with the four local slices 0000, 9669, 6FF6, 1FF8. Allow one check toggle and advance the whole world once. At tick 1 replace the two outer slices on each side with a new pair. The message supplier gets no fault information.

| Message | Outer slice | Inner slice | Healthy pair at tick 4 |
| --- | --- | --- | --- |
| 0 | FEBF | 16F8 | 00CC, 00CC |
| 1 | FCF9 | 3666 | 0660, 0660 |

The overwrite removes every fault-dependent difference except the affected collar. Restore just that collar to its clean mask and the clean decision returns. Transfer its damaged value to a clean run with the same messages and the healthy side decides. This reverses the action in all 32 cases where the two decisions differ.

### Fixed states for left 0 and right 1

Clean checks. The center is empty and both outer records survive.

Left check damaged. The left record disappears and the center stays active. In order from x = −3 to 4, the clean fixed state is `00CC 00CC 0000 0000 0000 0000 0660 0660`. With the left check damaged it becomes `0000 0000 0000 0660 0660 0000 0660 0660`.

The eight final patterns are fixed by tick 4. Each damaged arm leaves two empty slices. Each healthy arm leaves its own message pair. The center contains two 0660 slices for 1 and two blank slices for 0. This records the decision and the separate path conditions.

### Why the distinction matters

Only this version allows the message to be chosen after the check. It needs a scheduled external write. The other two versions evolve autonomously from their prepared initial state. The late fixed records should not be mistaken for the earlier cause of the decision.

## 4. What survives a single disturbance?

### The two autonomous versions

With identical input bits, flip any one site outside the four receiver slices at tick 0, 1, 2 or 3. The tick-3 action is still correct. This guarantee covers a single disturbance in an otherwise clean trial. It does not guarantee that the final record identifies every disturbance.

For each version, the replay checks both bits, four times, six outer slices and 16 sites per slice, giving 768 cases. The decision cone at tick 0 extends from x = −3 to 4 and shrinks by one slice at each end per tick. A single occupied site on an otherwise blank exterior plane cannot enable a cube. These facts cover the rest of the infinite exterior.

### The tagged version remembers which check failed

For the original 132 check trials, the tagged device reaches 16 distinct fixed states. Of these trials, 55 settle at tick 3, 73 at tick 4 and four at tick 5. The cube keeps its tick-3 answer. Site (−3,1,1) is occupied exactly when the left check was clean. Its mirror (4,2,1) gives the right status. Residual patterns vary with the disturbance.

### After settling, flip one site and advance once

| Version | Fixed states | Exact whole-state returns | Action changed |
| --- | --- | --- | --- |
| Tagged | 16 | 2,504 of 2,560 | 28 |
| Timed input | 8 | 1,024 of 1,024 | 0 |

Each distinct fixed state is weighted once. The check covers every site in its original box. A single exterior toggle dies without effect. In the timed device a single site error is therefore erased in one step anywhere on the blank-background lattice. This property applies after settling.

### A stable memory can also block reuse

In every timed final state, x = −1 and x = 2 are completely blank. These permanent planes isolate the output. No new message confined to the outer arms can cross them under this rule. Restoring a fixed state after a perturbation is different from restoring a working route.

**Next test.** Require a second independently chosen pair to reverse the first decision through the same receiver, without rewriting its interior or supplying a fault flag. A successful design must avoid sealing the center before that second action.

## 5. Where this geometry fails

Keep the original W inputs, the collar D, the two opposed arms, the output cube and decision time fixed. Allow any two central masks, including asymmetric ones. Require the correct answer on clean 00 and 11, plus selection of the other input on every one-site C fault for all four message pairs. Clean disagreement is unconstrained in this search.

| Search stage | Count |
| --- | --- |
| Raw ordered mask pairs | 4,294,967,296 |
| Distinct pairs of diagonal signatures | 108,243,216 |
| Signature pairs passing clean equal inputs | 540,964 |
| Signature pairs also passing all check faults | 498 |
| Corresponding raw pairs | 21,218 |

### Sharp bound for initial receiver faults

Score a receiver position if toggling it alone preserves both 00 and 11 at tick 3. At most 24 of 32 collar positions and 16 of 32 central positions pass. Both bounds are achieved together by the masks on Section 2. Thus the optimum is **40 of 64**. This counts positions and gives no probability without a fault distribution.

The witness fails on 11 at local collar bits 2, 7, 8, 13 and central bits 1, 2, 3, 6, 9, 12, 13, 14 on each arm. The indices use the local frame before reflection. No impossibility is inferred for a larger receiver, another encoding or a later decision.

### Why the enumeration is complete

A mask affects a neighboring slice only through the occupied diagonals of its nine 2 × 2 squares. The 18 indicators have 10,404 attainable values. Identical signatures give identical first updates for any fixed neighbors, even after C or D damage. For M damage, the code expands each surviving class and retests every member after each toggle. The untouched side still needs just one representative. Left and right scores can therefore be maximized separately within a class pair.

### Reproduction and evidence

Run sh replay.sh in this directory. The Python tests compare a mask update with a coordinate-based cube implementation. The C++17 search enumerates the stated family. These are exact finite checks with written reductions, conducted within one investigation. No Lean certification or independent replication is claimed.
