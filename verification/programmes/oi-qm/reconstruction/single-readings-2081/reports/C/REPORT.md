# C: report
## Answer
No candidate from the task gives a reason for LT. But LT can be replaced by something strictly weaker that **real quantum bits satisfy**: *two different fully known states of a group already differ when the cells are read separately* (PD). With principles 1, 2, 3, 5, 6 it gives LT and n quantum bits, without principle 4. Not yet a physical reason.

## Results (proofs in PROOFS.md; not in Lean; no critic yet)
| # | Statement | Proposed label |
|---|---|---|
| 1 | 1, 2 (a to f, blank start included), 3, 5, 6 + PD => LT for all n, and principle 4. **UNEXPECTED** | weaker assumption |
| 2 | PD may be weakened to PS: two fully known states that a joint reading tells apart with certainty also differ a bit for separate observers who compare notes. Extra: every affine function with values in [0,1] is a reading. **UNEXPECTED** | weaker assumption |
| 3 | PD and PS hold in real quantum bits for every n. LT fails there only for mixtures. **UNEXPECTED** | separates PD from LT |
| 4 | PS and PD fail in T (D >= 2) and in R; explicit pairs | counterexamples |
| 5 | The same rule for ALL states ("no perfect secret") is equivalent to LT (needs the reading hypothesis of 2) | reformulation |
| 6 | LT <=> in the long run a cell in a group costs no more numbers than a single cell. One extra number in one group already forces a hidden share that tends to 1. **UNEXPECTED** | reformulation, but it shows that "almost LT" is LT |

**Division of labour.** Half turn gradually (principle 6) excludes real quantum bits and not T with odd D. PD excludes T, R and not real quantum bits. In the proof: real quantum bits stop at step 6 (d = 2), a T-like world at step 7. (T also lacks the blank start, so principle 2 excludes it already.)

## Table
T: D >= 2. "true*" = trivially.
| Candidate | Complex | Real | T | Classical | R | Gives LT? |
|---|---|---|---|---|---|---|
| C1 only one contact at a time | true | true | true | true | true | no, dropped |
| C2a separate observers can tell any two states apart | true | false | false | true | false | is LT |
| C2b no perfect secret, all states | true | false | false | true | false | equivalent (Th. 5) |
| C2c separate observers do **as well** as joint ones | **false** (singlet against the even mixture of the other three Bell states) | false | false | true | false | too strong, dropped |
| PD fully known states differ locally | true | **true** | false | true | false | no alone (real); yes with 1, 2, 3, 5, 6 |
| PS the same, only for perfectly separable ones | true | **true** | false | true | false | same |
| C3 made from separate cells by laws and mixing | true | true | true | true | true | no, dropped |
| C3' every state is a *combination* of products | true | false | false | true | false | is LT |
| Numbers per cell don't grow | true | false | false | true | false | equivalent (Th. 6) |
| Half turn done gradually | true | false | true for odd D, false for even D | true* (half turn does nothing) | false | no (T, odd D) |
| Third observer with a copy; independent sources; every mixture is part of a fully known state | - | true | not checked | - | - | dropped after the thought that real quantum bits have them |

C2c, reason: a perfect local test needs a yes-reading equal to the projector on the singlet, which isn't a sum of products of positive operators.
C3 in T: turns move the vector of one label, contacts permute labels, and any label can be brought to a cell, turned and brought back; so every fully known state is reached.

## Six tests for PD / PS
1 plain: yes. 2 independent reason: **missing**. It can be tested, but I have no argument from the position of an observer. 3 not equivalent: strictly weaker than LT (real quantum bits); given 1, 2, 3, 5, 6 equivalent, as any sufficient consequence is. 4 not circular: it is the part of LT about fully known states; the step to mixtures is proved, not assumed. 5 can fail: T, R. 6 excludes T, not real quantum bits; together with 6 both. So **half an explanation at best**, label "weaker assumption".

## Attack on my own result
- The work is done by one symmetry: d half turns about perpendicular axes keep all that is visible and reverse all that is hidden. It needs the blank start d, undoing when linked (f) and odd d. PD only says that a state and its mirror can't both be there unless equal.
- **Is PD redundant?** THEOREM.md reports that for odd d principle 4 follows if all contacts can be undone and states that no reading ever separates are identified. In that setting PD is a consequence. I have no world with 1, 2, 3, 5, 6 in which PD fails. The gain is then a short proof and a replacement of 4 that doesn't identify silent states, not a new exclusion.
- PD for ALL n is used. Whether pairs are enough isn't shown.
- H not entered in the table: READ holds only a short description. If its flags sit on fully known linked pairs with equal local readings, PD fails there by definition.

## Failures
- Removing the blank start d with PD: only a partial statement (7). Open for odd d >= 3 when every start records.
- No candidate about what observers can do is false in both rivals without being LT in other words.

## Known from memory (not looked up)
Real quantum theory has states that separate observers can't tell apart but joint ones can (Wootters; Hardy and Wootters). Two orthogonal pure states can be told apart by separate observers (Walgate and others, 2000). Data hiding in complex quantum theory is never perfect. The longest-chord fact in Theorem 5 and the growth argument in Theorem 6 are standard tools. I don't know a source for Theorem 1; not searched.

## Checks
`check.py` (exact, 0.08 s): pair numbers 13 and 28 against 9 and 16 in T for D = 2, 3; the alike pair and its reading; 3, 10, 36 against 3, 9, 27 for real bits; signs of the half-turn sequence for d = 2 to 7. It doesn't check the proofs.

## Next step
Critics: steps 2 to 7 of Theorem 1. Then Lean: the core of step 7 (symmetry with +1 on T and -1 on H, PD => H = 0) is short and can sit on the six-principle file in place of `covert`. Open question worth one try: d odd, no blank start, PD.
