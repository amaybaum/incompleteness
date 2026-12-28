# Complete experiments without an outside hand

Question: can one uniform law run the whole cycle, that is record, stable memory, transfer, reading, a decision that depends on the record, action, return, and reuse?

## What is impossible

1. **An additive law cannot decide.** If every tick is an additive map plus a constant, the effect of a change never depends on any other prepared bit. No additive register can hold "h if c = 0, r if c = 1". Lean: `LinearGate.effect_independent`, `no_choice`. The XOR lattice rule used in earlier work is of this kind, so in it nothing inside can choose.
2. **One-to-one steps on two bits are not enough.** All 24 one-to-one maps of two bits are additive up to a constant. Lean: `LinearGate.perm_two_bits_affine`; `perm_three_bits_not_affine` is the control. A decision needs a step on three bits, or richer cells.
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

## One rule that does both

A third machine joins the two. Its rule is uniform, local and one-to-one; its pulses carry no program. Six kinds of fixed site tag act on resting and moving cells: nothing, two mirrors, a turn (exchange the two bits), a memory site, and a *door*, which sends some movers another way if the record on it says yes.

| One run | |
|---|---|
| Pulses, sites, period | 7 timed pulses, 15 tagged sites, 38 ticks |
| Decision | the record goes to the door. "No": the recorder flies away for ever. "Yes": it is sent back and undoes its own trace |
| Renewal | every run starts with fresh pulses; all 64 sequences of three runs come out right |
| Knowledge | at no tick does anyone within reach know both bits of a cell |
| Quantum calculation | the final readings agree, signs included, for all four inputs |
| Controls | leaving out any pulse, a door always open or never, no act-back: wrong results |

**The balance need not be put into the supplies.** If each supply first touches one fair, fresh cell of the surroundings that is never caught again, its state is balanced afterwards, even if both its bits were known before. Three limits:
- The rule brings balance in; it can't create it. With the used surroundings included, nothing has changed.
- m cells of the surroundings can balance at most 2m supplies.
- The surroundings needn't be perfectly fair: after k contacts with independent cells of bias δ, the bias left is δ^k.

**What must stay out of reach.** A critic, who programmed the rule from its description, confirmed the machine and refuted a stronger claim, that "used surroundings are never caught" is enough by itself. If a balanced supply rests at a door and a later probe reads its other bit, both bits are known although no used surrounding has come back. So two things are needed: the used surroundings are lost, **and** the partner of every consulted bit is scrambled or never used again. An observer who brings known recorders and avoids the surroundings keeps prohibited knowledge for ever. "Fair surroundings" is the balanced start moved outside, not an explanation of it. With a remaining bias δ certain knowledge stays restricted, but good guesses still exceed the quantum limit, by up to about δ².

In short: *balance and safe decisions have one source, an unknown outside that doesn't come back; both supplies and consulted records must meet it.*

**Still prepared by hand:** the layout of tags, the timing, streams of independent cells that aren't fully known, and an open way out for the waste. OI gives an outside that the observer doesn't hold. It doesn't give its independence, nor its loss.

## Protection and decision pull against each other

In worlds of bit cells, a one-to-one law on at least two cells that keeps *every* balanced state of knowledge balanced is additive (paper; for two cells confirmed by going through all maps: exactly 11,520 of 16! remain, all additive). By point 1 such a law cannot decide. So in this class **no law both lets a record decide and protects against every later use**. Something must stay out of reach: the partner bit of the consulted record, or a coin that scrambles it. In the pulse machine it flies away for ever.
