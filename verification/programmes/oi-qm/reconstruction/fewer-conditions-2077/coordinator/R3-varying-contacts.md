# Contacts that vary from step to step (coordinator, 21:35 UTC; answer to K1's objection "memoryless")
Setting: d-balls, products, pair fixed by joint local readings, body B of dimension D=(d+1)^2-1. Contacts Phi_1, Phi_2, ...: affine maps of B into B, irreversible allowed, may all be different, chosen by anyone or anything; only: each acts on the state of the pair (no memory held elsewhere).
Premise at step N: for all sharp a, b some start state makes both certain after Phi_N...Phi_1.
**Claim.** |det Phi_1| · ... · |det Phi_N| >= (d+2)^(-D) (linear parts). So:
 (a) if the premise holds at all N, the infinite product is at least (d+2)^(-D): total loss, sum of ln(1/|det Phi_i|), is at most D ln(d+2) (d=3: 15 ln 5 = 24.2) however long the pair is used;
 (b) for every q<1 at most D ln(d+2)/ln(1/q) steps have |det| <= q;
 (c) a contact that occurs again and again without end is exactly reversible (|det|=1, so Phi(B)=B);
 (d) for contacts taken from a compact set the later ones approach reversible ones.
Proof. The final body Phi_N...Phi_1(B) contains all products (one pure cell => product), so their hull, which contains B/(d+2) about the centre (C, Theorem 3). Volumes: vol(Phi_N...Phi_1(B)) = prod|det| vol(B) >= (d+2)^(-D) vol(B). (a),(b) follow since each |det|<=1 (a map of B into B can't increase its volume). (c) if |det Phi|<1 occurred infinitely often the product would be 0; |det|=1 and Phi(B) in B closed, equal volume => Phi(B)=B, and Phi is one-to-one. (d) continuity of det. QED
So "the same contact in every step" isn't needed: with C's Theorem 1, one contact that recurs without end, isn't made of one-cell symmetries and exchange, and doesn't spoil lasting joint sharpness => complex pair.
What stays: no memory outside the pair. With an environment that remembers, the pair plus environment is the system to which this applies.
# Where the premises stand after K1 (accepted corrections)
- "lasting joint sharpness" and "reversible" are equivalent for a recurring contact once local tomography is given: an operational form of the premise, not its removal.
- NC0 ("a law that looks like nothing or like a one-cell turn in all joint readings does nothing else") + one non-local law, no connectedness => real pair or complex pair. NC0 is strictly weaker than local tomography. This is K1's sharpening and the better statement.
- The choice between real and complex needs one more fact. Known alternatives, each sufficient given the rest: local tomography; NC for reflections; C* for a cell beside a pair (D3); a random turn of one cell cuts every link (B); a conserved additive energy found from joint readings (E2); no action without reaction (E4); every one-cell motion conserves some reading (round 1).
