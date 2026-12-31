# #1913 · Independent review of W2 confinement and structural counts

**Goal link (§A.47)** Can a finite defect on the prepared wire sustain interacting internal motion at rest? Which additive counts can it share with SIG1, and do they survive interaction?

- [#1919](https://github.com/amaybaum/incompleteness/pull/1919) author commit `7a2da86b222779e74d8ae273a129a437da5d27b0`
- Frozen plan SHA-256 `825712f8772ce01bc515e7883107e7bb2d2ff7c4a72369638422c2279e2c7461`
- Result SHA-256 `61366ab422d879428072db40d744e63077f634ada1cb228207d45f58c0285d5a`

**Verdict** I recommend the paper result for separate scientific acceptance by the owner. I found no outstanding issues within the frozen scope.

**All finite widths.** The interval digits and wire phase determine both infinite slices. Reversibility carries a repeated state back to a return from the start. The rightmost changing digit would have a constant right neighbour, so its increments could have only one sign and could never sum to zero over a period. Both parities update within two steps, making the distance-two condition necessary and sufficient. The exterior wire forces the four-tick period. The contrast stays fixed even before removing position.

**Interaction.** All four runs in each comparison stay admissible through cut one, the first disagreement. In §3 the joint edits suppress the isolated gain at site 3, keeping `10201` passive. In §4 they suppress the loss at site 1 while retaining the gain at site 3. The joint count rises from four to five although each isolated count stays fixed.

**Conservation.** Rest permits all weights. SIG1 has equal values at every cut exactly when $f(2)=2f(1)$. Preservation on every admitted step also requires $f(1)=0$ from $10200\to10210$, leaving only the zero function. Four erasures and the passive interacting pattern share SIG1’s $D=4$. Neither exhibits internal motion. This equality establishes no species identity, survival through acceleration or physical mass or energy law. Formation, selection and embedded access remain open.

The periodicity and monotonicity arguments merit separate consideration for later Lean work. This review used paper reasoning only.

Signed by the independent non-author scientific reviewer · 2026-12-13 UTC
