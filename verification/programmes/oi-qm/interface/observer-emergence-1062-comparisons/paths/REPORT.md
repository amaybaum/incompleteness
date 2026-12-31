# Independent paths and a moving recorder

**Independent comparison for #1062 · 29 December 2026 · WIP / UNVERIFIED**

See [the original stream](../channel/REPORT.md), [the junction](../junction/REPORT.md) and [replay instructions](README.md). Keep outside ongoing independent investigations.

## 1. A retreating edge can write a record

**The open end of a prepared 4 × 4 stream can record an arbitrary binary sequence.** Every nine ticks it leaves a permanent bit and moves seven slices toward the source. The damage to the approaching wave is part of the writing process.

### How many separate paths are needed?

| Information available | Sufficient paths | Guarantee with one physical site flip |
| --- | --- | --- |
| Live, through stream | 2 | Every original bit at a fixed four-slice window |
| Live, open end | 2 | Every payload bit using a moving window |
| Completed slots only | 3 | Every recorded bit by majority of three |

For the stated code and fault model, two completed copies can be indistinguishable for different messages. The two-path live decoder has more information. It can reject a path as soon as the signal stops being a valid word. Neither arrangement repairs a severed route.

### What is physical and what is supplied

The same local rule propagates the incoming bits, changes the wave at its end, and leaves occupied or empty memory cells. The inputs are prepared in advance. The duplicated inputs, sampling schedule, comparison of paths and the rejection flag are supplied. The calculation does not exhibit an embedded observer that implements those operations.

**A fixed receiver still faces a limit.** At an open end of the original stream, the first blank plane retreats at least 7/9 of a slice per tick in the long run, whatever sequence is sent. The new encoding attains that bound. A fixed terminal eventually loses contact. A moving reader can keep up.

### Scope and decision

The construction tolerates the upstream changes produced by this termination, plus a single physical fault under the stated redundancy. Arbitrary persistent distortion, independent repair of a broken path, and sustained recording in a fixed finite volume remain open.

Written arguments and finite replay checks. No Lean certification is claimed.

## 2. One local rule, two isolated paths

A bit occupies each vertex of the cubic lattice. A unit cube fires if either set of four alternating corners is fully occupied. A vertex becomes the parity of the eight incident firings. There are no later injections, boundary controls or reset operations.

### The alphabet

Index a transverse site by 4y + z, beginning in the upper left. Each hexadecimal value specifies 16 physical bits. The four slices of each word appear in increasing x order. A filled square denotes a one.

| Word | A | B | C | D |
| --- | --- | --- | --- | --- |
| W(0) | CA53 | 33CC | 9669 | 6FF6 |
| W(1) | 35AC | CC33 | 9669 | 6FF6 |

All four adjacent word pairs give the same identity on their six interior slices. Each tick translates the train one site to the right and complements the word labels. With r = x − t, the word boundaries stay fixed. Updating slice r in this coordinate requires the old slices r, r + 1 and r + 2.

### Physical independence

For two paths take y = 0 to 3 and 5 to 8, with z = 0 to 3. The plane y = 4 is empty. For three paths add y = 10 to 13, leaving y = 9 empty. The cross sections are 9 × 4 and 14 × 4. No minimal-width claim is made for these arrangements.

Every firing tetrahedron crossing a separating plane requires two occupied vertices on it. A lone flip in the plane cannot create any such firing and dies in one step. Each lane evolves exactly as if the others were absent, even for unrelated data. Equal data provide redundancy. Distinct data provide independent transmission.

One fault means one instantaneous toggle anywhere at any one tick, before that tick’s readout and update. A common preparation error, a defective reader and multiple faults across lanes are outside the guarantee.

## 3. Why a second path is enough

**Single-flip property.** At any later time, every aligned four-slice word of a damaged through stream is either exactly its undamaged value or outside the alphabet. No valid opposite word appears. The alignment and time parity are known.

### Reduce an infinite future to finitely many checks

Use moving coordinates r = x − t, starting the clock at the fault. Relabel the words for this origin. Put the damaged word at r = 12 through 15 inside seven arbitrary words. After t ticks the changed interval is contained in [12 − 2t, 15]. For t through 5 the computed interval [0, 27 − 2t] covers every potentially changed full word.

Check all 128 contexts and 64 flips at every one of these ticks. Of 8,192 cases, 2,304 heal. Every other case has a completely blank slice by tick 5. Each such plane stays blank in physical space, so it splits the remainder into independent pieces.

