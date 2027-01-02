# Amendment to the plan's tests, 30 December 2026

Made during the round, after the first reports were sealed. It changes what "joint" means in test T5.

**Old wording:** each question has an allowed procedure, but no allowed procedure gives outcomes for both with the correct distributions. An outcome is a fact if two regions without common cells each give it.

**New wording:** no allowed procedure makes the *pair* (*x*, *p*) one fact. That is: at one moment, the same two regions without common cells each give both answers, correctly for all allowed starts of the record.

**Why.**

1. *Any function of any region* is the strictest reading. No reversible law with definite values in its cells passes it, because the present state contains the past. Quantum mechanics does pass it. So it is a real difference, not a triviality, and the report states the result for this reading separately. For a graded comparison we also need a milder test.
2. *x is a fact and p is a fact* asks too little for a joint answer. Spread a qubit over four cells (0 as 0000+1111, 1 as 0011+1100). Then *X* is given by two separate pairs of cells, and so is *Z*, but the pairs overlap. So even quantum mechanics would fail the old test. This was found by the participant for definitions before the results of the others were known.
3. The same happens in OI's additive law with half-known surroundings: on a closed 4×4×4 lattice with *q* = 3 both digits are facts at one moment, in overlapping regions. This is proved in Lean (`overlapping_facts`). By the old wording exclusion would fail there; by the new wording it holds.

**What the change favours.** It makes exclusion easier to pass. Results are therefore reported with both wordings where they differ. The main result, that there is no exclusion without a restriction on starts, doesn't depend on it.

**Correction after the critic's last check.** The first version of point 1 called the strictest reading trivial. That was wrong, for the reason now given there. The amended test is about *shared* answers: it doesn't exclude that one large observer has both.
