# Four by four is enough

**Independent comparison for #1062 · 29 December 2026 · WIP / UNVERIFIED**

This is a separate geometric comparison law. See [replay instructions](README.md) and [the earlier three-by-three argument](THREE.md). The proof uses exact finite checks and a written reduction. Keep outside ongoing independent investigations.

## 1. Four by four is enough

**A straight channel with 16 sites per slice carries one fresh bit every four ticks.** Under the same microscopic law, no smaller rectangular cross-section can sustain a positive rate. The distinction holds even if we choose the entire starting pattern.

### What moves through the channel

Place a bit at every vertex of a cubic lattice. A cube fires if either tetrahedron of four alternate corners is fully occupied. Each vertex takes the parity of its eight incident firings. All updates happen together. Space outside the straight tube starts empty and stays empty. There are no wall rules or later inputs.

| Tube width | Result at any fixed finite receiver |
| --- | --- |
| 1 or 2 sites thick | Every site eventually becomes constant. |
| 3 × 4 | Every record eventually repeats with period dividing 12 or 8. |
| 3 × 5 | The same obstruction holds for all starting patterns. |
| 4 × 4 | A prepared stream delivers arbitrary binary messages indefinitely. |

A 3 × 4 tube supports a moving pattern that repeats every eight ticks. Its motion can look like transport, yet it cannot carry a continuing sequence of independent choices. The 4 × 4 construction allows every possible sequence.

### Why the minimum is exact

Order the side lengths from small to large. A rectangle with fewer than 16 sites either has a side of at most two, or fits inside 3 × 5. Padding a smaller tube with zeros preserves its dynamics. Each firing tetrahedron touches both extremes of every coordinate, so activity cannot spread into an empty exterior plane.

With just two layers, the first update makes them identical. Every later firing requires a complete occupied square in the common layer. A zero cannot become a one. With one layer, no cube fires.

### The physical limitation

The construction needs a structured supply extending along the tube. A single site flip can permanently sever it. The result removes the need for infinite transverse width in our earlier flow example. The separate problems of forming the supply and building a working detector remain open.

Scope • Axis-aligned rectangular tubes and this specific rule only. The minimum counts sites across the available rectangle. Other shapes, active surroundings and different laws are outside the claim.

## 2. A moving alphabet of two blocks

Each message bit selects four consecutive slices along x. Within each slice, y increases down the page and z increases to the right. The last two slices are identical for both symbols.

| Input | A | B | C | D |
|---|---|---|---|---|
| 0 | CA53 | 33CC | 9669 | 6FF6 |
| 1 | 35AC | CC33 | 9669 | 6FF6 |

Hex values give the 16 physical bits. Bit 4y + z is the vertex at (y,z), with bit zero at (y,z) = (0,0). Only the data slices A and B change between symbols.

### The identity that proves transport

Write W(b) for the four slices encoding b. In one tick each block advances one slice in the positive x direction and changes to the other symbol. After four ticks a message has advanced exactly one block and has its original value.

`W(b) at x = 4j   →   W(1−b) at x = 4j + 1`

To verify this for every message, take each of the four adjacent pairs W(a)W(b). Update their eight slices and examine positions 1 through 6, numbered from zero. Their complete neighbourhoods lie inside the pair. The result is W(1−a) followed by the first two slices of W(1−b). These checks cover every position. Induction gives the identity for all later times.

### A fixed site receives new data

Take independent fair bits b(j) at blocks starting at x = 4j. At times 4k−1 and 4k, for k ≥ 1, the vertex (0,0,0) reads 1−b(−k). The first occurrence comes from slice B. Earlier visits from that block contain only C and D, independent of the bit. Even the complete earlier history of slice x = 0 gives no information about it.

The achieved rate may or may not be optimal. The speed is maximal because a single update sees at most one step along x.

## 3. One flip can cut the line

In every possible data context, **18 of the 64** single-site flips in a block heal exactly in one tick. The other **46** create a permanent barrier within four ticks. Damage location matters even when the message is unknown.

### Where the channel is vulnerable

