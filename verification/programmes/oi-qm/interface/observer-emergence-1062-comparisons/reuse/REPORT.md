# Reuse of the physical receiver

**Independent comparison for #1062 · 29 December 2026 · WIP / UNVERIFIED**

Read [the one-use selector](../selector/REPORT.md) for the original protocol. The [replay instructions](README.md) and [expected results](check.txt) accompany the tests. This study uses a comparison rule and makes no change to the premises of OI.

## 1. Can the same receiver act twice?

**Yes, with a change to the incoming signal.** The original protocol loses the ability to respond to the healthy path after one decision. With new inputs, the same four slices and the same output cube can process any sequence of duplicated bits. Rejection of a damaged path during repeated operation remains open.

### The test that distinguishes reuse from memory

Choose the second bit only after the first action. Require all four sequences, including 0 followed by 1. Keep the output in the same place, use the same update rule throughout and forbid any external write to the four receiver slices. For the main positive test, protect one additional channel slice on each side as well.

| Protocol | Outcome | What the source supplies |
| --- | --- | --- |
| Original selector | One decision only | Original checks and either message timing |
| Two passive relays | Any number of bits | Matching five-tick drives on both sides |
| Four-slice packets | Any number of bits | A fresh pair of packets every four ticks |
| One-site change | Any number of bits | One data site per side and a fixed schedule |

### A reversal on the same physical cube

Each row shows the output cube after each of the five steps of each cycle. The bold fourth entry is the decision. Both cycles return the same six protected slices to the same physical state.

| Messages | First cycle | Second cycle |
| --- | --- | --- |
| 0 then 1 | 1 1 1 **0** 1 | 1 1 1 **1** 1 |
| 1 then 0 | 1 1 1 **1** 1 | 1 1 1 **0** 1 |

The action is the actual firing that contributes to the next update. The receiver makes no durable copy of the answer in its restored state. A clock tells an outside observer when to examine the cube. No observer, fault flag or voting rule is embedded in the new protocols.

**Important distinction.** Independence is across message times. At a given time the two sources must transmit the same bit. When they disagree, the six-slice construction can lose the channel entirely.

## 2. Why the original selector stops

A unit cube fires when all four sites on either alternating tetrahedron are occupied. Each vertex takes the parity of all incident firings. A completely blank plane therefore stays blank. Every tetrahedron touching that plane needs two occupied sites on it.

### All 396 original histories

The original receiver occupies x = −1, 0, 1, 2. The output cube has minimum corner (0,1,1). Each of the three protocols admits four ordered input pairs and 33 check conditions, including no damage. At tick 3 the following split is identical for all three. In these tests, only the two sources may be rewritten. A decision at tick t refers to firing in the update from t to t + 1.

| Action | Trials per protocol | What happens immediately |
| --- | --- | --- |
| 0 | 67 | A central plane at x = 0 or 1 is blank forever. |
| 1 | 65 | Every healthy arm has a blank entrance at −1 or 2. |

After a 1, vary the next message on a healthy side while keeping the other side fixed. The blank entrance makes any effect on the cube impossible. After a 0 no later message on either side can make it fire. This already rules out the requested service with the original protocol.

### Changing the later encoding cannot rescue a zero

Keep the check 9669 on each side, with at most one initial site flip in total. At every later tick allow arbitrary, even coordinated, writes to the two adjacent exterior 4 × 4 masks. This includes every possible history produced by ordinary channels with that cross section.

Each internal slice is the XOR of the contributions from its two faces. The next two central slices therefore depend only on the current four receiver slices. Starting at tick 1, list every distinct state that can be reached before the first blank central plane. Try all possible exterior face contributions and close the list under those updates. The [Python traversal](check.py) and the [C++ traversal](closure.cpp) stop exploring a branch once either central plane is blank. Such a state can never fire again. Counts exclude those pruned states and include the distinct initial states.

| Case | Initial states | Reached | Silent | Silent, then firing |
| --- | --- | --- | --- | --- |
| Original checks | 17 | 53,226 | 29,856 | 0 |
| Mirrored variant | 9 | 10,048 | 5,862 | 0 |

In the first row every silent state creates a permanent central cut by the next update. The second row allows the same one-site change on both checks and requires all subsequent inputs to be mirrored. Silence remains irreversible there too. These calculations assume no writes into the receiver and no lateral inputs.

## 3. Two channel slices stay in service

All masks are hexadecimal. Bit 4y + z indexes a site on a 4 × 4 cross section. The right arm reverses x and y. The receiver always starts as 6FF6 1FF8 8FF1 6FF6. Place B66B at x = −2 and its reflection at 3. The change from 9669 is two sites per arm, bits 1 and 13. The initial right-arm slice is the row reversal of the left mask. Apply the same convention to every drive mask. All exterior sites beyond the supplied input boxes are blank.

Apply 2184 and then 4812 at x = −3, with their reflections at 4, advancing once per mask. The four receiver slices and the two additional relay slices reach the ready state below. No external write touches those six slices through any message cycle.

