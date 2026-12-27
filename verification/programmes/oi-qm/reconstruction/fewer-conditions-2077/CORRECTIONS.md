# Corrections of round 2 (first returns and sealed notes stay unchanged; this list governs)
| No. | Where | Wrong or too wide | Correct | Found by |
|---|---|---|---|---|
| 1 | R1/PROOF.md, "one condition does the work of three" | misleading | NC has three clauses with three separate jobs: "nothing" replaces connectedness, "turn" is C* itself, "reflection" removes exactly the real pair. Full NC equals local tomography for the numbers that matter, once a non-local law exists | K1 |
| 2 | R1/PROOF.md title sense "NC instead of C*" | C* is contained in NC | say "C*, extended from turns to every law that looks like a one-cell law" | K1 |
| 3 | C/PROOFS.md Theorem 1 | "t -> g·(turn)·g^-1 is non-local" for any turn | for a suitable turn (CZ leaves turns about z local) | K1 |
| 4 | C, C4 "reversibility derived" | too strong | given that the pair is fixed by joint local readings, lasting joint sharpness is EQUIVALENT to "products are available and the recurring contact is reversible". It's an operational test, not a weaker premise | K1, K2 |
| 5 | C, C4/C5 | unstated | the contact must act on the pair's state alone (no memory elsewhere); all pairs of sharp directions; unlimited number of steps | K1 |
| 6 | C, "numbers that matter" | undefined | the smallest space of readings that contains the joint local readings and is kept by all laws | K1 |
| 7 | R2/PROOF.md (Ia),(Ib) | presented as principles | they follow from (Ic) and the outcome certain exactly at one state; delete | K2 |
| 8 | R2/PROOF.md step 5 | "g(K1xK1)g^-1 not in H0xH0, so G0 is non-local" is false (d=4, reflection of cell 1) | K2's repair: g permutes the simple parts of a local G0, V1 goes to V1 or V2, so g is local, against (IIIa) | K2 |
| 9 | R2/PROOF.md | unwritten premises | both cells of the same kind; one-cell laws act on that cell only; joint readings without order effects; "one-cell symmetries" in (IIIa) means all turns and reflections, allowed or not; contact affine; finite dimension | K2 |
| 10 | R2/PROOF.md, "each principle is needed" | clause by clause | necessary only as four blocks; whether transitivity is needed beside the certainty clauses is open | K2 |
| 11 | B, B2 "balls of every dimension without C*" | at d=3, N=2 this is the qubit pair, where C* holds | "without demanding C*" | K2 |
| 12 | B, Theorem J | unstated | "perfectly distinguishable" refers to all affine functions with values in [0,1]; continuous turns; d=4 is excluded by the algebra, not by counting | K2 |
| 13 | CO/REACTION.md | AR "at first order" | true for laws and one-cell states; state by state it fails for qubits too. E found the same idea independently and in a stronger form (no C*) | K2 |
| 14 | R0/Second.lean `no_reaction` | looks like a result | true by definition | K2 |
| 15 | E, T-E2 "replaces three premises" | too wide | replaces C* and readable energy; the non-local law is contained in OWN (absorbed, not saved). State: G connected; "no further number that influences joint readings"; up to the orientation of one ball | K1 |
| 16 | E, T-E3 | composition premise unstated | the energy map must be given for ALL laws of the N cells, with values in the N-fold joint local readings; pair laws leave the rest alone also given joint readings on the rest | K1 |
| 17 | E, T-E4 | unstated | products depend affinely on each factor; turns available; conclusion only d=3, not the complex pair | K1 |
| 18 | E, T-E5 | unstated | the system's own laws stay available beside the switch; the reading is fixed up to a constant; "every motion can be switched" is a strong premise | K1 |
| 19 | E, summary of energy | -- | "found from JOINT LOCAL readings" does the job of C*; given the rest, the energy premise is equivalent to local tomography. A saving in number, not in strength | K1 |
