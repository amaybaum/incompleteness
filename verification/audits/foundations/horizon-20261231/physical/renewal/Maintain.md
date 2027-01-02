# B. Protecting both the reading and the action against one damaged site

Goal link to #2141 and #1973 M1–M4. Can a physically accessible distinction survive a fault long enough to be used? Under the binary rounded rule, **one encoded sample can be read and used correctly despite arbitrary damage to any one spatial site in the starting pair**. This protects one transaction over three ticks. Long-term storage, ongoing repair and reuse require separate tests.

## Breadth and selection

A direct one-tick pointer always depends on its own older value. Flipping that one value reverses the answer regardless of neighbour redundancy. A three-copy majority in the neighbours alone leaves this vulnerability in the memory cell. I instead searched for feedback through two steps before reading, with the target acting one tick later. A Boolean constraint search varied the two starting patterns in the finite cone. The requirements included every single error, the same older layer for both samples and identical clean inputs to the final contact apart from the pointer. The search was exploratory. The finite witness below is checked directly and implies no optimality claim.

## Exact experiment

Use target A at (0,0,0) and pointer P at (0,0,1). Use the six-neighbour binary rule of [the selected-bit experiment](../Contact.md). The update toggles the older value exactly for neighbour sums 2, 3 and 4. Both initial and subsequent positions are lattice cells. There are no extra gates or interventions during operation.

- The initial layer at time −1 needs only the 19 sites of taxicab distance 0 or 2 from A. Set the eight sites listed in OLD in [maintain.py](maintain.py) to one and the remaining eleven to zero.
- The current layer at time 0 needs only the 44 sites of distance 1 or 3 from A. For sample zero set the 17 sites in ZERO to one and the rest to zero. For sample one toggle the 13 positions listed in DIFF, leaving 18 ones. DIFF contains neither P nor A. The two preparations agree on all other equipment. This assumes a supplied spatial code for the sample. A device that produces that code from a single unknown cell has not been constructed.
- Let the system evolve freely. At tick 2 the pointer contains the sample. At tick 3 A contains it and the tick-2 pointer is still in the older slot. The timing resource is the prescribed launch and fixed interaction delay. No external agent has to measure or actuate between ticks. Reading later or running repeatedly is outside the guarantee.

The stated support is sufficient even with arbitrary surroundings. Starting from A at tick 3, take one neighbour step backward to reach six tick-2 sites including P. Two steps reach the 19 tick-1 sites. Three steps reach the 44 tick-0 sites. Every older input to the recurrence travels two ticks back without displacement, already included because a pair of opposite neighbour steps returns to the same place. The required time −1 sites are exactly the tick-1 positions. The two starting sets are disjoint by parity. Therefore arbitrary damage to both initial values of any one spatial site can change at most one relevant binary coordinate. Supplying the rest of space as blanks is unnecessary.

## Action, robustness and failure

In a clean run A at tick 1 is one in both preparations. At tick 2 its neighbours other than P are identical, with four ones and one zero. Thus the final action sees sum four or five. It toggles the older one to zero when P is zero and retains it when P is one. Overriding just P immediately before use forces the target to either prescribed answer. This is a counterfactual check of causation. No override is part of the operation. With initial damage the theorem guarantees both correct values, without requiring the same final mechanism for every damaged case.

| Initial damage | Sample | Both correct | Target wrong | Cases |
|---|---|---:|---:|---:|
| One site | 0 | 63 | 0 | 63 |
| One site | 1 | 63 | 0 | 63 |
| Two distinct relevant sites | 0 | 1,695 | 233 | 1,953 |
| Two distinct relevant sites | 1 | 1,761 | 184 | 1,953 |

A correct target can coexist with a wrong pointer in some two-site tests. The columns need not add to the total. The two-site counts are exhaustive over pairs of the 63 relevant coordinates. They have no assumed physical probability distribution. The one-site guarantee is sharp for this construction. It covers faults present at launch. An arbitrary late flip of the target's older slot just before the last update reverses any single-site action under this rule. This obstruction holds regardless of how the previous state arose. The device supplies no protection against such a late fault, a changed update clock or continuing noise. Correct output also does not imply the entire damaged apparatus returned to its original state.

## Proof boundary

[Maintain.lean](Maintain.lean) uses the address 400+x+9y+81z on the radius-three cone. The three axes have strides 1, 9 and 81. The address is injective on the cube because each difference digit is between −6 and 6, so reducing modulo 9 recovers one coordinate at a time. All addresses stay positive. The three integer masks use one bit per address. Fault address zero is the clean control. The theorem maintained checks both answers for the full listed fault set and both inputs by kernel reduction. sameContext and mediated check the clean final inputs and the effect of forcing the pointer. lastFault proves the general late-flip obstruction. The spatial interpretation and cone reduction are arguments above.

Run the standalone Lean compiler with warnings as errors and `python3 -I -B maintain.py`. The independent sparse lattice program reconstructs the cone, checks the address list and masks against the coordinate lists, and evolves both preparations from a zero exterior for all clean, single and pair controls. The proof and replay need no search solver.