### Ready state, left to right

`CC33 35AC 33CC CC33 CA53 33CC`

| Message | Step 1 | Step 2 | Step 3 | Step 4 | Step 5 |
| --- | --- | --- | --- | --- | --- |
| 0 | 4A52 | C421 | 8640 | 6DF6 | 4E61 |
| 1 | 4812 | 4812 | 4812 | 4812 | 4812 |

Supply each mask just before the corresponding step, using both exterior sources. At the end of step 4 the output equals the chosen bit. A 1 holds the ready state throughout. A 0 produces the state below, then returns to ready on step 5.

`CC33 33CC 6996 6996 CC33 33CC`

### Why any sequence works

Each input returns the same 96 sites to the identical state. Induction gives a response every five ticks for any sequence, chosen one bit at a time. No protected slice ever becomes blank. Holding the relays fixed at their ready values suppresses the 0 response. This confirms that the relays carry the effect.

Two changed sites per arm are minimal for this mirrored check-and-drive setup by the second row in Section 2. The count concerns the initial check only. Later masks also change. The apparatus resets internally while the external sources still supply timing and replace their own masks.

## 4. One launch per message is enough

The five-tick protocol uses a continuous external drive. A separate solution lets the source place a whole packet outside the same four receiver slices and then withdraw for four steps. Only the receiver must return exactly in this experiment.

### A common startup that absorbs check errors

At x = −2 and its mirror, supply D00B and then 0420, stepping once after each write. Allow either initial D00B mask to suffer zero or one site toggle independently. All 17 × 17 starts reach the identical four-slice state after two steps.

`35AC   35AC   CA53   CA53`

For the relay protocol, continue with 125A, 2184 and B6FB. On the sixth step supply AC35 at −2 and 4812 at −3, mirrored on the right. This reaches the same six-slice ready state as in Section 3. The relay slices are written during this longer startup and remain untouched by the source during the messages.

### Four-slice packet protocol

From the common two-step state, drive the adjacent ports for six more ticks with 5A48, 0420, 0521, 025A, 1200, 5250. The receiver reaches 5353 0CF3 3FC0 3535. Load the chosen packet at x = −5 through −2 in the order below, and its reflection at 3 through 6.

| Bit | −5 | −4 | −3 | −2 | Decision at step 3 |
| --- | --- | --- | --- | --- | --- |
| 0 | 69D2 | B677 | F669 | 6BF7 | Silent |
| 1 | 0160 | 4396 | A7EF | 6FB5 | Firing |

Advance four times with a blank exterior and no further writes. The decision is made at step 3. At step 4 the receiver has returned exactly. All four two-message sequences pass. The next launch replaces any residue in the eight packet slices. A self-renewing source has yet to be demonstrated.

### A single data site on each arm

Alternatively, from the common two-step state apply 125A, 0124, 0001. For each bit, supply 0A02 for 0 or 0A42 for 1, then 6FF6, E5A7, 9669, A4B1. The only difference is bit 6 of the first mask on each arm. The cube answers at step 4 and the core resets at step 5. This version uses the adjacent ports throughout.

## 5. What is still missing

### A conflicting pair can destroy the channel

In the relay protocol, supply the 0 sequence on one side and the 1 sequence on the other. The cube fires at the nominal decision time. One step later a central plane is empty. Both orders of disagreement cause a permanent cut. There is no reliable choice of the healthy side.

| Left | Right | Action at step 4 | State after step 5 |
| --- | --- | --- | --- |
| 0 | 0 | 0 | Exact return |
| 0 | 1 | 1 | Permanent cut |
| 1 | 0 | 1 | Permanent cut |
| 1 | 1 | 1 | Exact return |

Only 10 of the 32 single-site flips of the short B66B startup pass the two clean message tests with exact return. The longer startup in Section 4 erases header errors before messages begin. Erasing those differences also leaves no memory of which side was hit. The packet and single-site versions both fail exact return on disagreement. In the packet and single-site variants, either disagreement gives 0 at the decision time. The tests require correct decisions and exact return together.

### Evidence and scope

The baseline and all positive constructions were checked both with slice arithmetic and by explicitly enumerating the two classes of vertices in each unit cube. The negative result uses two state explorations. C++ tries all 65,536 exterior masks for each distinct entrance slice. Python constructs only the possible unions of witnessing diagonals.

To see why the shorter enumeration suffices, choose one occupied diagonal on the source side of each firing square that witnesses the firing. Keep their union and erase the other sites. All previous firings still occur. Deleting sites cannot create a new firing. Thus the same set of face contributions is covered.

The two implementations agree. The checks are internal to this investigation, with no Lean certification or external replication. No conclusion depends on a solver timeout or on the absence of a result in a bounded search. Run **sh replay.sh** from this directory to reproduce the counts and the constructions.

### The next discriminating test

Give the two arms different messages after a marked fault. Require the same cube to follow the intact arm on two independently chosen cycles and restore a working channel after both. A source may supply a message and a clock, but must receive no fault information or instructions to switch paths.
