# X2: opponent of line A, and an attempt to close its gap
Rule: rounded rule on Z^3, q=2 unless said. Surroundings exactly known. "Part" = finite set of cells, read with an arbitrary decoder unless "raw" is said.

## 1. Answer
Line A stands. I found no error. Rows 1, 2, 3, 4, 6, 7, 8 were re-run or replayed; rows 5, 9, 10 were only read. The wording must be narrower: rows 2, 6 and 7 copy the state only in the sense that two parts determine it. They do not contain the state twice.
New: a purely physical apparatus of the same simple kind works for 2x2x2, 2x2x3 and 3x3x3 blocks. A few plane pulses that arrive from outside make two disjoint parts determine the complete state of a 2x2x2 block (all 2^16 states). Three pulses do it for a 3x3x3 block (all 2^54 states, exhaustive).
The gap is not closed for all finite regions. It is reduced to one statement about KNOWN patterns: "every finite pattern can be swept away by incoming plane pulses". This held for all 255 patterns of 2x2x2 and for almost all larger ones tried. No obstruction was found.

## 2. Claims of A and verdicts
| Row | Verdict | Exact wording or weak point |
|---|---|---|
| 1 clone, keep | **holds** [Lean re-run] | Initial slices are given on all of Z^3. The clones sit in the state (p,c) at tick 4 and again at 16, 28, ... (period 12). Each clone is a state in a slot of that tick, not an isolated object |
| 2 plane | **holds** [Lean re-run] | `plane` gives the readings, `determined` the decoding. The composition is one line but not a Lean theorem. The pattern must be 0 (or known) in a rim around the rectangle |
| 3 wave | **holds** [Lean re-run] | The wave fills all space. A finite apparatus follows by the light cone, which is not in the Lean file |
| 4 two cells, kept and cloned twice | **holds** [finite, my own replay] | 16 of 16; without auxiliary cells 1; one wave symbol changed 0. Finite cube of radius 36 |
| 5 wave words, boxes up to 1x4x6 | logic checked, computation not repeated | A prime cycle longer than half the orbit forces primitivity, then Jordan. Existence only |
| 6 3x3x3 block, tick 160 | **holds** [finite, second program] | 2^27 contents in each parity world, exact, no hash assumption: different keys force different parts. Parts: layers x=0,1 and x=5,6 of the 7^3 box, 98 cells each, disjoint and fixed. Apparatus: 316 cells, 315 of 632 slots equal to 1. Rest of the world: exactly 0, so nothing ever leaves the box |
| 7 every q>=3, one cell | **holds** [Lean re-run] | Three neighbours a side; decoder adds three readings and `older` recovers p. The final sentence is again a composition |
| 8 q=3, q=4 | **holds** [finite, own rule] | q=4 has only ONE raw clone. It counts as copying because the rest of the world also determines the state |
| 9 free boundary | no gap found [reading] | See section 5. Not a physical apparatus |
| 10 `supply` | **holds** [Lean, not re-run] | Closed finite world, every apparatus filling allowed and counted once, exact decoding for every filling. "Known bits" = log(world) - log(states) - log(fillings). Nothing about the rule |
| "The dynamics imposes no limit" | **narrow** | "No limit was found; complete states of the regions listed are copied." It is not proved for every finite region |

### What exactly is copied
| Device | Answer twice | State determined twice | State itself present twice | Original kept |
|---|---|---|---|---|
| owner's control | raw | - | - | yes |
| row 1a / 1b | raw | raw | yes / yes, two clones | no / yes |
| row 2 plane | c raw | decoder (p after c) | no | no |
| row 4 | raw | raw | yes, two clones | yes |
| row 6 | decoder | decoder | no | no |
| row 7 | decoder | decoder | no | not claimed |
| row 8 q=3 / q=4 | raw | raw / one raw, one decoder | yes / no | not claimed |
| pulse apparatus (new) | decoder | decoder | no | no |
| `seen` (new) | raw, any number of cells | - | - | not claimed |
A clone equals the original as an operational state (both slices). Its later behaviour is the same only in the same surroundings. That was not provided or tested by A.

