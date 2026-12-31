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
| 20 | D/PROOFS.md D4(b) | "exactly n quantum bits" with composition as stated | false as worded: a three-cell world with exact pairs and extra states (rho, nu). True if pair readings combine linearly with readings elsewhere on every state, or if all states come from products | K2 |
| 21 | D/PROOFS.md D2 | "n cells" | needs n >= 2; for one cell a counterexample exists | K2 |
| 22 | D/PROOFS2.md E1 | "only non-negative readings, so it is a pair state" | must be a premise: given a result on cell 3 the pair is in an allowed state (true for the pairs of Theorem J) | K2 |
| 23 | C, R3: constants d+2 | weak | d^(-D) holds: total loss at most 15 ln 3 = 16.5 for d=3 | K2 |
| 24 | K1's NC0, one clause | one clause isn't enough | two clauses: (1) a law that changes no joint local reading of any state does nothing; (2) a turn of one cell changes no further number (this is C*) | K2 |
| 25 | R5/PROOF.md P4 | time left open | "at every time" belongs in the text; all interactions are contacts of two cells; no other contact touches the pair between the steps counted in P3; trace rule for the available readings; n >= 3 | K2 |
| 26 | R5/PROOF.md, list of consequences | sounds like extra results | it's ordinary n-qubit theory | K2 |
| 27 | R4/PROOF.md | unstated | the inverse gates are allowed too; one-bit turns continuous; local tomography for all n bits | K1 |
| 28 | R4/PROOF.md (b) | open for a gate on three or more bits | also suffices for three-parameter bits (K1's argument, no second critic) | K1 |
| 29 | coordinator's message of 21:38 UTC, "left as a conjecture" | too short | the conjecture is settled for qubits only, as a corollary of published theorems; systems of higher dimension stay open | K1 |
| 30 | round 1, result 19 | selection of the complex pair by readable energy | not needed if pairs are fixed by joint local readings; its core is contained in Barnum, Müller, Ududec, Lemma 34 | L |
| 31 | round 1, section 6.7 and result 21 | "no earlier version found" | the quantum case follows in one line from Cheng and Hall (1610.09302); hidden pair numbers with ball cells were studied by Dakić and Brukner (1307.3984) | L |
| 32 | R6/PROOF.md | reading of the world | it's ordinary quantum theory of (m+1)-level systems read through only 1+2m of their numbers; the contact may even be continuous; it shows that free turning is needed for the number three, not for quantum theory as such, and not that ALL turns are needed | K1 |
| 33 | B/PROOFS2.md Theorem CP | unstated | the map is defined on products only and need not compose; partner laws act the same on readings combined with the other cells; ordinary quantum partners are assumed | K1 |
| 34 | B, Theorem M | one premise named | needs two: C1p given results on the partners, and OP including "do nothing" and mixtures. Together they are equivalent to local tomography of the pair | K1 |
| 35 | D/REPORT3 "Consequence"; R5, last section; K2/VERDICT4 on 2.20 | incomplete | in the real case a pair premise about states allows one-sided contacts; three cells can then generate only 7 of 28 directions. Needed: each contact usable with its cells exchanged, or a contact that records (R7/ADD). K2 had overlooked it. The complex case is untouched | K1 |
| 36 | D/REPORT3 Theorem R | group | SO(2^n) only, never O(2^n), for n>=3: pair laws have determinant +1 there | K2 |
| 37 | D/REPORT3, three questions "with tolerance" | too strong | the questions must be sharp: in a disc, questions with visibility 0.9 imitate a third direction. It tests for a third number, it doesn't explain it | K2, K1 |
| 38 | D/REPORT3 "fewer" | wording | real or complex for all n without local tomography is already a result of Hoehn and Wever from other premises; only the route can be new | K1 |
| 39 | R7/PROOF | side remark | "(Q) makes the body smooth" isn't proved and isn't used (strictly convex and centrally symmetric follow) | K1, K2 |
| 40 | R7/PROOF | entries | fresh partner cells available and in contact; reading the partner doesn't change the cell; "no continuous law is assumed" in place of "no continuity": the continuum of questions sits in (Q). Finitely many generic questions are enough (both critics, same idea) | K1, K2 |
| 41 | R7/PROOF, consequence | scope | recording contacts don't select three: irreversible worlds exist in every dimension, even without entanglement; three comes from reversibility. "Nothing covert" must also cover procedures with a fresh partner | K1, K2 |
| 42 | R8/PROOF | entries | "off" must hold for the whole linked pair, records also given the partner's result; hidden numbers are deviations from the span of products; every dimension other than two and three is excluded by reversibility through result 18, not by records | K1 |
| 43 | K1/VERDICT4, "one insight in four wordings" | limits | doesn't apply to R8's premises: the real pair satisfies them, so they aren't local tomography in other words | K1 |
| 44 | L/REPORT3 | "pure pair states are fixed by their joint local statistics: not found" | known: Chiribella, D'Ariano, Perinotti 0908.1583, Def. 33 and Lemma 17. For pure pair states it also implies that a sharp cell is unlinked (Lemma 19) | L |
| 45 | statements of the two-theory result | novelty | real or complex without local tomography is known as an end point also from Tull 1804.02265, Cor. 9.3 (purification, dagger structure). Only our route can be new | L |
| 46 | C/REPORT4, Theorem 7 | gap | the contact squared is used after one-cell corrections; those corrections must be allowed laws. Theorem 8 isn't touched: D has a shorter proof that avoids it | D |
| 47 | C/REPORT4, Theorem 8 | premise to name | the same partner state must be neutral for both contacts | D |
| 48 | R8, 1.27 | statement | records need only be stated for a free cell: "a pair stays a pair" and "nothing covert" give the rest. For an even number say "all hidden numbers are odd", not "exactly" | K2 |
| 49 | R9/PROOF, step 4 | missing step | that the partner's answer agrees with the cell's answer for EVERY input: "they disagree" has probability 0 at a and a', so at c, so everywhere | K1 |
| 50 | R9/PROOF, linked pairs | entries | "linked to nothing" also for a sharp partner beside a pair; the contact acts in the ordinary way given results on cell 2 | K1 |
| 51 | R9/PROOF, "to be checked" | answer | that some start state makes no record doesn't follow from the rest: exact counterexample with real bits and pair laws of determinant one | K1 |
| 52 | THEOREM, first draft, step 6 | gap | the contact must be undoable also while the cell is linked; products go to products by principle 3, not by visible statistics | K1, K2 |
| 53 | THEOREM, first draft, step 8 | gap | principle 5 shows that hidden many-cell numbers never influence joint local readings, not that they are absent. Repaired by induction with step 6 | K1 |
| 54 | THEOREM, first draft, steps 1 and 7, frame | wording | circular argument for the fixed centre; discrete case spelled out; why the body isn't larger; affine for linked systems beside fresh cells; antiunitary contacts on a tree | K1, K2 |
| 55 | B/REPORT4, K2/VERDICT9: principle 4 follows from the others | too wide | both proofs treat recording contacts only. It holds if every contact can be undone and indistinguishable states count as the same; open otherwise | K1 |
| 56 | THEOREM, second version, step 6 | merging error | "cell 2 stays sharp" can't be repeated for all remaining cells; replaced by "cell 1 is sharp" | R |
| 57 | assessment draft | frame incomplete; premises missing for result 48 and the three-question test; "not in Lean as wholes" misleading; known derivations of round cells missing | corrected | R |
| 58 | E/REPORT4, toy bits | scope | they meet the principles read for their six sharp states; the Bell argument needs readings that act only on their own cells, and hidden states of pairs or of the whole aren't excluded | D |
