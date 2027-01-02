# C1 · first account (sealed before reading the earlier proofs A2, AY, DX in detail)

Read so far: the common brief, the protocol, the assessment of the last round up to its table of theorems. That table shows the bound "2⟨XXX⟩+ΣZZ ≤ 3" and that a construction gives 5. Everything below is my own derivation.

**Names.** s12, s13, s23: pair signs (product of XX, YY, ZZ on a pair). Triangle product T = s12·s13·s23.

**Derivation.**
1. Three bodies, X sure "+" on each. So XX12·X3 = + (sum rule).
2. Read ZZ12, note answer a. Gentle: XX12·X3 is still +. Sum rule for the now linked pair: X1X2X3 = X1·XX23 = +.
3. Read ZZ23, note b. Gentle twice: X1·XX23 stays +, and ZZ12 = a stays. Repeatable: ZZ23 = b. So Z1Z3 = ab and ZZ13 = ab.
4. Full comparison of 23 beside X1: X1·YY23 = s23·b. Full comparison of 13 beside X2: X2·YY13 = s13·ab.
5. Turn body 1 by a quarter about Z: asked X it answers the old Y, asked Y the old −X. Now X1X2Y3 = s13·ab, Y1Y2Y3 = −s23·b, ZZ12 = a.
6. Full comparison of 12 beside Y3: XX12·YY12·ZZ12 = −s13·s23·ab·b·a = −s13·s23. This must be s12. So T = −1.

No sorting by hand, no chance ½, no like bodies, one turn of one body, no free turning. With errors the same chain adds them up; I expect "the sum of all rule violations is at least 2".

**Expectations.**
- Two bodies can't show the sign: renaming Y of one body flips it. Only the triangle product means anything. Swapping links (1–2, 3–4, compare 2 with 3) closes an even cycle and can't show it either.
- The quarter turn is used only for one fact: the crossed comparison XY, YX, ZZ has the sign opposite to XX, YY, ZZ.
- Single Z questions may be superfluous except for ZZ12, ZZ23 ⇒ ZZ13.
- Decisive rule: reading ZZ23 leaves the *overlapping* ZZ12 alone. I expect an even world with linked pairs, free turning, the sum rule for linked bodies and repeatable *full* comparisons, in which only this fails.
- Each rule dropped has an even model; all rules together have the quantum model.

**Approaches.** (a) interface in Lean with averages as positive functionals, errors included, one proof for exact and approximate; (b) finite models checked in the kernel; (c) the same by an exact program with Gaussian integers; (d) paper proof for the even world with links.

**What would prove me wrong.** A hidden use of the sum rule at a preparation I don't list; an even finite world passing all rules (then a step is invalid); the quantum model failing one rule; the even world with links giving a negative chance.