| Part | Finite continuation check |
| --- | --- |
| Left of first blank | 137 states, 274 edges, at most 9 residual slices |
| Right of last blank | 56 nonempty states, at most 6 residual slices |
| Between blanks | 53 distinct fragments, each at most 4 slices long |

**Left.** Remove complete correct words from the far left. Store the residual and the reference words it intersects. Prepend either earlier word, update twice with a blank right edge, and check the aligned words after each tick. Four added slices cover the full backward reach. Split at new blanks and trim again. The closed set also includes every phase of a clean open end.

**Right.** Positions r ≥ 16 remain pristine because the update uses only r and larger indices. Keep the suffix after the last blank through 15. Prepend the old blank, append either intact word’s first two slices and update once. Extend the reference one position to the left and complement it. Check complete words, split and repeat. An empty suffix stays empty since A and B produce no firing between them.

All detached fragments are checked at every offset until stationary. No word crossing a blank can be valid. Closure under all transitions proves the result indefinitely. For a fixed live window sample every four ticks. Use either valid copy. A lone through path can be severed upstream, so one cannot guarantee continued reception of arbitrary fresh bits.

## 4. Write a bit in nine ticks

Place the first blank at x = 0. Send four words per bit. The strings below list labels **nearest the blank first**. Within each word the physical order is still A, B, C, D. To prepare a message, place its packets successively farther left in transmission order.

| Payload | Use | All equivalent choices in this test | Seven-slice record |
| --- | --- | --- | --- |
| 0 | 0110 | 0110, 0111, 1000, 1001 | Empty |
| 1 | 0001 | 0001, 0010, 1101, 1110 | One full cube |

### The exact reset

At tick 9 the first unoccupied separator is x = −7. In the seven positions −7 through −1, a one is a full cube at x = −5, −4 and y,z = 1,2. A zero leaves the slot empty. Every earlier position is the correctly translated, complemented continuation of the unconsumed train.

`0      0000  0000  0000  0000  0000  0000  0000`

`1      0000  0000  0660  0660  0000  0000  0000`

To verify the reset, prepend one arbitrary word to each four-word packet. The 20 known slices and blank exterior determine −11 through −1 after nine ticks. The leftmost four values must be that prepended word complemented. Positions left of −11 cannot have felt the blank at all. The check covers both possible earlier words.

All admitted packets and their complements have the same respective outputs. Therefore the nine-tick reset applies again without intervention. The blank separator protects earlier slots. At tick 9n, n arbitrary bits have been written, the first blank is at −7n and the still active feed is an exact wave. Eight-bit replays cover all 256 message strings.

### What was tolerated

The feed differs from the uninterrupted wave during each packet. For 0110 the counts of changed slices in the calculated region at ticks 1 through 9 are 1, 2, 3, 4, 5, 6, 7, 7, 7. For 0001 they are 1, 2, 3, 4, 5, 5, 6, 7, 7. Requiring a perfect wave at every tick would miss both cases.

One payload bit consumes 16 prepared slices and leaves seven record slices. Preparation, clock synchronization and sufficient fresh space are resources.

## 5. The retreat speed is sharp

**For any sequence of W words ending at a blank plane, the source-connected end retreats at least 7/9 of a slice per tick asymptotically.** No choice of labels in this alphabet can sustain an indefinitely connected fixed endpoint under that termination.

### A bound on all possible histories

Use the left transition graph from Section 3. Let X(t) be the position of the leftmost blank slice. The train is unbounded toward negative x and the original blank is at zero. Let D(t) = −X(t). A blank is permanent, so D cannot decrease. An edge represents two ticks.

Suppose a state has m residual slices before the blank. Prepending a word and updating twice leaves m + 2 calculated slices. If the first blank is at index j in this array, or j = m + 2 when it lies just outside, the actual retreat is d = m + 2 − j. Removing earlier correct words changes the representation but does not move the blank.

Assign each state s an integer h(s), initially zero. Repeatedly lower h(u) to the smaller of its present value and h(s) + 9d − 14 for each edge from s to u. The checker verifies the following inequality directly on all 274 edges. The final range of h has width 43.

`9d ≥ 14 + h(u) − h(s)`

Summing along m edges cancels every interior value of h. Hence 9D(2m) ≥ 14m − 43. Monotonicity gives the corresponding all-tick bound.

