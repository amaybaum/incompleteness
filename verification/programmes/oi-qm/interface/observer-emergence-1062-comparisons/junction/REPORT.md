# A five by five junction

**Independent comparison for #1062 · 29 December 2026 · WIP / UNVERIFIED**

See [the stream](../channel/REPORT.md) and [the junction checks](README.md). Keep outside ongoing independent investigations.

## 1. Two messages get through

**A 5 × 5 junction can expose two successive bits at once, with enough redundancy to correct three wrong site readings.** It can also leave a permanent record that repairs a physical error. Both working examples eventually lose contact with the source.

### What the extra space buys

| Test | Result under the tetrahedral law |
| --- | --- |
| Two successive bits | At tick 7, disjoint groups of 12 and 8 sites give the answers. |
| Decoder limit | Three arbitrary wrong readings are correctable. Four can tie. |
| Physical retention | A separate six-slice device writes one of two full cubes. |
| Repair after settling | Every single receiver-site flip heals in one tick. |
| Repair during reception | Eight specific deletions each erase the entire second message. |
| Exact reusable termination | Impossible at every finite length in a 5 × 5 footprint. |

The physical state carries the answers. The majority decoder is an explicit way to read that state. No external controller participates in the evolution. These tests do not demonstrate that an embedded apparatus computes the majority or that two independent feeds exist.

### The important distinction

At the instant of reading, the answers have many copies. Earlier, they depend on a common contact that can be lost before the copies exist. Once a blank plane forms, even a decoder that sees the entire receiver history and knows which site failed cannot recover a message that never crossed.

### Where the impossibility ends

The general proof assumes the upstream wave remains exact for every message. A receiver that allows changes to propagate arbitrarily far upstream while continuing to decode is outside that proof. The negative result for alternative four-slice codes has an additional shared-final-slice assumption.

Independent comparison • The 5 × 5 investigation was conducted separately from Codex and Claude’s ongoing investigations. This supplement follows the receiver comparison on draft PR #2098. The checks support written arguments and are not Lean certificates.

## 2. Two working initial states

Each site of the cubic lattice carries a bit. An elementary cube fires when either tetrahedron of alternating corners is fully occupied. A vertex becomes the parity of the incident firings. Both tetrahedra need a diagonal on each bounding face. An empty coordinate plane therefore stays empty.

### Prepare the data and the junction

Use 5 × 5 transverse slices, with coordinates y and z from 0 to 4. The incoming 4 × 4 wave sits in the upper left. Everything outside the apparatus and feed is blank. Put W(b) at x = −4 to −1, W(c) at −8 to −5, W(d) immediately to its left, and so on. The device starts at x = 0, with no subsequent controls.

| Frame or device | Consecutive square masks in hexadecimal, left to right |
| --- | --- |
| W(0) | 0421   0104   0757   0272 |
| W(1) | 0124   0401   0757   0272 |
| Two-bit device | 8421   0104   0757   0272   0421   7904   07D7 |
| Two-cube device | 0421   0104   8657   E8DC   6427   0058 |

To expand a mask, toggle all four corners of each marked square. Square (y,z) uses bit 4y + z. Physical sites use bit 5y + z. This map is injective by peeling off squares in row order. After one update every slice has this representation, even if the starting receiver has arbitrary raw sites.

### A record with two disjoint places to look

At tick 7 the six-slice device is blank except for one cube. The two possible cube locations are disjoint. Coordinates below give the lower corner. The remaining seven vertices are the other corners of the unit cube.

| First bit | Occupied cube | Independent readout of each region |
| --- | --- | --- |
| 0 | (2, 3, 3) | First region full, second empty |
| 1 | (1, 2, 1) | First region empty, second full |

Invert the eight bits of the first region and retain the eight in the second. Each region independently votes for b. Pooling all 16 votes tolerates seven wrong readings. Once the entrance is blank, a single erased corner leaves the other tetrahedron intact. One extra vertex cannot activate an adjacent cube. All 600 checks of settled flips pass across four two-bit prefixes and 150 sites.

## 3. Read both messages at tick 7

The seven-slice device first distinguishes b at tick 3. Four updates later, the physical pattern at x = 0 carries c while x = 1 to 3 retain b. The first upstream discrepancy occurs at tick 7 or 8. These readings therefore test the device even when the approaching wave starts to change.

### Complete nonempty part of the receiver at tick 7

Values are physical masks in hexadecimal. Each of slices 4 through 6 is empty.

