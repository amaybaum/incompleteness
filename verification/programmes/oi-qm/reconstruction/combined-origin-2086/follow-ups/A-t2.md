# T'': criticism
By A. Derived from your wording first, then compared with K1/REPORT4.md: same proof. Paper only.

**Verdict: right.** Two hypotheses are superfluous; (3) nearly so for at most three numbers. "One bit" sits in (1).

## 1. Derivation
1. Let b=½(x+y) be a boundary state, x≠y, p≠q. Then ½(x⊗p+y⊗q) has first part b but isn't a product: against (1). So **every boundary state is extreme**.
2. Undoable laws keep a centre and a scalar product. By (3) all boundary states are equally far from the centre: **K is a ball**.
3. On a ball, a question certain "yes" somewhere and "no" somewhere is exact, with opposite answers. Laws turn it and the contact to every sharp state.
4. The quiet start spreads to all questions; a cell has 2 or 3 numbers. In the plane, a gradual symmetry keeping a direction is the identity and records nothing. So 3. The rules give LT, then n quantum bits. ∎

*For Lean:* "apply T⁻¹, then read e" must be a reading; laws must act beside linked cells; r and w must be sharp, as in `Record`.

## 2. Is (1) too strong, or LT in disguise?
**Not LT:** real quantum bits satisfy (1) and lack LT.
**It has two parts:** (1a) extreme states are unlinked; (1b) every boundary state is extreme. With LT, (1a) is automatic and (1) says exactly (1b). (1b) is the "one bit" condition, so don't claim there is none: *it is contained in "unlinked"*.
**In plain words,** if every affine function K→[0,1] is a reading: *once any non-trivial question about a cell has a certain answer, the cell is linked to nothing.* A cell can't be half known. OI doesn't give this.

## 3. Superfluous
- **"Exact":** by step 3 it is enough that e is certain "yes" somewhere and "no" somewhere.
- **"K is no segment":** its only symmetries are identity and exchange, so r→r′ can't arise gradually.

## 4. Dropping hypotheses
|Dropped|World that survives|
|---|---|
|(1), kept for extreme states|three-level quantum systems, e=diag(1,0,½), recorder turned if the level is 2|
|"gradually"|real quantum bits, controlled flip|
|quiet start|real quantum bits, controlled real rotation from r to r′|
|"undoable" in (4)|B^m, any m≥2: path (1−t)·identity+t·g; from w the recorder ends the same|
|(3)|**none known**|
|(5)|none known in full; for pairs alone, an idle number|

Quantum bits meet all: if the cell says "no", turn the recorder about x, by an angle growing to π; quiet start sharp in x.
Classical bits fail (4). Toy cells fail (1) (flat faces) and (4). "Quantum bit plus *nothing there*" fails (1).

## 5. Weakening (3)
**(a)** Limits of undoable laws are undoable (compactness). So it is enough to bring a *as close as one likes* to every extreme state; finitely many laws can do that.

**(b) Theorem.** *Assume (1), (2), (4) and at most three numbers per cell. If a isn't the quiet start w or its opposite, (3) follows. If it is, one undoable law taking a to a state other than a, a′ is enough.*

**Proof.**
- With the control in a or a′ the recorder undergoes symmetries U_t, U′_t. V_t=U_t⁻¹U′_t is made with fresh helpers, so it is an undoable one-cell law. It runs from 1 to V; Vr≠r, Vw=w.
- So the closed group of one-cell laws has a connected part G₀≠1. This needs three numbers (in the plane V=1). G₀ is all rotations, or those about one axis.
- *All rotations:* done.
- *One axis:* as Vw=w, it is ww′, and all U_t, U′_t keep w, w′. With recorder w or w′ the cell undergoes B_t, B′_t, starting from 1. Now start the recorder in r, Vr, V²r, …: each time the record is perfect. K has no flat pieces, so ½(a+a′) lies inside; hence record and answer agree for all states. The cell is left in a or a′ with its old chances: map D. The mean of these starts lies on the axis, so D=λB+(1−λ)B′. D is 0 on directions n with e(n)=0, and B, B′ keep lengths; so λ=½, B′=−B there. So B′B⁻¹ is the half turn about aa′. It lies in G₀, so aa′ is the axis.
- In that last case, turn the contact by the extra law: rotations about a second axis. Two axes generate all. ∎

So a gradual record supplies connection.
**Open:** more than three numbers; whether the case a=w needs its extra law.

## 6. Best form
*Frame; every boundary state of a cell is unlinked; at most three numbers; one undoable record that arises gradually, with a quiet start other than the recorded states a, a′; the two rules ⇒ n quantum bits.*

## Objections
- "At most three numbers" and (3) are alternatives; one is still put in.
- (1) and (5) carry the result, without a reason from OI.
- 5(b) is new and has no critic.