`D(t) ≥ (7t − 50) / 9`

For the encoded packets D(9n) = 7n. The limiting constant is attained. The finite offset 50 is a sufficient allowance. The proof makes no claim that it is optimal.

### What a fixed site can do

Once a permanent blank passes a fixed observation region, no future distinction from the remaining source can reach that region. A fixed site may still hold a persistent answer. A fixed finite apparatus and an indefinitely growing memory trail are different physical resources.

This result concerns the W alphabet at a blank termination. More general finite endpoints, different wave alphabets, new geometries and autonomous renewal are outside this speed bound.

## 6. Watch the word before it is consumed

Use two isolated lanes with identical preparations. Keep a permanent rejection flag for each lane. At each tick read one full word on each trusted lane. Reject the lane on its first invalid word. On a valid reading, remove the known time parity. An intact lane is always available under one fault.

### A bounded moving window

At tick t = 9n + s, with 0 ≤ s ≤ 8, inspect original word index i = 4n + ceil(s/2), counting from zero at the blank. Its first physical slice is x = t − 4(i + 1). Add −7n to the positions below.

| Phase s | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Word i − 4n | 0 | 1 | 1 | 2 | 2 | 3 | 3 | 4 | 4 |
| Start x + 7n | −4 | −7 | −6 | −9 | −8 | −11 | −10 | −13 | −12 |

All four slices fit inside six consecutive slices starting at −7n − 6 − min(s,7). That window moves at most one site per tick. The healthy sample’s right edge plus s is strictly left of −7n, outside the cone of the reset boundary. The second word, read at s = 1, has original label 1 minus the payload for our chosen encoding.

### Why the damaged lane cannot mislead the reader

Compare the open lane with an infinite through wave extending its preparation. In moving coordinates the inspected word either stays put or moves one block left. While the lane passes, maintain agreement with the comparison wave strictly to the left and on the inspected word. The latter and everything to its right in the comparison wave are pristine.

Initially the claim holds. Copy a fault strictly to the left into the comparison wave. A fault on an otherwise valid inspected word invalidates it immediately. Ignore faults farther right in the comparison. Updating the strict left side needs at most the first two inspected slices, so agreement there persists. If the inspection moves left, the new word agrees and Section 3 excludes a false valid value. Everything farther right in the comparison remains pristine.

If the inspection stays put, its first two new slices are forced by the four old ones. They distinguish the two labels. Any valid new word must therefore be right. A single flip cannot convert its forced first two slices into the opposite pair. This closes the induction.

The two-packet census covers 31,680 single-lane fault histories. It rejects 16,936 by tick 17. No accepted observation is wrong. The clock, flags and comparisons are ideal readout operations.

## 7. Two finished copies can disagree

Suppose a reader sees only the completed slots at each nine-tick deadline. Give it every site in those slots, exact timing and both lane identities. Coordinates in the table are local to each lane. Even this reader cannot always recover the second bit from two lanes under one fault.

### A collision at the second deadline

| Actual data | Fault in one lane, before update | Lane A reads | Lane B reads |
| --- | --- | --- | --- |
| 00 | Lane B, tick 3, (−19, 0, 3), erase | 00 | 01 |
| 01 | Lane A, tick 0, (−26, 0, 1), add | 00 | 01 |

In both histories the first slot is empty in each lane at tick 9. At tick 18 both first slots are still empty. The second slot is empty in A and contains exactly the full cube in B. The equality covers the complete slots, including their blanks. The replay tests both possibilities for the preceding guard word.

**Three isolated copies suffice.** With one fault anywhere, at least two lanes write the exact slot at every deadline. Compare the occupied-cube indicators by majority, or take a majority at each site. This guarantee also tolerates arbitrary failure confined to one lane if its separating planes remain intact. The vote is a decoding operation.

### What repairs itself

Once a slot has formed, deleting one occupied vertex leaves the other alternating tetrahedron intact. One extra vertex outside a full cube cannot complete a different tetrahedron by itself. In an empty slot one occupied vertex dies. The surrounding blanks prevent the source or adjacent records from changing that argument. The two slot states pass all 224 single-site checks. This does not restore a failed input route.

### Best next test

Place a physical selector in contact with two lanes. Require the first malformed word to leave a persistent local rejection mark, the other lane to keep writing, and the selector to act on the next payload without an external vote. Test whether the new contact creates a common failure point. The autonomous selection step is still missing.
