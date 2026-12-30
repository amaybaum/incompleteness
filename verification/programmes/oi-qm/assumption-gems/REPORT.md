# Which assumptions do our results really need?

*Gem-finding round, 30 December 2026. Research draft, no change to papers or premises*

> **Work in progress, not yet criticised.** The critic is still at work.

## Answer

**We found three results that go beyond a restatement.** Two sharpen what we know about the quantum limit 2.83. The third solves the repair question of the last three rounds, though for a sibling of our rule.

1. **The ceiling of 2.83 doesn't need equal or independent pairs.** With many pairs, however they depend on each other, at most one can lie above 3, and only a few noticeably above 2.83.
2. **A shared hidden cause isn't enough for 2.83.** Pairs of definite digits that share one reach at most 2.71, exactly 2 + 1/√2. Something linked to the far side must act as well.
3. **A small store that repairs every one of its cells exists.** It holds two contents, and its damage runs away for ever. It needs the rule "flip if none or two of six neighbours are 1", not ours ("two, three or four").

**What we still don't have:** a reason for the quantum value, or such a store under our own rule.

## 1. The ceiling without equal or independent pairs

***S*** measures how strongly the two ends of a linked pair fit together: at most 2 without far influence, 2.83 in quantum mechanics, 4 at the very most. #2122 showed that 2.83 is the ceiling if the pairs are alike and share at most a common cause. OI's papers state no such condition. **It can be dropped if one looks at many pairs.**

**Theorem (Lean).** One side can compare any two of its halves: do the *x* agree, do the *p* agree? Assume that

- **the comparison keeps the relation to the far side:** its two notes fit the far answers just as separate questions would;
- **it is silent:** the two notes together don't show what the far side asked.

Then the mean of *S* over *N* pairs is limited as follows, and tables that meet both conditions reach these values exactly:

| Pairs | 1 | 2 to 8 | 9 | 10 | 20 | 100 | 1000 | without end |
|---|---|---|---|---|---|---|---|---|
| Mean *S* at most | 4 | 3 | 2.963 | 2.943 | 2.893 | 2.842 | 2.830 | 2.828 |

- **So strong pairs are rare in any world.** At most one pair lies above 3. At most eight reach 3. A value *s* above 2.83 is reached by at most 8/(*s*² − 8) pairs, however many pairs there are.
- **Not assumed:** equal pairs, independent pairs, hidden digits, who acts first, how far influences reach.
- **Small errors do little** (Lean): with an error *d* in the comparisons and a signal *e*, 8 becomes 8 + 8(2*d* + *e*) in the last formula.
- **Both conditions are needed.** Without either, all pairs can have 4 (known examples from #2122).

**What it means.** The ceiling no longer rests on how the world was prepared. It rests on one property: two halves can be compared without spoiling their relation to the far side. **Why nature allows such comparisons is the open question**, and nothing here answers it. The core of the argument is Cabello's (2014) for two equal pairs. We found no version without independence, but our search was short.

## 2. A shared cause isn't enough

#2126 took independent pairs whose halves hold definite digits *x* and *p*. If a comparison changes things only according to the digits it compares, two alike pairs stay at 2. **Hidden assumption: the pairs share nothing.** #2126 left open what happens otherwise.

| What a comparison may depend on | Limit for *S* | Basis |
|---|---|---|
| the compared digits; pairs independent | 2 | Lean, #2126 |
| the compared digits; pairs with a common hidden cause | 2.300 | paper, programs; reached |
| the compared digits **and** the common cause | **2 + 1/√2 = 2.707** | **Lean; reached** (exact example) |
| also something linked to the far question | 2.828 | Lean, #2126 |

The common cause may be anything that knows nothing of the far side's questions. Given the cause, the pairs are alike and independent, as when pairs are drawn at random from one endless supply.

**What it means for OI.** Its hypothesis H-Bell must supply more than linked digits and a common past. A comparison on this side must be touched by something that follows the far side. The gap between 2.71 and 2.83 is small, but it can't be closed without that.

## 3. A store that repairs all its cells

The last three rounds asked for a store with two contents in which every single flip is repaired because its damage runs away. We used one rule only: a cell flips if two, three or four of its six neighbours are 1. **Hidden assumption: that this rule is typical. It isn't.**

For the rule **"flip if none or two are 1"** the store exists. (Exchanging 0 and 1 gives "four or six".)

- **Three cells** hold the value, 111 or 000. Nothing else differs, and nothing moves without a fault.
- **Each flip of a store cell** is repaired within two ticks, in both contents. The damage leaves as two small pulses, for ever.
- **How:** any two store cells share a neighbour that notices when they differ. A wrong cell is noticed twice, a right one once, and only two notices flip a cell back. It is a majority of three whose waste leaves.
- **Two cells flipped together** switch the content. So it can also be written.
- **Checked** with three programs on the endless lattice; the third was written by the coordinator from the description alone.

**Its limits.** The surroundings aren't repaired: 655 of 680 single flips near the store leave something changed for good, and one spoils the value at once. Some of them prevent later repair. So this isn't yet a memory with faults everywhere.

**Two general facts help the search** for our own rule:

- **Exit lemma (Lean, any two-valued law).** If no outside cell touches two store cells, and the contents always differ in the cell it touches, no damage is ever repaired. Solid boxes and unbroken columns are out.
- **Gap lemma (paper).** An outside cell that reacts to the same store cell in both contents must touch several cells in which the contents differ: four for our rule, two for the new one. Our rule is among the 12 hardest of the 128, not counting those where it can't work this way at all.

| The 128 counting rules | Store with full repair |
|---|---|
| {0, 2} and {4, 6} | yes |
| always, never, and the two rules "odd" and "even" | no (paper) |
| 12 other rules that only rise or only fall with the count | not in resting surroundings (paper) |
| {2, 3, 4}, our rule | not in resting surroundings (#2134); otherwise open |
| the other 109 | open |

## 4. The other assumptions

| Result | Assumption tested | Verdict |
|---|---|---|
| A free note gives the secret away (#2120) | the far side has already asked | **hidden, needed.** If this side acts first, *S* = 4 and a free note live together. If either side may be second, neither may have one |
| Two contact rules (#2122) | each of the four rows | needed; already in the note |
| Reach grows with the group (#2129) | "each answer reads at most *K* questions" | **hidden:** must include what is passed on. With two passed digits, two readings each are enough for any group |
| same | one *K* for all answers | not needed: the mean of *K*² is enough (Lean) |
| Five acts (#2129) | independent pairs | known to matter; not pursued |

## 5. Selection list for release 3.2.5

| Result | Where | Recommendation |
|---|---|---|
| Ceiling for many pairs (section 1) | Main 3.3; book 1.7 | **include**, with its two conditions, and with Cabello named |
| Shared cause isn't enough: 2.707 (section 2) | Main 3.3; Substratum 3.2, as a demand on H-Bell | **include** |
| A further mark is needed for independent pairs (#2126) | Substratum 3.2 | **include**, together with section 2 |
| No free note above *S* = 2 (#2120) | Main 3.3 | **include**, with the order of acts |
| Reach grows with the group (#2129) | Substratum 3.2 | include in one sentence, with the corrected wording |
| Five-act theorem (#2129) | – | wait: one step is only on paper |
| Two contact rules (#2122) | – | leave out: correct, but it says nothing about OI yet. Better as a note of its own, after a specialist has read it |
| Stores (#2130, #2133, #2134, section 3) | book 19, one sentence at most | leave out of the papers: OI doesn't use the new rule |

Before anything enters a manuscript, its Lean files must join the automatic checks, and the wording needs your approval.

## 6. How the round went

