# C, third stage: how much turning freedom selects the number three
Files: check3.py (exact fractions). No Lean this time. Paper, not criticised. All statements about gates are for the contact type of T_m; arbitrary gates are open (last section).
Setting: balls, all products and all sharp readings, k=0. Cell vector (z,x). Contact g=g(z,J;w,J2), "reads axis z on cell 1 and w on cell 2": 1,z1,w2,z1w2 fixed; x1<->x1w2; x2<->z1x2; x1x2->(Jx1)(J2x2). Cells may have different sizes d1, d2. H = one-cell laws, any set, finite allowed.

## Theorem 5 (sharp answer). ONE law h of cell 1 that moves the axis z off its own line, by ANY angle, forces d1=3.
Neither continuity nor irreducibility is needed. Two contacts and two applications of h are enough.
Proof. h moves z to z'=cz+st, t a unit vector perpendicular to z, s≠0. g'=hgh^-1 reads z' with J'=hJh^-1. Let a be a unit vector perpendicular to z and z', y one perpendicular to w. Look at the state g g'(a⊗y).
 g': a->a·w, y->z'⊗y, a⊗y->J'a⊗J2y. Then g gives: cell 1 is a again; β=cy+(J'a.z)J2y; X = s·Jt⊗J2y - J(J'a)_x⊗y, where (..)_x is the part perpendicular to z.
 Cell 1 is pure, so by L1 (compiled: pure_forces_product) X=a⊗β. Comparing the J2y column: s·Jt=(J'a.z)a. So a=±Jt for EVERY unit a perpendicular to z,z'. That space is one-dimensional: d1-2=1. QED
**Size of the violation, d1>=5:** some joint reading has probability at most (1-sqrt(1+s²))/4, s = sine of the angle between z and hz. Exact values found: s=1: -3/29; s=4/5: -7/100; s=9/41: -49/8282, for d=5,7,9. For d=3: 1500 random readings, none negative.

## Theorem 6 (what is left without it: exactly T_m)
If every h keeps the line of z, then for d1>=3 the allowed h are exactly: hz=z with hJ=Jh (the group U(m)), and hz=-z with hJ=-Jh.
Proof. Same state with z'=±z, J'≠±J: X=-JJ'a⊗y for z'=z must equal a⊗y, so J'=J; for z'=-z it gives J'=-J. Conversely both kinds are ordinary turns inside each run's qubit copy (R6 proof; hz=-z acts as the X flip). QED (Checked for d=5: both allowed kinds nonnegative; three forbidden kinds negative.)
So the dividing line is: **d=3 if and only if the axis the contact reads may be moved; otherwise every odd d>=3 stays possible.**

## Candidates of the task
- H irreducible: sufficient (moves the line), far more than needed. Not necessary.
- z moved to a perpendicular direction: sufficient; any other angle does as well.
- Continuous turn + irreducible: sufficient, continuity superfluous. Continuous turn alone: NOT sufficient (T_m, U(m)).
- Two contacts reading different axes z≠±z' of cell 1, with any J, J' and the same axis on cell 2: sufficient WITHOUT any turn (the proof uses g' only as a second contact; if J2'≠J2 the columns J2y and J2J2'y are independent, same conclusion). If both cells' axes differ at once: open.

## UNEXPECTED: only the turned cell becomes three
A freely turnable cell (d1=3, all SO(3)) can interact with a cell of d2=5,7,9,.. numbers that is only turned about its axis: each run is again a pair of qubits (R6 proof with d1=3). So "three" is forced cell by cell. A free apparatus doesn't make its partner three-dimensional; the partner itself must be turnable (or be read along two axes).

## Continuity (question 2)
- The number three: not needed at all. Finite H is enough by Theorem 5. So no finite-H world of this contact type with d>3, if H moves the axis.
- The COMPLETE quantum pair: finite H may give less. Cube group (24 turns) with CZ, all products and readings: the pair laws are finitely many, so the pure pair states are finitely many images of the products (4 parameters), while all pure two-qubit states have 6. So this world has d=3, meets everything else and isn't the full pair. But it is part of the quantum pair: for d=3, g is CZ up to orientation, and Theorem 5's state also excludes one-cell reflections that keep z. No non-quantum d=3 world of this contact type.
- **Continuity created by finite means.** If H is finite and irreducible and one angle θ between z and hz is an irrational multiple of π, the full pair follows. g·hgh^-1 = "if cell 2 shows w-, turn cell 1 by 2θ about p=z×z'", of infinite order, so the closed group contains all controlled turns about p: generator p⊗(1-w)/2. Averaging over H on cell 2 leaves p⊗1; moving with H gives all v⊗1 and v⊗v'. That is su(4). QED
 So a finite set of one-cell laws and one single-step contact already give every continuous law as a limit. Closed infinite irreducible H in SO(3) is SO(3) itself: stage 1.

## d=2 and even d
- d=2, k=0: impossible even with NO turns. x has one component, so x1x2->±x1x2; the image of x⊗x has X=[[0,1],[1,±1]], norm 1.618>1: negative reading.
- d=2 needs the hidden number (x1x2 <-> y1y2). Then it is part of the real two-qubit pair for every H in O(2), axis moved or not. So moving the axis leaves 2 or 3, and k=0 decides for 3.
- Even d>=4, k=0: this contact doesn't exist (no J on an odd number of components). Replacing J⊗J by another equal-length map Q: d=4 with Q in so(3)⊗so(3) excluded on paper (the length condition has no solution); in general open.

## What does the work; open
Used: all products and sharp readings of both balls, k=0, the contact's exact form. The physical content: "what the contact reads isn't tied to the cell: it can be turned, or another contact reads something else". This is much weaker than "every sharp state turns into every other", but it is still a premise.
Open and most valuable: show that EVERY non-local reversible gate (k=0) is of this type or leads to one. Known only when all SO(d) turns are present (stage 1). Until then "one moved axis suffices" holds for contacts that read an axis, not for all gates.