Healed positions per slice out of sixteen are A 6, B 8, C 0, D 4. The identities of the vulnerable sites can depend on the surrounding bits.

### An exact finite test

A transverse slice without an occupied diagonal in any elementary square cannot participate in a firing. Both adjacent interfaces go silent. The slice becomes empty at the next tick and stays empty. No later signal can cross it.

For each possible flip, inspect the damaged region through tick four. The endpoints lie at most four slices from the flip. Their initial dependencies extend at most eight slices away. Five consecutive blocks cover this entire calculation for a flip in the middle block. All 32 choices were tested, for 2,048 cases in total.

| Slice | Healed at 1 | First cut at 2 | At 3 | At 4 |
| --- | --- | --- | --- | --- |
| A | 192 | 64 | 160 | 96 |
| B | 256 | 0 | 192 | 64 |
| C | 0 | 256 | 256 | 0 |
| D | 128 | 0 | 224 | 160 |
| Total | 576 | 320 | 768 | 384 |

### A finite train has a useful interior

An initial segment matching the infinite train from −T to T reproduces the central slice through tick T by locality. The end behaves differently. End a train of zero symbols immediately after D in blank space. Four ticks later its last four slice masks are 16, 0, 0, 16 in the notation in section 4. Two blank slices have appeared. This example does not exclude a purpose-built termination.

One flip is an intervention on a valid stream. The counts do not model continuous noise or establish a lifetime for a randomly damaged channel.

## 4. From infinite tubes to finite graphs

The negative result must include spatially irregular messages of unlimited length. The calculation restricts the transitions of a short window without imposing repetition along the channel.

### Encode each slice after the first tick

For a 3 × w slice, use one bit per elementary square. Number these faces by (w−1)y + z. A mask m represents the vertex pattern D(m) obtained by toggling all four corners of each selected square. The encoding is injective. The first row of vertices determines the first row of face bits from left to right, and removing its contribution gives the second row in the same way.

Between neighbouring slices a and b, let F(a,b) mark each square with one occupied diagonal in D(a) and the opposite diagonal in D(b), in either orientation. These are the firing cubes. A slice receives the toggles from both sides. For three consecutive masks a, b, c the updated middle mask is

`b′ = F(a,b) XOR F(b,c)`

Every raw initial state takes this form after one update. There are 64 possible masks for 3 × 4, and 256 for 3 × 5. The numbers on this page are square masks, distinct from the vertex words in section 2.

### Retain necessary transitions

**1. Start with one slice.** Allow arbitrary neighbouring masks on both sides. Draw a directed edge from the present mask to each possible next mask. Remove edges that cannot lie on a directed cycle. At any fixed location a trajectory can cross between strongly connected components only finitely many times.

**2. Enlarge the window.** Form pairs using both allowed individual transitions, the actual shared interface and possible outside masks from surviving states. Join overlapping pairs to form triples and impose the middle update. Join overlapping triples to form four-slice windows. Both middle updates then hold.

**3. Enforce neighbouring windows.** For each size from two to four, remove edges outside cycles. Also remove a transition if no surviving neighbour on either required side agrees at both times on the overlap and supplies the required exterior interface. Repeat to stability before enlarging.

Every deletion is necessary for eventual behaviour at a fixed location. At each finite pass only finitely many neighbours enter the argument. Their earlier conditions hold together after some time. The surviving graph may include extra transitions, which makes the obstruction conservative.

In the 3 × 5 case the largest candidate graph, for three consecutive slices, begins with 5,043,517 edges. After repeated pruning, 51,097 remain. The four-slice graph is assembled from these survivors. The replay prints the counts at every pass.

## 5. Why no fresh stream survives

Within each surviving four-slice component, test all paths of length 12. A component is regular if every such path returns its two middle masks to their initial values. The finite calculation gives just two kinds of exceptions.

| Tube | States | Regular components | Eight-cycles | Band exceptions |
| --- | --- | --- | --- | --- |
| 3 × 4 | 14,827 | 7,563 | 2 | 4 |
| 3 × 5 | 174,877 | 90,063 | 4 | 6 |

