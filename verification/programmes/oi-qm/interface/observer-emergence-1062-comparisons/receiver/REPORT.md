# A finite receiver can act once

**Independent comparison for #1062 · 29 December 2026 · WIP / UNVERIFIED**

See [the stream](../channel/REPORT.md) and [the receiver checks](README.md). Keep outside ongoing independent investigations.

## 1. A finite receiver can act once

**Seven slices are enough to store a bit, use it when the next bit arrives and write a permanent record that corrects a single error.** The record survives because the receiver disconnects. It cannot keep listening.

### What the device does

Send three bits b, c and d, in that order. A physical cube fires on the second message exactly when the first two bits are 0 then 1. The final record is a full cube exactly when the first bit is 0 and the next two differ. In every other case the receiver ends empty.

| Tick | Physical event |
| --- | --- |
| 3–6 | The first message enters and leaves a distinguishable internal state. |
| 7–8 | That state controls a firing and a vertex pulse on the second message. |
| 9 or 10 | The first deviation appears in the incoming line. |
| 14 | A blank entrance isolates the final record from all future messages. |
| 15 onward | An isolated single-site flip in the receiver heals in one update. |

### Two limits on a receiver that keeps listening

**Even without faults.** If the whole apparatus fits in 4 × 4 or 4 × 5, no finite termination can preserve the exact upstream wave indefinitely for every data sequence. The proof allows arbitrary length, initial memory and internal feedback.

**With faults at the entrance.** For a pristine 4 × 4 feed, even an arbitrarily wide receiver has vulnerable entrance sites. A single deletion at the right phase permanently cuts the feed within six updates. This holds even if temporary errors are acceptable during repair.

### What remains open

A wider fault-free termination, or a receiver that changes the approaching wave while preserving its decoded messages, could evade the first result. The second requires a particular clean interface and faults that can reach it. Neither result excludes redundant feeds or a different encoding.

Independent comparison  •  The receiver work was kept separate from the two concurrent programmes. The results combine written arguments and executable finite checks. No Lean certification or external verification is claimed.

## 2. How to build the receiver

Place a bit at each vertex of the cubic lattice. An elementary cube fires if either set of four alternating corners is occupied. Each vertex becomes the parity of its eight incident firings. All updates are simultaneous. A completely empty coordinate plane stays empty because both tetrahedra touch both faces along every axis.

### Prepare the incoming stream

At tick zero, put W(b) at x = −4 through −1, W(c) at −8 through −5, and so on to the left. In each slice, rows are y and columns are z. Physical bit 4y + z starts at the upper left. The hexadecimal values below specify all occupied vertices.

| Word | A | B | C | D |
|---|---|---|---|---|
| W(0) | CA53 | 33CC | 9669 | 6FF6 |
| W(1) | 35AC | CC33 | 9669 | 6FF6 |

Each adjacent word pair advances one slice toward positive x and inverts the data bit at every tick. Testing its six interior slices covers every local neighbourhood. Four updates advance one whole word with its original bit value.

### Terminate it with seven slices

`x = 0 … 6     CA53  33CC  9669  6FF6  CA53  33CC  9669`

These are one zero word and the first three slices of another. Leave everything else empty. The resulting transient at the open end supplies the interaction. No switches, clocks, interventions or extra update rules are needed after preparation.

The receiver has 112 available sites. It is finite even though the ideal supply extends indefinitely to the left. For the first 14 ticks, four incoming words suffice to determine the receiver and the last upstream slice by finite propagation speed.

## 3. The first bit changes a later firing

At tick 6 the first two receiver slices are identical across inputs. Slices 2 and 3 still distinguish the first bit. The second bit cannot yet have reached the receiver. At tick 7, slice 0 carries the new bit and slice 1 carries the old distinction.

