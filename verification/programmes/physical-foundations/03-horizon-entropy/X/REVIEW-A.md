# X on A
Replayed: t.py, u.py, v.py, D.lean: same numbers. Own brute force (chk.py): Theorem 2 holds for L = 2,3,4, ring formula for L = 3..9.

| Claim | Verdict |
|---|---|
| Theorem 1, corollaries; finding 7 | **holds** |
| "The dividing line" | **narrower** (1) |
| Chains, odd rings, marked cell, directed lines | **holds** |
| Droplet, Theorem 2, slope E ln g/8 | **holds** |
| "slope ~R on R^2 cells requires E <= const R" | **narrower** (2) |
| Theorem 3 and its corollary (~10D) | **holds** |
| Theorem 4, factor 1/2 | **holds narrower** (3) |
| P6 "fixed zero-point included" | **fails** (4) |
| Constant slope on one surface | **narrower** (5) |
| Least added conditions | **narrower** (6) |

**(1) One direction only.** Local descents give a logarithmic slope. Missing descents don't give a steep one. Counterexample: A's own ring with g = 1, odd L: Omega(0) = 1, Omega(1) = 2L, slope ln 2L, yet one step down changes all L cells (checked).
*Corrected:* "A steep slope implies that nearly no state has a local descent. The absence of local descents allows a steep slope but doesn't give it; the blocked step must also free about bδ of entropy."

**(2)** Single steps can be steep anywhere.
*Corrected:* "An **average** slope ~R, counted from the lowest energy, requires E-E0 <= const R."

**(3)** Theorem 4 needs s_R(E_R) - s_R(0) = cR^2, so the constant in H-count must be s_R(0). *Add:* "if E = 0 is a state of system R, and the constant is its entropy there."

**(4)** With ground energy z per cell in the same 1/R units, the family slope is 2h/(u+z), the shell slope h'(u). At u = 0.1 their ratio is 0.34 (z=0), 0.68 (z=0.1), 1.00 (z=0.196). B's Q10 agrees.
*Corrected:* "At most half without ground energy. A ground energy at least equal to the excitation energy can remove the factor."

**(5)** "N c^a shapes" counts one connected patch. *Corrected:* "for one connected patch; many small patches add up to ln N per step."

**(6)** (i) is necessary (Theorem 1). (ii) needs constant σ. (iii) is H-count's own posit. The list gives the size ~R of the slope, **not** its value. Nothing in A yields kappa or G.

**Hidden inputs.** No first law, kappa or hbar is used. The rim price J is free, and the same J serves all sizes. But E = 4J·side with area = side^2 gives dE/dA = 2J/side. Calling this kappa needs a side equal to a horizon radius. The pinned outside is an input.

**What GR needs.** "ħ wrong by at least 2" applies only to systems concave from E = 0, not to the de Sitter horizon (A's finding 7).

**Programs.** "Control 2: independent cells" in t.py is a comment only; nothing runs. Counts with g = 16, L = 12 are floating point, so write "computed", not "exact counts".
