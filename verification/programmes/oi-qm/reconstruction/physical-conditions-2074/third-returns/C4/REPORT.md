# C4 - report. Do undoable records supply the remote choice?
**Answer.** Not the three-member one, and it isn't needed. An undoable record plus waiting gives turned TWO-member choices. The device's records become affine because A's roundness is transferred through the pair. One combined theorem results, with an arbitrary device, and it gives CHSH=2sqrt2 exactly for perfect undoing.

## Combined theorem (SUFFICIENCY; proved, not yet checked by a critic)
Premises:
- **W** waiting (R1): two numbers fix every reading of A, also given records made elsewhere; one law; lasting sharpness; real alternatives. Used only through its conclusion: A's states form a disc with sharp in-between readings.
- **L** local joint statistics fix the pair and don't depend on the other side's choice; processes respect mixtures.
- **R** the two certain states of A are recorded without error and left intact.
- **U** one process, usable also on a fresh A beside the device, restores those two states and returns the alternative states x+, x- with length V.

Conclusion: **2 sqrt(1+V^2) <= max CHSH <= 2 sqrt2.** Any V>0 breaks the Bell limit; V=1 gives exactly 2sqrt2.
Nothing is assumed about the device: no ball, dimension, affinity or in-between readings. The needed second device record is constructed: fresh A in state x±, run the undoing, read x.
With record error eps and restoring deficit delta: CHSH >= 2 sqrt((1-2eps)^2+(V-sqrt(2delta))^2). Example 0.02, 0.02, V=0.9: 2.376.
This strengthens B2's Theorems 1-3 where A is a disc: arbitrary device, V instead of t, better error terms.

## Other results
1. **Question 1.** Undoing forces a second two-member choice; waiting turns it. Three-member choices need a genuine three-outcome reading of A, which none of the premises supplies.
2. **Question 2 as posed: refuted.** Coins between settings add no constraint (silence is linear). Explicit world: all turned sharp two-member choices, all silent, odd device records, S=4.
3. **UNEXPECTED: transfer (proved).** For every record f of the device, P(f and X_t=±) is affine in the direction of X_t, because A's state given f is again a state of A. So premise (a) of C3 passes from A to the device's remotely reached states. The S=4 world is excluded by W, not by silence.
4. **Independence (argued from explicit worlds).** Dropping in-between readings (bit cells), two numbers (clock hand), L (memory-key world) or U (read-and-copy) each allows S<=2. The premises are consistent: real qubits with the controlled flip, exact check.

## Attack: is anything assumed twice?
- **Silence** is not a separate premise; it is inside L. C3's principle (silence plus triples) and W+U are alternative routes. Using both would count twice.
- **"Two numbers" contains C3's premise (a) for A**, including readings through devices and after records elsewhere. Read narrowly (direct readings of an isolated A) the theorem fails: S=4 world above. So indistinguishability of ensembles is assumed once, at A, and transferred. It is not derived from incompleteness.
- **U on x± is preserved coherence** (K1's objection stands). It is measured by V, and CHSH is a function of V: the theorem converts one-system fringe visibility after undoing into a Bell value. It locates, and doesn't create, the quantum feature.
- **L is strong**: real qubits as a full theory violate it (a locally invisible number YY exists). The theorem survives as T and undoing need only local statistics, but composing further pair motions would need that number.
- U demands that the undoing also acts on x± beside device states b±. That is natural for a device that can't "know" where A came from, but it is used essentially.
- No hidden law delivering W, L, U together is shown: ENFORCEMENT open. By the lower bound such a law can't be Bell-local; and by the damping argument in R1 (unchecked) no finite time-independent world meets W exactly.

## Literature (from memory)
Qubit case (undone fringe visibility gives entanglement, CHSH 2sqrt(1+V^2)): known. Disc plus arbitrary device: don't know. "Entanglement-breaking operations can't be undone": known in spirit. Transfer of affinity by conditioning: known idea (steering, no-signalling composites).

## Failures
- Hope that undoable records produce triples, so that silence alone gives the click rule: not supported; premises are met with two-outcome readings only.
- Hope to dispense with the roundness of A: bit cells forbid it.

## Standing
Paper: theorem, error form, transfer. Lean (C4.lean): only the CHSH form, coin linearity and one numerical instance. check.py: exact model check (error table numeric).

## Most valuable next step
Weaken W: derive "two numbers also given records elsewhere" for A from a limit on insiders' records (what law keeps the higher data of A out of EVERY device?). That is now the single place where the quantum click rule enters. Second: have a critic check step 3 of the theorem and R1.
