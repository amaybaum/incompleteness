# A. Report
Definitions: a, b = guessing advantages for A, B; c for C=A xor B. "Hidden" = no attainable device has any record of C. "World" = everything, including devices. Choice of device independent of the earlier world state (assumed throughout). No microscopic linearity, reversibility or finite size is assumed unless named.

## Answer
Ignorance alone is not enough. If the relation C is merely absent from the starting world, every law whatever passes that on, but then even the two ALTERNATIVE readings obey a+b<=1. For a+b>1 the relation must be written in the world and be kept unread by the law. When cells interact, that demand is very restrictive: it forces deterministic laws to be reversible and linear, in the model class below.

## Results
**R1 (NECESSITY; proved, Lean).** For alternatives, a+b <= 1 + c_world, tight. At a+b=sqrt2 the full state carries at least 0.414 advantage about a relation no insider can read.
**R2 (NECESSITY+SUFFICIENCY; proved, sufficiency in Lean).** Hidden <=> the signed difference D between "C=0" and "C=1" worlds lies in a subspace invariant under every device branch and invisible to every record. Holds for random, irreversible, nonlinear laws and any size. Survival under all laws <=> D=0.
**R3 (NECESSITY; proved, Lean).** Finite reversible world + blank protected cell + copy without back-action: copy the record, undo, read the other. Alternatives become joint, so a+b<=1 if C is hidden. Escapes: irreversible law, motion that cannot be undone from inside, or copying that disturbs.
**R4 (explicit laws; proved, search as check).** Fully known devices do NOT kill the limit at once: (a) irreversible law where reading A erases B; (b) reversible law on an infinite tape carrying B away. Both have a=b=1, C hidden, everything known at start. Closing the tape to a ring gives a=b=c=1 jointly.
**R5, UNEXPECTED (NECESSITY, SUFFICIENCY, conditional UNIQUENESS; proved, algebraic core in Lean, 1 and 2 cells enumerated completely).** Hypotheses: cells with four states (x,p); on each cell flips and exchange x<->p; exchange of cells; joint records of x-values; devices start x known, p uniform; at least one truly interacting reversible two-cell law on each pair; C=x+p of a system cell hidden at any number of cells. Then:
 - every deterministic law on any n cells is one-to-one and affine and preserves q=sum x_i p_i of differences. Two cells: exactly 1152 of the 16^16 maps;
 - a random or irreversible law is allowed <=> each branch preserves both the span of q=0 characters and the span of q=1 characters. Irreversibility must therefore inject randomness;
 - conversely all these laws together keep C hidden, with a=b=1.
 Without interaction 36 one-cell maps are allowed, including full resets; with interaction 8.
**R6 (NECESSITY+SUFFICIENCY; proved; one-clean-cell case computed).** In R5 a reset or device start is allowed <=> it is itself ignorant of all q=1 relations. One fully known cell gives a=b=c=1 jointly. UNEXPECTED: any fixed bias d per cell, however small, is amplified by about 1/d^2 cells to near certainty about C. The ignorance must be exact.
**R7 (PHYSICAL ENFORCEMENT; proved).** Random re-scrambling of p in device cells produces the needed start from any start. Finite-time approximate scrambling leaves a bias and falls under R6. A reversible law cannot create the ignorance exactly.

## Counterexamples and failures
- "Reset breaks the limit at once": false in general (R4), true with interaction (R5/R6).
- Enough total uncertainty (entropy): fails as a condition; an unrestricted exchange of a known x with an unknown p makes one cell fully known.
- One extra law on two cells: all 120 single exchanges of two states, 150 random bijections and 150 random maps tried each exposed C.

## Attack on R5
- The work is done by "C stays hidden". Nothing here explains why a law should have an unreadable direction; hiding is an assumption about law plus access, not a consequence of being inside.
- Four-state cells, sharp alternatives (a=b=1) and the exchange x<->p are put in by hand. Continuous cells are not covered.
- The model is a classical local one: it gives no Bell violation (G2) and is not quantum theory. R5 yields linear structure on states, not Hilbert space.
- Literature (memory only): R1/R2 close to known results on parity-oblivious coding and preparation contextuality, and to observability in control theory: known in spirit. The model of R5 is close to Spekkens' toy theory and real stabiliser operations: known. Deriving reversibility and linearity from a hidden relation plus one interaction: don't know. R6 amplification: probably known as resource distillation.
- Lean covers: R1 for finite lists, R3, invariance => hiding, the lemma "q of differences kept + onto => additive" at any size, and the one-cell list of 256. Not in Lean: projector argument, R6, the two-cell enumeration (exact integers, Python).

## Next step
Repeat R5 with sphere cells (G3) or general convex cells: require one interacting law and one relation hidden from all insiders, unsharp alternatives a+b>1, and ask whether the largest compatible set of laws is the quantum one (candidate: real quantum theory with y as the hidden component).

Files: BFS.md, PROOFS.md, A.lean, B.lean, check.py, rigid.py, shift.py.
