# Complete experiments without an outside hand

Question: can one uniform law run the whole cycle, that is record, stable memory, transfer, reading, a decision that depends on the record, action, return, and reuse?

## What is impossible

1. **An additive law cannot decide.** If every tick is an additive map plus a constant, the effect of a change never depends on any other prepared bit. No register can hold "h if c = 0, r if c = 1". Lean: `LinearGate.effect_independent`, `no_choice`. The XOR lattice rule used in earlier work is of this kind, so in it nothing inside can choose.
2. **Steps on two bits are not enough.** All 24 one-to-one maps of two bits are additive up to a constant. Lean: `LinearGate.perm_two_bits_affine`; `perm_three_bits_not_affine` is the control. A decision needs a step on three bits, or richer cells.
3. **Reuse costs supplies.** If an apparatus is made ready again by a one-to-one step with a fresh supply, and it can hold 2^r records whatever came before, then K runs with every record series possible need K·r ≤ log2 of the number of supply states. (Paper; the clause "whatever came before" was added by a critic.)
4. **A finite one-to-one world has no permanent record**: every history recurs. (Paper.)

## Two machines that work

| | Cross rule | Pulse machine |
|---|---|---|
| Site | 5 bits | a cell of two bits and a fixed tag; pulses carry a cell, a decision bit and a short word |
| Law | uniform, local, one-to-one | uniform, local, one-to-one |
| One run | 15 ticks, 5 active sites, 12 known pulses | 9 pulses, 9 ticks apart |
| Checked | all 512 data for three runs; the step for any number of runs on paper; a second author's program written from the text alone | all data for up to three runs, the step for any number of runs on paper; a second author's program written from the text alone |
| Restricts knowledge | no | yes, if partner bits start fair |
| Agrees with a quantum calculation | no | yes, for the 14 readings of one run |

No outside hand acts during a run. The start supplies known pulses, their order and timing, and empty lanes. The schedule is therefore prepared, not derived, and neither machine shows an observer that arose by itself.

`LAW-THAT-DOES-BOTH` below reports whether one simple site rule can do both.

## Protection and decision pull against each other

In worlds of bit cells, a one-to-one law on at least two cells that keeps *every* balanced state of knowledge balanced is additive (paper; for two cells confirmed by going through all maps: exactly 11,520 of 16! remain, all additive). By point 1 such a law cannot decide. So in this class **no law both lets a record decide and protects against every later use**. Something must stay out of reach: the partner bit of the consulted record, or a coin that scrambles it. In the pulse machine it flies away for ever.