| b | c | x = 0 | x = 1 | x = 2 | x = 3 |
|---|---|---|---|---|---|
| 0 | 0 | 18D8C | 018C0 | 00000 | 00000 |
| 0 | 1 | 63063 | 018C0 | 00000 | 00000 |
| 1 | 0 | 18D8C | 00000 | 018C0 | 018C0 |
| 1 | 1 | 018C0 | 00000 | 018C0 | 018C0 |

**First bit, 12 votes.** Take the four sites marked by physical mask 018C0 in each of slices 1, 2 and 3. Invert the four votes in slice 1. Keep the others unchanged. Use strict majority.

**Second bit, 8 votes.** XOR slice 0 with physical mask 18D8C, then keep only the eight sites selected by 1954C. Use strict majority. Both decoders report an erasure on a tie.

Any three wrong readings leave both majorities intact. The closest complete states differ in eight places, for inputs 10 and 11. Flipping half of the differing sites makes an observation equally consistent with either. No decoder can guarantee four-error correction.

Clearing the outside row and column of the prepared receiver changes the final state for 12 of 16 input prefixes. The extra sites affect the evolution even though all the tick-7 votes are inside the 4 × 4 core.

## 4. When the decoder cannot help

At tick 14 the seven-slice junction has an empty plane at x = −1. If b = 1, a full cube remains at x = 2,3 with transverse masks 018C0. If b = 0 and c differs from d, it occupies x = 0,1 instead. Otherwise nothing remains. All 2,800 settled-state single flips restore the receiver in one update over 16 input prefixes.

### Physical errors before the record settles

Flip one site before the named update. Count a site only if the indicated test succeeds for every input. The 175 possible sites include blanks. The history column grants the decoder the fault location and time and the complete receiver history through tick 7. It asks if the four histories are distinct.

| Tick | Votes at 7 | History at 7 | Exact at 14 | Votes and exact |
| --- | --- | --- | --- | --- |
| 0 | 108 | 124 | 98 | 98 |
| 1 | 113 | 139 | 98 | 98 |
| 2 | 127 | 139 | 113 | 113 |
| 3 | 129 | 157 | 127 | 127 |
| 4 | 155 | 171 | 149 | 147 |
| 5 | 151 | 175 | 139 | 139 |
| 6 | 171 | 175 | 153 | 153 |
| 7 | 175 | 175 | 151 | 151 |

At tick 7 all 175 flips leave the two immediate answers readable. Only 151 guarantee the correct isolated physical state at tick 14. At tick 5 a history-aware decoder with the stated side information could distinguish all four inputs for every fault location. The fixed majority decoder succeeds at 151 locations.

### Eight permanent failures

At tick 1, delete the occupied site in either slice 0 or 1 at any of (0,2), (1,3), (2,0) or (3,1). Every one of these eight choices makes x = −1 entirely blank by tick 5. The second bit cannot reach the receiver before tick 7. For fixed b the two histories for c = 0 and c = 1 coincide forever.

This example defeats every decoder confined to this receiver, even if the fault is announced. It is a result about this particular apparatus. The proof on the next two pages treats arbitrary finite devices but asks for exact feeding.

## 5. What a clean feed forces

**Suppose every input keeps the incoming stream exact.** The receiver can start with any physical state independent of future bits. Let X denote the last protected slice. Y, Z and V are the first three slices to its right. F(u,v) marks squares with opposite occupied diagonals in the two expanded slices. Each middle mask becomes F(left,middle) XOR F(middle,right).

`A = (421,124)   B = (104,401)   C = 757   D = 272   E = 525`

All masks on this page are hexadecimal. At the four successive phases of a frame, the value of X and its neighbour to the left determine the interface g needed to produce the next correct X.

| Phase | X | Required g | First component stored with Z |
| --- | --- | --- | --- |
| 0 | D | D | Y |
| 1 | C | E | Y |
| 2 | B(b) | A(1−b) | Y common to both incoming bits |
| 3 | A(1−b) | 0 | h with Y = h XOR A(1−b) |

At phase 2 the first bit-dependent site has just reached X. Therefore h = F(Y,Z) is common to both possibilities. At phase 3 the two Y values differ, but Z and V still agree. At any step allow every k = F(Z,V) for any V. With f = F(Y,Z), advance to Y′ = g XOR f and Z′ = f XOR k. Use the same k for both branches at phase 3.

### Prune pairs that cannot occur

