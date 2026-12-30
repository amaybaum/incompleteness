# Which assumptions do our results really need?

*Gem-finding round, 30 December 2026. Research draft, no change to papers or premises*

## Answer

**We found three results that go beyond a restatement.** Two concern the quantum limit 2.83; one of them limits an earlier conclusion of ours. The third solves the repair question of the last three rounds, though for a sibling of our rule.

1. **The ceiling of 2.83 doesn't need equal or independent pairs.** With many pairs, however they depend on each other, at most one can lie above 3, and only a few noticeably above 2.83.
2. **A shared hidden cause changes the picture.** For independent pairs of definite digits, #2126 showed that only a mark from the far side leads past 2. A shared cause leads further: to 2.71 if it leaves the far answers fair (proved and reached). If it favours some of them, 2.8 is reached exactly and 2.83 in numbers. If the relation to *each* far answer must also be kept, the exact evidence ends at 36/13 ≈ 2.77; higher values, up to 2.8068, are numerical only.
3. **A small store that repairs every one of its cells exists.** It holds two contents, and its damage runs away for ever. It needs the rule "flip if none or two of six neighbours are 1", not ours ("two, three or four").

**What we still don't have:** a reason for the quantum value, or such a store under our own rule.

## 1. The ceiling without equal or independent pairs

***S*** measures how strongly the two ends of a linked pair fit together: at most 2 without far influence, 2.83 in quantum mechanics, 4 at the very most. #2122 showed that 2.83 is the ceiling if the pairs are alike and share at most a common cause. OI's papers state no such condition. **It can be dropped if one looks at many pairs.**

**Theorem (Lean).** In some runs all halves on one side are asked *x*, in others all *p*, in others two of them are compared: do their *x* agree, do their *p* agree? All runs start alike, and any two halves can be compared. Assume that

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
- **Its price:** *S* of a pair is averaged over what the far side asks the other pairs. If those questions matter and are held fixed, two pairs can both reach 4. And for only two pairs the limit is 3; #2122 gives 2.83 there, but needs its two conditions.

**What it means.** The ceiling no longer rests on how the world was prepared. It rests on one property: two halves can be compared without spoiling their relation to the far side. **Why nature allows such comparisons is the open question**, and nothing here answers it. The core of the argument is Cabello's (2014, arXiv:1406.5656) for two equal pairs; the limit for two pairs extends one from #2125. New are the step to many pairs and its numbers. We found no version without independence, but our search was short.

## 2. What a shared cause can do

#2126 took independent pairs whose halves hold definite digits *x* and *p*. If a comparison changes things only according to the digits it compares, two alike pairs stay at 2. **The assumption that carries this: the pairs share nothing.** #2126 left open what happens otherwise. Here the pairs may share a hidden cause that knows nothing of the far side's questions; given the cause, they are alike and independent.

| What the change in a comparison may follow | Limit for *S* | Basis |
|---|---|---|
| the compared digits; pairs independent | 2 | Lean, #2126 |
| the compared digits; a shared cause that leaves far answers fair | 2.300 | paper, checked by the critic; reached |
| the digits **and** such a cause | **2 + 1/√2 = 2.707** | **Lean; reached** (exact example) |
| the digits **and** a cause that favours some far answers | **2.83** | ceiling of #2122 is a proof. Exact example: **2.8** = 14/5. Numerical only: 2.83, to rounding error |
| the same, but the relation to *each* far answer is kept | **at least 36/13 ≈ 2.769** | exact example in fractions. Numerical only: 2.8068 (linear program). Whether 2.83 is reached is open |

**The first version was wrong.** I had concluded that a shared cause can never lead to 2.83. The critic found the gap: my Lean theorem treats the far answers as fair for every value of the cause, and my wording left that out. Without it there is a counterexample. I checked it with my own program and then found the last row.

**What it means for OI.**

- The conclusion "a comparison must be touched by a mark that follows the far side's *question*" holds for independent pairs, as #2129 stated, but not in general. A shared past that favours certain far answers can do nearly the same or the same.
- It doesn't help for free. The digits themselves must still depend on the far question, because *S* is above 2. That part stays with the hypothesis H-Bell. And the comparison must know the shared cause.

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
|-----------|----------|----------------------|
| A free note gives the secret away (#2120) | the far side has already asked | **hidden, needed.** If this side acts first, *S* = 4 and a free note live together. If either side may be second, neither may have one |
| Two contact rules (#2122) | each of the four rows | needed; already in the note |
| Reach grows with the group (#2129) | "each answer reads at most *K* questions" | **hidden:** must include what is passed on. With two passed digits, two readings each are enough for any group |
| same | one *K* for all answers | not needed: the mean of *K*² is enough (Lean) |
| Mark from the far side needed (#2126) | independent pairs | stated, and **needed:** see section 2 |

## 5. Selection list for release 3.2.5

**Ready, I recommend including these three:**

1. **Ceiling for many pairs** (Main 3.3; one sentence in book 1.7). *"Suppose any two halves on one side can be compared so that the two notes keep the relation to the far side and don't show the far questions. Then, with S averaged over the far questions on the other pairs, at most one pair has S > 3, at most 8/(s² − 8) pairs have S ≥ s for any s > 2√2, and the mean over N pairs tends to at most 2√2. The pairs may be unlike and dependent."* **Lean;** the values are reached. Cabello's argument must be cited.
2. **No free note** (Main 3.3). *"Suppose the far side has chosen first. If a note of an answer changes no later answer, it shows the far choice at least to the degree (S − 2)/2."* **Lean** (#2120).
3. **Reach grows with the group** (Substratum 3.2, one sentence). *"If every answer depends on at most K of the questions asked, directly or through anything passed on, the correlations of the linked groups examined are possible for at most 12K² + 3 halves."* **Lean** (#2129); the kind of group must be named in the text.

**Not yet, or not at all:**

| Result | Recommendation |
|-------------|----------------------------|
| A further mark for independent pairs (#2126), and section 2 | **wait:** the last row of the table is open, and a half statement would mislead. Later in Substratum 3.2, at H-Bell |
| Five-act theorem (#2129) | **wait:** one step is only on paper |
| Two contact rules (#2122) | **leave out:** correct, but it says nothing about OI yet. Better as a note of its own, after a specialist has read it |
| Stores (#2130, #2133, #2134, section 3) | **leave out:** OI doesn't use the new rule. At most one sentence among the open problems in book chapter 19 |

Before anything enters a manuscript, its Lean files must join the automatic checks, and you approve the wording.

## 6. How the round went

- **Dead ends:** several searches with too narrow families first suggested wrong limits (2.0 and 2.7). For our own rule the store stays out of reach.
- **Forecasts:** a hidden assumption in the seven tested results (4 in 5): **yes**. One that can be dropped (1 in 2): **yes**. A gem that changes the picture of the quantum value (1 in 20): **partly**. The ceiling needs less than thought, but the reason for it is still missing.
- **Criticism:** the critic's first report and the second participant's are published unchanged. The strict case in section 2 and the store have been checked by more than one program, but not by an outsider.
- **Resources:** three participants, about 42 of 60 minutes, about 2,154 of 3,000 processor seconds. The stop rule "three passes with nothing new" wasn't reached: each pass brought something.

## 7. Next step

1. **Decide the selection list.** If you agree, I prepare the three ready results as a draft text change for 3.2.5, with their Lean files in the automatic checks.
2. **Then one small round** on the open row of section 2: does a shared cause reach 2.83 even in the strict case? That decides what H-Bell has to supply, and of the open questions here, it bears most directly on OI.
