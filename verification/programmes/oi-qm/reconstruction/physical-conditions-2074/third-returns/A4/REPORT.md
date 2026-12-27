# A4. Report
Accessible states only. No microscopic reversibility, linearity or finiteness assumed. Finite dimension of the accessible body is assumed.

## R1 checked
Correct line by line, one gap in its consequence: T1-T4 for single cells don't say that waiting apart keeps the pair number Y. Explicit example in PROOFS 0. Repair: ask that Y's extreme values also stay reachable while the cells wait apart (S3), and that cells can wait independently.

## Results
**W1, UNEXPECTED (NECESSITY; proved on paper, second-order formula checked exactly).** Disc cells, pair = joint local statistics + one number. A contact runs by one unchanging law, possibly random and irreversible. Condition S2: for every two local readings and every time there is a state for which both are certain after that time of contact. Then either the contact is reversible on the WHOLE pair body, or it acts on product states only as local rotation and correlates nothing.
So a contact that correlates and keeps joint local sharpness must be reversible. Reversibility is derived.
**W2 (UNIQUENESS; follows from R1, W1, A3).** T1-T4 per cell, independent waiting with S3, exactly one further pair number, one correlating contact with S2 => the pair is two real qubits and CHSH reaches 2 sqrt2. No reversibility premise is left.
**W3 (NECESSITY; proved).** With no further number (local tomography), disc cells admit no correlating contact with S2, irreversible ones included.
**W4 (counterexample; proved).** Keeping only SINGLE local readings sharp isn't enough: in the real pair let |11> decay to |00>. Every single reading stays sharp for ever; the contact is irreversible, reversible only on a real three-level body.
**W5 (more further numbers; computed exactly, one case proved).** Disc cells inside complex theory: contacts with k=1,4,5,6,7 further numbers. UNEXPECTED: k=4 (contact y⊗y) is reversible, non-local, correlating, and all its states have |CHSH|<=2. So "exactly one" can't be dropped, not even for Bell violation.
**W6 (reason for the minimum; argued, only within the family of W5).** Condition C: after any contact and a reading on its partner, a cell's behaviour towards fresh cells is still fixed by its own two numbers. All cases k=4 to 7 break C, k=1 obeys it. So "exactly one" may be a consequence of "two numbers per cell" applied after contacts. General proof open. k=2,3 not found, not excluded.
**W7 (three cells; UNIQUENESS; paper + Lean).** If three-cell states are fixed by joint local statistics and pair numbers combined with readings of the third cell, 64 sign choices remain for the pair laws. 63 give negative probabilities (witnesses verified in Lean). The rest is exactly three real qubits. No extra freedom.

## Counterexamples to weaker versions
- Contacts that only erase Y exist on thin bodies, but correlate nothing (case b of W1). On the full real pair erasing Y alone is impossible: it makes a Bell state negative.
- Erasing only correlations is excluded by S2.

## Attack
- S2 is strong: "both local readings can still be made certain, after any time". It amounts to: every product state can be reached at every time. Reversibility then comes from finite dimension + compactness; that step is mathematically simple. The new content is that the leftover direction can't carry interaction.
- S2 is exact and for all times. An observer can check it only approximately and for finite times. No robust version proved; slow damping would satisfy S2 approximately for long.
- Contact switched on and off from outside: an unchanging total law would have to contain the switch.
- "Two numbers per cell" (T1), finite dimension, "one further number": counting assumptions. T1 is what excludes the classical clock hand.
- Three cells: the clause that a law local on one cell acts so also on its links to the third cell is an extra locality assumption. SO(8) generation is quoted, not proved.
- The result is accessible real quantum theory; nothing here derives it from ignorance about hidden states, and any full world behind it violates Bell locality.
- Literature (memory): splitting of bounded semigroups into reversible and dying part: known. Similar "asymptotic subspace" results for quantum channels: known. W1 as a derivation of reversibility: don't know. W3: known for reversible laws. W5 k=4, W6: don't know. W7: real theory's "bilocal tomography" is known (Hardy-Wootters).
- Lean covers only the 63 witnesses of W7. W1 to W3 are paper proofs, unchecked by others.

## Next step
Prove or refute W6 in general: does "two numbers per cell, also after contacts" force exactly one further pair number? Then no counting assumption about pairs is left. Second: a robust W1 with finite time and small error.

Files: BFS.md, PROOFS.md, a4.py, mk.py (writes A4.lean), A4.lean.