## 3. New results
**N1. Pulse apparatus.** [finite; two programs for 2x2x2, one for 3x3x3] A pulse is a set of planes x_i = j that carries 1 on one diagonal x+y+z+t = s and 0 before and after. It crosses quiet space unchanged. Pulses come 4 diagonals apart, the same on both parity worlds, cut out of a cube, all else 0.
| Block | Pulses | Cube, tick | Excited slots | Result |
|---|---|---|---|---|
| one cell | 1 (planes -1,0) | 33^3, 8 | few | even cells and odd cells each know the state; cell and rim are empty afterwards |
| 2x2x2, 2^16 states | 6 | 29^3, 40 | 812 | each of {even cells}, {odd cells}, {y<z}, {y>z}, {x<-3}, {x>=2} determines all states |
| 2x2x2 | 5 | 17^3, 20 | 169 | even cells, odd cells |
| 2x2x3, 2^24 states | 6 | 45^3, 32 | - | even cells, odd cells |
| **3x3x3, 2^54 states** | 3 (y in {0,1,3}; x in {0,1,3,4}; z in {-1,0,1}; diagonals 8, 12, 16 and the next ones) | 13^3, 100 | 152 of 4340 | {y<z} and {y>z}, both without the block: exact, all 2^27 contents of each parity world (4 min 39 s, big3.log); one program, whose engine agrees with others on smaller cases |
| 4^3 and 6^3, base contents empty, random, full | 6 and 9 | 57^3 / 73^3 | - | base and all its one-slot changes pairwise different, on even and on odd cells; 46 of 48 part tests, two (same word, 6^3, empty base) missed one pair [numerical] |
The words are random choices; many of those tried work after enough ticks (scan2.log), some miss a few pairs. Weakest point: finite blocks, arbitrary decoder, original destroyed, new pulses for every use.

**N2. One pulse reads a half space.** [Lean] Sheet.lean `seen`, `empty`. Let everything beyond the plane x=a be 0 except the plane a+2, which is 1 on one diagonal. NOTHING is assumed about x<=a. If a cell of the plane a holds a 1 on the diagonal just before the pulse, then k ticks later k+1 different cells of the plane a+1 hold a raw 1, for every k. If the plane a is empty there, the plane a+1 stays 0 on that diagonal. So one bit of an arbitrary half space is copied raw without limit. Weakest point: it is an OR over the plane, and only the top plane is seen.

**N3. Two parts for free.** [proof] Let two finite patterns run under the same pulses. If after some pulse they differ on a diagonal in infinitely many cells, they differ on every lower level of that diagonal. (If a level shows no difference, neither does the next lower one, once the earlier difference is finite.) At one large tick T the levels s-T and s-T+1 lie in the two slices. One is made of even cells, the other of odd cells. So both parts see the difference.

**N4. Reduction of the gap.** [proof, conditional] Call a finite pattern Y sweepable if some pulse word turns it into an empty diagonal (all of Z^3).
(a) If Y is sweepable, every other finite pattern Y' is told from it. Proof: after the word Y is empty. Two patterns with a finite difference never become equal without passing through an infinite difference (N3 argument from below). So either an infinite difference has occurred, or Y' has become a finite non-empty pattern. In the second case send the pulse of N2 above its top plane: an infinite quadrant appears for Y' and nothing for Y.
(b) If every finite pattern is sweepable, every finite region has ONE finite apparatus that tells all pairs of its states apart, each pair at some tick, on even cells and on odd cells. Proof: list the pairs. For pair i, region plus apparatus so far, with the first state, is a finite known pattern. Apply (a) with pulses that start further out, cut at the light cone. They arrive too late to change earlier separations. The number of pairs is finite.
(c) One common tick for all pairs needs more: sweepability also for the patterns with infinite tails that a first word leaves behind. Then one word serves all pairs, and N3 gives one tick and two parts.
Weakest point: (b) gives pair-dependent ticks. (c) is what the definition of broadcasting asks for.

