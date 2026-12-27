# VERDICT6, critic K1 (K1.30 to K1.33; folder A4, sections 0 and 1)
OWN6.md was fixed before A4 was opened. Checks: chk6.py. A4.lean compiles without sorry or axioms, but concerns only the three-cell signs, not these statements: K1.30 to K1.33 are paper.

| | Verdict | Reason / corrected wording |
|---|---|---|
| K1.30 | Statement CONFIRMED; the author's last step has a GAP, repaired below | Add "product states = independently prepared ones". Conclusion (b) also covers all times |
| K1.31 | CONFIRMED | Follows from step 2 alone; independent of the gap. "Allows only local motion" for one unchanging law |
| K1.32 | CONFIRMED | a.\|0> and \|0>.b untouched for all a,b; \|++> gets correlation 0.216 at t=2; e_1.e_1 falls to exp(-t) |
| K1.33 | CONFIRMED given the repair and K1.21's wording changes | Say "extreme values of Y, **Y being the further number that vanishes on products**". Also needed: contact and waiting can be switched from outside; accessible body finite-dimensional |

## Second-order step (moving readings): correct
Recomputed independently, exact: 4E(Z-L)^2(a.b) = n^2-(m+gamma)^2 in the co-moving frame, mirrored m^2-(n+gamma)^2. The term [L,Z] drops because it lies in the same 7-dimensional first-order space. b along w gives v=0, gamma=0; mirrored w=0. My own version (reading turned by s t, s large) gives kappa^2/2>=kappa^2, the same result. No local rotation LAWS are needed. Both signs of t are legitimate because the group acts on Omega_inf.

## The gap: "the dying part has no M-part"
A4: "a.b = its W_rev part + a dying part; W_rev contains a state with the same M-part, so the dying part has no M-part." This doesn't follow. The state l(a,b) in W_rev with the same joint statistics needn't be the W_rev PART of the product state p. We only know p = l + c u, with u the Y axis; u itself can have a dying part with joint statistics (dying direction = Y axis plus something visible). Linear algebra doesn't exclude it; nonnegativity must be used.
**Repair.** Let q_t=(A,B,T) be the joint-statistics part of V_t u. V_t l has joint statistics a_t.b_t (local rotation). c(a,b) is bi-affine.
- Readings e_{-a_t}.e_x and e_x.e_{-b_t} vanish on a_t.b_t, so V_t p>=0 gives: where c>0, -a_t.A >= |B-T^t a_t| and -b_t.B >= |A-T b_t|; where c<0 the same with q_t reversed.
- c identically 0: p=l lies in W_rev, done.
- Otherwise c≠0 on a dense open set. If for some a both signs occur (varying b), this holds for an open arc of a: then a_t.A=0 and T^t a_t=B on an arc, so A=B=T=0. Same with a and b exchanged. If neither happens, c has one sign everywhere it is nonzero; then -a.A>=0 (or <=0) for all a, so A=0, then T^t a=B for all a, so B=T=0.
Hence q_t=0 and product states move as local rotations. QED

## Corollary 3
"Y would be invariant under all local rotations, hence constant" is too quick: that Y is invariant was shown in A3 for a compact group, here waiting may damp. Correct reason: waiting apart moves the joint statistics by themselves, so there is a further number Y' with Y' -> exp(-ct)Y'; products stay products and return after a period, so Y'=0 on products. If c>0, Y' shrinks on the whole body and its extreme values are lost, against S3. So c=0 and separate rotations are reversible. Then Theorem 2(a) and K1.21 apply (a continuous correlating contact isn't local, exchange or Y -> const-Y).

## Is S2 reversibility in disguise?
Formally no: the definition doesn't mention an inverse, and a law that only erases Y satisfies S2 on suitable bodies. In effect yes: a reversible law satisfies S2 trivially, and by K1.30 every correlating law with S2 is reversible. For contacts that do something S2 and reversibility are EQUIVALENT. S2 says "no pure product is ever lost as an outcome, exactly, at every time", i.e. exact noiselessness on the outcome side.
What is gained: the condition concerns only certainty of local readings, without inverse, pair readings or Y, and it must be about JOINT certainty (K1.32 shows single certainty is too weak). That is a real, testable sharpening. What isn't gained: a reason for noiselessness. Write "reversibility follows from lasting joint sharpness", not "reversibility isn't assumed".
The author's own attack says nearly this; its phrase "No reversibility premise is left" (W2) should be softened accordingly.

## Labels and literature (memory)
K1.30: sufficiency (equivalence with reversibility for correlating contacts). K1.31: necessity of a further number. K1.32: counterexample. K1.33: conditional uniqueness of the pair. Splitting into lasting and dying part: known; the dichotomy as used here: don't know. No robust version: slow damping passes any finite test.
