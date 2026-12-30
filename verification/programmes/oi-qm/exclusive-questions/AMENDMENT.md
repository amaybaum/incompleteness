# Amendment to the plan's tests, 30 December 2026

Made during the round, after the first reports were sealed. It changes what "joint" means in test T5.

**Old wording:** each question has an allowed procedure, but no allowed procedure gives outcomes for both with the correct distributions. An outcome is a fact if two regions without common cells each give it.

**New wording:** no allowed procedure makes the *pair* (*x*, *p*) one fact. That is: at one moment, the same two regions without common cells each give both answers, correctly for all allowed starts of the record.

**Why.**

1. *Any function of any region* is too weak. The record itself, or the ball around it, always gives both digits. By that reading every classical world would be compatible for a trivial reason.
2. *x is a fact and p is a fact* is too weak as well. Spread a qubit over four cells (0 as 0000+1111, 1 as 0011+1100). Then *X* is given by two separate pairs of cells, and so is *Z*, but the pairs overlap. So even quantum mechanics would fail the old test. This was found by the participant for definitions before the results of the others were known.
3. The same happens in OI's additive law with half-known surroundings: on a closed 4×4×4 lattice with *q* = 3 both digits are facts at one moment, in overlapping regions. This is proved in Lean (`overlapping_facts`). By the old wording exclusion would fail there; by the new wording it holds.

**What the change favours.** It makes exclusion easier to pass. Results are therefore reported with both wordings where they differ. The main result, that there is no exclusion without a restriction on starts, doesn't depend on it.