### First exception • A moving eight-cycle

Every window in this class follows a deterministic eight-cycle. Each coordinate changes at some phase under a four-tick shift, so neither adjacent four-slice window can be regular. Their middle coordinates would otherwise repeat after 12 ticks. The eight-cycle masks are also disjoint from every exceptional band alphabet. Thus both neighbours are eight-cycles as well. Repeating this argument gives eventual period eight on every fixed finite region. No common settling time for the whole tube is needed.

### Second exception • A three-column band

Each remaining exceptional component has 20 states. All its masks occupy the same three-column band. In local 3 × 3 numbering the allowed masks are 6, 9, 7, 11, 13, 14. Give 6 and 9 the same label 0 and leave the other labels unchanged. Band alphabets for different positions do not overlap. Within one band, F is the XOR of adjacent labels in local face coordinates.

At a fixed slice, either one of the two windows in which it is central is regular, or both are exceptional bands. In the second case they cover five consecutive slices in the same band. Let g change a local mask to its label. It is undefined outside those six masks. For labels u, v, w at positions i−2, i, i+2, the intermediate labels at i−1 and i+1 are g(u XOR v) and g(v XOR w).

`g( g(u XOR v) XOR g(v XOR w) ) = v`

Of the 125 triples, only 12 make all three evaluations defined. They are permutations of (0,7,14) or (0,11,13), and the identity holds in each. Thus the central label repeats after two ticks. All required neighbour labels now repeat after 12 ticks, including those obtained from regular windows. The physical mask follows by XOR of the two interface masks. This recovers even the distinction between 6 and 9.

Consequently every fixed finite window eventually repeats with a period dividing 12 or 8. A receiver of least period 24 is excluded.

## 6. What the result establishes

### Why long transients cannot carry a positive rate

One can also bound the number of receiver histories, allowing the starting pattern to depend on the requested duration. For each fixed position there is a uniform bound on how often a deleted edge can occur in a valid trajectory, counted over all deleted edges at that step of pruning.

Initially the graph covers every transition. When a bounded number of violations has occurred, split the path at those violations. Each remaining piece crosses between components at most the number of components minus one times. A failed neighbour test requires a violation in the preceding graph at an adjacent position. A failed overlap test similarly requires a violation in a shorter window. Finite induction gives a finite bound, without a bound on the last violation time.

Use the four-slice windows meeting a receiver and enough neighbours to recover its labels and masks. Between violations, the windows stay in fixed components. Regular windows repeat centrally after 12 steps. Eight-cycles repeat after eight. Two band exceptions force the two-step label identity. Using the common multiple 24 avoids any need to propagate a decision along the whole tube on a short interval. Allow a fixed number of endpoint ticks for reconstruction.

Each record is therefore specified by a bounded number of change times and bounded data per piece. The number of length-T records grows at most polynomially in T for any fixed receiver. Its information rate is zero.

### How to check the sharp examples

For 3 × 4 use the mask numbering in section 4. Repeat the word (12, 33, 30, 51, 33, 12, 51, 30) along x. One tick shifts its appearance by three positions and it returns after eight ticks. This apparent motion transmits no choice at speed three. In blank space the finite word (12, 30, 51, 33, 0, 1, 11, 19, 10, 25, 26, 16) has least period 12.

The 3 × 5 result closes the remaining area gap below 4 × 4. A 3 × 6 channel has more area and lies outside this proof. A wider tube with both sides at least four can always carry the 4 × 4 example by padding it with zeros.

### What remains open

The infinite stream has deliberately correlated surroundings. With independent random site values of fixed density below one, every finite-width tube almost surely has permanent empty cuts on either side of a fixed receiver. A natural next test is whether a finite structure can absorb a stream, retain a previous bit and act on subsequent data without severing the incoming channel.

**Verification.** The companion source directory includes the graph calculations, an alternate 3 × 4 enumeration, direct vertex checks and damage tests. All replayed from a fresh extraction. The infinite-line arguments are written proofs. No Lean certification or external review. Neither ongoing programme was consulted.
