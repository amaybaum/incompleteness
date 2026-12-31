# A6. Report
**Y1 (proved).** Every one-cell motion has a conserved non-constant reading iff d is odd. "Exactly one", or "assigned by one rule in every turned frame", iff d=3.
**Y2, UNEXPECTED (UNIQUENESS; proved on paper, identities checked exactly, final inequality in Lean).** The literature theorem isn't needed any more. A direct proof for balls with all turns, C* and one non-local reversible law: d>=4 impossible, d=3 the complex two-qubit pair, d=2 the real one (A5).
**Y3.** So A5's premises + E in its weakest form => complex pair.
**Y4 (counterexamples).** E for cells doesn't imply C* (label world with full qubits), reversibility (loss of phase) or sharpness. Weak E for pair laws holds in the real pair too, so it gives no local tomography. Only the frame-independent form ("the generator itself is a reading") excludes the real pair; whether it implies C* is open.
**Y5 (waiting; proved).** R1's disc and E contradict each other: with E, the cell has a third number that waiting never shows. Waiting + E gives a body of revolution. One further reversible one-cell law that changes the energy reading makes it a ball with all turns. So "two numbers" can be replaced by "two numbers shown by waiting, plus energy".

## Premises for the complex pair
Lasting sharpness and alternatives under waiting (T2-T4); waiting shows two numbers and conserves one more, and these fix the cell; one reversible one-cell law changing that energy; separate action on linked cells, products, joint readings; C*; one non-local reversible law; composition.

## Attack
- E is assumed, not derived from being inside. "Nothing beyond energy and the two shown numbers" is still a count.
- E used for d=2 against 3 only decides between two worlds; the heavy premises are C* and the turns.
- Y2 is unchecked by others and uses A5 Theorem B.

## Literature (memory)
Barnum, Mueller, Ududec (2014): energy observability as a postulate; with classical decomposability, strong symmetry and no higher-order interference it gives complex quantum theory for single systems. E is their idea (earlier: dynamical correspondence, Alfsen-Shultz). Two-qubit uniqueness for d=3 and exclusion of other d under local tomography: Masanes, Mueller and co-workers, de la Torre et al. Possibly new: C* instead of local tomography or a count, the real/complex pair as the only two outcomes, and Y5; I don't know.

## Next step
Three cells for d=3 under C*, and an independent check of Y2.
