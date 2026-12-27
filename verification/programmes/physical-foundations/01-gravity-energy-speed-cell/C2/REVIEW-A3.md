# Review of A3 (critic C2)
Own attempt: OWN-A3.md (I had already seen A3's findings, but not its proofs or graph). Own code: c3a.py. I read every quoted line of the loops.

## Verdict
**Holds narrower.** GR.md's ħ argument is not circular; T2 and T4 are right. But "no loop in what the papers derive" holds only because the Substratum passages were filed outside the "papers" layer.

## What matters most: two circles are in the papers, not only "once routes are combined"
1. **Classical temperature → field equations.** A3 cites Substratum.md:369 and 391 as "one reading". Substratum.md:26 is plainer, and A3 doesn't cite it: the partition "produces classical horizon thermodynamics", which Jacobson's argument "promotes to Einstein's equations". The classical temperature in GR.md:98–102 has no ħ and is made from the first law. So this is the natural reading. By A3's own T1, premise and conclusion are then the same statement. GR.md:162 says the opposite ("does not derive them"): the papers disagree.
2. **Metric.** Substratum.md:26 also lists the *metric* among what the boundary level produces. GR.md:344 and 350 need it supplied to define the cut. A3 has this edge only as "combined", from SM.md:172.

*Correction:* GR.md alone has no loop; Substratum.md, read with GR.md, has these two, softened by its phrase "conditionally on the open covariant step".

## Findings
- **F1: narrower**, see above. One edge is also reversed. SM.md:188 says the Jacobson derivation *requires* propagating gravity, and Substratum.md:159 lists that as empirical input E5. A3 has "field equations → propagating gravity". With the right direction the "extra loop through d = 3" disappears *(computed)*. The Lean theorems concern the table, so they don't detect this.
- **F2, F3: hold.** F2 is known.
- **F4: holds narrower.** The period is 2π/H for every free species; I agree. But "the counting side doesn't mention c_s" is incomplete. The count uses the area of *one* surface, R = c/H. A species with c_s > c crosses it, so for that species the hidden side isn't hidden. *Correction: equal period needs no common speed; one common cut needs that no species is faster than the cone that defines it.*
- **F5: holds**, but almost by definition: H-slope is assumed whole. For interacting species H-slope itself stays open.
- **F6: holds** (T5 checked line by line).
- **F7: overreaches.** Two gaps in T6.
  - It proves c₁ = c₂, **not** that this speed is gravity's. If all matter has one speed c_s ≠ c, then T^00 = ΣE, T^0i = Σc_s²p_i/c, T^ij = Σc_s²p_iv_j/c² is symmetric and conserved. So a common shift against gravity's cone survives. The conclusion about SM.md:132 must read "unless the shifts are *equal*".
  - It needs collisions of two species at a time. With three unequal speeds a three-body collision can keep E, P and Σc_s²P_s and still exchange momentum *(explicit example computed)*.

## The loops
| Loop | My verdict |
|---|---|
| sizes; G → ħ → G | agree with both |
| T_cl → field equations | genuine circle; **in the papers** |
| speed → field equations → wave → speed | genuine circle as a derivation; closes through the soft theorem, whose output includes gravity's speed. Through T6 alone it doesn't close: input "equal to the metric cone", output only "equal to each other" |
| metric → cut → … → metric | open; in the papers, see above |

**Merged assumption.** "Common speed" (node CS) stands for three statements: species equal to each other; equal to the cone of the cut; equal to gravity's speed. Separate them.

## Minimal inputs
- *One speed by component symmetry:* an input is missing. SM.md:132 and 138 also require one common gauge coupling at and above M_X, "not supplied". This is the link to A4.
- *"Five" for ħ:* fair as bundles. In A3's own graph they are nine nodes. Input 4 has no counterexample: GR.md:678 only calls it an additional condition.
- The cuts break loops in the drawing; they aren't minimal physical inputs.

## Distinction and ways out
The distinction is otherwise applied correctly. "A1 is the decisive test" is too strong: a readable boundary energy would give neither a symmetric source nor its tie to geometry. The remark on GR.md:58 is right (own expansion).

## Level of failure
Reconstruction argument. For circles 1 and 2 also the wording of Substratum.md. Not the framework.