**N5. Evidence for sweepability.** [finite] All 255 non-empty patterns of 2x2x2 (one parity world): one or two moves suffice, where a move is one pulse or two adjacent ones. All 15 of 1x2x2. [numerical, random patterns] 3x3x3: 44 of 44 with 3-5 moves, and 27 of 27 with planes of ONE direction only. 1x4x4: 60 of 60. 4x4x3: 6 of 7, the seventh word failed the exact check. 4x4x4: the only word found failed it. "Swept" means empty in the block and a rim of 3 cells, checked with a border wide enough to be exact there; emptiness on all of Z^3 is not checked. One word that sweeps ALL patterns: found for 1x1x2 (1 move) and 1x2x2 (3 moves); for 2x2x2 the best left 13 of 255.

## 4. What failed
- A direct proof cell by cell. A difference under a face cell is invisible while exactly two of the four in-plane neighbours of that face cell are 1. Removing the outermost row does not last, since a row cell has two unknown neighbours below. Only a whole plane, once empty, stays empty.
- "Everything can be read under undisturbed waves alone": false. A lone cell in quiet space is never seen by a full plane wave (A row 3). The planes must have edges, as in N1.
- Pigeonhole or counting gives no contradiction by itself: a finite region cannot be shielded for ever by a counting argument unless the pulses are shown to reach it.

## 5. Row 9, points checked
(i) exact. (iii) follows: in the span of the images of the toggle under even permutations of A, zero-sum corrections are available and every value occurs an even number of times. (iv) M exists because distinct products of the upper bits are independent functions, and F(k)+F(k+3)=1 for k=0..3. (v) lacks an argument; it is: for a cell of A above r with j ones below, the toggle difference as a function of the other count K=0..3 is 0100, 1001, 0010 for j=0,1,2, all different. (vi) needs the unconditional subgroup to include the families of (v); the NOTs alone have a non-trivial centraliser. Base not repeated.

## 6. Limits by type for self-renewing apparatus
- Class "closed device, exact return, no new cells, repeats for ever": **no limit by type for all members.** Counterexample: A's `keep` device. It returns after 12 ticks and shows original and two clones of the complete (p,c) at ticks 4, 16, 28. [finite, raw rule; tick 4 Lean]
- What holds for every member [proof, immediate]: at the return tick everything outside the source is again the same for all states, so no record is left. A device that returns cannot also leave a lasting copy. This limits duration, not type.
- With incoming pulses the place of observation is left empty (one cell, tick 8). Supply is then new known pulses for each use.
- Not treated: classes with faults.

## 7. Dynamics or preparation
From the dynamics: parity worlds, confinement, no lasting record after exact return. From preparation: exactly known pulses and quiet space. No restriction on copying a particular kind of state was found.

## 8. Next step
Prove or refute: "for a known finite pattern whose planes x>a are empty, pulses on planes <=a+1 can empty the plane a". Once empty it stays empty under pulses on planes <=a-1, so induction over planes would give sweepability of the block and N4(b).
Evidence [finite]: with pulses on planes <=a of the ONE direction x, the top plane was emptied for all 255 patterns of 2x2x2 (1 or 2 moves) and [numerical] for 40 of 40 random patterns of 3x3x3 (1 to 8 moves), whatever lies below. Checked in the plane down to 3 cells below the block. (plane1.cpp, p1.log, p2.log)
A proof must also handle the infinite tails left by earlier pulses.
Files: check.py (54 s, check.log), Sheet.lean, row6.cpp + row6a.log, sheet3.cpp + big3.log, second.cpp, plane1.cpp, raw3d.py, more.py, row4.py, far.py, find3.py, bigpairs.py + f2.log, single.cpp, univ.cpp, beam2.cpp, scan2.log.
