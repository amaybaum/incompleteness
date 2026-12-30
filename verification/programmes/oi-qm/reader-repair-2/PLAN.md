# Can a small box keep and repair one stored value? Plan, fixed before any calculation

Research draft for #2116, 30 December 2026. Approved by the owner after the first repair round (#2130), which stays open and unchanged. No change to manuscripts or premises.

**Law.** Rounded rule of SM 4.2 for two-valued digits: next value = value before, flipped exactly if 2, 3 or 4 of the six neighbours are 1 now. Unlimited cubic lattice. Its two halves of space-time never mix, so one half is studied.

**Question for a box, a round of T ticks and a symmetry.** Is there one state of the surroundings and two contents A and B of the box, so that all of this holds?

1. *Undisturbed:* with A, and with B, the box is back at its content at the end of rounds 1 and 2.
2. *Fault:* one flip of any box cell at any tick of round 1. The whole box is right again at the end of round 2.
3. *Value inside:* at any tick of round 1 everything outside the box is exchanged for the surroundings of the other value's run. The box still ends round 2 with its own content. So nothing outside brings the value back.
4. *Repeating supply (second step):* after an undisturbed round the surroundings are as at the start, for both values.

The value may differ anywhere in the box, work cells included. Waste may depend on the value. This is weaker than the "full demand" of #2130, so an "impossible" says more. Point 3 replaces "the value never leaves the box".

**Boxes and rounds.** From small to large: 3x1x1, 2x2x1, 2x2x2, 3x3x1, 3x3x2, 3x3x3, the square and the cube with neighbouring cells, 4x4x4; both positions of the half where they differ. T = 4, 6, 8. Without symmetry where the solver manages, otherwise with a named one.

**Method.** The solver starts with few faults and gets only those that break its current proposal. A separately written simulator tests every proposal against all faults and exchanges. "Impossible" needs a proof file accepted by a separate checker, and the same answer from a second program written by another participant from this text alone.

**Verdict.** *Design found:* points 1 to 4 hold, and followed for at least four rounds with all waste the stored value stays right, also after two faults four rounds apart. *Partial:* points 1 to 3 for two rounds. *Impossible:* only for named boxes, rounds and symmetries, with both confirmations. *No answer:* everything else.

**Stop** when the boxes are answered or the limits are reached. If neither a design nor a confirmed impossibility comes, the question rests until there is a new idea.

**Also repeated:** the unrepeated "impossible" answers of #2130, with the corrected fault list.

**Limits.** 60 minutes, 3,000 processor seconds, three participants, ordinary automatic checks only. No merge, no release, no outside contact.

**Forecast.** Design (points 1 to 4 and four rounds) one in five. Partial design one in two. Confirmed impossibility for at least one box without symmetry two in three.
