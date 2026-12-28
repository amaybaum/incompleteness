# K1, seventh round: local tomography from R1 to R5
**Verdict: the theorem is right.** I couldn't refute it. I proved it before opening TABLES.md, with the same idea. Step 2 can be replaced by one line that needs neither step 9 nor any table. Paper only.

## Attempts to refute
|World|What goes wrong|
|---|---|
|Idle sign of a pair or of a whole group|a sharp cell carries it too: R2 fails|
|Orientation tag (each pair ordinary or partly transposed; the algebraic "M₄⊕M₄" composite)|product states exist in both sorts: R2 fails. Gluing the sorts on products removes the tag, since products span everything|
|Sign tag that vanishes when any cell is sharp (pair or three cells)|passes R2; killed by the proof below|
|Fermion-like signs|a law that does nothing to a free cell, but flips the sign of a linked one: the same|
|Real quantum bits with references|sharing is needed for separate cells: the bilinear product or R2 fails|
|Quaternionic cells|five numbers; excluded by m≤3|

## My proof
Let S_x, S_y, S_z be half turns of cell 1, J their product. J does nothing to a free cell.
1. Let a recorder decide: beside any rest, G(X⊗w)=X⊗w and G(X⊗w')=JX⊗w'.
2. *Free cell y, sharp:* G(y⊗w)=y⊗w and G(y⊗w')=y⊗w'. So G leaves y⊗c alone. In G(y⊗r) and G(y⊗r') cell 1 is then in y (extreme), so by R2 G(y⊗r)=**y⊗s**, with s sharp, as G can be undone. s doesn't depend on y: y⊗s(y) is linear in y; from x+x'=y+y' with x, y, y' independent, s is the same for all four.
3. *Linked cell:* the recorder's own state is the same, s. By R2, G(X⊗r)=X₁⊗s and G(X⊗r')=X₂⊗s'. Their sum is X⊗w+JX⊗w'. The ŵ part gives JX=X.
4. J=−1 on hidden numbers. So there are none. ∎

## TABLES.md line by line
- **Step 1: right.** A⁻¹ is a law beside R: run the undone contact with a fresh recorder in w; it ends in w, so it is unlinked.
- **Step 2: right,** but longer than needed. Use my step 2 instead. Step 9 and "S=3" then drop out of the whole proof. Lean's item (a) isn't needed.
- **Step 3: right.** "Same marginal" is the frame rule for contacts with R left unread. "Unlinked" is used for the recorder against (cell 1 *and* R) together. ŵ and ŝ are independent, since readings separate a cell's states.
- **Step 4: right, and here the induction matters.** With D the recorded and forgotten cell, DX = a⊗Y+a'⊗Y', where Y is the state of R after "yes". For hidden X all single-cell readings of Y vanish. Y=0 follows only if R itself hides nothing: the induction hypothesis. Then S=2D−1=−1. R may be any group.
- **(ii):** right, by my S2. **(iii):** right; it says no more than (i).

## Is it local tomography in disguise?
**No, but R2 carries it.** Real quantum bits obey R2, hidden links included, and have no LT. So R2 isn't LT. It does two things: it forbids idle tags outright, and it turns "the recorder looks untouched" into "nothing happened". Without its hidden part the theorem is false: the idle sign.

**What is enough.** R4 and R5 serve only to give m=3 and blank starts. R2 is needed for single cells and recorders only. So:
> *If a cell has three numbers and every sharp question an undoable record with a blank start, boundary states are unlinked, and contacts act beside others as alone, then local tomography holds.*

Together with round 6: *at most three numbers, boundary states unlinked, one question, one gradual undoable record with a quiet start other than a, a′ ⇒ n quantum bits, without R6.* (For a=±w this isn't shown.)
General rule: *whatever can be decided by a cell, and does nothing to a free cell, does nothing to a linked one.* So "nothing covert" is a theorem.

## Relatives (from memory)
- Aharonov and Susskind: a full turn of a spinor becomes visible once something decides whether it happens. Here σₓσᵧσ_z=i turns the recorder by a quarter.
- Phase kick-back; Lee and Selby's general version; "no information without disturbance".
- Barnum and Wilce on LT and Jordan structure: the natural place to look for this result. Search before claiming novelty.

## Objections
Exactness everywhere; an ε version is open. R2 for hidden links can't be tested by single-cell readings. "Acts as alone" is unexplained, and now carries more.