| First b | Second c | Slice 0 at 7 | Slice 1 at 7 | Fires at 7 | Slice 0 at 8 |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | CC33 | FFFF | No | CA53 |
| 0 | 1 | 33CC | FFFF | Yes | 35AC |
| 1 | 0 | CC33 | CC33 | No | CC33 |
| 1 | 1 | 33CC | CC33 | No | 0660 |

The cube anchored at (0,0,2) fires in just the second row. Vertex (0,0,2) at tick 8 reports the same result. Replacing only slice 1 at tick 7 with the opposite first-bit state reverses the pulse when c = 1. The replacement is a diagnostic intervention. The device runs without it.

### What is retained after the third bit

| First b | Next pair cd | At tick 14, throughout the receiver |
| --- | --- | --- |
| 0 | 01 or 10 | One full cube at x, y, z each in {1, 2} |
| 0 | 00 or 11 | Empty |
| 1 | Any | Empty |

By tick 14 the entrance at x = 0 is blank. Nothing upstream can change the record again. The third bit affects the outcome through the disturbed line. This is a three-input response, with exact undisturbed reception established only through tick 8.

### How much repair is real

An occupied cube has two disjoint firing tetrahedra. Removing one site leaves one intact. An extra site outside the cube cannot complete another tetrahedron by itself. An isolated one in the empty state also dies. A single occupied entrance site cannot couple to either side, since each firing needs a diagonal there.

The direct check tests 16 input prefixes × 112 flips after settling. All 1,792 restore the receiver in one tick. During reception, the numbers of sites that restore the entire trajectory in one step for every input at ticks 0 through 8 are 42, 42, 42, 52, 48, 64, 64, 84 and 72. These counts include inactive sites.

## 4. A single fault can cut the clean feed

**Assume the stream is pristine for x &lt; 0 and the receiver would keep it so through the next update.** The receiver begins at x = 0 and can be arbitrarily large. At the phase when x = −1 is C, deleting one occupied receiver site can produce an empty plane across the feed within six updates.

### Why the fault cannot be hidden

Number the nine squares of a 4 × 4 slice by 3y + z. A cube fires across two slices if one has an occupied diagonal of that square and the other has the opposite diagonal. The four corners of each fired square toggle in both slices. This map from square masks to vertex changes is injective by peeling off squares in row order.

At C, the required interface fires at squares 0, 2, 4, 6 and 8. Each outer corner square requires a specific diagonal from the receiver. All eight noncorner perimeter sites are therefore occupied. Removing any one suppresses just its corner firing. No site outside the 4 × 4 core can compensate because C has no diagonal on any exterior square.

| Incoming bit | Delete any one of these (y,z) sites at x = 0 |
| --- | --- |
| 1 | (0,1)   (1,0)   (2,3)   (3,2) |
| 0 | (0,2)   (1,3)   (2,0)   (3,1) |

### Why even a later recovery attempt fails

For example, delete (0,1) when b = 1. One update later the last upstream slice is CC33 with the first square toggled, leaving CC00. This is a single full 2 × 2 square. From now on, every firing touching the slice must use that square. Its only possible next states are the same square or a permanent blank.

Grant the receiver complete freedom to keep the square alive. After the second update, x = −2 is D. The next two words determine the remaining short calculation. In every case x = −3 becomes blank by the sixth update, even with that square held alive. The check covers all eight listed deletions and every following bit pair.

`Example     CC33  XOR  0033  =  CC00`

A blank plane is permanent under this law. The conclusion survives temporary decoding errors and arbitrary activity on the receiver side. It requires no bypass on the upstream side, no direct rewriting of severed sites and a fault model that includes the physical entrance.

## 5. Exact matching forces transmission

Assume the entire system fits in a 4 × 4 tube, or in 4 × 5 with the stream flush to one side. For each slice after the first tick, use the mask of squares whose corners XOR to give the physical occupied vertices. Injectivity makes the mask unique. For the extra row use three more mask bits. Reflection or transposition gives the other placements.

`A = (273,84)    B = (68,257)    C = 495    D = 186    E = 341`

