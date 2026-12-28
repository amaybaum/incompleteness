# Check of E/CAPACITY.md (critic: D)
Derived first, then read. By hand; no programs.

## Verdicts
- **Theorem with S: right.** For n>1, (Q) is used cell after cell, so "also beside linked cells" is needed. Condition 3 isn't used: (Q) already supplies the record.
- **Theorem with A: right.** Shannon's sum of channels: each perfect letter counts 2⁰, so log₂(2ⁿ−1+2^C). C>0 as soon as the two outcome distributions differ. No feedback is used. Recorders start known and carry no message, so they needn't be counted. X must be a state of the n counted cells only.
- **Is (Q) secretly "no memory"? No.** Three-level cells with a two-answer question obey (Q) and have memory.
- **Is (Q) needed? Partly answered.** It doesn't follow from condition 2 and S: a square cell meets both, yet "surely yes" is a whole edge. Whether condition 3 could replace (Q) stays open.
- **Noisy-sign world: right.** Contacts leave signs alone, the comparing law is linear and acts alike beside any group, and replaced cells get fresh signs. For P: each comparison has a chance at least (1−λ)/2 whatever the signs, and uses its cells up. So signs never turn "possible" into "impossible", also for limits of laws.
- **Pair with |h|: right**; 3q(σ) ≥ q(ρ) reduces to 7−p ≥ 3−3p, p=tr ρ². It is a set of states, not a world.

## Does OI give a finite capacity?
Only this: N hidden states per cell, if later answers depend on nothing else, give at most log₂N bits. Exact quantum bits rule out finite N anyway (`WHOLE.md`).

**The exact gap.** S needs two things: capacity is reached (i) by *one question* and (ii) *without error*. "Finite" gives neither. The noisy-sign world shows that certain capacity and long-run capacity differ. Two isn't essential: with k answers and the bound kⁿ the proof is the same. So the premise is: **no code does better than asking e on every cell.**

## Closing it by a unit?
**No.** If the cell's capacity is called 1, e may carry less than 1. That e carries all of it is the claim itself.

**A better-looking reason, and why it fails.** Suppose no preparation of n cells can be spread over less than the share 2⁻ⁿ of the whole's hidden states. A one-to-one law keeps this, and S follows in one line: Σ chance(i|Xᵢ) ≤ 2ⁿ·Σ share(i) = 2ⁿ. Even (Q) isn't needed: "surely yes" must fill exactly half, evenly.
But **quantum bits forbid it.** Each sharp state u would be even on one half of the hidden states; let f_u=±1 mark that half. Quantum chances give mean(f_u f_v)=u·v. Then f_u is linear in u, so at 45° it equals (f_x+f_y)/√2, with values 0, ±√2: contradiction. ∎
So S can't come from an even spread over hidden states. It must limit what *insiders can reach*, and OI gives no such limit yet.

## Changes
Drop condition 3 from the theorem; give the gap as above; add the square. Headline: "one cell known, the rest not" is still open, so condition 1 isn't replaced.