There are 65,536 masks per slice. The four phase tests on the first component leave 497, 112, 625 and 6,400 masks respectively. Require both phase-3 branches to admit the next phase 0, leaving 3,923 candidate phase-3 pairs. Apply backward and forward passes, retaining necessary successors and predecessors.

| After pass | Phase 0 | Phase 1 | Phase 2 | Phase 3 |
| --- | --- | --- | --- | --- |
| 1 | 695 | 301 | 94 | 616 |
| 2 | 435 | 212 | 87 | 315 |
| 3 | 422 | 210 | 83 | 311 |
| 4 | 422 | 210 | 83 | 309 |

At this point Y is in A at phase 0 and equals D at phase 1. At phase 2 either Y = C and h = E, or Y differs from C and h = 777. Both possibilities must be examined.

## 6. A finite end must disturb the wave

### The third slice excludes the extra pattern

Start with h = 777 at phase 3. Track V as well as Y and Z. For a current k = F(Z,V), allow V′ = k XOR l for every subset l of squares where V has any occupied diagonal. This overestimates the possible contribution from farther right. V′ must be common to both inputs. Require both resulting pairs at phases 0 and 1 of the next frame to pass the preceding tables.

Work back through the putative exceptional frame. The successive tests at phases 3, 2, 1 and 0 give 112, 32, 6 and finally **zero** successful loop visits. Dropping some information about Y between tests can admit spurious paths but cannot discard a real one. The surviving ordinary case forces the following sequence.

`Y1 = D      Y2 = C      Y3 = B(1−b)      Y4 = A(b)`

### Allow enough history at both ends

If the protected region is exact through T ticks, take M = floor((T − 5)/4) and frames starting at 4m for m = 1 through M. Skipping the first frame allows arbitrary raw starting sites. The initial phase-3 test uses the next phase 0. The first backward pass uses phases 2, 1, 0. Later backward passes use 3, 2, 1, 0 and each may cost one final frame. Each forward pass uses 2, 3, 0, 1 as sources and may cost one initial frame.

After four passes the pair tables apply from m = 5 through M − 3. Reserve one more final frame for the V test. For T at least 41 this forces Y to be pristine from tick 21 through 4M − 12, hence at least through T − 20.

### Iterate the conclusion

Shift the origin forward 21 ticks and one slice to the right. The new X is D, and 21 − 1 is a multiple of four. At phase 2 the new bit can just reach X, with Y and everything farther right outside its causal cone. A known inversion only relabels the two choices. The same argument therefore costs at most 41 ticks per forced slice.

With L receiver slices, exact feeding through 41(L + 1) for every input would force the first permanently blank exterior slice to become D. Hence some input deviates by that time. The bound is sufficient and may be loose. Even an infinite continuation must eventually match in every fixed window if the feed stays exact. This leaves no persistent independent memory in such a window.

## 7. Can the fifth row carry a second copy?

Consider two four-slice codewords with a **shared last slice**. Require every concatenation to shift one site per tick, with labels either fixed or exchanged. The test allows all 25 sites per slice. The result is eight unordered exchanging pairs and no distinct fixed pair. Every survivor is the same original 4 × 4 stream in one of four transverse placements and two choices of word boundary.

### How the finite classification works

Write a word as (a,b,c,d) and its image as (u,v,k,d). These letters denote square masks. Because a neighbour may be either word, the boundary firing F(d,a) is a common t. The next interface has the common value p = d XOR t. Telescoping the four updates cancels interfaces in pairs, giving zero XOR for each word.

`a = b XOR c XOR d        u = v XOR k XOR d`

Put g = F(c,d). The update gives k = g XOR t and v = F(b,c) XOR g. The reverse update, which also applies in the fixed case, gives c = F(k,d) XOR t. Thus c XOR F(c,d) equals k XOR F(k,d). Both c and k are subsets of the occupied diagonal positions in d. If c is zero then v is zero, forcing p = 0, u = 0, t = 0 and d = 0. Only the all-zero word remains.

For each d, group c and k by that equality. Try a with F(d,a) = t and p supported on its diagonals, or enumerate b within the diagonals of k, whichever list is shorter. Test F(a,b) and F(u,v) against p, both boundary interfaces and the reverse update. Removing exchange duplicates gives the eight pairs in alphabet.txt.

### What to test next

The four-slice classification does not cover a data-dependent last slice, a longer period or a different transport speed. A useful next test is to let the last slice carry data and require both decoded bits and a surviving path after a contact fault. In parallel, a weaker receiver criterion could permit upstream distortion and test the entire sequence of decoded messages.