Let F(u,v) be the mask of fired cubes at an interface, using the expanded vertices. A middle slice v becomes F(u,v) XOR F(v,w). Start with the last pristine slice X at D. Call the next slices Y and Z. Matching X for another tick fixes the required interface g with Y.

| Phase | X | Required g | Y candidates, 4 × 4 | Y candidates, 4 × 5 |
| --- | --- | --- | --- | --- |
| 0 | D | D | 3 | 19 |
| 1 | C | E | 2 | 4 |
| 2 | B(b) | A(1−b) | 9 | 49 |
| 3 | A(1−b) | 0 | Test both branches | Test both branches |
| 4 | D | D | New frame | New frame |

### First use both possible incoming bits

At phase 2, Y = u and Z = v cannot yet depend on b. Put h = F(u,v). At phase 3, Y is p = h XOR 84 or q = h XOR 273. Z is z = h XOR F(v,w) for some common neighbour w. Keep both branches only if the phase 3 interfaces vanish and the phase 4 values F(p,z), F(q,z) both admit the required D interface.

Exhausting these necessary conditions leaves 9 distinct tuples (u,h,p,q,Y4(0),Y4(1)) in 4 × 4 and 50 in 4 × 5. In both, Y at phase 4 must be in {273,84}. The first frame requires no mask representation of the raw receiver at tick zero.

### Then use the preceding two updates

In every later frame start Y at either allowed value. Try every Z and every possible right contribution to Z at each update. Enforce g at phases 0 and 1. Join the resulting tuples to the preceding test on (u,h). Only two rows survive for either width, differing solely at Y0. Each forces the ordinary wave in Y from phase 1 onward.

`Y1 = D    Y2 = C    h = E    Y3 = B(1−b)    Y4 = A(b)`

## 6. No finite end can match forever

**Let L be the number of receiver slices, including any buffer.** Put the first blank exterior slice at x = L. The receiver may start in any state independent of the future data. For some input of at most 2L + 2 bits the upstream state must deviate from the ideal stream by tick 8L + 9.

### Propagate the local result down the receiver

If X and everything to its left match through tick T ≥ 9 for every input, then Y must match from tick 5 through the largest multiple of four at most T − 1. The first frame restricts the next start. Each subsequent frame forces Y at its phases 1 through 4. Checking phase 4 needs X one tick later.

Apply the same argument to the next slice starting at tick 5, when Y is D. In general, to force slice x = i use origin 5i and last matched slice i − 1. At phase 2 the nearest original site carrying the new bit lies at −4i − 3. It can just reach i − 1, but cannot reach i or anything farther right. This remains true four ticks later for the following bit, whose origin is four sites farther left. A known bit inversion merely relabels the two choices.

By induction, matching through 8n + 1 forces the nth new slice to be D at tick 5n. The base case needs nine ticks. For the step, the first new slice matches from 5 through 8n, leaving at least 8(n − 1) + 1 ticks relative to the new origin. Taking n = L + 1 forces a nonempty D where an empty plane must remain. This is impossible.

### Consequences and limits

The next bit beyond the stated prefix cannot reach x = −1 before tick 8L + 10. Thus a failing finite prefix exists for every initial receiver. For fair independent data, split time into epochs of 8L + 12 ticks. Each starts with a fresh independent prefix if the feed is still exact. Conditional failure probability is at least 2 to the power −(2L + 2) per epoch, so perpetual exact matching has probability zero.

Even with an infinite continuation, every fixed finite window eventually agrees with the wave if all inputs must pass exactly. Two different initial memories cannot remain distinguishable in that window. A transient response is possible, as the seven-slice device demonstrates. A first deviation alone does not imply loss of the decoded data.

### Next discriminating test

Test a 5 × 5 junction, with an explicit decoder and a repeatable physical output. Look for two distinct stored states that each survive both input values. Then inject errors at the junction and the first contact. A fixed buffer in the original tube only increases L. To tolerate faults at the clean contact itself, the design must change that contact, add redundancy or relax the fault model.
